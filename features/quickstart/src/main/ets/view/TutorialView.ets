import { BreakpointType, BreakpointTypeEnum } from 'utils';
import { ArticleClass } from '../model/ArticleClass';
import { bufferToString } from '../util/BufferUtil';


@Preview
@Component
export struct TutorialView{
  @State tutorialList: ArticleClass[] = [];
  @Consume('articlePathStack') articlePathStack: NavPathStack;
  @StorageProp('currentBreakpoint') currentBreakpoint:string=BreakpointTypeEnum.MD;

  getTutorialDataFromJson(){
    getContext(this).resourceManager.getRawFileContent('TutorialData.json').then((value)=>{
      this.tutorialList=JSON.parse(bufferToString(value.buffer)) as ArticleClass[];
    })
  }
  aboutToAppear(): void {
    this.getTutorialDataFromJson()
  }
  build() {
    Column(){
      Text('入门教程')
        .fontSize(20)
        .fontWeight(500)
        .textAlign(TextAlign.Start)
        .width('100%')
        .padding({left:10,top:10})

      List(){
        ForEach(
          this.tutorialList,
          (item:ArticleClass,index:number)=>{
            ListItem(){
              TutorialItem({ TutorialItem: item })
                .onClick(()=>{
                  this.articlePathStack.replacePathByName('articleDetail',item)
                })
            }
          },
          (item:ArticleClass,index:number)=>item.id)
      }
      .lanes(
        new BreakpointType<number>({sm:1,md:2,lg:3}).getValue(this.currentBreakpoint),
        new BreakpointType<number>({sm:0,md:12,lg:16}).getValue(this.currentBreakpoint)
      )
      .scrollBar(BarState.Off)
    }


  }
}

// @Preview
@Component
struct TutorialItem{
  // private title:string='step1 快速入门介绍'
  // private brief:string='本篇教程实现了快速入门一创建一个用于学习和了解HarmonyOS的程序'
  @Prop TutorialItem:ArticleClass
  build() {
    Row(){
      Column(){
        Text(this.TutorialItem.title)
          .width('100%')
          .height(19)
          .fontSize(17)
          .fontWeight(400)
          .textOverflow({overflow:TextOverflow.Ellipsis})
          .maxLines(1)

        Text(this.TutorialItem.brief)
          .width('100%')
          .height(32)
          .fontSize(15)
          .fontWeight(400)
          .textOverflow({overflow:TextOverflow.Ellipsis})
          .maxLines(2)
          .margin({top:8})
      }
      .height('100%')
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)
      .margin({right:12})


      Image($r(this.TutorialItem.imageSrc))
        .width(108)
        .height(64)
        .objectFit(ImageFit.Cover)
        .margin({left:6})
    }
    .width('100%')
    .height(88)
    .borderRadius(16)
    .backgroundColor(Color.White)
    .padding(12)
    .alignItems(VerticalAlign.Top)
  }
}

