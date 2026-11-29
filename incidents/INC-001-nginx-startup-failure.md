# INC-001 — Nginx Container Startup Failure

**Company:** Northstar Cloud Services  
**Project:** SignalOps — Monitoring and Incident Response  
**Environment:** Local development (Docker Desktop)  
**Incident Type:** Application startup failure  
**Status:** Resolved — Lab simulation  
**Affected Component:** Nginx container (`northstar-faulty`)

## 1. Incident Summary

During a controlled Docker troubleshooting exercise, an Nginx container failed to remain running after deployment.

The investigation focused on container status, application logs, and process exit codes. The failure was traced to an invalid Nginx configuration directive supplied in the container startup command.

A replacement container was started with a valid directive and verified using an HTTP request.

## 2. Impact

- The affected test container failed during startup.
- This was a local training exercise.
- No production users, Azure services, or customer workloads were affected.

## 3. Investigation

**Step 1 — Check container status**

Command: `docker ps -a --filter name=northstar-faulty`

The container was found in an exited state.

**Step 2 — Examine application logs**

Command: `docker logs northstar-faulty`

The Nginx startup configuration contained an unrecognized directive.

**Step 3 — Examine exit code**

Command: `docker inspect --format '{{.State.ExitCode}}' northstar-faulty`

The expected diagnostic result for this simulated failure is exit code `1`, indicating unsuccessful process termination.

## 4. Root Cause

The container was started with the invalid Nginx directive:

`nginx -g 'invalid_directive on;'`

Because Nginx could not recognize the directive, its startup process failed and the container exited.

The issue was caused by application startup configuration, not a Docker Engine failure.

## 5. Resolution

A replacement container named `northstar-recovered` was deployed using the valid command:

`nginx -g 'daemon off;'`

Container port 80 was published to `127.0.0.1:8083` on the local host.

The original faulty container was preserved for investigation.

## 6. Recovery Verification

Verification commands:

- `docker ps --filter name=northstar-recovered`
- `curl -I http://localhost:8083`

**Recovery criteria:**
- Replacement container shows a running status.
- HTTP endpoint returns `200 OK`.

## 7. Preventive Actions

1. Validate Nginx startup configuration before deployment.
2. Introduce automated container startup checks in CI/CD.
3. Implement application health checks and monitoring.
4. Maintain versioned container images to support recovery.
5. Document common failures and troubleshooting procedures.

## 8. Lessons Learned

Container status, application logs, and exit codes provide complementary diagnostic information.

A running container does not automatically guarantee a healthy application, so HTTP-based verification is also necessary.

Replacing a failed container with a known-good configuration provides a repeatable recovery process.

---

**Incident Classification:** Controlled training simulation  
**Documentation:** Northstar Cloud Services — SignalOps Portfolio
