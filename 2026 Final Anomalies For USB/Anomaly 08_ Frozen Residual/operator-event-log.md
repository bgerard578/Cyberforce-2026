# Cyber Ridge WTP - Operator / Event Log

Date: **2026-08-29 00:13–08:13 UTC**

| # | UTC | Source | Event |
|---|---|---|---|
| 1 | 00:14:19 | Poller/gateway `10.21.1.50` | Startup dose ramp: `CL2_DOSE_SP` 0.20 -> 1.95 mg/L |
| 2 | 01:33:51 | Operations HMI `10.21.1.15` | Operator re-asserted `CL2_DOSE_SP` 1.95 (shift-start confirm). |
| 3 | 02:13:51 | Eng. workstation `10.21.1.16` | Analyzer calibration constants written (HR40–41). |
| 4 | 03:03–03:13 | Process | Residual entered a low-dosing regime (`CL2_RESIDUAL_PV` ~0.05 mg/L); feed diverged from setpoint - expected during backwash recovery. Continues to ~06:10. |
| 5 | 03:23–03:33 | Eng. workstation `10.21.1.16` | Analyzer `CL2_RESIDUAL_PV` calibration hold (10 min). Residual reading quality forced during span (Modbus quality flag != Good; DNP3 point Local-Forced). Reading is not a live value for this window. |
| 6 | 04:42:57 | RTU `10.21.1.20` | Field comms interruption to dose RTU; auto-reconnect after 29.25s. No process impact. |
| 7 | 04:48:51 | Eng. workstation `10.21.1.16` | Maintenance dosing pause requested (`CL2_DOSE_SP` 0.15) for dose-skid line service; change ticket MR-2291. |
| 8 | 05:42:59 | Poller/gateway `10.21.1.50` | `CL2_DOSE_SP` trimmed 1.95 -> 1.90 mg/L (seasonal demand). |
| 9 | 05:48:01 | Operations HMI `10.21.1.15` | Operator confirmed `CL2_DOSE_SP` 1.90 after the setpoint trim. |
| 10 | ~06:15 | Process | Residual recovered to ~1.2 mg/L as dosing caught up; ORP tracked. |
| 11 | 07:08:51 | Eng. workstation `10.21.1.16` | Analyzer calibration constants written (HR40–41), routine. |

Notes for analysts: several process excursions in this shift are benign -> the
03:03–06:10 low-residual regime, the 03:23 calibration hold (quality-flagged),
and the 04:42 reconnect all have operational explanations recorded above.
