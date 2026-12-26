Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.272.1798307905657056362
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 09:58:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=jqFqIALy;
 spf=pass (domain: konsulko.com, ip: 209.85.216.53, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso1269807a91.1
        for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 09:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798307905; x=1798912705; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0eSohXDkPnlRuM9NTBDp+7la6TLwPJY9OE5tI1EfjPQ=;
        b=jqFqIALysVaVq7BCk2AhdIHzoviTrkocy0xS/IIOgC2aabVdUpVR37JMczmJPs8MWy
         zmcg/TRdAlXuFXly1M0Jdpl0lhyB8Gp+1y0HupyYF8+kX9nyPgWtVuixwY7FyQLk25ZE
         r28R2f8E6sZEf5rPKWX54q53b6GHKZUJj8s5o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307905; x=1798912705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0eSohXDkPnlRuM9NTBDp+7la6TLwPJY9OE5tI1EfjPQ=;
        b=gkIInGGpYwjInxw860tfyJXJjzOAlE9HRyJ4BKaWqrwfu+hopuSqpBIaPt/sFTJLbT
         abYSUTgPdhPqAP7AYGTUjHiL5Q6uirLhuxBKwCocWw6EVZuyEjGKBJogqtOsr4r/oOhe
         4hDyX9awJYYza6Y0f8DvJQpHTpyRw3BFD+JZyHZJ0QL3GxmzxUbHMaz+Ulc3t4AXn8v9
         pjNdg2LUBAhXFiXn3UBp6wSTSOARbToIic+a3DWw2j+W5qhRE2GlC2gDtj7qmb4xqQ2y
         +aGXueVY889UKihZ1aVQJhMaSLqXFNq18vt2UTHIjE2JdkpkCIYH3v7iL9XdvxRT/VvZ
         zfLA==
X-Gm-Message-State: AB4q+uF3nTsYWPflPwXj0/cWbrrwHkP1y9HrYp/EKdWMHk1qmu0SaMdd
	69ZsURwT4OseZ8K+K/t6mL27MP+pPSdII/FrY3GNpPIOg4KKq/U9q3YLDah0Psa8v5ZZDe4dtQ2
	iopO7
X-Gm-Gg: AZFdTZc1Ggp8+RMRO7GMaHQsZDjOaESNULknNZ+lKe/jleyXLap+xbhqHtq/wYq69dW
	8NFYMGAgmw2vvGDEAU0TnMgr+x3TqSBL99nTUrBbvD9HJ0fGMTqmEaw5ONH2BK11HKnI7gTkNZ9
	CPUxHRty/kA1kOYTkSpZeq3nLEoXpj6t+kZx5LAB4g/79y0JLsFEeQEY5P6SgBgfvPt3V1Hw056
	lADwRXaopeadUrpIb9R5SsKYeScc1Osak7Cs5NO40AD/wQedyFxqzYDlJL7lM8v6FrJa47m5jt5
	VkgBcLtkDGwctLiHXpo0mbaGxsyGg8hnO6Re3SuQV8lb5ScFDjzFtjdb8rVORXdUVWGdiD4HrjT
	q5lSNyKXutTU/CeOeVYhXgxV80lKQj9o/LWHJynEm7Z92hWGRtdRxM1QwfW1PW0/LVcVfFOuJhQ
	cpyEMEfc2zZoMjwmvdYScYMnS7MD7iSFt7oBGCLxd/d9jdBNGVbo2ZSefyNhXGeWUIMoc7v8XKl
	BmZ4Y4IYKj30tohWjBWnfHg9V0/DM70udzyr/ylKI/byadWFCAV3ene3VUyE9Z88oM8m7mjEp0Q
	pbea13KYRUQB3CT8B3+y3owvyGKh9svHoC+ZLadE6p5cgybui6M+pNbZoeq0wc8fHespXR7nuxM
	KzzUwsU89K8xv37RFCjIWbPsojkRDSVDDIMNW/0wbPxuV2HJPYfgkPrl0hUc=
X-Received: by 2002:a17:90b:180b:b0:3b9:7539:240c with SMTP id 98e67ed59e1d1-3bbbb7bee0bmr12283046a91.32.1798307905021;
        Sat, 26 Dec 2026 09:58:25 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:112d:7d8c:64e5:758d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987c5sm16598270b3a.6.2026.12.26.09.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:58:24 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH] libtimedate-perl: upgrade 2.35 -> 2.40
Date: Sat, 26 Dec 2026 09:57:51 -0800
Message-ID: <20261226175756.1203363-2-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226175756.1203363-1-tim.orling@konsulko.com>
References: <20261226175756.1203363-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 17:58:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253687
Content-Type: text/plain; charset="utf-8"

Security fixes (2.36, 2.37):
* GHSA-978p-9q5g-2633 / CVE-2026-123098: tz_offset(), tz2zone() and
  str2time() no longer pass an absolute path, a ".." component or a
  control character to tzset()
* GHSA-g2g8-x385-9cv3: linear-time stripping of parenthesised comments
  in str2time() and strptime(); input over 1024 characters is rejected
* GHSA-7m4f-44h5-c839: no quadratic backtracking on long whitespace
  runs or repeated month/day name prefixes
* Date::Language->new() and time2str() only load languages from the
  Date::Language:: namespace

Other notable changes:
* %Z prints IANA zone names as given; tz_offset() returns undef for a
  zone it cannot resolve instead of 0 (2.38)
* str2time() and strptime() reject years below 1000 in YYYY-MM-DD forms
  (2.39) and return undef instead of dying when Time::Local cannot
  handle the year (2.40)

The new tests need more ptest RDEPENDS: File::Temp, FindBin and
Time::HiRes, and tzdata-americas and tzdata-asia for the
Buenos_Aires, Port-au-Prince and Kolkata zones, which tzdata-core
does not ship.

Changelog:
https://metacpan.org/dist/TimeDate/changes

Tested with the libtimedate-perl ptest on qemux86-64.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../{libtimedate-perl_2.35.bb => libtimedate-perl_2.40.bb} | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)
 rename meta/recipes-extended/perl/{libtimedate-perl_2.35.bb => libtimedate-perl_2.40.bb} (83%)

diff --git a/meta/recipes-extended/perl/libtimedate-perl_2.35.bb b/meta/recipes-extended/perl/libtimedate-perl_2.40.bb
similarity index 83%
rename from meta/recipes-extended/perl/libtimedate-perl_2.35.bb
rename to meta/recipes-extended/perl/libtimedate-perl_2.40.bb
index 531b6c5310..33112f6be9 100644
--- a/meta/recipes-extended/perl/libtimedate-perl_2.35.bb
+++ b/meta/recipes-extended/perl/libtimedate-perl_2.40.bb
@@ -9,7 +9,7 @@ LICENSE = "Artistic-1.0 OR GPL-1.0-or-later"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=785dacdd4fe95b580e7b020d087ce54e"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/A/AT/ATOOMIC/TimeDate-${PV}.tar.gz"
-SRC_URI[sha256sum] = "baddd0306ae2e86e9ec28d3de5439e514643e80b3735e43bd0fbb426d73304de"
+SRC_URI[sha256sum] = "c896ea5f201836334cb426eb1dcc15c3285829f921add6c76795b8b8405eab1f"
 
 S = "${UNPACKDIR}/TimeDate-${PV}"
 
@@ -28,9 +28,14 @@ RDEPENDS:${PN}-ptest += "\
     perl-module-extutils-makemaker \
     perl-module-extutils-mm-unix \
     perl-module-file-spec \
+    perl-module-file-temp \
+    perl-module-findbin \
     perl-module-test-more \
+    perl-module-time-hires \
     perl-module-utf8 \
     perl-module-warnings \
+    tzdata-americas \
+    tzdata-asia \
     tzdata-core \
 "
 
-- 
2.47.3

