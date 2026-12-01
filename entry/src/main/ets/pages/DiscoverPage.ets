import { UiConstants } from '../common/constants/AppConstants';
import { getWindowInsetsStore, WindowInsetsStore } from '../store/WindowInsetsStore';

/**
 * 负责成员：成员 D（发现、歌单详情与在线搜索模块）
 * 任务：实现分类标签筛选、热播榜单列表、红心收藏按钮与请求乱序保护（LatestRequestGate）
 */
@ComponentV2
export struct DiscoverPage {
  @Local private insets: WindowInsetsStore = getWindowInsetsStore();

  build() {
    Column({ space: 14 }) {
      Text('发现页骨架（成员D负责）')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FFFFFF')
      Text('TODO: 加载分类标签与热歌榜单，接入 LatestRequestGate 防止快速切换分类结果错乱')
        .fontSize(13)
        .fontColor('#9CA3AF')
        .textAlign(TextAlign.Center)
    }
    .width('100%')
    .height('100%')
    .padding({ left: 20, right: 20, top: this.insets.topSafeAreaVp + 24 })
    .backgroundColor(UiConstants.DARK_BG_ROOT)
    .alignItems(HorizontalAlign.Center)
  }
}
