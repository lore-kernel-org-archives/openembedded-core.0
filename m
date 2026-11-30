Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.23523.1796001251216333690
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 17:14:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=DRhB2CgV;
 spf=pass (domain: konsulko.com, ip: 209.85.216.48, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso4727137a91.3
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 17:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796001250; x=1796606050; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fv1W4P+xRWOoB0l4m0liiKJK4JJQmQXkNX+nvjINPtY=;
        b=DRhB2CgVZjRsqUv8Uw0B2+/+uV4FUqbLhHBnqnR9NTkT8GB2EzLguZ3GsA6Uos8mab
         JIbZ5Rim/3MEvh3A6J9i6fjaBDtSZKHvV8PfVloedD7oYWKm5KGXD15KRofvGVHSA/4z
         cIyaefI1pOsrRhsR4DbPxqIiM0Ad0PiQbuxVI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001250; x=1796606050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fv1W4P+xRWOoB0l4m0liiKJK4JJQmQXkNX+nvjINPtY=;
        b=1OsfvBgycXgAx+Ec/XFKYHrGs5mw6um1hl0l+C9iSq0xmbME6RhEPjczAyYxtDUMeE
         SHA6uliKCQpUye672dcix/Vt/gaIj/7wgXknMjVkXVB154PXspc95E69Jju9/q4u4WMy
         tfiu6DMlAOESaaJG2SLd/9RTIgGJ5q13aSeqS6vreyVgyue5rbUMGZRMDxNXbA4Ol7nN
         e0nyPXU/VvVSr63o6L7jVShQHLsNnBwvWFV3+VBUF6LdddMGgAwu9opUPIZ7DdS/U286
         R7LCPT+s7V1cVJ2zn8mZOex3NUqSiGSOt5erGlM/pfIzWobBUnUXlpJ5quaW2FboX7no
         z12g==
X-Gm-Message-State: APuU4Z+V2OVGi+kyjJFYE7NeWG8MzcMZOC6p1yBmZX48Z4V+Zn+jnwK1
	NizZX/3BgPZPn0RkV4ylMH0GF8qOERvgjRVKkhrjAZfIe0OxIy3oGcM+ScH42A5b//MKvad0WB9
	zKGtzupw=
X-Gm-Gg: AZFdTZfh98UdPH4BE7p3UhH80ZIvwupzTqu9gxDG0Yw0ciGkeIgerDRRR5v57ZG0X2Y
	wxdHfuDkjJEV0h/AIw3ZVMZW9H0NFtIWnjPdlRAz5CA49Uve3CHM6hJ+cLdhpJIi3c6Iv073RUy
	WxxJFb6/nJbhkmtEjarONWgA38bd5gsdXjOKTJZorcGDo4gyfhj4ENRA/Y3LBtQdH7+mVTPpNq1
	8VDDQlcpFUkOHhsnllYnj7RFlyhreB+pHrIVnMVVeXBQWy5J+j4n2g+b5TTQc00pnkbURToe3y5
	U+65SfMxinXN/bbl6/lZsgzLeC2tl0Xv6NCq3qVo1RUcV1zrNmzYqXgqcT4GY/Ud3nIwFT3lZLj
	KvoJIqAVIqQ98L9GwIEMt0qGKeb13d3rgFovL2fcW7xO71qNzgq52nKm3fm5upPMJLjvrNL5rb9
	DUVB40seqI5Cfhdt5POTTYCRZQqS0anX8BwqEUtGMr0RGf5tjFJWkcJ07Uldyitk5T6mo/wLtTY
	Yo7ytQjkjl5apMuIp4zvyQdr2mThp9wIZB0L66dSwxqY+aBqtmLJasNq85OTAubm3TlIApYRAAy
	7WUIGILfvRsJ1H1Uy4rcg3sDMVJXhsop3Pjz3naYMCIaLYkvpa6uBUxaQSw6oR49/X5Ul9Dhq8L
	7CrzQF3EC5LKKMXi4Xyp1NzNavLpMutWg5PiDvebyzmga0SVNLjPn4AB8WGODxp1H6g==
X-Received: by 2002:a17:90a:e70c:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b41c7c238fmr30389154a91.1.1796001250446;
        Sun, 29 Nov 2026 17:14:10 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb2076sm50517296a91.2.2026.11.29.17.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:14:10 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 2/5] classes/package: add perl-generators-native to PACKAGE_DEPENDS
Date: Sun, 29 Nov 2026 17:13:58 -0800
Message-ID: <20261130011401.68860-3-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130011401.68860-1-tim.orling@konsulko.com>
References: <20261130011401.68860-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 01:14:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251563
Content-Type: text/plain; charset="utf-8"

Let rpmdeps in do_package find the perl generators, so FILERPROVIDES in
pkgdata record perl(Module::Name) again, as before rpm 4.20. Groundwork
for checking Perl runtime dependencies against pkgdata.

Tested with libtry-tiny-perl on qemux86-64 with package_rpm: pkgdata has
FILERPROVIDES perl(Try::Tiny) and no perl() FILERDEPENDS or rpm Requires
were added.

[YOCTO #13376]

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
2.56.1

