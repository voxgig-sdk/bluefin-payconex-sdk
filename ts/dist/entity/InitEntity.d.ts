import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { Init, InitCreateData } from '../BluefinPayconexTypes';
declare class InitEntity extends BluefinPayconexEntityBase<Init> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: InitEntity): InitEntity;
    create(this: any, reqdata?: InitCreateData, ctrl?: Control): Promise<InitEntity>;
}
export { InitEntity };
