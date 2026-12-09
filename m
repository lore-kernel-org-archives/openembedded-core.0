Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3977.1796795595397095092
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:53:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=HkTozr14;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=CCtLyBJk;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a2595d0165-bfa9316d-054b-496a-aa8f-b25fa38a73ca-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796795597;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=By55EHk4iUOlpBuNYzskwX0xPF0389achbMk4qUx/pc=;
	b=HkTozr14doJkgSGhXPqPigbT3L7NtjL2Jpm/zQjb5JUtA+xkWq9IUkUJET9WAsfX
	dqGwwatnBQF2cVF6UCNudAahUFoGettR4dbCU3ZVOwTC+zzVRVg8X4NrQCn3PAzlpS/
	ijdMQXCll+o5evFQWmzK657Gv/LTbDrJ2sqOX+dQ=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796795597;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=By55EHk4iUOlpBuNYzskwX0xPF0389achbMk4qUx/pc=;
	b=CCtLyBJkgnFMxrIwOQi593ItZKVu0AvaPN75Ti9/rD1tN+1whOUNaD6KuegPye7T
	Ahx+ZLssGLyPIgDI/iQe0XqW+llrUpB5wY+EuXQc41LgOa6R5Y0f2djaZbAG+QjmP4E
	ypZuD5PYD0jMfub6CwSz1hwnQn0NOHYSrQMfAcrs=
Content-Type: multipart/mixed; boundary="===============7151944668497616647=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] go-binary-native: upgrading to 1.27.5 SUCCEEDED
Message-ID: <010101a2595d0165-bfa9316d-054b-496a-aa8f-b25fa38a73ca-000000@us-west-2.amazonses.com>
Date: Wed, 9 Dec 2026 05:53:17 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:53:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252329

--===============7151944668497616647==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *go-binary-native* to *1.27.5* has Succeeded.

Next steps:
    - apply the patch: git am 0001-go-binary-native-upgrade-1.27.4-1.27.5.patch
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
From 9fd3e99826ce3af1ab8ce3d515cbbb2bff45e3ba Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 9 Dec 2026 05:11:44 +0000
Subject: [PATCH] go-binary-native: upgrade 1.27.4 -> 1.27.5

---
 ...{go-binary-native_1.27.4.bb => go-binary-native_1.27.5.bb} | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)
 rename meta/recipes-devtools/go/{go-binary-native_1.27.4.bb => go-binary-native_1.27.5.bb} (80%)

diff --git a/meta/recipes-devtools/go/go-binary-native_1.27.4.bb b/meta/recipes-devtools/go/go-binary-native_1.27.5.bb
similarity index 80%
rename from meta/recipes-devtools/go/go-binary-native_1.27.4.bb
rename to meta/recipes-devtools/go/go-binary-native_1.27.5.bb
index 699f984b91..8f76204523 100644
--- a/meta/recipes-devtools/go/go-binary-native_1.27.4.bb
+++ b/meta/recipes-devtools/go/go-binary-native_1.27.5.bb
@@ -9,9 +9,7 @@ PROVIDES = "go-native"
 
 # Checksums available at https://go.dev/dl/
 SRC_URI = "https://dl.google.com/go/go${PV}.${BUILD_GOOS}-${BUILD_GOARCH}.tar.gz;name=go_${BUILD_GOTUPLE}"
-SRC_URI[go_linux_amd64.sha256sum] = "7226736c2339719cda28fbf3a54d71aa63bcefe376e98cef00034268dab24840"
-SRC_URI[go_linux_arm64.sha256sum] = "3392582988a273a87ab5043ee1b2c9c17a2c3c00580bf9326c47a2e0aaaeac92"
-SRC_URI[go_linux_ppc64le.sha256sum] = "f508314644fa6f466d1935f8a34f01e7980092a4730bfb9d7fa3ffde81910d20"
+SRC_URI[go_linux_amd64.sha256sum] = "174b28eaedab04ef98bf14ee72d24122d14f66fcde618c76028b61d9f88fff91"
 
 UPSTREAM_CHECK_URI = "https://golang.org/dl/"
 UPSTREAM_CHECK_REGEX = "go(?P<pver>\d+(\.\d+)+)\.linux"
-- 
2.47.1


--===============7151944668497616647==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

Changes to packages/x86_64-linux/go-binary-native (sysroot):
  /usr/lib/go/lib/fips140/v1.26.0-cd900eea.zip was added
  /usr/lib/go/lib/fips140/v1.26.0.txt was added
  /usr/lib/go/src/cmd/compile/internal/ssa/phiopt_test.go was added
  /usr/lib/go/src/cmd/internal/obj/link_test.go was added
  /usr/lib/go/src/cmd/vendor/golang.org/x/mod/sumdb/note/mldsa.go was added
  /usr/lib/go/src/cmd/vendor/golang.org/x/mod/sumdb/note/mldsa_stub.go was added
  /usr/lib/go/src/crypto/tls/policy.go was added
  /usr/lib/go/src/crypto/tls/policy_test.go was added
  /usr/lib/go/src/internal/mediatype was added
  /usr/lib/go/src/internal/mediatype/consume_test.go was added
  /usr/lib/go/src/internal/mediatype/mediatype.go was added
  /usr/lib/go/src/internal/mediatype/mediatype_test.go was added
  /usr/lib/go/test/fixedbugs/issue81990.go was added
  /usr/lib/go/test/fixedbugs/issue82825.go was added
  /usr/lib/go/test/fixedbugs/issue82865.go was added
  /usr/lib/go/test/fixedbugs/issue83036.go was added
  /usr/lib/go/lib/fips140/v1.26.0.zip was removed

--===============7151944668497616647==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

Changes to packages/x86_64-linux/go-binary-native (sysroot):
  /usr/lib/go/lib/fips140/v1.26.0-cd900eea.zip was added
  /usr/lib/go/lib/fips140/v1.26.0.txt was added
  /usr/lib/go/src/cmd/compile/internal/ssa/phiopt_test.go was added
  /usr/lib/go/src/cmd/internal/obj/link_test.go was added
  /usr/lib/go/src/cmd/vendor/golang.org/x/mod/sumdb/note/mldsa.go was added
  /usr/lib/go/src/cmd/vendor/golang.org/x/mod/sumdb/note/mldsa_stub.go was added
  /usr/lib/go/src/crypto/tls/policy.go was added
  /usr/lib/go/src/crypto/tls/policy_test.go was added
  /usr/lib/go/src/internal/mediatype was added
  /usr/lib/go/src/internal/mediatype/consume_test.go was added
  /usr/lib/go/src/internal/mediatype/mediatype.go was added
  /usr/lib/go/src/internal/mediatype/mediatype_test.go was added
  /usr/lib/go/test/fixedbugs/issue81990.go was added
  /usr/lib/go/test/fixedbugs/issue82825.go was added
  /usr/lib/go/test/fixedbugs/issue82865.go was added
  /usr/lib/go/test/fixedbugs/issue83036.go was added
  /usr/lib/go/lib/fips140/v1.26.0.zip was removed

--===============7151944668497616647==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-go-binary-native-upgrade-1.27.4-1.27.5.patch"

RnJvbSA5ZmQzZTk5ODI2Y2UzYWYxYWI4Y2UzZDUxNWNiYmIyYmZmNDVlM2JhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgOSBEZWMgMjAyNiAwNToxMTo0NCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGdv
LWJpbmFyeS1uYXRpdmU6IHVwZ3JhZGUgMS4yNy40IC0+IDEuMjcuNQoKLS0tCiAuLi57Z28tYmlu
YXJ5LW5hdGl2ZV8xLjI3LjQuYmIgPT4gZ28tYmluYXJ5LW5hdGl2ZV8xLjI3LjUuYmJ9IHwgNCAr
LS0tCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDMgZGVsZXRpb25zKC0pCiByZW5h
bWUgbWV0YS9yZWNpcGVzLWRldnRvb2xzL2dvL3tnby1iaW5hcnktbmF0aXZlXzEuMjcuNC5iYiA9
PiBnby1iaW5hcnktbmF0aXZlXzEuMjcuNS5iYn0gKDgwJSkKCmRpZmYgLS1naXQgYS9tZXRhL3Jl
Y2lwZXMtZGV2dG9vbHMvZ28vZ28tYmluYXJ5LW5hdGl2ZV8xLjI3LjQuYmIgYi9tZXRhL3JlY2lw
ZXMtZGV2dG9vbHMvZ28vZ28tYmluYXJ5LW5hdGl2ZV8xLjI3LjUuYmIKc2ltaWxhcml0eSBpbmRl
eCA4MCUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL2dvL2dvLWJpbmFyeS1uYXRp
dmVfMS4yNy40LmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvZ28vZ28tYmluYXJ5
LW5hdGl2ZV8xLjI3LjUuYmIKaW5kZXggNjk5Zjk4NGI5MS4uOGY3NjIwNDUyMyAxMDA2NDQKLS0t
IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2dvL2dvLWJpbmFyeS1uYXRpdmVfMS4yNy40LmJiCisr
KyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9nby9nby1iaW5hcnktbmF0aXZlXzEuMjcuNS5iYgpA
QCAtOSw5ICs5LDcgQEAgUFJPVklERVMgPSAiZ28tbmF0aXZlIgogCiAjIENoZWNrc3VtcyBhdmFp
bGFibGUgYXQgaHR0cHM6Ly9nby5kZXYvZGwvCiBTUkNfVVJJID0gImh0dHBzOi8vZGwuZ29vZ2xl
LmNvbS9nby9nbyR7UFZ9LiR7QlVJTERfR09PU30tJHtCVUlMRF9HT0FSQ0h9LnRhci5nejtuYW1l
PWdvXyR7QlVJTERfR09UVVBMRX0iCi1TUkNfVVJJW2dvX2xpbnV4X2FtZDY0LnNoYTI1NnN1bV0g
PSAiNzIyNjczNmMyMzM5NzE5Y2RhMjhmYmYzYTU0ZDcxYWE2M2JjZWZlMzc2ZTk4Y2VmMDAwMzQy
NjhkYWIyNDg0MCIKLVNSQ19VUklbZ29fbGludXhfYXJtNjQuc2hhMjU2c3VtXSA9ICIzMzkyNTgy
OTg4YTI3M2E4N2FiNTA0M2VlMWIyYzljMTdhMmMzYzAwNTgwYmY5MzI2YzQ3YTJlMGFhYWVhYzky
IgotU1JDX1VSSVtnb19saW51eF9wcGM2NGxlLnNoYTI1NnN1bV0gPSAiZjUwODMxNDY0NGZhNmY0
NjZkMTkzNWY4YTM0ZjAxZTc5ODAwOTJhNDczMGJmYjlkN2ZhM2ZmZGU4MTkxMGQyMCIKK1NSQ19V
UklbZ29fbGludXhfYW1kNjQuc2hhMjU2c3VtXSA9ICIxNzRiMjhlYWVkYWIwNGVmOThiZjE0ZWU3
MmQyNDEyMmQxNGY2NmZjZGU2MThjNzYwMjhiNjFkOWY4OGZmZjkxIgogCiBVUFNUUkVBTV9DSEVD
S19VUkkgPSAiaHR0cHM6Ly9nb2xhbmcub3JnL2RsLyIKIFVQU1RSRUFNX0NIRUNLX1JFR0VYID0g
ImdvKD9QPHB2ZXI+XGQrKFwuXGQrKSspXC5saW51eCIKLS0gCjIuNDcuMQoK

--===============7151944668497616647==--
