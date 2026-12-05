import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { ApiKeyScope, ApiKeyScopeListMatch } from '../BluefinPayconexTypes';
declare class ApiKeyScopeEntity extends BluefinPayconexEntityBase<ApiKeyScope> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: ApiKeyScopeEntity): ApiKeyScopeEntity;
    list(this: any, reqmatch?: ApiKeyScopeListMatch, ctrl?: Control): Promise<ApiKeyScopeEntity[]>;
}
export { ApiKeyScopeEntity };
