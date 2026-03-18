import { BreakpointType, BreakpointTypeEnum } from "utils";
import { BannerClass } from "../model/BannerClass";
import { bufferToString } from "../util/BufferUtil";

@Preview
@Component
export struct Banner{
  @State bannerList:BannerClass[] = [];
  // @Provide('articlePathStack') articlePathStack: NavPathStack = new NavPathStack();
  @Consume('articlePathStack') articlePathStack : NavPathStack;
  @StorageProp('currentBreakpoint') currentBreakpoint:string=BreakpointTypeEnum.MD;

  getBannerDataFromJson(){
    getContext(this).resourceManager.getRawFileContent('BannerData.json').then((value)=>{
        this.bannerList=JSON.parse(bufferToString(value.buffer)) as BannerClass[];
    })
  }
  aboutToAppear(): void {
    this.getBannerDataFromJson()
  }

  build() {
    Swiper(){
      ForEach(
        this.bannerList, (item:BannerClass, index:number)=>{
          Image($r(item.imageSrc))
            .objectFit(ImageFit.Contain)
            .width('100%')
            .padding({left:6,right:6,top:6,bottom:6})
            .borderRadius(16)
            .onClick(()=>{
              this.articlePathStack.pushPathByName('bannerDetailPage',item)
            })
        }, (item:BannerClass,index:number)=>item.id)
    }.autoPlay(true)
    .loop(true)
    .indicator(new DotIndicator().color('#ff008000').selectedColor('#ffff0000'))
    .displayCount(new BreakpointType({sm:1,md:2,lg:2}).getValue(this.currentBreakpoint))
    .displayMode(SwiperDisplayMode.Stretch)
    .nextMargin(new BreakpointType<Length>({sm:0,md:12,lg:266}).getValue(this.currentBreakpoint))
  }
}
