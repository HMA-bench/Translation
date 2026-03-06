import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function translateLanguagePickerSheetTest() {
  describe('TranslateLanguagePickerSheetTest', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
    });

    // 路段1.1: 首页语言选择区域静态展示

    it('LaunchAppTest', 0, async (done: Function) => {
      const bundleName: string = abilityDelegatorRegistry.getArguments().bundleName;
      const want: Want = {
        bundleName: bundleName,
        abilityName: 'EntryAbility'
      };
      await delegator.startAbility(want);
      await driver.delayMs(2000);
      const ability: UIAbility = await delegator.getCurrentTopAbility();
      expect(ability.context.abilityInfo.name).assertEqual('EntryAbility');
      done();
    });

    it('DisplayBannerTest', 0, async (done: Function) => {
      const banner: Component = await driver.waitForComponent(ON.id('translate_home_banner'), 2000);
      expect(banner !== null).assertTrue();
      done();
    });

    // 路段1.2: 打开语言选择弹窗（目标语言模式）

    it('OpenLanguagePickerSheetTest', 0, async (done: Function) => {
      const targetLang: Component = await driver.waitForComponent(ON.id('translate_home_target_lang'), 1000);
      expect(targetLang !== null).assertTrue();
      await targetLang.click();
      await driver.delayMs(800);
      done();
    });

    it('DisplayCommonLanguagesTitleTest', 0, async (done: Function) => {
      const title: Component = await driver.waitForComponent(ON.text('常用语言'), 2000);
      expect(title !== null).assertTrue();
      done();
    });

    // 路段1.3: 验证弹窗头部元素

    it('DisplaySourceSelectorInSheetTest', 0, async (done: Function) => {
      const sourceSelector: Component = await driver.waitForComponent(ON.id('language_source_selector'), 1000);
      expect(sourceSelector !== null).assertTrue();
      done();
    });

    it('DisplaySwapButtonInSheetTest', 0, async (done: Function) => {
      const swapButton: Component = await driver.waitForComponent(ON.id('language_swap_button'), 1000);
      expect(swapButton !== null).assertTrue();
      done();
    });

    // 路段1.4: 选择目标语言，弹窗自动关闭

    it('SelectChineseAsTargetTest', 0, async (done: Function) => {
      const chineseItem: Component = await driver.waitForComponent(ON.text('中文'), 2000);
      expect(chineseItem !== null).assertTrue();
      await chineseItem.click();
      await driver.delayMs(800);
      done();
    });

    it('VerifySheetClosedAfterSelectTest', 0, async (done: Function) => {
      const commonLangTitle: Component | null = await driver.findComponent(ON.text('常用语言'));
      expect(commonLangTitle).assertNull();
      done();
    });

    it('VerifyTargetLanguageChangedTest', 0, async (done: Function) => {
      const targetLang: Component = await driver.waitForComponent(ON.id('translate_home_target_lang'), 2000);
      expect(await targetLang.getText()).assertEqual('中文');
      done();
    });

    // 路段1.5: 切换到源语言选择模式并选择

    it('ReopenLanguagePickerForSourceTest', 0, async (done: Function) => {
      const targetLang: Component = await driver.waitForComponent(ON.id('translate_home_target_lang'), 1000);
      expect(targetLang !== null).assertTrue();
      await targetLang.click();
      await driver.delayMs(800);
      done();
    });

    it('SwitchToSourceModeTest', 0, async (done: Function) => {
      const sourceSelector: Component = await driver.waitForComponent(ON.id('language_source_selector'), 2000);
      expect(sourceSelector !== null).assertTrue();
      await sourceSelector.click();
      await driver.delayMs(500);
      done();
    });

    it('SelectJapaneseAsSourceTest', 0, async (done: Function) => {
      const japaneseItem: Component = await driver.waitForComponent(ON.text('日文'), 2000);
      expect(japaneseItem !== null).assertTrue();
      await japaneseItem.click();
      await driver.delayMs(800);
      done();
    });

    it('VerifySourceLanguageChangedTest', 0, async (done: Function) => {
      const sourceLang: Component = await driver.waitForComponent(ON.id('translate_home_source_lang'), 2000);
      expect(await sourceLang.getText()).assertEqual('日文');
      done();
    });

    // 路段1.6: 测试语言交换按钮

    it('ReopenPickerForSwapTest', 0, async (done: Function) => {
      const targetLang: Component = await driver.waitForComponent(ON.id('translate_home_target_lang'), 1000);
      expect(targetLang !== null).assertTrue();
      await targetLang.click();
      await driver.delayMs(800);
      done();
    });

    it('VerifySheetOpenForSwapTest', 0, async (done: Function) => {
      const title: Component = await driver.waitForComponent(ON.text('常用语言'), 2000);
      expect(title !== null).assertTrue();
      done();
    });

    it('ClickSwapButtonTest', 0, async (done: Function) => {
      const swapButton: Component = await driver.waitForComponent(ON.id('language_swap_button'), 1000);
      expect(swapButton !== null).assertTrue();
      await swapButton.click();
      await driver.delayMs(500);
      done();
    });

    it('VerifySwapResultTest', 0, async (done: Function) => {
      await driver.assertComponentExist(ON.text('中文').within(ON.id('language_source_selector')));
      done();
    });

    // 路段1.7: pressBack 关闭弹窗

    it('PressBackToCloseSheetTest', 0, async (done: Function) => {
      await driver.pressBack();
      await driver.delayMs(1000);
      const banner: Component = await driver.waitForComponent(ON.id('translate_home_banner'), 2000);
      expect(banner !== null).assertTrue();
      done();
    });
  });
}
