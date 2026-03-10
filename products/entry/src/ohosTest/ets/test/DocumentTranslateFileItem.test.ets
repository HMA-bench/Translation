import { describe, it, expect, beforeAll, afterAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';
import { DocumentTranslatePresetStore } from 'home';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();
const FILE_NAME = '会议纪要.pdf';

export default function documentTranslateFileItemTest() {
  describe('DocumentTranslateFileItemTest', () => {
    let driver: Driver;
    let fileItem: Component;
    beforeAll(async () => {
      driver = await Driver.create();
      DocumentTranslatePresetStore.clear();
      DocumentTranslatePresetStore.setUploadedFiles([{
        name: FILE_NAME,
        size: '1.0 MB',
        sizeInBytes: 1048576,
        uploadedBytes: 524288,
        progress: 50,
        status: 'paused'
      }]);
    });

    afterAll(() => {
      DocumentTranslatePresetStore.clear();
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

    it('OpenDocumentTranslatePageTest', 0, async (done: Function) => {
      const documentCard: Component = await driver.waitForComponent(ON.text('文档翻译'), 2000);
      expect(documentCard !== null).assertTrue();
      await documentCard.click();
      await driver.delayMs(1000);
      done();
    });

    it('DisplayDocumentTranslateFileNameTest', 0, async (done: Function) => {
      const fileNameText: Component = await driver.waitForComponent(ON.text(FILE_NAME), 1000);
      expect(fileNameText !== null).assertTrue();
      done();
    });

    it('DisplayResumeUploadButtonTest', 0, async (done: Function) => {
      const resumeButton: Component = await driver.waitForComponent(ON.id('document_translate_file_resume_button'), 1000);
      expect(resumeButton !== null).assertTrue();
      done();
    });

    it('ResumeDocumentUploadTest', 0, async (done: Function) => {
      const resumeButton: Component = await driver.waitForComponent(ON.id('document_translate_file_resume_button'), 1000);
      expect(resumeButton !== null).assertTrue();
      await resumeButton.click();
      await driver.delayMs(500);
      done();
    });

    it('DisplayPauseButtonAfterResumeTest', 0, async (done: Function) => {
      const pauseButton: Component = await driver.waitForComponent(ON.id('document_translate_file_pause_button'), 1000);
      expect(pauseButton !== null).assertTrue();
      done();
    });

    it('DisplayCompletedFileSizeTest', 0, async (done: Function) => {
      const fileSizeText: Component = await driver.waitForComponent(ON.id('document_translate_file_size_text'), 4000);
      expect(fileSizeText !== null).assertTrue();
      done();
    });

    it('SwipeFileItemToShowDeleteActionTest', 0, async (done: Function) => {
      fileItem = await driver.waitForComponent(ON.id('document_translate_file_item'), 1000);
      expect(fileItem !== null).assertTrue();
      const bounds = await fileItem.getBounds();
      const center = await fileItem.getBoundsCenter();
      await driver.swipe(bounds.right - 16, center.y, center.x, center.y, 1000);
      await driver.delayMs(500);
      done();
    });

    it('DisplayDeleteActionTest', 0, async (done: Function) => {
      const deleteAction: Component = await driver.waitForComponent(ON.id('document_translate_file_delete_action'), 1000);
      expect(deleteAction !== null).assertTrue();
      done();
    });

    it('PressBackFromDocumentTranslatePageTest', 0, async (done: Function) => {
      await driver.pressBack();
      await driver.delayMs(1000);
      const banner: Component = await driver.waitForComponent(ON.id('translate_home_banner'), 2000);
      expect(banner !== null).assertTrue();
      done();
    });
  });
}
