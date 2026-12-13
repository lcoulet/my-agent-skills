---
name: static-file-permissions-troubleshooting
description: Debug and resolve 403 errors when serving static files.
version: 1.0.0
author: Hermes Agent
license: MIT
---

# Static File Permissions Troubleshooting

Systematic procedure to diagnose and fix **403 Forbidden** errors when a web server cannot serve static files.

**Core principle:** The web server user must have **read** access to the directory and **execute** access to all parent directories in the path.

## When to Use

After deploying a static site and seeing 403 errors.

## The Five-Step Debugging Path

### Step 1 — Verify the 403

Check the web server logs for the exact request and response:

```bash
sudo journalctl -u caddy --no-pager -n 50 | grep "403"
```

---

### Step 2 — Confirm the Static Directory Exists and Has index.html

```bash
ls -la /home/loic/mediaplan/dist/index.html
```

- If missing → build the project:
  ```bash
  cd /home/loic/mediaplan
  npm run build
  ```

---

### Step 3 — Check Web Server Configuration

Ensure the server is configured to serve the correct directory:

```caddy
mediaplan.coulet.me {
    root * /home/loic/mediaplan/dist
    file_server
}
```

Validate:
```bash
sudo caddy validate --config /etc/caddy/Caddyfile
```

---

### Step 4 — Test Access as the Web Server User

```bash
sudo -u caddy ls /home/loic/mediaplan/dist
```

---

### Step 5 — Fix Permissions (Without chown on /home)

#### Option A — ACL
```bash
sudo setfacl -Rm u:caddy:r-x /home/loic/mediaplan/dist
sudo setfacl -Rdm u:caddy:r-x /home/loic/mediaplan/dist
```

#### Option B — Add User to Group
```bash
sudo usermod -aG loic caddy
sudo systemctl restart caddy
```

**Pitfalls:**
- Never use `chown` on `/home/loic`.
- Avoid `chmod 777`.
- ACLs are temporary.

---

## Quick Checklist

| Check | Command | Expected Result |
|-------|---------|-----------------|
| Directory exists | `ls -la /home/loic/mediaplan/dist` | Directory exists |
| index.html present | `ls -la /home/loic/mediaplan/dist/index.html` | File exists |
| Web server config correct | `sudo caddy validate --config /etc/caddy/Caddyfile` | Valid config |
| Web server user can access | `sudo -u caddy ls /home/loic/mediaplan/dist` | Success |
| Permissions correct | `getfacl /home/loic/mediaplan/dist` | `user:caddy:r-x` |

---

## References

- [Caddy file_server documentation](https://caddyserver.com/docs/caddyfile/directives/file_server)
- [setfacl man page](https://linux.die.net/man/1/setfacl)
