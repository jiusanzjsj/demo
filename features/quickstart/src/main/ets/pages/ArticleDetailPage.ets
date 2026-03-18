import { ArticleClass } from "../model/ArticleClass"
import { webview } from "@kit.ArkWeb";

@Component

export struct ArticleDetailPage{
  @State articleDetail:ArticleClass|null = null;
  @State webViewController:webview.WebviewController = new webview.WebviewController()
  @Consume('articlePathStack') articlePathStack: NavPathStack;
  aboutToAppear(): void {
    this.articleDetail = this.articlePathStack.getParamByName('articleDetail')[0] as ArticleClass
  }
  build() {
    NavDestination(){
      Column(){
        Row(){
          Image($r('app.media.ic_back'))
            .width(40)
            .height(40)
            .onClick(()=>{
                this.articlePathStack.pop()
            })
          Text(this.articleDetail?.title)
            .fontSize(20)
            .fontWeight(700)
            .textAlign(TextAlign.Start)
            .width('80%')
            .textOverflow({overflow:TextOverflow.Ellipsis})
            .maxLines(1)
            .margin({left:10})
        }.width('100%')
        .height(56)
        .justifyContent(FlexAlign.SpaceBetween)

        WebComponent({articleDetail:this.articleDetail,webviewController:this.webViewController})
      }.width('100%')
      .height('100%')
      .padding({left:15,right:15})
      .justifyContent(FlexAlign.SpaceBetween)
    }.hideTitleBar(true)

  }
}

@Component
struct WebComponent{
  @Prop articleDetail:ArticleClass | null;
  @Prop webviewController:WebviewController;
  build() {
    NavDestination(){
      Column(){
        Web({src:this.articleDetail?.webUrl,controller:this.webviewController})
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