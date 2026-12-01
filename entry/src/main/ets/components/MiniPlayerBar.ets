import { RouteNames, UiConstants } from '../common/constants/AppConstants';
import { ContextHolder } from '../common/utils/ContextHolder';
import { AudioPlayerService } from '../services/AudioPlayerService';
import { getPlayerStore, PlayerStore } from '../store/PlayerStore';
import { PlayQueueSheet } from './PlayQueueSheet';

/**
 * 负责成员：成员 E（迷你播放条、队列与「我的」模块）
 * 任务：完善迷你播放条（旋转缩略封面、歌名跑马灯、圆形进度环播放/暂停按钮与 bindSheet 队列抽屉）
 */
@ComponentV2
export struct MiniPlayerBar {
  @Local private playerStore: PlayerStore = getPlayerStore();
  @Local private showQueueSheet: boolean = false;
  private readonly playerService: AudioPlayerService = AudioPlayerService.getInstance();

  @Builder
  queueSheetBuilder() {
    PlayQueueSheet({
      onClose: () => {
        this.showQueueSheet = false;
      }
    })
  }

  build() {
    if (this.playerStore.currentSong !== null) {
      Row({ space: 12 }) {
        Column({ space: 2 }) {
          Text(this.playerStore.currentSong.title)
            .fontSize(14)
            .fontWeight(FontWeight.Medium)
            .fontColor('#FFFFFF')
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
          Text(`${this.playerStore.currentSong.artist} · 迷你栏占位（成员E）`)
            .fontSize(11)
            .fontColor('#9CA3AF')
            .maxLines(1)
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)

        Text(this.playerStore.isPlaying ? '暂停' : '播放')
          .fontSize(13)
          .fontColor(UiConstants.BRAND_PRIMARY)
          .padding(8)
          .onClick(() => {
            void this.playerService.togglePlayPause();
          })

        Text('队列')
          .fontSize(13)
          .fontColor('#D1D5DB')
          .padding(8)
          .onClick(() => {
            this.showQueueSheet = true;
          })
          .bindSheet($$this.showQueueSheet, this.queueSheetBuilder(), {
            height: '55%',
            dragBar: true,
            backgroundColor: '#16181F',
            showClose: false,
            onDisappear: () => {
              this.showQueueSheet = false;
            }
          })
      }
      .width('100%')
      .height(UiConstants.MINI_PLAYER_HEIGHT)
      .padding({ left: 16, right: 12 })
      .borderRadius(30)
      .backgroundColor('#EB1D1F28')
      .border({ width: 0.8, color: '#26FFFFFF' })
      .onClick(() => {
        ContextHolder.getNavStack()?.pushPathByName(RouteNames.PLAYER, undefined, true);
      })
    }
  }
}
