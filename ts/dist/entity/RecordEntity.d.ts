import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { RecordType, RecordRemoveMatch } from '../BluefinPayconexTypes';
declare class RecordEntity extends BluefinPayconexEntityBase<RecordType> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: RecordEntity): RecordEntity;
    remove(this: any, reqmatch?: RecordRemoveMatch, ctrl?: Control): Promise<RecordEntity>;
}
export { RecordEntity };
