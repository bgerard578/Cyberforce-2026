# Cyber Ridge WTP — Field-Network Modbus Writer Allowlist

**Scope:** Chlorine process, net - `10.21.1.0/24`
**Applies to:** all *write* function codes: FC05 (Write Single Coil), FC06 (Write
Single Register), FC15 (Write Multiple Coils), FC16 (Write Multiple Registers).
**Read polling (FC01/FC03) is unrestricted and not governed by this list.**

This allowlist enumerates every source that is *authorized* to write to
field devices, the addresses each may write, and the operational purpose. Any write
observed from a source **not** on this list, or to a point outside that source's
authorization, is a policy violation and must be investigated.

## Field devices

| Device | IP | MAC | Function |
|---|---|---|---|
| Chlorine dose RTU | `10.21.1.20` | `b2:6f:aa:01:ab:42` | dosing skid (setpoint, feed, pump, tank) |
| Analyzer PLC | `10.21.1.40` | `aa:bb:a8:9d:99:a8` | residual / pH / temp / ORP / turbidity |

## Authorized writers

| Source | IP | MAC | May write | Points (register / coil) | Purpose |
|---|---|---|---|---|---|
| Poller / gateway (primary Modbus master) | `10.21.1.50` | `a6:bf:6e:92:41:98` | FC05, FC06, FC15, FC16 | `.20` HR2 `CL2_DOSE_SP`, `.20` coils 1–2, `.40` coil 2 | Automatic control loop: setpoint scheduling, auto/manual, pump lead/lag, analyzer coil control |
| Operations HMI | `10.21.1.15` | `52:54:00:a1:15:01` | FC06 | `.20` HR2 `CL2_DOSE_SP` | Operator setpoint trim / confirm from the control room |
| Engineering workstation | `10.21.1.16` | `52:54:00:a1:16:02` | FC06, FC16 | `.40` HR40–41 (analyzer calibration constants); `.20` HR2 `CL2_DOSE_SP` (maintenance dosing pause, *change-ticket required*) | Analyzer calibration; supervised maintenance holds |

Notes:

- All authorized writes use unit id `1`.
- The RTU echoes any accepted register write, but the published setpoint each
  poll cycle is authoritative from the primary controller (`10.21.1.50`); external
  register writes are advisory and may not persist in the next readback.
- Engineering-workstation dosing changes on `.20` HR2 must have a matching entry in
  the operator/maintenance log.

## Out of scope / not authorized

No other host on `10.21.1.0/24` is permitted to issue Modbus writes to the field
devices.
