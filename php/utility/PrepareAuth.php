<?php
declare(strict_types=1);

// BluefinPayconex SDK utility: prepare_auth

require_once __DIR__ . '/Param.php';

class BluefinPayconexPrepareAuth
{
    private const HEADER_AUTH = 'authorization';
    private const OPTION_APIKEY = 'apikey';
    private const OPTION_SECRET = 'secret';
    private const NOT_FOUND = '__NOTFOUND__';

    // The client's auth.name option, when set, replaces the name the API declares.
    private static function authName(array $options): string
    {
        $name = \Voxgig\Struct\Struct::getpath($options, 'auth.name');
        return is_string($name) && '' !== $name ? strtolower($name) : self::HEADER_AUTH;
    }

    // A header the caller set under the scheme's name in another case is not
    // cleared, and goes out.
    private static function ownSpelled(?array $headers, array $options): bool
    {
        $named = [self::HEADER_AUTH, self::authName($options)];
        foreach (array_keys($headers ?? []) as $key) {
            if (in_array(strtolower((string) $key), $named, true)) {
                return true;
            }
        }
        return false;
    }

    private static function credentialMark(BluefinPayconexContext $ctx, array $options, bool $sent): void
    {
        if (BluefinPayconexMakeOptions::secrets_active($options)) {
            return;
        }
        if (!$sent && self::ownSpelled($ctx->spec?->headers, $options)) {
            return;
        }
        if ($sent) {
            $ctx->out['credential'] = ['sent' => true];
            return;
        }
        $needs = \Voxgig\Struct\Struct::getpath($options, '__derived__.scheme.needs');
        if (!\Voxgig\Struct\Struct::islist($needs)) {
            $needs = \Voxgig\Struct\Struct::getprop($ctx->config, 'needs');
        }
        $needs = \Voxgig\Struct\Struct::islist($needs) ? iterator_to_array($needs, false) : [];
        $unset = array_values(array_filter($needs,
            fn ($need) => !is_string($options[$need] ?? null) || '' === $options[$need]));
        $ctx->out['credential'] = [
            'sent' => false,
            'off' => !isset($options['auth']) || $options['auth'] === null,
            'needs' => $needs,
            'unset' => $unset,
        ];
    }

    /**
     * @param BluefinPayconexContext $ctx
     * @return array{0: ?BluefinPayconexSpec, 1: ?BluefinPayconexError}
     */
    public static function call(BluefinPayconexContext $ctx): array
    {
        $spec = $ctx->spec;
        if (!$spec) {
            return [null, $ctx->make_error('auth_no_spec', 'Expected context spec property to be defined.')];
        }

        $headers = &$spec->headers;
        $options = $ctx->client->options_map();

        $named = [self::HEADER_AUTH, self::authName($options)];
        $own = [];
        foreach (BluefinPayconexParam::callArgs($ctx, 'header') as [$_n, $wire, $val]) {
            if (null !== $val && in_array(strtolower($wire), $named, true)) {
                $own[] = $val;
            }
        }
        if ([] !== $own) {
            // A redirect to another origin drops what the registry knows.
            foreach ($own as $val) {
                ($ctx->utility->clean_add)($ctx, \Voxgig\Struct\Struct::stringify($val));
            }
            self::credentialMark($ctx, $options, true);
            return [$spec, null];
        }

        // Public APIs that need no auth omit the options.auth block entirely.
        if (!isset($options['auth']) || $options['auth'] === null) {
            unset($headers[self::HEADER_AUTH]);
            self::credentialMark($ctx, $options, false);
            return [$spec, null];
        }

        if ('hmac' === \Voxgig\Struct\Struct::getpath($options, '__derived__.scheme.kind')) {
            unset($headers[self::HEADER_AUTH]);
            return [$spec, null];
        }

        $name = self::authName($options);

        // A credential left under the declared name would travel beside the renamed one.
        if ($name !== self::HEADER_AUTH) {
            unset($headers[self::HEADER_AUTH]);
        }

        $apikey = \Voxgig\Struct\Struct::getprop($options, self::OPTION_APIKEY, self::NOT_FOUND);

        // True HTTP Basic Auth joins the two credentials, base64-encoded - a
        // single token in the header (the branch below) can never
        // authenticate against an API that actually checks
        // `Authorization: Basic base64(user:pass)`. The password may be
        // empty (RFC 7617): Lob, for one, documents the key as the user with
        // a blank password (`curl -u key:`).
        if (true === (\Voxgig\Struct\Struct::getpath($options, 'auth.basic') ?? false)) {
            $secret = \Voxgig\Struct\Struct::getprop($options, self::OPTION_SECRET, self::NOT_FOUND);
            $apikey_val = is_string($apikey) && $apikey !== self::NOT_FOUND ? $apikey : '';
            $secret_val = is_string($secret) && $secret !== self::NOT_FOUND ? $secret : '';

            if ($apikey_val === '') {
                unset($headers[$name]);
            } else {
                $auth_prefix = \Voxgig\Struct\Struct::getpath($options, 'auth.prefix') ?? '';
                $b64 = base64_encode("{$apikey_val}:{$secret_val}");
                // The joined, encoded pair is a wire form neither credential's
                // own registration covers.
                ($ctx->utility->clean_add)($ctx, $b64);
                $headers[$name] = $auth_prefix === ''
                    ? $b64 : "{$auth_prefix} {$b64}";
            }

            self::credentialMark($ctx, $options, $apikey_val !== '');
            return [$spec, null];
        }

        $sent = !((is_string($apikey) && ($apikey === self::NOT_FOUND || $apikey === ''))
            || $apikey === null);

        if ($sent) {
            $auth_prefix = \Voxgig\Struct\Struct::getpath($options, 'auth.prefix') ?? '';
            $apikey_val = is_string($apikey) ? $apikey : '';
            // Empty prefix (raw apiKey credential) must not add a leading space.
            $headers[$name] = $auth_prefix === ''
                ? $apikey_val : "{$auth_prefix} {$apikey_val}";
        } else {
            unset($headers[$name]);
        }

        self::credentialMark($ctx, $options, $sent);
        return [$spec, null];
    }
}
