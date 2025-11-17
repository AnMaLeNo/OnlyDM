import SwiftUI
import WebKit

struct WebView: UIViewRepresentable {
    let url: URL

    func makeUIView(context: Context) -> WKWebView {
        let contentController = WKUserContentController()

        let jsSource = """
        (function() {
            const DM_PREFIX = "https://www.instagram.com/direct/";
            const DM_INBOX = "https://www.instagram.com/direct/inbox/";
            const LOGIN_PREFIX = "https://www.instagram.com/accounts/login";

            function enforceDMOnly() {
                const href = window.location.href;

                if (href.startsWith(LOGIN_PREFIX)) {
                    return;
                }

                if (href.startsWith(DM_PREFIX)) {
                    return;
                }

                window.location.href = DM_INBOX;
            }

            enforceDMOnly();

            setInterval(enforceDMOnly, 500);
        })();
        """

        let userScript = WKUserScript(
            source: jsSource,
            injectionTime: .atDocumentEnd,
            forMainFrameOnly: true
        )
        contentController.addUserScript(userScript)

        let config = WKWebViewConfiguration()
        config.userContentController = contentController

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.scrollView.bounces = false
        webView.allowsBackForwardNavigationGestures = true

        let request = URLRequest(url: url)
        webView.load(request)

        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        // Rien à mettre ici pour l’instant
    }
}
