import { RouteNames, UiConstants } from '../common/constants/AppConstants';
import { ContextHolder } from '../common/utils/ContextHolder';
import { PlaylistNavParam } from '../models/MusicModels';
import { getWindowInsetsStore, WindowInsetsStore } from '../store/WindowInsetsStore';

/**
 * 负责成员：成员 A（首页推荐与本地曲库模块）
 * 任务：实现顶部搜索栏入口、Swiper 轮播图、金刚区快捷入口、每日推荐列表与 3 列精选歌单网格
 */
@ComponentV2
export struct RecommendPage {
  @Param onSwitchTab: (index: number) => void = () => {};
  @Local private insets: WindowInsetsStore = getWindowInsetsStore();

  build() {
    Column({ space: 16 }) {
      Text('推荐页骨架（成员A负责）')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FFFFFF')

      Text('TODO: 接入 RepositoryFactory 加载 Banner、每日推荐与精选歌单')
        .fontSize(13)
        .fontColor('#9CA3AF')
        .textAlign(TextAlign.Center)

      // 路由联调快捷入口（供全组验证页面跳转）
      Row({ space: 10 }) {
        Button('跳转搜索页')
          .backgroundColor('#232630')
          .onClick(() => {
            ContextHolder.getNavStack()?.pushPathByName(RouteNames.SEARCH, undefined, true);
          })

        Button('跳转歌单详情')
          .backgroundColor('#232630')
          .onClick(() => {
            const param: PlaylistNavParam = { playlistId: 'pl_sample_1' };
            ContextHolder.getNavStack()?.pushPathByName(RouteNames.PLAYLIST_DETAIL, param, true);
          })

        Button('跳转播放页')
          .backgroundColor(UiConstants.BRAND_PRIMARY)
          .onClick(() => {
            ContextHolder.getNavStack()?.pushPathByName(RouteNames.PLAYER, undefined, true);
          })
      }

      Button('切换到「歌单」Tab')
        .backgroundColor('#1E2028')
        .onClick(() => {
          this.onSwitchTab(2);
        })
    }
    .width('100%')
    .height('100%')
    .padding({ left: 16, right: 16, top: this.insets.topSafeAreaVp + 24 })
    .backgroundColor(UiConstants.DARK_BG_ROOT)
    .alignItems(HorizontalAlign.Center)
  }
}
