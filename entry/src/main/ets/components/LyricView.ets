import { LyricLine } from '../models/MusicModels';

/**
 * 负责成员：成员 C（播放页、黑胶与歌词模块）
 * 任务：实现 LRC 逐行同步滚动、当前行居中放大高亮、手动拖动预览及静置自动回弹
 */
@ComponentV2
export struct LyricView {
  @Param lyrics: LyricLine[] = [];
  @Param activeIndex: number = 0;
  @Param onSeekLine: (timeMs: number) => void = () => {};

  build() {
    Column({ space: 10 }) {
      Text(`歌词视图占位（共 ${this.lyrics.length} 行，当前第 ${this.activeIndex + 1} 行 · 待成员C实现）`)
        .fontSize(13)
        .fontColor('#D1D5DB')
        .textAlign(TextAlign.Center)
      // TODO(成员C): 使用 List + Scroller 渲染 lyrics，点击行调用 this.onSeekLine(line.timeMs)
    }
    .width('100%')
    .height(300)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .padding(20)
  }
}
