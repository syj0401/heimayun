export enum PlayMode {
  LOOP_LIST = 0,
  LOOP_SINGLE = 1,
  SHUFFLE = 2
}

export enum AudioSourceType {
  RAWFILE = 'rawfile',
  NETWORK = 'network'
}

export enum DataSourceMode {
  LOCAL_MOCK = 'local_mock',
  ONLINE_API = 'online_api'
}

export interface SongItem {
  readonly id: string;
  title: string;
  artist: string;
  album: string;
  coverUrl: string;
  audioUrl: string;
  sourceType: AudioSourceType;
  lyricUrl: string;
  durationMs: number;
  category?: string;
}

export interface PlaylistItem {
  readonly id: string;
  name: string;
  coverUrl: string;
  playCountText: string;
  description: string;
  tags: string[];
  songs: SongItem[];
}

export interface LyricLine {
  timeMs: number;
  text: string;
}

export interface BannerItem {
  readonly id: string;
  title: string;
  subtitle: string;
  imageUrl: string;
  targetType: 'song' | 'playlist';
  targetId: string;
}

export interface PlaylistNavParam {
  playlistId: string;
  presetPlaylist?: PlaylistItem;
}

export interface PersistedPlaybackState {
  queue: SongItem[];
  currentIndex: number;
  currentTimeMs: number;
  playMode: PlayMode;
}

export interface ITunesTrackDto {
  trackId?: number;
  trackName?: string;
  artistName?: string;
  collectionName?: string;
  artworkUrl100?: string;
  previewUrl?: string;
  trackTimeMillis?: number;
  primaryGenreName?: string;
}

export interface ITunesSearchResponse {
  resultCount?: number;
  results?: ITunesTrackDto[];
}

export interface LrcLibRecordDto {
  id?: number;
  trackName?: string;
  artistName?: string;
  syncedLyrics?: string;
  plainLyrics?: string;
}
