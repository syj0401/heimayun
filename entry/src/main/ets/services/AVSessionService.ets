import { PlayMode, SongItem } from '../models/MusicModels';

export interface AVSessionCommandHandler {
  onPlay: () => void;
  onPause: () => void;
  onPlayNext: () => void;
  onPlayPrevious: () => void;
  onSeek: (timeMs: number) => void;
  onSetLoopMode: (mode: PlayMode) => void;
}

/**
 * 负责成员：成员 B（核心播放引擎与系统后台模块）
 * 任务：接入 @kit.AVSessionKit，同步歌名/歌手/封面/播放进度，监听锁屏与蓝牙耳机播控指令
 */
export class AVSessionService {
  private static instance: AVSessionService | undefined = undefined;
  private handler: AVSessionCommandHandler | undefined = undefined;

  private constructor() {}

  static getInstance(): AVSessionService {
    if (AVSessionService.instance === undefined) {
      AVSessionService.instance = new AVSessionService();
    }
    return AVSessionService.instance;
  }

  setCommandHandler(handler: AVSessionCommandHandler): void {
    this.handler = handler;
  }

  async ensureSession(): Promise<void> {
    // TODO(成员B): 调用 avSession.createAVSession(ctx, 'HeimaCloudMusicSession', 'audio') 并 activate()
    if (this.handler !== undefined) {
      return;
    }
  }

  async syncMetadata(_song: SongItem, _durationMs: number): Promise<void> {
    // TODO(成员B): 调用 session.setAVMetadata() 同步封面、标题、歌手与时长
  }

  async syncPlaybackState(
    _isPlaying: boolean,
    _isBuffering: boolean,
    _positionMs: number,
    _playMode: PlayMode,
    _isFavorite: boolean
  ): Promise<void> {
    // TODO(成员B): 调用 session.setAVPlaybackState() 同步播放状态与时间戳
  }

  async release(): Promise<void> {
    // TODO(成员B): 取消事件监听并调用 session.deactivate() / session.destroy()
  }
}
