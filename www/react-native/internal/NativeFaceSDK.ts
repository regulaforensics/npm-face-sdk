// React Native generates the native interfaces of the module from this file (codegenConfig in package.json).
import type { TurboModule } from 'react-native'
import { TurboModuleRegistry } from 'react-native'

export interface Spec extends TurboModule {
    exec(method: string, newArgs: Array<Object>): Promise<Object>
    addListener(eventName: string): void
    removeListeners(count: number): void
}

export default TurboModuleRegistry.getEnforcing<Spec>('RNFaceSDK')
