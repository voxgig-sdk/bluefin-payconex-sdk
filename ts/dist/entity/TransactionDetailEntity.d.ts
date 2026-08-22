import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { TransactionDetail, TransactionDetailLoadMatch, TransactionDetailUpdateData } from '../BluefinPayconexTypes';
declare class TransactionDetailEntity extends BluefinPayconexEntityBase<TransactionDetail> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: TransactionDetailEntity): TransactionDetailEntity;
    load(this: any, reqmatch?: TransactionDetailLoadMatch, ctrl?: Control): Promise<TransactionDetailEntity>;
    update(this: any, reqdata?: TransactionDetailUpdateData, ctrl?: Control): Promise<TransactionDetailEntity>;
}
export { TransactionDetailEntity };
