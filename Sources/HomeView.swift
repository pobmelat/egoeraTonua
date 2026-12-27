import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var store: ProfileStore
    @State private var selectedID = "home"
    @State private var showingAutomationGuide = false
    @State private var showingAddProfile = false
    @State private var editingProfile: SoundProfile?
    @AppStorage("egoraTonua.language") private var language = "es"

    private var selected: SoundProfile {
        store.profiles.first(where: { $0.id == selectedID }) ?? store.activeProfile
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    activeCard
                    profilePicker
                    levelsCard
                }
                .padding()
            }
            .background(Color(uiColor: .systemGroupedBackground))
            .navigationTitle("egoeraTonua")
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Menu {
                        Button(tr(language, "Español", "Española", "Spanish")) { language = "es" }
                        Button(tr(language, "Euskara", "Euskara", "Basque")) { language = "eu" }
                        Button(tr(language, "Inglés", "Ingelesa", "English")) { language = "en" }
                    } label: { Image(systemName: "gearshape") }
                    .accessibilityLabel("Idioma / Language / Hizkuntza")
                    Button { showingAutomationGuide = true } label: {
                        Image(systemName: "questionmark.circle")
                    }
                    .accessibilityLabel("Ayuda de automatización")
                }
            }
            .sheet(isPresented: $showingAutomationGuide) {
                AutomationGuideView(profile: selected)
            }
            .sheet(isPresented: $showingAddProfile) {
                AddProfileView { profile in
                    selectedID = profile.id
                    store.activate(profile.id)
                }
            }
            .sheet(item: $editingProfile) { profile in
                ProfileSetupView(profile: profile)
            }
            .onAppear { selectedID = store.activeID }
        }
    }

    private var activeCard: some View {
        HStack(spacing: 16) {
            Image(systemName: store.activeProfile.symbol)
                .font(.system(size: 27, weight: .semibold))
                .foregroundStyle(tint(for: store.activeProfile))
                .frame(width: 56, height: 56)
                .background(tint(for: store.activeProfile).opacity(0.13), in: RoundedRectangle(cornerRadius: 17))
            VStack(alignment: .leading, spacing: 4) {
                Text(language == "eu" ? "PROFIL AKTIBOA" : language == "en" ? "ACTIVE PROFILE" : "PERFIL ACTIVO")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.secondary)
                    .tracking(0.7)
                Text(localizedProfileName(store.activeProfile, language: language))
                    .font(.title2.bold())
            }
            Spacer()
            Image(systemName: "checkmark.circle.fill")
                .font(.title2)
                .foregroundStyle(tint(for: store.activeProfile))
        }
        .padding(18)
        .background(.background, in: RoundedRectangle(cornerRadius: 22))
    }

    private var profilePicker: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(language == "eu" ? "Profilak" : language == "en" ? "Profiles" : "Perfiles").font(.title3.bold())
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 132), spacing: 10)], spacing: 10) {
                ForEach(store.profiles) { profile in
                    Button {
                        selectedID = profile.id
                        editingProfile = profile
                    } label: {
                        VStack(spacing: 9) {
                            Image(systemName: profile.symbol).font(.title3)
                            Text(localizedProfileName(profile, language: language)).font(.subheadline.weight(.semibold)).lineLimit(1)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 15)
                        .foregroundStyle(selectedID == profile.id ? tint(for: profile) : Color.primary)
                        .background(selectedID == profile.id ? tint(for: profile).opacity(0.12) : Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 16))
                        .overlay(RoundedRectangle(cornerRadius: 16).stroke(selectedID == profile.id ? tint(for: profile).opacity(0.55) : .clear, lineWidth: 1.5))
                    }
                    .buttonStyle(.plain)
                    .contextMenu {
                        if !["home", "work", "street"].contains(profile.id) {
                            Button(tr(language, "Eliminar perfil", "Ezabatu profila", "Delete profile"), systemImage: "trash", role: .destructive) {
                                store.deleteProfile(profile.id)
                                selectedID = store.activeID
                            }
                        }
                    }
                }
                Button { showingAddProfile = true } label: {
                    VStack(spacing: 9) {
                        Image(systemName: "plus.circle.fill").font(.title3)
                        Text(language == "eu" ? "Gehitu profila" : language == "en" ? "Add profile" : "Añadir perfil").font(.subheadline.weight(.semibold)).lineLimit(1)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 15)
                    .foregroundStyle(.tint)
                    .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 16))
                }
                .buttonStyle(.plain)
            }
            Text(tr(language, "Añade los perfiles que necesites. Los disparadores de ubicación, Wi‑Fi y Bluetooth se configuran en Atajos.", "Gehitu behar dituzun profilak. Kokapena, Wi‑Fi eta Bluetooth bidezko abiarazleak Lasterbideak aplikazioan konfiguratzen dira.", "Add as many profiles as you need. Location, Wi-Fi, and Bluetooth triggers are configured in Shortcuts."))
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
    }

    private var levelsCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text((language == "eu" ? "Mailak · " : language == "en" ? "Levels · " : "Niveles · ").appending(localizedProfileName(selected, language: language))).font(.title3.bold())
                Spacer()
                Button(language == "eu" ? "Konfiguratu" : language == "en" ? "Configure" : "Configurar") { editingProfile = selected }
                    .buttonStyle(.borderedProminent)
                    .tint(tint(for: selected))
            }
            LevelRow(title: language == "eu" ? "Tonua" : language == "en" ? "Ringtone" : "Timbre", symbol: "phone.fill", value: binding(\.ringtone))
            LevelRow(title: language == "eu" ? "Alertak eta sistemako soinuak" : language == "en" ? "Alerts & System Sounds" : "Alertas y sonidos del sistema", symbol: "bell.fill", value: binding(\.alerts))
            if selected.media != nil {
                LevelRow(title: "Multimedia", symbol: "speaker.wave.2.fill", value: mediaBinding())
            } else {
                Label("Multimedia: sin valor indicado en la captura", systemImage: "speaker.wave.2.fill")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            Text(tr(language, "En Atajos, conecta «Obtener volumen del perfil» con Set Volume para usar estos valores.", "Lasterbideak aplikazioan, lotu «Obtener volumen del perfil» Set Volume ekintzarekin balio hauek erabiltzeko.", "In Shortcuts, connect “Get Profile Volume” to Set Volume to use these values."))
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding(18)
        .background(.background, in: RoundedRectangle(cornerRadius: 22))
    }

    private var automationCard: some View {
        Button { showingAutomationGuide = true } label: {
            HStack(spacing: 14) {
                Image(systemName: "bolt.badge.clock.fill")
                    .font(.title2)
                    .foregroundStyle(.orange)
                VStack(alignment: .leading, spacing: 4) {
                    Text("Atajos y Focus").font(.headline)
                    Text("Ubicación, Wi‑Fi o Bluetooth")
                        .font(.subheadline).foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "chevron.right").font(.footnote.bold()).foregroundStyle(.tertiary)
            }
            .padding(18)
            .background(.background, in: RoundedRectangle(cornerRadius: 22))
        }
        .buttonStyle(.plain)
    }

    private var limitsCard: some View {
        Label {
            Text("Atajos detecta los disparadores y ejecuta los cambios. egoeraTonua guarda perfiles y ofrece una acción dinámica para que puedas seleccionarlos desde Atajos.")
                .font(.footnote)
        } icon: {
            Image(systemName: "info.circle.fill")
        }
        .foregroundStyle(.secondary)
        .padding(.horizontal, 4)
    }

    private func binding(_ keyPath: WritableKeyPath<SoundProfile, Int>) -> Binding<Double> {
        Binding(
            get: { Double(selected[keyPath: keyPath]) },
            set: { newValue in
                var changed = selected
                changed[keyPath: keyPath] = Int(newValue.rounded())
                store.update(changed)
            }
        )
    }

    private func mediaBinding() -> Binding<Double> {
        Binding(
            get: { Double(selected.media ?? 0) },
            set: { newValue in
                var changed = selected
                changed.media = Int(newValue.rounded())
                store.update(changed)
            }
        )
    }

    private func tint(for profile: SoundProfile) -> Color {
        switch profile.tint {
        case "indigo": .indigo
        case "orange": .orange
        case "teal": .teal
        default: .blue
        }
    }
}

private struct ProfileSetupView: View {
    @AppStorage("egoraTonua.language") private var language = "es"
    @Environment(\.dismiss) private var dismiss
    @Environment(\.openURL) private var openURL
    @EnvironmentObject private var store: ProfileStore
    @State var profile: SoundProfile
    @AppStorage("egoraTonua.shortcutNames") private var shortcutNamesText = ""

    private var shortcutNames: [String] {
        Array(Set(shortcutNamesText.components(separatedBy: .newlines).filter { !$0.isEmpty }))
            .sorted { $0.localizedStandardCompare($1) == .orderedAscending }
    }

    private var trigger: Binding<String> {
        Binding(get: { profile.triggerType ?? "Llegada" }, set: { profile.triggerType = $0 })
    }
    private var detail: Binding<String> {
        Binding(get: { profile.triggerDetail ?? "" }, set: { profile.triggerDetail = $0 })
    }
    private var shortcut: Binding<String> {
        Binding(get: { profile.shortcutName ?? "" }, set: { profile.shortcutName = $0 })
    }
    private func level(_ key: WritableKeyPath<SoundProfile, Int>) -> Binding<Double> {
        Binding(get: { Double(profile[keyPath: key]) }, set: { profile[keyPath: key] = Int($0) })
    }
    private var media: Binding<Double> {
        Binding(get: { Double(profile.media ?? 50) }, set: { profile.media = Int($0) })
    }
    var body: some View {
        NavigationStack {
            Form {
                Section(language == "eu" ? "Aktibazio automatikoa" : language == "en" ? "Automatic activation" : "Activación automática") {
                    Picker(tr(language, "Cuando", "Noiz", "When"), selection: trigger) {
                        Text(language == "eu" ? "Leku batera iritsi" : language == "en" ? "Arrive at a place" : "Llegada a un lugar").tag("Llegada")
                        Text(language == "eu" ? "Lekutik irten" : language == "en" ? "Leave a place" : "Salida de un lugar").tag("Salida")
                        Text(language == "eu" ? "Wi‑Fi konektatzean" : language == "en" ? "Connect to Wi‑Fi" : "Conectar Wi‑Fi").tag("Wi-Fi")
                        Text(language == "eu" ? "Bluetooth konektatzean" : language == "en" ? "Connect to Bluetooth" : "Conectar Bluetooth").tag("Bluetooth")
                    }
                    TextField(tr(language, "Lugar, red o dispositivo", "Lekua, sarea edo gailua", "Place, network, or device"), text: detail)
                    Text(tr(language, "Esta información es una referencia. Selecciona también el lugar, red o dispositivo en Atajos.", "Informazio hau erreferentzia da. Hautatu lekua, sarea edo gailua Lasterbideak aplikazioan ere.", "This is a reference. Also select the place, network, or device in Shortcuts.")).font(.footnote)
                }
                Section(language == "eu" ? "Mailak" : language == "en" ? "Levels" : "Niveles") {
                    LevelRow(title: language == "eu" ? "Tonua" : language == "en" ? "Ringtone" : "Timbre", symbol: "phone.fill", value: level(\.ringtone))
                    LevelRow(title: "Alertas", symbol: "bell.fill", value: level(\.alerts))
                    Toggle(language == "eu" ? "Multimedia egokitu" : language == "en" ? "Adjust media" : "Ajustar multimedia", isOn: Binding(get: { profile.media != nil }, set: { profile.media = $0 ? 50 : nil }))
                    if profile.media != nil { LevelRow(title: "Multimedia", symbol: "speaker.wave.2.fill", value: media) }
                }
                Section("Focus") {
                    Text(tr(language, "En el atajo asociado, añade Set Focus, selecciona Turn On y elige el Focus de este perfil. Para mantenerlo activo, selecciona Until Turned Off.", "Lotutako lasterbidean, gehitu Set Focus, aukeratu Turn On eta hautatu profil honen Focus modua. Aktibo mantentzeko, aukeratu Until Turned Off.", "In the linked shortcut, add Set Focus, choose Turn On, and select this profile’s Focus. Choose Until Turned Off to keep it active."))
                        .font(.footnote)
                }
                Section(tr(language, "Atajo asociado", "Lotutako lasterbidea", "Linked shortcut")) {
                    if shortcutNames.isEmpty {
                        Text(tr(language, "Aún no hay una lista. Ejecuta el atajo auxiliar que envía tus nombres a egoeraTonua.", "Oraindik ez dago zerrendarik. Exekutatu zure lasterbideen izenak egoeraTonua-ra bidaltzen dituen laguntza-lasterbidea.", "There is no list yet. Run the helper shortcut that sends your shortcut names to egoeraTonua."))
                            .font(.footnote)
                    } else {
                        Picker(tr(language, "Elegir atajo", "Aukeratu lasterbidea", "Choose shortcut"), selection: shortcut) {
                            Text(tr(language, "Seleccionar", "Hautatu", "Select")).tag("")
                            if let existing = profile.shortcutName, !existing.isEmpty, !shortcutNames.contains(existing) {
                                Text("\(existing) (fuera de la lista)").tag(existing)
                            }
                            ForEach(shortcutNames, id: \.self) { name in
                                Text(name).tag(name)
                            }
                        }
                    }
                    TextField(tr(language, "Nombre exacto del atajo", "Lasterbidearen izen zehatza", "Exact shortcut name"), text: shortcut)
                        .autocorrectionDisabled()
                    Button(tr(language, "Guardar y ejecutar atajo", "Gorde eta exekutatu lasterbidea", "Save and run shortcut")) {
                        store.update(profile)
                        var components = URLComponents(string: "shortcuts://run-shortcut")!
                        components.queryItems = [URLQueryItem(name: "name", value: profile.shortcutName ?? "")]
                        if let url = components.url { openURL(url) }
                    }.disabled((profile.shortcutName ?? "").trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    Button(tr(language, "Guardar y crear atajo", "Gorde eta sortu lasterbidea", "Save and create shortcut")) {
                        store.update(profile)
                        openURL(URL(string: "shortcuts://create-shortcut")!)
                    }
                    Text(tr(language, "En Atajos: añade «Obtener volumen del perfil» para cada canal y usa su resultado como variable en la acción Set Volume correspondiente. Añade «Activar perfil» y Set Focus para activar el Focus elegido. Configura la automatización y el disparador en Atajos.", "Lasterbideak-en: gehitu «Obtener volumen del perfil» kanal bakoitzerako eta erabili emaitza Set Volume ekintzan. Gehitu «Activar perfil» eta Set Focus aukeratutako Focus aktibatzeko. Konfiguratu automatizazioa eta abiarazlea Lasterbideak-en.", "In Shortcuts: add “Get Profile Volume” for each channel and use its result in the matching Set Volume action. Add “Activate Profile” and Set Focus to turn on the chosen Focus. Configure the automation trigger in Shortcuts.")).font(.footnote)
                }
            }
            .navigationTitle(localizedProfileName(profile, language: language))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button(language == "eu" ? "Utzi" : language == "en" ? "Cancel" : "Cancelar") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) { Button(language == "eu" ? "Gorde" : language == "en" ? "Save" : "Guardar") { store.update(profile); dismiss() } }
            }
        }
    }
}

private struct AddProfileView: View {
    @AppStorage("egoraTonua.language") private var language = "es"
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: ProfileStore
    @State private var name = ""
    let onAdd: (SoundProfile) -> Void

    var body: some View {
        NavigationStack {
            Form {
                Section(tr(language, "Nuevo perfil", "Profil berria", "New profile")) {
                    TextField(tr(language, "Nombre", "Izena", "Name"), text: $name)
                        .textInputAutocapitalization(.words)
                        .autocorrectionDisabled()
                }
                Section(tr(language, "Niveles iniciales", "Hasierako mailak", "Starting levels")) {
                    Text(tr(language, "Se crearán Timbre, Alertas y Multimedia al 50 %. Después puedes cambiarlos en la pantalla principal.", "Tonua, alertak eta multimedia %50ean sortuko dira. Gero pantaila nagusian alda ditzakezu.", "Ringtone, alerts, and media will start at 50%. You can change them later on the main screen."))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Section(language == "eu" ? "Aktibazio automatikoa" : language == "en" ? "Automatic activation" : "Activación automática") {
                    Label(tr(language, "Ubicación (llegada o salida)", "Kokapena (iristean edo irtetean)", "Location (arrive or leave)"), systemImage: "location")
                    Label(tr(language, "Wi‑Fi conectada", "Wi‑Fi konektatuta", "Wi-Fi connected"), systemImage: "wifi")
                    Label(tr(language, "Bluetooth conectado", "Bluetooth konektatuta", "Bluetooth connected"), systemImage: "bolt.horizontal.circle")
                    Text(tr(language, "La app te guía para añadir estos disparadores en Atajos; iOS no permite que los cree directamente.", "Aplikazioak Lasterbideak-en abiarazle hauek gehitzen laguntzen dizu; iOSek ez du zuzenean sortzea onartzen.", "The app guides you through adding these triggers in Shortcuts; iOS does not allow apps to create them directly."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle(language == "eu" ? "Gehitu profila" : language == "en" ? "Add Profile" : "Añadir perfil")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(language == "eu" ? "Utzi" : language == "en" ? "Cancel" : "Cancelar") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(tr(language, "Añadir", "Gehitu", "Add")) {
                        if let profile = store.addProfile(named: name) {
                            onAdd(profile)
                            dismiss()
                        }
                    }
                    .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
        .presentationDetents([.medium, .large])
    }
}

private struct LevelRow: View {
    let title: String
    let symbol: String
    @Binding var value: Double

    var body: some View {
        VStack(spacing: 5) {
            HStack {
                Label(title, systemImage: symbol).font(.subheadline.weight(.medium))
                Spacer()
                Text("\(Int(value))%")
                    .font(.subheadline.monospacedDigit().weight(.semibold))
                    .foregroundStyle(.secondary)
            }
            Slider(value: $value, in: 0...100, step: 5)
        }
    }
}

private struct AutomationGuideView: View {
    @AppStorage("egoraTonua.language") private var language = "es"
    let profile: SoundProfile
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                Section(tr(language, "Tus automatizaciones", "Zure automatizazioak", "Your automations")) {
                    Text(triggerDescription)
                    instruction(1, "En Atajos, crea una automatización personal con uno de estos disparadores: ubicación al llegar/salir, Wi‑Fi seleccionada o dispositivo Bluetooth seleccionado.")
                    instruction(2, "Añade «Set Focus», selecciona Turn On y elige el Focus de este perfil. Para un perfil nuevo, crea antes el Focus en Ajustes.")
                    instruction(3, "Añade «Obtener volumen del perfil» para Timbre y usa su resultado como variable de Set Volume → Ringtone. Repite para Alertas → Alerts & System Sounds.")
                    if let media = profile.media {
                        instruction(4, "Para Media (\(media)%), usa otra acción «Obtener volumen del perfil» y conecta el resultado a Set Volume → Media.")
                    } else {
                        instruction(4, "La captura no muestra un valor de Media para esta regla; no he inventado uno.")
                    }
                    instruction(5, "Añade «egoeraTonua → Activar perfil» y selecciona \(localizedProfileName(profile, language: language)), para actualizar el perfil visible en la app.")
                }
                Section(tr(language, "Qué hace cada parte", "Zer egiten du atal bakoitzak", "What each part does")) {
                    Text("Atajos puede activar automatizaciones por ubicación, Wi‑Fi y Bluetooth. Set Focus activa el indicador de iOS, Set Volume aplica el sonido y egoeraTonua marca el perfil elegido.")
                    Text("La app guarda perfiles y los expone a Atajos, pero iOS requiere crear y autorizar cada automatización desde Atajos.")
                }
                Section {
                    Link(destination: URL(string: "shortcuts://")!) {
                        Label(tr(language, "Abrir Atajos", "Ireki Lasterbideak", "Open Shortcuts"), systemImage: "arrow.up.forward.app")
                    }
                }
            }
            .navigationTitle(language == "eu" ? "Automatizazioa" : language == "en" ? "Automation" : "Automatización")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) { Button(tr(language, "Listo", "Eginda", "Done")) { dismiss() } }
            }
        }
    }

    private func instruction(_ number: Int, _ text: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text("\(number)")
                .font(.caption.bold())
                .foregroundStyle(.white)
                .frame(width: 22, height: 22)
                .background(Color.accentColor, in: Circle())
            Text(text)
        }
        .padding(.vertical, 4)
    }

    private var triggerDescription: String {
        let es: String
        let eu: String
        let en: String
        switch profile.id {
        case "home":
            es = "Al llegar a Calle San Andrés, 4 o a Urbieta Kalea, 64."; eu = "Calle San Andrés, 4 edo Urbieta Kalea, 64 helbidera iristean."; en = "When arriving at Calle San Andrés, 4 or Urbieta Kalea, 64."
        case "work":
            es = "Al llegar a Work."; eu = "Work-era iristean."; en = "When arriving at Work."
        case "street":
            es = "Al salir de Work, Calle San Andrés, 4 o Paseo de García el de Nájera, 6."; eu = "Work, Calle San Andrés, 4 edo Paseo de García el de Nájera, 6 lekutik irtetean."; en = "When leaving Work, Calle San Andrés, 4, or Paseo de García el de Nájera, 6."
        default:
            es = "Configura un disparador de ubicación, Wi‑Fi o Bluetooth en Atajos."; eu = "Konfiguratu kokapen, Wi‑Fi edo Bluetooth abiarazle bat Lasterbideak-en."; en = "Set a location, Wi-Fi, or Bluetooth trigger in Shortcuts."
        }
        return tr(language, es, eu, en)
    }
}

private func tr(_ language: String, _ spanish: String, _ basque: String, _ english: String) -> String { language == "eu" ? basque : language == "en" ? english : spanish }
