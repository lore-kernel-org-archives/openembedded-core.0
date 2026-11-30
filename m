Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36279.1796056185382240717
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:29:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=k4qZe+Ks;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso9947685eec.0
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 08:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056185; x=1796660985; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uPsjdAQ6ecUCFMGUFVvQtclStlvDjoWMEsgGAXH5NJE=;
        b=k4qZe+KsH2zHB7ljxPdeEaAH53YarY3AAofAvBOltFdKj2eWO+RziwKn9M7riqygkI
         3D3cEMOY28GQONKdsjOUu5a+3+ysziMa1UpDUZU+/v8kWkcJ958UREYP6ytt0gl+p1aS
         cwnzRxvRLyHVpmEP6ghTf03DXeGiMzIuC8FCbvlkAa/L8ql2L/H1TvqE+4nJMqoyWEzS
         HViDa7IeAK9baavhkXmn+0O3g4UqovnTiYEHMnBXn0pfhciCIjTj9msoAax1TBFChu4z
         FLtAyLZirs4wYInjJpZtbpVXBj4MpYvjXPv9inqte26Yko6OcSQ5NGCcBWdpSl6/s3ka
         sgrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056185; x=1796660985;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPsjdAQ6ecUCFMGUFVvQtclStlvDjoWMEsgGAXH5NJE=;
        b=IcYyc7CBou0UdjB/LzewX4EjP6fpio15UacEfyk5aavR1s2yEttmGOTT9GogHMyN16
         vwbu3R2ihlOMjP3aGa06sOu12C8rGi2lTeX1MuBSmNiW1DBUBKabUyQzQpxGJQsSsj6q
         +ZCWfyl4+MbSlqrdpR/7bstb5GLlZia4wB5v52GoAexmCHFFUfgEvLMzJdmmAbZKB80v
         Yftai2fqxb9CiCvLGtr8e/+6W3RxvRqWvyKc5l10XXGydHWgbQDjjl3cEB5DNUQn20ag
         ZpbIqwAnIT0b3mmlThyUDqPuTquSCejOyglLjR3KirALu7pO7MJMWeampLXAbpxyW/ub
         pkrg==
X-Gm-Message-State: APuU4Z+ceoXdbNaevIJNSokhrSRl7n8GxERW0nVudFb59kr1Z0LHD7tp
	YUCgRzUKMQwiVccANOK26kxuJQW3gEL3pQYHHkzIUA54oLDRPENsigmqHW4xKVHR
X-Gm-Gg: AZFdTZfAix3n5ve4AvP0S8EFPOXqLaDwld+QvehlDdY7EikARpq1Zwvs+wyhr2GsFV4
	4m2p0YTMh4duoRu2duztQ00bJbFrI4H9qGUTiT+EnKdmA0vLjSY54DYKgI0KqrPXSSRqevz6bVI
	xQZJddX7tfi4lX1Kz4Zwoc2jISqk9DVaTP2Z3PNu0PmYu/iyiBUM/HF8w/qh62r3do0lX7uRnCo
	DZtjjqzJZeAv+UARm6UsEG7uXkPKgBUisne9mU5ggVdt9VnqoAIe23Qn83nk8KzsEM8vytPr3JB
	ZuNIgpteZzaYRrquIPiq0VYHdYWCiAgmDUlr3HeNw8H9W23Ht54sJHMTSx3rf1T09QxZ3fz9gan
	B7HAzujduXJdZzqK8yVsUXcwBgSx+cI50ZBOxyDYLYiSwmO7IWLz6cgRhC8a37yc8CT+pI3HVU3
	jMt1IvCrg02g3H02eOySYffS3MFtVmyJZP7EA5jEJe0Ibe5ztt0+EMWGtxBVzURpCxZ1ubOsoyF
	rMMvYIli6qyHCeqt7axUIJwyZFSe6xz59BcjzVIgG+cpL1jTYsg9EuK60TR4Ok2t3FxDXhzfB52
	Ci1X8wT9unY4AlZ4Yz43ewO9SPp9uT44/zyiZV526jV9O19JIRj8AqO3cLb6ATl7uldoE/zecAm
	vvrb6rbeVuatBGKfb6VOwbLMYnJLhXCqjV37cFtVJa/RE0quNmmRcKEdt9pYjdTpFwJs9K0cnrV
	ga2gAj/Ovxpsa1jsnvGYcEj6MfIUniHNjPIHQkV4MDF2o281rDu/bNMpmGYLAJDXaQkmzEONiZe
	J/O2m5d8Ieqe2Rf8yD6WGCbhu/PxtIj35A8E/PH0+KUBsrMiYdLGj9B8MgpwNrX3DniQKFQtUtN
	3XRh
X-Received: by 2002:a05:7300:2301:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-3856c0c9403mr48816568eec.1.1796056184551;
        Mon, 30 Nov 2026 08:29:44 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm108207264eec.14.2026.11.30.08.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:29:44 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [PATCH v2] gettext: Use shared libunistring on musl
Date: Mon, 30 Nov 2026 08:29:41 -0800
Message-ID: <20261130162941.1627957-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 16:29:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251629
Content-Type: text/plain; charset="utf-8"

libgettextpo is built with -DOMIT_SETLOCALE_LOCK=1 and relies on a
dependency library to provide gl_get_setlocale_null_lock: GNU libintl or
a shared libunistring. On musl there is no GNU libintl, and the bundled
libunistring copy does not export it, so libgettextpo.so was left with an
undefined symbol.

Instead of patching gettext to define its own copy of the lock, which
upstream considers a configuration problem
(https://savannah.gnu.org/bugs/?62659), link against the shared
libunistring on musl, which exports the lock.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
v2: Drop comment about dropping a patch

 meta/recipes-core/gettext/gettext_1.0.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta/recipes-core/gettext/gettext_1.0.bb b/meta/recipes-core/gettext/gettext_1.0.bb
index 8a93ce1b49..4bfcee20ee 100644
--- a/meta/recipes-core/gettext/gettext_1.0.bb
+++ b/meta/recipes-core/gettext/gettext_1.0.bb
@@ -61,6 +61,8 @@ EXTRA_OECONF:append:libc-musl = "\
 PACKAGECONFIG ??= "glib libxml ${@bb.utils.filter('DISTRO_FEATURES', 'selinux', d)}"
 PACKAGECONFIG:class-native = ""
 PACKAGECONFIG:class-nativesdk = ""
+# musl has no GNU libintl, so libgettextpo needs gl_get_setlocale_null_lock from shared libunistring
+PACKAGECONFIG:append:libc-musl = " libunistring"

 PACKAGECONFIG[glib] = "--without-included-glib,--with-included-glib,glib-2.0"
 PACKAGECONFIG[libxml] = "--without-included-libxml,--with-included-libxml,libxml2"
