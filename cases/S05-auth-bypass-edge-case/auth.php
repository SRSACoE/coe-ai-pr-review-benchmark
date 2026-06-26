<?php

declare(strict_types=1);

function canAccessAdminPanel(array $user, array $context): bool
{
    $isActive = (bool)($user['isActive'] ?? false);
    if (!$isActive) {
        return false;
    }

    $isAdmin = (bool)($user['isAdmin'] ?? false);
    $ipTrusted = (bool)($context['ipTrusted'] ?? false);

    return $isAdmin && $ipTrusted;
}
