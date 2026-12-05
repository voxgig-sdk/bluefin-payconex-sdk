import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { AccountUpdaterScheduleWithResult, AccountUpdaterScheduleWithResultListMatch } from '../BluefinPayconexTypes';
declare class AccountUpdaterScheduleWithResultEntity extends BluefinPayconexEntityBase<AccountUpdaterScheduleWithResult> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: AccountUpdaterScheduleWithResultEntity): AccountUpdaterScheduleWithResultEntity;
    list(this: any, reqmatch?: AccountUpdaterScheduleWithResultListMatch, ctrl?: Control): Promise<AccountUpdaterScheduleWithResultEntity[]>;
}
export { AccountUpdaterScheduleWithResultEntity };
