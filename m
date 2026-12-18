Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.27])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7463.1797587736028945271
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 01:55:37 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=HXTnCocr;
 spf=pass (domain: est.tech, ip: 40.107.162.27, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GStcQnj2XDyCXbAj8wWD1zAbOTjx0HQnVMOEEvsDqnnYWtzPtpw4rQxyWkeLsONjTj30rle6gCHKu7N1FR8RrA3l04rvYxJZj7sMsB2Ls1TEATYSIx8UoeJJ0Xs0sjAxvx8QY0zofE6+X6EuLFRVbMQ9vAa1VKVT8RiJOprsI8z224K5Up5zW2KPu0KB4veAHPu6lga+SqNbGWUL0YXxR7EZnz7eNH9Hp3Zn9tc7hibsYGSI9Y5DcLY4jtY2swvi3keonmho7FJiDu2Xa8jncGDrh3JR2+dLgFR1p8yg81sjpXMcflU4eJWfvkI7EXUO/jNGMVe9V528f0ovr3grLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fDzC4+rHj/q9ZQpqna7WuT0zyMA+red3Vqtb9YyIRxw=;
 b=glkOtuYQ3JRDGQkGqwmuirAdRSRTPweyo3Cm15IyzvIQyqHbiUHK83IrEvaC21fXx0HRVLoMjuDCuPnurlpKuNHrVjI1eAy89Wjc0zSfxVUDSDxMmCr6ThBy7W2wOH6LvvpsRxptlyg+xrCaBZgZ3Bkz1WmdGoGo5YUSq2zMDF83XFeRlJik7u9djDfieItVvreV20iP7CBZPD0BH5xn1Y87SPPEUMJv22O4G0QuBQs9a0tsEW+zk2Jq/PX6urNsnjQerHbH4W6cjqIVzIyV0hPBoJ+BHDRBheoU1ZrfcirH5qLQXMz6a74dQdj4O4fmQWyrI4VNBmU1vdWhR8UiBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fDzC4+rHj/q9ZQpqna7WuT0zyMA+red3Vqtb9YyIRxw=;
 b=HXTnCocrfAUJZ8Bpy9aZecSXG+Y2H3AUpXI+xtZDY+ykYuOY3gWuoc0ah1E0uBh+4aokKqtF4hx+4NrA3kfex4K3rj4snXTxlw+l+b8VjhX5617Mjz1/5R9zXmGOftBjo00JteMDMwprWBCLyOoTkC4/Rv29lPXe07UrWLOZvHCnlA1z0TTRXz4b9hEFicVbsog1ju+DXaJbvANFe74B27i8I8qyS8EtJtA53HqNW7rUTqDL61Ogz5tvm2hdU9qOz6MjnnOOMWVEMsSceSDcD49HVSlDdwH4de5r1AA3Lpw3WWrvvEElpDN2Eouq4BkAKmW+xi9hAN0n48dukA7izA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB2324.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 09:55:32 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 09:55:31 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/2] findutils: run ptest with sh instead of bash
Date: Fri, 18 Dec 2026 10:55:26 +0100
Message-ID: <20261218095526.52237-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218095526.52237-1-jaipaul.cheernam@est.tech>
References: <20261218095526.52237-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU7P189CA0013.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:10:552::18) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB2324:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1e2120fe-f72c-4867-b3a2-2ec148c7c632
request-id: a2336859-b1ee-4ac8-1926-08df5ced0dc7
X-MS-Office365-Filtering-Correlation-Id: a2336859-b1ee-4ac8-1926-08df5ced0dc7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102130727099003|261102123227099003|261022115727099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: XSQ9moQsfLs/oNTez6xxjSge9WCFKgaYTACRj1EP3LFIfPegI9f1KUQHb7eTOIuHXId/9xkwpkS7U9GJHty3ReV5oBqk6YiaOpmOEpGa3pOrrv/sZPMrFRV/UMDE4tElTkQY5ti0EhvyJu7nZEfyoqNgEkzuerBL1XlZiAgxWWBfMK7c92d1BWO+sFYP+EsOW3JkoWgn2lKkBMQB/CzqQMSRf88+COdl/wmFIvzWz5W0Wz4b+UclwivSVuQ3dD6+XPt5jeVFYCbqyJbRGLBlUMmQnvRvj3bPkhthtqV71v4cTRsMWYbYq7UTnAyVX6D9PIOZJWf0NICWaYeLHh86yV/gOX7X2dOVniHr/w/wad3ynokapGvd4+0WO/tvbgO08fvQmUdXl+n8tvGiakBeZTtmJgpm1BqkdzaYLrQpfgqtWtcJ1/GPXSLXQcHfEt9eL5R+YQjZFgE9FOgg+WnquECNcVwf00XODKAyrR2VcKnyUo/YMo6lzOIH+md80+mNkoSCKYcvnGexuQ8/xOC0UH5lYBiM7aewUIqiaNlfu8caVhZeDVNwklOjpYjQ6lQ4GHgXGcV/G0ugPo8RIBg0GBwsxdemL4f8iP6hPfHpGRP9aDaRTJ7Vm25HK8XRErsRsuDdZTjFjgRzEcDtt3WSzl3E75hYX5SmwKqmqWizK14=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102130727099003)(261102123227099003)(261022115727099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4qufYFvQOiai/3CueZ0o+W1wpyBhivk1yrdwMH9RvZn9MAl58S3OY33R0Btv?=
 =?us-ascii?Q?wkN1+WY5bO5H17G002SmFvNE0VKJmvbvBb2eE+h6u6hDFjiksWsJgn5BTjec?=
 =?us-ascii?Q?r7kf3/a0+KzNcCrp8yKEX+t/NwNA+m0m998KBiEHvrF5TnOXJz43xKZpNnDn?=
 =?us-ascii?Q?XOg6L+6z+j1JKTTN14SNn74HCfbdv5wgAes2gNLTMfYSNbfp1+dFG7wnXiaS?=
 =?us-ascii?Q?372+x7AWTktx3X9QWZ0tAl1SjJPC8uLSVws/BAGrFoXmfLTyvhR0xWqqDxA6?=
 =?us-ascii?Q?RRWEd112FoZwDvfk7n0JLfAUtjYnAN/1JvK7Qd9Z7ZGULKKxcP0t02KTGQaG?=
 =?us-ascii?Q?zXeomwot76tg4i048iaeYNDCI7kxwl9YTW6tE4yhY35Req6i5XJqZpGj8fM0?=
 =?us-ascii?Q?2uy4EHf9O+OJkPLfSo2UhfUrlO3khT8FdlOzaTmOtg1VlwhQaHI95cE4HxPI?=
 =?us-ascii?Q?MArs+SjdFL8r7faZ19cowOF5OiSYnxWJzhS17xnVdkd/brxFognKeaOdaygp?=
 =?us-ascii?Q?3KXvndttZIsLqGcZwLQmmeAUNIuu5YB5jjIFyPo2/uPRlJYIrtAbqbKzxYBL?=
 =?us-ascii?Q?y+jKFn0cRH1+djIY65E+1PWedfBZqq3RbXC1ljSPfJ0SIpIBer7GfkFcrUlS?=
 =?us-ascii?Q?ZEoRdvZLohCONsqLfvZ9LIVznH4M3XmNupJkrNCy29vPQH/ZSHEZQJItGRRp?=
 =?us-ascii?Q?YWWYO3Wbu58y6mN9/TNNzrtwSwX7t5vfeackyeUUKEoyvUODboUA8UNYf794?=
 =?us-ascii?Q?k3AKCswOdX+bxujpcb/EJcHCeLZ2OEIc4mrovI81FM1IcW6m2Jq0XLgz+DU2?=
 =?us-ascii?Q?U7m0ldnOdchPwQLkBHzvBev8Jkc4Y/EVMllXbF3EnX/z9CaxcXoZmwl9p5c6?=
 =?us-ascii?Q?xyWl15i45Te1X2qYtlyBspJrqOTPk8z7ja3vb+PuYFfmYxifaJ72lUX76rOb?=
 =?us-ascii?Q?+AFwObDjYYAH+VQPnDsiPFTJAoUBdB7igi7uhzDVpOSps/ENtmaN4Oo6SkUA?=
 =?us-ascii?Q?Wtn3FE6u+rRye6MR87d7sAnKZnrk3nn8UT8jyCdIbo0VT8Egny+Hi8R3/dJX?=
 =?us-ascii?Q?F/1/T6FliBAfD+TvBK/fahE67lLDRp9YVcuuyVxBmbfMsBfQYcTluGwxa9Zf?=
 =?us-ascii?Q?IYdPU4/XQg2RdkeldGRlUgtjhCdvtZd7NkX7gBiJU+b+zM6JHoTMH1lZZcCu?=
 =?us-ascii?Q?nzsnAv/y7KgLhiwQfzt5xkzDK1snffz1KlTCDfJ6zSc/EFsveqmhuXt9T3Tj?=
 =?us-ascii?Q?MpqHAocg3JXrccQ1fZsx7ebxmIdZ8geLVSnt0igUUPruP0OQD9dQZ271PuI0?=
 =?us-ascii?Q?tLzg074FBFMcycq0b2K07MyWBIvSiETMbRaiJprsrABK4vUnpmxYBONp9xED?=
 =?us-ascii?Q?ybbU53o1PJSMAgZktDMhq911WfczTxI9e8f+TQ/EWda5+P/gUY2OirVmflDP?=
 =?us-ascii?Q?KdaTjdWpGG3hQ5XFk5HnjdDxK0MLv3YGJ0FVjF3nFFFCXY7e5R/8pCDdrLWs?=
 =?us-ascii?Q?W8V3wGLb1ASPAZpjQN++FC9xw29RNmRWbHY1oL7mIAfDLT3ypEwkt1xFRXnj?=
 =?us-ascii?Q?rwrD/Pisy9O835pIZ9DrgfqyRuTBB7PhbWKnUSe5h/uDIVbOHiwY5pHGTjO3?=
 =?us-ascii?Q?nuDoIJaZc9+QPASjiYXrwzRl0YN4GFJGgYmTwS8gkrPhT31V6700wQ7UYgql?=
 =?us-ascii?Q?4xZ7YuMV6KOUhP2cuE6XuHX9JoQ06v9V5HldBEcSnupb+SzjbeIVhTtD7a/9?=
 =?us-ascii?Q?Rc7YRB10Bg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: a2336859-b1ee-4ac8-1926-08df5ced0dc7
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:55:31.9341
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Kne0cGaV9pkq84wwxez9V+ocYjg+kxYBrCN0/15AIy10Q1o/IStk2spnLqxMgZzvJOdOd3KfFTWqmtmCG01dW9ZZapKVPZ7VksFiqinglzI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB2324
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 09:55:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253275
Content-Type: text/plain; charset="utf-8"

The tests are POSIX shell scripts, so run them and run-ptest with sh
and drop bash from the ptest RDEPENDS.

core-image-ptest-findutils, without bash in the image: 24 passed,
4 skipped, 0 failed, same results per test as with bash.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-extended/findutils/findutils/run-ptest | 4 ++--
 meta/recipes-extended/findutils/findutils_4.11.0.bb | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta/recipes-extended/findutils/findutils/run-ptest b/meta/rec=
ipes-extended/findutils/findutils/run-ptest
index ea95ab4f4fc..cc623fcc123 100644
--- a/meta/recipes-extended/findutils/findutils/run-ptest
+++ b/meta/recipes-extended/findutils/findutils/run-ptest
@@ -1,4 +1,4 @@
-#!/bin/bash
+#!/bin/sh
=20
 # Add findutils ptest directory to PATH for getlimits
 export PATH=3D"/usr/lib/findutils/ptest:${PATH}"
@@ -12,7 +12,7 @@ export VERSION=3D"__run_ptest_version__"
 export LC_ALL=3DC
=20
 for f in tests/*/*.sh; do
-	bash $f ;
+	sh $f ;
 	case $? in
 		0 )
 			echo -n "PASS";;
diff --git a/meta/recipes-extended/findutils/findutils_4.11.0.bb b/meta/rec=
ipes-extended/findutils/findutils_4.11.0.bb
index aa5313e991e..c5b2dc832b5 100644
--- a/meta/recipes-extended/findutils/findutils_4.11.0.bb
+++ b/meta/recipes-extended/findutils/findutils_4.11.0.bb
@@ -13,7 +13,7 @@ PACKAGECONFIG[selinux] =3D "--with-selinux,--without-seli=
nux,libselinux"
 EXTRA_OECONF +=3D "ac_cv_path_SORT=3D${bindir}/sort"
=20
 # need od from coreutils for -t option
-RDEPENDS:${PN}-ptest +=3D "bash sed grep coreutils"
+RDEPENDS:${PN}-ptest +=3D "sed grep coreutils"
=20
 do_install:append() {
 	rmdir ${D}${localstatedir}
