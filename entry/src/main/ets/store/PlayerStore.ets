import { AppStorageV2 } from '@kit.ArkUI';
import { DataSourceMode, LyricLine, PlayMode, SongItem } from '../models/MusicModels';

@ObservedV2
export class PlayerStore {
  @Trace queue: SongItem[] = [];
  @Trace currentIndex: number = -1;
  @Trace isPlaying: boolean = false;
  @Trace isBuffering: boolean = false;
  @Trace playbackError: string = '';
  @Trace currentTimeMs: number = 0;
  @Trace durationMs: number = 0;
  @Trace playMode: PlayMode = PlayMode.LOOP_LIST;
  @Trace lyrics: LyricLine[] = [];
  @Trace activeLyricIndex: number = 0;
  @Trace favoriteIds: string[] = [];
  @Trace favoriteSongs: SongItem[] = [];
  @Trace recentSongs: SongItem[] = [];
  @Trace dataSourceMode: DataSourceMode = DataSourceMode.LOCAL_MOCK;

  get currentSong(): SongItem | null {
    if (this.currentIndex >= 0 && this.currentIndex < this.queue.length) {
      return this.queue[this.currentIndex];
    }
    return null;
  }

  isFavorite(songId: string): boolean {
    if (this.favoriteSongs.some((item: SongItem) => item.id === songId)) {
      return true;
    }
    return this.favoriteIds.indexOf(songId) !== -1;
  }
}

export function getPlayerStore(): PlayerStore {
  return AppStorageV2.connect(PlayerStore, 'GlobalPlayerStore', () => new PlayerStore())!;
}
