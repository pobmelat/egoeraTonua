import Foundation

struct SoundProfile: Identifiable, Codable, Equatable {
    var id: String
    var name: String
    var symbol: String
    var tint: String
    var ringtone: Int
    var alerts: Int
    var media: Int?
    var triggerType: String? = nil
    var triggerDetail: String? = nil
    var shortcutName: String? = nil

    static let defaults: [SoundProfile] = [
        SoundProfile(id: "home", name: "HOME", symbol: "house.fill", tint: "blue", ringtone: 19, alerts: 17, media: 26),
        SoundProfile(id: "work", name: "Work", symbol: "briefcase.fill", tint: "indigo", ringtone: 5, alerts: 5, media: nil),
        SoundProfile(id: "street", name: "Out", symbol: "figure.walk", tint: "orange", ringtone: 90, alerts: 90, media: nil)
    ]
}

@MainActor
final class ProfileStore: ObservableObject {
    static let shared = ProfileStore()

    @Published private(set) var profiles: [SoundProfile]
    @Published private(set) var activeID: String

    private let defaults = UserDefaults.standard
    private let profilesKey = "contexto.profiles.v2"
    private let activeKey = "contexto.activeProfile.v1"

    private init() {
        if let data = UserDefaults.standard.data(forKey: "contexto.profiles.v2"),
           let saved = try? JSONDecoder().decode([SoundProfile].self, from: data),
           !saved.isEmpty {
            profiles = saved
        } else {
            profiles = SoundProfile.defaults
        }
        activeID = UserDefaults.standard.string(forKey: "contexto.activeProfile.v1") ?? "home"
        if !profiles.contains(where: { $0.id == activeID }) { activeID = profiles[0].id }
    }

    var activeProfile: SoundProfile {
        profiles.first(where: { $0.id == activeID }) ?? profiles[0]
    }

    func update(_ profile: SoundProfile) {
        guard let index = profiles.firstIndex(where: { $0.id == profile.id }) else { return }
        profiles[index] = profile
        persistProfiles()
    }

    @discardableResult
    func addProfile(named name: String) -> SoundProfile? {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedName.isEmpty else { return nil }

        let profile = SoundProfile(
            id: UUID().uuidString.lowercased(),
            name: trimmedName,
            symbol: "speaker.wave.2.fill",
            tint: "teal",
            ringtone: 50,
            alerts: 50,
            media: 50
        )
        profiles.append(profile)
        persistProfiles()
        return profile
    }

    func deleteProfile(_ id: String) {
        guard !["home", "work", "street"].contains(id), profiles.count > 1 else { return }
        profiles.removeAll { $0.id == id }
        if activeID == id { activeID = profiles[0].id }
        defaults.set(activeID, forKey: activeKey)
        persistProfiles()
    }

    func activate(_ id: String) {
        guard profiles.contains(where: { $0.id == id }) else { return }
        activeID = id
        defaults.set(id, forKey: activeKey)
    }

    private func persistProfiles() {
        guard let data = try? JSONEncoder().encode(profiles) else { return }
        defaults.set(data, forKey: profilesKey)
    }
}

func localizedProfileName(_ profile: SoundProfile, language: String = UserDefaults.standard.string(forKey: "egoraTonua.language") ?? "es") -> String {
    switch profile.id {
    case "home": return language == "eu" ? "Etxea" : language == "en" ? "Home" : "Casa"
    case "work": return language == "eu" ? "Lanean" : language == "en" ? "Work" : "Trabajo"
    case "street": return language == "eu" ? "Kalean" : language == "en" ? "Out" : "Calle"
    default: return profile.name
    }
}
