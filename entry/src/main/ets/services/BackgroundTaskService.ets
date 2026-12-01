/**
 * 负责成员：成员 B（核心播放引擎与系统后台模块）
 * 任务：接入 @kit.BackgroundTasksKit 与 wantAgent，在播放时申请 AUDIO_PLAYBACK 长时任务并做好防重入与释放
 */
export class BackgroundTaskService {
  private static instance: BackgroundTaskService | undefined = undefined;

  private constructor() {}

  static getInstance(): BackgroundTaskService {
    if (BackgroundTaskService.instance === undefined) {
      BackgroundTaskService.instance = new BackgroundTaskService();
    }
    return BackgroundTaskService.instance;
  }

  async startAudioBackgroundTask(): Promise<void> {
    // TODO(成员B): 构造 wantAgentInfo 并调用 backgroundTaskManager.startBackgroundRunning(..., AUDIO_PLAYBACK, ...)
  }

  async stopAudioBackgroundTask(): Promise<void> {
    // TODO(成员B): 停止长时任务 backgroundTaskManager.stopBackgroundRunning(ctx) 并重置运行标志位
  }
}
