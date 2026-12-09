<p align="center">
<img src="banner.png" width="100%">
</p>

# Magisk DNS Servers

![Made for Magisk](https://img.shields.io/badge/Made%20for-Magisk-teal?style=for-the-badge&logo=magisk)
![GitHub Downloads](https://img.shields.io/github/downloads/DedBash/Magisk-DNS-Servers/total?color=green&style=for-the-badge&logo=github)
![GitHub Issues](https://img.shields.io/github/issues/DedBash/Magisk-DNS-Servers?style=for-the-badge&logo=github)
![GitHub License](https://img.shields.io/github/license/DedBash/Magisk-DNS-Servers?style=for-the-badge&logo=github)

### DNS ?? What's this ?

To make it short: a DNS server listen and give you the corresponding IP address of your website request, and its domain name (forum.xda-developers.com for example).

For the long version a little reading is necessary: https://en.wikipedia.org/wiki/Domain_Name_System

### The purpose of this module?
Forward all mobile data via an custom DNS provider.<br>
And the best part: there is only **one zip** now. You choose your DNS server directly while installing, no more hunting for the right download.


#### Warning:

Please note that your web provider can purely block all requests if you use customs DNS servers address. I can't do anything for that.<br>
Only one DNS server can be active at a time. Want another one? Just install the module again and choose a different one.<br>
Some kernels can't redirect IPv6 traffic (no IPv6 NAT). In that case the module blocks plain DNS over IPv6, so Android falls back to IPv4, which gets redirected. On an IPv6-only network this would kill your DNS, so if you are on one, create the file `/data/adb/modules/MagiskDNSServers/allow_ipv6_dns` and reboot.

### Requirements:
- An android device (something tells me if you're here it's because you have one..)
- Magisk installed (v20.4+ at least)
- five minutes of your free-times (and a little piece of your brain (just in case))
- working volume keys (you will need them, promise)


### How to install:
1. Download the zip: [MagiskDNSServers.zip](https://github.com/DedBash/Magisk-DNS-Servers/releases/latest/download/MagiskDNSServers.zip)
2. Open Magisk, go to Modules and tap "Install from storage"
3. Pick your DNS server with the volume keys:<br>
   **Vol-** = next entry<br>
   **Vol+** = confirm the shown entry<br>
   First you choose the provider, after that the variant (Standard, Malware blocking, Family...) if there is more than one.
4. Reboot, done!

You have one of my old single-DNS modules installed? No problem, it gets removed automatically on the next reboot.

<p align="center">
<img src="assets/install.gif" width="540" alt="Installing the module in the Magisk app and choosing Cloudflare - Malware blocking with the volume keys"><br>
<sub>3x Vol- and Vol+ for Cloudflare, then Vol- and Vol+ for Malware blocking</sub>
</p>

<details>
<summary>No volume keys? (e.g. flashing in recovery)</summary>

Just rename the zip so it ends with `-<key>.zip`, for example `MagiskDNSServers-cloudflare-malware.zip`. The installer sees the name and skips the menu.

| Provider | Keys |
|--|--|
| AdGuard | `adguard`, `adguard-family`, `adguard-unfiltered` |
| AliDNS | `alidns` |
| Baidu | `baidu` |
| Cloudflare | `cloudflare`, `cloudflare-malware`, `cloudflare-family` |
| DNS.WATCH | `dnswatch` |
| Google | `google` |
| Neustar | `neustar`, `neustar-malware`, `neustar-family` |
| NextDNS | `nextdns` |
| OpenDNS | `opendns` |
| Quad9 | `quad9-unsecured`, `quad9`, `quad9-ecs` |
| UncensoredDNS | `uncensoreddns` |
| Yandex | `yandex`, `yandex-safe`, `yandex-family` |
</details>


### Check if it worked:
Magisk:<br>
The module description in the Magisk app shows the DNS server you picked.

Termux (root):<br>
First execute `su` to be logged in as root.<br>
After that type `getprop | grep dns`. now you should see the new DNS servers

Malware blocking test:<br>
Did you pick Cloudflare Malware blocking or Family? Type `ping malware.testcategory.com` in Termux.<br>
You see `127.0.0.1` or `0.0.0.0`? The blocking works. You see a normal IP? Then something is wrong.

Web (Inaccurate):<br>
Go to https://www.dnsleaktest.com/ and run the standard test. now you should see something about the dns you have as "Hostname" or "ISP

Info:<br>
Please keep in mind that most apps unfortunately do not display the correct values. <a href="https://github.com/DedBash/Magisk-DNS-Servers/issues/1#issuecomment-1387693408">Bug Report</a>


### Build it yourself:
Want to build the zip yourself? Easy:
```
python build.py
```
and you get `dist/MagiskDNSServers-<version>.zip` from the [module](module) folder.<br>
All DNS servers live in [module/dns.list](module/dns.list), one line per server. Adding a new one is literally one line.


### New DNS
If you are missing a DNS server feel free to suggest it via a <a href="https://github.com/DedBash/Magisk-DNS-Servers/issues/new/choose">report</a>


### DNS Servers:
| Name | IPv4 | IPv6 | No Blocking* | Malware Blocking | Family Friendly |
|--|--|--|--|--|--|
| <a href="https://adguard-dns.io/">AdGuard</a> | ✅ | ✅ | ✅ | ✅ | ✅ |
| <a href="https://alidns.com/">AliDNS</a> | ✅ | ✅ | ✅ | ❌ | ❌ |
| <a href="https://dudns.baidu.com/">Baidu</a> | ✅ | ✅ | ✅ | ❌ | ❌ |
| <a href="https://1.1.1.1/">Cloudflare</a> | ✅ | ✅ | ✅ | ✅ | ✅ |
| <a href="https://dns.watch/">DNS.WATCH</a> | ✅ | ✅ | ✅ | ❌ | ❌ |
| <a href="https://developers.google.com/speed/public-dns">Google</a> | ✅ | ✅ | ✅ | ❌ | ❌ |
| <a href="https://www.publicdns.neustar/">Neustar</a> | ✅ | ✅ | ✅ | ✅ | ✅ |
| <a href="https://nextdns.io">NextDNS</a> | ✅ | ✅ | ✅ | ❌ | ❌ |
| <a href="https://www.opendns.com/">OpenDNS</a> | ✅ | ✅ | ✅ | ❌ | ❌ |
| <a href="https://www.quad9.net/">Quad9</a> | ✅ | ✅ | ✅ | ✅ | ✅ |
| <a href="https://blog.uncensoreddns.org/">UncensoredDNS</a> | ✅ | ✅ | ✅ | ❌ | ❌ |
| <a href="https://dns.yandex.com/">Yandex</a> | ✅ | ✅ | ✅ | ✅ | ✅ |

✅ = available | ❌ = unavailable<br>
All of them are in the one zip, you choose while installing.

List of DNS server IP addresses I used <a href="https://github.com/DedBash/Magisk-DNS-Servers/blob/main/Nameserver.list.md">here</a>

*No malware or advertisements are being blocked. However, certain pages, such as those containing explicit content, may be blocked due to Google SafeSearch or similar filtering technology.

### Support me
If you want to support me so that I can do something like this more, you are welcome to donate on https://www.buymeacoffee.com/DedBash.

I am still looking for sponsors for ping servers so that I can show you more precisely what the best server for you might be, specifically america and asia. if you know a good provider and would like to sponsor something like this please get in touch
