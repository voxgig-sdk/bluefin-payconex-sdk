import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { Account, AccountCreateData } from '../BluefinPayconexTypes';
declare class AccountEntity extends BluefinPayconexEntityBase<Account> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: AccountEntity): AccountEntity;
    create(this: any, reqdata?: AccountCreateData, ctrl?: Control): Promise<AccountEntity>;
}
export { AccountEntity };
