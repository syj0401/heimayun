import { RouteNames, UiConstants } from '../common/constants/AppConstants';
import { AudioPlayerService } from '../services/AudioPlayerService';
import { getWindowInsetsStore, WindowInsetsStore } from '../store/WindowInsetsStore';

@Builder
export function SplashPageBuilder() {
  SplashPage()
}

/**
 * 负责成员：成员 A（首页推荐与启动页模块）
 * 任务：完善品牌启动视觉、3 秒倒计时自动跳转与静默恢复历史播放状态
 */
@ComponentV2
struct SplashPage {
  @Local private insets: WindowInsetsStore = getWindowInsetsStore();
  private pathStack: NavPathStack = new NavPathStack();
  private timerId: number = -1;

  aboutToAppear(): void {
    void AudioPlayerService.getInstance().restoreState();
    // TODO(成员A): 完善 3 秒倒计时显示与跳过按钮动效
    this.timerId = setTimeout(() => {
      this.enterMain();
    }, 1500);
  }

  aboutToDisappear(): void {
    if (this.timerId !== -1) {
      clearTimeout(this.timerId);
      this.timerId = -1;
    }
  }

  private enterMain(): void {
    this.pathStack.replacePathByName(RouteNames.MAIN_SHELL, undefined, true);
  }

  build() {
    NavDestination() {
      Column({ space: 18 }) {
        Blank()
        Text('黑马云音乐')
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor('#FFFFFF')
        Text('团队开发骨架 · 启动页（成员A负责完善）')
          .fontSize(13)
          .fontColor('#9CA3AF')
        Button('跳过进入主页')
          .backgroundColor(UiConstants.BRAND_PRIMARY)
          .margin({ top: 12 })
          .onClick(() => {
            this.enterMain();
          })
        Blank()
      }
      .width('100%')
      .height('100%')
      .padding({ top: this.insets.topSafeAreaVp, bottom: this.insets.bottomSafeAreaVp })
      .backgroundColor(UiConstants.DARK_BG_ROOT)
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
    }
    .hideTitleBar(true)
    .onReady((ctx: NavDestinationContext) => {
      this.pathStack = ctx.pathStack;
    })
  }
}
