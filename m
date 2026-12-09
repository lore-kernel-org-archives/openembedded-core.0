Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8376.1796855568036027258
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=bigZIk2+;
 spf=pass (domain: smile.fr, ip: 209.85.128.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso14511525e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855566; x=1797460366; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8+qN6Hb8HP1VY2lNi2UjXHZV5WirapPJQzrNwRMkhF8=;
        b=bigZIk2+d5sqGbQJFNX1Z6J9UDqvdFKaOMWEvo9NpLf70dA7+D5Pga7PvOnFa3EDE7
         /nnUkVP7QLFry49AZwvpfe5HxKHaKdywyC/mYHKMx3hG7NzxEWAw+DlIQutmvn9MHa/J
         Nx2w6g4aV6qclPmlza5PIWdUtxqN/FJ+UZDSWLb9ay2ZzA2L70FvOn0dnNtbvCSck06B
         wvudGhTeCm8Q769iyyBx/q5k/l5nsH1znqcAF52q91zdgs4zDBS1xL5KbbzAEKlaquhf
         SwCC+w5eeNyag8E2OGFyj50k14B0ZDqxRhPiUtmzSVKqU3Tq4O0aMMXLwFBnklQEUX5C
         XSFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855566; x=1797460366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8+qN6Hb8HP1VY2lNi2UjXHZV5WirapPJQzrNwRMkhF8=;
        b=JKlfNKbW7IAfvfuYKch4KIWNfmh1xZHvy8VYWFE76b+hLWH07OOEaGBLMj+uvop8aa
         B3L4uDB4EcrrcB7arqPRAyYr6TN836GW+CjMopiG5r7cJpTsL+XYhkDsfLCII1RMjiVW
         9EBj5XmrEzSXOlRBC1g4rnaTihCXgH8LOZ/s70dI5UxLyi0q2rMdhS9ST7XfZkD8HTuw
         k9OviVxVJXigy5DRG5IECZAn5bRWFMhJ+IzPSaf9YYP2pyZZREnSeG7409IiORDAj7OT
         2sJfx8f1gUmstXmCeTE/vgreDNKWOHHU/ZB4C0qKLpCtQPD0okVqWaZZEm4NB4C7G44v
         DZZA==
X-Gm-Message-State: APuU4Z8mBs+lBd3bjHIY3KA9/48AnbhhgT9KiYRKMRL0iNOeC0Mx73CH
	HDGygReSRwKkl5B2pe/xDkq8nzKGay316R4TbbTAbA/A6Na72jHM2fJth3nGBlHLjQ7cHb6b+Pd
	PbBWQ7ag=
X-Gm-Gg: AZFdTZdmXsQP2cFAYpyXtfU4wr6otYWKeFtl+CCogwD9j7iXiBCWLHO3PGKyQ18gvJV
	NGUL7Uy1OG/HT53qvMWhVpYFz2PK5+Uo27U0Xq00RDkpIns273wivfZTVdxInHvIP30S46XCAiv
	3zXrxH6hadux/QMEHwHzqhaCwC5uqmpbwFzOwDxcnLs/aCgcOGbynzankpyhZLw4rm1JCOLO1eO
	0kLPhY+OWVfDjl+it5Claio/kiyWLnyJsaB/jhtSQ1rn1cvZo4Pvnd/B8ZKa7I/FF1yJ5YITNw2
	Cqjg57zbMyQjYBR4BaxvSqke2AO2Ukodyuj1DIsY/oDIpQpLOu6wFPOxm8keCey4KAg05vKl7UD
	LIn4D+HoYyBjGvIHguKAm84yOgwrFHwD5P8WOtrqFEHgb4g9qfG4XIZwgeZgJAU3V/4FDyguXxn
	wRckyxA7HznQCD5GdLR727TQSDX8rsdVVNRVQqYqdURGRUm8k24mNmIdiw5d0iV07DMpgiVLXut
	Tyc1Stx57h0LWdfAbmN747cSKe0TrL0p+lHc2pwnmqoFx3yZzKm1ps5q041BVw5zxeWRwtl/0Fw
	n9WbVchgAcmNnvLhS31nniGDlsi02D4pJpTv2GRWaWSr3jwleap/+/JGW2SUU9YUz0QGm2+YdmI
	138oZzR0g8+MmFns4iq2aLEsN4U5o
X-Received: by 2002:a05:600c:6d56:b0:4bb:c483:ecaf with SMTP id 5b1f17b1804b1-4bc0ecc7b1emr52832005e9.4.1796855566521;
        Wed, 09 Dec 2026 14:32:46 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.46
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:46 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 17/76] libarchive: set status for CVE-2026-4111
Date: Wed,  9 Dec 2026 23:31:18 +0100
Message-ID: <63415a97e644176f0bd3d0af289f117db167fce2.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252423
Content-Type: text/plain; charset="utf-8"

From: Sai Sireesha T <saisireesha.t@windriver.com>

CVE-2026-4111 describes an infinite loop in the RAR5 decompressor
(archive_read_support_format_rar5.c) caused by missing block_length
validation in parse_filter().

The fix first shipped in libarchive 3.8.6 (PR #2877). NVD has no
CPE/version data for this CVE (Red Hat CNA filed it without version
ranges), so sbom-cve-check reports it as unpatched on 3.8.9. Adding
CVE_STATUS to record the fixed version.

Both the fix and its test are present in the 3.8.9 tarball we build from:
- archive_read_support_format_rar5.c (bounds check in parse_filter)
- test/test_read_format_rar5_loop_bug.c

References:
https: //nvd.nist.gov/vuln/detail/CVE-2026-4111
https: //github.com/libarchive/libarchive/releases/tag/v3.8.6
https: //github.com/libarchive/libarchive/pull/2877
https: //github.com/libarchive/libarchive/commit/7273d04803a1e5a482f26d8d0fbaf2b204a72168
https: //github.com/libarchive/libarchive/commit/ef53e2023d75a205cf7cbddb5d01c4cc592e9ce4
Signed-off-by: Sai Sireesha T <saisireesha.t@windriver.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-extended/libarchive/libarchive_3.8.9.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-extended/libarchive/libarchive_3.8.9.bb b/meta/recipes-extended/libarchive/libarchive_3.8.9.bb
index 2eefa285326..b38f76bc8ec 100644
--- a/meta/recipes-extended/libarchive/libarchive_3.8.9.bb
+++ b/meta/recipes-extended/libarchive/libarchive_3.8.9.bb
@@ -95,6 +95,7 @@ do_install_ptest() {
 
 RDEPENDS:${PN}-ptest += "bsdtar bsdcpio"
 
+CVE_STATUS[CVE-2026-4111] = "fixed-version: fixed since 3.8.6"
 CVE_STATUS[CVE-2026-4424] = "fixed-version: fixed since 3.8.7"
 CVE_STATUS[CVE-2026-4426] = "fixed-version: fixed since 3.8.7"
 CVE_STATUS[CVE-2026-5121] = "fixed-version: fixed since 3.8.7"
