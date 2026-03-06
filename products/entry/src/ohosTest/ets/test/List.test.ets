import abilityTest from './Ability.test';
import translateHomePageTest from './TranslateHomePage.test';
import translateDialogPageTest from './TranslateDialogPage.test';
import translateHomeFunctionCardsTest from './TranslateHomeFunctionCards.test';
import cameraTranslatePageTest from './CameraTranslatePage.test';
import translateLanguagePickerSheetTest from './TranslateLanguagePickerSheet.test';

export default function testsuite() {
  abilityTest();
  translateHomePageTest();
  translateDialogPageTest();
  translateHomeFunctionCardsTest();
  cameraTranslatePageTest();
  translateLanguagePickerSheetTest();
}