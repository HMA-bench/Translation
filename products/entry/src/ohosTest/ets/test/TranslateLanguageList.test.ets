import { describe, it, expect, beforeAll, afterAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';
import { AppStorageV2, PersistenceV2 } from '@kit.ArkUI';
import { UserInfo } from 'common';
import { LoginRedirectFlag } from 'person';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();
const KEYCODE_ENTER: number = 2054;

function resetUserState(): void {
  const userInfo: UserInfo = PersistenceV2.connect(UserInfo, () => new UserInfo())!;
  const redirectFlag: LoginRedirectFlag = AppStorageV2.connect(LoginRedirectFlag, () => new LoginRedirectFlag())!;

  userInfo.id = '';
  userInfo.nickName = '';
  userInfo.avatarUrl = '';
  userInfo.telephone = '';
  userInfo.isLogin = false;
  userInfo.isVip = false;
  redirectFlag.redirectToVip = false;
}

export default function translateLanguageListTest() {
  describe('TranslateLanguageListTest', () => {
    let driver: Driver;

    beforeAll(async () => {
      resetUserState();
      driver = await Driver.create();
    });

    afterAll(() => {
      resetUserState();
    });

    // 路段1.1: 从首页进入翻译对话页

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

    it('OpenTranslateDialogPageTest', 0, async (done: Function) => {
      const inputPrompt: Component = await driver.waitForComponent(ON.text('输入要翻译的单词/句子'), 2000);
      expect(inputPrompt !== null).assertTrue();
      await inputPrompt.click();
      await driver.delayMs(500);
      done();
    });

    it('DisplayTranslateDialogInputAreaTest', 0, async (done: Function) => {
      const inputArea: Component = await driver.waitForComponent(ON.id('translate_dialog_input_area'), 1000);
      expect(inputArea !== null).assertTrue();
      done();
    });

    // 路段1.2: 在翻译对话页选择目标语言

    it('OpenTargetLanguageSheetTest', 0, async (done: Function) => {
      const targetLang: Component = await driver.waitForComponent(ON.id('language_target_selector'), 1000);
      expect(targetLang !== null).assertTrue();
      await targetLang.click();
      await driver.delayMs(800);
      done();
    });

    it('DisplayDialogLanguageListTitleTest', 0, async (done: Function) => {
      const title: Component = await driver.waitForComponent(ON.text('常用语言'), 1000);
      expect(title !== null).assertTrue();
      done();
    });

    it('SelectChineseTargetLanguageTest', 0, async (done: Function) => {
      const chineseItem: Component = await driver.waitForComponent(ON.text('中文'), 1000);
      expect(chineseItem !== null).assertTrue();
      await chineseItem.click();
      await driver.delayMs(800);
      done();
    });

    it('VerifyDialogTargetLanguageChangedTest', 0, async (done: Function) => {
      const chineseText: Component = await driver.waitForComponent(
        ON.text('中文').within(ON.id('language_target_selector')), 1000);
      expect(chineseText !== null).assertTrue();
      done();
    });

    // 路段1.3: 打开源语言选择后关闭弹窗

    it('OpenSourceLanguageSheetTest', 0, async (done: Function) => {
      const sourceSelector: Component = await driver.waitForComponent(ON.id('language_source_selector'), 1000);
      expect(sourceSelector !== null).assertTrue();
      await sourceSelector.click();
      await driver.delayMs(800);
      done();
    });

    it('DisplayDialogSourceLanguageListTitleTest', 0, async (done: Function) => {
      const title: Component = await driver.waitForComponent(ON.text('常用语言'), 1000);
      expect(title !== null).assertTrue();
      done();
    });

    it('PressBackCloseSourceLanguageSheetTest', 0, async (done: Function) => {
      await driver.pressBack();
      await driver.delayMs(800);
      const inputArea: Component = await driver.waitForComponent(ON.id('translate_dialog_input_area'), 1000);
      expect(inputArea !== null).assertTrue();
      done();
    });

    // 路段1.4: 提交翻译并进入详情页

    it('SubmitTranslationToDetailPageTest', 0, async (done: Function) => {
      const textInput: Component = await driver.waitForComponent(ON.id('translate_dialog_text_input'), 1000);
      expect(textInput !== null).assertTrue();
      await textInput.inputText('Hello world');
      await driver.delayMs(300);
      await driver.triggerKey(KEYCODE_ENTER);
      await driver.delayMs(6000);
      done();
    });

    it('DisplayTranslateDetailSourceBlockTest', 0, async (done: Function) => {
      const sourceBlock: Component = await driver.waitForComponent(ON.id('translate_detail_source_block'), 3000);
      expect(sourceBlock !== null).assertTrue();
      done();
    });

    // 路段1.5: 在详情页修改源语言

    it('OpenDetailSourceLanguageSheetTest', 0, async (done: Function) => {
      const sourceSelector: Component = await driver.waitForComponent(ON.id('language_source_selector'), 1000);
      expect(sourceSelector !== null).assertTrue();
      await sourceSelector.click();
      await driver.delayMs(800);
      done();
    });

    it('DisplayDetailLanguageListTitleTest', 0, async (done: Function) => {
      const title: Component = await driver.waitForComponent(ON.text('常用语言'), 1000);
      expect(title !== null).assertTrue();
      done();
    });

    it('SelectJapaneseSourceLanguageTest', 0, async (done: Function) => {
      const japaneseItem: Component = await driver.waitForComponent(ON.text('日文'), 1000);
      expect(japaneseItem !== null).assertTrue();
      await japaneseItem.click();
      await driver.delayMs(800);
      done();
    });

    it('VerifyDetailSourceLanguageChangedTest', 0, async (done: Function) => {
      const sourceLang: Component = await driver.waitForComponent(ON.text('日文').within(ON.id('language_source_selector')), 1000);
      expect(sourceLang !== null).assertTrue();
      done();
    });

    // 路段1.6: 在详情页点击VIP语言并跳转登录页

    it('OpenDetailTargetLanguageSheetTest', 0, async (done: Function) => {
      const targetLang: Component = await driver.waitForComponent(ON.id('language_target_selector'), 1000);
      expect(targetLang !== null).assertTrue();
      await targetLang.click();
      await driver.delayMs(800);
      done();
    });

    it('ClickVipLanguageItemTest', 0, async (done: Function) => {
      const koreanItem: Component = await driver.waitForComponent(ON.text('韩文'), 1000);
      expect(koreanItem !== null).assertTrue();
      await koreanItem.click();
      await driver.delayMs(800);
      done();
    });

    it('DisplayVipUpgradeDialogTest', 0, async (done: Function) => {
      const dialogText: Component = await driver.waitForComponent(ON.text('充值会员，解锁更多语言！'), 1000);
      expect(dialogText !== null).assertTrue();
      done();
    });

    it('ClickUnlockButtonTest', 0, async (done: Function) => {
      const unlockButton: Component = await driver.waitForComponent(ON.text('去解锁'), 1000);
      expect(unlockButton !== null).assertTrue();
      await unlockButton.click();
      await driver.delayMs(1500);
      done();
    });

    it('DisplayLoginPageBoundPhoneLabelTest', 0, async (done: Function) => {
      const boundPhoneLabel: Component = await driver.waitForComponent(ON.text('账号绑定号码', MatchPattern.CONTAINS), 3000);
      expect(boundPhoneLabel !== null).assertTrue();
      done();
    });
  });
}
