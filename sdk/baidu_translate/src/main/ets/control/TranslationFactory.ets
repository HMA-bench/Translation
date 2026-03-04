import { TranslationBase } from './TranslationBase';
import { BaiduTranslation } from './BaiduTranslation';
import { MockTranslation } from './MockTranslation';
import { TranslationConfig } from '../viewmodels/TranslationModel';

export enum TranslationType {
  BAIDU = 'baidu'
}

export class TranslationFactory {
  /**
   * Mock翻译开关，为true时所有翻译API调用返回Mock结果
   */
  static USE_MOCK_TRANSLATION: boolean = true;

  /**
   * 获取翻译服务实例
   * @param config 翻译配置
   * @param type 翻译服务类型，默认为百度翻译
   * @returns 翻译服务实例
   */
  static getTranslationService(config: TranslationConfig,
    type: TranslationType = TranslationType.BAIDU): TranslationBase {
    if (TranslationFactory.USE_MOCK_TRANSLATION) {
      return new MockTranslation();
    }
    switch (type) {
      case TranslationType.BAIDU:
        return new BaiduTranslation(config);
      default:
        return new BaiduTranslation(config);
    }
  }
}
