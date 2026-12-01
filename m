Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6713.1796112867602574237
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 00:14:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=w+PPlCLf;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5610713eec.0
        for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 00:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112867; x=1796717667; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jC5nytWiTHJK9E42WMQXg8qmR68n5cJrEWZivWj0PCc=;
        b=w+PPlCLfsy8vwpZVAZ/ADRKQBHrJZamW46DdHribDSjvu3c3PuvgSMsgWJV98fgJoz
         U6DdeKbyNt2t03edSb4CzMyALzFQbJemVTpn136IcZFikBip7oE2kBgGFSz+GCHJE8oX
         JTz+hHFq/8jamXvLIjGRZJKGzYGac9DxyI+bpinCJbrCM77itvdh0hzwoeKImFgiJXub
         sf6Nv6WIUDztUA/dU+p8lN8V0SjQiidAutMnbdu9OnZsZxRkPK77C0RnrpdGpBy++3MU
         OYYy/3f3P49Zir1iODWpMIlZCK3kTvYIJnKY+aS4sHkp/pnCuX/nfVU8U3P0aMwYGw9a
         zqwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112867; x=1796717667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jC5nytWiTHJK9E42WMQXg8qmR68n5cJrEWZivWj0PCc=;
        b=aWEByzCt3H9vHM2vWDRkNjTIPpNvZY5Pd9r1Y38T+pWPEtu25i12ctTw8NI6c+Xkq1
         Gd51AAhQYHtIoJe6LqewEQKnQNqlX6YQEKtUWgAEzkxhEJ7K63DCO7u8aDT2grL9qCZN
         5FMdN992x2WwkL6LKjlltVobnxYcMBadyYnyBEfIUWlaAN42HbSRHiqgaoldGxL/8Kee
         kgjKuDOUCTyFE0rOWLbsBQxFfbqZC789abifSK8rtDgWMcMcWmnlDi+hpLw37cotEsly
         fbVkU5lydvxXDM43Z2GRkqZGp0NK/FugBNN9LRff5YyOeEDon62NVqDMys8GoWF0R5XJ
         pkFg==
X-Gm-Message-State: APuU4Z+af6L606reEBrhACFjNgPEV9+mRfL3rsVbDz++X69/RDmER9s3
	HFQJel3FS5UpEpOx7p+dB+GMJD+SIjh3NsklvOIpB4B+w6QvI7KRwSHJ07TCwFGG
X-Gm-Gg: AZFdTZfjRIXN0alzgZWdsxZOiE8hA1w1GFNE/ZPar3DfjLrdPpxM3DQ5z+S8fx6jpfW
	vXUl3G42AYbCF7WWddGLy9/EFCCJDCG4bSo+xUDyWjGP7KUNsaVuSHMfEq32Eke5iktR8nB+wRX
	Xyea5/GVRnQxvvIPMNHsQZ97bRgr7OEDUIvoc4ic13JBXuQBS2UOQTI5om32W4+Z7Kw2mfKzBhE
	TsQ83XWFZoSfhffNN7fWWD2b+0rFKigbdYRB9C/Vcg6KPtqfPeEL5WQjJPOHuqG9GnYRucHwPaS
	BjTIp2UUxaIVH9/192TmD1a1i63DQOeK8zfettKuDH2UGsoHm9+iyY7f3+AArTsq6hp0QQ5kO1q
	Qu86X+F5XmWyZa/DK8BszGSPkFciGAqXmSCaVlfeh75VSS9gD/APJkwVNrI2ChvATZHJti5iz5O
	GY3oXzycx1VpU3pGxcWFque9Mugui3gvvZqGMzOU+7Ugxtfwm4mzdwMCxvhbI9ORCaq4qvcRcgv
	e9NnNuQV3brn2va7+RkLvJqLw6Z5Z6JQUpgTmxUCf/FKQB9jHrCq7K1mLaC/2c5YLDrdVAIxcag
	S+YATB6s/q0b95hFmL0gHbFAMew8U3BWsFl+dnorQFqRTVp9SDTenXn8zQTHIYJLLg3F01dTr1A
	BjAmZo9bcXSxXrxfjgAj8S25vaAGSbY9PCkNgYCJMXcIetdwCWbMXgFsIqwkZMPOnm7TZ6KZz7n
	VxdJneULzAZVuyRIpHbYI1kz426w28di5LwK2FhJNQZx6bL/1m72DcaoM1IDu8vdeHbGFItCXYV
	LFPD0bFIaMC/mYuJGUj4qKirlPcKzUsk8atePFmsJ+Hc/ExLimogjvxt8xiM8Q3k3WyxvZxBklC
	mCsZ
X-Received: by 2002:a05:693c:69c2:b0:386:bb1a:bd09 with SMTP id 5a478bee46e88-386bb1abf0amr24294267eec.12.1796112866763;
        Tue, 01 Dec 2026 00:14:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm69735436eec.0.2026.12.01.00.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:14:26 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Subject: [PATCH v2] elfutils: Fix backtrace ptests on musl
Date: Tue,  1 Dec 2026 00:14:22 -0800
Message-ID: <20261201081422.467045-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261022154937.1328672-1-khem.raj@oss.qualcomm.com>
References: <20261022154937.1328672-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 08:14:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251695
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

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
v2: Drop run-backtrace-data.sh and run-deleted.sh from the musl XFAIL
    list, they pass with musl-dbg (2 unexpected passes on
    qemux86-64-musl reported by Mathieu Dubois-Briand). Keep
    run-deleted.sh XFAIL for musl with ld-is-lld.

 meta/recipes-devtools/elfutils/elfutils_0.197.bb | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-devtools/elfutils/elfutils_0.197.bb b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
index 253e1a65f0..2edb992b94 100644
--- a/meta/recipes-devtools/elfutils/elfutils_0.197.bb
+++ b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
@@ -53,6 +53,7 @@ EXTRA_OECONF:append:class-target = " --disable-tests-rpath"
 EXTRA_OECONF:append:class-target:microblaze = " --disable-symbol-versioning"
 
 RDEPENDS:${PN}-ptest:append:libc-glibc = " glibc-utils glibc-dbg glibc-dev"
+RDEPENDS:${PN}-ptest:append:libc-musl = " musl-dbg"
 INSANE_SKIP:${PN}-ptest = "debug-deps dev-deps"
 
 do_compile_ptest() {
@@ -64,7 +65,8 @@ PTEST_PARALLEL_MAKE = ""
 PTEST_XFAILS ?= ""
 # See - https://sourceware.org/bugzilla/show_bug.cgi?id=32232
 PTEST_XFAILS:append = "${@bb.utils.contains('DISTRO_FEATURES', 'ld-is-lld', ' run-strip-strmerge.sh run-elflint-self.sh run-backtrace-data.sh run-reverse-sections-self.sh', '', d)}"
-PTEST_XFAILS:append:libc-musl = " run-large-elf-file.sh run-backtrace-data.sh run-backtrace-native.sh run-backtrace-native-core.sh run-stack-d-test.sh run-stack-i-test.sh run-stack-demangled-test.sh run-deleted.sh run-compress-test.sh"
+PTEST_XFAILS:append:libc-musl = " run-large-elf-file.sh run-backtrace-native.sh run-backtrace-native-core.sh run-stack-d-test.sh run-stack-i-test.sh run-stack-demangled-test.sh run-compress-test.sh"
+PTEST_XFAILS:append:libc-musl = "${@bb.utils.contains('DISTRO_FEATURES', 'ld-is-lld', ' run-deleted.sh', '', d)}"
 
 ELFUTILS_PTEST_SKIP ?= ""
 ELFUTILS_PTEST_SKIP:append:qemuall = " run-stackprof-system.sh"
