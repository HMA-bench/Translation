import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();
const KEYCODE_ENTER: number = 2054;

export default function translateDialogPageTest() {
  describe('TranslateDialogPageTest', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
    });

    // 路段1.1: 从首页导航到翻译对话页面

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

    it('ClickToNavigateTest', 0, async (done: Function) => {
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

    // 路段1.2: 验证页面静态元素

    it('DisplayTextInputTest', 0, async (done: Function) => {
      const textInput: Component = await driver.waitForComponent(ON.id('translate_dialog_text_input'), 2000);
      expect(textInput !== null).assertTrue();
      done();
    });

    it('DisplaySourceLangTest', 0, async (done: Function) => {
      await driver.assertComponentExist(ON.text('自动检测'));
      done();
    });

    it('DisplayTargetLangTest', 0, async (done: Function) => {
      await driver.assertComponentExist(ON.text('英文'));
      done();
    });

    it('DisplayHistoryLabelTest', 0, async (done: Function) => {
      await driver.assertComponentExist(ON.text('历史记录'));
      done();
    });

    it('DisplayHistoryClearIconTest', 0, async (done: Function) => {
      const clearIcon: Component = await driver.waitForComponent(ON.id('translate_dialog_history_clear_icon'), 1000);
      expect(clearIcon !== null).assertTrue();
      done();
    });

    // 路段1.3: 输入文字与清除按钮交互

    it('InputTextShowsClearButtonTest', 0, async (done: Function) => {
      const textInput: Component = await driver.waitForComponent(ON.id('translate_dialog_text_input'), 1000);
      await textInput.inputText('Hello world');
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.delayMs(500);
      const clearButton: Component = await driver.waitForComponent(ON.id('translate_dialog_input_clear_button'), 1000);
      expect(clearButton !== null).assertTrue();
      done();
    });

    it('ClickClearInputButtonTest', 0, async (done: Function) => {
      const clearButton: Component = await driver.waitForComponent(ON.id('translate_dialog_input_clear_button'), 1000);
      expect(clearButton !== null).assertTrue();
      await clearButton.click();
      await driver.delayMs(200);
      done();
    });

    it('VerifyClearButtonGoneTest', 0, async (done: Function) => {
      const clearButton: Component = await driver.findComponent(ON.id('translate_dialog_input_clear_button'));
      expect(clearButton).assertNull();
      done();
    });

    // 路段1.4: 语言选择弹窗交互

    it('ClickSourceLangTest', 0, async (done: Function) => {
      const sourceLang: Component = await driver.waitForComponent(ON.text('自动检测'), 1000);
      expect(sourceLang !== null).assertTrue();
      await sourceLang.click();
      await driver.delayMs(800);
      done();
    });

    it('SourceLangSheetDisplayedTest', 0, async (done: Function) => {
      const sheet: Component = await driver.waitForComponent(ON.id('language_picker_sheet'), 1000);
      expect(sheet !== null).assertTrue();
      done();
    });

    it('PressBackCloseSourceLangSheetTest', 0, async (done: Function) => {
      await driver.pressBack();
      await driver.delayMs(800);
      const sheet: Component = await driver.findComponent(ON.id('language_picker_sheet'));
      expect(sheet).assertNull();
      done();
    });

    it('ClickTargetLangTest', 0, async (done: Function) => {
      const targetLang: Component = await driver.waitForComponent(ON.text('英文'), 1000);
      expect(targetLang !== null).assertTrue();
      await targetLang.click();
      await driver.delayMs(800);
      done();
    });

    it('TargetLangSheetDisplayedTest', 0, async (done: Function) => {
      const sheet: Component = await driver.waitForComponent(ON.id('language_picker_sheet'), 1000);
      expect(sheet !== null).assertTrue();
      done();
    });

    it('PressBackCloseTargetLangSheetTest', 0, async (done: Function) => {
      await driver.pressBack();
      await driver.delayMs(800);
      const sheet: Component = await driver.findComponent(ON.id('language_picker_sheet'));
      expect(sheet).assertNull();
      done();
    });

    it('PressBackReturnToHomeTest', 0, async (done: Function) => {
      await driver.pressBack();
      await driver.delayMs(800);
      const banner: Component = await driver.waitForComponent(ON.id('translate_home_banner'), 2000);
      expect(banner !== null).assertTrue();
      done();
    });

    // 路段1.5: 翻译提交与历史记录

    it('NavigateBackToDialogTest', 0, async (done: Function) => {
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

    it('TranslateTextAddsToHistoryTest', 0, async (done: Function) => {
      const textInput: Component = await driver.waitForComponent(ON.id('translate_dialog_text_input'), 1000);
      await textInput.inputText('Hello world');
      await driver.delayMs(300);
      await driver.triggerKey(KEYCODE_ENTER);
      await driver.delayMs(6000);
      await driver.pressBack();
      await driver.delayMs(800);
      const historyItem: Component = await driver.waitForComponent(ON.text('Hello world'), 2000);
      expect(historyItem !== null).assertTrue();
      done();
    });

    it('HistoryClearIconClickShowsDialogTest', 0, async (done: Function) => {
      const clearIcon: Component = await driver.waitForComponent(ON.id('translate_dialog_history_clear_icon'), 1000);
      await clearIcon.click();
      await driver.delayMs(500);
      const dialog: Component = await driver.waitForComponent(ON.text('确定清空所有历史记录吗？'), 1000);
      expect(dialog !== null).assertTrue();
      done();
    });

    it('ClickCancelClearButtonTest', 0, async (done: Function) => {
      const cancelBtn: Component = await driver.waitForComponent(ON.text('取消'), 1000);
      expect(cancelBtn !== null).assertTrue();
      await cancelBtn.click();
      await driver.delayMs(300);
      done();
    });

    it('VerifyClearDialogClosedTest', 0, async (done: Function) => {
      const dialog: Component = await driver.findComponent(ON.text('确定清空所有历史记录吗？'));
      expect(dialog).assertNull();
      done();
    });

    it('ClickClearButtonTest', 0, async (done: Function) => {
      const clearIcon: Component = await driver.waitForComponent(ON.id('translate_dialog_history_clear_icon'), 1000);
      await clearIcon.click();
      await driver.delayMs(500);
      const clearBtn: Component = await driver.waitForComponent(ON.text('清空'), 1000);
      expect(clearBtn !== null).assertTrue();
      await clearBtn.click();
      await driver.delayMs(300);
      done();
    });

    it('VerifyHistoryClearedTest', 0, async (done: Function) => {
      const historyItem: Component = await driver.findComponent(ON.text('Hello world'));
      expect(historyItem).assertNull();
      done();
    });

  });
}
