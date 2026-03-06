import { describe, it, expect, beforeEach, afterEach } from '@ohos/hypium';
import { MockKit, when, ArgumentMatchers } from '@ohos/hypium';
import { CameraTranslateViewModel } from '../../../main/ets/viewmodel/CameraTranslateViewModel';
import { ImageTranslateHelper } from '../../../main/ets/model/ImageTranslateHelper';
import { BaiduImageTranslation, ImageTranslationResponse, TranslationConfig } from 'baidu_translate';

let mocker: MockKit;

function createMockedService(response: ImageTranslationResponse): BaiduImageTranslation {
  const config: TranslationConfig = { appId: '', secretKey: '' };
  const service = new BaiduImageTranslation(config);
  const mockFn = mocker.mockFunc(service, service.translateImage);
  when(mockFn)(ArgumentMatchers.any).afterReturn(Promise.resolve(response));
  return service;
}

function createThrowingService(): BaiduImageTranslation {
  const config: TranslationConfig = { appId: '', secretKey: '' };
  const service = new BaiduImageTranslation(config);
  const mockFn = mocker.mockFunc(service, service.translateImage);
  when(mockFn)(ArgumentMatchers.any).afterReturn(Promise.reject(new Error('网络错误')));
  return service;
}

export default function cameraTranslateViewModelVMTest() {
  describe('CameraTranslateViewModelVMTest', () => {

    beforeEach(() => {
      mocker = new MockKit();
    });

    afterEach(() => {
      mocker.clearAll();
    });

    // 路段1: reset()

    it('ShouldClearOriginalImagePathWhenResetCalled', 0, () => {
      const vm = new CameraTranslateViewModel();
      vm.originalImagePath = '/data/test.jpg';
      vm.reset();
      expect(vm.originalImagePath).assertEqual('');
    });

    it('ShouldClearRecognizedTextWhenResetCalled', 0, () => {
      const vm = new CameraTranslateViewModel();
      vm.recognizedText = '识别文本';
      vm.reset();
      expect(vm.recognizedText).assertEqual('');
    });

    it('ShouldClearTranslatedTextWhenResetCalled', 0, () => {
      const vm = new CameraTranslateViewModel();
      vm.translatedText = '翻译结果';
      vm.reset();
      expect(vm.translatedText).assertEqual('');
    });

    it('ShouldSetIsLoadingFalseWhenResetCalled', 0, () => {
      const vm = new CameraTranslateViewModel();
      vm.isLoading = true;
      vm.reset();
      expect(vm.isLoading).assertFalse();
    });

    it('ShouldClearErrorMessageWhenResetCalled', 0, () => {
      const vm = new CameraTranslateViewModel();
      vm.errorMessage = '某个错误';
      vm.reset();
      expect(vm.errorMessage).assertEqual('');
    });

    it('ShouldClearDetectedSourceLanguageWhenResetCalled', 0, () => {
      const vm = new CameraTranslateViewModel();
      vm.detectedSourceLanguage = 'zh';
      vm.reset();
      expect(vm.detectedSourceLanguage).assertEqual('');
    });

    // 路段2: ImageTranslateHelper.getLanguageName()

    it('ShouldReturnChineseNameWhenCodeIsZh', 0, () => {
      const name = ImageTranslateHelper.getLanguageName('zh');
      expect(name).assertEqual('中文');
    });

    it('ShouldReturnEnglishNameWhenCodeIsEn', 0, () => {
      const name = ImageTranslateHelper.getLanguageName('en');
      expect(name).assertEqual('英文');
    });

    it('ShouldReturnCodeItselfWhenCodeIsUnknown', 0, () => {
      const name = ImageTranslateHelper.getLanguageName('fr');
      expect(name).assertEqual('fr');
    });

    // 路段3: translateImage() - 通过 translationService 属性注入 mock 实例

    it('ShouldReturnTrueWhenChineseTextTranslationSucceeds', 0, async () => {
      const vm = new CameraTranslateViewModel();
      const successResponse = {
        data: { sumSrc: '你好世界', sumDst: 'Hello World', image: '', pasteImg: '' },
        errorMsg: ''
      } as ImageTranslationResponse;
      vm.translationService = createMockedService(successResponse);
      const result = await vm.translateImage(new ArrayBuffer(0), '', 'auto', 'auto');
      expect(result).assertTrue();
    });

    it('ShouldSetRecognizedTextWhenTranslationSucceeds', 0, async () => {
      const vm = new CameraTranslateViewModel();
      const successResponse = {
        data: { sumSrc: '你好世界', sumDst: 'Hello World', image: '', pasteImg: '' },
        errorMsg: ''
      } as ImageTranslationResponse;
      vm.translationService = createMockedService(successResponse);
      await vm.translateImage(new ArrayBuffer(0), '', 'auto', 'auto');
      expect(vm.recognizedText).assertEqual('你好世界');
    });

    it('ShouldSetTranslatedTextWhenTranslationSucceeds', 0, async () => {
      const vm = new CameraTranslateViewModel();
      const successResponse = {
        data: { sumSrc: '你好世界', sumDst: 'Hello World', image: '', pasteImg: '' },
        errorMsg: ''
      } as ImageTranslationResponse;
      vm.translationService = createMockedService(successResponse);
      await vm.translateImage(new ArrayBuffer(0), '', 'auto', 'auto');
      expect(vm.translatedText).assertEqual('Hello World');
    });

    it('ShouldSetIsLoadingFalseAfterSuccessfulTranslation', 0, async () => {
      const vm = new CameraTranslateViewModel();
      const successResponse = {
        data: { sumSrc: '你好世界', sumDst: 'Hello World', image: '', pasteImg: '' },
        errorMsg: ''
      } as ImageTranslationResponse;
      vm.translationService = createMockedService(successResponse);
      await vm.translateImage(new ArrayBuffer(0), '', 'auto', 'auto');
      expect(vm.isLoading).assertFalse();
    });

    it('ShouldReturnFalseWhenResponseHasNoData', 0, async () => {
      const vm = new CameraTranslateViewModel();
      const noDataResponse = { errorMsg: '翻译失败' } as ImageTranslationResponse;
      vm.translationService = createMockedService(noDataResponse);
      const result = await vm.translateImage(new ArrayBuffer(0), '', 'auto', 'auto');
      expect(result).assertFalse();
    });

    it('ShouldSetErrorMessageWhenResponseHasNoData', 0, async () => {
      const vm = new CameraTranslateViewModel();
      const noDataResponse = { errorMsg: '请求失败' } as ImageTranslationResponse;
      vm.translationService = createMockedService(noDataResponse);
      await vm.translateImage(new ArrayBuffer(0), '', 'auto', 'auto');
      expect(vm.errorMessage).assertEqual('请求失败');
    });

    it('ShouldReturnFalseWhenUnsupportedLanguageDetected', 0, async () => {
      const vm = new CameraTranslateViewModel();
      // '12345678': 纯数字，中文占比 0%、英文字母占比 0%，均不满足 >30% 阈值
      const unsupportedResponse = {
        data: { sumSrc: '12345678', sumDst: 'different', image: '', pasteImg: '' },
        errorMsg: ''
      } as ImageTranslationResponse;
      vm.translationService = createMockedService(unsupportedResponse);
      const result = await vm.translateImage(new ArrayBuffer(0), '', 'auto', 'auto');
      expect(result).assertFalse();
    });

    it('ShouldSetErrorMessageWhenUnsupportedLanguageDetected', 0, async () => {
      const vm = new CameraTranslateViewModel();
      const unsupportedResponse = {
        data: { sumSrc: '12345678', sumDst: 'different', image: '', pasteImg: '' },
        errorMsg: ''
      } as ImageTranslationResponse;
      vm.translationService = createMockedService(unsupportedResponse);
      await vm.translateImage(new ArrayBuffer(0), '', 'auto', 'auto');
      expect(vm.errorMessage).assertEqual('拍照翻译仅支持中英文，请拍摄中文或英文文本');
    });

    it('ShouldReturnFalseWhenApiThrowsException', 0, async () => {
      const vm = new CameraTranslateViewModel();
      vm.translationService = createThrowingService();
      const result = await vm.translateImage(new ArrayBuffer(0), '', 'auto', 'auto');
      expect(result).assertFalse();
    });

    it('ShouldSetIsLoadingFalseWhenApiThrowsException', 0, async () => {
      const vm = new CameraTranslateViewModel();
      vm.translationService = createThrowingService();
      await vm.translateImage(new ArrayBuffer(0), '', 'auto', 'auto');
      expect(vm.isLoading).assertFalse();
    });
  });
}
