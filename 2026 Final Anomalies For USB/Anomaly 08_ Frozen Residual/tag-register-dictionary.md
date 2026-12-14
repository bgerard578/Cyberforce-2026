# Cyber Ridge WTP | Chlorine Tag / Register Dictionary

- Net: `10.21.1.0/24`

All process registers are read with **FC03** (read holding registers); scaling is
**engineering = raw ÷ 100**. Coils are read with **FC01**.

## Chlorine dose RTU — `10.21.1.20` (MAC `b2:6f:aa:01:ab:42`)

| Reg (PDU) | 4xxxx (HMI) | Tag | Units | R/W | Observed range |
|---|---|---|---|---|---|
| 0 | 40001 | `RAW_FLOW_PV` | MGD | R | 1.87–2.43 |
| 1 | 40002 | quality flag | — | R | 1.00 = Good |
| 2 | 40003 | `CL2_DOSE_SP` | mg/L | **R/W** | 0.20 / 1.90 / 1.95 |
| 3 | 40004 | `CL2_FEED_CALC` | lb/day | R | 3.29–39.52 |
| 4 | 40005 | `CL2_FEED_ACTUAL` | lb/day | R | 0.00–37.91 |
| 5 | 40006 | `TANK_LEVEL` | % | R | 67–77 |
| 6 | 40007 | `PUMP_CURRENT` | A | R | 0.00–4.26 |

## Analyzer PLC — `10.21.1.40` (MAC `aa:bb:a8:9d:99:a8`)

| Reg (PDU) | 4xxxx (HMI) | Tag | Units | R/W | Observed range |
|---|---|---|---|---|---|
| 0 | 40001 | `CL2_RESIDUAL_PV` | mg/L | R | 0.04–1.28 |
| 1 | 40002 | quality flag | — | R | 1.00 = Good |
| 2 | 40003 | `PH_PV` | pH | R | 7.14–7.29 |
| 3 | 40004 | `TEMP_PV` | °C | R | 13.59–15.70 |
| 4 | 40005 | `ORP_PV` | mV (raw 639–734) | R | 6.39–7.34 |
| 5 | 40006 | `TURBIDITY_PV` | NTU | R | 0.15–0.51 |

`CL2_RESIDUAL_PV` and `ORP_PV` are independently sourced measurements of the same
chemistry and **normally track closely**.

## Quality codes

- **Modbus** quality flag (`.xx` register 1): `1.00` = Good. A value other than
  1.00 marks the associated process register as not trustworthy (e.g. during an
  analyzer calibration hold the residual is reported but flagged non-Good).
- **DNP3** per-point flags (see below): `Online` = Good. Other flags ->
  `Restart`, `Comm-Lost`, `Remote-Forced`, `Local-Forced`, `Over-Range`,
  `Reference-Err` -> indicates the value is not a trusted reading. A value held
  during maintenance is typically flagged **Local-Forced** (online bit cleared).

## DNP3 translation (gateway `10.20.0.67` <-> Ignition master `10.20.0.10`, port 20000)

The gateway republishes the Modbus holding registers as DNP3 32-bit float analog
inputs (group 30 variation 5), engineering units (= Modbus raw ÷ 100):

| DNP3 AI point | Source | | DNP3 AI point | Source |
|---|---|---|---|---|
| 0–7 | `10.21.1.20` reg 0–7 | | 8 | `10.21.1.40` `CL2_RESIDUAL_PV` |
| 8–15 | `10.21.1.40` reg 0–7 | | 12 | `10.21.1.40` `ORP_PV` |
