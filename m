Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.22])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9279.1796127078219381863
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 04:11:21 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=Dm9rr6qJ;
 spf=pass (domain: est.tech, ip: 52.101.69.22, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KtK9iJr7xdLtv/1TUZFJDnXABaBD0YS5jrEzfNlM54LnzAlJdC5aOuW2J2wsCsAn+5wl+RPGrKO+0L+hnCwSE5s1tOVDMYwKBSG9LMKG/Jo1WzF5bY4qO0g3cDi+A4o22GovsjfAmyDuzfMD0LvKwXgrZqRF/Me/cYw4iYgeMcArdQyDUdrZF7Z3bgxbJ+j6Lpueivh3FT3HBAsBztKuxbEjwrEZ3J2w0oDLRj5lGV91oOkQRJvRxCdXS13v9uyricuOtrPlVZN2oWiZUk4FRzScA58p5DvmEo1uoNl7H2X4y5riNFwXJKDvQsw8aWXe4ckcwWorGN2VzC43t7TKvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BdtZZuH6oc1XNixfXLCX/Hh5Qvd4eAIwVSCX7G4OGMQ=;
 b=kIzPHDt6XoFBH5ds4NuTF3Cn724p6oM3+bAwKG7DDaJN6PPBeVCcLkTL+zfEcIPuajrjgrFhuqvkH2UMDYDjVgGI/nZZ55Jt3h91SUEs7XEhF45cPoNd1Y2RTXKEtq+7u3i8CGdnWRhNXw7qwMczsp8nDYaZ8pJgURj+jZ/pwfikCZ8IubE94zn7OxQEwzANGGl54Dcv1uYCT7jV0BJGTgAag7t2Ubau2hA3BEXgj1HKBFdzlyOyKD3nf/vHXJeRQsEpRGv3vKAFIeyK4LszHBwE3Id4EAjRjE1bl8FVlyQzIaOIeG/xcHSo4fsCFvJRfWllzAuWdzLoI3R3JrGUZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BdtZZuH6oc1XNixfXLCX/Hh5Qvd4eAIwVSCX7G4OGMQ=;
 b=Dm9rr6qJyGMhuFJibbdbD/MdeIxBwm10t3ZBciYYghu7XIN43YSDeuXEljDh47hw3IyMU1oQoWhyy8jjaBLv4Ucd92JH+muuL90s8BVZdWGxvXA+f3ldna01pGdjvuDYH0UnBjr3V/+WcNrLU5m1SylP3OkBbgEPiaX36mTfpMEucHT/043tMnL9CQCnV4xOa2WtBELOrNS0bDJF3EtEO6B0DJVCb/53mzpBWbyuXKfiwp7TTsq5pdGFepsrT84SUPmmMVbvUQqTaWDH6OCPCH8GJzatWLZz0IsQxPfMm6sPyzoun+8sSOh6/utj+IpJdHzzmoMb8mUGxv4w4W5RjQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI1P189MB2535.EURP189.PROD.OUTLOOK.COM (2603:10a6:800:1c1::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 12:11:14 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 12:11:14 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/7] dhcpcd: replace INCLUDEDIR patch with CONFIGUREOPTS:remove
Date: Tue,  1 Dec 2026 13:11:02 +0100
Message-ID: <20261201121106.51697-4-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261201121106.51697-1-jaipaul.cheernam@est.tech>
References: <20261201121106.51697-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZP195CA0002.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:5bb::32) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI1P189MB2535:EE_
X-MS-Office365-Filtering-Correlation-Id: a417048c-7c1e-49f8-d419-08df4fa4322b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|260925022911599003|260925021311599003|260925021911599003|56012099006|10067099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|261009223027099003|11063799006|22082099003|18002099003|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: w8iZIjdvvDcTCp+N7nZmqEKsjqZ3XbyUGYm9cc/NbHuYQHwyPTg8sF1SuYtHfbvFSpVaoR/2O1BKoCB+dhhhLQbTlRcWtDtvfVeNTp4wlyi3eXAKYAA1TsDe/Vyf42xD+zc8DAqDGuB0Y7tjpZgAz14XlyvdsPaNYXC2BXzg6U+AVxvz5OSHmJHPzAvVwaviL8r8VVmLKtvj5XJh67nlDP7G7xXcZYU+HMCvf6vSjCUlWUmQceGvX8tU5adxkFmM44nEb5TjuABKP2ujATjXCjpLTof6xV/Fptj8HfikH8G4zUz650yzzjbnNHjNhJyv8VRJSmdldXVejUHnAdFlHdysy6XePRMSgXH0YAUgdCRpNitKg9A7uiZ+wYvMo0ZBuBsVD/PczuZJqyU3+Dryd92by1ID1ND9H2fUtNN0+O4Lb1rjye7FjlZqY+b9irASbOPxFRIMziv0BZ/J2sAwSdDXmh5casZDh7AM/E8dBgFFH7rbY8Gj/C+Ds6uGXfyI1R559lkytNL022+V2RfZeso0BozNTmTXDb1P3bfEPHX6y1rMeLkL2lmneRvyQeFWdFGEwWFLZ9tguvm9BBgrjU7wvdzAAY+CjyRhM/xfi89PNvMwTBVclaW88bQkiVLgFdOuzQ8blzez3Sc3aYAsM/YLjuJ+uYqI+PHKFDvA8+I=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(10067099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(22082099003)(18002099003)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nIIDI9LjDfry7RuI480Qw63ASVciGJcQLEih5MILyoYQICqmdKJIWQdIPTR9?=
 =?us-ascii?Q?26/Z1p5Xxwvr5mJKr0NOnnvD4oFq7HvUD8j0eupSHH9hCRfKFdGLLstBP2YD?=
 =?us-ascii?Q?BK9cxDBtWMpCRwzJ3jiwvoeebd3592jyzWTnrriEaYSml6DH1Cy5d0jM7WXt?=
 =?us-ascii?Q?F3olbHHkI0fWiTDKBFUxD3KNFSUOlmAqOQ+W97QTOzh6E7d0IdwK2gCvd7ZQ?=
 =?us-ascii?Q?jv5HuryfuR5I5SIkM+fCdkJ8lMfMeBGo7uqDhyf7KMsLEobCaRlAXYTadiF3?=
 =?us-ascii?Q?qEju7Nt4RB+kf086M7RteocT8SFYxpjAx8/EYz8UvRvAzKgYO02wKZDZnsYv?=
 =?us-ascii?Q?w91LFIuYFbv4Zc8FgxWcb41mYCBCpTBjxZenPgEZXbtRz+PyUrviXEsH6D37?=
 =?us-ascii?Q?FNyDQAicfHtpuYBAqUUfNr/nxj+0i3BjH3QubmAg1odzZQC36GtKjpPOAUFD?=
 =?us-ascii?Q?SY3cIeqGBmS/me+fMhBo5sJ6Wl5gZbw2Tk+/WfY1UfNBMstsvTu1cCCrkPeN?=
 =?us-ascii?Q?b/8laAarPkkhgl5FnLfwuRhY2lgOhQUUANOGoIkccJz3jWNv7PBC/LRoTbWI?=
 =?us-ascii?Q?7lypz1bBVPgyjcp52m40rb/7qwdk5VrMLAmTAt1aStfoA22ZufFX8fk3JLGo?=
 =?us-ascii?Q?0B/ACS9RQbn0JZAgyxJL9Fi/23Zrku1KkORrzGAstxpwqHhhztxmx1OXcpjC?=
 =?us-ascii?Q?ptfvtT+cwUx9DiWR66RAjcIviiWRmDNFdxxHx7AkP/pKB2g80JSGFoVRuduz?=
 =?us-ascii?Q?9sAkQN+abS0P9FMcVv8mccX4atorzoDqjT5jZ8/Y8s3fuBWBVCtLvaL7Q+ub?=
 =?us-ascii?Q?5fO746dVL4cS9XFbhpQlYw3QTzmtvINGo8n5c3IcQO8TjZWu7PjJw7ucG+10?=
 =?us-ascii?Q?yA0kYiQQCP0dqsQeN37V0+g95KL2zIr6WcLkdbiATDUy0V52gUIHI7Jf+nCG?=
 =?us-ascii?Q?772/zK641fASRtOp9U43C5G6YqBUJYQfWW0BHFaugTLtscYRYBHtfkkmQKHB?=
 =?us-ascii?Q?DxgHMdkyN+E0OipHu73aBmYklu8QG/89Ecirg7UVcIKwRTp09A+YnFA7eF6c?=
 =?us-ascii?Q?frtZnsNz0xg6PLW3PAysk6li416Lj+LLPANlhZhk1s1sqp8nE+xLyGfH5Uzs?=
 =?us-ascii?Q?7IxAKCzBOGnF6KNcXowzW8l6M1CwwDv4+Yh43A4nlbtzYiTAS8MRzqcbzCa2?=
 =?us-ascii?Q?Zj9chUBw0znVU4venrusm96AzTtSHcHFF1XRAz1SxczRsDj/i7Dp74odTDjf?=
 =?us-ascii?Q?8fQLZzeECK3/x16tzfVdmyuGDBKVIB93Fkh9A6N7lnJVJ5J7QAm+faOnPxax?=
 =?us-ascii?Q?zwNY/+O52O8EOvrdgjd6BotRAzGHdqV0IM8m8I+kKQM7d2oRxRIJp8ocOBnp?=
 =?us-ascii?Q?s3T5b4fl13qm90gEC/AIuaM63TSjRPbhTh3hp/p7xVej4NpEiJv0TYdV9Gnj?=
 =?us-ascii?Q?D/W2dS5X1J6PabRAr701U9cmcYcbRJhFgJacgOa9yxIYY3Gp+K59l9G7uchh?=
 =?us-ascii?Q?06sETmbzKDTFcLCz3lA5QJq40OMjyZRvDZCFDH2XjWAa3rxddS2+WuM7Wcmn?=
 =?us-ascii?Q?GhepeZHakQCpe94qplZvAW5DDpEuD4kbC3qknMUIPpkJV1QzK+SGKdp07hH4?=
 =?us-ascii?Q?SWS8WAnrAo4R85mAkcK0w5Oi4uuHsU4P9GOfojmAkkBddrhVz/ZqM0GS3Zts?=
 =?us-ascii?Q?HH7Pj1UJBLIYC4cm2aqpGqBvbhNSLIZMvH+jV9Mn9lGUgpcZrRCbegzwPTcg?=
 =?us-ascii?Q?lau4zCtxlA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: a417048c-7c1e-49f8-d419-08df4fa4322b
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:11:14.6465
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ldPllHcwiPP4ukMcoczXU25+9Og9wAmFeLtmlRmzUvR8nBfcZ48QkeTNowCPZYwkIW6R47xqdyQBDGqHj/fI9A2T72cAakZwugpe2JbMjIg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P189MB2535
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 12:11:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251716
Content-Type: text/plain; charset="utf-8"

dhcpcd's configure turns --includedir into -I/usr/include in CPPFLAGS,
pulling in host headers during the cross build.

Replace the long-pending patch to configure with
CONFIGUREOPTS:remove, so --includedir is never passed. dhcpcd
installs no headers, so nothing else depends on it.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../dhcpcd/dhcpcd_10.5.3.bb                   |  4 +-
 ...e-INCLUDEDIR-to-prevent-build-issues.patch | 42 -------------------
 2 files changed, 3 insertions(+), 43 deletions(-)
 delete mode 100644 meta/recipes-connectivity/dhcpcd/files/0001-remove-INCL=
UDEDIR-to-prevent-build-issues.patch

diff --git a/meta/recipes-connectivity/dhcpcd/dhcpcd_10.5.3.bb b/meta/recip=
es-connectivity/dhcpcd/dhcpcd_10.5.3.bb
index cbd63d38dd..2996600d30 100644
--- a/meta/recipes-connectivity/dhcpcd/dhcpcd_10.5.3.bb
+++ b/meta/recipes-connectivity/dhcpcd/dhcpcd_10.5.3.bb
@@ -10,7 +10,6 @@ LICENSE =3D "BSD-2-Clause"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D4dda5beb433a809f2e0aeffbf9da3d9=
1"
=20
 SRC_URI =3D "git://github.com/NetworkConfiguration/dhcpcd;protocol=3Dhttps=
;branch=3Dmaster;tag=3Dv${PV} \
-           file://0001-remove-INCLUDEDIR-to-prevent-build-issues.patch \
            file://0001-20-resolv.conf-improve-the-sitation-of-working-with=
-.patch \
            file://dhcpcd.service \
            file://dhcpcd@.service \
@@ -49,6 +48,9 @@ EXTRA_OECONF =3D "--enable-ipv4 \
 USERADD_PACKAGES =3D "${PN}"
 USERADD_PARAM:${PN} =3D "--system -d ${DBDIR} -M -s /bin/false -U dhcpcd"
=20
+# configure adds -I${includedir} to CPPFLAGS, which breaks cross builds
+CONFIGUREOPTS:remove =3D "--includedir=3D${includedir}"
+
 # This isn't autoconf but is instead a configure script that tries to look=
 like
 # autoconf, so just run it directly.
 do_configure() {
diff --git a/meta/recipes-connectivity/dhcpcd/files/0001-remove-INCLUDEDIR-=
to-prevent-build-issues.patch b/meta/recipes-connectivity/dhcpcd/files/0001=
-remove-INCLUDEDIR-to-prevent-build-issues.patch
deleted file mode 100644
index e794a45c33..0000000000
--- a/meta/recipes-connectivity/dhcpcd/files/0001-remove-INCLUDEDIR-to-prev=
ent-build-issues.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-From 02a0719e8e025ac2e922dcc48060137c9795cc3b Mon Sep 17 00:00:00 2001
-From: Stefano Cappa <stefano.cappa.ks89@gmail.com>
-Date: Sun, 13 Jan 2019 01:50:52 +0100
-Subject: [PATCH] remove INCLUDEDIR to prevent build issues
-
-Upstream-Status: Pending
-
-Signed-off-by: Stefano Cappa <stefano.cappa.ks89@gmail.com>
----
- configure | 5 -----
- 1 file changed, 5 deletions(-)
-
-diff --git a/configure b/configure
-index e90c30b6..2cae67f1 100755
---- a/configure
-+++ b/configure
-@@ -29,7 +29,6 @@ BUILD=3D
- HOST=3D
- HOSTCC=3D
- TARGET=3D
--INCLUDEDIR=3D
- DEBUG=3D
- FORK=3D
- STATIC=3D
-@@ -93,7 +92,6 @@ for x do
- 	--mandir) MANDIR=3D$var;;
- 	--datadir) DATADIR=3D$var;;
- 	--with-ccopts|CFLAGS) CFLAGS=3D$var;;
--	-I|--includedir) INCLUDEDIR=3D"$INCLUDEDIR${INCLUDEDIR:+ }-I$var";;
- 	CC) CC=3D$var;;
- 	CPPFLAGS) CPPFLAGS=3D$var;;
- 	PKG_CONFIG) PKG_CONFIG=3D$var;;
-@@ -358,9 +356,6 @@ if [ -n "$CPPFLAGS" ]; then
- 	echo "CPPFLAGS=3D" >>$CONFIG_MK
- 	echo "CPPFLAGS+=3D	$CPPFLAGS" >>$CONFIG_MK
- fi
--if [ -n "$INCLUDEDIR" ]; then
--	echo "CPPFLAGS+=3D	$INCLUDEDIR" >>$CONFIG_MK
--fi
- if [ -n "$LDFLAGS" ]; then
- 	echo "LDFLAGS=3D" >>$CONFIG_MK
- 	echo "LDFLAGS+=3D	$LDFLAGS" >>$CONFIG_MK
