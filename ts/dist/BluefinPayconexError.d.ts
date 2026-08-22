import { Context } from './Context';
declare class BluefinPayconexError extends Error {
    isBluefinPayconexError: boolean;
    sdk: string;
    code: string;
    ctx: Context;
    status: number;
    get notFound(): boolean;
    constructor(code: string, msg: string, ctx: Context);
}
export { BluefinPayconexError };
