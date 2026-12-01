import { image } from '@kit.ImageKit';
import { ContextHolder } from './ContextHolder';

export const LOCAL_COVER_PREFIX: string = 'local://';

const LOCAL_MEDIA_MAP: Map<string, Resource> = new Map<string, Resource>([
  ['local://cover_blinding_lights', $r('app.media.cover_blinding_lights')],
  ['local://cover_midnight_lofi', $r('app.media.cover_midnight_lofi')],
  ['local://cover_morning_piano', $r('app.media.cover_morning_piano')],
  ['local://cover_chill_mix', $r('app.media.cover_chill_mix')],
  ['local://cover_city_pop', $r('app.media.cover_city_pop')],
  ['local://cover_focus_study', $r('app.media.cover_focus_study')],
  ['local://cover_rock_anthem', $r('app.media.cover_rock_anthem')],
  ['local://cover_default', $r('app.media.cover_default')],
  ['local://banner_1', $r('app.media.banner_1')],
  ['local://banner_2', $r('app.media.banner_2')],
  ['local://banner_3', $r('app.media.banner_3')]
]);

export class MediaResourceHelper {
  static isNetworkUrl(url: string): boolean {
    return url.startsWith('http://') || url.startsWith('https://');
  }

  static resolveCoverSource(coverUrl: string): string | Resource {
    if (!coverUrl || coverUrl.trim().length === 0) {
      return $r('app.media.cover_default');
    }
    if (MediaResourceHelper.isNetworkUrl(coverUrl)) {
      return coverUrl;
    }
    const localRes: Resource | undefined = LOCAL_MEDIA_MAP.get(coverUrl);
    if (localRes !== undefined) {
      return localRes;
    }
    return $r('app.media.cover_default');
  }

  static async decodeLocalCoverPixelMap(coverUrl: string): Promise<image.PixelMap | undefined> {
    if (MediaResourceHelper.isNetworkUrl(coverUrl) || !ContextHolder.hasContext()) {
      return undefined;
    }
    const localRes: Resource = LOCAL_MEDIA_MAP.get(coverUrl) ?? $r('app.media.cover_default');
    try {
      const ctx = ContextHolder.getContext();
      const rawBytes: Uint8Array = await ctx.resourceManager.getMediaContent(localRes.id);
      const buffer: ArrayBuffer = rawBytes.buffer.slice(rawBytes.byteOffset, rawBytes.byteOffset + rawBytes.byteLength);
      const imgSource: image.ImageSource = image.createImageSource(buffer);
      const pixelMap: image.PixelMap = await imgSource.createPixelMap();
      await imgSource.release();
      return pixelMap;
    } catch {
      return undefined;
    }
  }
}
