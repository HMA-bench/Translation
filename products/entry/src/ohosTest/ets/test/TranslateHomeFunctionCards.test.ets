import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function translateHomeFunctionCardsTest() {
  describe('TranslateHomeFunctionCardsTest', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
    });

    // 路段1.1: 功能卡片静态展示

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

    it('DisplayDocumentCardTitleTest', 0, async (done: Function) => {
      const card: Component = await driver.waitForComponent(ON.text('文档翻译'), 2000);
      expect(card !== null).assertTrue();
      done();
    });

    it('DisplayDocumentCardSubtitleTest', 0, async (done: Function) => {
      const subtitle: Component = await driver.waitForComponent(ON.text('学习办公好帮手'), 1000);
      expect(subtitle !== null).assertTrue();
      done();
    });

    it('DisplayVoiceCardTitleTest', 0, async (done: Function) => {
      const card: Component = await driver.waitForComponent(ON.text('语音翻译'), 1000);
      expect(card !== null).assertTrue();
      done();
    });

    it('DisplayVoiceCardSubtitleTest', 0, async (done: Function) => {
      const subtitle: Component = await driver.waitForComponent(ON.text('实时录音 边说边译'), 1000);
      expect(subtitle !== null).assertTrue();
      done();
    });

    it('DisplayCameraCardTitleTest', 0, async (done: Function) => {
      const card: Component = await driver.waitForComponent(ON.text('拍照翻译'), 1000);
      expect(card !== null).assertTrue();
      done();
    });

    it('DisplayCameraCardSubtitleTest', 0, async (done: Function) => {
      const subtitle: Component = await driver.waitForComponent(ON.text('轻松翻译更省心'), 1000);
      expect(subtitle !== null).assertTrue();
      done();
    });

    // 路段1.2: 点击文档翻译卡片跳转

    it('ClickDocumentCardTest', 0, async (done: Function) => {
      const card: Component = await driver.waitForComponent(ON.text('文档翻译'), 1000);
      expect(card !== null).assertTrue();
      await card.click();
      await driver.delayMs(1000);
      done();
    });

    it('VerifyDocumentPageTest', 0, async (done: Function) => {
      const fileCountText: Component = await driver.waitForComponent(ON.text('最多上传', MatchPattern.CONTAINS), 2000);
      expect(fileCountText !== null).assertTrue();
      done();
    });

    it('PressBackToHomeTest', 0, async (done: Function) => {
      await driver.pressBack();
      await driver.delayMs(1000);
      const banner: Component = await driver.waitForComponent(ON.id('translate_home_banner'), 2000);
      expect(banner !== null).assertTrue();
      done();
    });
  });
}
