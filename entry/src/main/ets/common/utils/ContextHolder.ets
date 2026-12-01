import { common } from '@kit.AbilityKit';

export class ContextHolder {
  private static abilityContext: common.UIAbilityContext | undefined = undefined;
  private static navStack: NavPathStack | undefined = undefined;

  static setContext(context: common.UIAbilityContext): void {
    ContextHolder.abilityContext = context;
  }

  static getContext(): common.UIAbilityContext {
    if (ContextHolder.abilityContext === undefined) {
      throw new Error('ContextHolder: UIAbilityContext has not been initialized');
    }
    return ContextHolder.abilityContext;
  }

  static hasContext(): boolean {
    return ContextHolder.abilityContext !== undefined;
  }

  static setNavStack(stack: NavPathStack): void {
    ContextHolder.navStack = stack;
  }

  static getNavStack(): NavPathStack | undefined {
    return ContextHolder.navStack;
  }

  static clear(): void {
    ContextHolder.abilityContext = undefined;
    ContextHolder.navStack = undefined;
  }
}
