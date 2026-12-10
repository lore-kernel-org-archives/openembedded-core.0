Received: from MA0PR01CU012.outbound.protection.outlook.com (MA0PR01CU012.outbound.protection.outlook.com [40.107.57.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17559.1796896667232034226
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 01:57:48 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bmwtechworks.in header.s=selector1 header.b=Uvr4dfZC;
 spf=pass (domain: bmwtechworks.in, ip: 40.107.57.4, mailfrom: upstream_ip-sk@bmwtechworks.in)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n5tkYZGhl6B/03OpDtg+5VNI/Rb9zsC8Q/x0QEbb7XeSJ1QFzOFT5K0U01Ww2FCF6cSs13BTNVVRXNcrJCLxIycFkkqoTR7WGWMzav0dJo9B4CPQ808FuevmSm9smBCm8lORkHJzXm1Uj5AYcV5sgE1pH3H/metHYvTFmSynzvEpB+Fwha6iaECbUpfNqmzvKusMaWZ6eal6w2Ae4weerOxXVHzflBoKZ/CvsXPQkLM/bfUW0dJKwam0LqS8pS4akXWb2QAxUu/p9OnMdvqa1vC2nb47yU5ofOa+u+AbbZ+en7XF0a8tpbAkYtzCx86XzvjR0bwPEyY8hKgGcP/Z3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yGHWn9V+Huk+jR3eF2z294NBzNgQBId/10rsDs8SERY=;
 b=K87tPObIdCqKrLXe1Nv1rVBeK3M9C3SnR48hzhDt/l71BQT3pu3U8iUCRtnZHPDIVYMYcVXtumEY3ZpTnexHk+pLUw7+7ByRtyX3/UMtWa952rgv4LpCj5ywyc8k43SMzruJwI9sJk510Ibaq0kGF1u9uDUfx86R0si0IDEA5IFffsuUM5DGY16JWGxTGw81JpMw32TOTwwt1RGTLCfv2oifKuehHKL7xJcxnMypnIBM48dr+H5oUJPGI3rkb9snQ4xe4R8Inyod45mcAPeURSvE/Zaz94ZyTDuPTBQMtYXCYQerB6A4oB9NgFjKUt077jetQby9w7enJBjPJkKJAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bmwtechworks.in; dmarc=pass action=none
 header.from=bmwtechworks.in; dkim=pass header.d=bmwtechworks.in; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bmwtechworks.in;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yGHWn9V+Huk+jR3eF2z294NBzNgQBId/10rsDs8SERY=;
 b=Uvr4dfZCPKKqMqAUYSTpurFMbLbZOjMN6WLmER/wUO22GcTrLMeYxxI90CWr1uSS34RGqMWMDXRHAjVglawfb5m1KEOqHE6/9ecbyDO2vuJsQKu6iqk8b7CegDR9n24IdmZq6S3iKWJsQg+511GZDywAM+jn30dPlMviC58vx3Mm87hvgeAq/6EEhE8mAVDrdDuD1btIs7AZvllOM95kaVG+YndMG5W1bzQEVOl++P7SCgoxIWBsDoWZKVdH4+RczHuXKjt5l3HwduTy0VzVrKJjC1rmNdpBgNnVtmYkavxlssNfQRKUBXKE5LyXFH/kLQiVNjXFL/gos9Fnfj3BXg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bmwtechworks.in;
Received: from MAYP287MB3754.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:148::9)
 by PN2P287MB1503.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:1b4::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 09:43:11 +0000
Received: from MAYP287MB3754.INDP287.PROD.OUTLOOK.COM
 ([fe80::ef09:5a67:49d7:9504]) by MAYP287MB3754.INDP287.PROD.OUTLOOK.COM
 ([fe80::ef09:5a67:49d7:9504%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 09:43:11 +0000
From: Sana Kazi <UpStream_IP-SK@bmwtechworks.in>
To: openembedded-core@lists.openembedded.org
CC: Sana Kazi <Kazi.S@bmwtechworks.in>
Subject: [oe-core][master][PATCHv4] alsa-lib: Add ptest
Date: Thu, 10 Dec 2026 15:13:03 +0530
Message-ID: <20261210094303.1470619-1-UpStream_IP-SK@bmwtechworks.in>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: PN4PR01CA0085.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:2ae::6) To MAYP287MB3754.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:148::9)
Return-Path: UpStream_IP-SK@bmwtechworks.in
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAYP287MB3754:EE_|PN2P287MB1503:EE_
X-MS-Office365-Filtering-Correlation-Id: fdee4f1c-a9f6-462c-12dc-08df56a20128
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|52116014|1800799024|23010399003|18002099003|55112099003|38350700014|260925021911599003|10067099003|260925021311599003|260925022911599003|261022115727099003|261022075727099003|261026140227099003|261022113327099003|261022105027099003|261021130227099003|261102123227099003|261009223027099003|261021123027099003|261021121427099003|261021135927099003|261026130827099003|261026121527099003|261028144727099003|12006099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: 0FjORs0Ewzjaf4H7RUlsB5/owGQQJJP4v277GtrWGqWDDueCvm9yE+qbDZq7H19OQyj3pVYHfV6vYP7ztNlqbDvr9SlQv5e0d45eM9uNvx9MjkIImNp11uHVQDFPWzPC7v042ZlsxZNrE+ufigCdrFs+gmFVR/c1I4mall80BhL59HQkDwZ+l3BKaoy7nkVM+usZ7VB4sYqJWXRitTCIjbwS/5YoaAkL0McvxRSzVF/ZcEQpax1GeeLaJCvYFwsi+xyEKCHs+dGY82bYzfw0eOEth5S1En+ANoawod0yA+P3EKJEiw70q+nB/O8yFCbH7RI8Ea+PzqMTBwhtuBLKnTR/bg5COC0PSp3+qW1AYhHvtVy/ChLvCyxxbq6Qu46nLmPiPj/L4cBEHadMnU2lrupeLxA2VZPDeoP3I9j8wXAZMhhBz4RW5jd/4ziXrU5C+03B+d+ZyVLkqLIRvRQn2269Dqw6dfPqaphgshLk3+f6pG9vLRzWjpLHkaSAen0yn2uGCa+EjUtEWET2NkilfLNT8fo8lddGshtOC+V4Ls62k3GXRs6L/oonrizndIXGARHlkYMpezDT9tnGanlVWCJg8dBhFATy+2V+lH8qCN04dOUgJ3lPDpalAsJkPwmY5wm19vYU9pXucErFqSf3vnE2quUqA90cbTA80welK3c=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MAYP287MB3754.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(52116014)(1800799024)(23010399003)(18002099003)(55112099003)(38350700014)(260925021911599003)(10067099003)(260925021311599003)(260925022911599003)(261022115727099003)(261022075727099003)(261026140227099003)(261022113327099003)(261022105027099003)(261021130227099003)(261102123227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261021135927099003)(261026130827099003)(261026121527099003)(261028144727099003)(12006099003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?28Dfp+s3IODcmBOQvbANEgWCREhqM/8pwcqZnhdFieCttNWIVuJmxS5oY894?=
 =?us-ascii?Q?qxyUNGA32gxHfbIK28Tui8SHyPyotNXqjhuRSpajaTitNy6ZjkHP+hcb1kDS?=
 =?us-ascii?Q?cr9/kWRiy1ds2yIiL12YMBFVTA9cIls1gtq/weMt7w1nJFBzyisxsBKmH1du?=
 =?us-ascii?Q?JrPqD0LcFAJOFmEN74udCRWRp6A5sYKrouArslb/LiA+Ak4z1+eQh1xhCYiM?=
 =?us-ascii?Q?GW7CyVErCl1/24KEXlsaXXVpkMuyktN7yLLh4nF6CbFWJLRyM59kKg1sX0Mm?=
 =?us-ascii?Q?FBg1A3u5bzuALiZWeU7pktmdzIrTtI+UKzaFelmIuMivicUSVegTENwb8PWz?=
 =?us-ascii?Q?WUSPsGhaxt8yRD1yjB4aU0Wp2B5vjo8z+dF8NNsGO/3ChdXHFdV+2fCElZ07?=
 =?us-ascii?Q?M3UtFArpqnkquonh3GyZ/S+2PfYy6iPNOPHEtgNzfZrjRvvmhZVCNjGYzLod?=
 =?us-ascii?Q?XmeakFotypyRbGj7yIj/3oHJrcGhn9hPFgWnc8m5mKiSYBjO0wn8ASPnrrUL?=
 =?us-ascii?Q?82BZ7RC6L+ZWm0I1INXGTzjQnLI3U7PZDxlkmlTVg9fTfJWEV3PqXgDs68Du?=
 =?us-ascii?Q?Hd8QTeORco4l587vxwzbFAsi+h5BOsUaPjE6uvNf+jqZZ8Ru9j3L2xAK4VLH?=
 =?us-ascii?Q?br980ovvdm6gzO6tCrJYDxQqlEjxyR0uaDCxM4nUGqtc23xEJkFmLVz3Asih?=
 =?us-ascii?Q?wmB/bgVix7bvlwyRfjEagDOR5y3XeuKlq+2u4z/kygn66xanzqVFhz/VJYgH?=
 =?us-ascii?Q?KTMkmoZRd/6JqzKNU8WujDIUaPtjQKj6940p3K8tEk69sUHS4B7hxMLF+HwD?=
 =?us-ascii?Q?+RUZw4T9m9MXts2xIG3iP1iIX/IRt9pnjk3P6T7NlZlt+FptD0xP5yE9sW5w?=
 =?us-ascii?Q?MpMTz5Qoor8SGFz2VMTgC/rZDBda4H2KG9TzHi9YRS3JlGU3S7INN47zzQ6A?=
 =?us-ascii?Q?JclZwXcUalBT1MdAN0nABQD1B82sIe7M/2Ltd3xfZBMtCS8Tgyj7oD2/FMoN?=
 =?us-ascii?Q?R/L0kaZWwNZx0QmVtl5eFKj6mtK7mYYA78TrJy1FltgicZHlIthwfT6Sw6Vt?=
 =?us-ascii?Q?s9iwiZBplOz1COLtrMgUyJqPwnm3G++Mo7M/CD4nYUqSb8M2jV+A8TsJh0N5?=
 =?us-ascii?Q?cJ7znMYQXufs+pcNVLe2Bt+/+8Jb7MmHOIs8cfQF5LToNSJgl3CdeC9gUAZS?=
 =?us-ascii?Q?huUIlwy7PvhiWkgy85oXxeMkzjJsWEdThNlrOQaieBiRinq4i1+AsjXTxSQY?=
 =?us-ascii?Q?MJlKlLPm976SMvIE/Mm/Qk1s+CmDcAisjw3a9zSGeARTOz6qqsThQJkey5WZ?=
 =?us-ascii?Q?C5T+dssxBBDodQkRA+pTyay0QrSqSPtZZSU4NtNLMLg2idf5p5OR1YnTwtRG?=
 =?us-ascii?Q?ULVF3zJJ4sVyKiPdIdM5dQX3PjIv4JILNjuaiI9R/HrRmr5hPAp+0Vi3/onx?=
 =?us-ascii?Q?26ydLFWrUzYXabjJnFgiPWrKkZbckkA24TdPzIec8P67+axPcCAX53O6GPiD?=
 =?us-ascii?Q?dNJ851jI6bzpL2f8kfe48q9VYNLN4gw931nDCFBzDTefFcur/XGr9DQsJwlS?=
 =?us-ascii?Q?D0qji0MmKM9j3h/yN3YZmjM2b0KYwmMs4CERvKBthSJt+61k0g2BMxkxO6wr?=
 =?us-ascii?Q?KofxzXarSdRrn5ASTNjNHeYYF24T0LrnGPvHUERN14UC8K4Vg3UcF2wykRnE?=
 =?us-ascii?Q?bBciAlNQ2X8r4CJ+oCbarGYrvxW8o57wu4LwvPHfhvJ7rSsjfjcbLtehUQ81?=
 =?us-ascii?Q?qqUkbhMq1LiVS0gBxyIBsu5NE/XTlMM=3D?=
X-OriginatorOrg: bmwtechworks.in
X-MS-Exchange-CrossTenant-Network-Message-Id: fdee4f1c-a9f6-462c-12dc-08df56a20128
X-MS-Exchange-CrossTenant-AuthSource: MAYP287MB3754.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:43:11.6298
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 970fa6fd-1031-4cc6-8c56-488f3c61cd05
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5KbMQGR9rxuy6FcOiOVRvjckYH81wiZjUXwczf7dgPNY+vYKwydQ3JYxwqBsqCh4yxsz07gN31TY1svxzgklzcjLrM1blhWkoD4r4BFpm7k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN2P287MB1503
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 10:30:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252498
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
 .../alsa/alsa-lib/run-ptest                   | 16 ++++++++
 .../alsa/alsa-lib_1.2.16.1.bb                 | 40 ++++++++++++++++++-
 3 files changed, 56 insertions(+), 1 deletion(-)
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
index 30a5d3bb57..4a0c0df263 100644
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
@@ -45,4 +46,41 @@ RPROVIDES:alsa-conf =3D "alsa-conf-base"
 RREPLACES:alsa-conf =3D "alsa-conf-base"
 RCONFLICTS:alsa-conf =3D "alsa-conf-base"
=20
+ALSA_LIB_PTEST_SKIP =3D "pcm pcm_min latency seq seq-ump-example playmidi1=
 \
+                       timer rawmidi midiloop umpinfo oldapi queue_timer \
+                       namehint chmap audio_time user-ctl-element-set \
+                       pcm-multi-thread"
+
+alsa_lib_ptest_progs() {
+    for p in $(makefile-getvar ${B}/test/Makefile check_PROGRAMS); do
+        case " ${ALSA_LIB_PTEST_SKIP} " in
+        *" $p "*) continue ;;
+        esac
+        echo "$p"
+    done
+}
+
+do_compile_ptest() {
+    for p in $(alsa_lib_ptest_progs); do
+        oe_runmake -C ${B}/test AM_CPPFLAGS=3D"-I${S}/include" $p
+    done
+    for t in $(makefile-getvar ${B}/test/lsb/Makefile TESTS); do
+        oe_runmake -C ${B}/test/lsb AM_CPPFLAGS=3D"-I${S}/include" $t
+    done
+}
+
+do_install_ptest() {
+    names=3D""
+    for p in $(alsa_lib_ptest_progs); do
+        names=3D"$names${names:+ }$p"
+        ${B}/libtool --mode=3Dinstall install -m 0755 ${B}/test/$p ${D}${P=
TEST_PATH}/$p
+    done
+    for t in $(makefile-getvar ${B}/test/lsb/Makefile TESTS); do
+        names=3D"$names${names:+ }$t"
+        ${B}/libtool --mode=3Dinstall install -m 0755 ${B}/test/lsb/$t ${D=
}${PTEST_PATH}/$t
+    done
+
+    sed -i -e "s#@TESTS@#$names#" ${D}${PTEST_PATH}/run-ptest
+}
+
 BBCLASSEXTEND =3D "native nativesdk"
--=20
2.43.0

