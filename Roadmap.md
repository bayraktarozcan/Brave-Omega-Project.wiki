> **Language / Dil** &nbsp;
> [EN English](#-english) &nbsp;·&nbsp; [TR Türkçe](#-türkçe)

<a id="-english"></a>

# 🗺️ Roadmap — Planned Features & Milestones

Brave Omega's development roadmap — community-driven, lifecycle-first.

---

## Current Version

**v2.1.1** — *Dual-Version Detection Fix (Brave + Chromium parsing)* (2026-06-17)

---

## 🎯 v2.2 — Future

| Feature | Description | Priority |
|---------|-------------|----------|
| **Group Policy Object (GPO) Export** | Export policies as `.pol` for domain deployment | 🟢 Low |
| **Intune/MDM Integration** | Export for Microsoft Intune / MDM platforms | 🟢 Low |
| **Scheduled Policy Refresh** | Background service for policy drift detection | 🟢 Low |
| **Telemetry Dashboard (Local)** | Local-only policy compliance dashboard | 🟢 Low |

---

## Completed Milestones

| Version | Date | Key Achievement |
|---------|------|-----------------|
| **v2.1.1** | 2026-06-17 | Dual-version detection fix (Brave + Chromium parsing) |
| **v2.1** | 2026-06-16 | Version detection, -WhatIf, -Reset, CI/CD ADMX validation pipeline |
| **v2.0** | 2026-06-16 | 4-tier hardening system, 68 policies across 4 levels |
| **v1.2.2** | 2026-06-13 | Safe execution policy fix; one-line workflow; terminal animation fix |
| **v1.2.1** | 2026-06-13 | Translation parity fix (22 keys); sources heading; license wiring |
| **v1.2** | 2026-06-12 | 10 new policies (+143% coverage); bilingual landing page; ADMX validation |
| **v1.1** | 2026-06-05 | Error handling, backups, process guards, BraveShieldsDefault removal |
| **v1.0** | 2026-06-04 | Initial release — 3-tier architecture, 7 policies, bilingual UI |

---

## Versioning Strategy

| Component | Policy |
|-----------|--------|
| **Major** | Breaking architecture changes, new tier addition |
| **Minor** | New policies added, significant feature additions |
| **Patch** | Bug fixes, translation updates, documentation, execution policy fixes |

**Version Pinning:** Every release explicitly tagged with exact Brave + Chromium version.

---

## Release Cadence

| Trigger | Action |
|---------|--------|
| **Brave Stable Release** | ADMX diff review within 72h; patch release if policies changed |
| **Security Issue** | Emergency patch within 24h |
| **Translation Gaps** | Patch release within 1 week |
| **Feature Request** | Evaluated for next minor version |

---

## Community-Driven Priorities

| Area | How to Contribute |
|------|-------------------|
| **Version Updates** | Open PR with updated policy values + source reference |
| **New Policies** | Must source from official ADMX/Chromium docs |
| **Translations** | Follow EN/TR template; maintain functional parity |
| **Bug Reports** | Include Brave version, Windows version, full output |
| **Documentation** | Wiki edits, README improvements, examples |

---

## Lifecycle Commitment

> **A privacy hardening tool that falls out of date is not a safeguard — it is a false sense of security.**

| Commitment | Implementation |
|------------|----------------|
| **Version Pinning** | Every release tagged with exact Brave + Chromium version |
| **Policy Review** | ADMX diff on every Brave stable release |
| **Breaking Change Notices** | Changelog migration notes for removed/renamed keys |
| **Community Currency** | Version mismatches & new policies reviewed promptly |
| **Stable Recommendation** | Always recommends latest stable Brave |

---

## How to Influence Roadmap

| Action | Impact |
|--------|--------|
| 👍 **Upvote Issues** | Signals community priority |
| 💬 **Comment on Issues** | Shapes implementation approach |
| 🔀 **Submit PRs** | Direct contribution to codebase |
| 💬 **Discussions** | Long-form design discussions |
| 🌐 **Translations** | Expand language support |

---

## Related Pages

- [🤝 Contributing](Contributing) — How to contribute
- [📜 Changelog](Changelog) — Full version history
- [📋 Policy Reference](Policy-Reference) — Current policy set
- [🔧 Installation](Installation) — Current version install

---

---

<a id="-türkçe"></a>

# 🗺️ Yol Haritası — Planlanan Özellikler ve Kilometre Taşları

Brave Omega geliştirme yol haritası — topluluk odaklı, yaşam döngüsü öncelikli.

---

## Güncel Sürüm

**v2.1.1** — *Çift Sürüm Algılama Düzeltmesi (Brave + Chromium ayrıştırma)* (2026-06-17)

---

## 🎯 v2.2 — Gelecek

| Özellik | Açıklama | Öncelik |
|---------|----------|---------|
| **Grup İlkesi Nesnesi (GPO) Dışa Aktarımı** | Politikaları etki alanı dağıtımı için `.pol` olarak dışa aktarma | 🟢 Düşük |
| **Intune/MDM Entegrasyonu** | Microsoft Intune / MDM platformları için dışa aktarım | 🟢 Düşük |
| **Zamanlanmış Politika Yenileme** | Politika sapma tespiti için arka plan hizmeti | 🟢 Düşük |
| **Veri Aktarımı Panosu (Yerel)** | Yerel politika uyumluluk panosu | 🟢 Düşük |

---

## Tamamlanan Kilometre Taşları

| Sürüm | Tarih | Ana Başarı |
|-------|------|------------|
| **v2.1.1** | 2026-06-17 | Çift sürüm algılama düzeltmesi (Brave + Chromium ayrıştırma) |
| **v2.1** | 2026-06-16 | Sürüm algılama, -WhatIf, -Reset, CI/CD ADMX doğrulama hattı |
| **v2.0** | 2026-06-16 | 4 seviyeli sıkılaştırma sistemi, 4 seviyede 68 politika |
| **v1.2.2** | 2026-06-13 | Güvenli çalıştırma ilkesi düzeltmesi; tek satırlık iş akışı; terminal animasyonu düzeltmesi |
| **v1.2.1** | 2026-06-13 | Çeviri eşleme düzeltmesi (22 anahtar); kaynaklar başlığı; lisans bağlantısı |
| **v1.2** | 2026-06-12 | 10 yeni politika (+143% kapsam); iki dilli açılış sayfası; ADMX doğrulaması |
| **v1.1** | 2026-06-05 | Hata yönetimi, yedeklemeler, süreç koruyucuları, BraveShieldsDefault kaldırma |
| **v1.0** | 2026-06-04 | İlk sürüm — 3 katmanlı mimari, 7 politika, iki dilli arayüz |

---

## Sürümleme Stratejisi

| Bileşen | Politika |
|---------|----------|
| **Ana (Major)** | Kırıcı mimari değişiklikleri, yeni katman ekleme |
| **Alt (Minor)** | Yeni politikalar eklendi, önemli özellik eklemeleri |
| **Yama (Patch)** | Hata düzeltmeleri, çeviri güncellemeleri, belgelendirme, çalıştırma ilkesi düzeltmeleri |

**Sürüm Sabitleme:** Her sürüm, tam Brave + Chromium sürümüyle açıkça etiketlenir.

---

## Sürüm Takvimi

| Tetikleyici | Eylem |
|-------------|-------|
| **Brave Kararlı Sürümü** | 72 saat içinde ADMX fark incelemesi; politikalar değiştiyse yama sürümü |
| **Güvenlik Sorunu** | 24 saat içinde acil yama |
| **Çeviri Eksiklikleri** | 1 hafta içinde yama sürümü |
| **Özellik Talebi** | Sonraki alt sürüm için değerlendirilir |

---

## Topluluk Odaklı Öncelikler

| Alan | Nasıl Katkıda Bulunulur |
|------|------------------------|
| **Sürüm Güncellemeleri** | Güncellenmiş politika değerleri + kaynak referansıyla PR açın |
| **Yeni Politikalar** | Resmî ADMX/Chromium belgelerinden kaynaklanmış olmalıdır |
| **Çeviriler** | EN/TR şablonunu izleyin; işlevsel eşdeğerliği koruyun |
| **Hata Raporları** | Brave sürümü, Windows sürümü, tam çıktı dahil |
| **Belgelendirme** | Wiki düzenlemeleri, README iyileştirmeleri, örnekler |

---

## Yaşam Döngüsü Taahhüdü

> **Güncelliğini yitiren bir gizlilik sıkılaştırma aracı, güvenlik güvencesi değil — yanlış bir güvenlik duygusudur.**

| Taahhüt | Uygulama |
|---------|----------|
| **Sürüm Sabitleme** | Her sürüm, tam Brave + Chromium sürümüyle etiketlenir |
| **Politika İncelemesi** | Her Brave kararlı sürümünde ADMX farkı |
| **Kırıcı Değişiklik Bildirimleri** | Kaldırılan/yeniden adlandırılan anahtarlar için değişiklik günlüğü geçiş notları |
| **Topluluk Güncelliği** | Sürüm uyuşmazlıkları ve yeni politikalar hızla incelenir |
| **Kararlı Sürüm Önerisi** | Her zaman en güncel kararlı Brave'i önerir |

---

## Yol Haritasını Etkileme

| Eylem | Etki |
|-------|------|
| 👍 **Sorunları Oylama** | Topluluk önceliğini belirtir |
| 💬 **Sorunlara Yorum Yapma** | Uygulama yaklaşımını şekillendirir |
| 🔀 **PR Gönderme** | Kod tabanına doğrudan katkı |
| 💬 **Tartışmalar** | Uzun biçimli tasarım tartışmaları |
| 🌐 **Çeviriler** | Dil desteğini genişletme |

---

## İlgili Sayfalar

- [🤝 Katkıda Bulunma](Contributing#-türkçe) — Nasıl katkıda bulunulur
- [📜 Değişiklik Günlüğü](Changelog#-türkçe) — Tam sürüm geçmişi
- [📋 Politika Başvurusu](Policy-Reference#-türkçe) — Güncel politika seti
- [🔧 Kurulum](Installation#-türkçe) — Güncel sürüm kurulumu