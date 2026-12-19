import SwiftUI
import WebKit

struct IslandWebView: UIViewRepresentable {
    let url: URL
    private let bridge = IslandBridgeHandler()

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.userContentController.add(bridge, name: "islandBridge")
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}

struct ContentView: View {
    var body: some View {
        IslandWebView(url: Bundle.main.url(forResource: "index", withExtension: "html")!)
            .ignoresSafeArea()
    }
}
