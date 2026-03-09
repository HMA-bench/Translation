import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, MatchPattern, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function documentTranslateUploadCardAndSheetTest() {
  describe('DocumentTranslateUploadCardAndSheetTest', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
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

    it('DisplayDocumentTranslateFileCountHeaderTest', 0, async (done: Function) => {
      const fileCountText: Component = await driver.waitForComponent(ON.text('最多上传', MatchPattern.CONTAINS), 2000);
      expect(fileCountText !== null).assertTrue();
      done();
    });

    // 路段1.3: 验证上传卡片静态展示

    it('DisplayUploadCardTitleTest', 0, async (done: Function) => {
      const uploadTitle: Component = await driver.waitForComponent(ON.text('上传文档'), 1000);
      expect(uploadTitle !== null).assertTrue();
      done();
    });

    it('DisplayUploadCardFormatHintTest', 0, async (done: Function) => {
      const formatHint: Component = await driver.waitForComponent(
        ON.text('支持doc、docx、pdf格式', MatchPattern.CONTAINS), 1000);
      expect(formatHint !== null).assertTrue();
      done();
    });

    // 路段1.4: 打开上传弹窗

    it('OpenDocumentUploadSheetTest', 0, async (done: Function) => {
      const uploadTrigger: Component = await driver.waitForComponent(ON.id('document_translate_upload_trigger'), 1000);
      expect(uploadTrigger !== null).assertTrue();
      await uploadTrigger.click();
      await driver.delayMs(500);
      done();
    });

    // 路段1.5: 验证上传弹窗内容

    it('DisplayDocumentUploadSheetTitleTest', 0, async (done: Function) => {
      const sheetTitle: Component = await driver.waitForComponent(ON.text('上传文件'), 1000);
      expect(sheetTitle !== null).assertTrue();
      done();
    });

    it('DisplayDocumentUploadLocalFileOptionTest', 0, async (done: Function) => {
      const localFileOption: Component = await driver.waitForComponent(ON.id('document_translate_local_file_option'), 1000);
      expect(localFileOption !== null).assertTrue();
      done();
    });

    // 路段1.6: 关闭上传弹窗

    it('CloseDocumentUploadSheetByCancelTest', 0, async (done: Function) => {
      const cancelButton: Component = await driver.waitForComponent(ON.id('document_translate_upload_cancel_button'), 1000);
      expect(cancelButton !== null).assertTrue();
      await cancelButton.click();
      await driver.delayMs(500);
      done();
    });

    it('VerifyDocumentUploadSheetClosedTest', 0, async (done: Function) => {
      const sheetTitle: Component | null = await driver.findComponent(ON.text('上传文件'));
      expect(sheetTitle).assertNull();
      done();
    });

    // 路段1.7: 返回首页

    it('PressBackFromDocumentTranslatePageTest', 0, async (done: Function) => {
      await driver.pressBack();
      await driver.delayMs(1000);
      const banner: Component = await driver.waitForComponent(ON.id('translate_home_banner'), 2000);
      expect(banner !== null).assertTrue();
      done();
    });
  });
}
