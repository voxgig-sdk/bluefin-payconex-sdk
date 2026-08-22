import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { AccountUpdaterUpdate, AccountUpdaterUpdateLoadMatch } from '../BluefinPayconexTypes';
declare class AccountUpdaterUpdateEntity extends BluefinPayconexEntityBase<AccountUpdaterUpdate> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: AccountUpdaterUpdateEntity): AccountUpdaterUpdateEntity;
    load(this: any, reqmatch?: AccountUpdaterUpdateLoadMatch, ctrl?: Control): Promise<AccountUpdaterUpdateEntity>;
}
export { AccountUpdaterUpdateEntity };
