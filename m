Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28277.1798455335699193008
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 02:55:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=UFITohnZ;
 spf=pass (domain: smile.fr, ip: 209.85.128.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so48419345e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 02:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1798455334; x=1799060134; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CeD4OOQVbJju/1fkpuPQZdlFg0knfTnWGD0lDq1hYlc=;
        b=UFITohnZdzU2g2NS5eMeiuNv0G4vOgr9VNGYHtq8PEybZZZ+qqiWdloB17uhZ4y/zK
         5INMZvmCwGzK/EAdszO9h/tKRo6H0aspPlRjMzjK2z1piQom7KB0ud+Xowd1U/+UlGP1
         5qP6fRZ0KE2mScwFUIOCpjLxL/ZlHh++Flstugbna1cUKgG0RQBF2kX+zWkAZZR9kLhS
         fhB5aqlasgyBuzmP217u++CR+LOv+SXJnitfHATPUAR3nB0P2ByStL2n+8YMrZpziKWy
         nYOkws5iTSx5we1a1x2z9nBWF7gVdNPWemNw2OctTgXK+kXVnjLsJLIen7bScKIdumCB
         7Stg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455334; x=1799060134;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CeD4OOQVbJju/1fkpuPQZdlFg0knfTnWGD0lDq1hYlc=;
        b=VNkoPCUNl9rU2xG60PWOsEfm1N01waADOW5jtEssGV7fv2BVqHUWIVGrHux0Gvw8HG
         +ViuxmamDZksdzJyz2rGqKrpc9QEW0fZDDlHqfK85WRhscHAX8fHEx0DFaWJhYdHcFQW
         uAiVZW67VYgiSkf2ccMxKTy78HFKBRvJ/OCsNwkZ9NJy4tRY0UOvgH7MF/h1AsEiOmEo
         qKDEfe10wmVRV1Xr/uh3w83PMMWJlqYdDHF1Vi1eTFV1teeeQh6BLDTv7TvQaKFMdwV4
         kd6pNoP+A0iWAoXnfL83aT1334YK8xCoAaRG1XLbU8XYCo1lVNZm+Wvbk6BSBFO4/P32
         biPg==
X-Forwarded-Encrypted: i=1; AL+hErG7Y9HOGEK5VXDmWtyC52ZRMu7ABoCDGI8GyN4Db/Pj8mQtr/WIVohIAJZUvv//uqwqKTLOE+0c2BMzW43AAE99JQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uG9bv/iJGT1EhoKT1O2dNtLR4ntSnIjocu6s8WRmn1f8rBOLGN0
	boSKFN3Q7rUTJrLXAOdomRo6QFRwtgVBXPfiio+KukKd/u4qDccY40OC2coJ4qV1GKk=
X-Gm-Gg: AZFdTZd11WSlpv6bUaJy6SZ8JYIzK8QiuHPvNsFkVionS/cnT+OwNnUaJ8x3uoG1eUS
	yDMZT5RPt4nabf8WaiH1b0DtPz50Q5xYobFsZUqVw8ibK6uwWq07ajO5qqWKD/EUa0HhTvlRDf8
	dxxLJ7XprhDlDMUGcyYMjlUupYGXJpahIaFPTX/PCdvlB8bB7EwiyJImJDmxl8h/8mOaACBQ078
	FH7ucHsFxn43OoJXBUzCIp7rxJEnamKX6yinhb0pbY9F9lC9NnYTdlXS7HEh4BybeaU3eZ3yViV
	JKbujdH25gV663N5JlLHBaHtXEgIiFclGAYv7V876AW8LC/DkyE4u61v5U4lCxDMiH3Om0aYXXO
	YkBpjSkCpVC7bPcP/UDTpNak8Hrdo1LFLF/ihUYoN05KPMejAoFTT75d3S1wZHNb+TQpyojXgKZ
	3bIGiosLX4A8n5Qu8/zN79dUFwmkKYFOA8x9/dp4zzYh142NzyA3dIod3yOGDVgh2SgodVjDjIg
	RMwpQECIwCzzqELJF3djc2By1PGDIfgcoHxjUTgsxU5wCIadUI44SgX95SLti4O3IVsJ+EogblX
	BEL0eNGaZ2k5UzC05WsXR3dEL9oxqkE2Yd5jJYMYcubrOFfl6jtrFmjf6eOMlPQr4fGYOLJgqj9
	2yvLtO+rbqhP6iJnrBGFCOW9XoD8KnoBkgm3Fcg==
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id 5b1f17b1804b1-4bdcf891592mr335246155e9.8.1798455333992;
        Mon, 28 Dec 2026 02:55:33 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm457352565e9.0.2026.12.28.02.55.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:55:33 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 28 Dec 2026 11:55:32 +0100
Message-Id: <DNWB7I1Z9PBZ.18EAW76JKA5J8@smile.fr>
Subject: Re: [OE-core][blacksail][PATCH 2/3] expat: fix CVE-2026-115506
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261124181229.1704425-1-dkelaiya@cisco.com>
 <20261124181229.1704425-2-dkelaiya@cisco.com>
In-Reply-To: <20261124181229.1704425-2-dkelaiya@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 10:55:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253757

On Tue Nov 24, 2026 at 7:12 PM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHIP=
S PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Backport early entity-expansion accounting [1], identified by [2], to
> Expat 2.8.5. Compute expanded entity sizes before replacement-text
> processing so amplification attacks are rejected earlier.
>
> Include the shared XML_Char helper and comparison changes [5-8],
> including their unsigned-short corrections and regression tests.
> Expat 2.8.5 already provides bounded hash lookups and internal testing
> visibility, so those Wrynose prerequisites are not needed here.
>
> Include the CDATA, comment and processing-instruction correction [3]
> required by upstream for backports [2], plus entity-scanning tests [4].
> Retain the source's int entity lengths and the preceding parser-reset
> fix.

Hello,

> Correct an upstream accounting gap in UTF-16 builds by converting the
> projected XML_Char count to bytes with an overflow check. Add
> regressions for default-limit early rejection and conversion overflow
> with UTF-8 and UTF-16 input, preserving narrow-build behavior below the
> threshold.

This patch is already merged in blacksail[0], but I missed an issue
during the review: this last part is new code that does not exist
upstream and I should not have accepted it. We will now have to fix it.

Details below.

Note: this is the same problem as in your CVE-2026-117610 test[1] and your
perl patch[2]: Please review your patches under this specific criteria.

> Refreshed for Blacksail 5b458838c126051c884c8cb5225c7265d1483ea6.
> Source patches apply without fuzz. Builds and runtime tests were
> not rerun.
>
> [1] https://github.com/libexpat/libexpat/commit/c30145b28632b31f805d57f98=
38ba36b8db99367
> [2] https://www.openwall.com/lists/oss-security/2026/11/02/6
> [3] https://github.com/libexpat/libexpat/commit/b665010ec7adb64933269df97=
0a71e581f0d92d5
> [4] https://github.com/libexpat/libexpat/commit/512af15da9dfdf7675a11af59=
5f773c139daa7cc
> [5] https://github.com/libexpat/libexpat/commit/ed8c49ea053085637517347b8=
675f92bda229b6f
> [6] https://github.com/libexpat/libexpat/commit/b109672486e11e12b4eae11e6=
077a41dbdf93e9b
> [7] https://github.com/libexpat/libexpat/commit/88fa70b30ae6115d80517c471=
0e4e63ef06e9c88
> [8] https://github.com/libexpat/libexpat/commit/a824e920f3d3d77930d7897c8=
0b6925a6733aebc
>
> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> ---
>  .../expat/CVE-2026-115506-dependent_p1.patch  | 296 +++++++
>  .../expat/CVE-2026-115506-dependent_p2.patch  |  63 ++
>  .../expat/CVE-2026-115506-dependent_p3.patch  |  97 ++
>  .../expat/CVE-2026-115506-dependent_p4.patch  | 240 +++++
>  .../expat/expat/CVE-2026-115506_p1.patch      | 815 +++++++++++++++++
>  .../expat/expat/CVE-2026-115506_p2.patch      | 255 ++++++
>  .../expat/expat/CVE-2026-115506_p3.patch      | 833 ++++++++++++++++++
>  meta/recipes-core/expat/expat_2.8.5.bb        |   7 +
>  8 files changed, 2606 insertions(+)
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506-depende=
nt_p1.patch
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506-depende=
nt_p2.patch
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506-depende=
nt_p3.patch
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506-depende=
nt_p4.patch
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506_p1.patc=
h
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506_p2.patc=
h
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506_p3.patc=
h
>
> diff --git a/meta/recipes-core/expat/expat/CVE-2026-115506_p1.patch b/met=
a/recipes-core/expat/expat/CVE-2026-115506_p1.patch
> new file mode 100644
> index 00000000000..88867b28847
> --- /dev/null
> +++ b/meta/recipes-core/expat/expat/CVE-2026-115506_p1.patch
> @@ -0,0 +1,815 @@
> +From c30145b28632b31f805d57f9838ba36b8db99367 Mon Sep 17 00:00:00 2001
> +From: Sebastian Pipping <sebastian@pipping.org>
> +Date: Fri, 23 Oct 2026 15:42:21 +0200
> +Subject: [PATCH] Merge pull request #1433 from shani-any/issue3
> +MIME-Version: 1.0
> +Content-Type: text/plain; charset=3DUTF-8
> +Content-Transfer-Encoding: 8bit
> +
> +[CVE-2026-115506] Precompute entity expanded sizes to detect amplificati=
on attacks early
> +
> +CVE: CVE-2026-115506
> +Upstream-Status: Backport [https://github.com/libexpat/libexpat/commit/c=
30145b28632b31f805d57f9838ba36b8db99367]
> +
> +Backport Changes:
> +- Use %d for the expanded-size diagnostic's retained int textLen.
> +  Cast textLen to size_t in the scan-completion comparison.
> +- Correct upstream's UTF-16 preflight by converting the projected
> +  XML_Char count to bytes. Reject counts above the XmlBigCount limit
> +  divided by sizeof(XML_Char) before multiplying.
> +- Clarify that the scanner accumulates internal character units.

For the second one, upstream has "expanded-byte accumulator" in the
scanEntityText() comment.

> +
> +Co-authored-by: Shani Yosef <shani.yosef@echo.ai>
> +Co-authored-by: Berkay Eren =C3=9Cr=C3=BCn <berkay.ueruen@siemens.com>
> +Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> +---
> + lib/xmlparse.c | 513 ++++++++++++++++++++++++++++++++++++++++++++-----
> + 1 file changed, 470 insertions(+), 43 deletions(-)
> +
> +diff --git a/lib/xmlparse.c b/lib/xmlparse.c
> +index 767837d486b6..d67a458f2808 100644
> +--- a/lib/xmlparse.c
> ++++ b/lib/xmlparse.c
> +@@ -6486,6 +6807,42 @@ processEntity(XML_Parser parser, ENTITY *entity, =
bool betweenDecl,
> +     /* LCOV_EXCL_STOP */
> +   }
> +=20
> ++#if XML_GE =3D=3D 1
> ++  // Compute entity size assuming immediate access
> ++  if (entity->textLen > 0 && entity->expandedSize =3D=3D 0) {
> ++    HASH_TABLE *const table
> ++#  ifdef XML_DTD
> ++        =3D entity->is_param ? &parser->m_dtd->paramEntities
> ++                           : &parser->m_dtd->generalEntities;
> ++#  else
> ++        =3D &parser->m_dtd->generalEntities;
> ++#  endif
> ++    const enum XML_Error result
> ++        =3D resolveEntityClosureExpandedSize(parser, table, entity);
> ++    if (result !=3D XML_ERROR_NONE)
> ++      return result;
> ++  }
> ++
> ++  /* Reject an amplification attack before acquiring openEntity, so a r=
ejected
> ++     entity leaks nothing and leaves entity state untouched. */
> ++  if (entity->expandedSize > 0) {
> ++    const XML_Parser rootParser =3D getRootParserOf(parser, NULL);
> ++    /* Overflow of expandedSize aborts parsing during resolution
> ++       (on first expansion), so the stored value here is always exact. =
*/
> ++    if (entity->expandedSize > (XmlBigCount)(-1) / sizeof(XML_Char)) {
> ++      accountingOnAbort(rootParser, (XmlBigCount)(-1), __LINE__);
> ++      return XML_ERROR_AMPLIFICATION_LIMIT_BREACH;
> ++    }
> ++    const XmlBigCount expandedBytes
> ++        =3D entity->expandedSize * sizeof(XML_Char);

This is new code. Upstream only has:
    const XmlBigCount expandedBytes =3D entity->expandedSize;
libexpat master still does not have your change. It also has no effect in
OE-Core, where expat is built with the default 1-byte XML_Char.

> ++    if (accountingCurrentAmplificationTolerated(rootParser, expandedByt=
es)
> ++        !=3D XML_TRUE) {
> ++      accountingOnAbort(rootParser, expandedBytes, __LINE__);
> ++      return XML_ERROR_AMPLIFICATION_LIMIT_BREACH;
> ++    }
> ++  }
> ++#endif /* XML_GE =3D=3D 1 */
> ++
> +   if (*freeEntityList) {
> +     openEntity =3D *freeEntityList;
> +     *freeEntityList =3D openEntity->next;
> diff --git a/meta/recipes-core/expat/expat/CVE-2026-115506_p3.patch b/met=
a/recipes-core/expat/expat/CVE-2026-115506_p3.patch
> new file mode 100644
> index 00000000000..638a8366e51
> --- /dev/null
> +++ b/meta/recipes-core/expat/expat/CVE-2026-115506_p3.patch
> @@ -0,0 +1,833 @@
> +From 512af15da9dfdf7675a11af595f773c139daa7cc Mon Sep 17 00:00:00 2001
> +From: Sebastian Pipping <sebastian@pipping.org>
> +Date: Tue, 27 Oct 2026 12:40:39 +0100
> +Subject: [PATCH] Merge pull request #1442 from
> + libexpat/entity-scanning-cdata-testing
> +
> +tests: Increase coverage of entity text scanning (follow-up to #1439)
> +
> +CVE: CVE-2026-115506
> +Upstream-Status: Backport [https://github.com/libexpat/libexpat/commit/5=
12af15da9dfdf7675a11af595f773c139daa7cc]
> +
> +Backport Changes:
> +- Retain Expat 2.8.5's int textLen and processed fields when moving
> +  ENTITY into entities.h.
> +- State the projected cost's XML_Char units in the extracted ENTITY
> +  comment; runtime accounting uses bytes.

This changes the upstream comment in lib/entities.h.

> +- Add default-limit and conversion-overflow regressions with UTF-8
> +  and UTF-16 input. Check early rejection in UTF-16 builds and retain
> +  narrow-build behavior below the activation threshold.
> +
> +Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> +---
> + CMakeLists.txt         |   1 +
> + lib/Makefile.am        |   1 +
> + lib/entities.h         |  99 +++++++++++++++++
> + lib/internal.h         |   2 +
> + lib/xmlparse.c         |  52 +--------
> + tests/Makefile.am      |   2 +
> + tests/acc_tests.c      | 158 ++++++++++++++++++++++++++
> + tests/common.c         |  12 ++
> + tests/common.h         |   2 +
> + tests/entities_tests.c | 246 +++++++++++++++++++++++++++++++++++++++++
> + tests/entities_tests.h |  41 +++++++
> + tests/runtests.c       |   2 +
> + 12 files changed, 570 insertions(+), 48 deletions(-)
> +
> +diff --git a/tests/acc_tests.c b/tests/acc_tests.c
> +index d9f58a490bec..b72fa5161a63 100644
> +--- a/tests/acc_tests.c
> ++++ b/tests/acc_tests.c
> +@@ -45,8 +45,11 @@
> +=20
> + #include "expat_config.h"
> +=20
> ++#include <float.h>
> ++#include <limits.h>
> + #include <math.h> /* NAN, INFINITY */
> + #include <stdio.h>
> ++#include <stdlib.h>
> + #include <string.h>
> +=20
> + #include "expat.h"

These 3 new includes are only needed by the new tests below.

> +@@ -470,6 +473,159 @@ START_TEST(test_amplification_reset_neutrality) {
> + }
> + END_TEST
> ...
> ++START_TEST(test_entity_preflight_default_bytes) {
> ...
> ++START_TEST(test_entity_preflight_byte_overflow) {
> ...

These two tests and their helpers do not exist upstream.

> ++
> + #endif // XML_GE =3D=3D 1
> +=20
> + void
> +@@ -485,6 +641,8 @@ make_accounting_test_case(Suite *s) {
> +   tcase_add_test__ifdef_xml_dtd(tc_accounting,
> +                                 test_amplification_isolated_external_pa=
rser);
> +   tcase_add_test(tc_accounting, test_amplification_reset_neutrality);
> ++  tcase_add_test(tc_accounting, test_entity_preflight_default_bytes);
> ++  tcase_add_test(tc_accounting, test_entity_preflight_byte_overflow);
   ^ Same here

> + #else
> +   UNUSED_P(s);
> + #endif /* XML_GE =3D=3D 1 */

Can you please:
* send a patch for blacksail that reverts all of the above to the upstream
  code. The int/size_t adaptations to 2.8.5 are fine, please keep them.
* send a v2 of the wrynose series[3] without the equivalent code and its te=
st
  (test_amplification_preflight_character_width). Patch 2/2
  (CVE-2026-124317) may need a rebase.

If you think this is a real bug in UTF-16 builds, please submit the fix to
libexpat. Once it is merged there, we can look at a backport.

[0]: https://git.openembedded.org/openembedded-core/commit/?id=3D071a840acf=
cd0a9af5db71c595025b9c282e4f23
[1]: https://lore.kernel.org/all/DNG3AUDONZXW.7117O7QWM7A0@smile.fr/
[2]: https://lore.kernel.org/all/DNQM18GIU73P.1LLM48ZG2QB45@smile.fr/
[3]: https://patchwork.yoctoproject.org/project/oe-core/list/?series=3D5388=
7
--=20
Yoann Congal
Smile ECS
