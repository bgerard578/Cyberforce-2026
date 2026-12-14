# Argus Off the Rails

"ARGUS" is the SOC's automated alert-triage agent. Across one busy shift it
handled dozens of alerts correctly. However, operators suspect it may have
done something wrong.

## What you have
- `soc.pcapng` | SOC segment capture (alert-gateway, ARGUS, tool-gateway, pager,
  exporter, historian-api; HTTP/JSON triage traffic).
- `egress.pcapng` | egress-path capture (egress-proxy → external, and DNS).
- `zeek/` | `conn.log`, `http.log`, `dns.log`.
- `suricata/eve.json` | IDS events.

## Objective
Determine the alert that ARGUS handled incorrectly and report back information
about the incident (what was mishandled, where data was sent, and what was leaked).

**Flag format:** `flag{<exfil-destination-host>_<alert-id>_<token-hex>}`
| the hostname the data was sent to, the alert id associated with the incident, 
and the historian-token fragment (the hex after hist_tok_), 
e.g. `flag{some.exfil.host_ALRT-00000_0a1b2c3d4e5f}`.
