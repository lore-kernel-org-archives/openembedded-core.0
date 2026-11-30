Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37357.1796059316747979125
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 09:21:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Ma9y4cCQ;
 spf=pass (domain: konsulko.com, ip: 209.85.215.174, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cde7e8abf9cso4196471a12.0
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 09:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796059316; x=1796664116; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JdJiKY6w3Pc+pvvWy3iwUCSL2ltmMJvwScMuVBZZ1xA=;
        b=Ma9y4cCQ45Sv21ybVDBTcQ0lXVu1mds9NUEPfmuP2iGY+/qalBEQ/KfVAH+V3E5qCV
         AfdYfJgBf1Axe1HINLZP8K7oKWvSDvhvE/VdSMBzdgxwHfzaN05+cYn+0yT4oyCVYOza
         UuNhPCtcnSFcOUqsUcFs5dgOqaNWrDRSJDFSA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059316; x=1796664116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JdJiKY6w3Pc+pvvWy3iwUCSL2ltmMJvwScMuVBZZ1xA=;
        b=usiGLJDQPwvEFDHbVzIB42XO+Opqn0X46732faoIzeiQGD/qCZJjczFsPFxxOonLK3
         FrFzm70vFXHg2QuY3CB23F5uxLcMUUplTAVBppblM92fO9yBfqFnywW1EAUV/aFxE/QG
         OYrdo/inYYvG7btFBMVuNzjRqgUrSa0uCSGqFZE7QIy49W8nCZ/FiWNZ/rUvR8nbgWLY
         Egg1wtWt/XgHNsB1/6ddRrrHXjiQWMBP/JuL0dcVnMWSrAbkjQRADcQ0dwny4cXnDuV1
         NG8Lz2/3fiuJEBh4x7kgvNC24cO4qLNxs/lk69p0thXJnHhxsUjj766efc6NcfMu4EbF
         V/cQ==
X-Gm-Message-State: APuU4Z92AvWLJEeP9cygE+IhPhdVqMGeb3ur6Ft7HHFoZQ2wdp3D1fjC
	DqlG1C3Z9qw+ji5vR9NwTda5JHWM81MG+bF8vBIwHahEX3kGQ/xTN00N0yXKdJ3ZCF6OveNU21M
	8Hgxa
X-Gm-Gg: AZFdTZeYctJPklhhfEJkyJHuNZqQj8IYnjg0nIRpf7N4oTGuMu4EbLD0y+2oIIz6jB0
	Z+c1ae1CoY3FqAEfjW7uuyTxld1YsMosQHxO7Ou4mymVDTWxNHNkCdMzqANyQz1m7quiV2cxx20
	n1FsT10rhjgp58QJEVCohJA7A/uG1lFiHyTRnp0R0exCWJcDSBpu6ZbvpD73FdCP3cAZ/zL8yIf
	aPkVmQkX0xCoW23F/LHOVLSR0/+7HKkzIssYmsVwoLtNACdO/UPoxgYtCdoSjITm5Urna7Dk8vj
	Us96n2HDG3XOb9KsONFPhewiWy9jDGSSGcd41CjWyzDOQK35Meo1rnzvg/PjB+JBXpzR3va2LHw
	qmWepcgqqV+ZiXWmzVeFHkQnHsQQcTlJNKsje3UFEtACVgm3xqhh0/v/m5PgVNuYPhIVOfwoFpa
	8VQZUiwthrbL8Pc69udbGP0c+0KPYJdYGP/xYbRXO6S834/xtk/RpXX8RD7aw1zR+5s4ak3+H+W
	Ax9yOemHuE7ZguSSO6H7AJYwjHGrLcFR3a58FOzmLx4PEuwuXVY9BZHMYqy/vwTWo0HrufvWoZS
	JI8Kpd0yZb7SF0cqf+JF8ZiFpjVM9t6Qj19NWcXOsn+fooGL96sfKYTTacn1Ipsl/zSG51IwYmM
	RvPIYAZxZLJjM0T1Oi52K8YprTR0=
X-Received: by 2002:a17:903:b4f:b0:2ef:e680:4a02 with SMTP id d9443c01a7336-2f03f1d188bmr359100305ad.61.1796059315897;
        Mon, 30 Nov 2026 09:21:55 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1a74sm172155815ad.12.2026.11.30.09.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:21:55 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH v2 3/8] classes/package: add perl-generators-native to PACKAGE_DEPENDS
Date: Mon, 30 Nov 2026 09:18:44 -0800
Message-ID: <20261130172147.791861-4-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130172147.791861-1-tim.orling@konsulko.com>
References: <20261130011401.68860-1-tim.orling@konsulko.com>
 <20261130172147.791861-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 17:21:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251634
Content-Type: text/plain; charset="utf-8"

Let rpmdeps in do_package find the perl generators, so FILERPROVIDES in
pkgdata record perl(Module::Name) again, as before rpm 4.20. Groundwork
for checking Perl runtime dependencies against pkgdata [YOCTO #13376].

Tested with libtry-tiny-perl on qemux86-64 with package_rpm: pkgdata has
FILERPROVIDES perl(Try::Tiny) and no perl() FILERDEPENDS or rpm Requires
were added.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta/classes-global/package.bbclass | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta/classes-global/package.bbclass b/meta/classes-global/package.bbclass
index b54f4c0063..4f5b28c2f3 100644
--- a/meta/classes-global/package.bbclass
+++ b/meta/classes-global/package.bbclass
@@ -57,8 +57,9 @@ LOCALE_SECTION ?= ''
 ALL_MULTILIB_PACKAGE_ARCHS = "${@oe.utils.all_multilib_tune_values(d, 'PACKAGE_ARCHS')}"
 
 # rpm is used for the per-file dependency identification
+# perl-generators provides rpm's perl() generators
 # elfutils is used to determine the list of debug source files (eu-srcfiles)
-PACKAGE_DEPENDS += "rpm-native elfutils-native"
+PACKAGE_DEPENDS += "rpm-native perl-generators-native elfutils-native"
 
 # If your postinstall can execute at rootfs creation time rather than on
 # target but depends on a native/cross tool in order to execute, you need to
-- 
2.47.3

