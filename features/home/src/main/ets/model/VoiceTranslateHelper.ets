/**
 * 语音翻译辅助工具类
 * 处理语音输入后的翻译逻辑
 */
import { promptAction } from '@kit.ArkUI';
import { VoiceInputViewModel } from 'voice_input';
import { TranslateDialogViewModel } from '../viewmodel/TranslateDialogViewModel';
import { TranslateDetailViewModel } from '../viewmodel/TranslateDetailViewModel';
import { LanguageCodeMapper } from './LanguageCodeMapper';

interface VoiceTranslatePresetResult {
  translatedText: string;
  sourceLanguageCode: string;
}

export class VoiceTranslateHelper {
  private static presetResult: VoiceTranslatePresetResult | null = null;

  static setPresetRecognitionText(text: string): void {
    VoiceInputViewModel.setPresetRecognitionText(text);
  }

  static clearPresetRecognitionText(): void {
    VoiceInputViewModel.clearPresetRecognitionText();
  }

  static setPresetTranslationResult(translatedText: string, sourceLanguageCode: string = 'zh'): void {
    VoiceTranslateHelper.presetResult = {
      translatedText: translatedText,
      sourceLanguageCode: sourceLanguageCode
    };
  }

  static clearPresetTranslationResult(): void {
    VoiceTranslateHelper.presetResult = null;
  }

  private static consumePresetTranslationResult(): VoiceTranslatePresetResult | null {
    const presetResult = VoiceTranslateHelper.presetResult;
    VoiceTranslateHelper.presetResult = null;
    return presetResult;
  }

  /**
   * 处理语音输入完成后的翻译流程
   * @param voiceText 语音识别的文本
   * @param targetLangCode 目标语言代码（从语音输入页面选择）
   * @returns 翻译是否成功
   */
  static async handleVoiceTranslate(
    voiceText: string,
    targetLangCode: string,
  ): Promise<boolean> {
    const presetResult = VoiceTranslateHelper.consumePresetTranslationResult();
    if (presetResult) {
      VoiceTranslateHelper.updateDetail(
        voiceText,
        targetLangCode,
        presetResult.sourceLanguageCode,
        presetResult.translatedText
      );
      return true;
    }

    // 1. 使用TranslateDialogViewModel进行真实翻译
    const dialogVm = new TranslateDialogViewModel();
    dialogVm.inputText = voiceText;

    // 设置目标语言为语音输入页面选择的语言
    dialogVm.targetLanguage = targetLangCode;

    // 显示加载提示
    promptAction.showToast({ message: '正在翻译...' });

    const response = await dialogVm.translate();

    if (response && response.success) {
      VoiceTranslateHelper.updateDetail(voiceText, targetLangCode, response.sourceLanguage, response.result);
      return true;
    }

    return false;
  }

  private static updateDetail(
    voiceText: string,
    targetLangCode: string,
    sourceLanguageCode: string,
    translatedText: string
  ): void {
    const detectedLanguageName = LanguageCodeMapper.toDisplayName(sourceLanguageCode);
    const targetLanguageName = LanguageCodeMapper.toDisplayName(targetLangCode);

    TranslateDetailViewModel.instance.updateDetail({
      sourceLanguageName: sourceLanguageCode,
      targetLanguageName: targetLangCode,
      sourceLanguageDisplayName: detectedLanguageName,
      targetLanguageDisplayName: targetLanguageName,
      detectedLanguageHint: '',
      sourceText: voiceText,
      translatedText: translatedText,
      imageBuffer: undefined
    });
  }
}
