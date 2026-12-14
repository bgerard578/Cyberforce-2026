# Who Turned the Dial?

The Cyber Ridge water treatment plant runs an automated chlorine dosing process.
During one 8-hour shift, someone changed a dosing control from a host that should
not have been able to.

## What you have
- `field.pcapng` | the field-network capture (Modbus/TCP) for the full shift.
- `tag-register-dictionary.md` | the register/tag map and scaling.
- `writer-allowlist.md` | which sources are authorized to write which points.

## Objective
Find the unauthorized control write and identify who made it, what they changed,
and to what value.

**Flag format:** `flag{<source-ip>_CL2_DOSE_SP_<value>}` | the IP address of the
unauthorized writer and the setpoint value it wrote, in mg/L to 2 decimal places
(e.g. `flag{10.0.0.9_CL2_DOSE_SP_1.23}`).

