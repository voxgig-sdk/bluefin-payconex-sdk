import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { IframeInstance, IframeInstanceLoadMatch, IframeInstanceCreateData } from '../BluefinPayconexTypes';
declare class IframeInstanceEntity extends BluefinPayconexEntityBase<IframeInstance> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: IframeInstanceEntity): IframeInstanceEntity;
    load(this: any, reqmatch?: IframeInstanceLoadMatch, ctrl?: Control): Promise<IframeInstanceEntity>;
    create(this: any, reqdata?: IframeInstanceCreateData, ctrl?: Control): Promise<IframeInstanceEntity>;
}
export { IframeInstanceEntity };
