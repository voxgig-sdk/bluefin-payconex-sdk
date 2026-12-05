import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { ThreeDSecureBrowserAuthenticate, ThreeDSecureBrowserAuthenticateCreateData } from '../BluefinPayconexTypes';
declare class ThreeDSecureBrowserAuthenticateEntity extends BluefinPayconexEntityBase<ThreeDSecureBrowserAuthenticate> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: ThreeDSecureBrowserAuthenticateEntity): ThreeDSecureBrowserAuthenticateEntity;
    create(this: any, reqdata?: ThreeDSecureBrowserAuthenticateCreateData, ctrl?: Control): Promise<ThreeDSecureBrowserAuthenticateEntity>;
}
export { ThreeDSecureBrowserAuthenticateEntity };
