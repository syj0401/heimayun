import { LyricLine } from '../../models/MusicModels';

/**
 * 负责成员：成员 C（播放页、黑胶与歌词模块）
 * 任务：实现 LRC 时间戳正则解析（支持 [mm:ss.xx]、[mm:ss.xxx] 及 JSON 制作信息行）与二分查找当前高亮行
 */
export class LrcParser {
  static parse(rawText: string): LyricLine[] {
    if (!rawText || rawText.trim().length === 0) {
      return [];
    }
    // TODO(成员C): 解析标准 LRC 时间标签并按 timeMs 升序排序
    return [{ timeMs: 0, text: rawText.trim() }];
  }

  static findActiveLineIndex(lines: LyricLine[], _positionMs: number): number {
    if (lines.length === 0) {
      return 0;
    }
    // TODO(成员C): 使用二分查找 O(logN) 定位当前播放时间对应的歌词行索引
    return 0;
  }
}
