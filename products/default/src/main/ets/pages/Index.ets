import { CourseLearning } from 'learning';
import { KnowledgeMap } from 'map';
import { QuickStartPage } from 'quickstart';
import { BreakpointSystem, BreakpointTypeEnum } from 'utils';

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';
  @State currentIndex: number = 0;
  private tabController: TabsController = new TabsController();
  private breakpointSystem: BreakpointSystem = new BreakpointSystem();
  @StorageProp('currentBreakpoint') currentBreakpoint:string=BreakpointTypeEnum.MD;


  aboutToAppear(): void {
    this.breakpointSystem.register()
  }

  aboutToDisappear(): void {
    this.breakpointSystem.unregister()
  }

  @Builder
  tabBarBuilder(title: string, targetIndex: number, selectIcon: Resource, unselectIcon: Resource) {
    Column() {
      Image(this.currentIndex == targetIndex ? selectIcon : unselectIcon)
        .width(24)
        .height(24)
      Text(title)
        .fontSize(10)
        .fontWeight(500)
        .lineHeight(14)
        .textAlign(TextAlign.Center)
        .fontColor(this.currentIndex == targetIndex ? '#0a59f7' : '#888888')
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .onClick(() => {
      this.currentIndex = targetIndex
      this.tabController.changeIndex(targetIndex)
    })
  }

  build() {
    Column() {

      Tabs({ barPosition:this.currentBreakpoint==BreakpointTypeEnum.LG?BarPosition.Start:BarPosition.End, controller: this.tabController }) {
        TabContent() {
          QuickStartPage()
        }.tabBar(this.tabBarBuilder('快速入门', 0, $r('app.media.ic_01_on'), $r('app.media.ic_01_off')))

        TabContent() {
          CourseLearning()
        }.tabBar(this.tabBarBuilder('课程学习', 1, $r('app.media.ic_02_on'), $r('app.media.ic_02_off')))

        TabContent() {
          KnowledgeMap()
        }.tabBar(this.tabBarBuilder('知识地图', 2, $r('app.media.ic_03_on'), $r('app.media.ic_03_off')))
      }.vertical(this.currentBreakpoint==BreakpointTypeEnum.LG?true:false)
    }
  }
}