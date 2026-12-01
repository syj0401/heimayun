import { UiConstants } from '../common/constants/AppConstants';
import { LyricView } from '../components/LyricView';
import { VinylRecordView } from '../components/VinylRecordView';
import { AudioPlayerService } from '../services/AudioPlayerService';
import { getPlayerStore, PlayerStore } from '../store/PlayerStore';
import { getWindowInsetsStore, WindowInsetsStore } from '../store/WindowInsetsStore';

@Builder
export function PlayerPageBuilder() {
  PlayerPage()
}

/**
 * 负责成员：成员 C（播放页、黑胶与歌词模块）
 * 任务：实现封面高斯模糊背景、黑胶/歌词双态切换、Slider 防抖拖动、播放模式/上下曲/收藏/队列控制栏
 */
@ComponentV2
struct PlayerPage {
  @Local private playerStore: PlayerStore = getPlayerStore();
  @Local private insets: WindowInsetsStore = getWindowInsetsStore();
  @Local private showLyrics: boolean = false;
  private pathStack: NavPathStack = new NavPathStack();
  private readonly playerService: AudioPlayerService = AudioPlayerService.getInstance();

  build() {
    NavDestination() {
      Column({ space: 16 }) {
        Row() {
          Button('返回')
            .backgroundColor('#232630')
            .onClick(() => {
              this.pathStack.pop();
            })
          Text(this.playerStore.currentSong?.title ?? '全屏播放页骨架（成员C）')
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FFFFFF')
            .margin({ left: 12 })
            .layoutWeight(1)
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
        }
        .width('100%')

        Column() {
          if (!this.showLyrics) {
            VinylRecordView({
              coverUrl: this.playerStore.currentSong?.coverUrl ?? '',
              isPlaying: this.playerStore.isPlaying
            })
          } else {
            LyricView({
              lyrics: this.playerStore.lyrics,
              activeIndex: this.playerStore.activeLyricIndex,
              onSeekLine: (timeMs: number) => {
                void this.playerService.seek(timeMs);
              }
            })
          }
        }
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
        .onClick(() => {
          this.showLyrics = !this.showLyrics;
        })

        // TODO(成员C): 替换为带防抖的进度条 Slider 与完整底部播控栏
        Row({ space: 14 }) {
          Button('上一曲')
            .backgroundColor('#232630')
            .onClick(() => {
              void this.playerService.playPrevious();
            })
          Button(this.playerStore.isPlaying ? '暂停' : '播放')
            .backgroundColor(UiConstants.BRAND_PRIMARY)
            .onClick(() => {
              void this.playerService.togglePlayPause();
            })
          Button('下一曲')
            .backgroundColor('#232630')
            .onClick(() => {
              void this.playerService.playNext(false);
            })
        }
      }
      .width('100%')
      .height('100%')
      .padding({
        left: 16,
        right: 16,
        top: this.insets.topSafeAreaVp + 10,
        bottom: this.insets.bottomSafeAreaVp + 20
      })
      .backgroundColor(UiConstants.DARK_BG_ROOT)
    }
    .hideTitleBar(true)
    .onReady((ctx: NavDestinationContext) => {
      this.pathStack = ctx.pathStack;
    })
  }
}
