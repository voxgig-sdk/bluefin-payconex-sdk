import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { ListApiKeyScopesEntry, ListApiKeyScopesEntryListMatch } from '../BluefinPayconexTypes';
declare class ListApiKeyScopesEntryEntity extends BluefinPayconexEntityBase<ListApiKeyScopesEntry> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: ListApiKeyScopesEntryEntity): ListApiKeyScopesEntryEntity;
    list(this: any, reqmatch?: ListApiKeyScopesEntryListMatch, ctrl?: Control): Promise<ListApiKeyScopesEntryEntity[]>;
}
export { ListApiKeyScopesEntryEntity };
