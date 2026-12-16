Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.17])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5499.1797404693054546771
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 23:04:53 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=tAuIX+z/;
 spf=pass (domain: est.tech, ip: 40.107.162.17, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DQCJq0brGZ87LedHjtLUMz/ALVnZDX4BjCA5gvv87tThEpjVdNknGJfPQKKVK/03mme6/9ln7ngS70qUIPuEwuWYtRy06Jht53NO2BW9D57tejkK/vvSZfoXgHf76iiOw4LKhw8QgVu6ne/cAmPWCdUUTEhVpNTSCAnfxSBzcJRYGknZmtbY2NX9ruSeU/qXXcWsr6UujXPgX/RhqArfKgatSBK02jk2KC7IYlWBLURlreKk7QWCxy+ctk0R6sicn/eLcrO1/9FozugVHDIiCZnF+J2xjDVeRf+Cc9FjpzysyysZmaYDkUW2JOOjsZeu94g0r9PRF+VsaAp52I3ajQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gz0QpM6Fj0TFEY7WOvVPGp5+tkewcbqjtcJGWuXFfhQ=;
 b=lGc828Jv3ghZwwzGIeUpMQZKHWj4wSzpO6wp0Y0qWIeD9NNJzfeeZSE27BR1nQDiHzEvygedDs9JioZULD5PIxblt7RQwwZ1ypjq0Nxesn/rqEofKl9CMofe2Q6Z2Yx914CSTKr1fUmtjnT/fXxRV6CKeDNtPVFBqVFMrfesQPjOXpnwO7VftD54FqBs1GbznRB/pChQLPrwXr+E6HlQZ89eW3aujHpTOFZrAsy+JfseSpZGAE4Pq8cuAqQL4FvcEg7sGYauoBr+Mvw1gUQbaT7Cn0gaO+mwMXI4zdWPJdSzwMINWAz1PjS45XQIy/+UmZJwCNc35PWuIRT5D8unQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gz0QpM6Fj0TFEY7WOvVPGp5+tkewcbqjtcJGWuXFfhQ=;
 b=tAuIX+z/noYsdyEXd0NwlQOesbswFs5/ikempJMgseofDf9Gk0mP/gt2F2X/iNV7H6KxLJCtKmoJc3Ds5R6j+v2WsZjGVpjlEOGwsG+QwfNAvCdAdl3sgyHRi2eUxd9HI5yN1drVTFyo5w9uNAgx4WN1bGTgHWDFbIGDoK6gL+s2iSTSzMsoYorvY9z0X27XeuapYmMsZ8lF9LBc+LyXto1scHnLHWXh01zFCJEFstAXEKxyA7hVRDbTAetYjgv2YLJB7Q6w+izrJh8DZM6qw7dHkfNU27YW5hT0oLx1AIU6DOUOBr9kGpNyx0io35qzIbLJtCHtqH/REYBNK2luvA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM7P189MB1105.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 16 Dec 2026
 07:04:49 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 07:04:48 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/3] boost: upgrade 1.92.0 -> 1.93.0
Date: Wed, 16 Dec 2026 08:04:42 +0100
Message-ID: <20261216070443.17004-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261216070443.17004-1-jaipaul.cheernam@est.tech>
References: <20261216070443.17004-1-jaipaul.cheernam@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZP191CA0068.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4fa::29) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM7P189MB1105:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6525dd0c-8431-42a2-a20c-83ccfe0f313a
request-id: f4e65190-8895-49a2-a053-08df5b42de6a
X-MS-Office365-Filtering-Correlation-Id: f4e65190-8895-49a2-a053-08df5b42de6a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261102123227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|261022075727099003|6133799003|12006099003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 1Dne6EFjE2Mh2sbZodx33qAvCSZ5B6ZLNZx2+GJk+MT96jSxFJ6WqQmHAgEgLqWVRInP3cpOPW0eLeAqweDA+9r2xuiveSNdLyv4N5Kaw6+8YLmPZjyyYvc/MWNj9nuQL9kkN1COIIgSnmvks2W+DUHYbYxQUGxWcASazXDs2n2Ir/tfztIy0rYnFegrLEYB2veRue5WFuwggi0GRr0iIzIFF+cTVBHCx9Z2UpDG40KeZIaGEgfFYgtn5xUk1ASl25GC25rqvesMiY57nj8Lu8Q8+RIU0A/JD7Tm4u4NN7zu0WvKiJX+UnUn1mG67AE+6MKQfZnHchrIoDfoZ3RizF4AP33SntKveGiLnJzkQsr089WUCEFWkkBIwrjk3CQ2XnoAdtJQl4etieTsRqFfN86Vr3FusNLF8XhbQxhovt9fFOyl0AwkiH8cqJIPed7k+1t7l4WfHzK8LyjOpM1inQaue+s3gtJ1nET5V4XrduHyzPhdRKVdBrMEfixmAXsQyMho1zipqzZaYlqFp6ly3/CMivgGjuDwSc7koPZxcA4qh8JsfaHNWHOx79L8rBHQWgy+GXI4/K8rtdUHNx9ZeZBUAXX9Jw1WmR2OyI9WGU68gDCT9cgzgOV2meqp5nex
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022075727099003)(6133799003)(12006099003)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hBSgjCRhUgNZ9uSEgjRpeV0Q0o5+qBm5xFtQ1TUUY56ccCJvRtqPcIv4cKhJ?=
 =?us-ascii?Q?PemxDUZe4vC3L2n5Rqs9SoGAXw9R+FkU81q7subFOW4MNId/1hleRjBYhYsA?=
 =?us-ascii?Q?6a5D34gOjYEmNdSttCY9J4gfCqFzTkNrmtLF0XBR9Mcn13ngQDUwjBCIuVH3?=
 =?us-ascii?Q?tW184sG3hLei2UgDhv9vt/cpGnhXk86ATgwV8GjZij8TcAIDcDHM63JxYneV?=
 =?us-ascii?Q?2ySXXrnJin0nbaoqBZrMtHOmkbiF/BG2zXLIMMahucqzUt2NiH9FAdmimowJ?=
 =?us-ascii?Q?GfOFjcEyLXEWmiuSdV73yLeg3mKhY4fmdHBm4VgHpFVYEU2r2A59GJD2Du8/?=
 =?us-ascii?Q?Y+rccptz++IjA2J7sKLgWuaNN5MCyWOxHPpEZ+99y6h4ubur1knoFImqyGGS?=
 =?us-ascii?Q?3YAmUc3y2JypfbYw+Ky/dSM1QTNj4B6aStgh7PQNjNc+kuAPcnS9AThcbO3w?=
 =?us-ascii?Q?vcRBBJnT2mVqKnPiQ1xCi1VWQ9Kd+SsVDWLlmLLzU1whJJb6hd7yuiSzW4QN?=
 =?us-ascii?Q?7kkXtCSRas5YYfEhLCE9O4DuFD9KFOMTxmOhMJbyg5kAfoK4fBgw8xjObkQF?=
 =?us-ascii?Q?GwBF4cnhBmRpm0trg+YPBQYIve2nHmvvbHMV/EtTp0Ec9ulP8/wEjUW3+wqB?=
 =?us-ascii?Q?Szxk4LyQZFSudvwZRXnAjKT+l3JVApD49GX5wZ5wLQMABGFHZPYf9w+J7i3/?=
 =?us-ascii?Q?zZnIYv2F6soSLSmy/lfsF/6dsdyT8BNZhHbwvhywQWQ5NiKaG09zKUiO/JDI?=
 =?us-ascii?Q?CDt3uyyCnMe+/lFvlNB299SRTHPbDmPkwhXSxf3uwpbyRwcMdU6FPi61QhbY?=
 =?us-ascii?Q?XQzDod19rpy98cCJIJ4W7/mm6TZERgthPSFjsbRawoxXX4x57c1gq4XrSp9F?=
 =?us-ascii?Q?+dCIlINQvEKtidkDoEcdQhWky+HTdGVAuxrMtlPs0f3VCNlvbFz++lmZPzyY?=
 =?us-ascii?Q?nQSk5yZT8gyuYvM91IU7TFxLo++vZc4Jm3W0qcfsx5fex7FeFvygSmvO6/7t?=
 =?us-ascii?Q?pCgp4MF2kl09QQeyT3eud/HUFeMh6kyTflRT7GJY6cvBffqHaZ7vcsUhAoyY?=
 =?us-ascii?Q?vTK5SiuhYH108jFvluGii3XVySmkex7MMFvwCh3BcSEdB1gdoB02+FYKG2M8?=
 =?us-ascii?Q?KEOQf+nO9LCrrkj8GAp2ozYzcOrX65DZjPaYYgbppxJ4kLFGr3JhgEcTiBpM?=
 =?us-ascii?Q?dJNrgDOQZnff8SAAw/ZyH4Zy96A7AHg0xic1qE/LBzILYblZ6t/PpQsGTmmm?=
 =?us-ascii?Q?0PP98o5S35543iaMrnq9N9QGRfLbGiRIWXetib2FdGaBaoAtSzk4VXdjF3hR?=
 =?us-ascii?Q?QJA0Fz+zz7Har2ZyEVLxEffs2scaeJgRo+G37+9RWFEtNhSkWf5n/HI71Szr?=
 =?us-ascii?Q?0wJjklM+kVsfMTmv8j2eGaKBIJ1Mx9G7bTRTYaDcZ2dLbnrdeGnY75WJbcme?=
 =?us-ascii?Q?VfIsFipkCUmJOCEtUFilI7hnP281jg/nia0Q+dcAWTAqAmV5uBGW0mGzYg3u?=
 =?us-ascii?Q?+icX2QHZ/W1uMW3aZSRCLpI6x910SRptBY3XZmXAJfDoIYA6kOPbKP7flgXI?=
 =?us-ascii?Q?cfo4xk5aQw/WbUqv/OdEUPVBvZDpx9kZpxAFND8+asI8d5AuOLJXlnoB4fJG?=
 =?us-ascii?Q?C1KjRfrejkyFG8M8z2FSKQhZnihTZ9Cush+iC1f7FZaNa9wvYeUtNoaR2ix/?=
 =?us-ascii?Q?U6miACJHmjhZwLBhVfeLhWrRnvd2y4FirxW4EJB6CRGqvgS8BTW7hn5Hxvh5?=
 =?us-ascii?Q?0k8yTpI1Kg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: f4e65190-8895-49a2-a053-08df5b42de6a
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:04:46.9240
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 70GWOn/JWLUleAZ0MCs7ZYR50h8pGtLhfGiAJITI4DICdlQ2jWld2lEmh1peSOH0jaBCbdDo/EPA6NfzhUx6f+35qOIylGIHKW5kKwpSy30=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7P189MB1105
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 07:04:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253063

ChangeLog: https://www.boost.org/releases/1.93.0/

CompareLog: https://github.com/boostorg/boost/compare/boost-1.92.0...boost-=
1.93.0

New libraries in 1.93.0:
- Int128: header-only, shipped in boost-dev, no packaging changes needed.

Boost.Container is header-only again in 1.93.0, so libboost_container
is no longer built. Remove it from BOOST_LIBS so that an empty
boost-container package is no longer generated.

Drop patches:
- 0001-histogram-move-b2-project-requirements-out-of-build.patch
- CVE-2023-34399.patch

Backport fix needed for musl:
- 0001-Avoid-initializing-character-variable-from-NULL.patch

Refresh remaining patches.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../{boost-1.92.0.inc =3D> boost-1.93.0.inc}    |  2 +-
 meta/recipes-support/boost/boost.inc          |  1 -
 ...alizing-character-variable-from-NULL.patch | 38 +++++++++
 ...h-instruction-set-flags-we-do-that-o.patch |  6 +-
 ...01-dont-setup-compiler-flags-m32-m64.patch |  6 +-
 ...b2-project-requirements-out-of-build.patch | 85 -------------------
 .../boost/boost/CVE-2023-34399.patch          | 35 --------
 .../boost-math-disable-pch-for-gcc.patch      |  2 +-
 .../{boost_1.92.0.bb =3D> boost_1.93.0.bb}      |  3 +-
 9 files changed, 47 insertions(+), 131 deletions(-)
 rename meta/recipes-support/boost/{boost-1.92.0.inc =3D> boost-1.93.0.inc}=
 (90%)
 create mode 100644 meta/recipes-support/boost/boost/0001-Avoid-initializin=
g-character-variable-from-NULL.patch
 delete mode 100644 meta/recipes-support/boost/boost/0001-histogram-move-b2=
-project-requirements-out-of-build.patch
 delete mode 100644 meta/recipes-support/boost/boost/CVE-2023-34399.patch
 rename meta/recipes-support/boost/{boost_1.92.0.bb =3D> boost_1.93.0.bb} (=
67%)

diff --git a/meta/recipes-support/boost/boost-1.92.0.inc b/meta/recipes-sup=
port/boost/boost-1.93.0.inc
similarity index 90%
rename from meta/recipes-support/boost/boost-1.92.0.inc
rename to meta/recipes-support/boost/boost-1.93.0.inc
index 98c2ec5aa27..48ced004f4d 100644
--- a/meta/recipes-support/boost/boost-1.92.0.inc
+++ b/meta/recipes-support/boost/boost-1.93.0.inc
@@ -12,7 +12,7 @@ BOOST_MAJ =3D "${@"_".join(d.getVar("PV").split(".")[0:2]=
)}"
 BOOST_P =3D "boost_${BOOST_VER}"
=20
 SRC_URI =3D "https://archives.boost.io/release/${PV}/source/${BOOST_P}.tar=
.bz2"
-SRC_URI[sha256sum] =3D "5c1d40cb8e19adbf740a4ec2da35b3e58f3f5804b1dce44deb=
53df72193cbc6c"
+SRC_URI[sha256sum] =3D "f398a9271c363c7a6bb51f57734db9226dd8a89be2bad6792b=
a906c9e5b0febb"
=20
 UPSTREAM_CHECK_URI =3D "http://www.boost.org/users/download/"
 UPSTREAM_CHECK_REGEX =3D "release/(?P<pver>.*)/source/"
diff --git a/meta/recipes-support/boost/boost.inc b/meta/recipes-support/bo=
ost/boost.inc
index 2aba0a3754a..3467f89b9bc 100644
--- a/meta/recipes-support/boost/boost.inc
+++ b/meta/recipes-support/boost/boost.inc
@@ -18,7 +18,6 @@ BOOST_LIBS =3D "\
 	atomic \
 	charconv \
 	chrono \
-	container \
 	context \
 	contract \
 	coroutine \
diff --git a/meta/recipes-support/boost/boost/0001-Avoid-initializing-chara=
cter-variable-from-NULL.patch b/meta/recipes-support/boost/boost/0001-Avoid=
-initializing-character-variable-from-NULL.patch
new file mode 100644
index 00000000000..b4151d6e2a8
--- /dev/null
+++ b/meta/recipes-support/boost/boost/0001-Avoid-initializing-character-va=
riable-from-NULL.patch
@@ -0,0 +1,38 @@
+From bc792c98409587f2a5b9a762d5fd6e74b8c988ed Mon Sep 17 00:00:00 2001
+From: Andrey Semashev <Lastique@users.noreply.github.com>
+Date: Mon, 7 Dec 2026 18:54:57 +0300
+Subject: [PATCH] Avoid initializing character variable from NULL
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+`istream_iterator::m_current_value` is supposed to be a character, initial=
izing it from `NULL` in constructor, although works, generates warning with=
 gcc 13:
+
+```
+./boost/archive/iterators/istream_iterator.hpp:79:25: warning: converting =
to non-pointer type =E2=80=98char=E2=80=99 from NULL [-Wconversion-null]
+   79 |         m_current_value(NULL)
+      |                         ^~~~
+295
+```
+
+Fix this by value-initializing the variable. This has the effect of zero i=
nitialization for trivially constructible types, which is equivalent to the=
 previous behavior.
+
+Upstream-Status: Backport [https://github.com/boostorg/serialization/commi=
t/3e4f164ed226215bf2772a4f04a621a516d7978c]
+Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
+---
+ boost/archive/iterators/istream_iterator.hpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/boost/archive/iterators/istream_iterator.hpp b/boost/archive/=
iterators/istream_iterator.hpp
+index 22c3af6c4..c1319f749 100644
+--- a/boost/archive/iterators/istream_iterator.hpp
++++ b/boost/archive/iterators/istream_iterator.hpp
+@@ -76,7 +76,7 @@ public:
+=20
+     istream_iterator() :
+         m_istream(NULL),
+-        m_current_value(NULL)
++        m_current_value()
+     {}
+=20
+     istream_iterator(const istream_iterator<Elem> & rhs) :
diff --git a/meta/recipes-support/boost/boost/0001-Don-t-set-up-arch-instru=
ction-set-flags-we-do-that-o.patch b/meta/recipes-support/boost/boost/0001-=
Don-t-set-up-arch-instruction-set-flags-we-do-that-o.patch
index 672a41cf45f..0fae1418b9a 100644
--- a/meta/recipes-support/boost/boost/0001-Don-t-set-up-arch-instruction-s=
et-flags-we-do-that-o.patch
+++ b/meta/recipes-support/boost/boost/0001-Don-t-set-up-arch-instruction-s=
et-flags-we-do-that-o.patch
@@ -1,4 +1,4 @@
-From d43269dab039cefe841c7fe9804d0cb6b5bbc393 Mon Sep 17 00:00:00 2001
+From eb390d9b5b40cb79cb79039ae071b8839c1bb1f8 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Tue, 18 Dec 2018 15:42:57 +0100
 Subject: [PATCH] Don't set up arch/instruction-set flags, we do that
@@ -13,10 +13,10 @@ Signed-off-by: Alexander Kanavin <alex.kanavin@gmail.co=
m>
  1 file changed, 153 deletions(-)
=20
 diff --git a/tools/build/src/tools/gcc.jam b/tools/build/src/tools/gcc.jam
-index 5359b018d..ac313ce0d 100644
+index 4aebeff3f..3ee7e82ff 100644
 --- a/tools/build/src/tools/gcc.jam
 +++ b/tools/build/src/tools/gcc.jam
-@@ -1150,156 +1150,3 @@ local rule cpu-flags ( toolset variable : architec=
ture : instruction-set + :
+@@ -1155,156 +1155,3 @@ local rule cpu-flags ( toolset variable : architec=
ture : instruction-set + :
          <architecture>$(architecture)/<instruction-set>$(instruction-set)
          : $(values) ;
  }
diff --git a/meta/recipes-support/boost/boost/0001-dont-setup-compiler-flag=
s-m32-m64.patch b/meta/recipes-support/boost/boost/0001-dont-setup-compiler=
-flags-m32-m64.patch
index 271220e589c..dfc6a2403d0 100644
--- a/meta/recipes-support/boost/boost/0001-dont-setup-compiler-flags-m32-m=
64.patch
+++ b/meta/recipes-support/boost/boost/0001-dont-setup-compiler-flags-m32-m=
64.patch
@@ -1,4 +1,4 @@
-From c10c18b6d48304efd7e9d07fc46ab6db932f9694 Mon Sep 17 00:00:00 2001
+From 3c8dcc30847175d9e2184818c2cfeee502f1b9dd Mon Sep 17 00:00:00 2001
 From: Anuj Mittal <anuj.mittal@intel.com>
 Date: Thu, 14 Nov 2019 10:13:53 +0800
 Subject: [PATCH] dont setup compiler flags -m32/-m64
@@ -13,10 +13,10 @@ Signed-off-by: Anuj Mittal <anuj.mittal@intel.com>
  1 file changed, 16 deletions(-)
=20
 diff --git a/tools/build/src/tools/gcc.jam b/tools/build/src/tools/gcc.jam
-index ac313ce0d..9221f8615 100644
+index 3ee7e82ff..8f63f15a0 100644
 --- a/tools/build/src/tools/gcc.jam
 +++ b/tools/build/src/tools/gcc.jam
-@@ -375,22 +375,6 @@ local rule compile-link-flags ( * )
+@@ -380,22 +380,6 @@ local rule compile-link-flags ( * )
      compile-link-flags <link>shared/<target-os>$(non-windows) : -fPIC ;
  }
 =20
diff --git a/meta/recipes-support/boost/boost/0001-histogram-move-b2-projec=
t-requirements-out-of-build.patch b/meta/recipes-support/boost/boost/0001-h=
istogram-move-b2-project-requirements-out-of-build.patch
deleted file mode 100644
index ee3324f95b8..00000000000
--- a/meta/recipes-support/boost/boost/0001-histogram-move-b2-project-requi=
rements-out-of-build.patch
+++ /dev/null
@@ -1,85 +0,0 @@
-From 6f9d9d2c7c9736a8932460ee6c03244d55d24539 Mon Sep 17 00:00:00 2001
-From: Henry Schreiner <henryfs@princeton.edu>
-Date: Thu, 23 Jul 2026 10:12:17 -0400
-Subject: [PATCH] fix: move b2 project requirements out of build.jam
-
-<local-visibility>hidden as a global project requirement leaks into the
-install targets that boost-library generates and breaks alternative
-selection when building the Boost superproject. The warning flags,
-/bigobj, and hidden visibility only matter when compiling tests and
-examples, so move them into test/Jamfile and examples/Jamfile.
-
-Fixes #425
-
-Assisted-by: ClaudeCode:claude-fable-5
-
-Upstream-Status: Backport [https://github.com/boostorg/histogram/commit/6f=
9d9d2c7c9736a8932460ee6c03244d55d24539]
-
-Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
----
- libs/histogram/build.jam        | 11 +----------
- libs/histogram/examples/Jamfile |  7 +++++++
- libs/histogram/test/Jamfile     |  7 +++++++
- 3 files changed, 15 insertions(+), 10 deletions(-)
-
-diff --git a/libs/histogram/build.jam b/libs/histogram/build.jam
-index 3adb8997..4aa62f46 100644
---- a/libs/histogram/build.jam
-+++ b/libs/histogram/build.jam
-@@ -19,16 +19,7 @@ constant boost_dependencies :
-     /boost/throw_exception//boost_throw_exception
-     /boost/variant2//boost_variant2 ;
-=20
--project /boost/histogram
--    : requirements
--        <toolset>clang:<cxxflags>"-Wsign-compare -Wstrict-aliasing -fstri=
ct-aliasing -Wvexing-parse -Wfloat-conversion"
--        <toolset>gcc:<cxxflags>"-Wsign-compare -Wstrict-aliasing -fstrict=
-aliasing -Wfloat-conversion"
--        <toolset>msvc:<cxxflags>"/bigobj"
--        <toolset>intel-win:<cxxflags>"/bigobj"
--        <local-visibility>hidden
--    : default-build
--        <warnings>extra
--    ;
-+project /boost/histogram ;
-=20
- explicit
-     [ alias boost_histogram : : :
-diff --git a/libs/histogram/examples/Jamfile b/libs/histogram/examples/Jam=
file
-index 655c0228..33b98d0f 100644
---- a/libs/histogram/examples/Jamfile
-+++ b/libs/histogram/examples/Jamfile
-@@ -20,6 +20,13 @@ project
-       # list could go on...
-     ]
-     <library>/boost/format//boost_format
-+    <toolset>clang:<cxxflags>"-Wsign-compare -Wstrict-aliasing -fstrict-a=
liasing -Wvexing-parse -Wfloat-conversion"
-+    <toolset>gcc:<cxxflags>"-Wsign-compare -Wstrict-aliasing -fstrict-ali=
asing -Wfloat-conversion"
-+    <toolset>msvc:<cxxflags>"/bigobj"
-+    <toolset>intel-win:<cxxflags>"/bigobj"
-+    <local-visibility>hidden
-+    : default-build
-+    <warnings>extra
-     ;
-=20
- alias cxx14 :
-diff --git a/libs/histogram/test/Jamfile b/libs/histogram/test/Jamfile
-index f69299dc..c156e124 100644
---- a/libs/histogram/test/Jamfile
-+++ b/libs/histogram/test/Jamfile
-@@ -30,6 +30,13 @@ project
-       cxx14_constexpr cxx14_decltype_auto cxx14_generic_lambdas cxx14_ret=
urn_type_deduction cxx11_user_defined_literals
-       # list could go on...
-     ]
-+    <toolset>clang:<cxxflags>"-Wsign-compare -Wstrict-aliasing -fstrict-a=
liasing -Wvexing-parse -Wfloat-conversion"
-+    <toolset>gcc:<cxxflags>"-Wsign-compare -Wstrict-aliasing -fstrict-ali=
asing -Wfloat-conversion"
-+    <toolset>msvc:<cxxflags>"/bigobj"
-+    <toolset>intel-win:<cxxflags>"/bigobj"
-+    <local-visibility>hidden
-+    : default-build
-+    <warnings>extra
-     ;
-=20
- # Check consistency of build systems
---=20
-2.34.1
-
diff --git a/meta/recipes-support/boost/boost/CVE-2023-34399.patch b/meta/r=
ecipes-support/boost/boost/CVE-2023-34399.patch
deleted file mode 100644
index f2dbccd67e9..00000000000
--- a/meta/recipes-support/boost/boost/CVE-2023-34399.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-From d772add4873bb2501d67554190c4272294d659f9 Mon Sep 17 00:00:00 2001
-From: Johnathan <39648915+TrebledJ@users.noreply.github.com>
-Date: Wed, 19 Aug 2026 16:50:08 +0200
-Subject: [PATCH] Reject a negative class id when loading a pointer (#332)
-
-A pointer carries the class id of what it points at, and a null pointer
-carries -1.  On the way back in, only -1 was recognised as the null tag,
-and the id then indexed the class table with an upper bound check but no
-lower bound one, so an archive carrying any other negative id read that
-table at an offset of its own choosing.  This is CVE-2023-34399.
-
-Treat every negative id as the null tag.  No archive a released version
-ever wrote carries one other than -1, so nothing that used to load stops
-loading.
-
-CVE: CVE-2023-34399
-Upstream-Status: Backport [https://github.com/boostorg/serialization/commi=
t/d772add4873bb2501d67554190c4272294d659f9]
-Signed-off-by: Peter Marko <peter.marko@siemens.com>
----
- libs/serialization/src/basic_iarchive.cpp | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/libs/serialization/src/basic_iarchive.cpp b/libs/serializatio=
n/src/basic_iarchive.cpp
-index 1c6eb2047..b5c63c9ad 100644
---- a/libs/serialization/src/basic_iarchive.cpp
-+++ b/libs/serialization/src/basic_iarchive.cpp
-@@ -427,7 +427,7 @@ basic_iarchive_impl::load_pointer(
-     class_id_type cid;
-     load(ar, cid);
-=20
--    if(BOOST_SERIALIZATION_NULL_POINTER_TAG =3D=3D cid){
-+    if(/* BOOST_SERIALIZATION_NULL_POINTER_TAG */ cid < 0){
-         t =3D NULL;
-         return bpis_ptr;
-     }
diff --git a/meta/recipes-support/boost/boost/boost-math-disable-pch-for-gc=
c.patch b/meta/recipes-support/boost/boost/boost-math-disable-pch-for-gcc.p=
atch
index eb6781f3b72..5491bfb48fc 100644
--- a/meta/recipes-support/boost/boost/boost-math-disable-pch-for-gcc.patch
+++ b/meta/recipes-support/boost/boost/boost-math-disable-pch-for-gcc.patch
@@ -1,4 +1,4 @@
-From 698ccf919d6facfbacdeeeceb7aeff1431d12316 Mon Sep 17 00:00:00 2001
+From 082dbac20546eb462385b4758a90ea15b8b3b483 Mon Sep 17 00:00:00 2001
 From: Jackie Huang <jackie.huang@windriver.com>
 Date: Fri, 23 Sep 2016 01:04:50 -0700
 Subject: [PATCH] boost-math: disable pch for gcc
diff --git a/meta/recipes-support/boost/boost_1.92.0.bb b/meta/recipes-supp=
ort/boost/boost_1.93.0.bb
similarity index 67%
rename from meta/recipes-support/boost/boost_1.92.0.bb
rename to meta/recipes-support/boost/boost_1.93.0.bb
index 5fa67a9da7e..df87d99d25b 100644
--- a/meta/recipes-support/boost/boost_1.92.0.bb
+++ b/meta/recipes-support/boost/boost_1.93.0.bb
@@ -4,6 +4,5 @@ require boost.inc
 SRC_URI +=3D "file://boost-math-disable-pch-for-gcc.patch \
            file://0001-Don-t-set-up-arch-instruction-set-flags-we-do-that-=
o.patch \
            file://0001-dont-setup-compiler-flags-m32-m64.patch \
-           file://0001-histogram-move-b2-project-requirements-out-of-build=
.patch \
-           file://CVE-2023-34399.patch \
+           file://0001-Avoid-initializing-character-variable-from-NULL.pat=
ch \
            "
