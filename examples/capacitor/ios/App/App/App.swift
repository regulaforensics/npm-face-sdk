import SwiftUI
import Capacitor

@main
struct DemoApp: App {
    var body: some Scene {
        WindowGroup {
            CapacitorView().ignoresSafeArea()
        }
    }
}

struct CapacitorView: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> CAPBridgeViewController { CAPBridgeViewController() }
    func updateUIViewController(_ controller: CAPBridgeViewController, context: Context) {}
}
