import { describe, it, expect, beforeAll, afterAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';
import { AppStorageV2, PersistenceV2 } from '@kit.ArkUI';
import { UserInfo } from 'common';
import { LoginRedirectFlag } from 'person';
import { VoiceTranslateHelper } from 'home';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();
const PRESET_VOICE_TEXT: string = '你好';
const PRESET_TRANSLATED_TEXT: string = '<\'你好\'的翻译>';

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

function resetVoicePresetState(): void {
  VoiceTranslateHelper.clearPresetRecognitionText();
  VoiceTranslateHelper.clearPresetTranslationResult();
}

export default function voiceTranslateSheetTest() {
  describe('VoiceTranslateSheetTest', () => {
    let driver: Driver;

    beforeAll(async () => {
      resetUserState();
      resetVoicePresetState();
      VoiceTranslateHelper.setPresetRecognitionText(PRESET_VOICE_TEXT);
      VoiceTranslateHelper.setPresetTranslationResult(PRESET_TRANSLATED_TEXT);
      driver = await Driver.create();
    });

    afterAll(() => {
      resetVoicePresetState();
      resetUserState();
    });

    // 路段1.1: 打开语音翻译弹窗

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

    it('OpenVoiceTranslateSheetTest', 0, async (done: Function) => {
      const voiceCard: Component = await driver.waitForComponent(ON.text('语音翻译'), 2000);
      expect(voiceCard !== null).assertTrue();
      await voiceCard.click();
      await driver.delayMs(500);
      done();
    });

    it('DisplayVoiceTranslateIdleTipTest', 0, async (done: Function) => {
      const idleTip: Component = await driver.waitForComponent(ON.text('点击话筒后即可开始识别中文'), 1000);
      expect(idleTip !== null).assertTrue();
      done();
    });

    // 路段1.2: 选择普通目标语言

    it('OpenVoiceTargetLanguageSheetTest', 0, async (done: Function) => {
      const targetSelector: Component = await driver.waitForComponent(ON.id('voice_translate_target_selector'), 1000);
      expect(targetSelector !== null).assertTrue();
      await targetSelector.click();
      await driver.delayMs(500);
      done();
    });

    it('DisplayVoiceLanguageListTitleTest', 0, async (done: Function) => {
      const title: Component = await driver.waitForComponent(ON.text('常用语言'), 1000);
      expect(title !== null).assertTrue();
      done();
    });

    it('SelectChineseVoiceTargetLanguageTest', 0, async (done: Function) => {
      const chineseItem: Component = await driver.waitForComponent(ON.text('中文'), 1000);
      expect(chineseItem !== null).assertTrue();
      await chineseItem.click();
      await driver.delayMs(500);
      done();
    });

    it('VerifyVoiceTargetLanguageChangedTest', 0, async (done: Function) => {
      const targetLang: Component = await driver.waitForComponent(
        ON.text('中文').within(ON.id('voice_translate_target_selector')), 1000);
      expect(targetLang !== null).assertTrue();
      done();
    });

    // 路段1.3: 语音识别完成后进入翻译详情页

    it('ClickVoiceRecordButtonTest', 0, async (done: Function) => {
      const recordButton: Component = await driver.waitForComponent(ON.id('voice_translate_record_button'), 1000);
      expect(recordButton !== null).assertTrue();
      await recordButton.click();
      await driver.delayMs(500);
      done();
    });

    it('ClickVoiceStopButtonTest', 0, async (done: Function) => {
      // dismiss permission popup
      try {
        const popup: Component = await driver.waitForComponent(ON.text('允许'), 1000);
        await popup.click();
      } catch {
        // pass
      }
      await driver.delayMs(500);

      const stopButton: Component = await driver.waitForComponent(ON.id('voice_translate_stop_button'), 1000);
      expect(stopButton !== null).assertTrue();
      await stopButton.click();
      await driver.delayMs(500);
      done();
    });

    it('DisplayPresetVoiceRecognitionTextTest', 0, async (done: Function) => {
      const resultText: Component = await driver.waitForComponent(ON.text(PRESET_VOICE_TEXT), 1000);
      expect(resultText !== null).assertTrue();
      done();
    });

    it('ClickVoiceSubmitButtonTest', 0, async (done: Function) => {
      const submitButton: Component = await driver.waitForComponent(ON.id('voice_translate_submit_button'), 1000);
      expect(submitButton !== null).assertTrue();
      await submitButton.click();
      await driver.delayMs(1000);
      done();
    });

    it('DisplayVoiceTranslateDetailSourceTextTest', 0, async (done: Function) => {
      const sourceText: Component = await driver.waitForComponent(
        ON.text(PRESET_VOICE_TEXT).within(ON.id('translate_detail_source_block')), 1000
      );
      expect(sourceText !== null).assertTrue();
      done();
    });

    it('DisplayVoiceTranslateDetailResultTextTest', 0, async (done: Function) => {
      const translatedText: Component = await driver.waitForComponent(
        ON.text(PRESET_TRANSLATED_TEXT).within(ON.id('translate_detail_translated_block')), 1000
      );
      expect(translatedText !== null).assertTrue();
      done();
    });

    it('PressBackToTranslateHomeTest', 0, async (done: Function) => {
      await driver.pressBack();
      await driver.delayMs(1000);
      const banner: Component = await driver.waitForComponent(ON.id('translate_home_banner'), 2000);
      expect(banner !== null).assertTrue();
      done();
    });

    // 路段1.4: 点击VIP语言并进入登录页

    it('ReopenVoiceTranslateSheetTest', 0, async (done: Function) => {
      const voiceCard: Component = await driver.waitForComponent(ON.text('语音翻译'), 2000);
      expect(voiceCard !== null).assertTrue();
      await voiceCard.click();
      await driver.delayMs(500);
      done();
    });

    it('DisplayVoiceTranslateIdleTipAfterReopenTest', 0, async (done: Function) => {
      const idleTip: Component = await driver.waitForComponent(ON.text('点击话筒后即可开始识别中文'), 1000);
      expect(idleTip !== null).assertTrue();
      done();
    });

    it('ReopenVoiceTargetLanguageSheetTest', 0, async (done: Function) => {
      const targetSelector: Component = await driver.waitForComponent(ON.id('voice_translate_target_selector'), 1000);
      expect(targetSelector !== null).assertTrue();
      await targetSelector.click();
      await driver.delayMs(500);
      done();
    });

    it('DisplayVoiceVipLanguageItemTest', 0, async (done: Function) => {
      const koreanItem: Component = await driver.waitForComponent(ON.text('韩文'), 2000);
      expect(koreanItem !== null).assertTrue();
      done();
    });
  });
}
