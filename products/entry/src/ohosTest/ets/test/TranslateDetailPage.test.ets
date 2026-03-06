import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();
const KEYCODE_ENTER: number = 2054;

export default function translateDetailPageTest() {
  describe('TranslateDetailPageTest', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
    });

    // 路段1.1: 从首页导航到翻译详情页面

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

    it('ClickToDialogTest', 0, async (done: Function) => {
      const inputPrompt: Component = await driver.waitForComponent(
        ON.text('输入要翻译的单词/句子').within(ON.id('translate_home_input_container')), 2000
      );
      await inputPrompt.click();
      await driver.delayMs(500);
      const dialogHint: Component = await driver.waitForComponent(
        ON.hint('输入要翻译的单词/句子').within(ON.id('translate_dialog_input_area')), 1000
      );
      expect(dialogHint !== null).assertTrue();
      done();
    });

    it('TranslateAndNavigateTest', 0, async (done: Function) => {
      const textInput: Component = await driver.waitForComponent(ON.id('translate_dialog_text_input'), 1000);
      await textInput.inputText('你好世界');
      await driver.delayMs(300);
      await driver.triggerKey(KEYCODE_ENTER);
      await driver.delayMs(6000);
      const sourceText: Component = await driver.waitForComponent(
        ON.text('你好世界').within(ON.id('translate_detail_source_block')), 3000);
      expect(sourceText !== null).assertTrue();
      done();
    });

    // 路段1.2: 验证页面静态元素

    it('DisplaySourceLanguageSelectorTest', 0, async (done: Function) => {
      await driver.assertComponentExist(ON.id('language_source_selector'));
      done();
    });

    // 路段1.3: 交换按钮交互

    it('ClickSwapButtonTest', 0, async (done: Function) => {
      const swapButton: Component = await driver.waitForComponent(ON.id('language_swap_button'), 1000);
      expect(swapButton !== null).assertTrue();
      await swapButton.click();
      await driver.delayMs(1000);
      done();
    });

    it('VerifySwapMovedSourceTextTest', 0, async (done: Function) => {
      const sourceTextInTranslated: Component = await driver.waitForComponent(
        ON.text('你好世界').within(ON.id('translate_detail_translated_block')), 2000);
      expect(sourceTextInTranslated !== null).assertTrue();
      done();
    });

    // 路段1.4: 返回导航

    it('PressBackToDialogTest', 0, async (done: Function) => {
      await driver.pressBack();
      await driver.delayMs(800);
      const historyLabel: Component = await driver.waitForComponent(ON.text('历史记录'), 2000);
      expect(historyLabel !== null).assertTrue();
      done();
    });

  });
}
