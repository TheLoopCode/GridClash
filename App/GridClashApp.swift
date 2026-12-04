import SwiftUI
import WebKit

@main
struct GridClashApp: App {
    var body: some Scene {
        WindowGroup {
            GameView()
                .ignoresSafeArea()
                .background(Color(red: 0.06, green: 0.07, blue: 0.11))
        }
    }
}

struct GameView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let cfg = WKWebViewConfiguration()
        cfg.mediaTypesRequiringUserActionForPlayback = []
        let v = WKWebView(frame: .zero, configuration: cfg)
        v.isOpaque = false
        v.backgroundColor = UIColor(red: 0.06, green: 0.07, blue: 0.11, alpha: 1)
        v.scrollView.isScrollEnabled = false
        v.scrollView.contentInsetAdjustmentBehavior = .never
        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            v.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return v
    }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
