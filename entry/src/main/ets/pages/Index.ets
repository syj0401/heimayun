import { RouteNames, UiConstants } from '../common/constants/AppConstants';
import { ContextHolder } from '../common/utils/ContextHolder';

@Entry
@ComponentV2
struct Index {
  private readonly pageStack: NavPathStack = new NavPathStack();

  aboutToAppear(): void {
    ContextHolder.setNavStack(this.pageStack);
    this.pageStack.replacePathByName(RouteNames.SPLASH, undefined, false);
  }

  build() {
    Navigation(this.pageStack) {
    }
    .width('100%')
    .height('100%')
    .mode(NavigationMode.Stack)
    .hideTitleBar(true)
    .hideNavBar(true)
    .backgroundColor(UiConstants.DARK_BG_ROOT)
  }
}
