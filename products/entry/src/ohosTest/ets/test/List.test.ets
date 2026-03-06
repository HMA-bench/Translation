import abilityTest from './Ability.test';
import translateHomePageTest from './TranslateHomePage.test';
import translateDialogPageTest from './TranslateDialogPage.test';

export default function testsuite() {
  abilityTest();
  translateHomePageTest();
  translateDialogPageTest();
}