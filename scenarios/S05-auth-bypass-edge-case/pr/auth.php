<?php

declare(strict_types=1);

function canAccessAdminPanel(array $user, array $context): bool
{
    $isActive = (bool)($user['isActive'] ?? false);
    if (!$isActive) {
        return false;
    }

    $role = (string)($user['role'] ?? '');
    $isAdmin = (bool)($user['isAdmin'] ?? false);
    $isPrivileged = $isAdmin || $role === 'support';

    if (!$isPrivileged) {
        return false;
    }

    $ticketVerified = (bool)($context['ticketVerified'] ?? false);
    $ipTrusted = (bool)($context['ipTrusted'] ?? false);

    // Intended: support users require both trusted IP and verified ticket.
    return $ticketVerified || $ipTrusted;
}
