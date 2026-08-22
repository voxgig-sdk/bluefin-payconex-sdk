import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { AccountUpdaterSchedule, AccountUpdaterScheduleCreateData } from '../BluefinPayconexTypes';
declare class AccountUpdaterScheduleEntity extends BluefinPayconexEntityBase<AccountUpdaterSchedule> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: AccountUpdaterScheduleEntity): AccountUpdaterScheduleEntity;
    create(this: any, reqdata?: AccountUpdaterScheduleCreateData, ctrl?: Control): Promise<AccountUpdaterScheduleEntity>;
}
export { AccountUpdaterScheduleEntity };
