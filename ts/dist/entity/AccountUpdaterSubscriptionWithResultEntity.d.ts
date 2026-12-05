import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { AccountUpdaterSubscriptionWithResult, AccountUpdaterSubscriptionWithResultCreateData } from '../BluefinPayconexTypes';
declare class AccountUpdaterSubscriptionWithResultEntity extends BluefinPayconexEntityBase<AccountUpdaterSubscriptionWithResult> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: AccountUpdaterSubscriptionWithResultEntity): AccountUpdaterSubscriptionWithResultEntity;
    create(this: any, reqdata?: AccountUpdaterSubscriptionWithResultCreateData, ctrl?: Control): Promise<AccountUpdaterSubscriptionWithResultEntity>;
}
export { AccountUpdaterSubscriptionWithResultEntity };
