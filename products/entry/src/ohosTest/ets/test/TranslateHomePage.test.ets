import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function translateHomePageTest() {
  describe('TranslateHomePageTest', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
    });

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

    it('DisplaySourceLanguageTest', 0, async (done: Function) => {
      const sourceLang: Component = await driver.waitForComponent(ON.id('translate_home_source_lang'), 1000);
      expect(sourceLang !== null).assertTrue();
      done();
    });

    it('DisplayTargetLanguageTest', 0, async (done: Function) => {
      await driver.assertComponentExist(ON.id('translate_home_target_lang'));
      done();
    });

    it('DisplayInputPromptTest', 0, async (done: Function) => {
      await driver.assertComponentExist(ON.text('输入要翻译的单词/句子'));
      done();
    });
  });
}
