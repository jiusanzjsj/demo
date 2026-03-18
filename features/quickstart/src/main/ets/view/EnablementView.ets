import { BreakpointType, BreakpointTypeEnum } from 'utils';
import { ArticleClass } from '../model/ArticleClass';
import { bufferToString } from '../util/BufferUtil';



@Preview
@Component
export struct EnablementView{
  @State enablementList: ArticleClass[] = [];
  @Consume('articlePathStack') articlePathStack: NavPathStack;
  @StorageProp('currentBreakpoint') currentBreakpoint:string=BreakpointTypeEnum.MD;

  getEnablementDataFromJson(){
    getContext(this).resourceManager.getRawFileContent('EnablementData.json').then((value)=>{
      this.enablementList=JSON.parse(bufferToString(value.buffer)) as ArticleClass[];
    })
  }
  aboutToAppear(): void {
    this.getEnablementDataFromJson()
  }
  build() {
    Column(){
      Text('赋能套件')
        .fontSize(20)
        .fontWeight(500)
        .width('100%')
        .textAlign(TextAlign.Start)
        .padding({left:10,top:10})

      Grid(){
        ForEach(this.enablementList,(item:ArticleClass,index:number)=>{
          GridItem(){
            EnableItem({ enablementItem: item })
              .onClick(()=>{
                this.articlePathStack.replacePathByName('articleDetail',item)
              })
          }
          .width(new BreakpointType<Length>({sm:160,md:164,lg:180}).getValue(this.currentBreakpoint))
        },(item:ArticleClass,index:number)=>item.id)
      }
      .columnsGap(new BreakpointType<Length>({sm:8,md:12,lg:16}).getValue(this.currentBreakpoint))
      .rowsTemplate('1fr')
      .columnsGap(8)
      .height(170)
      .scrollBar(BarState.Off)
      .padding({left:10,right:10})
    }
  }
}

// @Preview
@Component
struct EnableItem{
  @Prop enablementItem:ArticleClass
  build() {
    Column(){
      Image($r(this.enablementItem.imageSrc))
        .objectFit(ImageFit.Contain)
        .height(100)
        .width('100%')
        .borderRadius(10)


      Text(this.enablementItem.title)
        .height(20)
        .width('95%')
        .fontSize(16)
        .margin({left:10})

      Text(this.enablementItem.brief)
        .width('95%')
        .height(35)
        .fontSize(13)
        .margin({left:30,right:20,top:5})
        .maxLines(2)
        .textOverflow({ overflow:TextOverflow.Ellipsis })

    }.width(160)
    .height(170)
  }
}



