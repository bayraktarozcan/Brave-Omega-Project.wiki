> **Language / Dil** &nbsp;
> [EN English](#-english) &nbsp;·&nbsp; [TR Türkçe](#-türkçe)

<a id="-english"></a>

# 📜 Changelog — Version History

Complete version history for Brave Omega.

---

## Version Format

| Component | Policy |
|-----------|--------|
| **Major** | Breaking architecture changes, new tier addition |
| **Minor** | New policies added, significant feature additions |
| **Patch** | Bug fixes, translation updates, documentation, execution policy fixes |

**Version Pinning:** Every release explicitly tagged with exact Brave + Chromium version.

---

## Release History

### v2.1 — 2026-06-16
**Version Detection, -WhatIf, -Reset & CI/CD**

**Added:**
- Automated Brave version detection (binary discovery, version compare, mismatch warning)
- -WhatIf parameter for dry-run preview (magenta [WhatIf] tags, no registry writes)
- -Reset parameter for clean uninstall (all 68 policies, empty key cleanup)
- CONTRIBUTING.md (EN + TR) with GitHub issue templates
- GitHub Actions ADMX validation pipeline (weekly + manual dispatch)
- SECURITY.md (599-line EN+TR security policy)

**Changed:**
- Both scripts updated to v2.1 with $ScriptVersion = "v2.1"
- README.md: updated roadmap (all checkboxes checked), quick-start with -WhatIf/-Reset
- index.html: updated changelog, badges, compatibility matrix

---

### v2.0 — 2026-06-16
**Multi-Tier Hardening System (68 Policies)**

**Added:**
- 4-Tier Hardening Model: Brave Only (13) → Essential (30) → Balanced (46) → Strict (68)
- Cumulative inheritance — each level includes all policies from previous levels
- Interactive level selection menu with Turkish language support (-Level parameter)
- Registry Type Engine: DWord, String, MultiString support
- 3-Layer Enforcement: HKCU + HKLM ADMX + Omaha GUID
- 51 new ADMX-validated policies (total: 68)
- CHANGELOG.md with TR section, SECURITY.md (599-line), lifecycle commitment docs

**Changed:**
- Architecture: flat policy list → 4-tier cumulative model
- Version bump: v1.2.2 → v2.0
- README.md: complete v2.0 rewrite
- index.html: compatibility matrix, terminal animation, tier descriptions

---

### v1.2.2 — 2026-06-13
**Safe Execution Policy Fix & Simplified One-Line Workflow**

**Changed:**
- Execution policy: replaced permanent `RemoteSigned -Scope CurrentUser` with `-ExecutionPolicy Bypass` flag in run command
- Prerequisites: `prereq_pol_desc` simplified to single-line actionable command
- Quick Start: merged execution policy step into run command
- README: hardcoded `D:\REPOS\...` paths replaced with generic `C:\Users\Downloads\Brave-Omega`
- Terminal animation: `term_script` updated to show bypass command
- Turkish character corrections in Quick Start fallback text
- Tag balance fix: License section wrapper div added
- Translation key `cl_v122_summary` added (EN + TR)

**Security:**
- No `Set-ExecutionPolicy` call required
- Bypass flag applies only to child process
- No permanent registry changes, no attack surface

---

### v1.2.1 — 2026-06-13
**Brave 1.91.172 Upgrade, Translation Parity Fix, Structural Corrections**

**Changed:**
- 22 missing translation keys added (EN + TR): `pol_effect1-17`, `policies_badge/heading/desc`, `policy_col_key/effect`, `sources_badge`
- Sources section: added missing `<h2>` heading with badge and data-i18n
- License section: wired up `license_heading` data-i18n
- Orphaned keys `sources_heading`, `license_heading` wired up
- Version references updated v1.2 to v1.2.1
- Policy table: empty version-badge cells filled, column header internationalized
- Execution policy description rewritten for safety
- Tag balance verified: 777/777

---

### v1.2 — 2026-06-12
**Policy Expansion & Documentation — Major Feature Release**

**Added:**
- 10 new ADMX policies (+143% coverage): `BraveP3AEnabled`, `BraveWebDiscoveryEnabled`, `BraveTalkDisabled`, `BraveNewsDisabled`, `BravePlaylistEnabled`, `BraveSpeedreaderEnabled`, `BraveWaybackMachineEnabled`, `TorDisabled`, `BraveVPNDisabled`, `BraveAIChatEnabled`
- Total policies: 7 to 17 (+143% coverage)
- Fully bilingual landing page (TR/EN) with live language toggle
- Comprehensive documentation overhaul
- CHANGELOG.md for version tracking

**Changed:**
- Version bump: v1.1 to v1.2
- ADMX validation against Brave 1.91.172 / Chromium 149
- Documentation overhauled for readability

---

### v1.1 — 2026-06-05
**Error Handling, Backups, Process Guards, BraveShieldsDefault Removal**

**Added:**
- Automatic timestamped `.reg` backup before HKLM writes
- One-command rollback via `reg import`
- Brave process guard (detects running Brave, prompts continue/cancel)
- Per-operation try/catch with success/failure counters
- `-Force` parameter for idempotent re-execution

**Removed:**
- `BraveShieldsDefault` (not in official ADMX; Shields managed via URL policies)

**Fixed:**
- Error handling and logging
- Backup/rollback reliability

---

### v1.0 — 2026-06-04
**Initial Release — Community Edition**

**Features:**
- Three-tier architecture (HKCU + HKLM ADMX + Omaha GUID)
- 7 initial policies: `UsageStatsInSample`, `BraveRewardsDisabled`, `BraveWalletDisabled`, `BraveVPNDisabled`, `BraveAIChatEnabled`, `BraveStatsPingEnabled`, `MetricsReportingEnabled`
- Bilingual interface (EN/TR)
- Automatic HKLM backup + rollback
- Brave process guard
- Idempotent execution via `-Force`

---

## Migration Notes

| From to To | Action Required |
|-------------|-----------------|
| v2.0 to v2.1 | Re-run script; version detection, -WhatIf, -Reset, CI/CD pipeline added |
| v1.2.2 to v2.0 | Re-run script; 4-tier hardening model replaces flat policy list; 51 new policies added (total: 68) |
| v1.2.1 to v1.2.2 | Re-run script; execution policy now handled via `-ExecutionPolicy Bypass` flag |
| v1.2 to v1.2.1 | Re-run script; 10 new policies auto-applied |
| v1.1 to v1.2 | Re-run script; 10 new policies added, backup/rollback improved |
| v1.0 to v1.1 | Re-run script; backup/rollback, process guard added |

> **Note:** All versions are idempotent — safe to re-run. Always backup first if uncertain.

---

## Version Compatibility

| Brave Omega | Brave Version | Chromium | Windows | Status |
|-------------|---------------|----------|---------|--------|
| **v2.1** *(current)* | 1.91.172 | 149 | 11 25H2 | ✅ Active |
| v2.0 | 1.91.172 | 149 | 11 25H2 | 📦 Previous |
| v1.2.2 | 1.91.172 | 149 | 11 25H2 | 📦 Previous |
| v1.2.1 | 1.91.172 | 149 | 11 25H2 | 📦 Previous |
| v1.2 | 1.91.172 | 149 | 11 25H2 | 📦 Previous |
| v1.1 | 1.91.168 | 149 | 11 25H2 | 📦 Previous |
| v1.0 | 1.91.168 | 149 | 11 25H2 | 🔒 Archived |

---

## Release Cadence

| Trigger | Timeline |
|---------|----------|
| Brave Stable Release | ADMX diff within 72h; patch if policies changed |
| Security Issue | Emergency patch within 24h |
| Translation Gaps | Patch within 1 week |
| Feature Request | Next minor version |

---

## Migration Checklist (v1.2.2 to v2.0)

- [ ] Download v2.0 scripts
- [ ] Run with: `PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega-TR.ps1"` and select a hardening level
- [ ] Verify `brave://policy` shows 68 Active policies
- [ ] 4-tier model automatically applies cumulative policies

---

## Migration Checklist (v2.0 to v2.1)

- [ ] Download v2.1 scripts
- [ ] Run with `-WhatIf` for dry-run preview: `PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega-TR.ps1" -WhatIf`
- [ ] Run without `-WhatIf` to apply: `PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega-TR.ps1"`
- [ ] Verify version detection updates registry with correct Brave version
- [ ] Use `-Reset` if clean uninstall needed

---

*Full release notes on [GitHub Releases](https://github.com/bayraktarozcan/Brave-Omega-Project/releases).*

---

---

<a id="-türkçe"></a>

# 📜 Değişiklik Günlüğü — Sürüm Geçmişi

Brave Omega için tam sürüm geçmişi.

---

## Sürüm Biçimi

| Bileşen | Politika |
|---------|----------|
| **Ana (Major)** | Kırıcı mimari değişiklikleri, yeni katman ekleme |
| **Alt (Minor)** | Yeni politikalar eklendi, önemli özellik eklemeleri |
| **Yama (Patch)** | Hata düzeltmeleri, çeviri güncellemeleri, belgelendirme, çalıştırma ilkesi düzeltmeleri |

**Sürüm Sabitleme:** Her sürüm, tam Brave + Chromium sürümüyle açıkça etiketlenir.

---

## Sürüm Geçmişi

### v2.1 — 2026-06-16
**Sürüm Algılama, -WhatIf, -Reset ve CI/CD**

**Eklenenler:**
- Otomatik Brave sürüm algılama (binary keşfi, sürüm karşılaştırma, uyumsuzluk uyarısı)
- -WhatIf parametresi ile kuru çalıştırma (macenta [WhatIf] etiketleri, kayıt defteri yazma yok)
- -Reset parametresi ile temiz kaldırma (68 politikanın tümü, boş anahtar temizliği)
- CONTRIBUTING.md (EN + TR) GitHub sorun şablonlarıyla
- GitHub Actions ADMX doğrulama hattı (haftalık + manuel tetikleme)
- SECURITY.md (599 satırlık EN+TR güvenlik politikası)

**Değişenler:**
- Her iki betik v2.1'e güncellendi, $ScriptVersion = "v2.1"
- README.md: güncellenmiş yol haritası, -WhatIf/-Reset ile hızlı başlangıç
- index.html: güncellenmiş değişiklik günlüğü, rozetler, uyumluluk matrisi

---

### v2.0 — 2026-06-16
**Çok Seviyeli Sıkılaştırma Sistemi (68 Politika)**

**Eklenenler:**
- 4 Seviyeli Sıkılaştırma Modeli: Brave Yalniz (13) → Temel (30) → Dengeli (46) → Katı (68)
- Kümülatif miras — her seviye bir öncekinin tüm politikalarını kapsar
- Türkçe dil desteğiyle etkileşimli seviye seçim menüsü (-Level parametresi)
- Kayıt Türü Motoru: DWord, String, MultiString desteği
- 3 Katmanlı Zorunlu Kılma: HKCU + HKLM ADMX + Omaha GUID
- 51 yeni ADMX doğrulamalı politika (toplam: 68)
- CHANGELOG.md TR bölümüyle, SECURITY.md, yaşam döngüsü taahhüt belgeleri

**Değişenler:**
- Mimari: düz politika listesi → 4 seviyeli kümülatif model
- Sürüm yükseltmesi: v1.2.2 → v2.0
- README.md: tam v2.0 yeniden yazımı
- index.html: uyumluluk matrisi, terminal animasyonu, seviye açıklamaları

---

### v1.2.2 — 2026-06-13
**Güvenli Çalıştırma İlkesi Düzeltmesi ve Basitleştirilmiş Tek Satırlık İş Akışı**

**Değişenler:**
- Çalıştırma ilkesi: kalıcı `RemoteSigned -Scope CurrentUser` yerine `-ExecutionPolicy Bypass` bayrağı kullanıldı
- Ön gereksinimler: `prereq_pol_desc` tek satırlık eyleme dönüştürüldü
- Hızlı Başlangıç: çalıştırma ilkesi adımı komutla birleştirildi
- README: sabit kodlanmış `D:\REPOS\...` yolları genel `C:\Users\Downloads\Brave-Omega` ile değiştirildi
- Terminal animasyonu: `term_script` bypass komutunu gösterecek şekilde güncellendi
- Hızlı Başlangıç yedek metninde Türkçe karakter düzeltmeleri
- Etiket dengesi düzeltmesi: Lisans bölümü sarmalayıcı div eklendi
- Çeviri anahtarı `cl_v122_summary` eklendi (EN + TR)

**Güvenlik:**
- `Set-ExecutionPolicy` çağrısı gerekmez
- Bypass bayrağı yalnızca alt işlem için geçerlidir
- Kalıcı kayıt defteri değişikliği yok, saldırı yüzeyi yok

---

### v1.2.1 — 2026-06-13
**Brave 1.91.172 Yükseltmesi, Çeviri Eşleme Düzeltmesi, Yapısal Düzeltmeler**

**Değişenler:**
- 22 eksik çeviri anahtarı eklendi (EN + TR): `pol_effect1-17`, `policies_badge/heading/desc`, `policy_col_key/effect`, `sources_badge`
- Kaynaklar bölümü: badge ve data-i18n ile eksik `<h2>` başlığı eklendi
- Lisans bölümü: `license_heading` data-i18n bağlantısı eklendi
- Sahipsiz anahtarlar `sources_heading`, `license_heading` bağlandı
- Sürüm referansları v1.2'den v1.2.1'e güncellendi
- Politika tablosu: boş sürüm-badge hücreleri dolduruldu, sütun başlığı uluslararasılaştırıldı
- Çalıştırma ilkesi açıklaması güvenlik için yeniden yazıldı
- Etiket dengesi doğrulandı: 777/777

---

### v1.2 — 2026-06-12
**Politika Genişletmesi ve Belgelendirme — Büyük Özellik Sürümü**

**Eklenenler:**
- 10 yeni ADMX politikası (+143% kapsam): `BraveP3AEnabled`, `BraveWebDiscoveryEnabled`, `BraveTalkDisabled`, `BraveNewsDisabled`, `BravePlaylistEnabled`, `BraveSpeedreaderEnabled`, `BraveWaybackMachineEnabled`, `TorDisabled`, `BraveVPNDisabled`, `BraveAIChatEnabled`
- Toplam politika: 7'den 17'ye (+143% kapsam)
- Canlı dil değiştirme ile tam iki dilli açılış sayfası (TR/EN)
- Kapsamlı belgelendirme yenilemesi
- Sürüm takibi için CHANGELOG.md

**Değişenler:**
- Sürüm yükseltmesi: v1.1'den v1.2'ye
- Brave 1.91.172 / Chromium 149'a karşı ADMX doğrulaması
- Belgelendirme okunabilirlik için yenilendi

---

### v1.1 — 2026-06-05
**Hata Yönetimi, Yedeklemeler, Süreç Koruyucuları, BraveShieldsDefault Kaldırma**

**Eklenenler:**
- HKLM yazmalarından önce otomatik zaman damgalı `.reg` yedeği
- `reg import` ile tek komutla geri alma
- Brave süreç koruyucusu (çalışan Brave'i tespit eder, devam/iptal istemi)
- İşlem başına try/catch ile başarı/hata sayaçları
- Kararsız olmayan yeniden çalıştırma için `-Force` parametresi

**Kaldırılanlar:**
- `BraveShieldsDefault` (resmî ADMX'te yok; Kalkanlar URL politikalarıyla yönetilir)

**Düzeltilenler:**
- Hata yönetimi ve günlükleme
- Yedekleme/geri alma güvenilirliği

---

### v1.0 — 2026-06-04
**İlk Sürüm — Topluluk Sürümü**

**Özellikler:**
- Üç katmanlı mimari (HKCU + HKLM ADMX + Omaha GUID)
- 7 başlangıç politikası: `UsageStatsInSample`, `BraveRewardsDisabled`, `BraveWalletDisabled`, `BraveVPNDisabled`, `BraveAIChatEnabled`, `BraveStatsPingEnabled`, `MetricsReportingEnabled`
- İki dilli arayüz (EN/TR)
- Otomatik HKLM yedekleme + geri alma
- Brave süreç koruyucusu
- `-Force` ile kararsız olmayan çalıştırma

---

## Geçiş Notları

| Kimden → Kime | Gerekli İşlem |
|-------------|----------------|
| v2.0 → v2.1 | Betiği yeniden çalıştırın; sürüm algılama, -WhatIf, -Reset, CI/CD hattı eklendi |
| v1.2.2 → v2.0 | Betiği yeniden çalıştırın; 4 seviyeli sıkılaştırma modeli düz politika listesinin yerini alır; 51 yeni politika eklendi (toplam: 68) |
| v1.2.1 → v1.2.2 | Betiği yeniden çalıştırın; çalıştırma ilkesi artık `-ExecutionPolicy Bypass` bayrağıyla yönetiliyor |
| v1.2 → v1.2.1 | Betiği yeniden çalıştırın; 10 yeni politika otomatik uygulanır |
| v1.1 → v1.2 | Betiği yeniden çalıştırın; 10 yeni politika eklendi, yedekleme/geri alma iyileştirildi |
| v1.0 → v1.1 | Betiği yeniden çalıştırın; yedekleme/geri alma, süreç koruyucusu eklendi |

> **Not:** Tüm sürümler kararsız değildir — yeniden çalıştırmak güvenlidir. Emin değilseniz önce yedekleyin.

---

## Sürüm Uyumluluğu

| Brave Omega | Brave Sürümü | Chromium | Windows | Durum |
|-------------|--------------|----------|---------|-------|
| **v2.1** *(güncel)* | 1.91.172 | 149 | 11 25H2 | ✅ Etkin |
| v2.0 | 1.91.172 | 149 | 11 25H2 | 📦 Önceki |
| v1.2.2 | 1.91.172 | 149 | 11 25H2 | 📦 Önceki |
| v1.2.1 | 1.91.172 | 149 | 11 25H2 | 📦 Önceki |
| v1.2 | 1.91.172 | 149 | 11 25H2 | 📦 Önceki |
| v1.1 | 1.91.168 | 149 | 11 25H2 | 📦 Önceki |
| v1.0 | 1.91.168 | 149 | 11 25H2 | 🔒 Arşivlendi |

---

## Sürüm Takvimi

| Tetikleyici | Zaman Çizelgesi |
|-------------|-----------------|
| Brave Kararlı Sürümü | 72 saat içinde ADMX farkı; politikalar değiştiyse yama |
| Güvenlik Sorunu | 24 saat içinde acil yama |
| Çeviri Eksiklikleri | 1 hafta içinde yama |
| Özellik Talebi | Sonraki alt sürüm |

---

## Geçiş Kontrol Listesi (v1.2.2 → v2.0)

- [ ] v2.0 betiklerini indirin
- [ ] Şu komutla çalıştırın: `PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega-TR.ps1"` ve bir sıkılaştırma seviyesi seçin
- [ ] `brave://policy`'nin 68 Etkin politika gösterdiğini doğrulayın
- [ ] 4 seviyeli model kümülatif politikaları otomatik uygular

---

## Geçiş Kontrol Listesi (v2.0 → v2.1)

- [ ] v2.1 betiklerini indirin
- [ ] Kuru çalıştırma için `-WhatIf` ile çalıştırın: `PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega-TR.ps1" -WhatIf`
- [ ] Uygulamak için `-WhatIf` olmadan çalıştırın: `PowerShell -ExecutionPolicy Bypass -File ".\BraveOmega-TR.ps1"`
- [ ] Sürüm algılamanın kayıt defterini doğru Brave sürümüyle güncellediğini doğrulayın
- [ ] Temiz kaldırma gerekiyorsa `-Reset` kullanın

---

*Tam sürüm notları [GitHub Sürümlerinde](https://github.com/bayraktarozcan/Brave-Omega-Project/releases).*
