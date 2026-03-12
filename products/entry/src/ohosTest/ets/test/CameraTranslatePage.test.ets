import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function cameraTranslatePageTest() {
  describe('CameraTranslatePageTest', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
    });

    // 路段1.1: 拍照翻译卡片静态展示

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

    it('DisplayCameraCardTitleTest', 0, async (done: Function) => {
      const card: Component = await driver.waitForComponent(ON.text('拍照翻译'), 2000);
      expect(card !== null).assertTrue();
      done();
    });

    it('DisplayCameraCardSubtitleTest', 0, async (done: Function) => {
      const subtitle: Component = await driver.waitForComponent(ON.text('轻松翻译更省心'), 1000);
      expect(subtitle !== null).assertTrue();
      done();
    });

    // 路段1.2: 点击拍照翻译卡片打开相机选择 Sheet

    it('ClickCameraCardBannerVisibleTest', 0, async (done: Function) => {
      const card: Component = await driver.waitForComponent(ON.text('拍照翻译'), 1000);
      await card.click();
      await driver.delayMs(800);
      // Sheet 作为覆盖层打开，首页 Banner 仍在 DOM 中可被访问
      const banner: Component = await driver.waitForComponent(ON.id('translate_home_banner'), 1000);
      expect(banner !== null).assertTrue();
      done();
    });

    it('CameraSheetMockTextVisibleTest', 0, async (done: Function) => {
      // Sheet 已打开，直接验证 mockText
      const mockText: Component = await driver.waitForComponent(ON.id('camera_sheet'), 1000);
      expect(mockText !== null).assertTrue();
      done();
    });

    // 路段1.3: 关闭相机选择 Sheet

    it('PressBackCloseSheetBannerVisibleTest', 0, async (done: Function) => {
      await driver.pressBack();
      await driver.delayMs(800);
      // 关闭 Sheet 后，首页 Banner 重新处于前台可见
      const banner: Component = await driver.waitForComponent(ON.id('translate_home_banner'), 2000);
      expect(banner !== null).assertTrue();
      done();
    });

    it('CameraSheetMockTextDisappearsAfterCloseTest', 0, async (done: Function) => {
      const mockText: Component = await driver.findComponent(ON.id('camera_sheet'));
      expect(mockText).assertNull();
      done();
    });

    // 路段1.4: 重新打开相机选择 Sheet

    it('CameraSheetReopenTest', 0, async (done: Function) => {
      const card: Component = await driver.waitForComponent(ON.text('拍照翻译'), 1000);
      await card.click();
      await driver.delayMs(800);
      const mockText: Component = await driver.waitForComponent(ON.id('camera_sheet'), 1000);
      expect(mockText !== null).assertTrue();
      await driver.pressBack();
      await driver.delayMs(500);
      done();
    });

    // 路段1.5: 语音翻译 Sheet 的 Mock 内容验证

    it('ClickVoiceCardMockTextVisibleTest', 0, async (done: Function) => {
      const card: Component = await driver.waitForComponent(ON.text('语音翻译'), 1000);
      await card.click();
      await driver.delayMs(500);
      const idleTip: Component = await driver.waitForComponent(ON.text('点击话筒后即可开始识别中文'), 1000);
      expect(idleTip !== null).assertTrue();
      done();
    });

    it('VoiceSheetClosesAfterCloseTest', 0, async (done: Function) => {
      await driver.pressBack();
      await driver.delayMs(500);
      const banner: Component = await driver.waitForComponent(ON.id('translate_home_banner'), 2000);
      expect(banner !== null).assertTrue();
      done();
    });
  });
}
