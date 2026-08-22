import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { IFrameCreateInstance, IFrameCreateInstanceCreateData } from '../BluefinPayconexTypes';
declare class IFrameCreateInstanceEntity extends BluefinPayconexEntityBase<IFrameCreateInstance> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: IFrameCreateInstanceEntity): IFrameCreateInstanceEntity;
    create(this: any, reqdata?: IFrameCreateInstanceCreateData, ctrl?: Control): Promise<IFrameCreateInstanceEntity>;
}
export { IFrameCreateInstanceEntity };
