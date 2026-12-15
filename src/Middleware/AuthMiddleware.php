<?php
declare(strict_types=1);

namespace App\Middleware;

class AuthMiddleware
{
    public static function requireRole(string $userRole, array $allowedRoles): bool
    {
        if (!in_array($userRole, $allowedRoles, true)) {
            http_response_code(403);
            return false;
        }
        return true;
    }
}
