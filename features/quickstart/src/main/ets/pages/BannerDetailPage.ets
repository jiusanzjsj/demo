import { BannerClass } from "../model/BannerClass"
import { webview } from "@kit.ArkWeb"

@Component

export  struct BannerDetailPage{
  @State bannerDetail:BannerClass|null = null
  @State webViewController:webview.WebviewController = new webview.WebviewController();
  @Consume('articlePathStack') articlePathStack: NavPathStack;

  aboutToAppear(): void {
    this.bannerDetail = this.articlePathStack.getParamByName('bannerDetailPage')[0] as BannerClass
  }
  build() {
    NavDestination(){
      Column(){
        Web({src:this.bannerDetail?.url,controller:this.webViewController})
          .darkMode(WebDarkMode.Auto)
          .zoomAccess(true)
          .fileAccess(true)
          .domStorageAccess(true)
          .mixedMode(MixedMode.All)
          .cacheMode(CacheMode.None)
          .javaScriptAccess(true)
          .width('100%')
          .layoutWeight(1)
      }
    }
  }
}