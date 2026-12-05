<?php
declare(strict_types=1);

// BluefinPayconex SDK utility: prepare_path

class BluefinPayconexPreparePath
{
    /**
     * @param BluefinPayconexContext $ctx
     * @return string
     */
    public static function call(BluefinPayconexContext $ctx): string
    {
        $point = $ctx->point;
        $parts = [];
        if ($point) {
            $p = \Voxgig\Struct\Struct::getprop($point, 'parts');
            if (is_array($p)) {
                $parts = $p;
            }
        }
        return \Voxgig\Struct\Struct::join($parts, '/', true);
    }
}
