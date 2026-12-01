import { SongItem } from '../../models/MusicModels';

export interface FavoriteReconcileResult {
  favoriteSongs: SongItem[];
  favoriteIds: string[];
  unresolvedIds: string[];
}

export interface FavoriteToggleResult {
  liked: boolean;
  favoriteSongs: SongItem[];
  favoriteIds: string[];
}

/**
 * 负责成员：成员 E（收藏、最近播放与持久化模块）
 * 任务：实现收藏列表去重合并、旧 ID 兼容迁移与红心切换逻辑
 */
export class FavoriteHelper {
  static reconcile(
    savedSongs: SongItem[],
    savedIds: string[],
    _candidatePools: SongItem[][]
  ): FavoriteReconcileResult {
    // TODO(成员E): 合并已保存歌曲与历史收藏 ID，保留未解析的 ID 防止丢失
    return {
      favoriteSongs: [...savedSongs],
      favoriteIds: [...savedIds],
      unresolvedIds: []
    };
  }

  static toggle(
    currentSongs: SongItem[],
    _currentIds: string[],
    target: SongItem
  ): FavoriteToggleResult {
    // TODO(成员E): 切换目标歌曲收藏状态，并保留未解析的遗留 ID
    const songs: SongItem[] = [...currentSongs];
    const idx: number = songs.findIndex((item: SongItem) => item.id === target.id);
    let liked: boolean = false;
    if (idx >= 0) {
      songs.splice(idx, 1);
      liked = false;
    } else {
      songs.unshift(target);
      liked = true;
    }
    return {
      liked: liked,
      favoriteSongs: songs,
      favoriteIds: songs.map((item: SongItem) => item.id)
    };
  }
}
