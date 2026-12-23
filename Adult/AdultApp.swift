import SwiftUI
import WebKit
import Network

// Proxy server (Railway TCP proxy), same channel as Z.
enum ProxyConfig {
    static let host = "switchyard.proxy.rlwy.net"
    static let port = 44425
}

struct Site: Identifiable, Hashable {
    let name: String
    let urlString: String
    var id: String { name }
    var url: URL { URL(string: urlString)! }
    var initial: String { String(name.prefix(1)) }
}

let sites: [Site] = [
    Site(name: "Pornhub", urlString: "https://cn.pornhub.com/"),
    Site(name: "XVideos", urlString: "https://www.xvideos.com/"),
    Site(name: "XNXX", urlString: "https://www.xnxx.com/"),
    Site(name: "SpankBang", urlString: "https://spankbang.com/"),
    Site(name: "xHamster", urlString: "https://xhamster.com/"),
    Site(name: "YouPorn", urlString: "https://www.youporn.com/"),
    Site(name: "RedTube", urlString: "https://www.redtube.com/"),
    Site(name: "Tube8", urlString: "https://www.tube8.com/"),
    Site(name: "PornMD", urlString: "https://www.pornmd.com/"),
    Site(name: "Eporner", urlString: "https://www.eporner.com/"),
    Site(name: "HQporner", urlString: "https://hqporner.com/"),
    Site(name: "Tnaflix", urlString: "https://www.tnaflix.com/"),
    Site(name: "Drtuber", urlString: "https://www.drtuber.com/"),
    Site(name: "Motherless", urlString: "https://motherless.com/"),
    Site(name: "ThisVid", urlString: "https://thisvid.com/"),
    Site(name: "Faphouse", urlString: "https://faphouse.com/"),
    Site(name: "Sexvid", urlString: "https://www.sexvid.xxx/"),
    Site(name: "Beeg", urlString: "https://beeg.com/"),
    Site(name: "Porntrex", urlString: "https://www.porntrex.com/"),
    Site(name: "HClips", urlString: "https://hclips.com/"),
    Site(name: "Empflix", urlString: "https://www.empflix.com/"),
    Site(name: "KeezMovies", urlString: "https://www.keezmovies.com/"),
    Site(name: "SunPorno", urlString: "https://www.sunporno.com/"),
    Site(name: "Nuvid", urlString: "https://www.nuvid.com/"),
]

let tileColors: [Color] = [
    .orange, .red, .blue, .purple, .pink, .teal,
    .indigo, .mint, .brown, .cyan, .green, .yellow,
]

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

struct SiteView: View {
    let site: Site
    var body: some View {
        WebView(url: site.url)
            .ignoresSafeArea(.container, edges: .bottom)
            .navigationTitle(site.name)
            .navigationBarTitleDisplayMode(.inline)
    }
}

struct ContentView: View {
    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16),
    ]
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(Array(sites.enumerated()), id: \.element.id) { index, site in
                        NavigationLink(value: site) {
                            VStack(spacing: 6) {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 14)
                                        .fill(tileColors[index % tileColors.count].gradient)
                                        .frame(width: 60, height: 60)
                                    Text(site.initial)
                                        .font(.system(size: 28, weight: .bold))
                                        .foregroundStyle(.white)
                                }
                                Text(site.name)
                                    .font(.caption)
                                    .foregroundStyle(.primary)
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.7)
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("A")
            .navigationDestination(for: Site.self) { site in
                SiteView(site: site)
            }
        }
    }
}

@main
struct AdultApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}
