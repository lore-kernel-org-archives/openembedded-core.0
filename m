Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6018.1796806693033288933
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 00:58:13 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=nVuXlhsS;
 spf=pass (domain: est.tech, ip: 52.101.65.47, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JS2ootPf2g+2o6OFI5nSmtYef8/JQInauL8vG1FioTnmc4ayL9d80NNY0LGPXux+6NS+ACpagTG9EqG3cEyuto8e9P1j2s1k0TlwBZaruA5o5TnKnHSAd31iJTLmNKLli0Gbtdl9meVaeKTbZ83tybIfJsBD7UpK7U2+5xl/TYtN4vR72bZGQUnU8eVGzTPGZKk3IMZ8eOgKES4ruqUXw4Z0HySEPBLGFgVRHMqXcfKzhaRgCLWoTmjcpg8TfUcx4rFxZfTZzZJWHBnYQRBiTpGtuFNAMuBHd+lLEeOv04tMPqOgCqyXloAnlWJdcPjgCgX0h+nGXFD2oNZQZ5To+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pLvt9J63/LiGFvvuqx94QiJkokiA1XgWCVGGBzZFuN8=;
 b=BU0IGWvJatsMiLQ0CYny6d3jSZKNH8TxENVBtT+aW58plrE6lwD25eHoc5qJ47PlKTVEJgqMbxmzI2JtycYrVMLtF2cbLis/RE5RLpnR14H0cwqXetfq3J3u/1yIaR1Dv+95N+lga9PZcI1M+3H28Tj983lT08eRWVOzudYxnTcQh5mUd8DrOeN+TM7n9g8s1Oq5YYexvsw5QuBwPIHx1BVES7lSdyjtYa7YgHitrj+dJa5EYAFifSNf1sJoLvCxPnHjBtcp2JLNuJPmNUSxPSs5jPAQbLY21rZ9wkT9oV8gANoEfeOg6waq3pm2XPogxvfGJQIoIXOGnFpNXMSGOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pLvt9J63/LiGFvvuqx94QiJkokiA1XgWCVGGBzZFuN8=;
 b=nVuXlhsS8B5ZWLcqCWQ2dzFtFuzhqAK6TcCT2ksL9ai7ElkYPrt/Qcr/lX94ZvRfscLHaE4O/ZSN+cHylq1WYPh/ECSW5/8oQhtPAS+s4wtPyJtFchLNcPFQDXe6PfoCf8FVCoVuOuvAaU2C/7F+1M+zkyZhvyS56frArujAobc6StuR4qvixUuDtbOUyqn+5p+UIsTq284/0KoQpCPlZH32F+GcE/J32nCl6QoYyBarQBVKg1z0MVRnKkkvvVqb4dJG2DCavKlacVwgIV91N6NUwnlPe8xyUx8xiY/QfGCx4NqnP5oFijdBa3Z3diAL+yBnHyE1Oit1Ftc9cMRkxg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DBBP189MB1193.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 08:58:07 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 08:58:06 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] libxcrypt: Increase the ptest image size to 2 GB
Date: Wed,  9 Dec 2026 09:58:04 +0100
Message-ID: <20261209085804.36264-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0307.eurprd04.prod.outlook.com
 (2603:10a6:10:2b5::12) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DBBP189MB1193:EE_
X-MS-PublicTrafficType: Email
client-request-id: 73728933-1bd0-4b82-b7aa-91d17c19a40d
request-id: d1776534-d662-4fd3-dc3c-08df55d28a71
X-MS-Office365-Filtering-Correlation-Id: d1776534-d662-4fd3-dc3c-08df55d28a71
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|10067099003|261022115727099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|18002099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: CLl2mDS/FgeO8w1uCQGEq6W7EwduAdk9cUjoJvG+jLM4RYs5AnfRk9RIpIfq2fvGqBvX2GeLozFhRznCq4Rnkfn8kC8Y02H7dW22i5ABO6fTC8eOGJJeD/C6tsueVQtHlg5XbxI4ypc80I5enY1Ew3VauINYaEUIaJHi3zMnP3Rk5j8clcYzr8ivlldFavKFBRBoDizJBOq6f6elSIDk3EHxmM+M8VVXjDJUaswZ4xn8m2+Y+nfZNGzifAZiJUEoCviKozQbXQkeUy7YAlzpo/jyXpdIrGUhT1qp3ZhlFYGabqlpDs1fAUFhomh9kDqWYjUWVuS2RGppdjB6JJwdcBvcrEbcvsjK8eGevrHXv1CvXCUpl1bFpoRh6HgUK2dNJbe2XYQi7Nz/95QJTPebzGYV8PyUx1dSLUludzooJnsRJYBVtofVGM5r9x28FCYcAK77HhE+dGv/xAE4w10EuiENkBtc6i/Zb+vf9yLoHU5bTFB6ya6jIPBDz2JCTPzo6KO+uoWbugAf7kzIvX4xDFFcNUXbfdAhREkTZHxAuyZn29Q7FpG+zaeEcX1I7SspTYU5lW8EsVQ2/VR09/oJmVZ6ep837BmLk4kxNrPjT04NykWnkJ07f+Njez+vdNxJDU9VaeTdwvbmwd89QE0EEaFDV7PS6bvNMu7+30ZlnOE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(10067099003)(261022115727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(18002099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6y4AVveYJXnyABYbLiyAopk0MJNl4F2/ALunh+1HA9JFSxWe9vhpIZnit1An?=
 =?us-ascii?Q?ZckGx81MrjCMRnjbAgBE5GUdSpAzoFRe9lRECMk2qJzSsJG58Ixgr2kkb3nQ?=
 =?us-ascii?Q?LY1Obf487bRh3NZ1fQd5GQmoPbuSs6FIDMscYm1gg56d6d9zIMVO0gPqPxTR?=
 =?us-ascii?Q?2QO2i3dJItuqo4nMKaZmRikjePKEPgf5A2toQJ3npD8HlryJHVTG9euJZEes?=
 =?us-ascii?Q?nyjh1ieYpVg27fGiiz9qV+YoGQZPPng8+dM6bjiGIC+WHFswCrEKLepDVHFC?=
 =?us-ascii?Q?ZS+aKktgMFh1V/ixBaF0m3VUoSmWtDtSk5T6ixsPo1rgczsOl3+J912osrZz?=
 =?us-ascii?Q?u4/0h0VnyH0iZYXqJEc01n3ESDK1/wraHc/NZN3TsGn2iezH0fOABZS1Bx0y?=
 =?us-ascii?Q?id6ZYAERaq7WT863MzF5kvaUifVR08reWizBLKpl2XEOtF7b/Cq/xIVOCRaK?=
 =?us-ascii?Q?U967Xtzev3f/QOijhf88TnrOw9toK5O/vZJHaGBB9Moe/udVdabeQdUU97YH?=
 =?us-ascii?Q?lFY5iaVNMPAlfBFW6x2i75j9X5ypdo3htRKL0TMH8mEWg18iYj9djHNadDLY?=
 =?us-ascii?Q?k43MEuzzGQNKmogpJFS8aWld7qYQRvLIhM+noY0FLWPJmT+nvFqUr3pLLsPg?=
 =?us-ascii?Q?+D0cpw33u6BwRXvebCUn0Xk6QQNGtULfY0n0eK4jzSXKsqZCmFWYtRUUDM2G?=
 =?us-ascii?Q?dVAq4bjeWsMybNeRHqIM2CqURE+9ZhZ+83AYPj4dns/6KNeTwa9h/8VnZfSQ?=
 =?us-ascii?Q?+41JyUlRPtfGiJgYGsW/odI18ecVdOsEN/eg8YFa1N9qjDI+c6suhI1Wu8f9?=
 =?us-ascii?Q?+JmmDETl9UJ/GhfilgrZGduAR3uB6kkaPlxm+p/MGN4XUY4mDwzccFoZSJer?=
 =?us-ascii?Q?evTVTm/qBrpEgFZKJ41PT+92hOqorNcWdoPo6S8I65at+t+gu8bKwjhOpvYi?=
 =?us-ascii?Q?BKBQZrjTImX+WYZxFXp1LU9U7/h8af6da9hvSvj9bUOCD51eJaXACcJtW3rY?=
 =?us-ascii?Q?YnmeYTzWJTjbHW78DAVRk9LRY6O+D1k/OrMq3V/3LDMAn5mcWRQoQ8soYZ4i?=
 =?us-ascii?Q?+lFEjVAXcPcEb0/eY5SrmkjCszfH6PD/88kPdY/fL3aChei7xwRvxKXHqc3V?=
 =?us-ascii?Q?feHketbokLkKuFslApArVpIgig6rUZMFmMqlnE+cDxsHnYWbZeP4yYjHl9Ad?=
 =?us-ascii?Q?vf2i8v1OE2jpnLLYLsKTBwNjD5raiop12Zlv5JWz+jbEhq3cFBJPKdvIWwKz?=
 =?us-ascii?Q?JiNAeAVSufXVyWcAhUHjDDGLBYS6iEX3dvgZPjzEakf0UezMXgfFK7WddrBV?=
 =?us-ascii?Q?Zlbrw8Mje6uYNMaXkrX4x2kqBjxzzY/wAwtgqB+3/25gn7yQOUTXuvhpOrlW?=
 =?us-ascii?Q?ZdwzlRlF5JV9UCQgSg90hicU874HGOwV3o+ndg4HbOpv7vKRy49EcJGaZLIU?=
 =?us-ascii?Q?aiWd8NzihjIVeZ3U7em6Ou78/gENCZhqrJiXEsqsbqA00TDFNAtQ7HSHtYXB?=
 =?us-ascii?Q?LCCsmutBES91DJNH/Ka3AO86aEgtXAmSyaYiJCcZAcmKD8a6sJfQyDnuG/XW?=
 =?us-ascii?Q?zVvyzXlouro4YrdeY+cHnJcWnxnJhAH8wBB7GLqJRA5YFX7miP6LuGXes5QJ?=
 =?us-ascii?Q?L85dVDkjO+haPoNumHFiaLRvoKyTmq0aDh/O3GvVJno/aH3Cu9+/QDOSacD8?=
 =?us-ascii?Q?u/r+6TpHag2gCTKNEYUJzgbxcgp5IuKSN2HqR6YN+0Gklpjsc98nOUQfDKN7?=
 =?us-ascii?Q?gwmehCBhCqq8cd1IYKs9D9n+jpUxbvQ=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: d1776534-d662-4fd3-dc3c-08df55d28a71
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 08:58:06.7350
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LzR5HNeXKNlDjFYViOix+Ue9Yd7k1P8pgN1F6B3rrW0h/h8dibZgux7B0zYTiuJPaAoDfwMAYjnOLNBh4Bk6iWjsLfcgNez/JbJF/7hYjlE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBP189MB1193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 08:58:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252347
Content-Type: text/plain; charset="utf-8"

alg-yescrypt's scrypt test allocates 1 GB and fails on the 1 GiB ptest
image, so it was skipped. Raise QB_MEM to 2 GB and run it instead.

Verified on qemux86-64 and qemuriscv64 (about 8 minutes,
within the 900s timeout).

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-core/images/core-image-ptest.bb   | 1 +
 meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb | 6 ------
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/meta/recipes-core/images/core-image-ptest.bb b/meta/recipes-co=
re/images/core-image-ptest.bb
index 852ea036c7..94ac909b12 100644
--- a/meta/recipes-core/images/core-image-ptest.bb
+++ b/meta/recipes-core/images/core-image-ptest.bb
@@ -52,6 +52,7 @@ QB_MEM:virtclass-mcextend-go =3D "-m 4096"
 QB_MEM:virtclass-mcextend-gnutls =3D "-m 1536"
 QB_MEM:virtclass-mcextend-zstd =3D "-m 4096"
 QB_MEM:virtclass-mcextend-icu =3D "-m 4096"
+QB_MEM:virtclass-mcextend-libxcrypt =3D "-m 2048"
=20
 TEST_SUITES =3D "ping ssh parselogs ptest"
=20
diff --git a/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb b/meta/recipes-=
core/libxcrypt/libxcrypt_4.5.2.bb
index 3178e1674b..aecd8f52fa 100644
--- a/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb
+++ b/meta/recipes-core/libxcrypt/libxcrypt_4.5.2.bb
@@ -8,15 +8,9 @@ do_compile_ptest() {
     oe_runmake check TESTS=3D
 }
=20
-LIBXCRYPT_PTEST_SKIP =3D "test/alg-yescrypt"
-
 do_install_ptest() {
     install -d ${D}${PTEST_PATH}/test
     for t in $(makefile-getvar ${B}/Makefile TESTS); do
-        case " ${LIBXCRYPT_PTEST_SKIP} " in
-        *" $t "*) continue ;;
-        esac
         ${B}/libtool --mode=3Dinstall install -m 0755 ${B}/$t ${D}${PTEST_=
PATH}/test/
     done
 }
-
