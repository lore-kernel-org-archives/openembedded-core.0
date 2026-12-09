Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.25])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6670.1796809674505384165
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 01:47:54 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=vGFgo/pg;
 spf=pass (domain: est.tech, ip: 40.107.162.25, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EPbkNjwxvwrQ0pGCsfRLkBqrsBGa1uC3pq/o3ImrupZq6zEplCyTPPsYvw0T3K66qhMGhywftXT8HdoOq4A5C2PWGZCoZE3mERbCgw+nn5hQJgeZ2izHaclQwPxy/Lk6coPG8W6suTKpuPniwOxrC7Yu64VAUf+lpnwkbPl2mSRmjKyc2Qyih4Y0woecrEeFRCuYLMlEWqSgww5qLgD1ubi/Pvc/CV7haHXhQ7F70eFbfNs2FOpNLs6Ymh2HL1gdopQ8YtNrYxemVU8z7YaBsCvkjbGm9uppVCAVXAWBMkvTVty6vw3ZEnkixx/9WO+ek2aA2N7Ni9ZbnS1KJ4G9Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uhIU4K1aqOksV+uaYl5J9cKYPNvbVboCCdojybKRuaU=;
 b=tVp4cHOWOlJQ6gAjShwgIdUSmHil8XibERRZ7CAvHPBfagYwMgelXz4Q+X9PooeazYYZVw3RkXM6WNuNiY0Btu+t4AqLOVIaueoocoNqDKc9SkPhjxY25E4ZnAFMaLNooBctd/aFI856VyNipv2YVzbAb7tjNjAKSEkNW22B9IMbt/+R9Nxvh13xraTQAawpb4E6KDEAEJ+BDTDuFCNb140ZBPsRWhPmAFb1rricOXjTPLS64D4nYzs1C+MyvsvuUFbJh6LPj+L5gnH9rPFZIh20LiN39P5tba8d8hlVUln7r4gxmA184GB7aMCBe8h6zuBikDCwfoP5ESVjkElVeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uhIU4K1aqOksV+uaYl5J9cKYPNvbVboCCdojybKRuaU=;
 b=vGFgo/pgu8zEKP8FCwl7505xS3S4KIHPZnoSAHDY1Ta/0lg8q7gR5j9+zekp1aTSY0uNFeYLoOEEd28V6wSYI0fI36gLPicnekDDEW46rbfgPUY0TuAr4EMALo415fOKmFtF3iAc3tm6AAZ2UmbPTHB8/4w+3Y6++vJmmmujesrrMviAHCp85ijCnVI+pPW+18z+xtU148v2XMkZEQqz3UVQgOECALyQnOwogWk5+gHFhtmXAsDRZrOVFTt5OaVusmn3Z3Q1X9HFJoEFuLnVpXBFW06+7z/bIgy8uoIp16gTKk4SGpxlR/4M3XE0CrS6efNKZMjOKmXwTdtQ05KXKA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB2042.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 09:47:50 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:47:50 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2 5/5] recipes: print the reason for skipped ptests in run-ptest
Date: Wed,  9 Dec 2026 10:47:40 +0100
Message-ID: <20261209094740.36789-6-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261209094740.36789-1-jaipaul.cheernam@est.tech>
References: <20261209094740.36789-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0031.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:468::16) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB2042:EE_
X-MS-PublicTrafficType: Email
client-request-id: 11e2bf4d-813d-4e02-98c9-00820a6264f5
request-id: 6f247507-ae77-49d4-0576-08df55d97cc9
X-MS-Office365-Filtering-Correlation-Id: 6f247507-ae77-49d4-0576-08df55d97cc9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|261028144727099003|10067099003|261102130727099003|261026121527099003|261022105027099003|261021123027099003|261022075727099003|261009223027099003|261021121427099003|261102123227099003|261026140227099003|22082099003|18002099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: OfchiOE+Rmf4itFG/Qr2mPgubgJ4U9T6Uct0doEdact2W2yGoNYpQIFTxoQPsUPeRURYM7KSSn3WkXXDqiFMKZvprOEHwHJssvpc4gdlzKUAex2JF257sBQYvEwA6WW9nYjz0stbGSYU0WFVTVp5RGXp89MPZzi++TiCA39TFeNJw09EzePEdb+yjQQNZxiGmq4PfaQQM5pNMlTC4BPANJh8KTVLbjQfV3MnMZbkMIDRqhdTSbVdWe+MrQ7/bxJnAvwYYQ490+x6Mgq+HtfeQCuibWo8sILIkuX8hFOZDhUp5uC6dFrb2roLjK9WUcTowSCcPuxvpQjRQLuzmJGNm3Gyda3KhBlejC5aLxCG95x+ztcOTBpAT8uDI9Zspaorn5s6FnoYUKDaV6MNn1Gt8OoVEvL6IT9U4CnszWVTKicpHsxEh8vCXp8X7g4k9PErKz8yt81g7ZyVuMMGa82N5cmDsw2s9tBc8sNv3SvWPM5HiFZn5tVLYBImdEGrCn9t0SoM0T4OgJNM/Rr8OaiO3CP8B62xiOXmMeZnDB3ohNwsbK5awuRMRA4vWwbPxBfv6q2ptOj/bEuQxuWgwLT2+unybIJwEKaD6Q8to1EGwQE4tWPmmMcnzRDte9Ge2o1l8mwMkr3PvgBb44fw6w7MYsKCI6UH20aJrkjslMSaeQw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261028144727099003)(10067099003)(261102130727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026140227099003)(22082099003)(18002099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zzh1VX3Ll+NTymcBMG+fAl3TyZ+EmsKVlV4CLvtO8RnuRtcfHuCvc3eLPouo?=
 =?us-ascii?Q?1hwFB3xSWkYOqhWNPk1d7aItdp2oQXk8bYRPD6jHtV4jM/OvuUXu0N7sb8qk?=
 =?us-ascii?Q?cSGFNbMH6MvBD9kASn7xG70koDwTqaWMGkhRGenxDdQ1wMpEMf8rBFutPqQJ?=
 =?us-ascii?Q?o9lXixITH71IwxWMuLkLXpBKek3ovI7SwGeEbt0DL6solSK4/Kn6VyjgabMm?=
 =?us-ascii?Q?xF9Ei4ChwYstsu7JxHzKOBlp2UwV1XdpcmwAyo1k2QMUpt68NrpiW1CV0Wxl?=
 =?us-ascii?Q?lYA5N5rJfoEmvja9qk55kUh7U0Wd3PNdPkKe11n5YMxk6cQCYxCc7YdEqO+s?=
 =?us-ascii?Q?IM7swC7TKc3jbpsKP2zEdq+dszjiFQlY5BnOmlxn90GJHGZlNjHgOTCJ3c/G?=
 =?us-ascii?Q?3ZXisFlySWGKWe4KnUykopIlJai3gWMD+y0TUm8r10KQQcOEaeHTE+xWSW3o?=
 =?us-ascii?Q?XeAwNnzVKrV7NeE8SwK51V+bgcA322qanQXj33JS4aXN0kxdqnR3S0RVj/RM?=
 =?us-ascii?Q?tY/s9H7KdoMVitiTYuKNtH9wv8n3KxYGjUFJUV5gSUPQJz/5Q5vKEAkrKqlw?=
 =?us-ascii?Q?SaVIBrbzzx6EfSys7gKUHW6g0AS/JUbvhb+YYl9ONwjIqiyRsk80Plux4s/U?=
 =?us-ascii?Q?Drm8f25XMwd4GlcdCxrJX8te3YtVmfuvK0WAZt4SMeMKw31k5I4mmTsshBsY?=
 =?us-ascii?Q?VwL3fLcA+4Cb3r/X8zH18EgJx742JZAr2krAZKoo1LHnfTo49H1a23OOpLFs?=
 =?us-ascii?Q?I+VxXRLT4bevWl04D0Zw/DwtKUjtKm/WJKD2fGB3XV9k+nSEgsfHJCirynZS?=
 =?us-ascii?Q?hg3EjWbIQgsVdsucBlsGzuekMQMlU227CZ79ZeQ6BCdO4wzImRcHj3w0bq2F?=
 =?us-ascii?Q?DQfNvbuu1S0XwR5T7EjU46kdt19e2+HF6ymK3kW7O/KBpZiY/cXz/NbUVWkt?=
 =?us-ascii?Q?gYngMLt+h6IG4WbFSR50tsv1R0CFgkD1ZTs5dEdKotBrn7rTl+wjeh11Gx48?=
 =?us-ascii?Q?7J3qBu4P4+XN1LavVycTyfb9SaGo9QtEzML3gSkTmLkRfyKvSJ01og0yR2hM?=
 =?us-ascii?Q?KU019cTomzpC5j94pjMtlX/FmfjOFjOegaodv7HvaXRF4LQIKmtQMQzdqrZ4?=
 =?us-ascii?Q?HyiZfQfP+RMwmi3oNlfvGBvnyUFytYHVIyMub0WEd8HxD6SGF+8/y/BYIPMg?=
 =?us-ascii?Q?NOmU6QoFwsidrebhNsiRbvzSvn6KSUnTtSB5GkrFD2XKmLjWsQp1oVGNaujN?=
 =?us-ascii?Q?daWCAkeU6OtPyO6QSmBtCic+pQQc/i8vFAQfIiapoB77r2X3W3Fd0WIjvmJt?=
 =?us-ascii?Q?mB2JUPqkSnyLBxO0uqSJUwxXRwcvGDyTQLC/eBCGtb7vz0Qno/BeRTa2p1zW?=
 =?us-ascii?Q?tniS3TEDyMSIxbs5WPuteTSxc1kcG+aHe7bLqko41Rs04gW0n7anEapTFbK4?=
 =?us-ascii?Q?Vos4EN72kkHHymd2V3YyCLQPTUzBTf4XNv8GArTY4uXFms/EgJ3nLj2Y5nxR?=
 =?us-ascii?Q?yvZqhwfIr5vEcDfVsi3JboDzpGmNp+D/hgpjtFgVJTj/rtzkEFAprH7g+QIm?=
 =?us-ascii?Q?RHGgegVhRye6fljB2YA2OZex+IShfb0R4CrlzedwA3q5gTlPRKjHBdppzwpI?=
 =?us-ascii?Q?jRP2ODboEEf4lrkSq/Jok2QKiKXZQjwGvl66ymm10CRVLVZm+xBzxNRksKll?=
 =?us-ascii?Q?miWVIsUEUac0yq9phAj6O0ljaq1VbxafNfux8yoxRES1rQxfJNp1JSKG5Sgo?=
 =?us-ascii?Q?U+mItNxCcA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f247507-ae77-49d4-0576-08df55d97cc9
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:47:50.1626
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A/Np4lYdB2duz6pnkfiPmOfspv0ANuN5Z6GWUH+rHWqIIUn1vXfYddJKMTxFQxdaLGZQuTzbHhUe/SUJ8rAy17XVdhCgN22Vx9ce1U8wDEQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB2042
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 09:48:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252358
Content-Type: text/plain; charset="utf-8"

Show why a test was skipped, and count only result lines in gnutls.

Tested by running each script against dummy tests exiting 0, 77 and 1.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-core/libxcrypt/files/run-ptest   |  2 +-
 meta/recipes-extended/pam/libpam/run-ptest    |  3 ++-
 meta/recipes-extended/procps/procps/run-ptest |  1 +
 meta/recipes-extended/wget/wget/run-ptest     |  2 +-
 meta/recipes-support/gnutls/gnutls/run-ptest  | 17 +++++++++++------
 5 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/meta/recipes-core/libxcrypt/files/run-ptest b/meta/recipes-cor=
e/libxcrypt/files/run-ptest
index 24c056ba90..1f5528a0c2 100644
--- a/meta/recipes-core/libxcrypt/files/run-ptest
+++ b/meta/recipes-core/libxcrypt/files/run-ptest
@@ -6,7 +6,7 @@ for t in *; do
     out=3D$(./"$t" 2>&1)
     case $? in
         0) echo "PASS: $t" ;;
-        77) echo "SKIP: $t" ;;
+        77) echo "SKIP: $t"; [ -z "$out" ] || echo "$out" | sed 's/^/    /=
' ;;
         *) echo "FAIL: $t"; echo "$out" | sed 's/^/    /' ;;
     esac
 done
diff --git a/meta/recipes-extended/pam/libpam/run-ptest b/meta/recipes-exte=
nded/pam/libpam/run-ptest
index 9c304aee47..c6e0852401 100644
--- a/meta/recipes-extended/pam/libpam/run-ptest
+++ b/meta/recipes-extended/pam/libpam/run-ptest
@@ -7,7 +7,7 @@ export srcdir=3D.
 failed=3D0
 all=3D0
 for f in tst-*; do
-    "./$f" > /dev/null 2>&1
+    out=3D$("./$f" 2>&1)
     case "$?" in
         0)
             echo "PASS: $f"
@@ -15,6 +15,7 @@ for f in tst-*; do
             ;;
         77)
             echo "SKIP: $f"
+            [ -z "$out" ] || echo "$out" | sed 's/^/    /'
             ;;
         *)
             echo "FAIL: $f"
diff --git a/meta/recipes-extended/procps/procps/run-ptest b/meta/recipes-e=
xtended/procps/procps/run-ptest
index 7e132653b0..6240d2e360 100644
--- a/meta/recipes-extended/procps/procps/run-ptest
+++ b/meta/recipes-extended/procps/procps/run-ptest
@@ -16,6 +16,7 @@ for p in @TESTS@; do
             ;;
         77)
             echo "SKIP: $p"
+            sed 's/^/    /' ./log/"$p".log
             ;;
         *)
             echo "FAIL: $p"
diff --git a/meta/recipes-extended/wget/wget/run-ptest b/meta/recipes-exten=
ded/wget/wget/run-ptest
index 4677e300dc..51c0483229 100644
--- a/meta/recipes-extended/wget/wget/run-ptest
+++ b/meta/recipes-extended/wget/wget/run-ptest
@@ -14,7 +14,7 @@ for t in Test-*.py test_*.py; do
     ret=3D$?
     case $ret in
         0)  echo "PASS: $t" ;;
-        77) echo "SKIP: $t" ;;
+        77) echo "SKIP: $t"; sed 's/^/    /' "$t.log" ;;
         *)  echo "FAIL: $t" ;;
     esac
     rm -f "$t.log"
diff --git a/meta/recipes-support/gnutls/gnutls/run-ptest b/meta/recipes-su=
pport/gnutls/gnutls/run-ptest
index 5342f5d25a..c59912868e 100644
--- a/meta/recipes-support/gnutls/gnutls/run-ptest
+++ b/meta/recipes-support/gnutls/gnutls/run-ptest
@@ -5,9 +5,10 @@ rjob() {
     local log=3D$2
=20
     # TODO: Output will be garbled
-    ./${job} >> ${log} 2>&1
-
+    out=3D$(./${job} 2>&1)
     ret=3D$?
+    echo "$out" >> ${log}
+
     case $ret in
     0)
         echo "PASS: $t" >> ${log}
@@ -15,7 +16,11 @@ rjob() {
         ;;
     77)
         echo "SKIP: $t" >> ${log}
-        echo "SKIP: $t"
+        if [ -n "$out" ]; then
+            printf 'SKIP: %s\n%s\n' "$t" "$(echo "$out" | sed 's/^/    /')=
"
+        else
+            echo "SKIP: $t"
+        fi
         ;;
     *)
         echo "FAIL: $t" >> ${log}
@@ -88,9 +93,9 @@ for t in *; do
 done
 wait
=20
-skipped=3D$(grep -c SKIP ${LOG})
-passed=3D$(grep -c PASS ${LOG})
-failed=3D$(grep -c FAIL ${LOG})
+skipped=3D$(grep -c "^SKIP: " ${LOG})
+passed=3D$(grep -c "^PASS: " ${LOG})
+failed=3D$(grep -c "^FAIL: " ${LOG})
 total=3D$(expr ${passed} + ${failed} + ${skipped})
=20
 if [ ${failed} -ne 0 ]; then
