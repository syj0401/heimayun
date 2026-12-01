import { UiConstants } from '../common/constants/AppConstants';
import { getWindowInsetsStore, WindowInsetsStore } from '../store/WindowInsetsStore';

/**
 * 负责成员：成员 D（发现、歌单详情与在线搜索模块）
 * 任务：实现 2 列歌单广场卡片网格，点击携带 PlaylistNavParam 跳转 PlaylistDetailPage
 */
@ComponentV2
export struct PlaylistsTabPage {
  @Local private insets: WindowInsetsStore = getWindowInsetsStore();

  build() {
    Column({ space: 14 }) {
      Text('歌单广场骨架（成员D负责）')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FFFFFF')
      Text('TODO: 从 RepositoryFactory 获取歌单列表并实现网格展示与详情跳转')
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
