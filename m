Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3179.1796407240729767982
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=eQIknKxn;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=lbX8Ux5o;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a2423724fe-2e93919f-ca75-452e-b2ab-d510a73f7a92-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407240;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=c4gBvLJNFDHvHI9rZHwX9FfyHD+3UVro3IMoCD/RgpQ=;
	b=eQIknKxnTN+N3mwd6k6nQInIQ5N1/1f3eEg+N+J/Z6bLkghmgglPpc8h4yvMQgY5
	p7K6rWzbg9Q2XDdjcYM9QpKmpBDO153VZS4BfMmJREQOYLe0iR9mwlj7h+1t9f+NQGh
	0tqOufQ9piDTWSQivLMJVeA1/ddYR5JLgx8McssA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407240;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=c4gBvLJNFDHvHI9rZHwX9FfyHD+3UVro3IMoCD/RgpQ=;
	b=lbX8Ux5o0lg2fKn8nm5HzW3Vp24wErzdTSeWZNaWIOJRs8WELUQiaD8YgM+wdC21
	bsdyJXk1aGPk+6GJmBm6RROSDQ42xPcrP46HuT3ispZ2FpHpiMePKShcF3B5gqzS5Jw
	bsqjaA2XRh+sWPXD2pvYeKnNrKpzd+U5nqec86Hs=
Content-Type: multipart/mixed; boundary="===============0217392941462599745=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] wpa-supplicant: upgrading to 2.12.1 SUCCEEDED
Message-ID: <010101a2423724fe-2e93919f-ca75-452e-b2ab-d510a73f7a92-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:39 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252027

--===============0217392941462599745==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *wpa-supplicant* to *2.12.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-wpa-supplicant-upgrade-2.12-2.12.1.patch
    - check the changes to upstream patches and summarize them in the commit message,
    - compile an image that contains the package
    - perform some basic sanity tests
    - amend the patch and sign it off: git commit -s --reset-author --amend
    - send it to the appropriate mailing list

Alternatively, if you believe the recipe should not be upgraded at this time,
you can fill RECIPE_NO_UPDATE_REASON in respective recipe file so that
automatic upgrades would no longer be attempted.

Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper

-- >8 --
From 8ff3587fe5b751667652e9f6eeb7f908fcf1e209 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 13:07:15 +0000
Subject: [PATCH] wpa-supplicant: upgrade 2.12 -> 2.12.1

2026-12-02 - v2.12.1
---
 .../{wpa-supplicant_2.12.bb => wpa-supplicant_2.12.1.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-connectivity/wpa-supplicant/{wpa-supplicant_2.12.bb => wpa-supplicant_2.12.1.bb} (98%)

diff --git a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb
similarity index 98%
rename from meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb
rename to meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb
index 516699df46..0692258a1c 100644
--- a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb
+++ b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb
@@ -15,7 +15,7 @@ SRC_URI = "http://w1.fi/releases/wpa_supplicant-${PV}.tar.gz \
            file://wpa_supplicant.conf-sane \
            file://99_wpa_supplicant \
            "
-SRC_URI[sha256sum] = "08e23937e16d0155e55cab2b51f51fbe10d80a1aa91c4e15442645059b737ef6"
+SRC_URI[sha256sum] = "0685fa6cdc89e22e0c90d94f6ae90b12c8f52dbfc41178d61336950e3c8d23da"
 
 S = "${UNPACKDIR}/wpa_supplicant-${PV}"
 
-- 
2.47.1


--===============0217392941462599745==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-wpa-supplicant-upgrade-2.12-2.12.1.patch"

RnJvbSA4ZmYzNTg3ZmU1Yjc1MTY2NzY1MmU5ZjZlZWI3ZjkwOGZjZjFlMjA5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxMzowNzoxNSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHdw
YS1zdXBwbGljYW50OiB1cGdyYWRlIDIuMTIgLT4gMi4xMi4xCgoyMDI2LTEyLTAyIC0gdjIuMTIu
MQotLS0KIC4uLi97d3BhLXN1cHBsaWNhbnRfMi4xMi5iYiA9PiB3cGEtc3VwcGxpY2FudF8yLjEy
LjEuYmJ9ICAgICAgICB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBk
ZWxldGlvbigtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvd3BhLXN1cHBsaWNh
bnQve3dwYS1zdXBwbGljYW50XzIuMTIuYmIgPT4gd3BhLXN1cHBsaWNhbnRfMi4xMi4xLmJifSAo
OTglKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvd3BhLXN1cHBsaWNh
bnQvd3BhLXN1cHBsaWNhbnRfMi4xMi5iYiBiL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvd3Bh
LXN1cHBsaWNhbnQvd3BhLXN1cHBsaWNhbnRfMi4xMi4xLmJiCnNpbWlsYXJpdHkgaW5kZXggOTgl
CnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvd3BhLXN1cHBsaWNhbnQvd3Bh
LXN1cHBsaWNhbnRfMi4xMi5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS93
cGEtc3VwcGxpY2FudC93cGEtc3VwcGxpY2FudF8yLjEyLjEuYmIKaW5kZXggNTE2Njk5ZGY0Ni4u
MDY5MjI1OGExYyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS93cGEtc3Vw
cGxpY2FudC93cGEtc3VwcGxpY2FudF8yLjEyLmJiCisrKyBiL21ldGEvcmVjaXBlcy1jb25uZWN0
aXZpdHkvd3BhLXN1cHBsaWNhbnQvd3BhLXN1cHBsaWNhbnRfMi4xMi4xLmJiCkBAIC0xNSw3ICsx
NSw3IEBAIFNSQ19VUkkgPSAiaHR0cDovL3cxLmZpL3JlbGVhc2VzL3dwYV9zdXBwbGljYW50LSR7
UFZ9LnRhci5neiBcCiAgICAgICAgICAgIGZpbGU6Ly93cGFfc3VwcGxpY2FudC5jb25mLXNhbmUg
XAogICAgICAgICAgICBmaWxlOi8vOTlfd3BhX3N1cHBsaWNhbnQgXAogICAgICAgICAgICAiCi1T
UkNfVVJJW3NoYTI1NnN1bV0gPSAiMDhlMjM5MzdlMTZkMDE1NWU1NWNhYjJiNTFmNTFmYmUxMGQ4
MGExYWE5MWM0ZTE1NDQyNjQ1MDU5YjczN2VmNiIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICIwNjg1
ZmE2Y2RjODllMjJlMGM5MGQ5NGY2YWU5MGIxMmM4ZjUyZGJmYzQxMTc4ZDYxMzM2OTUwZTNjOGQy
M2RhIgogCiBTID0gIiR7VU5QQUNLRElSfS93cGFfc3VwcGxpY2FudC0ke1BWfSIKIAotLSAKMi40
Ny4xCgo=

--===============0217392941462599745==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="wpa-supplicant-changelog.txt"

2026-12-02 - v2.12.1

--===============0217392941462599745==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/wpa-supplicant: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant: SRC_URI changed from "http://w1.fi/releases/wpa_supplicant-2.12.tar.gz file://wpa-supplicant.sh file://wpa_supplicant.conf-sane file://99_wpa_supplicant" to "http://w1.fi/releases/wpa_supplicant-2.12.1.tar.gz file://wpa-supplicant.sh file://wpa_supplicant.conf-sane file://99_wpa_supplicant"
packages/x86-64-v3-poky-linux/wpa-supplicant: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-cli: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-cli: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-dbg: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-dbg: PKGSIZE changed from 15350480 to 15379208 (+0%)
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-dbg: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-dev: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-dev: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-doc: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-doc: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-lib: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-lib: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-locale: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-locale: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-passphrase: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-passphrase: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-plugins: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-plugins: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-src: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-src: PKGSIZE changed from 12976797 to 13002650 (+0%)
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-src: FILELIST: directory renamed /usr/src/debug/wpa-supplicant/2.12/src/rsn_supp -> /usr/src/debug/wpa-supplicant/2.12.1/src/rsn_supp, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/wps -> /usr/src/debug/wpa-supplicant/2.12.1/src/wps, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/l2_packet -> /usr/src/debug/wpa-supplicant/2.12.1/src/l2_packet, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/pae -> /usr/src/debug/wpa-supplicant/2.12.1/src/pae, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/radius -> /usr/src/debug/wpa-supplicant/2.12.1/src/radius, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/eap_server -> /usr/src/debug/wpa-supplicant/2.12.1/src/eap_server, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/eapol_supp -> /usr/src/debug/wpa-supplicant/2.12.1/src/eapol_supp, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/eap_common -> /usr/src/debug/wpa-supplic
 ant/2.12.1/src/eap_common, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/crypto -> /usr/src/debug/wpa-supplicant/2.12.1/src/crypto, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/eapol_auth -> /usr/src/debug/wpa-supplicant/2.12.1/src/eapol_auth, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/ap -> /usr/src/debug/wpa-supplicant/2.12.1/src/ap, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/eap_peer -> /usr/src/debug/wpa-supplicant/2.12.1/src/eap_peer, directory renamed /usr/src/debug/wpa-supplicant/2.12/wpa_supplicant -> /usr/src/debug/wpa-supplicant/2.12.1/wpa_supplicant, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/p2p -> /usr/src/debug/wpa-supplicant/2.12.1/src/p2p, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/drivers -> /usr/src/debug/wpa-supplicant/2.12.1/src/drivers, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/fst -> /usr/src/debug/wpa-supplicant/2.12.1/src/fst, directory renamed /usr/src/debug/wpa-sup
 plicant/2.12/src/common -> /usr/src/debug/wpa-supplicant/2.12.1/src/common, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/tls -> /usr/src/debug/wpa-supplicant/2.12.1/src/tls, directory renamed /usr/src/debug/wpa-supplicant/2.12/wpa_supplicant/dbus -> /usr/src/debug/wpa-supplicant/2.12.1/wpa_supplicant/dbus, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/pasn -> /usr/src/debug/wpa-supplicant/2.12.1/src/pasn, directory renamed /usr/src/debug/wpa-supplicant/2.12/src/utils -> /usr/src/debug/wpa-supplicant/2.12.1/src/utils
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-src: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-staticdev: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-staticdev: PKGV changed from 2.12 [default] to 2.12.1 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant: PV changed from "2.12" to "2.12.1"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant: PKGV changed from 2.12 [default] to 2.12.1 [default]

--===============0217392941462599745==--
