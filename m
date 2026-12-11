Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10980.1796993016671339633
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 04:43:37 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=jojYenSf;
 spf=pass (domain: est.tech, ip: 52.101.70.31, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m5gZty8ZsgIffVYxVY170359Kx4VaUH/8U8ZVhW6kj7qhLNc3NQBL/MhyuG++sPXYQF97Hl6HoC31XdpWbfkGvbRk6tyfSck2etgN06vfF1sRHj+hJHoFRnh+lYwoNwr5K1y+Stfla5mUsWZrRXoq78AmokLYUoRUdBtEJh1EgeMGIYCXJAApHBU0lflDdhhHSm29mzgoiC98TNZHiwKjN2AdQgZeCmeOTy8l8KP5NEfljWdjKr3AZUyfBJS1OXjFkBubYChlZo/4njQ+Eh6tPKDUcfd0u7WlVpjEhtCvTNBG3c5CRfZhY8EKG/Vku31HHcPrQp3Lxaw9rXdSqgyvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dF4zI2pvq8QwopcOZo+oBLQDx0s8wCHMatA1vP9G7ig=;
 b=qMH4Nr19WN7/2IOep1PQdAU7L2NUWKV9ndlvzUIVLxiyPmmPJWiAAaUDz55T5XGqzhK/EQ20uGXBLHxMHxCv5G/3vm1XkpZmVQXaIUMXOQXUq10MEU7FzaEGyRonPPIneUOtj/0OtN+S2Yd4lJnBGshgJ7Rz6e36u69UutBEIH/IR2dKSjpQlghQH+l6sYJTlaGDH4kfAb3ug1tVoOlxL9pZVFCX/DGqE5ZLtdk+tvvqMDtysqWyoPJvlLzjIz6O3YvjX7R8lKGUcaU38Mt0TjRK6R476An+CT6VHS3wUgh8GVEbDsb+3JaoNC/iMPy1WsgRJ44w3XfaRuX0DpHhnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dF4zI2pvq8QwopcOZo+oBLQDx0s8wCHMatA1vP9G7ig=;
 b=jojYenSf5FbXjWebc3EIU8AI3Da0/UiezAWk2BSfG2XD5jApsk6Xf+OwYsZIrmMcGasY2Ht50uy6R6APAIf3Nxj7XDwdvHfNosi34M8ojQIBk7d/+Rjih6Fkld4iwrxx0orWcwe85TKm3l6AiSGXOTLOvES2Ftrp0ZJ4lVn0jJBBZc3Xehmi9wUUs465vvNX23LcK8wLoo+or72yFpS4XszZ4CaMSzLsJT6YMXF5/Sm91U874VF6L3ENEURYt9xwGxM74Fw6bR2+wXIY50+oM2RI+RlSZqk8Ie3tI6zsgoQrR53jMqCXtEo2lpBOF3dK744JVVl2gxwcs+Q5Ufe83w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU4P189MB2840.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec 2026
 12:43:31 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 12:43:31 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org,
	daniel.turull@ericsson.com
Subject: [PATCH 3/3] musl,mtd-utils,linux-yocto-custom: use https for git SRC_URI
Date: Fri, 11 Dec 2026 13:43:24 +0100
Message-ID: <20261211124324.72512-4-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261211124324.72512-1-jaipaul.cheernam@est.tech>
References: <20261211124324.72512-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0161.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c7::8) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU4P189MB2840:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1f1a3707-e5a6-4611-b8bc-e51705119a89
request-id: ff97f101-65c8-4537-6d36-08df57845ca5
X-MS-Office365-Filtering-Correlation-Id: ff97f101-65c8-4537-6d36-08df57845ca5
X-LD-Processed: d2585e63-66b9-44b6-a76e-4f4b217d97fd,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|261022105027099003|261026140227099003|261028144727099003|261021123027099003|10067099003|261026121527099003|261021121427099003|261102123227099003|6133799003|56012099006|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: vb+Almd61546YZecobl3mucGmy4E1OLoiFcfGYaON+oK/iBo6m7VHJZ7NljmrdGBx8vvAahleP3cwzqVZtec7ZR16mUZwiXqtsqs5hZx44S1IlTHtj2PFz0AuvJgpxqz+/sUO/ww4q9LsySgKuQv2AB4hJsWnxodP+ajQYvAjRvi9oLKKTZ0Cj6wwNPNGLWF40QSRO2sr4BcmJo3zEJFFXvwu+uOmYdIGoj8T6Xu/SlLp5MWrytS56mUGY6p6wTT0FEh2bQS/qqWuG4LPpo7zZ7qsTX3mpjPGlSMVSGnJ2wCojm+H4/zYwC5Nd+jMofhuI9TI2OvGrlwBLHzfqNYfzCD/3RKdoxIirVsxYd8VY6ezUEk8VLDksWXZaNRWqmAOUudotVd8mcNC7/cylSghiKjMOLf/Xejc4BMcH5Vwgz1qjC8/Fe4k2BO9SEtWGISCGRW3tPzwnxacvr4GQRm02k3XwN1yYDJMGxHpFyHPQHT6qlr4bgJ50P889oijFYyKmQzTp361gXMUTwymtUCDhIE6M4hzEUwnKDcPuTan39WIoLunE5ad9MW5phCIsaHGA/UoHjfCHSoH+JRQcvXaCYR0/JxWKrCbNUt1SnKq7MGRkL5jSu8+21xJw1NaG5Rp1EwF8ybvmPBSpovixdJv+MbhwDuzgEMrSuskmRPocA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(10067099003)(261026121527099003)(261021121427099003)(261102123227099003)(6133799003)(56012099006)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Tl0EZFGiiKTlu+K30O8h80ijwoAjrkeOqji3yjRidxnsglUotboRHVIODK4W?=
 =?us-ascii?Q?l44E5qA1O1iHjyskCdd36zQhRBGSfxZlAVpCGrclZE+KGN6q/3CXdrWHpjv0?=
 =?us-ascii?Q?xOJ7k8Z3odM7hGI5Z4Ae0WY5RT3q1Kl9Qvzd8lGUtvgrCCMZyhVsMvpFAna+?=
 =?us-ascii?Q?SDafACwRBVxLVdGpNEbHGHh0HaEl2NRkXEXZWlo/bk2FfW9zb6PbXclEu8VI?=
 =?us-ascii?Q?3S4LF3Lhy10JkVv/NO63C4+d+hNalvigdyiVXo6HA+WFJ7vQPk67fcHhFNFr?=
 =?us-ascii?Q?F0bVZnwrtAIuLiWniRdiYTYkGXyaimXfhtNARBnePrsTzIooMyTSk1PebvZr?=
 =?us-ascii?Q?m06/AdnRdIRQGuDTWtxA4S3Oe6ZfG/oE7BgkoRAfWvrnsxO8od3QVd/fz1Tg?=
 =?us-ascii?Q?dIJQjBizqJU5xU95+AxvehBnkQVfuEebfnnVEYi4WSJlXoqU3u3R9ydG5kEz?=
 =?us-ascii?Q?P6ItqyVtIR9atDOEvKS30gTfCw8X08lq/6QpewdDr2XMxNJSwCh/a7XJSxRu?=
 =?us-ascii?Q?D6dlgLCZhfHt+8VxzWODjUMVLEddW6DeR/wVfE77laHSuT2FvyPxf1WzQpxK?=
 =?us-ascii?Q?6jDsUDPw4Ns8q7zJooFjyhaXaTRkkWuCgAA4VKQR+ZhOuIHwfWgf2WwxO2ti?=
 =?us-ascii?Q?7JHknnU3zNgwsAaGS/mPPhtPIF9Mv1PZOtZmBJUz1JU4scsrE5/LLc4L19F7?=
 =?us-ascii?Q?4cwNDdP1ASIdOITUc2jPruWMV2RwsGKEDgSjmwSbIyJ/Thm8fdf137xKGJJO?=
 =?us-ascii?Q?EjStrXQasupYa4k+xlJJVJl9/+fDIwRXMVU2sHejY8vrd3KZ2d5s4trhKL0L?=
 =?us-ascii?Q?9zPVF4APGXbHXu+KN02iDztnaV7t6mYCk2/p5Z//TL1BAUtMaYKmurXdbfkF?=
 =?us-ascii?Q?UnI/y8Uhil7Jj6iYxYIt2euQusJYvDK+JUpQ0orqG/e9XOieGR2L87mHQRLz?=
 =?us-ascii?Q?Nr781Clg1A8Q5DqS/cNeHFOeXa6M/cpyANQNNXM3CiB3MGEpY0PhJexc46Ca?=
 =?us-ascii?Q?1gz+ev08Kn1YbF2BfrpPLmX5BtvsQeIlxpcvlMVaboOdqhYaflBveeOiIpbV?=
 =?us-ascii?Q?+lDMVFY/6A5x17NM7bDLMDG4+Iu/1YtuE6EDIf7LIOtNmW8cwL7E4lJaabQC?=
 =?us-ascii?Q?nAL0yMG6zFdzxi/MbuAeSvFJSmneACnrXP1E7TenaPaEwqDI6n/0bgBiLUs0?=
 =?us-ascii?Q?k7mkjVQ4S39L5+lMabS4BAXy6ycfUjJwJECbJJjHLD45r3Vw1ac+LUJ/1rz2?=
 =?us-ascii?Q?zC7NROYwMsBhdXWBWdivHfkL/oPf9HSl0C7vZAW+SewU3fuq17dhzX85mc1N?=
 =?us-ascii?Q?ha9QUugL6xTfSZbJ1d98N1F153+ubhnXpUQktU+BW+FjrOiYBKjbwItf/LtL?=
 =?us-ascii?Q?sFfw1YJkJOvg44iEMmRTDMP122enTyJLBtZ7GzXm/wD2bC/oLvW+2f2jrjCx?=
 =?us-ascii?Q?Tm/Dafr38O0ab6eV2nHVVSuWxfyE98Zj4juclsJzj9JII6UIgx8ADmpkHf5C?=
 =?us-ascii?Q?GPXNCtEpLiPEjYlaWT3ldVUMZSgYLV8UPA5Je4Zds5ugHGn9fUgUtiw0G3oQ?=
 =?us-ascii?Q?KSFVCqow78LRPc4depL2zf6PqbwgvyYo97AN6L1tQ1flfz8TaxUuM+knU2LM?=
 =?us-ascii?Q?kRvNN9YPb5u/02dciIiAmcj22yvMBUIIMSeSu92cnwllKvmvkAjFwxh9Ctpn?=
 =?us-ascii?Q?lq5o8PsN1kQmtsdV/iBPcU/CkZj1DYnmaUV82xMjzttzsAzhdsW8AlqyNC7x?=
 =?us-ascii?Q?a2c50ciduw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ff97f101-65c8-4537-6d36-08df57845ca5
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:43:31.3000
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Mn2L1ayBR6t2ucpzTABeh/+WQo3Q9dqNGIEHD3zW4kWbLuNKPyw5Ao/QJMD/C6s5YvwQnv/Ogz/8UvB1g8ipkO17JToDsCFlIPT2Xz3gqBQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4P189MB2840
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 12:43:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252622
Content-Type: text/plain; charset="utf-8"

Fetch over https instead of the unauthenticated git:// protocol:

- musl: the https endpoint is under /git/.
- mtd-utils, mtd-utils-selftest: git.infradead.org does not serve https;
  use the https mirror git.infraroot.at named in the mtd-utils README.
  The tag and SRCREVs are unchanged.
- linux-yocto-custom: protocol=3Dgit -> protocol=3Dhttps.

Verified with 'bitbake -c fetch musl mtd-utils' from an empty DL_DIR.

Suggested-by: Daniel Turull <daniel.turull@ericsson.com>
Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta-selftest/recipes-devtools/mtd/mtd-utils-selftest_git.bb | 2 +-
 meta-skeleton/recipes-kernel/linux/linux-yocto-custom.bb     | 2 +-
 meta/lib/oeqa/selftest/cases/devtool.py                      | 2 +-
 meta/recipes-core/musl/musl_git.bb                           | 2 +-
 meta/recipes-devtools/mtd/mtd-utils_2.3.1.bb                 | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/meta-selftest/recipes-devtools/mtd/mtd-utils-selftest_git.bb b=
/meta-selftest/recipes-devtools/mtd/mtd-utils-selftest_git.bb
index 82019e2224..8f942e1b26 100644
--- a/meta-selftest/recipes-devtools/mtd/mtd-utils-selftest_git.bb
+++ b/meta-selftest/recipes-devtools/mtd/mtd-utils-selftest_git.bb
@@ -14,7 +14,7 @@ RDEPENDS:mtd-utils-tests +=3D "bash"
 PV =3D "2.1.4"
=20
 SRCREV =3D "c7f1bfa44a84d02061787e2f6093df5cc40b9f5c"
-SRC_URI =3D "git://git.infradead.org/mtd-utils.git;branch=3Dmaster \
+SRC_URI =3D "git://git.infraroot.at/mtd-utils.git;protocol=3Dhttps;branch=
=3Dmaster \
            file://0001-tests-Remove-unused-linux-fs.h-header-from-includes=
.patch \
            "
=20
diff --git a/meta-skeleton/recipes-kernel/linux/linux-yocto-custom.bb b/met=
a-skeleton/recipes-kernel/linux/linux-yocto-custom.bb
index 2bff6dc885..57a7c7c77c 100644
--- a/meta-skeleton/recipes-kernel/linux/linux-yocto-custom.bb
+++ b/meta-skeleton/recipes-kernel/linux/linux-yocto-custom.bb
@@ -54,7 +54,7 @@ require recipes-kernel/linux/linux-yocto.inc
=20
 # Override SRC_URI in a copy of this recipe to point at a different source
 # tree if you do not want to build from Linus' tree.
-SRC_URI =3D "git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.=
git;protocol=3Dgit;nocheckout=3D1;name=3Dmachine"
+SRC_URI =3D "git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.=
git;protocol=3Dhttps;nocheckout=3D1;name=3Dmachine"
=20
 LINUX_VERSION ?=3D "4.2"
 LINUX_VERSION_EXTENSION:append =3D "-custom"
diff --git a/meta/lib/oeqa/selftest/cases/devtool.py b/meta/lib/oeqa/selfte=
st/cases/devtool.py
index 2264d4ef62..bb01a9c14d 100644
--- a/meta/lib/oeqa/selftest/cases/devtool.py
+++ b/meta/lib/oeqa/selftest/cases/devtool.py
@@ -1428,7 +1428,7 @@ class DevtoolUpdateTests(DevtoolBase):
         self._check_repo_status(os.path.dirname(recipefile), expected_stat=
us)
=20
         result =3D runCmd('git diff %s' % os.path.basename(recipefile), cw=
d=3Dos.path.dirname(recipefile))
-        addlines =3D ['SRCREV =3D ".*"', 'SRC_URI =3D "git://git.infradead=
.org/mtd-utils.git;branch=3Dmaster"']
+        addlines =3D ['SRCREV =3D ".*"', 'SRC_URI =3D "git://git.infraroot=
.at/mtd-utils.git;protocol=3Dhttps;branch=3Dmaster"']
         srcurilines =3D src_uri.split()
         srcurilines[0] =3D 'SRC_URI =3D "' + srcurilines[0]
         srcurilines.append('"')
diff --git a/meta/recipes-core/musl/musl_git.bb b/meta/recipes-core/musl/mu=
sl_git.bb
index cbdb7178f9..7d637477c8 100644
--- a/meta/recipes-core/musl/musl_git.bb
+++ b/meta/recipes-core/musl/musl_git.bb
@@ -10,7 +10,7 @@ BASEVER =3D "1.2.6"
=20
 PV =3D "${BASEVER}+git"
=20
-SRC_URI =3D "git://git.musl-libc.org/musl;branch=3Dmaster \
+SRC_URI =3D "git://git.musl-libc.org/git/musl;protocol=3Dhttps;branch=3Dma=
ster \
            file://0001-Make-dynamic-linker-a-relative-symlink-to-libc.patc=
h \
            file://0002-ldso-Use-syslibdir-and-libdir-as-default-pathes-to-=
l.patch \
            file://0003-tools-version.sh-fall-back-to-VERSION-when-git-desc=
r.patch \
diff --git a/meta/recipes-devtools/mtd/mtd-utils_2.3.1.bb b/meta/recipes-de=
vtools/mtd/mtd-utils_2.3.1.bb
index cb88b723f8..31373ff373 100644
--- a/meta/recipes-devtools/mtd/mtd-utils_2.3.1.bb
+++ b/meta/recipes-devtools/mtd/mtd-utils_2.3.1.bb
@@ -12,7 +12,7 @@ DEPENDS =3D "zlib e2fsprogs util-linux"
 RDEPENDS:mtd-utils-tests +=3D "bash"
=20
 SRCREV =3D "053ee1038e5dedae61a88cadfb7bdfe9894d8bb6"
-SRC_URI =3D "git://git.infradead.org/mtd-utils.git;branch=3Dmaster;tag=3Dv=
${PV} \
+SRC_URI =3D "git://git.infraroot.at/mtd-utils.git;protocol=3Dhttps;branch=
=3Dmaster;tag=3Dv${PV} \
            file://ubihealthd.service"
=20
 # xattr support creates an additional compile-time dependency on acl becau=
se
