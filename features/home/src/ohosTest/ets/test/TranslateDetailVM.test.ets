import { describe, it, expect, beforeEach } from '@ohos/hypium';
import { TranslateDetailViewModel } from '../../../main/ets/viewmodel/TranslateDetailViewModel';

export default function translateDetailVMTest() {
  describe('TranslateDetailVMTest', () => {

    beforeEach(() => {
      TranslateDetailViewModel.instance.reset();
    });

    // 路段1: switchLanguages - 字段交换

    it('ShouldSwapSourceLanguageNameWhenSwitchLanguagesCalled', 0, async () => {
      const vm = TranslateDetailViewModel.instance;
      vm.updateDetail({
        sourceLanguageName: '中文',
        targetLanguageName: '英文',
        sourceText: '你好',
        translatedText: 'Hello',
        sourceLanguageCode: 'zh',
        targetLanguageCode: 'en-US'
      });
      await vm.switchLanguages();
      expect(vm.sourceLanguageName).assertEqual('英文');
    });

    it('ShouldSwapTargetLanguageNameWhenSwitchLanguagesCalled', 0, async () => {
      const vm = TranslateDetailViewModel.instance;
      vm.updateDetail({
        sourceLanguageName: '中文',
        targetLanguageName: '英文',
        sourceText: '你好',
        translatedText: 'Hello',
        sourceLanguageCode: 'zh',
        targetLanguageCode: 'en-US'
      });
      await vm.switchLanguages();
      expect(vm.targetLanguageName).assertEqual('中文');
    });

    it('ShouldSwapSourceTextWhenSwitchLanguagesCalled', 0, async () => {
      const vm = TranslateDetailViewModel.instance;
      vm.updateDetail({
        sourceLanguageName: '中文',
        targetLanguageName: '英文',
        sourceText: '你好',
        translatedText: 'Hello',
        sourceLanguageCode: 'zh',
        targetLanguageCode: 'en-US'
      });
      await vm.switchLanguages();
      expect(vm.sourceText).assertEqual('Hello');
    });

    it('ShouldSwapLanguageCodesWhenSwitchLanguagesCalled', 0, async () => {
      const vm = TranslateDetailViewModel.instance;
      vm.updateDetail({
        sourceLanguageName: '中文',
        targetLanguageName: '英文',
        sourceText: '你好',
        translatedText: 'Hello',
        sourceLanguageCode: 'zh',
        targetLanguageCode: 'en-US'
      });
      await vm.switchLanguages();
      expect(vm.sourceLanguageCode).assertEqual('en-US');
    });

    // 路段2: switchLanguages - onRetranslate 回调

    it('ShouldCallOnRetranslateWhenCallbackSetAndNoImageBuffer', 0, async () => {
      const vm = TranslateDetailViewModel.instance;
      vm.updateDetail({
        sourceLanguageName: '中文',
        targetLanguageName: '英文',
        sourceText: '你好',
        translatedText: 'Hello',
        sourceLanguageCode: 'zh',
        targetLanguageCode: 'en-US'
      });
      let retranslateCalled = false;
      vm.onRetranslate = async (_src: string, _tgt: string) => {
        retranslateCalled = true;
      };
      await vm.switchLanguages();
      expect(retranslateCalled).assertTrue();
    });

    it('ShouldNotCallOnRetranslateWhenImageBufferIsSet', 0, async () => {
      const vm = TranslateDetailViewModel.instance;
      vm.updateDetail({
        sourceLanguageName: '中文',
        targetLanguageName: '英文',
        sourceText: '你好',
        translatedText: 'Hello',
        imageBuffer: new ArrayBuffer(8),
        sourceLanguageCode: 'zh',
        targetLanguageCode: 'en-US'
      });
      let retranslateCalled = false;
      vm.onRetranslate = async (_src: string, _tgt: string) => {
        retranslateCalled = true;
      };
      await vm.switchLanguages();
      expect(retranslateCalled).assertFalse();
    });

  });
}
