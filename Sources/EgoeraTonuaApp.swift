import AppIntents
import SwiftUI

@main
struct EgoeraTonuaApp: App {
    @StateObject private var store = ProfileStore.shared

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environmentObject(store)
        }
    }
}

struct SoundProfileEntity: AppEntity, Identifiable, Sendable {
    static var typeDisplayRepresentation = TypeDisplayRepresentation(name: "Perfil de sonido")
    static var defaultQuery = SoundProfileEntityQuery()

    let id: String
    let name: String
    let symbol: String

    var displayRepresentation: DisplayRepresentation {
        DisplayRepresentation(title: "\(name)", image: .init(systemName: symbol))
    }
}

struct SoundProfileEntityQuery: EntityQuery {
    func entities(for identifiers: [SoundProfileEntity.ID]) async throws -> [SoundProfileEntity] {
        await MainActor.run {
            ProfileStore.shared.profiles
                .filter { identifiers.contains($0.id) }
                .map { SoundProfileEntity(id: $0.id, name: localizedProfileName($0), symbol: $0.symbol) }
        }
    }

    func suggestedEntities() async throws -> [SoundProfileEntity] {
        await MainActor.run {
            ProfileStore.shared.profiles.map { SoundProfileEntity(id: $0.id, name: localizedProfileName($0), symbol: $0.symbol) }
        }
    }
}

struct ActivateProfileIntent: AppIntent {
    static var title: LocalizedStringResource = "Activar perfil de egoeraTonua"
    static var description = IntentDescription("Actualiza el perfil visible en egoeraTonua. En la misma automatización, añade Set Focus y Set Volume para cambiar Focus y niveles de sonido.")
    static var openAppWhenRun = false

    @Parameter(title: "Perfil") var profile: SoundProfileEntity

    init() { }

    init(profile: SoundProfileEntity) {
        self.profile = profile
    }

    func perform() async throws -> some IntentResult {
        await ProfileStore.shared.activate(profile.id)
        return .result()
    }
}

struct ImportShortcutNamesIntent: AppIntent {
    static var title: LocalizedStringResource = "Actualizar lista de atajos"
    static var description = IntentDescription("Guarda los nombres enviados desde Atajos para elegir uno en egoeraTonua.")
    @Parameter(title: "Nombres", description: "Un nombre de atajo por línea.") var names: String

    func perform() async throws -> some IntentResult {
        UserDefaults.standard.set(names, forKey: "egoraTonua.shortcutNames")
        return .result()
    }
}

enum VolumeKind: String, AppEnum {
    case ringtone, alerts, media
    static var typeDisplayRepresentation = TypeDisplayRepresentation(name: "Tipo de volumen")
    static var caseDisplayRepresentations: [VolumeKind: DisplayRepresentation] = [
        .ringtone: "Timbre", .alerts: "Alertas", .media: "Multimedia"
    ]
}

struct GetProfileVolumeIntent: AppIntent {
    static var title: LocalizedStringResource = "Obtener volumen del perfil"
    static var description = IntentDescription("Devuelve el nivel guardado como número entre 0 y 1 para usarlo en Set Volume.")
    @Parameter(title: "Perfil") var profile: SoundProfileEntity
    @Parameter(title: "Volumen") var kind: VolumeKind

    func perform() async throws -> some IntentResult & ReturnsValue<Double> {
        let value: Int? = await MainActor.run {
            guard let saved = ProfileStore.shared.profiles.first(where: { $0.id == profile.id }) else { return nil }
            switch kind {
            case .ringtone: return saved.ringtone
            case .alerts: return saved.alerts
            case .media: return saved.media
            }
        }
        guard let value else { throw VolumeError.missing }
        return .result(value: Double(value) / 100.0)
    }
    enum VolumeError: Error, CustomLocalizedStringResourceConvertible {
        case missing
        var localizedStringResource: LocalizedStringResource { "El perfil o el nivel solicitado ya no está disponible." }
    }
}
