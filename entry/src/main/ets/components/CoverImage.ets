import { BlurTransformation, ImageKnifeComponentV2, ImageKnifeOption, ImageKnifeOptionV2 } from '@ohos/imageknife';
import { MediaResourceHelper } from '../common/utils/MediaResourceHelper';

@ComponentV2
export struct CoverImage {
  @Param src: string = '';
  @Param imageRadius: number | string = 12;
  @Param blurRadius: number = 0;
  @Param fit: ImageFit = ImageFit.Cover;
  @Local private option: ImageKnifeOptionV2 = new ImageKnifeOptionV2(new ImageKnifeOption());

  aboutToAppear(): void {
    this.syncOption();
  }

  @Monitor('src', 'blurRadius', 'fit')
  onPropsChange(): void {
    this.syncOption();
  }

  private syncOption(): void {
    const base: ImageKnifeOption = new ImageKnifeOption();
    base.loadSrc = MediaResourceHelper.resolveCoverSource(this.src);
    base.placeholderSrc = $r('app.media.cover_default');
    base.errorholderSrc = $r('app.media.cover_default');
    base.objectFit = this.fit;
    base.placeholderObjectFit = ImageFit.Cover;
    base.errorholderObjectFit = ImageFit.Cover;
    if (this.blurRadius > 0) {
      base.transformation = new BlurTransformation(this.blurRadius);
    }
    this.option = new ImageKnifeOptionV2(base);
  }

  build() {
    Stack() {
      ImageKnifeComponentV2({
        imageKnifeOption: this.option
      })
        .width('100%')
        .height('100%')
    }
    .width('100%')
    .height('100%')
    .borderRadius(this.imageRadius)
    .clip(true)
  }
}
