import { CoverImage } from './CoverImage';

/**
 * 负责成员：成员 C（播放页、黑胶与歌词模块）
 * 任务：实现黑胶唱片持续旋转（暂停保持当前角度不回弹）与唱针平滑抬落动画
 */
@ComponentV2
export struct VinylRecordView {
  @Param coverUrl: string = '';
  @Param isPlaying: boolean = false;

  build() {
    Column({ space: 12 }) {
      Stack({ alignContent: Alignment.Center }) {
        Column()
          .width(220)
          .height(220)
          .borderRadius(110)
          .backgroundColor('#1E2028')
          .border({ width: 2, color: '#374151' })

        Stack() {
          CoverImage({ src: this.coverUrl, imageRadius: 72 })
        }
        .width(144)
        .height(144)
      }
      // TODO(成员C): 替换为黑胶纹理底图、累计角度旋转逻辑与唱针动效
      Text(this.isPlaying ? '黑胶唱片占位（播放中 · 待成员C实现旋转与唱针）' : '黑胶唱片占位（已暂停 · 待成员C实现）')
        .fontSize(12)
        .fontColor('#9CA3AF')
    }
    .width('100%')
    .height(300)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }
}
