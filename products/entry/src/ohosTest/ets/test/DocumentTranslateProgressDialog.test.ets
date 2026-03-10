import { describe, it, expect, beforeAll, afterAll } from '@ohos/hypium';
import { Driver, ON, Component, MatchPattern, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';
import { DocumentTranslatePresetStore } from 'home';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();
const FILE_NAME = 'test_document.pdf';

export default function documentTranslateProgressDialogTest() {
  describe('DocumentTranslateProgressDialogTest', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
      // 预置上传完成的文件，用于触发翻译按钮
      DocumentTranslatePresetStore.clear();
      DocumentTranslatePresetStore.setUploadedFiles([{
        name: FILE_NAME,
        size: '1.5 MB',
        sizeInBytes: 1572864,
        uploadedBytes: 1572864,
        progress: 100,
        status: 'completed'
      }]);
    });

    afterAll(() => {
      DocumentTranslatePresetStore.clear();
    });

    // 路段1.1: 应用启动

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

    // 路段1.2: 进入文档翻译页面

    it('OpenDocumentTranslatePageTest', 0, async (done: Function) => {
      const documentCard: Component = await driver.waitForComponent(ON.text('文档翻译'), 2000);
      expect(documentCard !== null).assertTrue();
      await documentCard.click();
      await driver.delayMs(1000);
      done();
    });

    it('DisplayDocumentTranslatePageTitleTest', 0, async (done: Function) => {
      const pageTitle: Component = await driver.waitForComponent(ON.id('document_translate_page_title'), 1000);
      expect(pageTitle !== null).assertTrue();
      done();
    });

    // 路段1.3: 验证上传区域和预置文件

    it('DisplayFileCountHeaderTest', 0, async (done: Function) => {
      const fileCountText: Component = await driver.waitForComponent(
        ON.text('最多上传', MatchPattern.CONTAINS), 1000);
      expect(fileCountText !== null).assertTrue();
      done();
    });

    it('DisplayPresetFileNameTest', 0, async (done: Function) => {
      const fileNameText: Component = await driver.waitForComponent(ON.text(FILE_NAME), 1000);
      expect(fileNameText !== null).assertTrue();
      done();
    });

    // 路段1.4: 触发并验证翻译进度弹窗

    it('ClickTranslateButtonTest', 0, async (done: Function) => {
      const translateButton: Component = await driver.waitForComponent(ON.text('立即翻译'), 1000);
      expect(translateButton !== null).assertTrue();
      await translateButton.click();
      await driver.delayMs(200);
      done();
    });

    it('DisplayProgressDialogTitleTest', 0, async (done: Function) => {
      const dialogTitle: Component = await driver.waitForComponent(ON.text('正在翻译'), 500);
      expect(dialogTitle !== null).assertTrue();
      done();
    });

    it('DisplayProgressStep1Test', 0, async (done: Function) => {
      const step1Text: Component = await driver.waitForComponent(ON.text('1. 正在识别文档文本'), 500);
      expect(step1Text !== null).assertTrue();
      done();
    });

    it('DisplayProgressStep2Test', 0, async (done: Function) => {
      const step2Text: Component = await driver.waitForComponent(ON.text('2. 正在文本翻译'), 500);
      expect(step2Text !== null).assertTrue();
      done();
    });

    it('DisplayProgressStatusTextTest', 0, async (done: Function) => {
      const statusText: Component = await driver.waitForComponent(ON.text('正在翻译中...'), 500);
      expect(statusText !== null).assertTrue();
      done();
    });

    it('DisplayProgressPercentageTest', 0, async (done: Function) => {
      const percentageText: Component = await driver.waitForComponent(
        ON.text('%', MatchPattern.CONTAINS), 500);
      expect(percentageText !== null).assertTrue();
      done();
    });

    // 路段1.5: 返回首页

    it('PressBackFromDocumentTranslatePageTest', 0, async (done: Function) => {
      await driver.pressBack();
      await driver.delayMs(1000);
      const banner: Component = await driver.waitForComponent(ON.id('translate_home_banner'), 2000);
      expect(banner !== null).assertTrue();
      done();
    });
  });
}
