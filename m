Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6558.1796711192207156421
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:26:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=aMoeGwLP;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=MpJU5drT;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a2545512e6-f7499457-09a9-484a-9248-3199922dfdbc-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796711191;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=bfLTox20n9Ds1tiDkSviaxsl0dSuspeWoy1l8tYseIo=;
	b=aMoeGwLPb0fRx0RGksGGK3UdgZDIQZ3+t0nnkeyf7XhgI+08/pjXMVVMvBdBtEpS
	raSYsSQa/SoFNqtGPqCOgNP/GLItlfnh+ItRaq9dICeixzcf3NoByKoUPpxfHzlMYoi
	t0bw3xvvM53YJVydD2z44jyeT6+2zAthvNJ1b0Sg=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796711191;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=bfLTox20n9Ds1tiDkSviaxsl0dSuspeWoy1l8tYseIo=;
	b=MpJU5drTlS8e1L2DAB6IhIrK0oWwB6uiBnP5bGNG7LMZ7J7HNEF22hEZSwfjdBRD
	/G/GSOEWxOqOjYZ6ijOtCyNm5DhD5lVNFcmpdVfdVIfhY7LcX6EBtIQ7qrOz5LlZZqt
	KAX/RgdZ+JMOazYSZR7CMpynh0sO0S73OrTQF+fg=
Content-Type: multipart/mixed; boundary="===============8776884138630384000=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] wpa-supplicant: upgrading to 2.12.2 SUCCEEDED
Message-ID: <010101a2545512e6-f7499457-09a9-484a-9248-3199922dfdbc-000000@us-west-2.amazonses.com>
Date: Tue, 8 Dec 2026 06:26:31 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.08-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 06:26:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252226

--===============8776884138630384000==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *wpa-supplicant* to *2.12.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-wpa-supplicant-upgrade-2.12.1-2.12.2.patch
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
From 9445eddf85bf26ad1af7a05d9ca16e38f1d1112e Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 8 Dec 2026 05:12:03 +0000
Subject: [PATCH] wpa-supplicant: upgrade 2.12.1 -> 2.12.2

2026-12-07 - v2.12.2
---
 .../{wpa-supplicant_2.12.1.bb => wpa-supplicant_2.12.2.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-connectivity/wpa-supplicant/{wpa-supplicant_2.12.1.bb => wpa-supplicant_2.12.2.bb} (98%)

diff --git a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.2.bb
similarity index 98%
rename from meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb
rename to meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.2.bb
index e0a73b6cd5..79310a78ca 100644
--- a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.1.bb
+++ b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.2.bb
@@ -15,7 +15,7 @@ SRC_URI = "http://w1.fi/releases/wpa_supplicant-${PV}.tar.gz \
            file://wpa_supplicant.conf-sane \
            file://99_wpa_supplicant \
            "
-SRC_URI[sha256sum] = "0685fa6cdc89e22e0c90d94f6ae90b12c8f52dbfc41178d61336950e3c8d23da"
+SRC_URI[sha256sum] = "69355cba5418b1beefbb0ab1dee8516ad863b19abab942b22535b6cd113012c5"
 
 S = "${UNPACKDIR}/wpa_supplicant-${PV}"
 
-- 
2.47.1


--===============8776884138630384000==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/wpa-supplicant: PV changed from "2.12.1" to "2.12.2"
packages/x86-64-v3-poky-linux/wpa-supplicant: PKGV changed from 2.12.1 [default] to 2.12.2 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant: SRC_URI changed from "http://w1.fi/releases/wpa_supplicant-2.12.1.tar.gz file://wpa-supplicant.sh file://wpa_supplicant.conf-sane file://99_wpa_supplicant" to "http://w1.fi/releases/wpa_supplicant-2.12.2.tar.gz file://wpa-supplicant.sh file://wpa_supplicant.conf-sane file://99_wpa_supplicant"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-cli: PV changed from "2.12.1" to "2.12.2"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-cli: PKGV changed from 2.12.1 [default] to 2.12.2 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-dbg: PV changed from "2.12.1" to "2.12.2"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-dbg: PKGSIZE changed from 15379208 to 15381280 (+0%)
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-dbg: PKGV changed from 2.12.1 [default] to 2.12.2 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-dev: PV changed from "2.12.1" to "2.12.2"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-dev: PKGV changed from 2.12.1 [default] to 2.12.2 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-doc: PV changed from "2.12.1" to "2.12.2"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-doc: PKGV changed from 2.12.1 [default] to 2.12.2 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-lib: PV changed from "2.12.1" to "2.12.2"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-lib: PKGV changed from 2.12.1 [default] to 2.12.2 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-locale: PV changed from "2.12.1" to "2.12.2"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-locale: PKGV changed from 2.12.1 [default] to 2.12.2 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-passphrase: PV changed from "2.12.1" to "2.12.2"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-passphrase: PKGV changed from 2.12.1 [default] to 2.12.2 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-plugins: PV changed from "2.12.1" to "2.12.2"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-plugins: PKGV changed from 2.12.1 [default] to 2.12.2 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-src: FILELIST: directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/pasn -> /usr/src/debug/wpa-supplicant/2.12.2/src/pasn, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/tls -> /usr/src/debug/wpa-supplicant/2.12.2/src/tls, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/eap_peer -> /usr/src/debug/wpa-supplicant/2.12.2/src/eap_peer, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/rsn_supp -> /usr/src/debug/wpa-supplicant/2.12.2/src/rsn_supp, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/radius -> /usr/src/debug/wpa-supplicant/2.12.2/src/radius, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/ap -> /usr/src/debug/wpa-supplicant/2.12.2/src/ap, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/l2_packet -> /usr/src/debug/wpa-supplicant/2.12.2/src/l2_packet, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/eap_common -> /usr/src/debug/wpa-supplican
 t/2.12.2/src/eap_common, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/crypto -> /usr/src/debug/wpa-supplicant/2.12.2/src/crypto, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/eapol_auth -> /usr/src/debug/wpa-supplicant/2.12.2/src/eapol_auth, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/utils -> /usr/src/debug/wpa-supplicant/2.12.2/src/utils, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/wps -> /usr/src/debug/wpa-supplicant/2.12.2/src/wps, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/p2p -> /usr/src/debug/wpa-supplicant/2.12.2/src/p2p, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/eapol_supp -> /usr/src/debug/wpa-supplicant/2.12.2/src/eapol_supp, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/fst -> /usr/src/debug/wpa-supplicant/2.12.2/src/fst, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/wpa_supplicant/dbus -> /usr/src/debug/wpa-supplicant/2.12.2/wpa_supplicant/dbus, directory rena
 med /usr/src/debug/wpa-supplicant/2.12.1/src/eap_server -> /usr/src/debug/wpa-supplicant/2.12.2/src/eap_server, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/drivers -> /usr/src/debug/wpa-supplicant/2.12.2/src/drivers, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/common -> /usr/src/debug/wpa-supplicant/2.12.2/src/common, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/src/pae -> /usr/src/debug/wpa-supplicant/2.12.2/src/pae, directory renamed /usr/src/debug/wpa-supplicant/2.12.1/wpa_supplicant -> /usr/src/debug/wpa-supplicant/2.12.2/wpa_supplicant
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-src: PV changed from "2.12.1" to "2.12.2"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-src: PKGSIZE changed from 13002650 to 13008035 (+0%)
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-src: PKGV changed from 2.12.1 [default] to 2.12.2 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-staticdev: PV changed from "2.12.1" to "2.12.2"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant-staticdev: PKGV changed from 2.12.1 [default] to 2.12.2 [default]
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant: PV changed from "2.12.1" to "2.12.2"
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant: PKGSIZE changed from 3481374 to 3485470 (+0%)
packages/x86-64-v3-poky-linux/wpa-supplicant/wpa-supplicant: PKGV changed from 2.12.1 [default] to 2.12.2 [default]

--===============8776884138630384000==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="wpa-supplicant-changelog.txt"

2026-12-07 - v2.12.2

--===============8776884138630384000==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-wpa-supplicant-upgrade-2.12.1-2.12.2.patch"

RnJvbSA5NDQ1ZWRkZjg1YmYyNmFkMWFmN2EwNWQ5Y2ExNmUzOGYxZDExMTJlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgOCBEZWMgMjAyNiAwNToxMjowMyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHdw
YS1zdXBwbGljYW50OiB1cGdyYWRlIDIuMTIuMSAtPiAyLjEyLjIKCjIwMjYtMTItMDcgLSB2Mi4x
Mi4yCi0tLQogLi4uL3t3cGEtc3VwcGxpY2FudF8yLjEyLjEuYmIgPT4gd3BhLXN1cHBsaWNhbnRf
Mi4xMi4yLmJifSAgICAgIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAx
IGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS93cGEtc3VwcGxp
Y2FudC97d3BhLXN1cHBsaWNhbnRfMi4xMi4xLmJiID0+IHdwYS1zdXBwbGljYW50XzIuMTIuMi5i
Yn0gKDk4JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5L3dwYS1zdXBw
bGljYW50L3dwYS1zdXBwbGljYW50XzIuMTIuMS5iYiBiL21ldGEvcmVjaXBlcy1jb25uZWN0aXZp
dHkvd3BhLXN1cHBsaWNhbnQvd3BhLXN1cHBsaWNhbnRfMi4xMi4yLmJiCnNpbWlsYXJpdHkgaW5k
ZXggOTglCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvd3BhLXN1cHBsaWNh
bnQvd3BhLXN1cHBsaWNhbnRfMi4xMi4xLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtY29ubmVj
dGl2aXR5L3dwYS1zdXBwbGljYW50L3dwYS1zdXBwbGljYW50XzIuMTIuMi5iYgppbmRleCBlMGE3
M2I2Y2Q1Li43OTMxMGE3OGNhIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5
L3dwYS1zdXBwbGljYW50L3dwYS1zdXBwbGljYW50XzIuMTIuMS5iYgorKysgYi9tZXRhL3JlY2lw
ZXMtY29ubmVjdGl2aXR5L3dwYS1zdXBwbGljYW50L3dwYS1zdXBwbGljYW50XzIuMTIuMi5iYgpA
QCAtMTUsNyArMTUsNyBAQCBTUkNfVVJJID0gImh0dHA6Ly93MS5maS9yZWxlYXNlcy93cGFfc3Vw
cGxpY2FudC0ke1BWfS50YXIuZ3ogXAogICAgICAgICAgICBmaWxlOi8vd3BhX3N1cHBsaWNhbnQu
Y29uZi1zYW5lIFwKICAgICAgICAgICAgZmlsZTovLzk5X3dwYV9zdXBwbGljYW50IFwKICAgICAg
ICAgICAgIgotU1JDX1VSSVtzaGEyNTZzdW1dID0gIjA2ODVmYTZjZGM4OWUyMmUwYzkwZDk0ZjZh
ZTkwYjEyYzhmNTJkYmZjNDExNzhkNjEzMzY5NTBlM2M4ZDIzZGEiCitTUkNfVVJJW3NoYTI1NnN1
bV0gPSAiNjkzNTVjYmE1NDE4YjFiZWVmYmIwYWIxZGVlODUxNmFkODYzYjE5YWJhYjk0MmIyMjUz
NWI2Y2QxMTMwMTJjNSIKIAogUyA9ICIke1VOUEFDS0RJUn0vd3BhX3N1cHBsaWNhbnQtJHtQVn0i
CiAKLS0gCjIuNDcuMQoK

--===============8776884138630384000==--
