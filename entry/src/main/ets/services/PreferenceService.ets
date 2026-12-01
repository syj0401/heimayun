import { DataSourceMode, PersistedPlaybackState, SongItem } from '../models/MusicModels';

/**
 * 负责成员：成员 E（持久化与「我的」模块）
 * 任务：使用 PreferencesUtil(@pura/harmony-utils) 或 @kit.ArkData preferences 持久化播放状态、收藏与数据源偏好
 */
export class PreferenceService {
  private static instance: PreferenceService | undefined = undefined;

  private constructor() {}

  static getInstance(): PreferenceService {
    if (PreferenceService.instance === undefined) {
      PreferenceService.instance = new PreferenceService();
    }
    return PreferenceService.instance;
  }

  savePlaybackState(_state: PersistedPlaybackState): void {
    // TODO(成员E): 序列化并写入播放队列、索引、进度与播放模式
  }

  loadPlaybackState(): PersistedPlaybackState | null {
    // TODO(成员E): 读取并反序列化上次退出时的播放状态
    return null;
  }

  saveDataSourceMode(_mode: DataSourceMode): void {
    // TODO(成员E): 保存数据源模式（LOCAL_MOCK / ONLINE_API）
  }

  loadDataSourceMode(): DataSourceMode {
    // TODO(成员E): 读取数据源模式，默认返回 DataSourceMode.LOCAL_MOCK
    return DataSourceMode.LOCAL_MOCK;
  }

  saveFavoriteIds(_ids: string[]): void {
    // TODO(成员E): 保存收藏歌曲 ID 列表
  }

  loadFavoriteIds(): string[] {
    // TODO(成员E): 读取收藏歌曲 ID 列表
    return [];
  }

  saveFavoriteSongs(_songs: SongItem[]): void {
    // TODO(成员E): 保存完整收藏歌曲列表
  }

  loadFavoriteSongs(): SongItem[] {
    // TODO(成员E): 读取完整收藏歌曲列表
    return [];
  }

  saveRecentSongs(_songs: SongItem[]): void {
    // TODO(成员E): 保存最近播放记录
  }

  loadRecentSongs(): SongItem[] {
    // TODO(成员E): 读取最近播放记录
    return [];
  }
}
