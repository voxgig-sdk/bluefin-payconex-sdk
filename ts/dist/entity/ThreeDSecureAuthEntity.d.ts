import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { ThreeDSecureAuth, ThreeDSecureAuthCreateData } from '../BluefinPayconexTypes';
declare class ThreeDSecureAuthEntity extends BluefinPayconexEntityBase<ThreeDSecureAuth> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: ThreeDSecureAuthEntity): ThreeDSecureAuthEntity;
    create(this: any, reqdata?: ThreeDSecureAuthCreateData, ctrl?: Control): Promise<ThreeDSecureAuthEntity>;
}
export { ThreeDSecureAuthEntity };
