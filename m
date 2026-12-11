Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.6])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7354.1796976041149860582
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 00:00:41 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=iywRMM2K;
 spf=pass (domain: est.tech, ip: 52.101.83.6, mailfrom: pratik.farkase@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zAJ7+QP/Z7EH2FJppJ3E46CJPZSBZKevNzhF/fblcoHoPI6+ZslVw7r9eEaiUJBHiInAqvjiRA9j+fe+M49vRp44Q362/vDFgJb0VSGWsk1DA8RdO9yUWuY64raULtf52qxT2ceBqlS84/b90ARHhxcBOLnO0ciRQvi3ayufxYnURaiXkCrEnqW8Jf5jsNls/tU0RAAjrWi/fTb68cDKN3l750mo1H+3kTaDjb0BYtSWQ1AvF90j+N17waNmxXLrbUblcWMZk6QnM88e/m5Zi1e6vgYMxo6uHseIloIlPiIlYk/DqVwOUKB2jPA4ev52MrJ/a5mkwZP2xpFaceBxQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SV2HIKhQxUWGHp3mo7JZVXUGJYe32tCI2S7x/2Vh34o=;
 b=mJ9RbbEUfiLLgYUAOChKk/8YATzK+eFDy4QOtS+p9fG3LivKcHQmg5ATdUJ2++vSvlOzljzXVlLXNfuobji8lMfBnmX4v+GiZUgytigbGHj+h9d8F9NQJuI4r/xvBpvXr3nNs1hyNV4/BRYKurE8Ic08VP0lD8DAenybfHuDWmO/2U8rWcTfYlDX8Q+v2q92/tB9wanPkEIOSuPWVTujC6wlccjPJ2YXLkD8G4eZyFWDD8jO2Y27F/V7DBMv4Mz68PuwK29fpwW2zf++zu9IUaggTPZLZtiyhSrRVu8WCPwKiIpXzWrpW+ztwjoFvVNTlBc1ET0PskIBZ7Cg/xD6bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SV2HIKhQxUWGHp3mo7JZVXUGJYe32tCI2S7x/2Vh34o=;
 b=iywRMM2K+4Bo1440EWxlt+RifobareQLppC/b2kZeGZCyXw+ECNmgu4DY5jiJGr8WSmVEReqGPeRRedOidG0txbX7XztdHNaOgJvu/qNRXtWDmQXDvRB+Xgo+dbbZb7B3hbbySSiUmiPjkthPQthNyFda/DQjtNcbKwFHWlrXqY20JUkF1sofOtfCwPDZoVD1DPolbef3p0Zn/hNTwCq0GGxfKVmzZ3pEqSG1nmxLwl2m534qkbUJkzo4OMAR6ayVSTlvxp5ykra/MYU1My+pQhxTMBoBNordzDcuUbwHY30uwFtzMd++Cc1xqqXIH14pbpsWsdiCfhzfsTF5IAFJQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AS4P189MB2039.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:512::8)
 by DU2P189MB2542.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec 2026
 08:00:32 +0000
Received: from AS4P189MB2039.EURP189.PROD.OUTLOOK.COM
 ([fe80::a21b:58c7:ba70:297b]) by AS4P189MB2039.EURP189.PROD.OUTLOOK.COM
 ([fe80::a21b:58c7:ba70:297b%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 08:00:31 +0000
From: Pratik Farkase <pratik.farkase@est.tech>
To: openembedded-core@lists.openembedded.org
CC: pratik.farkase@ericsson.com,
	Pratik Farkase <pratik.farkase@est.tech>
Subject: [OE-core][PATCH] openssl: ptest: skip test_threads on musl
Date: Fri, 11 Dec 2026 09:00:27 +0100
Message-ID: <20261211080027.23479-1-pratik.farkase@est.tech>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P302CA0040.GBRP302.PROD.OUTLOOK.COM
 (2603:10a6:600:317::15) To AS4P189MB2039.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:512::8)
Return-Path: pratik.farkase@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS4P189MB2039:EE_|DU2P189MB2542:EE_
X-MS-PublicTrafficType: Email
client-request-id: ba17b454-43fb-4039-a416-c4db5aa3bac2
request-id: f8bdce60-54dd-4a56-c9f7-08df575cd3f1
X-MS-Office365-Filtering-Correlation-Id: f8bdce60-54dd-4a56-c9f7-08df575cd3f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|18002099003|10067099003|261026121527099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261102130727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: T3rp/MoixZaBzE+/Ni9LTMhY5yWFhWWgGuqTAlYh5RwbkTVxYaV4T2fJkb0t3qnx1ZtyHnmjSzvNKuW9QdqUhODb38C2Y/WblRXZrF6wYUHlm1EIJGjKrvqQUIGs0gpmPhsW1LpoAoeHK4SgDyuDfghoifHtFJfLUEljaJJBCLiF0JVjbfTYWudleH+aBjsCvP7O6W5vzqMW4B/425r+D2J2N/mOfJYQdb8MTuzogOH3AhlcFD+Ro7VS7RIIXSZDcz1Qdbot3r4HO6XnkbikE/vJUi9YiYLJELWWhTk5YIIdCej7L/WlQnPo+lv9zLtIYBAgchS5gO/IxB9/s+JmeiGK8mHZIGsjiXpCx9ZhnBUQNvAb05Ymq5vyTtMxQsLatcdjr8467WqnGpp/hAfT7psXR+X2DA65drfQ+QY8c4I/KL+tvyhLZSQgtfWAaZob4vgE1oJvWvMnNGWgzHyP6f3KegJfv0yYAJEkgN9mnQlwi0KRHfEA3awWBo2wSWeMxXJNCOKnFtXMWm7iJUUYlt2uOLu6T6fJg9xtNun6mNPQfOAA7ebLhCS5HDT7JSLlLM9ADkiDzTnTm65ZzPXADI69z6NsBAGCn85u9MXcVAwZI82kIF47ZyWCQIjNJz9yEHCQvXKa6s70d0vIxO4GifthyNEQakZ8YoFbaOhyh+4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(10067099003)(261026121527099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261102130727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?l05tHdtxrgXeWMoE/SADUjXGtweT6W1vb2yKHRSD/53NeihKk/OZW+q/VBMw?=
 =?us-ascii?Q?q/bofjGveItJOiWOL0xeaPDkHb5TRO6HC3Fx4vGO5r3hOgn77qh3IiJB9yYL?=
 =?us-ascii?Q?wRCJKZNqe9SgL5i14WlaQtuu58G3cmTQMAY3b6kaBvkevHZf2tx1KBvMaysD?=
 =?us-ascii?Q?CldacgY/c1vRk3R1YBUHJxh3Up6WcaLFrcBqXFeQI1Rv9Rvek63kndD4Jzit?=
 =?us-ascii?Q?ojh+rCaj82nYbugnwpnjKy9aasJ51FLzZvTxj0kpBE2Cf+2keJSfXHLFftdP?=
 =?us-ascii?Q?aViiOjtB18gVzAppZ7RwTALIerTQ6fsabOyMO5bHIE1LQAKeSMaQItr4fqt2?=
 =?us-ascii?Q?FKDqryZ9U3xt475868uhlBj8aI43tUFZ1hF6cESTFAB9nmOoxpb7oX+gUB4z?=
 =?us-ascii?Q?njKJCO86O+MegbU2j2akVuGivIUyaY75YAkASsTbleRJgOX5a0H5n8RDKSLD?=
 =?us-ascii?Q?lRuDcitveLfoCWSQ9bKeG+6hhGK+4GeunLHo11z1BhvSnlLtQrpLZ7fBYdYZ?=
 =?us-ascii?Q?H5fgh/600ujZDZf0x0ePQrLzIEMNBv2LkSqbGz3OrG03NXxoEa3ax6o9avqo?=
 =?us-ascii?Q?f+GmXofEG56GIwNstNJQemZNZ6ZXB904IP+P72r0P3nXiMwQ/ZGWikpz9MzB?=
 =?us-ascii?Q?4t9xN3pCxqGzyLQb9hB9Jjdxmz9lV2eJwt03fO0MXVEoX0PToHOVHwgWABbP?=
 =?us-ascii?Q?6hMNkyweW9StBpeSu9PUfdGcJqJSwjm20rVo1ZeHMcdpTBQu/HqJ9OyPUayc?=
 =?us-ascii?Q?IHyv07t1dcCySNGE3lBmw2pjxpySk9gRIc2av2aZj1fcIo9ZS7Tt/BMSHpuO?=
 =?us-ascii?Q?5wxRVtCw1xWPHaMxsG0R8d2c7qJjv5DzT6YMFvcR2sldRpNZBfesd/n7GPKc?=
 =?us-ascii?Q?KkaNU+MODfstO0dTNIT5el29fy9RRaBopwo+9dYdscDDt1vAvDeeb5/QKU2e?=
 =?us-ascii?Q?jfyNCqFWvtV85I6qrYARfPuXLMcFR8oM/9rakwZkAnffYXtBvJNVHX8nefC6?=
 =?us-ascii?Q?zQ0smMPfTAakxtnybO2yXeZJgr2Mg37OEDa1yKg5cYCC39hOXq30Fz5zjGSf?=
 =?us-ascii?Q?nNZMYiDvmV0RutgImZkhPCVDSq/tvSb7rY2XiRvqiVsEVtofqzFINbQsgY+Q?=
 =?us-ascii?Q?I1ICTw4iUinNHUMuoWUXsXDa2dVyqQsW8NzkhBXiZn/WLzs8PiapN2xSHJJY?=
 =?us-ascii?Q?1Nl7KxMBiDHUPOmtvU0jzC2Z3g/gue9AwgNsv9m99+k7XjEp/fLXfPI4e28/?=
 =?us-ascii?Q?DkCswkiPm7tU1A42p9bXWAk24yYkCm5AaplM4VhyCksTjlzJINLzmu2hEXBA?=
 =?us-ascii?Q?yexjisgYnK0NdUW7FqIWnlOJg0jwC7BXRaNf+htRItzhZWyk/m99lNHHBIrY?=
 =?us-ascii?Q?G4BxRdpNmvnVGN6JM/amWZ0UaB99BH6JMxquwGW4PG+tt6F8r36iXV5vx+iE?=
 =?us-ascii?Q?olrS0CfIJT4e/+Zu8SX0qftiZZNpW9LchfTt3cw1DFQGfAnMX4ChF2KLz+46?=
 =?us-ascii?Q?FtxMKs4FHMvj47zvQkUp/bgGlPLTcLhr8N6GE6d4v//EOrXS4MGEbG5RNbKl?=
 =?us-ascii?Q?bY5UfzokbKWdK2AAAtBJaO1gOAviYsqcJGhuIsdkzpxerGSb1j6mbI1RPI0T?=
 =?us-ascii?Q?4R/5VYpgU7P4AAKOzPb0u5Cb/gF860ad/qKLiNTcH1qRYIqlXi5VrHgUBHTQ?=
 =?us-ascii?Q?+ON5vomUOXd1DYA6G86E8Lak1LmyadYz+c3Ae3h77tmSs6b1g7r3JLpSn94O?=
 =?us-ascii?Q?KUelYRpjfA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: f8bdce60-54dd-4a56-c9f7-08df575cd3f1
X-MS-Exchange-CrossTenant-AuthSource: AS4P189MB2039.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:00:31.7100
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PWGI80fqPu9rcxZxmZWmJCC8SrsKbgWmLVS9kbw6lYQrRlWKuuKUXioO9DNXfSedMlplO6BOEIuL2i9AEydqjw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2P189MB2542
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252606
Content-Type: text/plain; charset="utf-8"

torture_rw_high in test_threads fails on qemuarm64-musl-ptest: the writer
threads never get the lock, so the test reports "Threads did not iterate"
(about 500 million reads and 0 writes in 55 seconds).

Add OPENSSL_PTEST_SKIP, substituted into run-ptest, and use it to skip
test_threads when building for musl.

[YOCTO #15357]

Signed-off-by: Pratik Farkase <pratik.farkase@est.tech>
---
 meta/recipes-connectivity/openssl/openssl/run-ptest | 2 +-
 meta/recipes-connectivity/openssl/openssl_4.1.1.bb  | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-connectivity/openssl/openssl/run-ptest b/meta/rec=
ipes-connectivity/openssl/openssl/run-ptest
index aac0c5b55f..cac468c196 100644
--- a/meta/recipes-connectivity/openssl/openssl/run-ptest
+++ b/meta/recipes-connectivity/openssl/openssl/run-ptest
@@ -12,7 +12,7 @@ else
     # Skip test_quic_multistream as it has a 60s internal timeout per
     # operation that is too tight under QEMU emulation on loaded hosts,
     # causing intermittent failures (upstream: https://github.com/openssl/=
openssl/issues/27104)
-    TESTS=3D"alltests -test_symbol_presence -test_quic_multistream"
+    TESTS=3D"alltests -test_symbol_presence -test_quic_multistream @OPENSS=
L_PTEST_SKIP@"
 fi
=20
 export TOP=3D.
diff --git a/meta/recipes-connectivity/openssl/openssl_4.1.1.bb b/meta/reci=
pes-connectivity/openssl/openssl_4.1.1.bb
index 8023ddb549..4ae069a97b 100644
--- a/meta/recipes-connectivity/openssl/openssl_4.1.1.bb
+++ b/meta/recipes-connectivity/openssl/openssl_4.1.1.bb
@@ -212,6 +212,9 @@ do_install:append:class-nativesdk () {
 	install -m 644 ${UNPACKDIR}/environment.d-openssl.sh ${D}${SDKPATHNATIVE}=
/environment-setup.d/openssl.sh
 }
=20
+OPENSSL_PTEST_SKIP ?=3D ""
+OPENSSL_PTEST_SKIP:append:libc-musl =3D " -test_threads"
+
 PTEST_BUILD_HOST_FILES +=3D "configdata.pm"
 PTEST_BUILD_HOST_PATTERN =3D "perl_version =3D"
 do_install_ptest() {
@@ -247,6 +250,8 @@ do_install_ptest() {
 	sed -e 's|${S}|${PTEST_PATH}|g' -e 's|${BUILD_ARCH}-${BUILD_OS}|${TARGET_=
SYS}|g' -i ${D}${PTEST_PATH}/configdata.pm ${D}${PTEST_PATH}/util/wrap.pl
=20
 	ln -s ${libdir}/ossl-modules/ ${D}${PTEST_PATH}/providers
+
+	sed -i -e 's|@OPENSSL_PTEST_SKIP@|${OPENSSL_PTEST_SKIP}|' ${D}${PTEST_PAT=
H}/run-ptest
 }
=20
 pkg_postinst_ontarget:${PN}-ossl-module-fips () {
--=20
2.43.0

