import abilityTest from './Ability.test';
import translateHomePageTest from './TranslateHomePage.test';
import translateDialogPageTest from './TranslateDialogPage.test';
import translateDetailPageTest from './TranslateDetailPage.test';
import translateHomeFunctionCardsTest from './TranslateHomeFunctionCards.test';
import cameraTranslatePageTest from './CameraTranslatePage.test';
import translateLanguagePickerSheetTest from './TranslateLanguagePickerSheet.test';
import vipCenterPageTest from './VipCenterPage.test';

export default function testsuite() {
  abilityTest();
  translateHomePageTest();
  translateDialogPageTest();
  translateDetailPageTest();
  translateHomeFunctionCardsTest();
  cameraTranslatePageTest();
  translateLanguagePickerSheetTest();
  vipCenterPageTest();
}
