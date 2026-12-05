import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { Subscription, SubscriptionLoadMatch, SubscriptionUpdateData, SubscriptionRemoveMatch } from '../BluefinPayconexTypes';
declare class SubscriptionEntity extends BluefinPayconexEntityBase<Subscription> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: SubscriptionEntity): SubscriptionEntity;
    load(this: any, reqmatch?: SubscriptionLoadMatch, ctrl?: Control): Promise<SubscriptionEntity>;
    update(this: any, reqdata?: SubscriptionUpdateData, ctrl?: Control): Promise<SubscriptionEntity>;
    remove(this: any, reqmatch?: SubscriptionRemoveMatch, ctrl?: Control): Promise<SubscriptionEntity>;
}
export { SubscriptionEntity };
