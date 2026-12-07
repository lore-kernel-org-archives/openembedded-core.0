Received: from PNYPR01CU001.outbound.protection.outlook.com (PNYPR01CU001.outbound.protection.outlook.com [52.101.225.64])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12348.1796633741924262331
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 00:55:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bmwtechworks.in header.s=selector1 header.b=KhxUNY3C;
 spf=pass (domain: bmwtechworks.in, ip: 52.101.225.64, mailfrom: upstream_ip-sk@bmwtechworks.in)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I0DDntOrvdEPUHsllu3Ija6C71cIruokk8xZTgTH+dQYKNd0oEywPvp1Zm5FzVs43xiUZBc6A6+RfwheGviPpR+KL/0mennGZ46LgIEYik9EkPmX+szLLgF3Egz9rmTHlfBk8WYHX/HEH8dJi1DsHkvNpcWkupdDVSs/eHuLNdHslhWyybTygtRHtRnBSyuEFajZTwJzInOuBcEcXujer4BGRjw4mnzkMtUMbHCsvEKzL36nyf7/C1Mvl28akZ/RqX4uc/9Ien7KKMaoXl7tl7ckMuty5DxfCb9QgaO15UhgV8eK36B4MjbkpJk2e4I0/X31nu0ZHycOEQ6hj/WviA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=upooJp9wkBFV9QwQqa2MxNiT9FSbJWMYzXccoHepXmM=;
 b=vWdGGau3Jib91za4qHs8WhKRw03qAe74KeDJ1O4VrkPRWXM7F5s9n7otl9MjUFiTscFgooUvpvJjz8a3GHr6ZwC0MA05g93UEG7/8BVBlZPSBqQMOLrk1Au1/IpiHLaYq5Zv8H5+Z1J+WWCfs6CIrL1Qb9O9LA5n2HTCcw+gwCL/LbEijuKIuB8EkS1yhuA/nWzJGb3c6DIgIJF7hxMvuYGuQzhxVTnZy5Q3aLo21tnU0tcLcF86ZiWlcjXaKUrAFfPKePNkH2GTzrJkXRIGqmr2j8lyiAPvI8mt2bHncYNVsQ0KJdooVgfoosAKprOezwc96KjOaoUILG6a5eYHvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bmwtechworks.in; dmarc=pass action=none
 header.from=bmwtechworks.in; dkim=pass header.d=bmwtechworks.in; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bmwtechworks.in;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=upooJp9wkBFV9QwQqa2MxNiT9FSbJWMYzXccoHepXmM=;
 b=KhxUNY3C05HGI86Jlb7mS0NAPRPHVfRS2kiGk4gwujw+HAgLTGK9lmsLKGiYSu9qbFln4svK0W9P8SCfXS9x6Iw8Fl14D4xvo8gg1NhlZww87Hpe76UNwUUHD7FX96gPPj1H+F9x6Q9Xcf4Pz12LWNn+CAzbT7bg+iSAjWRJYEvWpVGCLjdzD2F4FuLyn/92qkc+KwGr5Qpyeu3Vu4RHpwB7ZU//a7SWzXpok8lcV4xJKYYjhUSbBilp9EujjLIL6DklX4OvuCFm4eDYCgRxinl7tDp4IcpLJVP4S35oz6uiCRn+UPkWtwubB+C+N4LbPIcPoADsYts9fb/ZJOm3Aw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bmwtechworks.in;
Received: from MAYP287MB3754.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:148::9)
 by PN6P287MB5025.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:300::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:39:52 +0000
Received: from MAYP287MB3754.INDP287.PROD.OUTLOOK.COM
 ([fe80::ef09:5a67:49d7:9504]) by MAYP287MB3754.INDP287.PROD.OUTLOOK.COM
 ([fe80::ef09:5a67:49d7:9504%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:39:52 +0000
From: Sana Kazi <UpStream_IP-SK@bmwtechworks.in>
To: openembedded-core@lists.openembedded.org
CC: Sana Kazi <Kazi.S@bmwtechworks.in>
Subject: [oe-core][wrynose][PATCHv3] alsa-lib: Add ptest
Date: Mon,  7 Dec 2026 14:09:45 +0530
Message-ID: <20261207083945.1297612-1-UpStream_IP-SK@bmwtechworks.in>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: PN4PR01CA0091.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:2af::9) To MAYP287MB3754.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:148::9)
Return-Path: UpStream_IP-SK@bmwtechworks.in
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAYP287MB3754:EE_|PN6P287MB5025:EE_
X-MS-Office365-Filtering-Correlation-Id: e72282e9-89c4-49a4-f3ea-08df543da98c
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|52116014|23010399003|376014|18002099003|55112099003|38350700014|260925022911599003|56012099006|260925021911599003|260925021311599003|261026140227099003|261026130827099003|261026121527099003|261028144727099003|261022115727099003|261022075727099003|261022105027099003|261022113327099003|261021123027099003|261021130227099003|261021121427099003|261021135927099003|261102123227099003|10067099003|261009223027099003|11063799006|6133799003|13003099007|12006099003;
X-Microsoft-Antispam-Message-Info: 2AggImzYvWl74X18G5fMK9annwHI7BWRh4AO9iQAgMuRkXaifckiiwXcAETIRuqpYpnjW71+Nh9q3PGUpXCdQsDI6f96zNo8uwmvMX6ulaDWiv96Zch+tFzdEAHT1PPPg2b1gIN0qx6ECRb21odVjqzFVeRGGGBoGfaDoq379UeFWQ/IHGWzDO/vB3ePhufeEIobnyN5zUS48Z+OuSWQ2UXHDSqfZgVsOrFB6VMwbuZpksv9v7PtO42km9b71KIgTtS4gdX+gdZx62RIrv53QQnjY0NTkyMOKmfToGrT6Ypv9cpQWzOUuHfiJAkAeAynxZ9UHYieBpKPt7fu+idbITzrfuxCyzJ+IO9+qKSI8Qh1HII3+QQRHq4IDFncAzNYqGOFERbxiOeYpyb19GtGgFEL1hkB9czshXLsglMv4g86XkGJQXUjqCbCSm1kgcQ7MwSFRv7jCZ88F+ZDffQZTuGWHZJ/bNw80yy/8Ayyl+8Luq5f2q9Gb8gmt7pli4vzXJj0Mx2RFU9DjyAKVw5w5ySwjkTAWADsmuny44XtiCQIgkLlnJn38tHp5QE3DiS/WqfP0HWXDIcXwF1i5Gv1DLa2YP8yNX37Z+87lIto/82sACptxh4+YW3Z27LWgxsDo6r+gRD3A+AInqxOSMbAWu4LFnH6Iv03DMXaPb0JIdg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MAYP287MB3754.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(52116014)(23010399003)(376014)(18002099003)(55112099003)(38350700014)(260925022911599003)(56012099006)(260925021911599003)(260925021311599003)(261026140227099003)(261026130827099003)(261026121527099003)(261028144727099003)(261022115727099003)(261022075727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261021130227099003)(261021121427099003)(261021135927099003)(261102123227099003)(10067099003)(261009223027099003)(11063799006)(6133799003)(13003099007)(12006099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QEWPxcczLCCNhePoHzlLDmw6Y9naxY3YVhQ31auRJjTD83+AkOqpq5ToSfwo?=
 =?us-ascii?Q?f6DoirOHfXrFwILAzwOzb9fbWH1iXCnlOCdbLagZKcp4ggBbNVV8Ki6fcvF9?=
 =?us-ascii?Q?lHERm/P8VE7mIKN0joiJ8z4FHES84lQ4ebCxzYPjVblOEK7nd2BlWVdwuPiP?=
 =?us-ascii?Q?bYFbP+zjVzuL9badMRmufg5vK4Y7dHF6JWSlhH/3PQrjaoQlRItAZ6c7UU1e?=
 =?us-ascii?Q?3rU7QVNvd7dR5ySZjSRIPZEIcG6sR8ewqLBcDbrk+ATmpURtAlQWWy2D4V54?=
 =?us-ascii?Q?JUlkZ+7NEoXq/4PKnJVNUP+Iv1ny8dPJtn1GczRQwItyXGjcMIA6vnOFKx0G?=
 =?us-ascii?Q?/GYCZeT3KBDuyxh1Vk1FnahtqEKaNZ3jHe+70Esvd9CslisYX3YiTW9wNiLa?=
 =?us-ascii?Q?pqNold9hrJVyevFY1ozwpHKsSGigY1ZyFzg5Tn7QhwHR66pMD5LO02WexQVn?=
 =?us-ascii?Q?w4uxxwUz1e0N/r4UVF82zLTLARIQQ9jqrbdlp3jOnAkHSE82TcHmJ+7Dd+P4?=
 =?us-ascii?Q?3QZVcOMFL6FUyZKrt3/n3nUoQuMPj570brajEDQvKeOgJFBeiN92UjIfs/P0?=
 =?us-ascii?Q?54vgYi9ZXh1QoqyReWP0aIj0Pc34gMK9na5ECYVX9dMv4155Jk0hEjM6j8Wf?=
 =?us-ascii?Q?LLnH6C+EyiOGesGS/y04587I5das+MxNoHLNPQ3uGgZcD+0ZLuY0s0iJ2Yhz?=
 =?us-ascii?Q?5zMpYHyY43FqdBPxo6Hz6CIGHeCgErflVRFswNsEG04VZZ0hoGc+6kNHhyIo?=
 =?us-ascii?Q?kCyfI1fBG0hESza69xX7937dt09Dg78PfA4uYBp+czA/ZVUH/T3HonqnJCOp?=
 =?us-ascii?Q?OqJG7fTxzLi7MaQPcFF9djPA/XXs152bCbx3+kQuuvD9klxqt/OtWX7x0XTQ?=
 =?us-ascii?Q?OhxzkhlgbzHEuuXrlGMY12ITD1itqXCszfmqgnf0xY1u1I/GNse7eYCdyuJj?=
 =?us-ascii?Q?S+tbuDL9XHLc9gE27O36yvAZmoozB7Z15/14qYLH4D92u7uBI5sIHLfRiBC3?=
 =?us-ascii?Q?pf5Gq6cojMoa4OMQIyv1MWwqRA72kqz88ez+Wyff6DrVUMZUcrmLSOcCwYqs?=
 =?us-ascii?Q?m2ur6yywDMuEBn52/zAHIFRosO0swSSFsMF1lcKcTKei6asf75QkyhfklJQO?=
 =?us-ascii?Q?VyP7TRMfJvOUe7XjWSSvDYriEBjOy+zcPuFWdF9g/35oJSjPWGTO6js0n/75?=
 =?us-ascii?Q?KR8MHRksa8ekGSeaVziobIQbRuY/DNkF9+7eCv051x6NfXX8hdlcBGM7wEMQ?=
 =?us-ascii?Q?cix4Ha+2BH8+d00eJLdItD8zCe5ZVkNFX6axlsGQuciikzAG7qYE+7bL0tav?=
 =?us-ascii?Q?FJfq88Cky1YbmvyYGsf75k/9MGEJDScVZ8lEbd9SQMlbT+mpHanPFx2LgKk/?=
 =?us-ascii?Q?qqQx9AFbY2iwIGpFrh9BrlVa88DWlaIJi4d4QkOfrMj78rsXM402IodBJAgr?=
 =?us-ascii?Q?7D4yV/Fep5H2yR9bxXtrFT9jZ0xgJQyY8LehSf4XFb4UoA3PYEPLMr3QelHg?=
 =?us-ascii?Q?kbnNvZJUrsjurOl9Xs6B/6S8cKyAzbMZe+BvfLc/2FHffSpaAsvuUh/N9yDo?=
 =?us-ascii?Q?q6brYvjFJoqEACv/QRuIrrlnUXJPPLUCRP7PkEOpuWdGFcdMjjkKchJjPJvS?=
 =?us-ascii?Q?1foDlk+5sK1MALtWo9kcPZxuxPfJidi+ash4qpuztahewA5WrApJnV+7yNPJ?=
 =?us-ascii?Q?kxYUbXOOnuP74jDd320vB6EMx++5PJDOz7tdTyZFcOozp3rNGjwXckHujdMp?=
 =?us-ascii?Q?QI/8meXY7DhsGFoqTtd0kkrlHY96P5U=3D?=
X-OriginatorOrg: bmwtechworks.in
X-MS-Exchange-CrossTenant-Network-Message-Id: e72282e9-89c4-49a4-f3ea-08df543da98c
X-MS-Exchange-CrossTenant-AuthSource: MAYP287MB3754.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:39:52.5201
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 970fa6fd-1031-4cc6-8c56-488f3c61cd05
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ieG+dIWamhvEcRkOJiEsAtdF9um79a+97PkDfK0YvTUw8S3WWHNpB0PzeKjlnYW0Bz2NNpD5WwulHR2rkZJtS3IX+BXjUOIKlimN1VX8l0I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN6P287MB5025
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 09:00:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252178
Content-Type: text/plain; charset="utf-8"

From: Sana Kazi <Kazi.S@bmwtechworks.in>

alsa-lib is a user space library that provides audio and MIDI
functionality apis for simplifying application programming
and provide higher level functionality

ptest executes below binaries on target:
1.config
2.control
3.client_event_filter
4.midi_event

The rest tests (pcm, seq, rawmidi, timer, latency, chmap, audio_time,
etc.) either require real PCM/sequencer/timer/rawmidi hardware
and hang or fail without it, or are manual CLI tools needing
explicit device arguments, so they're unsuitable for unattended
ptest runs.

Signed-off-by: Sana Kazi <Kazi.S@bmwtechworks.in>
---
 .../distro/include/ptest-packagelists.inc     |  1 +
 .../alsa/alsa-lib/run-ptest                   | 16 +++++++++++
 .../alsa/alsa-lib_1.2.15.3.bb                 | 27 ++++++++++++++++---
 3 files changed, 41 insertions(+), 3 deletions(-)
 create mode 100644 meta/recipes-multimedia/alsa/alsa-lib/run-ptest

diff --git a/meta/conf/distro/include/ptest-packagelists.inc b/meta/conf/di=
stro/include/ptest-packagelists.inc
index a2c5c0477a..aa536c6023 100644
--- a/meta/conf/distro/include/ptest-packagelists.inc
+++ b/meta/conf/distro/include/ptest-packagelists.inc
@@ -5,6 +5,7 @@
 #
 PTESTS_FAST =3D "\
     acl \
+    alsa-lib \
     apr-util \
     attr \
     babeltrace2 \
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
diff --git a/meta/recipes-multimedia/alsa/alsa-lib_1.2.15.3.bb b/meta/recip=
es-multimedia/alsa/alsa-lib_1.2.15.3.bb
index 04976f3bf7..d5121ec01e 100644
--- a/meta/recipes-multimedia/alsa/alsa-lib_1.2.15.3.bb
+++ b/meta/recipes-multimedia/alsa/alsa-lib_1.2.15.3.bb
@@ -9,12 +9,13 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Da916467b91076e=
631dd8edb7424769c7 \
                     file://src/socket.c;md5=3D285675b45e83f571c6a957fe4ab7=
9c93;beginline=3D9;endline=3D24 \
                     "
=20
-SRC_URI =3D "https://www.alsa-project.org/files/pub/lib/${BP}.tar.bz2"
+SRC_URI =3D "https://www.alsa-project.org/files/pub/lib/${BP}.tar.bz2 \
+           file://run-ptest \
+           "
 SRC_URI +=3D "file://CVE-2026-25068.patch"
 SRC_URI +=3D "file://CVE-2026-56109.patch"
 SRC_URI[sha256sum] =3D "7b079d614d582cade7ab8db2364e65271d0877a37df8757ac4=
ac0c8970be861e"
-
-inherit autotools pkgconfig
+inherit autotools pkgconfig ptest
=20
 EXTRA_OECONF +=3D " \
     ${@bb.utils.contains('TARGET_FPU', 'soft', '--with-softfloat', '', d)}=
 \
@@ -43,4 +44,24 @@ RPROVIDES:alsa-conf =3D "alsa-conf-base"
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
 BBCLASSEXTEND =3D "native nativesdk"
--=20
2.43.0

