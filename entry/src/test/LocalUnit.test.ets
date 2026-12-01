import { describe, it, expect } from '@ohos/hypium';
import { LatestRequestGate } from '../main/ets/common/utils/LatestRequestGate';
import { TimeFormatter } from '../main/ets/common/utils/TimeFormatter';

export default function localUnitTest() {
  describe('HeimaCloudMusicSkeletonTests', () => {
    it('formats_duration_ms_correctly', 0, () => {
      expect(TimeFormatter.formatDurationMs(0)).assertEqual('00:00');
      expect(TimeFormatter.formatDurationMs(200040)).assertEqual('03:20');
    });

    it('rejects_stale_request_tokens', 0, () => {
      const gate: LatestRequestGate = new LatestRequestGate();
      const first: number = gate.issueToken();
      const second: number = gate.issueToken();
      expect(gate.isLatest(first)).assertEqual(false);
      expect(gate.isLatest(second)).assertEqual(true);
    });

    // TODO(全体成员): 请在各自模块完成后补充对应的单元测试（如 LrcParser、FavoriteHelper、Repository 等）
  });
}
