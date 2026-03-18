@Preview
@Component

export struct NavBarltem{
  // @State navBar:BarItemType={
  //   order:'01',
  //   title:'学习准备'
  // }
  @Prop navBar:BarItemType;
  @Consume('knowledgeMapPageStack') knowledgeMapPageStack: NavPathStack;
  @Link currentNavBarIndex:number;
  build() {
  Row(){
    Text(this.navBar.order)
      .fontSize(21)
      .fontWeight(700)
      .margin({right:6})

    Text(this.navBar.title)
      .fontSize(16)
      .fontWeight(500)

    Blank()

    Image($r('app.media.ic_video'))
      .width(12)
      .height(24)
    }.width('100%')
    .height(48)
    .padding({left:12,right:12})
    .onClick(()=>{
      const index = Number(this.navBar.order)-1;
      this.currentNavBarIndex = index
      this.knowledgeMapPageStack.replacePath({name:'KnowledgeMapContent'})

    })
    .backgroundColor(this.currentNavBarIndex==Number(this.navBar.order)-1?'#1A0A59F7':Color.Transparent)
  }

}
export interface BarItemType{
  order:string;
  title:string;
}