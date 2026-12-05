import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { TransactionMeta, TransactionMetaCreateData } from '../BluefinPayconexTypes';
declare class TransactionMetaEntity extends BluefinPayconexEntityBase<TransactionMeta> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: TransactionMetaEntity): TransactionMetaEntity;
    create(this: any, reqdata?: TransactionMetaCreateData, ctrl?: Control): Promise<TransactionMetaEntity>;
}
export { TransactionMetaEntity };
