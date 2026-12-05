import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { ApplePayMerchantDetail, ApplePayMerchantDetailLoadMatch, ApplePayMerchantDetailCreateData } from '../BluefinPayconexTypes';
declare class ApplePayMerchantDetailEntity extends BluefinPayconexEntityBase<ApplePayMerchantDetail> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: ApplePayMerchantDetailEntity): ApplePayMerchantDetailEntity;
    load(this: any, reqmatch?: ApplePayMerchantDetailLoadMatch, ctrl?: Control): Promise<ApplePayMerchantDetailEntity>;
    create(this: any, reqdata?: ApplePayMerchantDetailCreateData, ctrl?: Control): Promise<ApplePayMerchantDetailEntity>;
}
export { ApplePayMerchantDetailEntity };
