Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2159.1796365642971272358
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 22:27:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=ZJjwh4Sv;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=a57Wrmt4;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a23fbc6c58-11883892-423c-4120-a8b1-762d0073cfbd-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796365643;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=qKtv4ATe5dZelQTV6ESL0lD+JWT3xV1KlYIMnypN240=;
	b=ZJjwh4SvebX54RH49/p0+15zTQPFb0otXEr4rV6RuMtQSnlhXB+9QmFAZIMoThn9
	HXI0YeVwhlEdClTHy71qIcPSl8iaBx5kb6hIhNOq/f93OfqelANtE0w3Url0jqTe0Fo
	CC2ieq7nMuejMJ9lAomps82jWeeybWJnbLwebXTc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796365643;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=qKtv4ATe5dZelQTV6ESL0lD+JWT3xV1KlYIMnypN240=;
	b=a57Wrmt41XkdBrK6AVL4q3GvAgx1DGPnG90zqM2DrjtqNLft88iiq47Sgej8A2/7
	c4Dfvj0VZm8kojgBmX3FajHioZdRyFzGulEXGiR2NHubGOahCT8e1hPZR764jmDOnpq
	S/tAdLImuGLhiptybXo3PpobAVvKrWDihQ612pl8=
Content-Type: multipart/mixed; boundary="===============3710399582453026914=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] mpg123: upgrading to 1.34.0 SUCCEEDED
Message-ID: <010101a23fbc6c58-11883892-423c-4120-a8b1-762d0073cfbd-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 06:27:22 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 06:27:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251931

--===============3710399582453026914==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *mpg123* to *1.34.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-mpg123-upgrade-1.33.7-1.34.0.patch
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
From 9691a62761017b990222955b60d4f2283d4b0ba8 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 06:17:47 +0000
Subject: [PATCH] mpg123: upgrade 1.33.7 -> 1.34.0

1.34.0
------
- ports/cmake:
-- now versioned library files (github PR 24 by madebr)
   This raises the minimum CMake version to 3.27.
-- Fix asm alignment detection on Windows ARM (github PR 25 by mstorsjo).
-- More fixup of ARM building on Windows (github PR 26 by mstorsjo).
- fmt123.h: Check for obviously invalid encoding in MPG123_ENC_SIZE()
  via the MPG123_ENC_ANY mask.
- libmpg123:
-- Also parse UFID and include it among TXXX fields in
   mpg123_id3v2.extra with description = owner and text = hex-encoded bytes
   (bug 384).
-- Parse ID3v2 URL frames (W...) and put them into mpg123_id3v2.text (bug 384).
-- Parse ID3v2 WXXX and put it into mpg123_id3v2.extra (bug 384).
-- Parse ID3v2 MCID and put it into mpg123_id3v2.text (bug 384).
-- Move USLT from .text into .extra, where it belongs. Entries in .text
   are supposed to be unique on frame ID.
- mpg123-id3dump: Ignore language and descript for text frames printout, add
  language to extra, where it belongs (depending on frame). Avoids lots of
  unnecessary "language()". Fixed text frames never show description nor
  language, extra texts and comments always show them.
- out123: Report filter setup for --verbose.
- compat: use _read and _write for MSVCRT to silence compiler warnings

1.33.8
------
- libmpg123:
-- avoid possibly dangerous runtime NEON check on ARM where
   NEON code generation is active or the auxval hwcaps are available
   (Linux, Android), or Win32 API tells us that NEON is there.
   See bug 394). Not the full fix for the general case yet.
-- DLL-export off_t wrappers regardless of build system by ensuring
   MPG123_EXPORT on wrapper definitions (bug 395).
-- Fixes around handling of mixed blocks and intensity stereo. This includes
   an invalid read in mpg123_moreinfo usage, which is a normally inactive
   feature for the mp3x frame analyzer. The decoder is now theoretically
   more correct, fixing long-standing inaccuracies in layer III decoding, but
   no real-world encoded files have been found which would be affected by
   this. Synthetic fuzzer files are what we got. The moreinfo extraction
   got also a bit more useful due to some reworking for applying the fixes.
   (private report from A. Leidinger)
-- Catch overflows inside the mpg123 handle for layer III when accessing
   gainpow2. (bug 396)
-- Be nice to the C compiler and define layer I scale_index as 1D like
   it is accessed. (bug 396)
- libsyn123: Also DLL-export off_t wrappers (bug 395).
---
 .../mpg123/{mpg123_1.33.7.bb => mpg123_1.34.0.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-multimedia/mpg123/{mpg123_1.33.7.bb => mpg123_1.34.0.bb} (96%)

diff --git a/meta/recipes-multimedia/mpg123/mpg123_1.33.7.bb b/meta/recipes-multimedia/mpg123/mpg123_1.34.0.bb
similarity index 96%
rename from meta/recipes-multimedia/mpg123/mpg123_1.33.7.bb
rename to meta/recipes-multimedia/mpg123/mpg123_1.34.0.bb
index 002c4f1cc6..f7c7e839ac 100644
--- a/meta/recipes-multimedia/mpg123/mpg123_1.33.7.bb
+++ b/meta/recipes-multimedia/mpg123/mpg123_1.34.0.bb
@@ -10,7 +10,7 @@ LICENSE = "LGPL-2.1-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=e7b9c15fcfb986abb4cc5e8400a24169"
 
 SRC_URI = "https://www.mpg123.de/download/${BP}.tar.bz2"
-SRC_URI[sha256sum] = "31d0e35a4ca567ec9b5ebda6c3062bb4435d6d3eacd6ef0d95cadd7854dc03ee"
+SRC_URI[sha256sum] = "1973178986722c26d960ff706607fa409f657c06fba33b085cdf86e76a495e57"
 
 UPSTREAM_CHECK_REGEX = "mpg123-(?P<pver>\d+(\.\d+)+)\.tar"
 
-- 
2.47.1


--===============3710399582453026914==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-mpg123-upgrade-1.33.7-1.34.0.patch"

RnJvbSA5NjkxYTYyNzYxMDE3Yjk5MDIyMjk1NWI2MGQ0ZjIyODNkNGIwYmE4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAwNjoxNzo0NyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIG1w
ZzEyMzogdXBncmFkZSAxLjMzLjcgLT4gMS4zNC4wCgoxLjM0LjAKLS0tLS0tCi0gcG9ydHMvY21h
a2U6Ci0tIG5vdyB2ZXJzaW9uZWQgbGlicmFyeSBmaWxlcyAoZ2l0aHViIFBSIDI0IGJ5IG1hZGVi
cikKICAgVGhpcyByYWlzZXMgdGhlIG1pbmltdW0gQ01ha2UgdmVyc2lvbiB0byAzLjI3LgotLSBG
aXggYXNtIGFsaWdubWVudCBkZXRlY3Rpb24gb24gV2luZG93cyBBUk0gKGdpdGh1YiBQUiAyNSBi
eSBtc3RvcnNqbykuCi0tIE1vcmUgZml4dXAgb2YgQVJNIGJ1aWxkaW5nIG9uIFdpbmRvd3MgKGdp
dGh1YiBQUiAyNiBieSBtc3RvcnNqbykuCi0gZm10MTIzLmg6IENoZWNrIGZvciBvYnZpb3VzbHkg
aW52YWxpZCBlbmNvZGluZyBpbiBNUEcxMjNfRU5DX1NJWkUoKQogIHZpYSB0aGUgTVBHMTIzX0VO
Q19BTlkgbWFzay4KLSBsaWJtcGcxMjM6Ci0tIEFsc28gcGFyc2UgVUZJRCBhbmQgaW5jbHVkZSBp
dCBhbW9uZyBUWFhYIGZpZWxkcyBpbgogICBtcGcxMjNfaWQzdjIuZXh0cmEgd2l0aCBkZXNjcmlw
dGlvbiA9IG93bmVyIGFuZCB0ZXh0ID0gaGV4LWVuY29kZWQgYnl0ZXMKICAgKGJ1ZyAzODQpLgot
LSBQYXJzZSBJRDN2MiBVUkwgZnJhbWVzIChXLi4uKSBhbmQgcHV0IHRoZW0gaW50byBtcGcxMjNf
aWQzdjIudGV4dCAoYnVnIDM4NCkuCi0tIFBhcnNlIElEM3YyIFdYWFggYW5kIHB1dCBpdCBpbnRv
IG1wZzEyM19pZDN2Mi5leHRyYSAoYnVnIDM4NCkuCi0tIFBhcnNlIElEM3YyIE1DSUQgYW5kIHB1
dCBpdCBpbnRvIG1wZzEyM19pZDN2Mi50ZXh0IChidWcgMzg0KS4KLS0gTW92ZSBVU0xUIGZyb20g
LnRleHQgaW50byAuZXh0cmEsIHdoZXJlIGl0IGJlbG9uZ3MuIEVudHJpZXMgaW4gLnRleHQKICAg
YXJlIHN1cHBvc2VkIHRvIGJlIHVuaXF1ZSBvbiBmcmFtZSBJRC4KLSBtcGcxMjMtaWQzZHVtcDog
SWdub3JlIGxhbmd1YWdlIGFuZCBkZXNjcmlwdCBmb3IgdGV4dCBmcmFtZXMgcHJpbnRvdXQsIGFk
ZAogIGxhbmd1YWdlIHRvIGV4dHJhLCB3aGVyZSBpdCBiZWxvbmdzIChkZXBlbmRpbmcgb24gZnJh
bWUpLiBBdm9pZHMgbG90cyBvZgogIHVubmVjZXNzYXJ5ICJsYW5ndWFnZSgpIi4gRml4ZWQgdGV4
dCBmcmFtZXMgbmV2ZXIgc2hvdyBkZXNjcmlwdGlvbiBub3IKICBsYW5ndWFnZSwgZXh0cmEgdGV4
dHMgYW5kIGNvbW1lbnRzIGFsd2F5cyBzaG93IHRoZW0uCi0gb3V0MTIzOiBSZXBvcnQgZmlsdGVy
IHNldHVwIGZvciAtLXZlcmJvc2UuCi0gY29tcGF0OiB1c2UgX3JlYWQgYW5kIF93cml0ZSBmb3Ig
TVNWQ1JUIHRvIHNpbGVuY2UgY29tcGlsZXIgd2FybmluZ3MKCjEuMzMuOAotLS0tLS0KLSBsaWJt
cGcxMjM6Ci0tIGF2b2lkIHBvc3NpYmx5IGRhbmdlcm91cyBydW50aW1lIE5FT04gY2hlY2sgb24g
QVJNIHdoZXJlCiAgIE5FT04gY29kZSBnZW5lcmF0aW9uIGlzIGFjdGl2ZSBvciB0aGUgYXV4dmFs
IGh3Y2FwcyBhcmUgYXZhaWxhYmxlCiAgIChMaW51eCwgQW5kcm9pZCksIG9yIFdpbjMyIEFQSSB0
ZWxscyB1cyB0aGF0IE5FT04gaXMgdGhlcmUuCiAgIFNlZSBidWcgMzk0KS4gTm90IHRoZSBmdWxs
IGZpeCBmb3IgdGhlIGdlbmVyYWwgY2FzZSB5ZXQuCi0tIERMTC1leHBvcnQgb2ZmX3Qgd3JhcHBl
cnMgcmVnYXJkbGVzcyBvZiBidWlsZCBzeXN0ZW0gYnkgZW5zdXJpbmcKICAgTVBHMTIzX0VYUE9S
VCBvbiB3cmFwcGVyIGRlZmluaXRpb25zIChidWcgMzk1KS4KLS0gRml4ZXMgYXJvdW5kIGhhbmRs
aW5nIG9mIG1peGVkIGJsb2NrcyBhbmQgaW50ZW5zaXR5IHN0ZXJlby4gVGhpcyBpbmNsdWRlcwog
ICBhbiBpbnZhbGlkIHJlYWQgaW4gbXBnMTIzX21vcmVpbmZvIHVzYWdlLCB3aGljaCBpcyBhIG5v
cm1hbGx5IGluYWN0aXZlCiAgIGZlYXR1cmUgZm9yIHRoZSBtcDN4IGZyYW1lIGFuYWx5emVyLiBU
aGUgZGVjb2RlciBpcyBub3cgdGhlb3JldGljYWxseQogICBtb3JlIGNvcnJlY3QsIGZpeGluZyBs
b25nLXN0YW5kaW5nIGluYWNjdXJhY2llcyBpbiBsYXllciBJSUkgZGVjb2RpbmcsIGJ1dAogICBu
byByZWFsLXdvcmxkIGVuY29kZWQgZmlsZXMgaGF2ZSBiZWVuIGZvdW5kIHdoaWNoIHdvdWxkIGJl
IGFmZmVjdGVkIGJ5CiAgIHRoaXMuIFN5bnRoZXRpYyBmdXp6ZXIgZmlsZXMgYXJlIHdoYXQgd2Ug
Z290LiBUaGUgbW9yZWluZm8gZXh0cmFjdGlvbgogICBnb3QgYWxzbyBhIGJpdCBtb3JlIHVzZWZ1
bCBkdWUgdG8gc29tZSByZXdvcmtpbmcgZm9yIGFwcGx5aW5nIHRoZSBmaXhlcy4KICAgKHByaXZh
dGUgcmVwb3J0IGZyb20gQS4gTGVpZGluZ2VyKQotLSBDYXRjaCBvdmVyZmxvd3MgaW5zaWRlIHRo
ZSBtcGcxMjMgaGFuZGxlIGZvciBsYXllciBJSUkgd2hlbiBhY2Nlc3NpbmcKICAgZ2FpbnBvdzIu
IChidWcgMzk2KQotLSBCZSBuaWNlIHRvIHRoZSBDIGNvbXBpbGVyIGFuZCBkZWZpbmUgbGF5ZXIg
SSBzY2FsZV9pbmRleCBhcyAxRCBsaWtlCiAgIGl0IGlzIGFjY2Vzc2VkLiAoYnVnIDM5NikKLSBs
aWJzeW4xMjM6IEFsc28gRExMLWV4cG9ydCBvZmZfdCB3cmFwcGVycyAoYnVnIDM5NSkuCi0tLQog
Li4uL21wZzEyMy97bXBnMTIzXzEuMzMuNy5iYiA9PiBtcGcxMjNfMS4zNC4wLmJifSAgICAgICAg
ICAgICAgIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9u
KC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLW11bHRpbWVkaWEvbXBnMTIzL3ttcGcxMjNfMS4zMy43
LmJiID0+IG1wZzEyM18xLjM0LjAuYmJ9ICg5NiUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVz
LW11bHRpbWVkaWEvbXBnMTIzL21wZzEyM18xLjMzLjcuYmIgYi9tZXRhL3JlY2lwZXMtbXVsdGlt
ZWRpYS9tcGcxMjMvbXBnMTIzXzEuMzQuMC5iYgpzaW1pbGFyaXR5IGluZGV4IDk2JQpyZW5hbWUg
ZnJvbSBtZXRhL3JlY2lwZXMtbXVsdGltZWRpYS9tcGcxMjMvbXBnMTIzXzEuMzMuNy5iYgpyZW5h
bWUgdG8gbWV0YS9yZWNpcGVzLW11bHRpbWVkaWEvbXBnMTIzL21wZzEyM18xLjM0LjAuYmIKaW5k
ZXggMDAyYzRmMWNjNi4uZjdjN2U4MzlhYyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLW11bHRp
bWVkaWEvbXBnMTIzL21wZzEyM18xLjMzLjcuYmIKKysrIGIvbWV0YS9yZWNpcGVzLW11bHRpbWVk
aWEvbXBnMTIzL21wZzEyM18xLjM0LjAuYmIKQEAgLTEwLDcgKzEwLDcgQEAgTElDRU5TRSA9ICJM
R1BMLTIuMS1vbmx5IgogTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vQ09QWUlORzttZDU9ZTdi
OWMxNWZjZmI5ODZhYmI0Y2M1ZTg0MDBhMjQxNjkiCiAKIFNSQ19VUkkgPSAiaHR0cHM6Ly93d3cu
bXBnMTIzLmRlL2Rvd25sb2FkLyR7QlB9LnRhci5iejIiCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAi
MzFkMGUzNWE0Y2E1NjdlYzliNWViZGE2YzMwNjJiYjQ0MzVkNmQzZWFjZDZlZjBkOTVjYWRkNzg1
NGRjMDNlZSIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICIxOTczMTc4OTg2NzIyYzI2ZDk2MGZmNzA2
NjA3ZmE0MDlmNjU3YzA2ZmJhMzNiMDg1Y2RmODZlNzZhNDk1ZTU3IgogCiBVUFNUUkVBTV9DSEVD
S19SRUdFWCA9ICJtcGcxMjMtKD9QPHB2ZXI+XGQrKFwuXGQrKSspXC50YXIiCiAKLS0gCjIuNDcu
MQoK

--===============3710399582453026914==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="mpg123-changelog.txt"

1.34.0
------
- ports/cmake:
-- now versioned library files (github PR 24 by madebr)
   This raises the minimum CMake version to 3.27.
-- Fix asm alignment detection on Windows ARM (github PR 25 by mstorsjo).
-- More fixup of ARM building on Windows (github PR 26 by mstorsjo).
- fmt123.h: Check for obviously invalid encoding in MPG123_ENC_SIZE()
  via the MPG123_ENC_ANY mask.
- libmpg123:
-- Also parse UFID and include it among TXXX fields in
   mpg123_id3v2.extra with description = owner and text = hex-encoded bytes
   (bug 384).
-- Parse ID3v2 URL frames (W...) and put them into mpg123_id3v2.text (bug 384).
-- Parse ID3v2 WXXX and put it into mpg123_id3v2.extra (bug 384).
-- Parse ID3v2 MCID and put it into mpg123_id3v2.text (bug 384).
-- Move USLT from .text into .extra, where it belongs. Entries in .text
   are supposed to be unique on frame ID.
- mpg123-id3dump: Ignore language and descript for text frames printout, add
  language to extra, where it belongs (depending on frame). Avoids lots of
  unnecessary "language()". Fixed text frames never show description nor
  language, extra texts and comments always show them.
- out123: Report filter setup for --verbose.
- compat: use _read and _write for MSVCRT to silence compiler warnings

1.33.8
------
- libmpg123:
-- avoid possibly dangerous runtime NEON check on ARM where
   NEON code generation is active or the auxval hwcaps are available
   (Linux, Android), or Win32 API tells us that NEON is there.
   See bug 394). Not the full fix for the general case yet.
-- DLL-export off_t wrappers regardless of build system by ensuring
   MPG123_EXPORT on wrapper definitions (bug 395).
-- Fixes around handling of mixed blocks and intensity stereo. This includes
   an invalid read in mpg123_moreinfo usage, which is a normally inactive
   feature for the mp3x frame analyzer. The decoder is now theoretically
   more correct, fixing long-standing inaccuracies in layer III decoding, but
   no real-world encoded files have been found which would be affected by
   this. Synthetic fuzzer files are what we got. The moreinfo extraction
   got also a bit more useful due to some reworking for applying the fixes.
   (private report from A. Leidinger)
-- Catch overflows inside the mpg123 handle for layer III when accessing
   gainpow2. (bug 396)
-- Be nice to the C compiler and define layer I scale_index as 1D like
   it is accessed. (bug 396)
- libsyn123: Also DLL-export off_t wrappers (bug 395).

--===============3710399582453026914==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/mpg123: PV changed from "1.33.7" to "1.34.0"
packages/x86-64-v3-poky-linux/mpg123: PKGV changed from 1.33.7 [default] to 1.34.0 [default]
packages/x86-64-v3-poky-linux/mpg123: SRC_URI changed from "https://www.mpg123.de/download/mpg123-1.33.7.tar.bz2" to "https://www.mpg123.de/download/mpg123-1.34.0.tar.bz2"
packages/x86-64-v3-poky-linux/mpg123/mpg123-dbg: PV changed from "1.33.7" to "1.34.0"
packages/x86-64-v3-poky-linux/mpg123/mpg123-dbg: PKGV changed from 1.33.7 [default] to 1.34.0 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123-dbg: FILELIST: removed "/usr/lib/.debug/libmpg123.so.0.49.4", added "/usr/lib/.debug/libmpg123.so.0.50.4"
packages/x86-64-v3-poky-linux/mpg123/mpg123-dbg: PKGSIZE changed from 2632440 to 2649480 (+1%)
packages/x86-64-v3-poky-linux/mpg123/mpg123-dev: PV changed from "1.33.7" to "1.34.0"
packages/x86-64-v3-poky-linux/mpg123/mpg123-dev: PKGV changed from 1.33.7 [default] to 1.34.0 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123-dev: PKGSIZE changed from 197706 to 198471 (+0%)
packages/x86-64-v3-poky-linux/mpg123/mpg123-doc: PV changed from "1.33.7" to "1.34.0"
packages/x86-64-v3-poky-linux/mpg123/mpg123-doc: PKGV changed from 1.33.7 [default] to 1.34.0 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123-locale: PV changed from "1.33.7" to "1.34.0"
packages/x86-64-v3-poky-linux/mpg123/mpg123-locale: PKGV changed from 1.33.7 [default] to 1.34.0 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123-src: PV changed from "1.33.7" to "1.34.0"
packages/x86-64-v3-poky-linux/mpg123/mpg123-src: PKGV changed from 1.33.7 [default] to 1.34.0 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123-src: FILELIST: directory renamed /usr/src/debug/mpg123/1.33.7/src/libmpg123 -> /usr/src/debug/mpg123/1.34.0/src/libmpg123, directory renamed /usr/src/debug/mpg123/1.33.7/src/libsyn123 -> /usr/src/debug/mpg123/1.34.0/src/libsyn123, directory renamed /usr/src/debug/mpg123/1.33.7/src/libout123 -> /usr/src/debug/mpg123/1.34.0/src/libout123, directory renamed /usr/src/debug/mpg123/1.33.7/src/include -> /usr/src/debug/mpg123/1.34.0/src/include, directory renamed /usr/src/debug/mpg123/1.33.7/src/libout123/modules -> /usr/src/debug/mpg123/1.34.0/src/libout123/modules, directory renamed /usr/src/debug/mpg123/1.33.7/src/compat -> /usr/src/debug/mpg123/1.34.0/src/compat, directory renamed /usr/src/debug/mpg123/1.33.7/src -> /usr/src/debug/mpg123/1.34.0/src, directory renamed /usr/src/debug/mpg123/1.33.7/src/common -> /usr/src/debug/mpg123/1.34.0/src/common
packages/x86-64-v3-poky-linux/mpg123/mpg123-src: PKGSIZE changed from 1928877 to 1940261 (+1%)
packages/x86-64-v3-poky-linux/mpg123/mpg123-staticdev: PV changed from "1.33.7" to "1.34.0"
packages/x86-64-v3-poky-linux/mpg123/mpg123-staticdev: PKGV changed from 1.33.7 [default] to 1.34.0 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123: PV changed from "1.33.7" to "1.34.0"
packages/x86-64-v3-poky-linux/mpg123/mpg123: PKGV changed from 1.33.7 [default] to 1.34.0 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123: FILELIST: removed "/usr/lib/libmpg123.so.0.49.4", added "/usr/lib/libmpg123.so.0.50.4"
Changes to packages/x86-64-v3-poky-linux/mpg123 (sysroot):
  /usr/lib/libmpg123.so.0 changed symlink target from libmpg123.so.0.49.4 to libmpg123.so.0.50.4
  /usr/lib/libmpg123.so changed symlink target from libmpg123.so.0.49.4 to libmpg123.so.0.50.4
  /usr/lib/libmpg123.so.0.49.4 moved to /usr/lib/libmpg123.so.0.50.4

--===============3710399582453026914==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/mpg123/mpg123: FILELIST: removed "/usr/lib/libmpg123.so.0.49.4", added "/usr/lib/libmpg123.so.0.50.4"
Changes to packages/x86-64-v3-poky-linux/mpg123 (sysroot):
  /usr/lib/libmpg123.so.0 changed symlink target from libmpg123.so.0.49.4 to libmpg123.so.0.50.4
  /usr/lib/libmpg123.so changed symlink target from libmpg123.so.0.49.4 to libmpg123.so.0.50.4
  /usr/lib/libmpg123.so.0.49.4 moved to /usr/lib/libmpg123.so.0.50.4

--===============3710399582453026914==--
