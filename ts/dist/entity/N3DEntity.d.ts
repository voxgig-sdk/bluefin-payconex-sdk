import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { N3D, N3DLoadMatch } from '../BluefinPayconexTypes';
declare class N3DEntity extends BluefinPayconexEntityBase<N3D> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: N3DEntity): N3DEntity;
    load(this: any, reqmatch?: N3DLoadMatch, ctrl?: Control): Promise<N3DEntity>;
}
export { N3DEntity };
