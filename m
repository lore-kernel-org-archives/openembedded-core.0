Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8824.1797647091233180717
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 18:24:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZhVXrygF;
 spf=pass (domain: gmail.com, ip: 209.85.160.173, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55eb0cae896so23725251cf.3
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 18:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647090; x=1798251890; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gEw3AFDN00iOmf+uzKOvG5Qr/IjsUqj3pVS+FP/DwmQ=;
        b=ZhVXrygFld83Sh9msDMDAqpoh++lC2bQoctgTQX4zhzAve1vhae3tzmqKe3EZa+TFX
         CZI7eeL/ze20NudZfwJS56trGloedwIIIBDkA4XcS3fsoGG25UWy1Zuh+HVSpzw/0cat
         BPDW7vz7AXcrWY82e2eDTMJc40Z+F4z2AWDVEovV0MrPZYfGSonilleFJsHSN+W6hhRm
         +hHKFcoZXMRghqHXREiRMVLvwHL4k0cM+srBdX8mUA8OaqlNSictbCACKaMdkwcVwA0/
         FC1RZ3oBSrlvvY0nkorz3pmvbxlouzs7EYQUYcIDaQT/m0WXFGM3Mj56tsyD7iit2rMs
         thFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647090; x=1798251890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gEw3AFDN00iOmf+uzKOvG5Qr/IjsUqj3pVS+FP/DwmQ=;
        b=PLbyRpENT1dMe8lRxDdAVLB1rQRlb8msFdTB0b4GHz/EwmpjFa7vOeReyRhyM6hLaB
         JrW3KVtYImEmzGv9QvX2rEn136WNfl2c5mNWgvNYoyEwUX9YsKfIeKzI+SnnQddeB/2g
         7HHObCUvJEcWOiAmSt/K22gVyK3zxjssXKjndxw4B6oAkCeBkvZa6O6KfQx/+BWhaVjV
         Z/Vs+3xIymLApMk2aSH8uCy2/Mv+HPUi7C8zLiKR0w+SYHMZ2lSSgWCl6HNuCew749ei
         nRAd9uyfGGNUZSioAPe/+3OJXJrHvamnHnzhuKdsGOL4IK8cLNSWULNOmA0D81qpDKc3
         kzZg==
X-Gm-Message-State: AB4q+uGGdCzlNaI0JB39eVc0UwBuU+gVCpb6h5o7aixjIahjSuh5nfx9
	5VXacp0iSM81aN29zyrksJe3xbE+q8ju98+n0okLq3OsSjQjikAEFiGEfhjEXrGY
X-Gm-Gg: AZFdTZcgIHsb71J7eEES/VHiofMcN+gKC49KIUO7DI9UgW076+HR9pi/wnh5YTuOuLg
	udfBB+Oj2WVbSmZ6kzXrZCXjX2z0sYrULBuflrpknDvxwxkvL5f00ep6bKPG09yksESFC0JxmNy
	OLznZseF0pswrz69QyQA4DA5ecx5WfXGxMQoGNnJ6G14Svbg5HdchW0E9LvEHFeULaMxYuzS9Mx
	twLGZLPy8OU1LTfC3lMFeBkvqsNYoQwNg47aVWXWcJpeVus9bItCjHhfvZ5X2s2gBY9c9Jm255H
	2Wl9Hx1Sq0qV7LDRtk7Jwa1+ofcKU6vJVE8zVf+OAzUae8wx1ujHC9PvEr6B0WVI2m0DouAb3zj
	tXEiq52rX4Uzohosh37TTMyy/RklgEEJZypIMkWYah0bWdMf/NdDe5azwFwjl/OjP65R0OcFHtK
	2DOIHjGjTLp1iwFPYBsjLxV0bS7q0DVP4uhoFH9DQWZmovlGBXDs7UwwFcORiE+hyhe4D8w4jig
	MtyYUl38wWiHJSgeo7Z0io4kCVnFPQnlojIG+neKi1GQYi1NIMx3LQkt1QM37mOytwsyjzr4R9h
	jlNCvaqOddr17wQjDtGj9/xcvJRJNhoATLjhmBr/Oq+OkVSUr00hD3MCFbQqEfsEsYNvOEl9Xw9
	Vohv9R/q0daMoOBA3O+D/QDBJzg5K6wVtUPVPqF094SQQjWXD5bj5ByUPz9xHunQ/3Xd8T7GA8u
	BKyrAB2HAK1bh4TrxNpSkGd5MpqFMpVtGCDqZFUFBF9fKXTo+DjoYD9MvCsfcWlQ5Q
X-Received: by 2002:a05:622a:2b43:b0:535:b506:11c6 with SMTP id d75a77b69052e-5606a715583mr8578171cf.57.1797647089981;
        Fri, 18 Dec 2026 18:24:49 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f56sm2752126d6.10.2026.12.18.18.24.49
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:24:49 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/4] kern-tools: bump SRCREV for error reporting and symbol_why fixes
Date: Fri, 18 Dec 2026 21:24:42 -0500
Message-ID: <20261219022445.3045345-2-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219022445.3045345-1-bruce.ashfield@gmail.com>
References: <20261219022445.3045345-1-bruce.ashfield@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 02:24:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253339
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

Bumping the kern-tools SRCREV to pick up error reporting fixes across
the tools. Errors and run-time messages now go to stderr, leaving
stdout for the results that kernel-yocto.bbclass captures (the scc
series and config list, the spp BSP lookup, the symbol_why.py audit
text), and failures exit non-zero where several used to exit 0.

symbol_why.py is reworked to report errors (a missing fragment, a
malformed config.queue, a Kconfig parse failure) as a single [ERROR]
rather than a traceback, and its audit output is now stable from run
to run. kconf_check, which kernel-yocto.bbclass stopped using in 2020,
is removed, and the self-test now covers the tools' exit codes and
output streams.

The update comprises the following commits:

    f014472539e4 kconf_check: remove it
    7e988221a767 selftest: drop the kconf_check tests
    7420904ceb0d selftest: cover symbol_why.py's error paths and output streams
    1db4faa4807c symbol_why: raise errors and report them from one place
    8fa91bbd2254 symbol_why: move the module-level code into main()
    bf82e38b9b8e symbol_why: print parent dependencies in a stable order
    d9bc8fd911bb symbol_why: send verbose diagnostics and progress to stderr
    afee664a50fd symbol_why: replace bare and catch-all excepts with explicit checks
    bb5ec1e0ca14 selftest: test the tools' exit codes and output streams
    de4b1fab803f kconf_check: fail when merge_config.sh or the artifacts directory fails
    c4c0804c46be kconf_check: send errors and verbose messages to stderr
    0f9f0f9fef3e kgit-meta: stop when a branch can't be created, renamed or checked out
    d7aaad2b5014 kgit-meta: send errors to stderr, exit 1 when no meta series is given
    08a3a1c62459 kgit: fail --meta when the meta directory can't be created
    f251811470d3 kgit: send error usage and errors to stderr
    72ffaef7f4e4 kconf.cmd: only print debug messages with -v
    5b7882bf0efc kconf.cmd: report a missing fragment instead of copying and scanning it
    a9ba272d426d kconf.cmd: fix as_module fragment handling
    e86b0869f007 kconf.cmd: drop leftover debug writes to /tmp/debug.txt
    166440fd965d scc: parse -w and pass it to spp
    0a60b8a27204 spp: make -w (only warn on missing files) work
    f250cbd78c61 spp: only resolve a defconfig path once it has been found
    b666964a1e7c spp: return, rather than exit, when an included file is not found
    242b52f544f5 spp: send errors and verbose messages to stderr
    4c90b44e25f6 scc: don't print usage when --configs finds no queue
    230d5181b227 scc: restore error context when processing a file fails
    a783f31095ba scc: send errors and run-time messages to stderr
    0dd6a03b8e10 symbol_why: send errors and warnings to stderr, fix unknown symbol exit

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
---
 meta/recipes-kernel/kern-tools/kern-tools-native_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-kernel/kern-tools/kern-tools-native_git.bb b/meta/recipes-kernel/kern-tools/kern-tools-native_git.bb
index ce4730fc78..b5a697adbe 100644
--- a/meta/recipes-kernel/kern-tools/kern-tools-native_git.bb
+++ b/meta/recipes-kernel/kern-tools/kern-tools-native_git.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM = "\
 
 DEPENDS += "git-replacement-native"
 
-SRCREV = "96a8d58bcd260f104c193a81b727818424d7b263"
+SRCREV = "f014472539e4f0499328de5143761414b80da1af"
 PV = "0.3+git"
 
 inherit native
-- 
2.43.0

