import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { Iframe, IframeLoadMatch, IframeListMatch, IframeCreateData, IframeUpdateData, IframeRemoveMatch } from '../BluefinPayconexTypes';
declare class IframeEntity extends BluefinPayconexEntityBase<Iframe> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: IframeEntity): IframeEntity;
    load(this: any, reqmatch?: IframeLoadMatch, ctrl?: Control): Promise<IframeEntity>;
    list(this: any, reqmatch?: IframeListMatch, ctrl?: Control): Promise<IframeEntity[]>;
    create(this: any, reqdata?: IframeCreateData, ctrl?: Control): Promise<IframeEntity>;
    update(this: any, reqdata?: IframeUpdateData, ctrl?: Control): Promise<IframeEntity>;
    remove(this: any, reqmatch?: IframeRemoveMatch, ctrl?: Control): Promise<IframeEntity>;
}
export { IframeEntity };
