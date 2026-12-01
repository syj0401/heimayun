import { DataSourceMode } from '../models/MusicModels';
import { getPlayerStore } from '../store/PlayerStore';
import { IMusicRepository } from './IMusicRepository';
import { MockMusicRepository } from './MockMusicRepository';
import { OnlineMusicRepository } from './OnlineMusicRepository';

export class RepositoryFactory {
  private static mockRepo: MockMusicRepository | undefined = undefined;
  private static onlineRepo: OnlineMusicRepository | undefined = undefined;

  static getRepository(): IMusicRepository {
    const mode: DataSourceMode = getPlayerStore().dataSourceMode;
    if (mode === DataSourceMode.ONLINE_API) {
      return RepositoryFactory.getOnlineRepository();
    }
    return RepositoryFactory.getMockRepository();
  }

  static getOnlineRepository(): OnlineMusicRepository {
    if (RepositoryFactory.onlineRepo === undefined) {
      RepositoryFactory.onlineRepo = new OnlineMusicRepository();
    }
    return RepositoryFactory.onlineRepo;
  }

  static getMockRepository(): MockMusicRepository {
    if (RepositoryFactory.mockRepo === undefined) {
      RepositoryFactory.mockRepo = new MockMusicRepository();
    }
    return RepositoryFactory.mockRepo;
  }

  static setDataSourceMode(mode: DataSourceMode): void {
    getPlayerStore().dataSourceMode = mode;
  }
}
