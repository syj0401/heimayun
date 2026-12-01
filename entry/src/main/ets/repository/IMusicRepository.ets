import { BannerItem, PlaylistItem, SongItem } from '../models/MusicModels';

export interface IMusicRepository {
  getBanners(): Promise<BannerItem[]>;
  getDailyRecommendSongs(): Promise<SongItem[]>;
  getRecommendPlaylists(): Promise<PlaylistItem[]>;
  getDiscoverCategories(): Promise<string[]>;
  getDiscoverSongsByCategory(category: string): Promise<SongItem[]>;
  getPlaylistDetail(playlistId: string): Promise<PlaylistItem | null>;
  getLyricRawText(song: SongItem): Promise<string>;
  searchSongs(keyword: string): Promise<SongItem[]>;
}
