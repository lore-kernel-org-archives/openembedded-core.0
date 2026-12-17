Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16712.1797497682334407326
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 00:54:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=iSM23Ebs;
 spf=pass (domain: est.tech, ip: 52.101.69.41, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DPVm1kUEVIc24OW1YB49R48d4OeOlDUAl2s3Z1vtjPwGGvKhpLNAQT/j1qcep0R2hbJ0nGpeXFR8hY1Yyc2KmuS5SvTlzr6n5OxuMNFoyg+29hmg690Hywz9BQwqFzbO8QCzlEA3XDRtJ2dYk3vUvk6dvxq4nimLNraJ9J2GO7cTrOyWV/IZZ9Ek8zFvKc1FbFqNdo0VCxTeeLzYWNM6ueLSJTIpVC5PBN+NbrTw32+s/cE8AcSkVrI9mKbi9FKvgCUvKsIgcXRr/EVZKqQPtdEAwXq2efEASNate0x1s4AvZ18ANUIKNP9Zza03ugMVWLRk9G5Ox+n4GfV8Vln5WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9VDFK1hDWquXg8gbornHrA2kJRY/5dd3Srz6OMO0BZI=;
 b=Go778rLJlTz7ZW5UkPIeSKRn3+LV1Ki5tY5FWTXRHrAhTSqRDXI9lJmi2thRkuICIFPuE3BdI8OpW7XdmUjbHMioLJmLB8Nnn/zVaBJxxbYMSIel1Ohd/f+oc0qAD8G/piP/K+m54fabFxajU0BG1ZTMxwC0gkbjtclLvSwb8hNkgV+V+j0snaVdq2jM4xTVUsRE8rpLJmTk/Wc0FpMNZ6FwO4d2W4oJsuGQ1CNtC9fgPHbpFDTDpFZ+mDKInkANfNzBEVce605JAabmQvlSVuiPsHEsCyeoyaI8Bp0csi9UMA7PyuRi/XZXg1Tle6yiUGPvUQRunDZpCq0MLP4cRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9VDFK1hDWquXg8gbornHrA2kJRY/5dd3Srz6OMO0BZI=;
 b=iSM23EbsWPmcOzf9kudiEhKmoCWAD94RWsUO8Ye1whjRRF2m2AJipOROU7BrSAQ20BICAXx2C+K6xxYR/bVGwH39McEUVSYtuFpOjBIzBCz1DeH6TOS0FmQvwW8IyV8TEEIxibR7+yLBS1RsA+IzwcgeW+0AC/CK71mWgPEfOSb68/6cHXE+lC9+zi+8v4lNkVnWKVPcn2OY4E37yPrCRTgCFcN09bf0AH+QHDBRGVEvKXbbh0UBYAg/zrSuzYz/0H4VJ5gRwXe/G6wDZFlijfxbmwCXASRdWg9uctYgTyoov3khzdR29X3kmAFCsgv4I5AA8v71tgMi+qZ4wtRigw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by DU4P189MB2753.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 17 Dec 2026 08:54:38 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 08:54:38 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Thu, 17 Dec 2026 09:52:47 +0100
Subject: [PATCH v2 6/7] kea: package kea-shell in kea-python
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261217-harden_kea-v2-6-fbce61f52134@est.tech>
References: <20261217-harden_kea-v2-0-fbce61f52134@est.tech>
In-Reply-To: <20261217-harden_kea-v2-0-fbce61f52134@est.tech>
To: openembedded-core@lists.openembedded.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797497604; l=1597;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=0o6yv+anQ/pj8tvOhfmc5fXJhHZYmBhisE8EedxweRQ=;
 b=kAPfmWArGQz7IrZT+0wojNlsM4yjzGlXZ8Sj90O4o91iHyeMW871wwM1TQmKyZGL22BJN3eRi
 UKoWx8QA1wQD3sggEC0QlgY/ach0h9rEuIPNpybqWByk4jfyZsO/u0f
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: LO4P123CA0407.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:189::16) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|DU4P189MB2753:EE_
X-MS-PublicTrafficType: Email
client-request-id: 76945e3c-d7e3-4683-921f-b3c9db480a0f
request-id: 83f4f425-ee03-475e-e960-08df5c1b54f9
X-MS-Office365-Filtering-Correlation-Id: 83f4f425-ee03-475e-e960-08df5c1b54f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|56012099006|11063799006|22082099003|18002099003|261022075727099003|261026140227099003|261102123227099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: UGIuh+64g6hU8ypoIudf4EUNE6ftbMUtWW3x8TnfMHpI0n+plhmbKwgY96Pkc7/l+LRKif8yf7HZQyYi7/ADx6r8Glw3OPWfgOe0xLwAfpHYJr9vTs3dmrpxn+jYgnT7iWntXVai1H/j9EvprSHXW5soOYxTjV5+HZDhi//10RZetbLiEopiCAFWAb1rwSGZtecuWXYg+L/TqQ0WSptPfHQuPMvbErz1wHWWEHAMsSgmKp74xx1EqDshKoa6E5aWxwqlCvtHio9cWRIM0Y6VsGEpZEdjkUNpjLDTiZbInhOejf6SHgXaNKFqR5nZcS76Nv/6pHFpMEo7q4G0f/2+lmac3vU+VTzF8U4BE4u6AIX+rzvrr9jMUH3pNfrW2x3ZAlqOET1JKCG7Ge6ZLIpVuI2Kiv27ImM5XlzBrW8Dei2FBhRH+jsEk+knjECPbV+Ek/DsmE07tndRSHRNo0ZvWVv7HK4bMrm5uP0M6fuYMNsgHTqfbd7ySIwDxaFiXGIniFMZefd0zUD8VWmfuZUwqBZrPLo1x7azTVvHkigGBsOMcMVO9OC4mLarDzyYQlEI4YsG4cFvit9pUJuEnttVO9UDYMjaWeRwSvK5/p9MXgVsLRA4RlJTby8OwiM5DDXpiZUQiQyqtPG26i5J2+kW1vVHqA0PlRq4k+t2+mfbJo8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(261022075727099003)(261026140227099003)(261102123227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Vm4VzX+JSM/5toajCeKYqD3UUe1FIQhBlDuhsC1ndLlSm7/B5A47L0upA2mC?=
 =?us-ascii?Q?JIaUJpConBKDKuAoHczJiqum5a8vD+JoajHdi0B0HaiEqi97VHqCXxvXyXgh?=
 =?us-ascii?Q?4Aj5/H4WHdmaxk6WSPJb4u2CtT9ouGb6oWEZHlYw3YCKtiwVD+MYDF4GUo+6?=
 =?us-ascii?Q?cdhY3fbeTNDEfmjxEq9LlbYXAyr3vN7MKbzURDUq2JI/Afhe/c0ZyOvWoXat?=
 =?us-ascii?Q?pB1LxIqMHOfVJ3zXOBU6wbqFYwy40UMg/IDCEMl3nGkL1CwtRdcnNgN3emEH?=
 =?us-ascii?Q?mklq5CzUmf3YU6KCKJdY6F/18AaDDU2veDISjOr5UZxzltO5ChO/XBSC3iC1?=
 =?us-ascii?Q?pRQMBjVFWERsN491ArgeC+YoZ/5/yTgWX1OBRPut93JzilUzatQgsTd34u46?=
 =?us-ascii?Q?YxnpTGqK2CuWnLCKU+JU4d50P3uj5TBXFfCOFH++myR3GFNyIMq6eOHhDMJl?=
 =?us-ascii?Q?J/LAaQ4sH2ANJP/caENmRmqFP0lhzimknEbadWhGNXW8fQFBqpPPcXyFEwvy?=
 =?us-ascii?Q?T//DfTuWSd0wPQQFut8/HbzArw7b7TDCA66/OMfKeEPAb3tt60KKP/4YgNaP?=
 =?us-ascii?Q?XEcMrhVNmmMcifYdvvbWmSlREIdhsnEI7ENV4FNT64jTXgvUfivqa7tb2X/A?=
 =?us-ascii?Q?aZWoygq9tz27t6XYQ5n8Uc1JTq5+5XDa52D3VLUAy8QRenSWEr0dXQrKIocX?=
 =?us-ascii?Q?NBysNfj+Xwb7kP0w34x+3c0W+/8KnM3ZqGHoPK0X6DC5o6Aux99icHuc0wEn?=
 =?us-ascii?Q?wUR787P+OJ4nKFFZ8/G2o5vtWxWPszIGfBX2T6ogeAB5pDYJYROjHG2lT7Tb?=
 =?us-ascii?Q?5bOGkwhhcyoKiJB3OA84qTHRK81yCkgkcPB6chU0zDepyFN9pp4qhROceWJY?=
 =?us-ascii?Q?3qOUIj2ZGt5EGabXnQH6X1Vm6n72MhBLgkQ+Qq/RYkf+tyJVIXhHy0AEgi/i?=
 =?us-ascii?Q?4/dger5+y6T6NsaCuyB6WWNzBPqchjzRyQ8+huHQ+3Ft6+WL3asLqPGJjviV?=
 =?us-ascii?Q?dfKQ5cc7jwpJ7LXbVoO7oDkkMVSmxrbR90Rj8CrN9DBwmr/AIzb83c/caWdw?=
 =?us-ascii?Q?J5ulTsVHe4zqoT56ueaOvAngb5+zlc7J/FydsBYJRT9FBkCRg7RWGr9THM2a?=
 =?us-ascii?Q?f/fREN0Z2qjmuOmEe25LgpftPD/Cuwxe3yvTPFutqEHh1Q7anMrAQcXNTsnd?=
 =?us-ascii?Q?g1nDew/FdGgCwQBmzT5JVuUXbtzwIENx2eBNal9LTqvmd5nL6wQtNMkHXmIO?=
 =?us-ascii?Q?0iMqeI6uV0FCA8anyfZp8eXeMcV3qvYgymdESW3pMJ7wQOlEPO0DQJmATnVM?=
 =?us-ascii?Q?90PhhCWSdK3qNtjgaYkE7y9v6XvDmuH168/KbPybvY/7a2/qNNUcHNHfSU3Z?=
 =?us-ascii?Q?JskHET0tVQfwbg/9/bIcxsjFr7Rk3tGjtJm+clM3K1x/fRrTcHjB8UWJse43?=
 =?us-ascii?Q?CLhFKCCn340Bu9P9YvQ7ugMwseU6eH8UrauN7S+Rev8r9ZhChE0Avx0M+k38?=
 =?us-ascii?Q?woqJRV5MTooajHI7LkMiwzJLP/fjZW5eco7S8LJGgsAGTBtbiuhuD9YOaZTp?=
 =?us-ascii?Q?gcfv2tJSBmTWaZGwUXodmy8hI1dvFYWR6R3fjfWoyVN/oc/+k9xnl3gRcLpK?=
 =?us-ascii?Q?EGW9Av0WMNke5tpNmnzAmFh14ouyjwFBwCysm5SLw4HYb8q1McMMez9hWkdJ?=
 =?us-ascii?Q?KhAFQFxBAVklIccsxueuOp0PB1cRHfE30DSVSXSeVqqhVATa8FIiVouaBGir?=
 =?us-ascii?Q?YKYw7dnBfw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 83f4f425-ee03-475e-e960-08df5c1b54f9
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:54:17.0129
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S5/4WRee7vpe6VttHLBtBICMkNI8tTOYrQYaIAcIZT5gkQDTI5NjD4GDasTn4/kZMDPj5mD/6nP1solfHh/Inw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4P189MB2753
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 08:54:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253160

kea-shell is a Python script which imports the kea_conn and
kea_connector3 modules, so it cannot run without them. The modules are
packaged in kea-python, but kea-shell itself ended up in kea, which has
no runtime dependency on kea-python or on Python at all, leaving
kea-shell broken unless kea-python happens to be installed as well.

Package kea-shell in kea-python, which already depends on python3, so
that it comes with everything it needs and kea stays free of the Python
dependency. As PACKAGES prepends kea-python, it gets the script before
the kea package does.

AI-Generated: Uses Kiro CLI (Claude Opus 5.5)
Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
 meta/recipes-connectivity/kea/kea_3.2.1.bb | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-connectivity/kea/kea_3.2.1.bb b/meta/recipes-conn=
ectivity/kea/kea_3.2.1.bb
index 7039dd6069..7b24dd562d 100644
--- a/meta/recipes-connectivity/kea/kea_3.2.1.bb
+++ b/meta/recipes-connectivity/kea/kea_3.2.1.bb
@@ -109,8 +109,9 @@ CONFFILES:${PN} =3D "${sysconfdir}/kea/kea-ctrl-agent.c=
onf \
 # The sysvinit scripts use setpriv to drop privileges
 RDEPENDS:${PN} +=3D "${@bb.utils.contains('DISTRO_FEATURES', 'sysvinit', '=
util-linux-setpriv', '', d)}"
=20
+# kea-shell is a Python script importing the modules in this package
 PACKAGES =3D+ "${PN}-python"
-FILES:${PN}-python =3D "${PYTHON_SITEPACKAGES_DIR}"
+FILES:${PN}-python =3D "${PYTHON_SITEPACKAGES_DIR} ${sbindir}/kea-shell"
 RDEPENDS:${PN}-python =3D "python3"
=20
 FILES:${PN} +=3D "${libdir}/hooks/*.so"

--=20
2.55.0

