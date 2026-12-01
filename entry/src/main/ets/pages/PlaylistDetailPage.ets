import { UiConstants } from '../common/constants/AppConstants';
import { MiniPlayerBar } from '../components/MiniPlayerBar';
import { PlaylistNavParam } from '../models/MusicModels';
import { getWindowInsetsStore, WindowInsetsStore } from '../store/WindowInsetsStore';

@Builder
export function PlaylistDetailPageBuilder() {
  PlaylistDetailPage()
}

/**
 * 负责成员：成员 D（发现、歌单详情与在线搜索模块）
 * 任务：实现沉浸式封面模糊头部、吸顶「播放全部」操作条与歌曲列表高亮
 */
@ComponentV2
struct PlaylistDetailPage {
  @Local private insets: WindowInsetsStore = getWindowInsetsStore();
  @Local private playlistId: string = '';
  private pathStack: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {
      Stack({ alignContent: Alignment.Bottom }) {
        Column({ space: 14 }) {
          Row() {
            Button('返回')
              .backgroundColor('#232630')
              .onClick(() => {
                this.pathStack.pop();
              })
            Text('歌单详情骨架（成员D负责）')
              .fontSize(17)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFFFFF')
              .margin({ left: 12 })
          }
          .width('100%')

          Text(`当前接收参数 playlistId = ${this.playlistId || '无'}`)
            .fontSize(13)
            .fontColor('#9CA3AF')
          Text('TODO: 加载歌单详情、渲染模糊头图、播放全部与歌曲列表')
            .fontSize(13)
            .fontColor('#9CA3AF')
        }
        .width('100%')
        .height('100%')
        .padding({ left: 16, right: 16, top: this.insets.topSafeAreaVp + 10 })
        .alignItems(HorizontalAlign.Start)

        Column() {
          MiniPlayerBar()
        }
        .width('100%')
        .padding({ left: 12, right: 12 })
        .margin({ bottom: this.insets.bottomSafeAreaVp + 10 })
      }
      .width('100%')
      .height('100%')
      .backgroundColor(UiConstants.DARK_BG_ROOT)
    }
    .hideTitleBar(true)
    .onReady((ctx: NavDestinationContext) => {
      this.pathStack = ctx.pathStack;
      const param: PlaylistNavParam | undefined = ctx.pathInfo.param as PlaylistNavParam | undefined;
      this.playlistId = param?.playlistId ?? '';
    })
  }
}
