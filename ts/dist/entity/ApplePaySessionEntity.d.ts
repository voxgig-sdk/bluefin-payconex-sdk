import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { ApplePaySession, ApplePaySessionCreateData } from '../BluefinPayconexTypes';
declare class ApplePaySessionEntity extends BluefinPayconexEntityBase<ApplePaySession> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: ApplePaySessionEntity): ApplePaySessionEntity;
    create(this: any, reqdata?: ApplePaySessionCreateData, ctrl?: Control): Promise<ApplePaySessionEntity>;
}
export { ApplePaySessionEntity };
