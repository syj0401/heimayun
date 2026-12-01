import { UiConstants } from '../common/constants/AppConstants';
import { MiniPlayerBar } from '../components/MiniPlayerBar';
import { getWindowInsetsStore, WindowInsetsStore } from '../store/WindowInsetsStore';
import { DiscoverPage } from './DiscoverPage';
import { MinePage } from './MinePage';
import { PlaylistsTabPage } from './PlaylistsTabPage';
import { RecommendPage } from './RecommendPage';

@Builder
export function MainShellPageBuilder() {
  MainShellPage()
}

@ComponentV2
struct MainShellPage {
  @Local private currentTabIndex: number = 0;
  @Local private insets: WindowInsetsStore = getWindowInsetsStore();

  private readonly tabsController: TabsController = new TabsController();

  private switchTab(index: number): void {
    this.currentTabIndex = index;
    this.tabsController.changeIndex(index);
  }

  @Builder
  tabBarItem(index: number, label: string, normalIcon: Resource, activeIcon: Resource) {
    Column({ space: 3 }) {
      SymbolGlyph(this.currentTabIndex === index ? activeIcon : normalIcon)
        .fontSize(21)
        .fontColor([this.currentTabIndex === index ? UiConstants.BRAND_PRIMARY : '#9CA3AF'])

      Text(label)
        .fontSize(10)
        .fontWeight(this.currentTabIndex === index ? FontWeight.Bold : FontWeight.Normal)
        .fontColor(this.currentTabIndex === index ? UiConstants.BRAND_PRIMARY : '#9CA3AF')
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }

  build() {
    NavDestination() {
      Stack({ alignContent: Alignment.Bottom }) {
        Column() {
          Tabs({
            barPosition: BarPosition.End,
            index: this.currentTabIndex,
            controller: this.tabsController
          }) {
            TabContent() {
              RecommendPage({
                onSwitchTab: (idx: number) => {
                  this.switchTab(idx);
                }
              })
            }
            .tabBar(this.tabBarItem(0, '推荐', $r('sys.symbol.house'), $r('sys.symbol.house_fill')))

            TabContent() {
              DiscoverPage()
            }
            .tabBar(this.tabBarItem(1, '发现', $r('sys.symbol.discover'), $r('sys.symbol.discover_fill')))

            TabContent() {
              PlaylistsTabPage()
            }
            .tabBar(this.tabBarItem(2, '歌单', $r('sys.symbol.music'), $r('sys.symbol.music_fill')))

            TabContent() {
              MinePage()
            }
            .tabBar(this.tabBarItem(3, '我的', $r('sys.symbol.person'), $r('sys.symbol.person_fill')))
          }
          .layoutWeight(1)
          .barHeight(UiConstants.TAB_BAR_HEIGHT)
          .barBackgroundColor('#13141B')
          .scrollable(false)
          .animationDuration(0)
          .onChange((index: number) => {
            this.currentTabIndex = index;
          })

          // Safe-area chin below tab bar
          Column()
            .width('100%')
            .height(this.insets.bottomSafeAreaVp)
            .backgroundColor('#13141B')
        }
        .width('100%')
        .height('100%')

        // Persistent floating MiniPlayerBar above the bottom Tabs
        Column() {
          MiniPlayerBar()
        }
        .width('100%')
        .padding({ left: 12, right: 12 })
        .margin({ bottom: UiConstants.TAB_BAR_HEIGHT + this.insets.bottomSafeAreaVp + 8 })
      }
      .width('100%')
      .height('100%')
      .backgroundColor(UiConstants.DARK_BG_ROOT)
    }
    .hideTitleBar(true)
    .onBackPressed(() => {
      if (this.currentTabIndex !== 0) {
        this.switchTab(0);
        return true;
      }
      return false;
    })
  }
}
