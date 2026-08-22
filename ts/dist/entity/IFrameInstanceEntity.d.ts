import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { IFrameInstance, IFrameInstanceLoadMatch } from '../BluefinPayconexTypes';
declare class IFrameInstanceEntity extends BluefinPayconexEntityBase<IFrameInstance> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: IFrameInstanceEntity): IFrameInstanceEntity;
    load(this: any, reqmatch?: IFrameInstanceLoadMatch, ctrl?: Control): Promise<IFrameInstanceEntity>;
}
export { IFrameInstanceEntity };
