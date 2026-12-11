Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24242.1797030474503028198
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 15:07:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=hD2boMR/;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.52, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso12884835e9.1
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 15:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797030473; x=1797635273; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l3iO8fnX9oiD3ICJPVh0rGWV20il56Ibpt3XzfM7vw4=;
        b=hD2boMR/GyNuboDlCYEzyT6Kn8Up10bVXA0ONGyB0MsfOwJt2Oy4rVqQyGYsbi4UZq
         bK3S7Oz1qLm4odfAbb/vhcyksVnrZKSzv+mYEW0xwvDN5OvRLHWkD4Z7JxkE2T8Bc9fd
         QojwKZRx1kmwwsBSGQ4FtFY+7tyX21InBsY+4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030473; x=1797635273;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l3iO8fnX9oiD3ICJPVh0rGWV20il56Ibpt3XzfM7vw4=;
        b=Gndgog/1i7J9SVKRdO4YI/q/tFucePR5HB7XLBD90DP58/7fQeJ8gfiqlkARsE2Dc5
         C4ifyY6JtAmLsHBe9NM0c4gEEf6OeYESm7MXRFCZPyqFgsJtI0MqSwdRWr+qBxusMxpx
         x4sOY2p+BjTPc36BrGMYZtvvOhqMPJP6aflOktwe3wrZJ+iNNAodC5SjSBd6yzCIPjMx
         JcPHQWGu8lDT15TXWIzF39rcM63dzWUjLRAdyJU4X8jN30EYy1qhN/3z7Diw+mERG3l8
         wWomBU7GmS9GQUUkp4RdiaGQJx2jd7UmxzGmi/kC0d02Hyjw6e0sf+cYP2Q//ZOmYmCq
         /qbQ==
X-Gm-Message-State: APuU4Z/NhKcx92xfqwvi4m6mCBlC05mn5ZjlmFCzE3TKDIy5S2grv8nh
	I0YrOG1j5nI2qN6aso72KZFWXXFn6B6ffi9+rLZNw4MCsjCM23+wqFfQW4lCHTo4DH6RL+TRInF
	Jmud3Bsk=
X-Gm-Gg: AZFdTZcjjR1iqbsHT0A+TLJJUFhjt92g99RT9Vtsx3du1HVwuXUpz9K+rCYp9w8fJtF
	5/o5azg2fPjGw1Z2jfY/mnSKd3KW0IYHG1le/V+D3iDmaRnIWtwByDYKO3n5pFKRKkerRoCBTpR
	n9gvfi7vphbS2OppHk7vkNerYlggk9vUs5FZn+pc+e2Ds6f4m0edqKTHBwKXXgjEFukNz83Osht
	/bAnfCr9jPRsar6eGvNBqBRCUfR78n9TXJM+VVFz//gv3n6qPsQNVREwwnmhL5Jp90Lvyw9Gzmr
	XtpQcDiyupGC1iCn2oakTtfcD+f4UD5pMPnOfEx2pgAUMA6rDNYJYUBqXmH2g7IKOkzxqI0qp9b
	hZkROU8rLXyz4Dxhb4GwEXqeXCoAJxjzBVM6377epGkfGS3UM/A4nv97htb4LPe6HvEovyqFzUl
	+Su3HJgzWwugs3B3+rYdS0P49E//ho8tgJtfRYG/vS1RIkODNAhXW/MDDkGpa3MxSCZnfMrdjXC
	F7RGc/a5RVwxW1iZfAp0w9FwzRdoUJX7sYSZYhRSZGingovLQZ7bovbTBoR5j8S53lSg2F/oVbY
	s5QC3UfW0dXWkUpDKKeBWHiErVZF8Cyma2nsUM6erXNurPcKmWyTCQsLDKE=
X-Received: by 2002:a05:600c:c104:b0:4bc:1bdd:f603 with SMTP id 5b1f17b1804b1-4bc27a59114mr81249365e9.11.1797030472694;
        Fri, 11 Dec 2026 15:07:52 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2d57:2457:b247:88f6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm64084435e9.13.2026.12.11.15.07.51
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 15:07:51 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] pipewire: Remove problematic -native package
Date: Fri, 11 Dec 2026 23:07:50 +0000
Message-ID: <20261211230750.3019568-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 23:07:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252683
Content-Type: text/plain; charset="utf-8"

A module ending with -native, in this case libpipewire-module-protocol-native is
problemtic with our -native dependencies, we can't really use that namespace.

Since it is mandatory anyway, just place it into the libpipewire package
directly.

This removes the warning:

NOTE: Multiple providers are available for runtime pipewire-modules-protocol-native (pipewire, pipewire-native)
Consider defining a PREFERRED_RPROVIDER entry to match pipewire-modules-protocol-native

Update the dependency in wireplumber to match.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb       | 6 ++++--
 meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb | 2 +-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
index e31f2e2443d..040df519e63 100644
--- a/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
+++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
@@ -185,7 +185,7 @@ python split_dynamic_packages () {
 
     # Create packages for each PipeWire module.
     pw_module_libdir = d.expand('${libdir}/${PW_MODULE_SUBDIR}')
-    packages = do_split_packages(d, pw_module_libdir, r'^libpipewire-module-(.*)\.so$', d.expand('${PN}-modules-%s'), 'PipeWire %s module', extra_depends='', recursive=False)
+    packages = do_split_packages(d, pw_module_libdir, r'^libpipewire-module-(?!protocol-native\.so$)(.*)\.so$', d.expand('${PN}-modules-%s'), 'PipeWire %s module', extra_depends='', recursive=False)
     d.setVar(f'RRECOMMENDS:{pn}-modules', ' '.join(packages))
 }
 PACKAGESPLITFUNCS:prepend = " split_dynamic_packages "
@@ -228,16 +228,18 @@ FILES:${PN}-dev += " \
 "
 
 CONFFILES:libpipewire += "${datadir}/pipewire/client.conf"
+# Include module-protocol-native here since it is always needed and creating
+# a XXX-native package creates problems when trying to depend on it.
 FILES:libpipewire = " \
     ${datadir}/pipewire/client.conf \
     ${libdir}/libpipewire-*.so.* \
     ${libdir}/${SPA_SUBDIR}/libspa.so \
+    ${libdir}/${PW_MODULE_SUBDIR}/libpipewire-module-protocol-native.so \
 "
 # Add the bare minimum modules and plugins required to be able
 # to use libpipewire. Without these, it is essentially unusable.
 RDEPENDS:libpipewire += " \
     ${PN}-modules-client-node \
-    ${PN}-modules-protocol-native \
     ${PN}-spa-plugins-support \
 "
 
diff --git a/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb b/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
index 24a7dbde089..e96391e7c0f 100644
--- a/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
+++ b/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
@@ -177,6 +177,6 @@ FILES:${PN}-modules = ""
 RRECOMMENDS:${PN}-modules += "${PN}-modules-meta"
 
 FILES:${PN}-ptest += "${datadir}/wireplumber/scripts/lib/test-utils.lua ${datadir}/wireplumber/scripts/lib/suspend-test-utils.lua ${datadir}/wireplumber/scripts/testlib.lua"
-RDEPENDS:${PN}-ptest += "${MLPREFIX}pipewire-modules-protocol-native ${PN}-scripts \
+RDEPENDS:${PN}-ptest += "${MLPREFIX}libpipewire ${PN}-scripts \
     ${@'dbus' if d.getVar('WP_DBUS_TESTS') == 'true' else ''} \
 "
