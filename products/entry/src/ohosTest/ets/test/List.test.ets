import abilityTest from './Ability.test';
import translateHomePageTest from './TranslateHomePage.test';
import translateDialogPageTest from './TranslateDialogPage.test';
import translateDetailPageTest from './TranslateDetailPage.test';
import translateLanguageListTest from './TranslateLanguageList.test';
import translateHomeFunctionCardsTest from './TranslateHomeFunctionCards.test';
import documentTranslateFileItemTest from './DocumentTranslateFileItem.test';
import documentTranslateUploadCardAndSheetTest from './DocumentTranslateUploadCardAndSheet.test';
import cameraTranslatePageTest from './CameraTranslatePage.test';
import voiceTranslateSheetTest from './VoiceTranslateSheet.test';
import translateLanguagePickerSheetTest from './TranslateLanguagePickerSheet.test';
import vipCenterPageTest from './VipCenterPage.test';
import documentTranslateProgressDialogTest from './DocumentTranslateProgressDialog.test';

export default function testsuite() {
  abilityTest();
  translateHomePageTest();
  translateDialogPageTest();
  translateDetailPageTest();
  translateLanguageListTest();
  translateHomeFunctionCardsTest();
  documentTranslateFileItemTest();
  documentTranslateUploadCardAndSheetTest();
  cameraTranslatePageTest();
  voiceTranslateSheetTest();
  translateLanguagePickerSheetTest();
  vipCenterPageTest();
  documentTranslateProgressDialogTest();
}
