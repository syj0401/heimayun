import { UiConstants } from '../common/constants/AppConstants';
import { MiniPlayerBar } from '../components/MiniPlayerBar';
import { getWindowInsetsStore, WindowInsetsStore } from '../store/WindowInsetsStore';

@Builder
export function SearchPageBuilder() {
  SearchPage()
}

/**
 * 负责成员：成员 D（发现、歌单详情与在线搜索模块）
 * 任务：实现搜索输入框、热门搜索标签、输入防抖 + LatestRequestGate 乱序保护与搜索结果点击播放
 */
@ComponentV2
struct SearchPage {
  @Local private insets: WindowInsetsStore = getWindowInsetsStore();
  @Local private keyword: string = '';
  private pathStack: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {
      Stack({ alignContent: Alignment.Bottom }) {
        Column({ space: 14 }) {
          Row({ space: 10 }) {
            Button('返回')
              .backgroundColor('#232630')
              .onClick(() => {
                this.pathStack.pop();
              })

            TextInput({ placeholder: '输入歌曲或歌手（成员D实现搜索）', text: this.keyword })
              .layoutWeight(1)
              .height(38)
              .backgroundColor('#1E2028')
              .fontColor('#FFFFFF')
              .placeholderColor('#6B7280')
              .onChange((val: string) => {
                this.keyword = val;
              })
          }
          .width('100%')

          Text('TODO: 接入 RepositoryFactory.getRepository().searchSongs() 与热搜标签')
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
    })
  }
}
