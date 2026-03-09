import { describe, it, expect, beforeAll, afterAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';
import { AppStorageV2, PersistenceV2 } from '@kit.ArkUI';
import { UserInfo } from 'common';
import { LoginRedirectFlag } from 'person';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

function prepareLoggedInUser(): void {
  const userInfo: UserInfo = PersistenceV2.connect(UserInfo, () => new UserInfo())!;
  const redirectFlag: LoginRedirectFlag = AppStorageV2.connect(LoginRedirectFlag, () => new LoginRedirectFlag())!;

  userInfo.id = '1024';
  userInfo.nickName = '测试会员';
  userInfo.avatarUrl = '';
  userInfo.isLogin = true;
  userInfo.isVip = false;
  redirectFlag.redirectToVip = false;
}

function resetUserState(): void {
  const userInfo: UserInfo = PersistenceV2.connect(UserInfo, () => new UserInfo())!;
  const redirectFlag: LoginRedirectFlag = AppStorageV2.connect(LoginRedirectFlag, () => new LoginRedirectFlag())!;

  userInfo.id = '';
  userInfo.nickName = '';
  userInfo.avatarUrl = '';
  userInfo.telephone = '';
  userInfo.isLogin = false;
  userInfo.isVip = false;
  redirectFlag.redirectToVip = false;
}

export default function vipCenterPageTest() {
  describe('VipCenterPageTest', () => {
    let driver: Driver;

    beforeAll(async () => {
      prepareLoggedInUser();
      driver = await Driver.create();
    });

    afterAll(() => {
      resetUserState();
    });

    // 路段1.1: 预置登录态并进入我的页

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

    it('OpenMineTabTest', 0, async (done: Function) => {
      const mineTab: Component = await driver.waitForComponent(ON.text('我的'), 2000);
      expect(mineTab !== null).assertTrue();
      await mineTab.click();
      await driver.delayMs(1000);
      done();
    });

    it('DisplayLoggedInNicknameTest', 0, async (done: Function) => {
      const nickname: Component = await driver.waitForComponent(ON.text('测试会员'), 2000);
      expect(nickname !== null).assertTrue();
      done();
    });

    it('DisplayVipCardTitleTest', 0, async (done: Function) => {
      const vipCardTitle: Component = await driver.waitForComponent(ON.text('尊享VIP'), 2000);
      expect(vipCardTitle !== null).assertTrue();
      done();
    });

    // 路段1.2: 从我的页跳转到 VIP 中心页

    it('OpenVipCenterPageTest', 0, async (done: Function) => {
      const vipCardTitle: Component = await driver.waitForComponent(ON.text('尊享VIP'), 1000);
      expect(vipCardTitle !== null).assertTrue();
      await vipCardTitle.click();
      await driver.delayMs(1200);
      done();
    });

    it('DisplayVipCenterTitleTest', 0, async (done: Function) => {
      const title: Component = await driver.waitForComponent(ON.text('会员中心'), 3000);
      expect(title !== null).assertTrue();
      done();
    });

    // 路段1.3: 验证 VIP 中心静态内容

    it('DisplayVipPackageSectionTest', 0, async (done: Function) => {
      const packageTitle: Component = await driver.waitForComponent(ON.text('会员套餐'), 2000);
      expect(packageTitle !== null).assertTrue();
      done();
    });

    it('DisplayVipBenefitsSectionTest', 0, async (done: Function) => {
      const benefitsTitle: Component = await driver.waitForComponent(ON.text('会员权益'), 2000);
      expect(benefitsTitle !== null).assertTrue();
      done();
    });

    it('DisplayRedeemEntryTest', 0, async (done: Function) => {
      const redeemEntry: Component = await driver.waitForComponent(ON.text('兑换会员'), 2000);
      expect(redeemEntry !== null).assertTrue();
      done();
    });

    // 路段1.4: 返回我的页

    it('PressBackToMinePageTest', 0, async (done: Function) => {
      await driver.pressBack();
      await driver.delayMs(1000);
      const commonService: Component = await driver.waitForComponent(ON.text('常用服务'), 2000);
      expect(commonService !== null).assertTrue();
      done();
    });
  });
}
