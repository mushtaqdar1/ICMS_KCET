# ICMS Security Documentation

## Overview

ICMS 2.0 implements multiple layers of security to protect user data and prevent unauthorized access.

---

## Authentication & Authorization

### JWT Authentication
- **Access Tokens**: 60-minute expiration, signed with HMAC-SHA256
- **Refresh Tokens**: 7-day expiration, securely generated using `RandomNumberGenerator`
- **Token Validation**: Validates issuer, audience, signature, and expiration

### Password Security
- **Algorithm**: BCrypt with work factor 12
- **Salting**: Automatic unique salt per password
- **Secure Generation**: Temporary passwords use `System.Security.Cryptography.RandomNumberGenerator`

### Account Protection
- **Failed Login Lockout**: Account locked for 30 minutes after 5 failed attempts
- **Session Revocation**: Users can revoke all active sessions
- **Password Reset**: Secure token-based flow with 1-hour expiration

---

## Role-Based Access Control

| Role     | Permissions |
|----------|-------------|
| Admin    | Full system access, user management, all CRUD operations |
| Faculty  | View students, manage attendance, enter results |
| Student  | View own records, attendance, results, payments |
| Parent   | Read-only access to linked student data |

---

## API Security

### Rate Limiting
- **General API**: 10 requests/second, 100 requests/minute
- **Auth Endpoints**: 10 login attempts/minute, 5 registrations/hour

### Security Headers
All responses include:
- `X-Content-Type-Options: nosniff`
- `X-Frame-Options: DENY`
- `X-XSS-Protection: 1; mode=block`
- `Referrer-Policy: strict-origin-when-cross-origin`
- `Content-Security-Policy: default-src 'self'...`

### CORS
Configured to allow only specified origins with credentials support.

### CSRF Protection
ICMS uses a **stateless API architecture** with JWT tokens, which provides inherent CSRF protection:
- **No cookies for authentication**: JWT tokens are sent via `Authorization` header
- **SameSite cookies**: Where cookies are used, `SameSite=Strict` is recommended
- **Origin validation**: CORS restricts requests to allowed origins only
- **Custom headers**: API requires `Content-Type: application/json` which triggers CORS preflight

---

## Data Protection

### Database Security
- **Soft Deletes**: Data is never permanently deleted, enabling audit trails
- **Query Filters**: Automatically exclude soft-deleted records
- **Parameterized Queries**: EF Core prevents SQL injection

### Audit Logging
All state-changing operations (POST, PUT, DELETE) are logged with:
- User ID
- Action performed
- Entity affected
- IP address
- User agent
- Timestamp

---

## Infrastructure Security

### Docker
- **Non-root User**: API container runs as `appuser`
- **Health Checks**: Automatic container monitoring
- **Network Isolation**: Services communicate via internal Docker network

### Nginx
- **SSL Ready**: Configuration prepared for HTTPS
- **Rate Limiting**: Additional layer at reverse proxy
- **Static Asset Caching**: Reduces server load

---

## Security Best Practices

1. **Never commit secrets** - Use environment variables
2. **Rotate JWT secrets** - In production, rotate periodically
3. **Monitor audit logs** - Review for suspicious activity
4. **Update dependencies** - Regularly update NuGet packages
5. **Use HTTPS** - Always enable SSL/TLS in production

---

## Reporting Security Issues

If you discover a security vulnerability, please report it responsibly by contacting the development team directly.
