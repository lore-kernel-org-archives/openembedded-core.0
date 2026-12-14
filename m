Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.10])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.74273.1797252666910571925
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:51:07 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=shOPRP1H;
 spf=pass (domain: est.tech, ip: 40.107.159.10, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CwyuQopoV8q2BZcD/zBsjI6Q23xylDQ2rol45aWgH1KX49YJRkGma6K5g0XCCm5xmg+JDT0c+j8EGST9mUNkv4wntKZxObR1wdlJd+g4zWxOycFBYIprhyuNXtGf8o4lOVjE6kznrQJfR/ayYlAQL03eTTSnegINz8K+RYu1iRyGDugEjtHSXGSPINoV8QHoah1EAM10emJlsSvmlyR0wfjDywYD1r3Jx+ahAEwD7Ih3QwitdDmJUU9JsC+B5axplLNhFFl7B+Yq2muEOQwpzdWdJmDKC3T1OKWtRsXjrXabF1pgse3wxo+sduRPQrnT4WEe+5V55jkKubTfF7/s5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ukiZoUWauLtnk7K9r0IF2j8C6HVhDk/jcOJZJNEeft4=;
 b=mI1bPmKSto6G9rOjmsymj7exLkSrsyv5YjSq11JW/iyMaKLuAnqFNd1CYY9+Pnzlro8G9RljwiAybWnj6IKWxv0zFeMNlNRE+sg3vDX5fRE/UQ15JBsj8vhIjOGPoX/NV0AMY4M765sMQRE0U3cFlZuaLAPqWz0eck3PZ0/X1Lg61czQlb+M56dQjRJ3qzv15+6RCnlIOkl5ebhSbXqxbwAXV6tp8oYznccM/m4Cp1vmwNsxYEgQ8vgSUcjtVxYUwh6SX/BYW2Z+q2YA1zk97L2cWGlu0MxzdA4dQWwkFURtDcbLNF9qlCkagIZtRTphiWY/Yhkk/1O3gPg98kkf6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ukiZoUWauLtnk7K9r0IF2j8C6HVhDk/jcOJZJNEeft4=;
 b=shOPRP1HXg50FRu9WFQ+eFja2c0L3GY28bhA97xk9M4qej7sTv44udmA/lh+NY0Feqv8Zprg1UN0y9sWLkVXJvzjilWLdDuEiJY9As3/7jYfa1m2bK2qD8I2tT4xMlVdbXYBtfFHStpk2HWdJ4VtowxDXCxr4wzAZqd+OXZxCjiULUr9NE15aXCoTj15C8gc+ZFazIfV5rjznXT1lvD00TVeeretOYc7mxzrcwSxeAyKQBfSfLSLz/XqZYeSv2YEdjMiQnxDZRS8slikmifG8XYPE2ohQ40mgkROJkdSFuoU2IUaojXQVzas2hKscvoZX/1aP28r5XJQ58mmHzDpTw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS8P189MB2580.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:51:02 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:51:02 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 28/29] gmp: drop use-includedir.patch
Date: Mon, 14 Dec 2026 13:49:18 +0100
Message-ID: <20261214124919.96271-29-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO2P123CA0075.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:138::8) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS8P189MB2580:EE_
X-MS-PublicTrafficType: Email
client-request-id: 633e7f44-b8f5-40fd-9a49-889e68db0985
request-id: e7f56bab-d6a2-4c60-c4f4-08df59e0d394
X-MS-Office365-Filtering-Correlation-Id: e7f56bab-d6a2-4c60-c4f4-08df59e0d394
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|56012099006|12006099003|261009223027099003|18002099003|22082099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: lf8acgrPGiEorBXT8DImLjSGAMfVj/KJsw7J29BbV7guTMJvqXQ3JEv8h8eQzCI9uTMegxvg+UZd++6dMJTylFP9YSn135fSsxOpNrVKpsbLpcyNC9zJUr22+CLcu7TnLz2IRuok14IdnoO7AwyOju7KnoUKaBcqL9kpheVHMoKM+oh/mvvr9OM7CWF8s9qIBo5yAWAM9xoSXUhviiip/MJp/OdqkiFUEBKi7G1popq9KTVv1WKf+M4v5gNKuLY4FmEwjx2dHhGVRVc//hP8l4NGPlXdI7Ca8XxFsT29hdQVVKT89E4o2eFGJzwcwFgm2inOD3YJ3wJZ8APUVAl+8e7DN4hSK4TRg3lkleVwcWffoY35OiIWG/mvnPmYqXAjkM1LSHecYV0O9agn2NHhB5Yuyk9xAK1jFkZJgZhB5A5xrXARknHJxlB2mdjhbOlD9OfBbHr0AxNerQ27kbyq6fC4WLoniYW9r/uyRBKjJ1cFXE6cTWL8Ix9yDNSRdxJyvMMt+/ym2gBmDiyE3+6uL1HwOBAZDR21MY0qUd7K6f+K7FaPzD1Cl2lHTaQ2gEq8bMg18mVR3gzktRD2h4B6hMTtAjKEogyhbKS8Kdyk9c9s2wWfzz6U1R5xb+DlrP6y
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(12006099003)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6aRg3CCBJWMxmeMSNCUgWKDe6OdD8+OqIbAI+aumGxKAcSzI3yDGiSlqBVOy?=
 =?us-ascii?Q?+qsyxMrKxPUohzBd7cuGduM18aMDHE5Olt7C/intezYLT86TIdhYcYholVb4?=
 =?us-ascii?Q?nbWRAb/cSuG6WolxlzGzNxJIysqOKiWMyfixvIFfnFSbMIeUQUBPCs06Rvp2?=
 =?us-ascii?Q?mii31pH+PY5Um5Ypi6sVDbD9D17ERLgczpqbMYWCUiqisiSm3o0CJlM7bi8C?=
 =?us-ascii?Q?N2HFYLAGxjbXv5hDcvjAZujfJGGZ7rLrOUQHgO9Dg3+v0L7oc4eeO/mR9LbV?=
 =?us-ascii?Q?Dabhm8ESUU1csGBH0tTjoXsXPOLenMs55BWTYP0jsoCWs1XtSBrOF7jlTgy5?=
 =?us-ascii?Q?NlWpn+aVi5TSg1sgx3fxLdT60a44QnpmDQMcsRts/3m7sP+TDgPXOqKtYzRJ?=
 =?us-ascii?Q?pUndtxiU4tfd8qHk2T3O31usxfUB6kMnNrdQrvFUQrEO9tPViT1IXHjiXdfa?=
 =?us-ascii?Q?VARO0xxSRXzHkVfnJ5GdseySjdgBJuKR7ZcLh/D26yjgiXeC+BcZInVaPX1g?=
 =?us-ascii?Q?LKR9SEZm/gom/Ir6UupDUjB4K+q8a3t5lC6BbX/pAh6ElBAGp+iiQ/ADfQF8?=
 =?us-ascii?Q?U50nEZAE49e4i+/tOASI31TgKHPqYUlWlUUcOmLcOMMLIvvMEXxX54Z86B4H?=
 =?us-ascii?Q?6fZBNa/46ixdh+enPymt5sJGzKODOCP0KU4MPg2qTIi3nUXjk9+4wuUtG8jO?=
 =?us-ascii?Q?tYfZMU/sX5XxRcbfC9vOAWt/MYSUJLyjLjwydPS54hyEgvJdPL2HbH5YAD3X?=
 =?us-ascii?Q?KTqAWPOTW2ErjqtbBk23uxn1vkzdijk1SH9GAypEh7SbTkrysTyxBbO5CyHb?=
 =?us-ascii?Q?4QU9QpYmMUEdGXe860mM9Izw6gCWNMK60JyztikP/gsWEKeboAQoqHxnihmb?=
 =?us-ascii?Q?A8ClhJpVpS2Lk4jVVbtnXGgBF0oE3EDV6LUemVNUPa4gzTqlV7xAHwV+iOt2?=
 =?us-ascii?Q?9W/5enQtaGcr4gl2HG1F8OnFfH/igoT2HkQKt+idmQGS1diY58oz+02Q/ZnU?=
 =?us-ascii?Q?x1v6a6apGvrppi3lV19yIo/fHFsAAle02tKB1Bvtwow24G4W2jMdwAuGb2vG?=
 =?us-ascii?Q?dqz1qYyeYoxsgeo68gD+J02OA3L9nt9M/6xPP+klOSzzti9XFbeVDRcnKZNR?=
 =?us-ascii?Q?gIFd6j83ytWY3jhKQcOdwVBKjxsmo2DxhmnNjbnamE3q9PdwWmsM81x+9pW+?=
 =?us-ascii?Q?5xF/FPhluDFxAsKWi9x1c+tYR+QGal6obal9XjV2R6hp7FScJU714gkL7NiY?=
 =?us-ascii?Q?eDEUpzbn6S8INGvIFvXBPxPyMi+ZkGDDdOwoYRbwh53vT3yU4nIu6Gof7NUf?=
 =?us-ascii?Q?CgVt1R380JDmH44YPRl7NcpqyEvh0JZ5fqk38yqA71+YAJaxAcnpNKKWrk+j?=
 =?us-ascii?Q?n/BCzxIko5tFsNBWfR8ViRiJl6WAW50iRevC0OW6ny94SYprKDIIyU8Vw6DL?=
 =?us-ascii?Q?r1UeVLMhypvmNShJ8v+8zCR7/qF9N21dG5dgwwldgBgIIkU1pffqTZCFZH9I?=
 =?us-ascii?Q?POM5XoO+N3mkNosW2A4F+GxPiJSTst1clwbvLlLaLpWFM7APovcb83hdLTOJ?=
 =?us-ascii?Q?+g8wHqP310xHmBx+WRV95vAyXbo2AiS7zbuj8o1Yt5ERsn54tExdZx+tIfwO?=
 =?us-ascii?Q?WWCKNUf76kuTkHJA7HaBrG7hYJuzhu+tsuFLpRxU+TEbiz+qL4Ky4G7wJTnP?=
 =?us-ascii?Q?TT2ceoJZxnJaw3QWGLY8rRyrYX8uCM39tWcGuL492/HPFWYEVYA4GBMbIcnN?=
 =?us-ascii?Q?HIBB9PDIaQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: e7f56bab-d6a2-4c60-c4f4-08df59e0d394
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:50:26.8600
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LCKBzXjSI56SoNPpR0II5xamza5RTuKsBZTUCKQvWw/wRPUpEgOaLIlwgy8K90q8A+jcwK2OndTFmpRuRvwpupWl5EHysPTap6L2hsGGGPs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB2580
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:51:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252788
Content-Type: text/plain; charset="utf-8"

The patch sets includeexecdir to $(includedir) instead of
$(exec_prefix)/include, but both are the same path for target, native
and nativesdk.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../gmp/gmp/use-includedir.patch               | 18 ------------------
 meta/recipes-support/gmp/gmp_6.3.0.bb          |  1 -
 2 files changed, 19 deletions(-)
 delete mode 100644 meta/recipes-support/gmp/gmp/use-includedir.patch

diff --git a/meta/recipes-support/gmp/gmp/use-includedir.patch b/meta/recip=
es-support/gmp/gmp/use-includedir.patch
deleted file mode 100644
index d27317cdf6c..00000000000
--- a/meta/recipes-support/gmp/gmp/use-includedir.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-exec includedir should be pointing to general yocto includdir
-
-Upstream-Status: Pending
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
-
-Index: gmp-6.1.2/Makefile.am
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
---- gmp-6.1.2.orig/Makefile.am
-+++ gmp-6.1.2/Makefile.am
-@@ -130,7 +130,7 @@ EXTRA_DIST +=3D gmpxx.h
- # but anyone knowledgeable enough to be playing with exec_prefix will be =
able
- # to address that.
- #
--includeexecdir =3D $(exec_prefix)/include
-+includeexecdir =3D $(includedir)
- include_HEADERS =3D $(GMPXX_HEADERS_OPTION)
- nodist_includeexec_HEADERS =3D gmp.h
- lib_LTLIBRARIES =3D libgmp.la $(GMPXX_LTLIBRARIES_OPTION)
diff --git a/meta/recipes-support/gmp/gmp_6.3.0.bb b/meta/recipes-support/g=
mp/gmp_6.3.0.bb
index 1e1884e1114..e7de2db3c56 100644
--- a/meta/recipes-support/gmp/gmp_6.3.0.bb
+++ b/meta/recipes-support/gmp/gmp_6.3.0.bb
@@ -11,7 +11,6 @@ LIC_FILES_CHKSUM =3D "\
=20
 REVISION =3D ""
 SRC_URI =3D "https://gmplib.org/download/${BPN}/${BP}${REVISION}.tar.xz \
-           file://use-includedir.patch \
            file://0001-Append-the-user-provided-flags-to-the-auto-detected=
-.patch \
            file://0001-confiure.ac-Believe-the-cflags-from-environment.pat=
ch \
            file://0001-Complete-function-prototype-in-acinclude.m4-for-C23=
-.patch \
