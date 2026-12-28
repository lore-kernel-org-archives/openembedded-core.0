Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.29621.1798461030419721871
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 04:30:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=puhmbU0t;
 spf=pass (domain: smile.fr, ip: 209.85.221.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so2248848f8f.3
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 04:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1798461029; x=1799065829; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u7MKPzHWA6r/mdtpxMWboWyq4oResZvnpjBypJbUz2o=;
        b=puhmbU0tsJVJjzBEcMqlO819VX2/zgVRI5CV44mIu3G6vjNy/sYR4Eeh1OZ1ZtHxjo
         tAsXyWx5iXa8jdztf8y/LckbTHCJeKtOFhyXoL6Ra9iVPGduxFkI9dAQi+IRki91g92K
         KePiR21DBKD/6pifu8gLlB5QeKuL6dLWKnVjgmNlE9Qn+vNV8dW7Z0Z13oBNimebjeME
         V51XcwqeJ6+J1gHooq7p5rOvduMFVxE11hMdPXLuruVnMt92Ku6WulyOqYoOu0CWxizg
         FTzCUwkfEGlvG8uqPU3Xy87IvGiyPAVhqhvGy/qhzWymroMx3tN1LtE9qAi0zlnnbg2M
         b4GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461029; x=1799065829;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u7MKPzHWA6r/mdtpxMWboWyq4oResZvnpjBypJbUz2o=;
        b=wDsm595hfBnFbDJQTJy6vnhLNADJ0ZyoQre3M/PM/jZRwFjB1v0ky0fTro0+yNwnM9
         J/7UdM0d1IzZ43QVUXpU9C59atorpy9R+5GCIkwlmiYURMBO2lLr2MY1PDotyoY6LiFY
         ocGEfAJUwp2nMYO7R8WZBgpPMC3q0t/cuZRQD5Znr7C/8lyX8HZcyFAmTY6sl/CRvu/H
         HnRhodX8AI5GbtB/Rc6AMPpDkLvlhxfZTxwq6hg9sm7JPz3RPs2ok87w0ofOia1GXxZQ
         zCdt2Jn8orAtIfZvjmpObojK2JIHuv6j7u4OH0PhrkK37kuu+WMP9zzjpzioLr/P9i+5
         7T/A==
X-Forwarded-Encrypted: i=1; AL+hErF0gsOJmGzZV27gYQeiOBLVvp5FWv5/v/AY1M6cDX1beiVy2LjKl2XYP4TqBHvNYo5zwiChsAwbVwSmXvmJBHlgcQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHwhbNQ45RtS2pMNqfxUOpZV8vPcCG8/vFG4cSTL6LDgZdQ/Wq9
	dFNS7Cyr5bSPQALzMfH1XtzRVTenVaIfGgfljPQoQgcsm0pobHFGr6/cTiI/9hxxgz4=
X-Gm-Gg: AZFdTZeBN9BjBNyPzQt1q2mUngwT4yDZS82veDml2eJIRvOKvhRn4d+GYiv3ElDCKFo
	3NoeazMgK/z7mNc/EXXBwASD0cgeSy3H4UXGYxJ4emmoWdj6zn6aIZCL99ph7BermYvs6x59Zem
	/SghBF7T35C1+m5Atbtdi4OWuJe7u8L5k9Oz2pBD7owZ/lOcfgzOn/voVKXsJJgcRhlryQpbWtT
	e1g84bjHCagob/EqFzQnBCD3YXkgmrQ6QcLwsRd3b3PRQ20wtsqdX45HMHYWXfP+NVFrMu5JwVf
	20NNBFdtjhn3z+CrEfWcfqCPoSTqnPpZPJB8MEd06XqDEJ/I+fzaYB+GJWnsnyPdaS9AEfFcztu
	MPi9hlil/uk5C/1qsrrH1hIvpYjq6IaeyL7Pq0i/V15JX9bgqmHI0HKT0YYaWnwAtWDdfCRjxQw
	Rejq1Du1w5nLHMi3nxn4PLDQGa669daIN5mLkhZWvh20n5HqLPwxiSvQohN8d6vXFDuuCyOLKUr
	ZIzFjCVlwY/LPplqJR3atsrTgDjTXX5Wg38KMVGyT9hZjOzVV6F/G1kqO9jP58GVJ7SomfW6mbN
	0824OfAWVKM0YbGR8sGm320gH4uzY7n+Fhme3V1tCajl7TIFBUJf5bVUUQ11ZYJT/gAPaw8x+iQ
	HZwVE4v+XBBRVAufAxTU66Rp8oHqBvRYRNgd0hw==
X-Received: by 2002:a5d:6f04:0:b0:4ef:e29:395e with SMTP id ffacd0b85a97d-4effb7520a2mr29456679f8f.0.1798461028707;
        Mon, 28 Dec 2026 04:30:28 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm60547950f8f.17.2026.12.28.04.30.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 04:30:28 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 28 Dec 2026 13:30:28 +0100
Message-Id: <DNWD86F91VXG.ZSE8Y9ZO8532@smile.fr>
Subject: Re: [OE-core] [scarthgap][PATCH] glibc: stable 2.39 branch updates
 to 8bc4b51ff7
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <peter.marko@siemens.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261222223800.6336-1-peter.marko@siemens.com>
In-Reply-To: <20261222223800.6336-1-peter.marko@siemens.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 12:30:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253762

On Tue Dec 22, 2026 at 11:37 PM CET, Peter Marko via openembedded-core wrot=
e:
> From: Peter Marko <peter.marko@siemens.com>
>
> Update SRCREV to pull the latest fixes from the upstream
> release/2.39/master branch, including fixes for the following CVEs not ye=
t patched:
> * CVE-2026-121757, CVE-2026-136270, CVE-2026-145112, CVE-2026-146837, CVE=
-2026-146838, CVE-2026-148716
> These are described in
> https://sourceware.org/git/?p=3Dglibc.git;a=3Dcommitdiff;h=3D4fb68e19c173=
d077ae34f07886b2db40787d9836
> while CVE-2026-146837 is indicated in commit message below.
>
> On 2026-12-15 and 2026-12-16 there was some security initiative
> backporting CVEs up to 2.34, so including 2.39.
> Therefore we can remove all our backported CVE patches.
>
> Commits between the old SRCREV (34688bd97e) and the new SRCREV (8bc4b51ff=
7):
> 8bc4b51ff7 intl: Add test for OUTPUT_CHARSET in AT_SECURE programs (CVE-2=
026-136270)
> 33f8312522 intl: Ignore OUTPUT_CHARSET in AT_SECURE programs (CVE-2026-13=
6270)
> 26951ab77e Fix MB_CUR_MAX in locales with stateful converters. [BZ #35092=
]
> 291aa680d8 CVE-2026-121757: Avoid advancing read pointer twice on UHC/CP9=
49 decode error (bug 35016)
> a44e104fe6 iconvdata: IBM1390/IBM1399 encoders read past input bounds (bu=
g 34914)
> 80e1623933 intl: Restrict path traversal when using LANGUAGE env var [BZ =
#17142, CVE-2026-84243]
> d7d9cd623e powerpc: Fix one byte overread in strncasecmp (bug 34683, CVE-=
2026-97399)
> 9a2d68ffcd CVE-2026-89092: nscd: replace alloca with malloc in aicache, h=
stcache
> c975328e4f elf: Open the normalized $ORIGIN rpath in AT_SECURE programs (=
BZ 34360)
> 5c1bb7a027 support: Add support_next_to_fault_before support function
> 442ac058e9 resolv: Fix assertion failure on search list truncation [BZ 31=
026, CVE-2026-8674]
> 12cee4cbb6 libio: Add test for fopen with an empty ", ccs=3D" value [BZ #=
34574]
> 5475e4147c libio: Fix CVE-2026-18374 heap buffer overflow in ccs=3D handl=
ing
> 6636fe96e0 iconvdata: Test case for bug 34556, bug 34568
> 5e854717be iconvdata: EUC_JISX0213 decoding lacks pending character reset=
 (CVE-2026-80489)
> 2e188387ee iconvdata: SHIFT_JISX0213 decoding lacks pending character res=
et (CVE-2026-77117)
> 28c79025c2 stdlib: Fix right-justification in strfmon (bug 34510, CVE-202=
6-19499)
> 82ef31ef72 misc: Fix out-of-bounds array write in tdelete (bug 34506)
> 0a1bc9d022 posix: Remove unnecessary overflow check in wordexp (BZ 34090)
> 0c4e430c8c posix: Fix wordexp WRDE_APPEND to preserve state on non-NOSPAC=
E errors (BZ 34090, CVE-2026-6368)
> 4477fa001c posix: Fix stack overflow in wordexp tilde expansion (BZ 34091=
, CVE-2026-6791)
> 303d3f78ae resolv: Add test case tst-ns_sprintrr (bug 34033, bug 34069)
> 7f02afe224 resolv: Fix buffer overreads in ns_sprintrrf (CVE-2026-6238)
> 612e5632b3 resolv: More types as unknown in ns_sprintrrf (CVE-2026-5435)
> b764afa7c9 resolv: Check for inet_ntop failure in ns_sprintrrf
> 73f96c7125 resolv: Improve formatting of unknown records in ns_sprintrrf
> 71879a5169 resolv: Fix ns_sprintrrf formatting of class, type values (bug=
 34289)
> ae7cc56199 resolv: Declare __p_class_syms, __p_type_syms for internal use
> 2a8f077b1e stdio-common: Fix buffer overflow in scanf %mc [BZ #34008]
> 6506ea0cb1 libio: Fix ungetwc operating on byte stream [BZ #33998]
> 361681d783 CVE-2026-148716: resolv: Handle overlong server responses with=
 RES_NOAAAA (bug 35140)
> 8844dd6d3a resolv: Context leak and assert after res_nsend with RES_NOAAA=
A (bug 35149)
> 5839f3827b posix: Fix check_matching return value on allocation failure (=
bug 34949)
> b8a1c7f44c posix: Fix double free after allocation failure in regcomp and=
 regexec (BZ 34991, CVE-2026-100290)
> 99bab4aa75 posix: Fix double free in re_copy_regs (BZ 35136, CVE-2026-145=
112)
>
> Testing Results (flaky tests excluded by 3 runs):
> +--------------+--------+--------+------+
> | Result       | Before |  After | Diff |
> +--------------+--------+--------+------+
> | FAIL         |    221 |    221 |    0 |
> | PASS         |   4942 |   4948 |   +6 |
> | XFAIL        |     16 |     16 |    0 |
> | XPASS        |      4 |      4 |    0 |
> | UNSUPPORTED  |    227 |    227 |    0 |
> +--------------+--------+--------+------+
>
> Changes in testcases:
> +------------------------------------+--------+-------+
> | Testcase                           | Before | After |
> +------------------------------------+--------+-------+
> | elf/tst-dl-path-normalize          | ---    | PASS  |
> | iconvdata/tst-bug35016             | ---    | PASS  |
> | iconvdata/tst-iconv-ibm1390        | ---    | PASS  |
> | posix/bug-regex40                  | ---    | PASS  |
> | posix/tst-regexec-regs-free        | ---    | PASS  |
> | resolv/tst-resolv-noaaaa-truncated | ---    | PASS  |
> +------------------------------------+--------+-------+
>
> Signed-off-by: Peter Marko <peter.marko@siemens.com>
> ---
>  meta/recipes-core/glibc/glibc-version.inc     |   2 +-
>  .../glibc/glibc/0024-CVE-2026-5435.patch      | 137 -----
>  .../glibc/glibc/0025-CVE-2026-6238-0001.patch |  59 --
>  .../glibc/glibc/0026-CVE-2026-6238-0002.patch |  81 ---
>  .../glibc/glibc/0027-CVE-2026-6238-0003.patch |  58 --
>  .../glibc/glibc/0028-CVE-2026-6238-0004.patch |  73 ---
>  .../glibc/glibc/0029-CVE-2026-6238-0005.patch |  69 ---
>  .../glibc/glibc/0030-CVE-2026-6238-0006.patch | 382 ------------
>  .../glibc/glibc/0031-CVE-2026-5928.patch      | 112 ----
>  .../glibc/glibc/0032-CVE-2026-5450.patch      | 133 ----
>  .../glibc/glibc/0033-CVE-2026-6791.patch      | 364 -----------
>  .../glibc/glibc/0034-CVE-2026-6368.patch      | 577 ------------------
>  .../glibc/glibc/0035-CVE-2026-19542.patch     |  99 ---
>  .../glibc/glibc/0036-CVE-2026-19499.patch     | 100 ---
>  .../glibc/glibc/0037-CVE-2026-77117.patch     |  32 -
>  .../glibc/glibc/0038-CVE-2026-80489.patch     |  32 -
>  .../0039-CVE-2026-77117-CVE-2026-80489.patch  | 172 ------
>  .../glibc/glibc/0040-CVE-2026-18374-01.patch  |  53 --
>  .../glibc/glibc/0041-CVE-2026-18374-02.patch  | 103 ----
>  .../glibc/glibc/0042-CVE-2026-8674.patch      | 118 ----
>  .../glibc/glibc/0047-CVE-2026-89092.patch     | 245 --------
>  .../glibc/glibc/0048-CVE-2026-97399.patch     | 128 ----
>  .../0049-CVE-2026-86805-CVE-2026-95818.patch  | 267 --------
>  .../glibc/glibc/0051-CVE-2026-100290.patch    | 472 --------------
>  .../glibc/glibc/CVE-2026-84243.patch          | 193 ------
>  meta/recipes-core/glibc/glibc_2.39.bb         |  31 +-
>  26 files changed, 7 insertions(+), 4085 deletions(-)
>  delete mode 100644 meta/recipes-core/glibc/glibc/0024-CVE-2026-5435.patc=
h
>  delete mode 100644 meta/recipes-core/glibc/glibc/0025-CVE-2026-6238-0001=
.patch
>  delete mode 100644 meta/recipes-core/glibc/glibc/0026-CVE-2026-6238-0002=
.patch
>  delete mode 100644 meta/recipes-core/glibc/glibc/0027-CVE-2026-6238-0003=
.patch
>  delete mode 100644 meta/recipes-core/glibc/glibc/0028-CVE-2026-6238-0004=
.patch
>  delete mode 100644 meta/recipes-core/glibc/glibc/0029-CVE-2026-6238-0005=
.patch
>  delete mode 100644 meta/recipes-core/glibc/glibc/0030-CVE-2026-6238-0006=
.patch
>  delete mode 100644 meta/recipes-core/glibc/glibc/0031-CVE-2026-5928.patc=
h
>  delete mode 100644 meta/recipes-core/glibc/glibc/0032-CVE-2026-5450.patc=
h
>  delete mode 100644 meta/recipes-core/glibc/glibc/0033-CVE-2026-6791.patc=
h
>  delete mode 100644 meta/recipes-core/glibc/glibc/0034-CVE-2026-6368.patc=
h
>  delete mode 100644 meta/recipes-core/glibc/glibc/0035-CVE-2026-19542.pat=
ch
>  delete mode 100644 meta/recipes-core/glibc/glibc/0036-CVE-2026-19499.pat=
ch
>  delete mode 100644 meta/recipes-core/glibc/glibc/0037-CVE-2026-77117.pat=
ch
>  delete mode 100644 meta/recipes-core/glibc/glibc/0038-CVE-2026-80489.pat=
ch
>  delete mode 100644 meta/recipes-core/glibc/glibc/0039-CVE-2026-77117-CVE=
-2026-80489.patch
>  delete mode 100644 meta/recipes-core/glibc/glibc/0040-CVE-2026-18374-01.=
patch
>  delete mode 100644 meta/recipes-core/glibc/glibc/0041-CVE-2026-18374-02.=
patch
>  delete mode 100644 meta/recipes-core/glibc/glibc/0042-CVE-2026-8674.patc=
h
>  delete mode 100644 meta/recipes-core/glibc/glibc/0047-CVE-2026-89092.pat=
ch
>  delete mode 100644 meta/recipes-core/glibc/glibc/0048-CVE-2026-97399.pat=
ch
>  delete mode 100644 meta/recipes-core/glibc/glibc/0049-CVE-2026-86805-CVE=
-2026-95818.patch
>  delete mode 100644 meta/recipes-core/glibc/glibc/0051-CVE-2026-100290.pa=
tch
>  delete mode 100644 meta/recipes-core/glibc/glibc/CVE-2026-84243.patch

> diff --git a/meta/recipes-core/glibc/glibc_2.39.bb b/meta/recipes-core/gl=
ibc/glibc_2.39.bb
> index 28c517c0763..edcc8b4e57e 100644
> --- a/meta/recipes-core/glibc/glibc_2.39.bb
> +++ b/meta/recipes-core/glibc/glibc_2.39.bb
> @@ -19,7 +19,12 @@ easier access for another. 'ASLR bypass itself is not =
a vulnerability.'"
>  CVE_STATUS_GROUPS +=3D "CVE_STATUS_STABLE_BACKPORTS"
>  CVE_STATUS_STABLE_BACKPORTS =3D "CVE-2024-2961 CVE-2024-33599 CVE-2024-3=
3600 CVE-2024-33601 CVE-2024-33602 CVE-2025-0395 \
>      CVE-2025-4802 CVE-2025-5702 CVE-2025-8058 CVE-2025-15281 CVE-2026-08=
61 CVE-2026-0915 \
> -    CVE-2026-4046 CVE-2026-4437 CVE-2026-4438 CVE-2026-115819 CVE-2026-1=
21758 CVE-2026-124024 CVE-2026-126765"
> +    CVE-2026-4046 CVE-2026-4437 CVE-2026-4438 CVE-2026-115819 CVE-2026-1=
21758 CVE-2026-124024 CVE-2026-126765 \
> +    CVE-2026-5435 CVE-2026-6238 CVE-2026-5928 CVE-2026-5450 CVE-2026-679=
1 CVE-2026-6368 CVE-2026-19542 \
> +    CVE-2026-19499 CVE-2026-77117 CVE-2026-80489 CVE-2026-18374 CVE-2026=
-8674 CVE-2026-89092 2026-97399 \

Hello,

's/ 2026-97399/ CVE-2026-97399/' typo?

Could you fix that in the same fixed version as:
https://lore.kernel.org/openembedded-core/DNWCMH0N8NCI.2JVO54M0HIEW2@smile.=
fr/T/#u

Thanks!


> +    CVE-2026-86805 CVE-2026-95818 CVE-2026-84243 CVE-2026-100290 CVE-202=
6-121757 CVE-2026-136270 CVE-2026-145112 \
> +    CVE-2026-146837 CVE-2026-146838 CVE-2026-148716 \
> +"
>  CVE_STATUS_STABLE_BACKPORTS[status] =3D "cpe-stable-backport: fix availa=
ble in used git hash"
> =20
>  DEPENDS +=3D "gperf-native bison-native"
> @@ -56,30 +61,6 @@ SRC_URI =3D  "${GLIBC_GIT_URI};branch=3D${SRCBRANCH};n=
ame=3Dglibc \
>             file://0022-Avoid-hardcoded-build-time-paths-in-the-output-bi=
nar.patch \
>             file://0023-qemu-stale-process.patch \
>             file://0001-stdlib-Add-single-threaded-fast-path-to-rand.patc=
h \
> -           file://0024-CVE-2026-5435.patch \
> -           file://0025-CVE-2026-6238-0001.patch \
> -           file://0026-CVE-2026-6238-0002.patch \
> -           file://0027-CVE-2026-6238-0003.patch \
> -           file://0028-CVE-2026-6238-0004.patch \
> -           file://0029-CVE-2026-6238-0005.patch \
> -           file://0030-CVE-2026-6238-0006.patch \
> -           file://0031-CVE-2026-5928.patch \
> -           file://0032-CVE-2026-5450.patch \
> -           file://0033-CVE-2026-6791.patch \
> -           file://0034-CVE-2026-6368.patch \
> -           file://0035-CVE-2026-19542.patch \
> -           file://0036-CVE-2026-19499.patch \
> -           file://0037-CVE-2026-77117.patch \
> -           file://0038-CVE-2026-80489.patch \
> -           file://0039-CVE-2026-77117-CVE-2026-80489.patch \
> -           file://0040-CVE-2026-18374-01.patch \
> -           file://0041-CVE-2026-18374-02.patch \
> -           file://0042-CVE-2026-8674.patch \
> -           file://0047-CVE-2026-89092.patch \
> -           file://0048-CVE-2026-97399.patch \
> -           file://0049-CVE-2026-86805-CVE-2026-95818.patch \
> -           file://CVE-2026-84243.patch \
> -           file://0051-CVE-2026-100290.patch \
>  "
>  S =3D "${WORKDIR}/git"
>  B =3D "${WORKDIR}/build-${TARGET_SYS}"
--=20
Yoann Congal
Smile ECS

