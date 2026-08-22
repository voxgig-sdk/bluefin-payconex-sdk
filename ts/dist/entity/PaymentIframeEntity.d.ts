import { BluefinPayconexEntityBase } from '../BluefinPayconexEntityBase';
import type { BluefinPayconexSDK } from '../BluefinPayconexSDK';
import type { Control } from '../types';
import type { PaymentIframe, PaymentIframeRemoveMatch } from '../BluefinPayconexTypes';
declare class PaymentIframeEntity extends BluefinPayconexEntityBase<PaymentIframe> {
    constructor(client: BluefinPayconexSDK, entopts: any);
    make(this: PaymentIframeEntity): PaymentIframeEntity;
    remove(this: any, reqmatch?: PaymentIframeRemoveMatch, ctrl?: Control): Promise<PaymentIframeEntity>;
}
export { PaymentIframeEntity };
