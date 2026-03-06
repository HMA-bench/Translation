import abilityTest from './Ability.test';
import cameraTranslateViewModelVMTest from './CameraTranslateViewModelVM.test';
import translateDetailVMTest from './TranslateDetailVM.test';
import translateTextReaderVMTest from './TranslateTextReaderVM.test';

export default function testsuite() {
  abilityTest();
  cameraTranslateViewModelVMTest();
  translateDetailVMTest();
  translateTextReaderVMTest();
}