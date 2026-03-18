import { KnowledgeMapContent, Section } from "../view/KnowledgeMapContent";
import { BarItemType, NavBarltem } from "../view/NavBarltem";
import { BusinessError } from "@kit.BasicServicesKit";
import util from '@ohos.util';
@Component

export struct KnowledgeMap{
  @State navBarList:BarItemType[]=[
    { order: '01', title: '准备与学习' },
    { order: '02', title: '构建应用' },
    { order: '03', title: '应用测试' },
    { order: '04', title: '上架' },
    { order: '05', title: '运营增长' },
    { order: '06', title: '商业变现' },
    { order: '07', title: '更多' }
  ];
  @State currentNavBarIndex:number = -1
  @State sections:Section[]=[]
  @Provide('knowledgeMapPageStack') knowledgeMapPageStack: NavPathStack = new NavPathStack();
  private getSections(){
    try {
      getContext(this).resourceManager.getRawFileContent("MapData.json", (error: BusinessError, value: Uint8Array) => {
        const textDecoder = util.TextDecoder.create("utf-8");
        const res = textDecoder.decodeWithStream(value, { stream: false });
        this.sections = JSON.parse(res);
      });
    } catch (error) {
      console.error(`callback getRawFileContent failed, error is ${JSON.stringify(error)}`)
    }
  }

  @Builder
  PageMap(name:string){
    if (name == 'KnowledgeMapContent'){
      KnowledgeMapContent({section:this.sections[this.currentNavBarIndex]})
    }
  }

  aboutToAppear(): void {
    this.getSections()
  }
  build() {
    Navigation(this.knowledgeMapPageStack){
      Column(){
        Text('知识地图')
          .fontSize(24)
          .fontWeight(700)
          .width('100%')
          .textAlign(TextAlign.Start)

        Image($r('app.media.knowledge_map_banner'))
          .width('100%')
          .borderRadius(16)
          .margin(12)

        Text('通过循序渐进的学习路径，无经验和有经验的开发者都可以轻松掌握ArkTS语言声明式开发范式，体验更简洁、更友好的HarmonyOS应用开发旅程。')
          .fontSize(15)
          .fontWeight(400)
          .fontColor(Color.Grey)

        List({space:12}){
          ForEach(this.navBarList,(item:BarItemType,index:number)=>{
            ListItem(){
              NavBarltem({navBar:item,currentNavBarIndex:this.currentNavBarIndex})
            }
          },(item:BarItemType,index:number)=>item.order)
        }

      }.width('100%')
      .height('100%')
      .padding(12)
    }.hideTitleBar(true)
    .navDestination(this.PageMap)
    .mode(NavigationMode.Auto)

  }
}