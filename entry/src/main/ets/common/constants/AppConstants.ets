export class RouteNames {
  static readonly SPLASH: string = 'SplashPage';
  static readonly MAIN_SHELL: string = 'MainShellPage';
  static readonly PLAYLIST_DETAIL: string = 'PlaylistDetailPage';
  static readonly PLAYER: string = 'PlayerPage';
  static readonly SEARCH: string = 'SearchPage';
}

export class PrefKeys {
  static readonly STORE_NAME: string = 'HeimaCloudMusicPrefs';
  static readonly PLAYBACK_STATE: string = 'persisted_playback_state';
  static readonly DATA_SOURCE_MODE: string = 'data_source_mode';
  static readonly FAVORITE_IDS: string = 'favorite_song_ids';
  static readonly FAVORITE_SONGS: string = 'favorite_songs_list';
  static readonly RECENT_SONGS: string = 'recent_played_songs';
}

export class UiConstants {
  static readonly BRAND_PRIMARY: string = '#EC4141';
  static readonly BRAND_PRIMARY_LIGHT: string = '#FF5A5A';
  static readonly DARK_BG_ROOT: string = '#0F1014';
  static readonly DARK_BG_CARD: string = '#191B22';
  static readonly DARK_BG_ELEVATED: string = '#232630';
  static readonly MINI_PLAYER_HEIGHT: number = 60;
  static readonly TAB_BAR_HEIGHT: number = 56;
  static readonly LOG_DOMAIN: number = 0x1688;
  static readonly LOG_TAG: string = 'HeimaMusic';
}
