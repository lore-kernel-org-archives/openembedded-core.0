Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3065.1796407244147951725
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Jr/Duq+Q;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=NYzmYfPh;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a242375e27-f0132f25-f903-4189-a378-2316813444b2-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407254;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=RAAWptKia/sUxkaB52Oc9hZUWR0iHOJk8jj63InHZ1M=;
	b=Jr/Duq+QaYUnK6WFAqq8IjUwbyAEdBvhFRQjz/bOI3xMgfmBrLZhNBqm90lPkLco
	Rj9PVBUSlnidmp54WqH2JXzXFG/Wb9CqRwSb3/thAUF0zV5eCCv8IhRhp8Ivdc+SPA9
	pGafSjtGq/3fbLmWFxSicLPFQjwkfWGfbYgLP2AA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407254;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=RAAWptKia/sUxkaB52Oc9hZUWR0iHOJk8jj63InHZ1M=;
	b=NYzmYfPhg4DBnDPmaMWbAlWaJn+hjOdB1ma/8tY8LzBIEUr0Dm57kcsFzEY7uuhp
	Ey4+5Ww18ldBlqlz/M6wpvaafM0ThP2bjl3v0z96GP9vyA4n+4P6Dd5UxxHy9PWkk5+
	0lwGrYRNeI/yl10yCmlKnolpaQM/L2lfN9L6aoDY=
Content-Type: multipart/mixed; boundary="===============8716712664466518034=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] mpg123: upgrading to 1.34.1 SUCCEEDED
Message-ID: <010101a242375e27-f0132f25-f903-4189-a378-2316813444b2-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:54 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252080

--===============8716712664466518034==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *mpg123* to *1.34.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-mpg123-upgrade-1.33.7-1.34.1.patch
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
From 6f25a8ed5ff4ab30c79fad782198a007d24945d4 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 16:29:54 +0000
Subject: [PATCH] mpg123: upgrade 1.33.7 -> 1.34.1

1.34.1
------
- compat: build fix on win32 without unistd.h (stray define, sorry)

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
 .../mpg123/{mpg123_1.33.7.bb => mpg123_1.34.1.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-multimedia/mpg123/{mpg123_1.33.7.bb => mpg123_1.34.1.bb} (96%)

diff --git a/meta/recipes-multimedia/mpg123/mpg123_1.33.7.bb b/meta/recipes-multimedia/mpg123/mpg123_1.34.1.bb
similarity index 96%
rename from meta/recipes-multimedia/mpg123/mpg123_1.33.7.bb
rename to meta/recipes-multimedia/mpg123/mpg123_1.34.1.bb
index 002c4f1cc6..f5f977c4ed 100644
--- a/meta/recipes-multimedia/mpg123/mpg123_1.33.7.bb
+++ b/meta/recipes-multimedia/mpg123/mpg123_1.34.1.bb
@@ -10,7 +10,7 @@ LICENSE = "LGPL-2.1-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=e7b9c15fcfb986abb4cc5e8400a24169"
 
 SRC_URI = "https://www.mpg123.de/download/${BP}.tar.bz2"
-SRC_URI[sha256sum] = "31d0e35a4ca567ec9b5ebda6c3062bb4435d6d3eacd6ef0d95cadd7854dc03ee"
+SRC_URI[sha256sum] = "e96ff1978a60511fa2e23c06bcd056d81f57e2a11de7d3dcbbaca71975fcb0ad"
 
 UPSTREAM_CHECK_REGEX = "mpg123-(?P<pver>\d+(\.\d+)+)\.tar"
 
-- 
2.47.1


--===============8716712664466518034==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="mpg123-changelog.txt"

1.34.1
------
- compat: build fix on win32 without unistd.h (stray define, sorry)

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

--===============8716712664466518034==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-mpg123-upgrade-1.33.7-1.34.1.patch"

RnJvbSA2ZjI1YThlZDVmZjRhYjMwYzc5ZmFkNzgyMTk4YTAwN2QyNDk0NWQ0IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNjoyOTo1NCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIG1w
ZzEyMzogdXBncmFkZSAxLjMzLjcgLT4gMS4zNC4xCgoxLjM0LjEKLS0tLS0tCi0gY29tcGF0OiBi
dWlsZCBmaXggb24gd2luMzIgd2l0aG91dCB1bmlzdGQuaCAoc3RyYXkgZGVmaW5lLCBzb3JyeSkK
CjEuMzQuMAotLS0tLS0KLSBwb3J0cy9jbWFrZToKLS0gbm93IHZlcnNpb25lZCBsaWJyYXJ5IGZp
bGVzIChnaXRodWIgUFIgMjQgYnkgbWFkZWJyKQogICBUaGlzIHJhaXNlcyB0aGUgbWluaW11bSBD
TWFrZSB2ZXJzaW9uIHRvIDMuMjcuCi0tIEZpeCBhc20gYWxpZ25tZW50IGRldGVjdGlvbiBvbiBX
aW5kb3dzIEFSTSAoZ2l0aHViIFBSIDI1IGJ5IG1zdG9yc2pvKS4KLS0gTW9yZSBmaXh1cCBvZiBB
Uk0gYnVpbGRpbmcgb24gV2luZG93cyAoZ2l0aHViIFBSIDI2IGJ5IG1zdG9yc2pvKS4KLSBmbXQx
MjMuaDogQ2hlY2sgZm9yIG9idmlvdXNseSBpbnZhbGlkIGVuY29kaW5nIGluIE1QRzEyM19FTkNf
U0laRSgpCiAgdmlhIHRoZSBNUEcxMjNfRU5DX0FOWSBtYXNrLgotIGxpYm1wZzEyMzoKLS0gQWxz
byBwYXJzZSBVRklEIGFuZCBpbmNsdWRlIGl0IGFtb25nIFRYWFggZmllbGRzIGluCiAgIG1wZzEy
M19pZDN2Mi5leHRyYSB3aXRoIGRlc2NyaXB0aW9uID0gb3duZXIgYW5kIHRleHQgPSBoZXgtZW5j
b2RlZCBieXRlcwogICAoYnVnIDM4NCkuCi0tIFBhcnNlIElEM3YyIFVSTCBmcmFtZXMgKFcuLi4p
IGFuZCBwdXQgdGhlbSBpbnRvIG1wZzEyM19pZDN2Mi50ZXh0IChidWcgMzg0KS4KLS0gUGFyc2Ug
SUQzdjIgV1hYWCBhbmQgcHV0IGl0IGludG8gbXBnMTIzX2lkM3YyLmV4dHJhIChidWcgMzg0KS4K
LS0gUGFyc2UgSUQzdjIgTUNJRCBhbmQgcHV0IGl0IGludG8gbXBnMTIzX2lkM3YyLnRleHQgKGJ1
ZyAzODQpLgotLSBNb3ZlIFVTTFQgZnJvbSAudGV4dCBpbnRvIC5leHRyYSwgd2hlcmUgaXQgYmVs
b25ncy4gRW50cmllcyBpbiAudGV4dAogICBhcmUgc3VwcG9zZWQgdG8gYmUgdW5pcXVlIG9uIGZy
YW1lIElELgotIG1wZzEyMy1pZDNkdW1wOiBJZ25vcmUgbGFuZ3VhZ2UgYW5kIGRlc2NyaXB0IGZv
ciB0ZXh0IGZyYW1lcyBwcmludG91dCwgYWRkCiAgbGFuZ3VhZ2UgdG8gZXh0cmEsIHdoZXJlIGl0
IGJlbG9uZ3MgKGRlcGVuZGluZyBvbiBmcmFtZSkuIEF2b2lkcyBsb3RzIG9mCiAgdW5uZWNlc3Nh
cnkgImxhbmd1YWdlKCkiLiBGaXhlZCB0ZXh0IGZyYW1lcyBuZXZlciBzaG93IGRlc2NyaXB0aW9u
IG5vcgogIGxhbmd1YWdlLCBleHRyYSB0ZXh0cyBhbmQgY29tbWVudHMgYWx3YXlzIHNob3cgdGhl
bS4KLSBvdXQxMjM6IFJlcG9ydCBmaWx0ZXIgc2V0dXAgZm9yIC0tdmVyYm9zZS4KLSBjb21wYXQ6
IHVzZSBfcmVhZCBhbmQgX3dyaXRlIGZvciBNU1ZDUlQgdG8gc2lsZW5jZSBjb21waWxlciB3YXJu
aW5ncwoKMS4zMy44Ci0tLS0tLQotIGxpYm1wZzEyMzoKLS0gYXZvaWQgcG9zc2libHkgZGFuZ2Vy
b3VzIHJ1bnRpbWUgTkVPTiBjaGVjayBvbiBBUk0gd2hlcmUKICAgTkVPTiBjb2RlIGdlbmVyYXRp
b24gaXMgYWN0aXZlIG9yIHRoZSBhdXh2YWwgaHdjYXBzIGFyZSBhdmFpbGFibGUKICAgKExpbnV4
LCBBbmRyb2lkKSwgb3IgV2luMzIgQVBJIHRlbGxzIHVzIHRoYXQgTkVPTiBpcyB0aGVyZS4KICAg
U2VlIGJ1ZyAzOTQpLiBOb3QgdGhlIGZ1bGwgZml4IGZvciB0aGUgZ2VuZXJhbCBjYXNlIHlldC4K
LS0gRExMLWV4cG9ydCBvZmZfdCB3cmFwcGVycyByZWdhcmRsZXNzIG9mIGJ1aWxkIHN5c3RlbSBi
eSBlbnN1cmluZwogICBNUEcxMjNfRVhQT1JUIG9uIHdyYXBwZXIgZGVmaW5pdGlvbnMgKGJ1ZyAz
OTUpLgotLSBGaXhlcyBhcm91bmQgaGFuZGxpbmcgb2YgbWl4ZWQgYmxvY2tzIGFuZCBpbnRlbnNp
dHkgc3RlcmVvLiBUaGlzIGluY2x1ZGVzCiAgIGFuIGludmFsaWQgcmVhZCBpbiBtcGcxMjNfbW9y
ZWluZm8gdXNhZ2UsIHdoaWNoIGlzIGEgbm9ybWFsbHkgaW5hY3RpdmUKICAgZmVhdHVyZSBmb3Ig
dGhlIG1wM3ggZnJhbWUgYW5hbHl6ZXIuIFRoZSBkZWNvZGVyIGlzIG5vdyB0aGVvcmV0aWNhbGx5
CiAgIG1vcmUgY29ycmVjdCwgZml4aW5nIGxvbmctc3RhbmRpbmcgaW5hY2N1cmFjaWVzIGluIGxh
eWVyIElJSSBkZWNvZGluZywgYnV0CiAgIG5vIHJlYWwtd29ybGQgZW5jb2RlZCBmaWxlcyBoYXZl
IGJlZW4gZm91bmQgd2hpY2ggd291bGQgYmUgYWZmZWN0ZWQgYnkKICAgdGhpcy4gU3ludGhldGlj
IGZ1enplciBmaWxlcyBhcmUgd2hhdCB3ZSBnb3QuIFRoZSBtb3JlaW5mbyBleHRyYWN0aW9uCiAg
IGdvdCBhbHNvIGEgYml0IG1vcmUgdXNlZnVsIGR1ZSB0byBzb21lIHJld29ya2luZyBmb3IgYXBw
bHlpbmcgdGhlIGZpeGVzLgogICAocHJpdmF0ZSByZXBvcnQgZnJvbSBBLiBMZWlkaW5nZXIpCi0t
IENhdGNoIG92ZXJmbG93cyBpbnNpZGUgdGhlIG1wZzEyMyBoYW5kbGUgZm9yIGxheWVyIElJSSB3
aGVuIGFjY2Vzc2luZwogICBnYWlucG93Mi4gKGJ1ZyAzOTYpCi0tIEJlIG5pY2UgdG8gdGhlIEMg
Y29tcGlsZXIgYW5kIGRlZmluZSBsYXllciBJIHNjYWxlX2luZGV4IGFzIDFEIGxpa2UKICAgaXQg
aXMgYWNjZXNzZWQuIChidWcgMzk2KQotIGxpYnN5bjEyMzogQWxzbyBETEwtZXhwb3J0IG9mZl90
IHdyYXBwZXJzIChidWcgMzk1KS4KLS0tCiAuLi4vbXBnMTIzL3ttcGcxMjNfMS4zMy43LmJiID0+
IG1wZzEyM18xLjM0LjEuYmJ9ICAgICAgICAgICAgICAgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwg
MSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtbXVsdGlt
ZWRpYS9tcGcxMjMve21wZzEyM18xLjMzLjcuYmIgPT4gbXBnMTIzXzEuMzQuMS5iYn0gKDk2JSkK
CmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtbXVsdGltZWRpYS9tcGcxMjMvbXBnMTIzXzEuMzMu
Ny5iYiBiL21ldGEvcmVjaXBlcy1tdWx0aW1lZGlhL21wZzEyMy9tcGcxMjNfMS4zNC4xLmJiCnNp
bWlsYXJpdHkgaW5kZXggOTYlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1tdWx0aW1lZGlhL21w
ZzEyMy9tcGcxMjNfMS4zMy43LmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtbXVsdGltZWRpYS9t
cGcxMjMvbXBnMTIzXzEuMzQuMS5iYgppbmRleCAwMDJjNGYxY2M2Li5mNWY5NzdjNGVkIDEwMDY0
NAotLS0gYS9tZXRhL3JlY2lwZXMtbXVsdGltZWRpYS9tcGcxMjMvbXBnMTIzXzEuMzMuNy5iYgor
KysgYi9tZXRhL3JlY2lwZXMtbXVsdGltZWRpYS9tcGcxMjMvbXBnMTIzXzEuMzQuMS5iYgpAQCAt
MTAsNyArMTAsNyBAQCBMSUNFTlNFID0gIkxHUEwtMi4xLW9ubHkiCiBMSUNfRklMRVNfQ0hLU1VN
ID0gImZpbGU6Ly9DT1BZSU5HO21kNT1lN2I5YzE1ZmNmYjk4NmFiYjRjYzVlODQwMGEyNDE2OSIK
IAogU1JDX1VSSSA9ICJodHRwczovL3d3dy5tcGcxMjMuZGUvZG93bmxvYWQvJHtCUH0udGFyLmJ6
MiIKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICIzMWQwZTM1YTRjYTU2N2VjOWI1ZWJkYTZjMzA2MmJi
NDQzNWQ2ZDNlYWNkNmVmMGQ5NWNhZGQ3ODU0ZGMwM2VlIgorU1JDX1VSSVtzaGEyNTZzdW1dID0g
ImU5NmZmMTk3OGE2MDUxMWZhMmUyM2MwNmJjZDA1NmQ4MWY1N2UyYTExZGU3ZDNkY2JiYWNhNzE5
NzVmY2IwYWQiCiAKIFVQU1RSRUFNX0NIRUNLX1JFR0VYID0gIm1wZzEyMy0oP1A8cHZlcj5cZCso
XC5cZCspKylcLnRhciIKIAotLSAKMi40Ny4xCgo=

--===============8716712664466518034==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/mpg123: SRC_URI changed from "https://www.mpg123.de/download/mpg123-1.33.7.tar.bz2" to "https://www.mpg123.de/download/mpg123-1.34.1.tar.bz2"
packages/x86-64-v3-poky-linux/mpg123: PKGV changed from 1.33.7 [default] to 1.34.1 [default]
packages/x86-64-v3-poky-linux/mpg123: PV changed from "1.33.7" to "1.34.1"
packages/x86-64-v3-poky-linux/mpg123/mpg123-dbg: PKGSIZE changed from 2632440 to 2649480 (+1%)
packages/x86-64-v3-poky-linux/mpg123/mpg123-dbg: FILELIST: removed "/usr/lib/.debug/libmpg123.so.0.49.4", added "/usr/lib/.debug/libmpg123.so.0.50.4"
packages/x86-64-v3-poky-linux/mpg123/mpg123-dbg: PKGV changed from 1.33.7 [default] to 1.34.1 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123-dbg: PV changed from "1.33.7" to "1.34.1"
packages/x86-64-v3-poky-linux/mpg123/mpg123-dev: PKGSIZE changed from 197706 to 198471 (+0%)
packages/x86-64-v3-poky-linux/mpg123/mpg123-dev: PKGV changed from 1.33.7 [default] to 1.34.1 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123-dev: PV changed from "1.33.7" to "1.34.1"
packages/x86-64-v3-poky-linux/mpg123/mpg123-doc: PKGV changed from 1.33.7 [default] to 1.34.1 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123-doc: PV changed from "1.33.7" to "1.34.1"
packages/x86-64-v3-poky-linux/mpg123/mpg123-locale: PKGV changed from 1.33.7 [default] to 1.34.1 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123-locale: PV changed from "1.33.7" to "1.34.1"
packages/x86-64-v3-poky-linux/mpg123/mpg123-src: PKGSIZE changed from 1928877 to 1940253 (+1%)
packages/x86-64-v3-poky-linux/mpg123/mpg123-src: FILELIST: directory renamed /usr/src/debug/mpg123/1.33.7/src/common -> /usr/src/debug/mpg123/1.34.1/src/common, directory renamed /usr/src/debug/mpg123/1.33.7/src -> /usr/src/debug/mpg123/1.34.1/src, directory renamed /usr/src/debug/mpg123/1.33.7/src/include -> /usr/src/debug/mpg123/1.34.1/src/include, directory renamed /usr/src/debug/mpg123/1.33.7/src/libmpg123 -> /usr/src/debug/mpg123/1.34.1/src/libmpg123, directory renamed /usr/src/debug/mpg123/1.33.7/src/libout123 -> /usr/src/debug/mpg123/1.34.1/src/libout123, directory renamed /usr/src/debug/mpg123/1.33.7/src/libsyn123 -> /usr/src/debug/mpg123/1.34.1/src/libsyn123, directory renamed /usr/src/debug/mpg123/1.33.7/src/libout123/modules -> /usr/src/debug/mpg123/1.34.1/src/libout123/modules, directory renamed /usr/src/debug/mpg123/1.33.7/src/compat -> /usr/src/debug/mpg123/1.34.1/src/compat
packages/x86-64-v3-poky-linux/mpg123/mpg123-src: PKGV changed from 1.33.7 [default] to 1.34.1 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123-src: PV changed from "1.33.7" to "1.34.1"
packages/x86-64-v3-poky-linux/mpg123/mpg123-staticdev: PKGV changed from 1.33.7 [default] to 1.34.1 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123-staticdev: PV changed from "1.33.7" to "1.34.1"
packages/x86-64-v3-poky-linux/mpg123/mpg123: FILELIST: removed "/usr/lib/libmpg123.so.0.49.4", added "/usr/lib/libmpg123.so.0.50.4"
packages/x86-64-v3-poky-linux/mpg123/mpg123: PKGV changed from 1.33.7 [default] to 1.34.1 [default]
packages/x86-64-v3-poky-linux/mpg123/mpg123: PV changed from "1.33.7" to "1.34.1"
Changes to packages/x86-64-v3-poky-linux/mpg123 (sysroot):
  /usr/lib/libmpg123.so.0 changed symlink target from libmpg123.so.0.49.4 to libmpg123.so.0.50.4
  /usr/lib/libmpg123.so changed symlink target from libmpg123.so.0.49.4 to libmpg123.so.0.50.4
  /usr/lib/libmpg123.so.0.49.4 moved to /usr/lib/libmpg123.so.0.50.4

--===============8716712664466518034==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/mpg123/mpg123: FILELIST: removed "/usr/lib/libmpg123.so.0.49.4", added "/usr/lib/libmpg123.so.0.50.4"
Changes to packages/x86-64-v3-poky-linux/mpg123 (sysroot):
  /usr/lib/libmpg123.so.0 changed symlink target from libmpg123.so.0.49.4 to libmpg123.so.0.50.4
  /usr/lib/libmpg123.so changed symlink target from libmpg123.so.0.49.4 to libmpg123.so.0.50.4
  /usr/lib/libmpg123.so.0.49.4 moved to /usr/lib/libmpg123.so.0.50.4

--===============8716712664466518034==--
