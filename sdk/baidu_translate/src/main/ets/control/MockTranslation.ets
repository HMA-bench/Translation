import { TranslationBase } from './TranslationBase';
import { TranslationParam, TranslationResponse } from '../viewmodels/TranslationModel';

function mockDelay(): Promise<void> {
  const baseMs = 500;
  const jitterMs = 500;
  const ms = Math.max(0, baseMs + (Math.random() * 2 - 1) * jitterMs);
  return new Promise<void>(resolve => setTimeout(resolve, ms));
}

/**
 * Mock翻译服务，返回 <'xxx'的翻译> 格式的结果，模拟0.5s +- 0.5s随机延迟
 */
export class MockTranslation extends TranslationBase {
  async translate(param: TranslationParam): Promise<TranslationResponse> {
    await mockDelay();
    return {
      from: param.from || 'auto',
      to: param.to,
      transResult: [{
        src: param.query,
        dst: `<'${param.query}'的翻译>`
      }]
    };
  }

  async batchTranslate(queries: string[], from?: string, to?: string): Promise<string[]> {
    await mockDelay();
    return queries.map(q => `<'${q}'的翻译>`);
  }
}
