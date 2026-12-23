import SwiftUI

@main
struct ReadFrogApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 18) {
                Label("Read Frog for Safari", systemImage: "globe")
                    .font(.title2.bold())

                Text("This app hosts the Read Frog Safari extension. It has no interface of its own.")
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Enable the extension").font(.headline)
                    Text("1. Open Settings → Apps → Safari → Extensions")
                    Text("2. Tap Read Frog and turn it on")
                    Text("3. Allow access on the websites you want to translate")
                    Text("4. Open Safari and use the Read Frog toolbar button")
                }
                .font(.subheadline)

                Spacer()
            }
            .padding(24)
            .navigationTitle("Read Frog")
        }
    }
}
