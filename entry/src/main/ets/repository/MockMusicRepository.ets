import { AudioSourceType, BannerItem, PlaylistItem, SongItem } from '../models/MusicModels';
import { IMusicRepository } from './IMusicRepository';

/**
 * 负责成员：成员 A（首页推荐与本地曲库）
 * 任务：完善本地 Mock 歌单、Banner、分类筛选与 rawfile 歌词读取逻辑
 */
export class MockMusicRepository implements IMusicRepository {
  private readonly sampleSongs: SongItem[] = [
    {
      id: 'local_blinding_lights',
      title: 'Blinding Lights',
      artist: 'The Weeknd',
      album: 'After Hours',
      coverUrl: 'local://cover_blinding_lights',
      audioUrl: 'audio/blinding_lights.flac',
      sourceType: AudioSourceType.RAWFILE,
      lyricUrl: 'lyrics/blinding_lights.lrc',
      durationMs: 200040,
      category: '流行'
    }
    // TODO(成员A): 补充 rawfile/audio/midnight_lofi.wav、morning_piano.wav 等曲目数据
  ];

  private readonly samplePlaylists: PlaylistItem[] = [
    {
      id: 'pl_sample_1',
      name: '示例精选歌单（待成员A完善）',
      coverUrl: 'local://cover_blinding_lights',
      playCountText: '100万',
      description: '骨架占位歌单，请成员A补充更多分类歌单与描述。',
      tags: ['流行', '示例'],
      songs: this.sampleSongs
    }
  ];

  async getBanners(): Promise<BannerItem[]> {
    // TODO(成员A): 返回首页轮播图数据（可使用 local://banner_1 ~ banner_3）
    return [
      {
        id: 'bn_1',
        title: '黑马云音乐 · 团队协作骨架',
        subtitle: '成员A请在此补充轮播图与跳转逻辑',
        imageUrl: 'local://banner_1',
        targetType: 'playlist',
        targetId: 'pl_sample_1'
      }
    ];
  }

  async getDailyRecommendSongs(): Promise<SongItem[]> {
    // TODO(成员A): 返回每日推荐曲目列表
    return this.sampleSongs;
  }

  async getRecommendPlaylists(): Promise<PlaylistItem[]> {
    // TODO(成员A): 返回推荐歌单列表
    return this.samplePlaylists;
  }

  async getDiscoverCategories(): Promise<string[]> {
    // TODO(成员A): 返回发现页分类标签
    return ['全部', '流行', '电子', '纯音'];
  }

  async getDiscoverSongsByCategory(_category: string): Promise<SongItem[]> {
    // TODO(成员A): 按分类过滤本地曲目
    return this.sampleSongs;
  }

  async getPlaylistDetail(playlistId: string): Promise<PlaylistItem | null> {
    // TODO(成员A): 根据 playlistId 查询歌单详情
    for (let i = 0; i < this.samplePlaylists.length; i++) {
      if (this.samplePlaylists[i].id === playlistId) {
        return this.samplePlaylists[i];
      }
    }
    return null;
  }

  async getLyricRawText(_song: SongItem): Promise<string> {
    // TODO(成员A): 使用 ContextHolder.getContext().resourceManager.getRawFileContent(song.lyricUrl)
    //              配合 util.TextDecoder.create('utf-8') 读取 rawfile 歌词文本
    return '[00:00.00]歌词读取待实现（成员A）';
  }

  async searchSongs(keyword: string): Promise<SongItem[]> {
    // TODO(成员A): 按歌名/歌手/专辑进行本地关键词模糊匹配
    const clean: string = keyword.trim().toLowerCase();
    if (clean.length === 0) {
      return this.sampleSongs;
    }
    return this.sampleSongs.filter((song: SongItem) => song.title.toLowerCase().indexOf(clean) !== -1);
  }
}
