import { BreakpointType, BreakpointTypeEnum } from "utils";

@Preview
@Component

export struct KnowledgeMapContent{
  @Prop section:Section;
  // @State section:Section = {
  //   "title": "准备与学习",
  //   "brief": "加入HarmonyOS生态，注册成为开发者，通过HarmonyOS课程了解基本概念和基础知识，轻松开启HarmonyOS的开发旅程。",
  //   "materials": [
  //     {
  //       "subtitle": "HarmonyOS简介",
  //       "knowledgeBase": [
  //         {
  //           "type": "准备",
  //           "title": "注册账号"
  //         },
  //         {
  //           "type": "准备",
  //           "title": "实名认证"
  //         },
  //         {
  //           "type": "学习与获取证书",
  //           "title": "HarmonyOS第一课"
  //         },
  //         {
  //           "type": "学习与获取证书",
  //           "title": "HarmonyOS应用开发认证"
  //         }
  //       ]
  //     },
  //     {
  //       "subtitle": "赋能套件介绍",
  //       "knowledgeBase": [
  //         {
  //           "type": "指南",
  //           "title": "开发"
  //         },
  //         {
  //           "type": "指南",
  //           "title": "最佳实践"
  //         },
  //         {
  //           "type": "指南",
  //           "title": "API参考"
  //         },
  //         {
  //           "type": "指南",
  //           "title": "视频教程"
  //         },
  //         {
  //           "type": "指南",
  //           "title": "Codelabs"
  //         },
  //         {
  //           "type": "指南",
  //           "title": "FAQ"
  //         }
  //       ]
  //     }
  //   ]
  // }
  @StorageProp('currentBreakpoint') currentBreakpoint:string=BreakpointTypeEnum.MD;

  @Builder
  KnowledgeBlockLine(knowledgeItem:KnowledgeBaseItem){
    Row(){
      Image($r(TypeMapIcon[knowledgeItem.type]))
        .width(30)
        .height(30)
        .margin({right:8})
      Column(){
        Text(knowledgeItem.title)
          .fontSize(16)
          .fontWeight(500)

        Text(knowledgeItem.type)
          .fontSize(14)
          .fontWeight(400)
      }.alignItems(HorizontalAlign.Start)

      Blank()

      Image($r('app.media.ic_arrow'))
        .width(12)
        .height(24)
    }.width('100%')
    .height(64)
    .alignItems(VerticalAlign.Center)
  }

  @Builder
  knowledgeBlock(material:Material){
    Column(){
      Text(material.subtitle)
        .fontSize(16)
        .fontWeight(500)
        .margin({bottom:8})

      List({space:12}){

        ForEach(material.knowledgeBase,(item:KnowledgeBaseItem,index:number)=>{
          this.KnowledgeBlockLine(item)
        },(item:KnowledgeBaseItem,index:number)=>item.title+index)

      }
      .lanes(new BreakpointType<number>({sm:1,md:1,lg:2,xl:2}).getValue(this.currentBreakpoint))
      .backgroundColor(Color.White)
      .borderRadius(16)
      .padding({left:12,right:12})
      .divider({
        strokeWidth:0.5,
        startMargin:38,
        endMargin:0,
        color:'#828282'
      })

    }.width('100%')
    .margin({top:28})
    .alignItems(HorizontalAlign.Start)
  }
  build() {
    NavDestination(){
      Scroll(){
        Column(){
          Text(this.section.title)
            .fontSize(20)
            .fontWeight(700)
            .width('100%')

          Text(this.section.brief)
            .fontSize(12)
            .fontWeight(400)
            .margin({top:12})
            .fontColor(Color.Grey)

          ForEach(this.section.materials,(item:Material,index:number)=>{
            this.knowledgeBlock(item)
          },(item:Material,index:number)=>item.subtitle+index)

        }.width('100%')
        .height('100%')
        .padding(15)
        .backgroundColor('#DDDDDD')
      }.scrollBar(BarState.Auto)
      .scrollable(ScrollDirection.Vertical)
      .align(Alignment.TopStart)
    }

  }
}
export interface KnowledgeBaseItem{
  type:string;
  title:string;
}
interface Material{
  subtitle:string;
  knowledgeBase:KnowledgeBaseItem[];
}
export interface Section{
  title:string;
  brief:string;
  materials:Material[]
}
const TypeMapIcon: Record<string, string> = {
  '指南': 'app.media.ic_guide',
  '准备': 'app.media.ic_prepare',
  '学习与获取证书': 'app.media.ic_medals',
  '视频教程': 'app.media.ic_video',
}
