Received: from PNYPR01CU001.outbound.protection.outlook.com (PNYPR01CU001.outbound.protection.outlook.com [52.101.225.55])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12332.1796633635637902027
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 00:53:56 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bmwtechworks.in header.s=selector1 header.b=tIb1gdcT;
 spf=pass (domain: bmwtechworks.in, ip: 52.101.225.55, mailfrom: upstream_ip-sk@bmwtechworks.in)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YPQAd4ImuIGJb/Ku5ee5QU4ISNdswAM8zGrBKSrA3QKcOpyfMsOpLDVEuK5+CDwtrM1B36SIZelrafKxAcIMbm3SmHKS7PFxhm4LjEtWr3hh+bzX3buXYgPMXFowFgSgG3/fbpA+UL+5QYhD/0rguqLeuZ3Vi8NqCteFMbfpCMr5HOlno8QwNydvSDy0Ge6wQobbn5YKFz+lJVpwHzu7sIq9M1FTmnRYOAq5hh4lGiwp037fRMxW6psbpP21jyAjxh218hBEUKRg3agFLhkuiSwb8evK/zFjQpTlucHbJ8pJhbhIjexjNY8+adiY3useFswT0AT1sjK12Q9llayLFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l13X8IJ75nAUN3n73rYWmSUCiyVL662Arx3EPY5HFSk=;
 b=NNdoZxXSwKcykcBL2mq8TyAlnJbMgy2MHLjvbh/bUnf6nuX0UJuzR4m2AdTSvSopKYsMfN0nme9UyOovCUCYxVAWC1xZfWzu3aX0x1tjstpUGyZxjPDBZ7BJhwvSfniZGUF2BUavLgTa2vVChsc7v8F3p6+m06ZwNzL/QNqBlntx2KKzhh7rJaruLFdAAZm8FycGXiaRYa5nXUqsYruzPwUN/Og5g6KZDK7h863CIMhpCuizG3qsVv9tIDVqqSDiIMhcb8v1C/7KlXx77puTQqNHjOjJmJbUvKuMaE8YoZu0nPPJQ1pdcpKkAz5gLxDDwhOuA9hxdLl5TA8AYNZ69Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bmwtechworks.in; dmarc=pass action=none
 header.from=bmwtechworks.in; dkim=pass header.d=bmwtechworks.in; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bmwtechworks.in;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l13X8IJ75nAUN3n73rYWmSUCiyVL662Arx3EPY5HFSk=;
 b=tIb1gdcTeM8Qv+MX5iuUTuaiOWVMqLONv6CCDye83IqVb1pmP+Z/9Q9t0bjByq+Na8vf8/mfOVnqtqsXHcLm4ODnsQ/aOsda12JKBWczNHGPaN1ArVsfUN5I5LzSxUJZvUYXLyfEaGF44lOk+eaXZ7tjPp9kNEHmuIjVPFKStcMG+M7JcKRnAz/jtCh/RulKAGVYMwqA7hDW28hTxK6Qb6vuz4ZRjiRut8jzU4v5hoFSrFNAcx3iTzT/EKyOUGKlUWh5/mndbBcpFYfcAQTna2QCtyembinp4nMH5KCFok8sHd9PkTdh4b8ZUroZ7v4jlD0Aj6vdbwZEAh0XGLU/DQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bmwtechworks.in;
Received: from MAYP287MB3754.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:148::9)
 by PN6P287MB5025.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:300::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:39:24 +0000
Received: from MAYP287MB3754.INDP287.PROD.OUTLOOK.COM
 ([fe80::ef09:5a67:49d7:9504]) by MAYP287MB3754.INDP287.PROD.OUTLOOK.COM
 ([fe80::ef09:5a67:49d7:9504%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:39:24 +0000
From: Sana Kazi <UpStream_IP-SK@bmwtechworks.in>
To: openembedded-core@lists.openembedded.org
CC: Sana Kazi <Kazi.S@bmwtechworks.in>
Subject: [oe-core][master][PATCHv3] alsa-lib: Add ptest
Date: Mon,  7 Dec 2026 14:09:08 +0530
Message-ID: <20261207083908.1297517-1-UpStream_IP-SK@bmwtechworks.in>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: PNYPR01CA0043.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:25b::15) To MAYP287MB3754.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:148::9)
Return-Path: UpStream_IP-SK@bmwtechworks.in
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAYP287MB3754:EE_|PN6P287MB5025:EE_
X-MS-Office365-Filtering-Correlation-Id: 0cbb65bc-0149-47db-9ddb-08df543d9897
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|52116014|23010399003|376014|18002099003|55112099003|38350700014|260925022911599003|56012099006|260925021911599003|260925021311599003|261026140227099003|261026130827099003|261026121527099003|261028144727099003|261022115727099003|261022075727099003|261022105027099003|261022113327099003|261021123027099003|261021130227099003|261021121427099003|261021135927099003|261102123227099003|10067099003|261009223027099003|11063799006|6133799003|12006099003;
X-Microsoft-Antispam-Message-Info: 8GxLBqPIsH7cIIRpmiF0T6n4Th3RyfUsRKpRNE+5pG12Vze52HTrHvOw/HGbCaBiPxa4cvG5+rp2GTzPxaZfHouA1TgExchGALjAf6D3R/uf8OKSsix7b4AMeWs8ETRvdSSwDJ7DBZAGCxkdYh2LKqcajrVolaplsYIdVPvkCUWHGaHfLGOlS6hbPaPz00ys/tokvnlF2TgppCQQwa/6hRYqU5I3X3kVbN5OD3GCDzr4sy/GKA+7ECBCCIllRl2PT6c1OOmeMFiL2NsHZoRRQ0eQP4wOlJPdYdv4ZaCvZ787XZ5sWuP2/E3IkdUYC+KogAgtFlqOZQX4DYSo2ul/rrH+GWapL8kmevwvzY+bW/Nw759X+515MDVYDSKWcgxq6dlO/C7fVaJmvsHf8skQSNxGnj+3+G65VHnxXhSVkh6/e6feCRbKwWGSSPCq2AEsJQuG9yt+kwhAKMII7RLc3tqATO51L/gh/eLzlVj1u2OU31aExOXiD2jEUrArcTq58Q0yc1oRxC7fzdZRjV5kfr1YZ2FIZJMFgowmhN1Ku/I/Wxwc4pllVjEgMGEaFwaoMwgIuoUpkdHTvVrFx8l60+1iJagdtY2UZyUm7Gzxx8lHo+GHjL0ZMmtzpElugW+URMZM51b+ALqgzXLrFA2MFXrW2LrCzEM/QgQiGfbDGZo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MAYP287MB3754.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(52116014)(23010399003)(376014)(18002099003)(55112099003)(38350700014)(260925022911599003)(56012099006)(260925021911599003)(260925021311599003)(261026140227099003)(261026130827099003)(261026121527099003)(261028144727099003)(261022115727099003)(261022075727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261021130227099003)(261021121427099003)(261021135927099003)(261102123227099003)(10067099003)(261009223027099003)(11063799006)(6133799003)(12006099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Ks+DlenEj9wNyuwQNPVjifYtOKlLCLvfVvOHzjsXPr9Bi1nO1cHtGyLqjefo?=
 =?us-ascii?Q?EtnjXg9anlYHt7Lt9pIST8UXYfV2hnih7LY76H4wDt1fUFy8YVR40/YGD/ri?=
 =?us-ascii?Q?8xUvRDS3vytFiCABfJ3v8oPGQb5UW8ZDieFQxFRbqIS41egkpYlYFn/SsENN?=
 =?us-ascii?Q?9+TdHjLjsizuN5TKF4vXs9fkZEuF7ZJKdfCJui3i8CxNTt7uZUDMDZnpKW0H?=
 =?us-ascii?Q?UhFbz6Jd4xGV1iHIfG4TjmEXmkiLK5Q4iVjj1vH/cPQ1JpTfKvbrLs78wPlv?=
 =?us-ascii?Q?PbwWhXo3+25sYWzgedjLtM07pLjiXF+d4+0fDTFn6aHBOWwYw5Ltze6EjpmZ?=
 =?us-ascii?Q?737+ipuwaS6n0OI6OmFQ+mpUcSJsQXJi8+z94jhi9J7sxSx3rQjV9x03HY8t?=
 =?us-ascii?Q?rC0IEZDKw5pj+LbyEmxqmKgtxrKZw8HMMUNPYYGuHrX0V4O/PAO08iuFjB8w?=
 =?us-ascii?Q?A/l+Wsr5Aw8ja5j50ZI2C3/j0MZoNUvU6Tz9gbZBzHat55m1EPT8DnVI/EJJ?=
 =?us-ascii?Q?2NF24iLKpsXHPwiTfMiE5fcEfX9iMdLQimNusasY+x7IvH+cm7bulCnv4nzn?=
 =?us-ascii?Q?x4xo+6E4jPbhrQoy2IAyk9YnPG7oaaWmwgDbKUB1QW1CWxtdl89fozQ5Lz8n?=
 =?us-ascii?Q?VdBaMphr3QEmM9AiUQlh0wxma/tYABpAa70AfbxnIHuY9x2FiHLdllzv/2s4?=
 =?us-ascii?Q?Zc3/XzqewF+rjeQwn1BekQAB6smbEGynH3lrtxA2XGIptdGYuk2YnHALg5CH?=
 =?us-ascii?Q?xEekevQSWHON14KqhSHF3s4PvOGzLUFG8qAdCimtn0cH+5dpC6VP08BUcm0J?=
 =?us-ascii?Q?cRxCsksiX6y/1mzdhGUaHwRRsRbPDnVjGy0M6XtdNy6+w1DNrsQiwWKIs++V?=
 =?us-ascii?Q?9mfUt93E4YIfHnRpEkmRvvKoCGq+XDy6BJlYVMdSiF4PjjNwe3fBUFNpg46Y?=
 =?us-ascii?Q?WSu7uewbbbw/2dofWDvKMkpJZ6WFYy/yTDlpUiLjq+upITv5JfdiKoVnglNa?=
 =?us-ascii?Q?mM1Tq0A8w1KsHyEamSN30tlAJOt0+IdHnPxtE/W7yjTWNv1L/xSCKnlNziDr?=
 =?us-ascii?Q?WDGD0B98HDQLd1HiqsMXCoYd9Q2vnjyA9jOQwPP1UOdaQhBRfuZJB/MtHXXp?=
 =?us-ascii?Q?Ptr37bsJr5zVKwnTPWnSiaNTuUYzV41VbkzMOdDhYo/Kb4xy15xpx7oTH5Oj?=
 =?us-ascii?Q?NJGlQeM0HODvWGTw1ApjIbFn34YIdADPI0ZaFcJiV+xF4p9Bdhqfc0GPgCDJ?=
 =?us-ascii?Q?Q16anpDQ93wIFT793Q4HxYYGszoWFA84v3MuJrGXXy3GR1x3FfWdHp1xXRjT?=
 =?us-ascii?Q?uqAfys36rIsxo7YGqdI84OC0YUhS40/Fym+Q1ERpuAujKwi64tTennjvZVfQ?=
 =?us-ascii?Q?VzrBhRnIp4bBPlLGmITIONWZzLpMxbrqhQhYRUlFQV/IT1CRrpsf0j48q1f5?=
 =?us-ascii?Q?MxHRB9Fl7VmSs+IBqGO53l/MVUfeJ85GRgE5Fr8ibqF1jCspurQOhioxmrmE?=
 =?us-ascii?Q?1tU9QYVYMg1lnAwcuXApoLrhGZhiYIHm8M2ydmLii+655vgX3YrGDNzI5j30?=
 =?us-ascii?Q?GRIxAwkCoBv0gBEQV8+8asF4qz1MmTWpPypk8rIYEsxzSCJhRhW6OFQvYNRy?=
 =?us-ascii?Q?kgXM1ib1rFnADYZNgDg2mlpSIQn7lgOivv3xiLr/eMXX29FAbSK1FqtI0kdw?=
 =?us-ascii?Q?srmN/76OPGV7ek3/eYLETlQOJk4ixlpuwpz6Tg1bUVcd2HgrjC31Jh49eNwa?=
 =?us-ascii?Q?IM7ThJphPk9cDERzGCfrEtTVcnuxr4Y=3D?=
X-OriginatorOrg: bmwtechworks.in
X-MS-Exchange-CrossTenant-Network-Message-Id: 0cbb65bc-0149-47db-9ddb-08df543d9897
X-MS-Exchange-CrossTenant-AuthSource: MAYP287MB3754.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:39:24.2953
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 970fa6fd-1031-4cc6-8c56-488f3c61cd05
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HLKd9r+yA9tCHDDc36K09EgKexgwa3toxY4Racc3Dy3/nVamkZQe4JaAqNLiSu4qOIvCDsXxPt9na5DW18A4Sv55WgjlyYuj/KGA1WJlb5U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN6P287MB5025
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 08:55:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252177
Content-Type: text/plain; charset="utf-8"

From: Sana Kazi <Kazi.S@bmwtechworks.in>

alsa-lib is a user space library that provides audio and MIDI
functionality apis for simplifying application programming
and provide higher level functionality

ptest executes below binaries on target:
1. config
2. control
3. client_event_filter
4. midi_event

The rest tests (pcm, seq, rawmidi, timer, latency, chmap, audio_time,
etc.) either require real PCM/sequencer/timer/rawmidi hardware
and hang or fail without it, or are manual CLI tools needing
explicit device arguments, so they're unsuitable for unattended
ptest runs.

Signed-off-by: Sana Kazi <Kazi.S@bmwtechworks.in>
---
 .../distro/include/ptest-packagelists.inc     |  1 +
 .../alsa/alsa-lib/run-ptest                   | 16 +++++++++++++
 .../alsa/alsa-lib_1.2.16.1.bb                 | 24 ++++++++++++++++++-
 3 files changed, 40 insertions(+), 1 deletion(-)
 create mode 100644 meta/recipes-multimedia/alsa/alsa-lib/run-ptest

diff --git a/meta/conf/distro/include/ptest-packagelists.inc b/meta/conf/di=
stro/include/ptest-packagelists.inc
index 6c8ff85fd0..b597ad6675 100644
--- a/meta/conf/distro/include/ptest-packagelists.inc
+++ b/meta/conf/distro/include/ptest-packagelists.inc
@@ -5,6 +5,7 @@
 #
 PTESTS_FAST =3D "\
     acl \
+    alsa-lib \
     apr-util \
     attr \
     avahi \
diff --git a/meta/recipes-multimedia/alsa/alsa-lib/run-ptest b/meta/recipes=
-multimedia/alsa/alsa-lib/run-ptest
new file mode 100644
index 0000000000..dcf44e9fa9
--- /dev/null
+++ b/meta/recipes-multimedia/alsa/alsa-lib/run-ptest
@@ -0,0 +1,16 @@
+#!/bin/sh
+set -eu
+
+# The list of tests is substituted by do_install_ptest() in the recipe so
+# that it is only defined in one place.
+for t in @TESTS@
+do
+    if "./$t" > "alsa-lib_$t.log" 2>&1
+    then
+        echo "PASS: $t"
+    else
+        echo "FAIL: $t"
+        cat "alsa-lib_$t.log"
+    fi
+    rm "alsa-lib_$t.log"
+done
diff --git a/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb b/meta/recip=
es-multimedia/alsa/alsa-lib_1.2.16.1.bb
index 30a5d3bb57..8f5732dc5b 100644
--- a/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb
+++ b/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb
@@ -13,10 +13,11 @@ SRC_URI =3D "https://www.alsa-project.org/files/pub/lib=
/${BP}.tar.bz2 \
            file://CVE-2026-90781.patch \
            file://CVE-2026-96674.patch \
            file://CVE-2026-96675.patch \
+           file://run-ptest \
            "
 SRC_URI[sha256sum] =3D "f740db7f488255944ffd4428416ee3390a96742856916433df=
468c281436480e"
=20
-inherit autotools pkgconfig
+inherit autotools pkgconfig ptest
=20
 EXTRA_OECONF +=3D " \
     ${@bb.utils.contains('TARGET_FPU', 'soft', '--with-softfloat', '', d)}=
 \
@@ -45,4 +46,25 @@ RPROVIDES:alsa-conf =3D "alsa-conf-base"
 RREPLACES:alsa-conf =3D "alsa-conf-base"
 RCONFLICTS:alsa-conf =3D "alsa-conf-base"
=20
+ALSA_LIB_PTESTS =3D "test/control test/client_event_filter test/lsb/config=
 test/lsb/midi_event"
+
+do_compile_ptest() {
+    for t in ${ALSA_LIB_PTESTS}
+    do
+        oe_runmake -C ${B}/$(dirname $t) AM_CPPFLAGS=3D"-I${S}/include" $(=
basename $t)
+    done
+}
+
+do_install_ptest() {
+    names=3D""
+    for t in ${ALSA_LIB_PTESTS}
+    do
+        name=3D$(basename $t)
+        names=3D"$names${names:+ }$name"
+        ${B}/libtool --mode=3Dinstall install -m 0755 ${B}/$t ${D}${PTEST_=
PATH}/$name
+    done
+
+    sed -i -e "s#@TESTS@#$names#" ${D}${PTEST_PATH}/run-ptest
+}
+
 BBCLASSEXTEND =3D "native nativesdk"
--=20
2.43.0

