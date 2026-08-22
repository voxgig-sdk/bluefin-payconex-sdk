import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { ThreeDSecureStatus, ThreeDSecureStatusLoadMatch } from '../BluefinPayconexTypes';
declare class ThreeDSecureStatusEntity extends BluefinPayconexEntityBase<ThreeDSecureStatus> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: ThreeDSecureStatusEntity): ThreeDSecureStatusEntity;
    load(this: any, reqmatch?: ThreeDSecureStatusLoadMatch, ctrl?: Control): Promise<ThreeDSecureStatusEntity>;
}
export { ThreeDSecureStatusEntity };
