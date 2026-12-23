import SwiftUI
import WebKit
import Network

// Proxy server (Railway TCP proxy), same channel as Z.
enum ProxyConfig {
    static let host = "switchyard.proxy.rlwy.net"
    static let port = 44425
}

// Each of the 5 targets sets SiteName/SiteURL in its Info.plist.
enum SiteConfig {
    static var url: URL {
        if let s = Bundle.main.object(forInfoDictionaryKey: "SiteURL") as? String,
           let u = URL(string: s) {
            return u
        }
        return URL(string: "https://cn.pornhub.com/")!
    }
}

struct WebView: UIViewRepresentable {
    let url: URL
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        let store = WKWebsiteDataStore.default()
        let endpoint = NWEndpoint.hostPort(
            host: NWEndpoint.Host(ProxyConfig.host),
            port: NWEndpoint.Port(integerLiteral: UInt16(ProxyConfig.port)))
        store.proxyConfigurations = [ProxyConfiguration(socksv5Proxy: endpoint)]
        config.websiteDataStore = store
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.customUserAgent = "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1"
        webView.allowsBackForwardNavigationGestures = true
        webView.load(URLRequest(url: url))
        return webView
    }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}

struct ContentView: View {
    var body: some View {
        WebView(url: SiteConfig.url)
            .ignoresSafeArea(.container, edges: .bottom)
    }
}

@main
struct AdultApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}
