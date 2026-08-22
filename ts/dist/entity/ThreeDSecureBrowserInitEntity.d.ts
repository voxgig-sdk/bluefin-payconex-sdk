import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { ThreeDSecureBrowserInit, ThreeDSecureBrowserInitCreateData } from '../BluefinPayconexTypes';
declare class ThreeDSecureBrowserInitEntity extends BluefinPayconexEntityBase<ThreeDSecureBrowserInit> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: ThreeDSecureBrowserInitEntity): ThreeDSecureBrowserInitEntity;
    create(this: any, reqdata?: ThreeDSecureBrowserInitCreateData, ctrl?: Control): Promise<ThreeDSecureBrowserInitEntity>;
}
export { ThreeDSecureBrowserInitEntity };
