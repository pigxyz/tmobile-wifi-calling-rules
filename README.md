# T-Mobile / Ultra / Tello / Helium Wi-Fi Calling Rules

Rules for routing T-Mobile MVNO Wi-Fi Calling IMS/ePDG traffic through a US policy group while keeping selected IMS/ePDG DNS answers real instead of fake IPs.

## Rule list

Main `.list` URL:

```text
https://raw.githubusercontent.com/pigxyz/tmobile-wifi-calling-rules/main/rule/Surge/TMobileWiFiCalling/TMobileWiFiCalling.list
```

The main file follows the common iOS rule-list style used by projects such as `blackmatrix7/ios_rule_script`:

```text
rule/Surge/TMobileWiFiCalling/TMobileWiFiCalling.list
```

## Mihomo / Clash rule-provider

Mihomo supports text-format rule providers. Add this to your config:

```yaml
rule-providers:
  tmobile-wifi-calling:
    type: http
    behavior: classical
    format: text
    url: "https://raw.githubusercontent.com/pigxyz/tmobile-wifi-calling-rules/main/rule/Surge/TMobileWiFiCalling/TMobileWiFiCalling.list"
    path: ./ruleset/tmobile-wifi-calling.list
    interval: 86400

rules:
  - RULE-SET,tmobile-wifi-calling,Huan US
```

Replace `Huan US` with the exact policy group name in your own config if needed.

## DNS fake-IP bypass

If your client uses Mihomo fake-IP DNS, merge these hostnames into `dns.fake-ip-filter`:

```yaml
dns:
  fake-ip-filter:
    - crl.t-mobile.com
    - eas3.msg.t-mobile.com
    - mascns.t-mobile.com
    - ns.sipgeo.t-mobile.com
    - epdg.epc.mnc240.mcc310.pub.3gppnetwork.org
    - epdg.epc.mnc260.mcc310.pub.3gppnetwork.org
    - ss.epdg.epc.mnc260.mcc310.pub.3gppnetwork.org
    - ss.epdg.epc.geo.mnc260.mcc310.pub.3gppnetwork.org
```

For Surge-compatible clients, see `snippets/surge.conf`.

## Notes

- The `.list` file intentionally does not include `Huan US`, `DIRECT`, or any other policy name. The policy is selected by the consuming rule-set line.
- `always-real-ip` is a DNS option, not a rule-provider rule. Keep it in the DNS/general config surface of clients that support it.
- `ultramobile.com` is not included because the original rule was disabled.
