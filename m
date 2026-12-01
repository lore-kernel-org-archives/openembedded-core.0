Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15826.1796143936635658547
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 08:52:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TNnrocRg;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so6025367eec.1
        for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 08:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143936; x=1796748736; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f+ruaY/eKAjCDj5ObURpRX8q/ND6dDCPosi2EGJI9hw=;
        b=TNnrocRg358KG715FCAQ9Lpcz/sqt8DgNB1LVDqJbP2BAVVDoEtZfskklLg1qZywsj
         iS4zQAjH7N8kxBtLfI6i9udhB6RB9vX4FirPS8FlbPlo1fMmPNs6Ou7YsfFnOv47BdFY
         lusbo1Qcr8mp1G4xKj+wndtcxhaq8iVlu8v/I2JHd3Xp/EE7RWgkaPzOHRVZ8uUdEsQM
         g1lGeWrCbFPyUyel/AK1BO1TNbgxu3KEfkCS2GBtn6z7H2L7hhH0jXnEsko2Gf7fX4S6
         z34Vn9RDkXi/LSExeuxeNxMEqi3q4Rm6+uWDMoe6yw3We3iuCvs4dask7tE/9l/ZkZm+
         d4Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143936; x=1796748736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f+ruaY/eKAjCDj5ObURpRX8q/ND6dDCPosi2EGJI9hw=;
        b=2wFM3YK98I+/S9i5lfGDU/gMUpvxblOjQAdymobOTiGFPuknllYrcPcCjel3ePP4TV
         O4wXBACwmLiCxavlCG2waRFv1u6MLJ7tjddTdWX2mWqiDKrUbBI9kd3GKQg5x9JQmSdr
         YL8w4YWKy5H2R6VeKNYXcFh9Prxvq8PZQS94yei2ahU0oemI3zegXu60LfXyZSVD3MKO
         rYMC9ISFI1A8mfjhPE6GOKMMgKwQChiQZyOrQUuUJrEseRkOanLZj1sOYHnZH+jKzFcR
         7HZDU3YfGRuA6iuve/8tmtrC2u8l7Avm/w0rMsi4aOAdHPxRZvgVhikWZ7RS2xqYSzxR
         vG4Q==
X-Gm-Message-State: APuU4Z/3EguvzxCc5PLDGe8JbhaFf/60n6kBcUeK2nfw8Uo2Dy+eONGt
	qNTZUKtpKYRFEJhEjxGLEOfGsLVi9LQYvks3nlhg/e3s/KOW01xv0Mgei4DnNgKM
X-Gm-Gg: AZFdTZfIJ30HLY3MINEvRJD9lAuCqjHKKAWw4yZQ2IeOlihgqnTN3dBfymIWeU05rNq
	r5WSRcyA6KZxFwOXl2Q4hDtRQfHPZGCpCGfSdoPlisxrSQcjZolsgo+7L88bMzjhQUDXvNxHQW0
	IiI7VhFA7quUHhoTa1R7cpWNo957Uv1wA3z4NYpkI9N4+RChZCm/ZBAIKPFUdzX+it7HJTWqkpS
	ehpDH4B9AKITO5hSUGxkJRzjW4n9rUA4Qga8MsAk8w4O5MRIfFyjNBLYdIPr625JU/ylc7EZdgh
	G7Qs+Bk04Tn3G2WaVsF1TFT6T95bpqMh2QzZOc+0BiMHFFUH0ZHBnFAVgTXJl4kn0cViIA+cjzc
	XxDx2UHCdBugAq6AuR4xr0xxCv2ji0vvMH2jEZDfE59lDP+BFoNHDIiZkg9rIQy74pjBzRutUyE
	qLK3KV8er58Nva5I8z+vpOvGzMRBJZdkcbSwI9D7/AkWsUEp+EZPwCa4CMLK0oDvGw7tKo+R2eC
	7/IL4PurYE/+wXv2TmU+PfXlJ3A13UYAzoTyaQwWu+NXoPqQDVm372FTPphR3ScgUaLoyblsEFT
	ZLNBsL/3Wpv55ZKTpFCAVSPJrijT2c/oPa45qtL1IYBgi3eAsoXU49fM1eul1fSMiKx+18VRPGR
	peWTqufNiU9wj14fyFefXuSCB8iX7++GiDf2wjmi974f2M2zHFJ8zMUcnw+Te1foyT4WjIu3mBN
	gjCnhyZJSgsemrGjmkhABE0A58JPHywjNQDigxbtKN/w1T832u/dCSADK4nen7cI6wBzWTGHYUR
	57BF8kjPHMEt5wxipoc/g1jz2V3S3t14WO9nCs9JXCSZ3f5ziXTPhRUR8qpNVaVXkSqSBNsL/eg
	CW5j
X-Received: by 2002:a05:7300:d941:b0:381:3a24:1be2 with SMTP id 5a478bee46e88-3856fd5d566mr39301759eec.13.1796143935623;
        Tue, 01 Dec 2026 08:52:15 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm110439722eec.28.2026.12.01.08.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:52:15 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Subject: [PATCH v3] elfutils: Fix backtrace ptests on musl
Date: Tue,  1 Dec 2026 08:52:13 -0800
Message-ID: <20261201165213.1801508-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201081422.467045-1-khem.raj@oss.qualcomm.com>
References: <20261201081422.467045-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 16:52:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251762
Content-Type: text/plain; charset="utf-8"

musl is built with -fno-asynchronous-unwind-tables, so libc.so carries
almost no .eh_frame and its CFI only lives in .debug_frame. Without it the
unwinder cannot get out of abort () and run-backtrace-dwarf.sh fails with
"No DWARF information found". Add musl-dbg to the ptest dependencies, like
glibc-dbg for glibc.

With musl-dbg installed, run-backtrace-data.sh and run-deleted.sh pass
on musl too, so drop them from the musl XFAIL list.

run-deleted.sh still fails on musl when the test library is linked with
lld. lld packs all segments of deleted-lib.so into the first file page,
so musl maps every segment at file offset 0, and once the file is
deleted elfutils cannot find the CFI of libfunc in the copy it reads
back from memory. Keep it as XFAIL for musl with ld-is-lld.
run-backtrace-data.sh is already XFAIL with ld-is-lld.

It also still fails on aarch64 musl, for a different reason: eu-stack
stops in libc while unwinding the sleeping process:

  #0  __syscall_cp_asm
  #1  __syscall_cp_c
  #2  0x0000ffff92090d28
  eu-stack: dwfl_thread_getframes ... in /usr/lib/libc.so: no matching address range

__syscall_cp_asm is assembly without CFI, so the first step is a
fallback guess, and on aarch64 it does not leave a usable state for the
next frame. Keep run-deleted.sh as XFAIL for musl on aarch64.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
v3: also keep run-deleted.sh as XFAIL for musl on aarch64; it fails
    there while unwinding out of libc's __syscall_cp_asm (reported by
    the autobuilder on qemuarm64-musl-ptest). qemux86-64-musl-ptest
    passes it with v2.
v2: keep run-deleted.sh as XFAIL for musl with ld-is-lld

 meta/recipes-devtools/elfutils/elfutils_0.197.bb | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-devtools/elfutils/elfutils_0.197.bb b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
index 253e1a65f0..1aa49b4dbf 100644
--- a/meta/recipes-devtools/elfutils/elfutils_0.197.bb
+++ b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
@@ -53,6 +53,7 @@ EXTRA_OECONF:append:class-target = " --disable-tests-rpath"
 EXTRA_OECONF:append:class-target:microblaze = " --disable-symbol-versioning"
 
 RDEPENDS:${PN}-ptest:append:libc-glibc = " glibc-utils glibc-dbg glibc-dev"
+RDEPENDS:${PN}-ptest:append:libc-musl = " musl-dbg"
 INSANE_SKIP:${PN}-ptest = "debug-deps dev-deps"
 
 do_compile_ptest() {
@@ -64,7 +65,9 @@ PTEST_PARALLEL_MAKE = ""
 PTEST_XFAILS ?= ""
 # See - https://sourceware.org/bugzilla/show_bug.cgi?id=32232
 PTEST_XFAILS:append = "${@bb.utils.contains('DISTRO_FEATURES', 'ld-is-lld', ' run-strip-strmerge.sh run-elflint-self.sh run-backtrace-data.sh run-reverse-sections-self.sh', '', d)}"
-PTEST_XFAILS:append:libc-musl = " run-large-elf-file.sh run-backtrace-data.sh run-backtrace-native.sh run-backtrace-native-core.sh run-stack-d-test.sh run-stack-i-test.sh run-stack-demangled-test.sh run-deleted.sh run-compress-test.sh"
+PTEST_XFAILS:append:libc-musl = " run-large-elf-file.sh run-backtrace-native.sh run-backtrace-native-core.sh run-stack-d-test.sh run-stack-i-test.sh run-stack-demangled-test.sh run-compress-test.sh"
+PTEST_XFAILS:append:libc-musl = "${@bb.utils.contains('DISTRO_FEATURES', 'ld-is-lld', ' run-deleted.sh', '', d)}"
+PTEST_XFAILS:append:libc-musl:aarch64 = " run-deleted.sh"
 
 ELFUTILS_PTEST_SKIP ?= ""
 ELFUTILS_PTEST_SKIP:append:qemuall = " run-stackprof-system.sh"
