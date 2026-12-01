import { AbilityConstant, ConfigurationConstant, UIAbility, Want } from '@kit.AbilityKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { window } from '@kit.ArkUI';
import { ImageKnife } from '@ohos/imageknife';
import { AppUtil, LogUtil } from '@pura/harmony-utils';
import { UiConstants } from '../common/constants/AppConstants';
import { ContextHolder } from '../common/utils/ContextHolder';
import { AudioPlayerService } from '../services/AudioPlayerService';
import { getWindowInsetsStore, WindowInsetsStore } from '../store/WindowInsetsStore';

export default class EntryAbility extends UIAbility {
  onCreate(_want: Want, _launchParam: AbilityConstant.LaunchParam): void {
    ContextHolder.setContext(this.context);
    AppUtil.init(this.context);
    LogUtil.init(UiConstants.LOG_DOMAIN, UiConstants.LOG_TAG, true, true);
    void ImageKnife.getInstance().initFileCache(this.context, 256, 128 * 1024 * 1024);
    LogUtil.info('[EntryAbility] onCreate initialized');
  }

  onDestroy(): void {
    LogUtil.info('[EntryAbility] onDestroy releasing player and background tasks');
    void AudioPlayerService.getInstance().release();
    ContextHolder.clear();
  }

  onWindowStageCreate(windowStage: window.WindowStage): void {
    LogUtil.info('[EntryAbility] onWindowStageCreate');
    try {
      this.context.getApplicationContext().setColorMode(ConfigurationConstant.ColorMode.COLOR_MODE_DARK);
    } catch (err) {
      const bizErr: BusinessError = err as BusinessError;
      LogUtil.warn(`[EntryAbility] setColorMode warn code=${bizErr.code}`);
    }

    windowStage.loadContent('pages/Index', (err: BusinessError) => {
      if (err.code) {
        LogUtil.error(`[EntryAbility] loadContent failed code=${err.code} msg=${err.message}`);
        return;
      }
      this.setupImmersiveWindow(windowStage);
    });
  }

  private setupImmersiveWindow(windowStage: window.WindowStage): void {
    try {
      const mainWindow: window.Window = windowStage.getMainWindowSync();
      void mainWindow.setWindowLayoutFullScreen(true);
      const barProps: window.SystemBarProperties = {
        statusBarColor: '#00000000',
        navigationBarColor: '#00000000',
        statusBarContentColor: '#FFFFFF',
        navigationBarContentColor: '#FFFFFF'
      };
      void mainWindow.setWindowSystemBarProperties(barProps);

      const uiContext = mainWindow.getUIContext();
      const statusArea: window.AvoidArea = mainWindow.getWindowAvoidArea(window.AvoidAreaType.TYPE_SYSTEM);
      const navArea: window.AvoidArea = mainWindow.getWindowAvoidArea(window.AvoidAreaType.TYPE_NAVIGATION_INDICATOR);
      const insetsStore: WindowInsetsStore = getWindowInsetsStore();
      insetsStore.topSafeAreaVp = Math.max(24, uiContext.px2vp(statusArea.topRect.height));
      insetsStore.bottomSafeAreaVp = Math.max(12, uiContext.px2vp(navArea.bottomRect.height));

      mainWindow.on('avoidAreaChange', (data: window.AvoidAreaOptions) => {
        if (data.type === window.AvoidAreaType.TYPE_SYSTEM) {
          insetsStore.topSafeAreaVp = Math.max(24, uiContext.px2vp(data.area.topRect.height));
        } else if (data.type === window.AvoidAreaType.TYPE_NAVIGATION_INDICATOR) {
          insetsStore.bottomSafeAreaVp = Math.max(12, uiContext.px2vp(data.area.bottomRect.height));
        }
      });
    } catch (err) {
      const bizErr: BusinessError = err as BusinessError;
      LogUtil.warn(`[EntryAbility] setupImmersiveWindow warn code=${bizErr.code}`);
    }
  }

  onWindowStageDestroy(): void {
    LogUtil.info('[EntryAbility] onWindowStageDestroy');
  }

  onForeground(): void {
    LogUtil.info('[EntryAbility] onForeground');
  }

  onBackground(): void {
    LogUtil.info('[EntryAbility] onBackground');
  }
}
