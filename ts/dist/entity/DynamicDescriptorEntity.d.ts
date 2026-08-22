import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { DynamicDescriptor, DynamicDescriptorLoadMatch, DynamicDescriptorListMatch, DynamicDescriptorCreateData, DynamicDescriptorUpdateData, DynamicDescriptorRemoveMatch } from '../BluefinPayconexTypes';
declare class DynamicDescriptorEntity extends BluefinPayconexEntityBase<DynamicDescriptor> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: DynamicDescriptorEntity): DynamicDescriptorEntity;
    load(this: any, reqmatch?: DynamicDescriptorLoadMatch, ctrl?: Control): Promise<DynamicDescriptorEntity>;
    list(this: any, reqmatch?: DynamicDescriptorListMatch, ctrl?: Control): Promise<DynamicDescriptorEntity[]>;
    create(this: any, reqdata?: DynamicDescriptorCreateData, ctrl?: Control): Promise<DynamicDescriptorEntity>;
    update(this: any, reqdata?: DynamicDescriptorUpdateData, ctrl?: Control): Promise<DynamicDescriptorEntity>;
    remove(this: any, reqmatch?: DynamicDescriptorRemoveMatch, ctrl?: Control): Promise<DynamicDescriptorEntity>;
}
export { DynamicDescriptorEntity };
