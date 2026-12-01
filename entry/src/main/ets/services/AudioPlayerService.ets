import { FavoriteHelper, FavoriteToggleResult } from '../common/utils/FavoriteHelper';
import { PlayMode, SongItem } from '../models/MusicModels';
import { RepositoryFactory } from '../repository/RepositoryFactory';
import { getPlayerStore, PlayerStore } from '../store/PlayerStore';

/**
 * 负责成员：成员 B（核心播放引擎与系统后台模块）
 * 任务：封装 @kit.MediaKit (media.AVPlayer) 状态机、rawfile fdSrc 播放、网络流播放、
 *       audioInterrupt 音频焦点打断、AVSession 与 BackgroundTask 联动
 */
export class AudioPlayerService {
  private static instance: AudioPlayerService | undefined = undefined;

  private constructor() {}

  static getInstance(): AudioPlayerService {
    if (AudioPlayerService.instance === undefined) {
      AudioPlayerService.instance = new AudioPlayerService();
    }
    return AudioPlayerService.instance;
  }

  async restoreState(): Promise<void> {
    // TODO(成员B): 从 PreferenceService 恢复上次队列、播放进度、收藏记录与歌词（静默恢复，不自动出声）
    const store: PlayerStore = getPlayerStore();
    if (store.queue.length === 0) {
      const songs: SongItem[] = await RepositoryFactory.getMockRepository().getDailyRecommendSongs();
      if (songs.length > 0) {
        store.queue = songs;
        store.currentIndex = 0;
        store.durationMs = songs[0].durationMs;
      }
    }
  }

  async playSong(song: SongItem, replaceQueue?: SongItem[]): Promise<void> {
    const store: PlayerStore = getPlayerStore();
    if (replaceQueue !== undefined && replaceQueue.length > 0) {
      store.queue = [...replaceQueue];
      const idx: number = store.queue.findIndex((item: SongItem) => item.id === song.id);
      store.currentIndex = idx >= 0 ? idx : 0;
    } else {
      store.queue = [song];
      store.currentIndex = 0;
    }
    store.durationMs = song.durationMs;
    store.currentTimeMs = 0;
    store.isPlaying = true;
    // TODO(成员B): 驱动 AVPlayer 执行 reset -> 设置 fdSrc/url -> prepare -> play，并同步 AVSession 与后台任务
  }

  async playPlaylist(songs: SongItem[], startIndex: number = 0): Promise<void> {
    if (songs.length === 0) {
      return;
    }
    const safeIdx: number = Math.max(0, Math.min(startIndex, songs.length - 1));
    await this.playSong(songs[safeIdx], songs);
  }

  async togglePlayPause(): Promise<void> {
    const store: PlayerStore = getPlayerStore();
    if (store.currentSong === null) {
      return;
    }
    if (store.isPlaying) {
      await this.pause();
    } else {
      await this.play();
    }
  }

  async play(): Promise<void> {
    const store: PlayerStore = getPlayerStore();
    if (store.currentSong === null) {
      return;
    }
    store.isPlaying = true;
    // TODO(成员B): 调用 avPlayer.play() 并申请 AUDIO_PLAYBACK 长时任务
  }

  async pause(): Promise<void> {
    const store: PlayerStore = getPlayerStore();
    store.isPlaying = false;
    // TODO(成员B): 调用 avPlayer.pause() 并同步 AVSession 状态
  }

  async playNext(_fromCompletion: boolean = false): Promise<void> {
    const store: PlayerStore = getPlayerStore();
    if (store.queue.length === 0) {
      return;
    }
    store.currentIndex = (store.currentIndex + 1) % store.queue.length;
    store.currentTimeMs = 0;
    // TODO(成员B): 根据 PlayMode（列表循环/单曲循环/随机）计算下一首并重新加载 AVPlayer
  }

  async playPrevious(): Promise<void> {
    const store: PlayerStore = getPlayerStore();
    if (store.queue.length === 0) {
      return;
    }
    store.currentIndex = (store.currentIndex - 1 + store.queue.length) % store.queue.length;
    store.currentTimeMs = 0;
    // TODO(成员B): 切换上一首并重新加载 AVPlayer
  }

  async seek(targetMs: number): Promise<void> {
    const store: PlayerStore = getPlayerStore();
    store.currentTimeMs = Math.max(0, targetMs);
    // TODO(成员B): 调用 avPlayer.seek(targetMs, media.SeekMode.SEEK_CLOSEST) 并配合 seekDone 防抖
  }

  cyclePlayMode(): PlayMode {
    const store: PlayerStore = getPlayerStore();
    const next: PlayMode = (store.playMode + 1) % 3 as PlayMode;
    this.setPlayMode(next);
    return next;
  }

  setPlayMode(mode: PlayMode): void {
    getPlayerStore().playMode = mode;
    // TODO(成员B): 持久化播放模式并同步至 AVSession
  }

  toggleFavorite(song: SongItem): boolean {
    const store: PlayerStore = getPlayerStore();
    const res: FavoriteToggleResult = FavoriteHelper.toggle(store.favoriteSongs, store.favoriteIds, song);
    store.favoriteSongs = res.favoriteSongs;
    store.favoriteIds = res.favoriteIds;
    // TODO(成员B / 成员E): 联调 PreferenceService 持久化收藏列表并同步 AVSession
    return res.liked;
  }

  async removeFromQueue(index: number): Promise<void> {
    const store: PlayerStore = getPlayerStore();
    if (index < 0 || index >= store.queue.length) {
      return;
    }
    const updated: SongItem[] = [...store.queue];
    updated.splice(index, 1);
    store.queue = updated;
    if (updated.length === 0) {
      store.currentIndex = -1;
      store.isPlaying = false;
    } else if (store.currentIndex >= updated.length) {
      store.currentIndex = 0;
    }
    // TODO(成员B): 若删除的是当前播放曲目，处理 AVPlayer 切歌或重置
  }

  async clearQueue(): Promise<void> {
    const store: PlayerStore = getPlayerStore();
    store.queue = [];
    store.currentIndex = -1;
    store.isPlaying = false;
    store.currentTimeMs = 0;
    store.durationMs = 0;
    // TODO(成员B): 重置 AVPlayer、释放 rawFd 与停止后台长时任务
  }

  async release(): Promise<void> {
    // TODO(成员B): 在 EntryAbility.onDestroy() 时释放 AVPlayer、AVSession 与后台任务
  }
}
