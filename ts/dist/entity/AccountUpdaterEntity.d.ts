import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { AccountUpdater, AccountUpdaterRemoveMatch } from '../BluefinPayconexTypes';
declare class AccountUpdaterEntity extends BluefinPayconexEntityBase<AccountUpdater> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: AccountUpdaterEntity): AccountUpdaterEntity;
    remove(this: any, reqmatch?: AccountUpdaterRemoveMatch, ctrl?: Control): Promise<AccountUpdaterEntity>;
}
export { AccountUpdaterEntity };
