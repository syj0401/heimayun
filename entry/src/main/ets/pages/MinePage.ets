import { UiConstants } from '../common/constants/AppConstants';
import { getPlayerStore, PlayerStore } from '../store/PlayerStore';
import { getWindowInsetsStore, WindowInsetsStore } from '../store/WindowInsetsStore';

/**
 * 负责成员：成员 E（迷你播放条、队列与「我的」模块）
 * 任务：实现个人音乐统计卡片、本地/在线数据源热切换开关、「最近播放」与「我喜欢的」列表
 */
@ComponentV2
export struct MinePage {
  @Local private playerStore: PlayerStore = getPlayerStore();
  @Local private insets: WindowInsetsStore = getWindowInsetsStore();

  build() {
    Column({ space: 14 }) {
      Text('我的页面骨架（成员E负责）')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FFFFFF')
      Text(`当前收藏 ${this.playerStore.favoriteSongs.length} 首 · 队列 ${this.playerStore.queue.length} 首`)
        .fontSize(13)
        .fontColor('#D1D5DB')
      Text('TODO: 实现本地/在线曲库热切换开关、红心收藏列表与最近播放列表')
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
