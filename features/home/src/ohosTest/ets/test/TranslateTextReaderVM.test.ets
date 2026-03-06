import { describe, it, expect } from '@ohos/hypium';
import { TranslateTextReader } from '../../../main/ets/comp/TranslateTextReader';
import { TextReaderController } from 'text_reader';

export default function translateTextReaderVMTest() {
  describe('TranslateTextReaderVMTest', () => {

    // 路段1: isSupportedLanguage - 语言支持检测

    it('ShouldReturnFalseForKoreanWhenIsSupportedLanguageCalled', 0, () => {
      expect(TranslateTextReader.isSupportedLanguage('ko')).assertFalse();
    });

    it('ShouldReturnFalseForRussianWhenIsSupportedLanguageCalled', 0, () => {
      expect(TranslateTextReader.isSupportedLanguage('ru')).assertFalse();
    });

    it('ShouldReturnTrueForChineseWhenIsSupportedLanguageCalled', 0, () => {
      expect(TranslateTextReader.isSupportedLanguage('zh')).assertTrue();
    });

    it('ShouldReturnTrueForEnglishWhenIsSupportedLanguageCalled', 0, () => {
      expect(TranslateTextReader.isSupportedLanguage('en')).assertTrue();
    });

    // 路段2: getUnsupportedMessage - 不支持语言提示信息

    it('ShouldReturnKoreanMessageWhenGetUnsupportedMessageCalledWithKo', 0, () => {
      expect(TranslateTextReader.getUnsupportedMessage('ko')).assertEqual('韩文暂不支持朗读');
    });

    it('ShouldReturnRussianMessageWhenGetUnsupportedMessageCalledWithRu', 0, () => {
      expect(TranslateTextReader.getUnsupportedMessage('ru')).assertEqual('俄文暂不支持朗读');
    });

    it('ShouldReturnDefaultMessageWhenGetUnsupportedMessageCalledWithUnknownCode', 0, () => {
      expect(TranslateTextReader.getUnsupportedMessage('xyz')).assertEqual('该语言暂不支持朗读');
    });

    // 路段3: playText - 空文本边界条件

    it('ShouldReturnFalseWhenPlayTextCalledWithEmptyText', 0, async () => {
      const controller = new TextReaderController();
      const result = await TranslateTextReader.playText(controller, '', 'title');
      expect(result).assertFalse();
    });

  });
}
