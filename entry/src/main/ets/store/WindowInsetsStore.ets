import { AppStorageV2 } from '@kit.ArkUI';

@ObservedV2
export class WindowInsetsStore {
  @Trace topSafeAreaVp: number = 36;
  @Trace bottomSafeAreaVp: number = 28;
}

export function getWindowInsetsStore(): WindowInsetsStore {
  return AppStorageV2.connect(WindowInsetsStore, 'GlobalWindowInsetsStore', () => new WindowInsetsStore())!;
}
