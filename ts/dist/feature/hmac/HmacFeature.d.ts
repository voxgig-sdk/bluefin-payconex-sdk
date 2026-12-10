import type { Context, FeatureOptions } from '../../types';
import type { BluefinPayconexSDK } from '../../BluefinPayconexSDK';
import { BaseFeature } from '../base/BaseFeature';
declare class HmacFeature extends BaseFeature {
    version: string;
    name: string;
    active: boolean;
    _client?: BluefinPayconexSDK;
    _options: any;
    _format: any;
    init(ctx: Context, options: FeatureOptions): void | Promise<any>;
    _sign(this: any, ctx: any, url: string, fetchdef: any): Promise<any>;
    _refuse(this: any, ctx: any, code: string, why: string): Error;
    _track(this: any, outcome: string): void;
}
declare function hmac(name: string, key: Uint8Array, data: Uint8Array): Promise<Uint8Array>;
export { HmacFeature, hmac, };
