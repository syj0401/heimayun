import { UiConstants } from '../common/constants/AppConstants';
import { getPlayerStore, PlayerStore } from '../store/PlayerStore';

/**
 * 负责成员：成员 E（迷你播放条、队列与「我的」模块）
 * 任务：实现当前播放队列半模态弹窗（切换播放模式、点击切歌、单条删除与清空确认弹窗）
 */
@ComponentV2
export struct PlayQueueSheet {
  @Param onClose: () => void = () => {};
  @Local private playerStore: PlayerStore = getPlayerStore();

  build() {
    Column({ space: 16 }) {
      Row() {
        Text(`当前播放队列 (${this.playerStore.queue.length})`)
          .fontSize(17)
          .fontWeight(FontWeight.Bold)
          .fontColor('#FFFFFF')
        Blank()
        Text('关闭')
          .fontSize(14)
          .fontColor(UiConstants.BRAND_PRIMARY)
          .onClick(() => {
            this.onClose();
          })
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 18 })

      // TODO(成员E): 展示队列歌曲列表、当前播放高亮、删除单曲及清空确认弹窗
      Text('播放队列抽屉占位（待成员E完善）')
        .fontSize(13)
        .fontColor('#9CA3AF')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#16181F')
  }
}
