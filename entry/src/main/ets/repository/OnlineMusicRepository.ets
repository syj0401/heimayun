import { BannerItem, PlaylistItem, SongItem } from '../models/MusicModels';
import { IMusicRepository } from './IMusicRepository';
import { MockMusicRepository } from './MockMusicRepository';

/**
 * 负责成员：成员 D（发现、歌单、搜索与在线 API）
 * 任务：基于 HttpClient(@ohos/axios) 接入公开在线音乐 API（如 iTunes Search API + LRCLIB）
 */
export class OnlineMusicRepository implements IMusicRepository {
  private readonly fallbackRepo: MockMusicRepository = new MockMusicRepository();

  async getBanners(): Promise<BannerItem[]> {
    // TODO(成员D): 拉取在线 Banner 数据，异常时可回退本地
    return await this.fallbackRepo.getBanners();
  }

  async getDailyRecommendSongs(): Promise<SongItem[]> {
    // TODO(成员D): 调用 HttpClient 请求在线推荐曲目并映射为 SongItem[]
    return await this.fallbackRepo.getDailyRecommendSongs();
  }

  async getRecommendPlaylists(): Promise<PlaylistItem[]> {
    // TODO(成员D): 拉取在线歌单并缓存
    return await this.fallbackRepo.getRecommendPlaylists();
  }

  async getDiscoverCategories(): Promise<string[]> {
    // TODO(成员D): 返回在线发现页分类
    return ['华语热歌', '欧美流行', '粤语经典', '纯音'];
  }

  async getDiscoverSongsByCategory(_category: string): Promise<SongItem[]> {
    // TODO(成员D): 按分类请求在线榜单曲目
    return await this.fallbackRepo.getDailyRecommendSongs();
  }

  async getPlaylistDetail(playlistId: string): Promise<PlaylistItem | null> {
    // TODO(成员D): 查询在线歌单详情
    return await this.fallbackRepo.getPlaylistDetail(playlistId);
  }

  async getLyricRawText(song: SongItem): Promise<string> {
    // TODO(成员D): 请求在线歌词接口（如 LRCLIB）并适配试听时长
    return `[00:00.00]${song.title} - 在线歌词待接入（成员D）`;
  }

  async searchSongs(keyword: string): Promise<SongItem[]> {
    // TODO(成员D): 调用在线搜索接口检索歌曲
    return await this.fallbackRepo.searchSongs(keyword);
  }
}
