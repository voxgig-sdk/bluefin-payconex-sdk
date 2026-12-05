<?php
declare(strict_types=1);

// BluefinPayconex SDK utility: make_fetch_def

require_once __DIR__ . '/../core/Result.php';
require_once __DIR__ . '/Media.php';

class BluefinPayconexMakeFetchDef
{
    /**
     * @param BluefinPayconexContext $ctx
     * @return array{0: ?array<string, mixed>, 1: ?BluefinPayconexError}
     */
    public static function call(BluefinPayconexContext $ctx): array
    {
        $spec = $ctx->spec;
        if (!$spec) {
            return [null, $ctx->make_error('fetchdef_no_spec', 'Expected context spec property to be defined.')];
        }

        if (!$ctx->result) {
            $ctx->result = new BluefinPayconexResult([]);
        }
        $spec->step = 'prepare';

        [$url, $err] = ($ctx->utility->make_url)($ctx);
        if ($err) {
            return [null, $err];
        }

        $spec->url = $url;

        $fetchdef = ['url' => $url, 'method' => $spec->method, 'headers' => $spec->headers];
        if (null !== $ctx->ctrl->signal) {
            $fetchdef['signal'] = $ctx->ctrl->signal;
        }
        if ($spec->body !== null) {
            $fetchdef['body'] = BluefinPayconexMedia::requestBody($ctx->point, $spec->body);
        }

        return [$fetchdef, null];
    }
}
