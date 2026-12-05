import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { AccountUpdaterUpdate, AccountUpdaterUpdateListMatch } from '../BluefinPayconexTypes';
declare class AccountUpdaterUpdateEntity extends BluefinPayconexEntityBase<AccountUpdaterUpdate> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: AccountUpdaterUpdateEntity): AccountUpdaterUpdateEntity;
    list(this: any, reqmatch?: AccountUpdaterUpdateListMatch, ctrl?: Control): Promise<AccountUpdaterUpdateEntity[]>;
}
export { AccountUpdaterUpdateEntity };
