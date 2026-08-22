import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { AccountUpdaterSubscriptionWithResult, AccountUpdaterSubscriptionWithResultLoadMatch, AccountUpdaterSubscriptionWithResultCreateData, AccountUpdaterSubscriptionWithResultUpdateData } from '../BluefinPayconexTypes';
declare class AccountUpdaterSubscriptionWithResultEntity extends BluefinPayconexEntityBase<AccountUpdaterSubscriptionWithResult> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: AccountUpdaterSubscriptionWithResultEntity): AccountUpdaterSubscriptionWithResultEntity;
    load(this: any, reqmatch?: AccountUpdaterSubscriptionWithResultLoadMatch, ctrl?: Control): Promise<AccountUpdaterSubscriptionWithResultEntity>;
    create(this: any, reqdata?: AccountUpdaterSubscriptionWithResultCreateData, ctrl?: Control): Promise<AccountUpdaterSubscriptionWithResultEntity>;
    update(this: any, reqdata?: AccountUpdaterSubscriptionWithResultUpdateData, ctrl?: Control): Promise<AccountUpdaterSubscriptionWithResultEntity>;
}
export { AccountUpdaterSubscriptionWithResultEntity };
