#if canImport(UIKit)
import SwiftUI
import UIKit
import GoogleMobileAds

struct AdBannerView: UIViewRepresentable {
    
    func makeUIView(context: Context) -> BannerView {
        let banner = BannerView(adSize: AdSizeBanner)
        
        banner.adUnitID = "ca-app-pub-6156306005320653/8702853882"
        
        banner.rootViewController = UIApplication.shared
            .connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap { $0.windows }
            .first { $0.isKeyWindow }?
            .rootViewController
        
        if ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] != "1" {
            banner.load(Request())
        }
        
        return banner
    }

    func updateUIView(_ uiView: BannerView, context: Context) {}
}
#endif
