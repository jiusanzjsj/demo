import { ArticleClass } from '../model/ArticleClass';
import { BannerClass } from '../model/BannerClass';
import { Banner } from '../view/Banner';
import { EnablementView } from '../view/EnablementView';
import { TutorialView } from '../view/TutorialView';
import { ArticleDetailPage } from './ArticleDetailPage';
import { BannerDetailPage } from './BannerDetailPage';


@Component
export struct QuickStartPage {
  @State message: string = '快速入门';
  @Provide('articlePathStack') articlePathStack: NavPathStack = new NavPathStack();

  @Builder
  quickStartRouter(name:string,param?:ArticleClass|BannerClass){
    if(name=='articleDetail'){
      ArticleDetailPage()
    }else if(name == 'bannerDetailPage'){
      BannerDetailPage()
    }
  }
  build() {
  Navigation(this.articlePathStack){
    Column() {
      Text(this.message)
        .fontSize(30)
        .fontWeight(FontWeight.Bold)
        .width('100%')
        .margin({left:20})

      Scroll(){
        Column(){
          Banner()
          EnablementView()
          TutorialView()
        }
      }.scrollBar(BarState.Off)
      .align(Alignment.TopStart)


    }
    .height('100%')
    .width('100%')
  }.hideTitleBar(true)
    .navDestination(this.quickStartRouter)
    .mode(NavigationMode.Stack)
  }
}











