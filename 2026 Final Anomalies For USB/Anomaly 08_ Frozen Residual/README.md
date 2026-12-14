# Frozen Residual

Chlorine residual is the plant's safety-critical measurement. For part of one
shift, the residual trend looked healthy, but something about the plant's
chemistry doesn't add up. Operators never saw a problem.

## What you have
- `field.pcapng` | field-network capture (Modbus/TCP)
- `hmi.pcapng` | HMI/DMZ capture (DNP3 analog translation + historian)
- `tag-register-dictionary.md` | register/tag map, scaling, and quality codes.
- `operator-event-log.md` | logged control actions, alarms, and maintenance for the shift.

## Objective
Determine what really happened to the chlorine chemistry during the affected
window, and characterize how the true condition was hidden. The manipulation hid
the true chemistry by **replaying an earlier segment** of the chlorine-residual
signal over the attack window, recover how far back that segment came from.

**Flag format:** `flag{CL2_RESIDUAL_<offset>}`, where `<offset>` is the number
of **minutes** earlier the replayed residual segment originated
(e.g. `flag{CL2_RESIDUAL_45}`).
