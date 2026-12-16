Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5352.1797404083968146695
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=unCN9FgB;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Y+zUXY6P;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a27da1c39c-93225e37-9db4-4945-b07d-285d0ef6b002-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404083;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=F9Hqb3fcOZ8ClLf5mcE9a8bOyniXLfBeCA7/PXzUtoE=;
	b=unCN9FgBDhHetQ+2NFw2Mbch1Lj8kFW4ql4bYfNSbdFD5rwq8NLkbvHsi/9hDRd+
	LqXuL4f25pOSUfcwV6HwpFUKXCczs3kbnLK6iFmLiLi+8eimoCQPVLNtFpOfm7NCJV7
	e9GAckTs0EVkstDo2Lu+b68Tp3kXM1Tjy3c4zPj0=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404083;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=F9Hqb3fcOZ8ClLf5mcE9a8bOyniXLfBeCA7/PXzUtoE=;
	b=Y+zUXY6Py52rGZvsq268ZWklq6iQZGU7axkKTepkGS7WyJOph+p4Z0xWkMI5jTqf
	tPvW8yv8yEaxulim6TiusszoaJFekx2PZKmsXqmuyR/e6tyBroFWQ3KIVQdYky0ZJ5a
	yCOidd0pYPvpwSfyJOvBHP5KTf3E2JdiDm7ktAuA=
Content-Type: multipart/mixed; boundary="===============4654502426799449917=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] libconvert-asn1-perl: upgrading to 0.39 SUCCEEDED
Message-ID: <010101a27da1c39c-93225e37-9db4-4945-b07d-285d0ef6b002-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253048

--===============4654502426799449917==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libconvert-asn1-perl* to *0.39* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libconvert-asn1-perl-upgrade-0.37-0.39.patch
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
From 398dd29ce81335a54fdbab9c40fa0829c53c3256 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 16 Dec 2026 05:55:13 +0000
Subject: [PATCH] libconvert-asn1-perl: upgrade 0.37 -> 0.39

0.39 -- Tue Dec 15 21:14:48 AST 2026
Bug Fixes (included in 0.37 TRIAL)
0.38 -- Tue Dec 08 20:35:29 AST 2026
Bug Fixes
---
 ...ibconvert-asn1-perl_0.37.bb => libconvert-asn1-perl_0.39.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/perl/{libconvert-asn1-perl_0.37.bb => libconvert-asn1-perl_0.39.bb} (92%)

diff --git a/meta/recipes-extended/perl/libconvert-asn1-perl_0.37.bb b/meta/recipes-extended/perl/libconvert-asn1-perl_0.39.bb
similarity index 92%
rename from meta/recipes-extended/perl/libconvert-asn1-perl_0.37.bb
rename to meta/recipes-extended/perl/libconvert-asn1-perl_0.39.bb
index 7ff7263c22..2746667a16 100644
--- a/meta/recipes-extended/perl/libconvert-asn1-perl_0.37.bb
+++ b/meta/recipes-extended/perl/libconvert-asn1-perl_0.39.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://README.md;beginline=91;endline=97;md5=ceff7fd286eb6d8
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/T/TI/TIMLEGGE/Convert-ASN1-${PV}.tar.gz"
 
-SRC_URI[sha256sum] = "012b90bbb931e049340a114dbc510f845309d9ca76cc6c4fad751d317b4bf0fa"
+SRC_URI[sha256sum] = "2973765a23719017bf7a3e8c0682335381478167d3ea2c5d44e7979ec3653e43"
 
 S = "${UNPACKDIR}/Convert-ASN1-${PV}"
 
-- 
2.47.1


--===============4654502426799449917==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libconvert-asn1-perl: SRC_URI changed from "https://cpan.metacpan.org/authors/id/T/TI/TIMLEGGE/Convert-ASN1-0.37.tar.gz file://ptest-perl/run-ptest" to "https://cpan.metacpan.org/authors/id/T/TI/TIMLEGGE/Convert-ASN1-0.39.tar.gz file://ptest-perl/run-ptest"
packages/x86-64-v3-poky-linux/libconvert-asn1-perl: PKGV changed from 0.37 [default] to 0.39 [default]
packages/x86-64-v3-poky-linux/libconvert-asn1-perl: PV changed from "0.37" to "0.39"
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl-dbg: PKGV changed from 0.37 [default] to 0.39 [default]
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl-dbg: PV changed from "0.37" to "0.39"
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl-dev: PKGV changed from 0.37 [default] to 0.39 [default]
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl-dev: PV changed from "0.37" to "0.39"
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl-doc: PKGV changed from 0.37 [default] to 0.39 [default]
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl-doc: PV changed from "0.37" to "0.39"
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl-locale: PKGV changed from 0.37 [default] to 0.39 [default]
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl-locale: PV changed from "0.37" to "0.39"
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl-ptest: FILELIST: added "/usr/lib/libconvert-asn1-perl/ptest/t/30dec_boolean_len.t /usr/lib/libconvert-asn1-perl/ptest/t/29dec_integer_zero_len.t"
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl-ptest: PKGSIZE changed from 97339 to 100202 (+3%)
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl-ptest: PKGV changed from 0.37 [default] to 0.39 [default]
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl-ptest: PV changed from "0.37" to "0.39"
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl-src: PKGV changed from 0.37 [default] to 0.39 [default]
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl-src: PV changed from "0.37" to "0.39"
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl-staticdev: PKGV changed from 0.37 [default] to 0.39 [default]
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl-staticdev: PV changed from "0.37" to "0.39"
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl: PKGSIZE changed from 92211 to 93321 (+1%)
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl: PKGV changed from 0.37 [default] to 0.39 [default]
packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl: PV changed from "0.37" to "0.39"

--===============4654502426799449917==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libconvert-asn1-perl-upgrade-0.37-0.39.patch"

RnJvbSAzOThkZDI5Y2U4MTMzNWE1NGZkYmFiOWM0MGZhMDgyOWM1M2MzMjU2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMTYgRGVjIDIwMjYgMDU6NTU6MTMgKzAwMDAKU3ViamVjdDogW1BBVENIXSBs
aWJjb252ZXJ0LWFzbjEtcGVybDogdXBncmFkZSAwLjM3IC0+IDAuMzkKCjAuMzkgLS0gVHVlIERl
YyAxNSAyMToxNDo0OCBBU1QgMjAyNgpCdWcgRml4ZXMgKGluY2x1ZGVkIGluIDAuMzcgVFJJQUwp
CjAuMzggLS0gVHVlIERlYyAwOCAyMDozNToyOSBBU1QgMjAyNgpCdWcgRml4ZXMKLS0tCiAuLi5p
YmNvbnZlcnQtYXNuMS1wZXJsXzAuMzcuYmIgPT4gbGliY29udmVydC1hc24xLXBlcmxfMC4zOS5i
Yn0gfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkK
IHJlbmFtZSBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGVybC97bGliY29udmVydC1hc24xLXBlcmxf
MC4zNy5iYiA9PiBsaWJjb252ZXJ0LWFzbjEtcGVybF8wLjM5LmJifSAoOTIlKQoKZGlmZiAtLWdp
dCBhL21ldGEvcmVjaXBlcy1leHRlbmRlZC9wZXJsL2xpYmNvbnZlcnQtYXNuMS1wZXJsXzAuMzcu
YmIgYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvcGVybC9saWJjb252ZXJ0LWFzbjEtcGVybF8wLjM5
LmJiCnNpbWlsYXJpdHkgaW5kZXggOTIlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1leHRlbmRl
ZC9wZXJsL2xpYmNvbnZlcnQtYXNuMS1wZXJsXzAuMzcuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBl
cy1leHRlbmRlZC9wZXJsL2xpYmNvbnZlcnQtYXNuMS1wZXJsXzAuMzkuYmIKaW5kZXggN2ZmNzI2
M2MyMi4uMjc0NjY2N2ExNiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3Blcmwv
bGliY29udmVydC1hc24xLXBlcmxfMC4zNy5iYgorKysgYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQv
cGVybC9saWJjb252ZXJ0LWFzbjEtcGVybF8wLjM5LmJiCkBAIC03LDcgKzcsNyBAQCBMSUNfRklM
RVNfQ0hLU1VNID0gImZpbGU6Ly9SRUFETUUubWQ7YmVnaW5saW5lPTkxO2VuZGxpbmU9OTc7bWQ1
PWNlZmY3ZmQyODZlYjZkOAogCiBTUkNfVVJJID0gIiR7Q1BBTl9NSVJST1J9L2F1dGhvcnMvaWQv
VC9USS9USU1MRUdHRS9Db252ZXJ0LUFTTjEtJHtQVn0udGFyLmd6IgogCi1TUkNfVVJJW3NoYTI1
NnN1bV0gPSAiMDEyYjkwYmJiOTMxZTA0OTM0MGExMTRkYmM1MTBmODQ1MzA5ZDljYTc2Y2M2YzRm
YWQ3NTFkMzE3YjRiZjBmYSIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICIyOTczNzY1YTIzNzE5MDE3
YmY3YTNlOGMwNjgyMzM1MzgxNDc4MTY3ZDNlYTJjNWQ0NGU3OTc5ZWMzNjUzZTQzIgogCiBTID0g
IiR7VU5QQUNLRElSfS9Db252ZXJ0LUFTTjEtJHtQVn0iCiAKLS0gCjIuNDcuMQoK

--===============4654502426799449917==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libconvert-asn1-perl-changelog.txt"

0.39 -- Tue Dec 15 21:14:48 AST 2026
Bug Fixes (included in 0.37 TRIAL)
0.38 -- Tue Dec 08 20:35:29 AST 2026
Bug Fixes

--===============4654502426799449917==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libconvert-asn1-perl/libconvert-asn1-perl-ptest: FILELIST: added "/usr/lib/libconvert-asn1-perl/ptest/t/30dec_boolean_len.t /usr/lib/libconvert-asn1-perl/ptest/t/29dec_integer_zero_len.t"

--===============4654502426799449917==--
