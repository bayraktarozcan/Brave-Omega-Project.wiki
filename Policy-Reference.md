> **Language / Dil** &nbsp;
> [EN English](#-english) &nbsp;·&nbsp; [TR Türkçe](#-türkçe)

<a id="-english"></a>

# 📋 Policy Reference — Complete Registry Table

Complete policy reference for Brave Omega v2.1.

---

## Level Overview

| Level | Policies | HKCU | HKLM | Cumulative |
|-------|----------|------|------|------------|
| **1. Brave Only** | 13 Brave-specific | — | 13 | Base |
| **2. Essential** ⭐ | 30 (13 + 17) | UsageStatsInSample | 30 | Includes Level 1 |
| **3. Balanced** | 46 (30 + 16) | UsageStatsInSample | 46 | Includes Levels 1-2 |
| **4. Strict** | 68 (46 + 22) | UsageStatsInSample | 68 | Includes Levels 1-3 |

## Core Policies (Essential Level)

> Note: For the complete list of all 68 policies, see the PowerShell script source.

| # | Registry Key | Hive | Value | Effect |
|---|--------------|------|-------|--------|
| 1 | `UsageStatsInSample` | HKCU | `0` | Disables browser-level usage statistics sampling sent to Brave servers |
| 2 | `BraveRewardsDisabled` | HKLM | `1` | Removes Rewards ad system, BAT token earning engine, and push notifications |
| 3 | `BraveWalletDisabled` | HKLM | `1` | Removes integrated crypto wallet module, toolbar button, and background services |
| 4 | `BraveVPNDisabled` | HKLM | `1` | Removes VPN toolbar button and blocks the Brave VPN background service network |
| 5 | `BraveAIChatEnabled` | HKLM | `0` | Disables Leo AI Chat engine, conversation history, and all API connections |
| 6 | `BraveStatsPingEnabled` | HKLM | `0` | Stops periodic status and authentication pings to Brave servers |
| 7 | `MetricsReportingEnabled` | HKLM | `0` | Disables Chromium core metrics collection and external telemetry reporting |
| 8 | `SafeBrowsingExtendedReportingEnabled` | HKLM | `0` | Stops extended site data reports during Safe Browsing checks (core SB unaffected) |
| 9 | `usagestats` *(per GUID)* | HKCU | `0` | Disables Omaha updater telemetry per application GUID identifier |
| 10 | `BraveP3AEnabled` *(v1.2+)* | HKLM | `0` | Disables Privacy-Preserving Product Analytics (P3A) data transmission |
| 11 | `BraveWebDiscoveryEnabled` *(v1.2+)* | HKLM | `0` | Disables Web Discovery Project data contribution to Brave Search index |
| 12 | `BraveTalkDisabled` *(v1.2+)* | HKLM | `1` | Disables Brave Talk video conferencing widget and call options |
| 13 | `BraveNewsDisabled` *(v1.2+)* | HKLM | `1` | Disables Brave News feed on New Tab Page |
| 14 | `BravePlaylistEnabled` *(v1.2+)* | HKLM | `0` | Disables Brave Playlist feature for offline media playback |
| 15 | `BraveSpeedreaderEnabled` *(v1.2+)* | HKLM | `0` | Disables Speedreader mode and article cleaning suggestions |
| 16 | `BraveWaybackMachineEnabled` *(v1.2+)* | HKLM | `0` | Disables Internet Archive Wayback Machine integration on 404 errors |
| 17 | `TorDisabled` *(v1.2+)* | HKLM | `1` | Disables Tor network integration and "New Private Window with Tor" |

---

## Policy Categories

| Category | Policies | Count |
|----------|----------|-------|
| **Telemetry & Analytics** | `UsageStatsInSample`, `MetricsReportingEnabled`, `BraveStatsPingEnabled`, `SafeBrowsingExtendedReportingEnabled`, `usagestats`, `BraveP3AEnabled`, `BraveWebDiscoveryEnabled` | 7 |
| **Monetization / Crypto** | `BraveRewardsDisabled`, `BraveWalletDisabled`, `BraveVPNDisabled` | 3 |
| **AI / Smart Features** | `BraveAIChatEnabled` | 1 |
| **Content / UI Features** | `BraveTalkDisabled`, `BraveNewsDisabled`, `BravePlaylistEnabled`, `BraveSpeedreaderEnabled`, `BraveWaybackMachineEnabled` | 5 |
| **Privacy / Security** | `TorDisabled`, `BraveVPNDisabled` | 2 |
| **Total** | | **68** |

---

## Registry Paths

| Hive | Path |
|------|------|
| **HKCU (Tier 1)** | `HKCU:\Software\BraveSoftware\Brave-Browser` |
| **HKLM (Tier 2)** | `HKLM:\SOFTWARE\Policies\BraveSoftware\Brave` |
| **Omaha GUID (Tier 3)** | `HKCU:\Software\BraveSoftware\Update\ClientState\{GUID}` |

---

## Version Added

| Policy | Added In |
|--------|----------|
| `UsageStatsInSample` | v1.0 |
| `BraveRewardsDisabled` | v1.0 |
| `BraveWalletDisabled` | v1.0 |
| `BraveVPNDisabled` | v1.0 |
| `BraveAIChatEnabled` | v1.0 |
| `BraveStatsPingEnabled` | v1.0 |
| `MetricsReportingEnabled` | v1.0 |
| `SafeBrowsingExtendedReportingEnabled` | v1.0 |
| `usagestats` (Omaha) | v1.0 |
| `BraveP3AEnabled` | v1.2 |
| `BraveWebDiscoveryEnabled` | v1.2 |
| `BraveTalkDisabled` | v1.2 |
| `BraveNewsDisabled` | v1.2 |
| `BravePlaylistEnabled` | v1.2 |
| `BraveSpeedreaderEnabled` | v1.2 |
| `BraveWaybackMachineEnabled` | v1.2 |
| `TorDisabled` | v1.2 |

---

## Verification

After running Brave Omega, verify all policies at:
```
brave://policy
```

All 30 Essential-level policies should show as **Active** (green checkmark).

---

## Excluded Policies (Documented)

| Policy | Reason |
|--------|--------|
| `BraveShieldsDefault` | Not in Brave's official ADMX templates. Shields managed via URL-based policies (`BraveShieldsEnabledForUrls`, `BraveShieldsDisabledForUrls`). Global aggressive mode applied via Preferences JSON, not enterprise registry policy. |

---

## Sources

| Source | URL |
|--------|-----|
| Brave ADMX Templates | [brave.com/enterprise](https://brave.com/enterprise/) |
| Chromium Enterprise Policies | [chromium.org/administrators/policy-list-3](https://www.chromium.org/administrators/policy-list-3) |
| Google Omaha Architecture | [omaha documentation](https://github.com/google/omaha) |

---

## Related Pages

- [🏗️ Architecture](Architecture) — Three-tier enforcement model
- [🔧 Installation](Installation) — How to apply policies
- [🛡️ Security](Security) — Safety model
- [🔍 Troubleshooting](Troubleshooting) — Policy verification issues

---

---

<a id="-türkçe"></a>

# 📋 Politika Başvurusu — Tam Kayıt Defteri Tablosu

Brave Omega v2.1 için tam politika başvurusu.

---

## Seviye Genel Bakış

| Seviye | Politika | HKCU | HKLM | Kümülatif |
|--------|----------|------|------|-----------|
| **1. Brave Yalniz** | 13 Brave'e özgü | — | 13 | Temel |
| **2. Temel** ⭐ | 30 (13 + 17) | UsageStatsInSample | 30 | 1. Seviyeyi kapsar |
| **3. Dengeli** | 46 (30 + 16) | UsageStatsInSample | 46 | 1-2. Seviyeleri kapsar |
| **4. Katı** | 68 (46 + 22) | UsageStatsInSample | 68 | 1-3. Seviyeleri kapsar |

## Temel Politika Seti (Essential Level)

> Not: 68 politikanın tam listesi için PowerShell betik kaynağına bakın.

| # | Kayıt Defteri Anahtarı | Kovan | Değer | Etki |
|---|------------------------|-------|-------|------|
| 1 | `UsageStatsInSample` | HKCU | `0` | Brave sunucularına gönderilen tarayıcı düzeyi kullanım istatistiği örneklemesini devre dışı bırakır |
| 2 | `BraveRewardsDisabled` | HKLM | `1` | Rewards reklam sistemini, BAT jeton kazanç motorunu ve bildirim altyapısını kaldırır |
| 3 | `BraveWalletDisabled` | HKLM | `1` | Tümleşik kripto cüzdan modülünü, araç çubuğu düğmesini ve arka plan hizmetlerini kaldırır |
| 4 | `BraveVPNDisabled` | HKLM | `1` | VPN araç çubuğu düğmesini kaldırır ve Brave VPN arka plan hizmet ağını engeller |
| 5 | `BraveAIChatEnabled` | HKLM | `0` | Leo Yapay Zekâ Chat motorunu, konuşma geçmişini ve tüm API bağlantılarını devre dışı bırakır |
| 6 | `BraveStatsPingEnabled` | HKLM | `0` | Brave sunucularına gönderilen periyodik durum ve kimlik doğrulama pinglerini durdurur |
| 7 | `MetricsReportingEnabled` | HKLM | `0` | Chromium ana ölçüm toplamayı ve harici veri aktarımı raporlamasını devre dışı bırakır |
| 8 | `SafeBrowsingExtendedReportingEnabled` | HKLM | `0` | Güvenli Tarama sırasında genişletilmiş site veri raporlarını durdurur (temel SB işlevi etkilenmez) |
| 9 | `usagestats` *(GUID başına)* | HKCU | `0` | Uygulama GUID tanımlayıcısı başına Omaha güncelleyici veri aktarımını devre dışı bırakır |
| 10 | `BraveP3AEnabled` *(v1.2+)* | HKLM | `0` | Gizlilik Korumalı Ürün Analitiği (P3A) veri transmisyonunu devre dışı bırakır |
| 11 | `BraveWebDiscoveryEnabled` *(v1.2+)* | HKLM | `0` | Web Discovery Project'in Brave Search indeksine veri katkısını devre dışı bırakır |
| 12 | `BraveTalkDisabled` *(v1.2+)* | HKLM | `1` | Brave Talk video konferans widget'ını ve çağrı seçeneklerini kapatır |
| 13 | `BraveNewsDisabled` *(v1.2+)* | HKLM | `1` | Yeni Sekme Sayfasındaki Brave News haber beslemesini devre dışı bırakır |
| 14 | `BravePlaylistEnabled` *(v1.2+)* | HKLM | `0` | Çevrimdışı ortam oynatması için Brave Playlist özelliğini kapatır |
| 15 | `BraveSpeedreaderEnabled` *(v1.2+)* | HKLM | `0` | Speedreader modunu ve makale temizliği önerilerini devre dışı bırakır |
| 16 | `BraveWaybackMachineEnabled` *(v1.2+)* | HKLM | `0` | 404 hatalarında İnternet Archive Wayback Machine entegrasyonunu kapatır |
| 17 | `TorDisabled` *(v1.2+)* | HKLM | `1` | Tor ağı entegrasyonunu ve "Tor İle Yeni Gizli Pencere" seçeneğini kapatır |

---

## Politika Kategorileri

| Kategori | Politikalar | Adet |
|----------|------------|------|
| **Veri Aktarımı ve Analitik** | `UsageStatsInSample`, `MetricsReportingEnabled`, `BraveStatsPingEnabled`, `SafeBrowsingExtendedReportingEnabled`, `usagestats`, `BraveP3AEnabled`, `BraveWebDiscoveryEnabled` | 7 |
| **Para Kazanma / Kripto** | `BraveRewardsDisabled`, `BraveWalletDisabled`, `BraveVPNDisabled` | 3 |
| **Yapay Zekâ / Akıllı Özellikler** | `BraveAIChatEnabled` | 1 |
| **İçerik / Arayüz Özellikleri** | `BraveTalkDisabled`, `BraveNewsDisabled`, `BravePlaylistEnabled`, `BraveSpeedreaderEnabled`, `BraveWaybackMachineEnabled` | 5 |
| **Gizlilik / Güvenlik** | `TorDisabled`, `BraveVPNDisabled` | 2 |
| **Toplam** | | **68** |

---

## Kayıt Defteri Yolları

| Kovan | Yol |
|-------|-----|
| **HKCU (Katman 1)** | `HKCU:\Software\BraveSoftware\Brave-Browser` |
| **HKLM (Katman 2)** | `HKLM:\SOFTWARE\Policies\BraveSoftware\Brave` |
| **Omaha GUID (Katman 3)** | `HKCU:\Software\BraveSoftware\Update\ClientState\{GUID}` |

---

## Eklendiği Sürüm

| Politika | Eklendiği Sürüm |
|----------|-----------------|
| `UsageStatsInSample` | v1.0 |
| `BraveRewardsDisabled` | v1.0 |
| `BraveWalletDisabled` | v1.0 |
| `BraveVPNDisabled` | v1.0 |
| `BraveAIChatEnabled` | v1.0 |
| `BraveStatsPingEnabled` | v1.0 |
| `MetricsReportingEnabled` | v1.0 |
| `SafeBrowsingExtendedReportingEnabled` | v1.0 |
| `usagestats` (Omaha) | v1.0 |
| `BraveP3AEnabled` | v1.2 |
| `BraveWebDiscoveryEnabled` | v1.2 |
| `BraveTalkDisabled` | v1.2 |
| `BraveNewsDisabled` | v1.2 |
| `BravePlaylistEnabled` | v1.2 |
| `BraveSpeedreaderEnabled` | v1.2 |
| `BraveWaybackMachineEnabled` | v1.2 |
| `TorDisabled` | v1.2 |

---

## Doğrulama

Brave Omega'yı çalıştırdıktan sonra tüm politikaları şu adreste doğrulayın:
```
brave://policy
```

30 Temel seviye politikanın tümü **Etkin** (yeşil onay işareti) olarak görünmelidir.

---

## Hariç Tutulan Politikalar (Belgelenmiş)

| Politika | Gerekçe |
|----------|---------|
| `BraveShieldsDefault` | Brave'in resmî ADMX şablonlarında bulunmamaktadır. Kalkanlar URL bazlı politikalarla (`BraveShieldsEnabledForUrls`, `BraveShieldsDisabledForUrls`) yönetilir. Genel saldırgan mod, kurumsal kayıt defteri politikası değil; Preferences JSON aracılığıyla uygulanır. |

---

## Kaynaklar

| Kaynak | URL |
|--------|-----|
| Brave ADMX Şablonları | [brave.com/enterprise](https://brave.com/enterprise/) |
| Chromium Kurumsal Politikaları | [chromium.org/administrators/policy-list-3](https://www.chromium.org/administrators/policy-list-3) |
| Google Omaha Mimarisi | [omaha belgelendirmesi](https://github.com/google/omaha) |

---

## İlgili Sayfalar

- [🏗️ Mimari](Architecture#-türkçe) — Üç katmanlı zorunlu kılma modeli
- [🔧 Kurulum](Installation#-türkçe) — Politikalar nasıl uygulanır
- [🛡️ Güvenlik](Security#-türkçe) — Güvenlik modeli
- [🔍 Sorun Giderme](Troubleshooting#-türkçe) — Politika doğrulama sorunları
