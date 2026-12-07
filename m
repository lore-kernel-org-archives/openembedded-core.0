Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.65])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10950.1796625159464652889
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:32:39 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=GWOjnD1p;
 spf=pass (domain: est.tech, ip: 52.101.69.65, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FKj9IpQcZxfcL5LALbWpLTt+OPl0JS0A4jVQWJB36lH3TEcC1YCTlr2QhKNRIGKVgL6XOyXP3dxF84vUUgfrca6MS6dRe0YlUUzz3rFjRvMXt3nqHA93Vs/j3L2A0nRukrp0H+1D9uszaHFpnNMDlwywumopVGvlhehzK4WA3JedvPX7ZBACp+A58oHVgcBZHTd3QwJcN+vwy1vxnei9uYv5VZrNP/qMbgI6JuTP47xrszxy2RHTkzteeA26QcvY9/Y7soP+rYsTbHvSPd40KIBLwhiWCiaDGsOAihDO62uNRMmIia4mkBnLufq5kVvuHS5vX3cfVkuPvBfDDhzbCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kooqys3uspwU86J2AWNjNbov8o7rzZ/P8hLkJX14Nps=;
 b=t7QtMGtnF4Wv3bwdyLOti8z1A6NnJOugB7jNml9jOMuTWI/arN5V4F1WVXb+NuufIggLnardrrCgkER46v6gvDR6JKVrOx3N79GyTw58sA455AeNOP3APns77IFZPs0LQi3KDCRAtfkbG7XDyNM+RasBkkvWpzH7ekgqAzFzm7FQ0SYc8Pfi5ArgZAIjaNBgVfFw3AT2GP9f3OIAWyudgRo2EvrWxf3kp4UvBnvVVPgJpxzaRDLhOC1IYFdJko+bSZ13PAsLRAxJtqtODcrtikuGgg0zQFjm+PU+U3/vuyHII6YZkaya+KPWzAZLGvrxrRYMYzzhG8Ub1c74NLfA8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kooqys3uspwU86J2AWNjNbov8o7rzZ/P8hLkJX14Nps=;
 b=GWOjnD1psYAi3t58yf9oyXzUZdtvUCCqbkzvN5LJIcJuLSzokX9ST81Ffo7F1Gi5aSsOF9+EYPttWTK5QNIe0ynh0/tl7B44tM970dki7Vk+QlTWIx8r2851NbH73P6Zywmi81hgXaZk4b5jxYAbedG58HOOuxQFyvGi6EOC5yK3vf6Vz0lxJ1yGinUWrOYocISSUKjTahoAsHVW3dMAQrPQ2BolgQBw1FPfJ8n0EI5AVTqmGk8pPTdbIvhbp/GQN90wtYUeQwiXa8DHBJpwDWDItYb3KklDMDiDbPgBkyG1hs9BSgRJoXlHwSudbTrW60+G8mTV/oqRE/oqvDdwtw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI2P189MB2656.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 06:32:34 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 06:32:34 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 9/9] rpm-sequoia-crypto-policy: upgrade to e8bf08b2eb8b9ad6dddd2090e2aad54fdb6d2103
Date: Mon,  7 Dec 2026 07:32:14 +0100
Message-ID: <20261207063214.5535-10-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
References: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0142.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c4::16) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI2P189MB2656:EE_
X-MS-PublicTrafficType: Email
client-request-id: f0fee951-c889-4b56-b2a7-8e7abbd3b7d3
request-id: 234fd317-5c10-4f4a-71ef-08df542be0dd
X-MS-Office365-Filtering-Correlation-Id: 234fd317-5c10-4f4a-71ef-08df542be0dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|10067099003|56012099006|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|22082099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: e6RJZTGwQhdunYF8ijcJLoOUnTOhTXHAGVS3KoiGxsJXMW6xkCB2Eg5z2ttPtDZAuu2nF8BqDCN+wClfM/TSK/G4llun4X1uiM5sxURasIE8LZLejKj7gVm4Vno/NRJJp8avfClfyeFunbW6pKQoB5S6HIYtHL/2OHnU6AqoIkN0LcO4oft7Aur4nGWQ8R1493Mi8jEEBM5Ss6ep+gP7Ni0UudLeZwwKCa9vO+ezRZaFUuwN/5KErTyQJmkeKzUQe+5iKoIgCHMR4K1ngOYQbjbe+2zUdIogjILzOT+pwBZXpq8v5Fo3qgmILQH/RWJhlMMZKkcnT5gT4K5MOrJwCpHElhFgJLE3TYvcqY/LUq3gtau/tyB4tHsNNU/0bmZrp98JYEmHbooMsdmEAc/ZFa/ZKW/gJzdFMah5Qz5rpoHRGvAkay6tYJXBMiotTTyEfxi6QyJyJfn2FLhjRJ4GkN0S6nht16uTZQi/xILhrmyHlVuL7oT2kQ/3NV7Ve5B0iF1iwDBwM4dvW8oUT7Vh21fMPBYBLAsCn/EZVpdZcrjq+zeePRgzQXMYbx4HU7rxuCtEjNb7BFZBSVrwtpybEL9912DZ3lUs6StGxya1dyHYypQbxw2JnZK8v/wXsV3UWpf9rQOZ5Ldb+HvOJURpqhcS6usy4q4Tg70kSH3XgJk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DDYttiyAhBwhHjsRMHVn0WHc3q51oyEnwk/6ZHimC/sO95xZirwt1Wb4fpJX?=
 =?us-ascii?Q?Gj3mcyzpmjve3Pdh1JdtEScT/OQoxIT+3l65kaqU8o7PCJ+4Il8mvK6cynSf?=
 =?us-ascii?Q?s+AZiDMrUNBH4D2D3JIclAh5xlPtNKAQY5TJVr8w9TIRRRuzlXVlWVG8tVMM?=
 =?us-ascii?Q?QA1X3FsK+RhV/hVlu3IiObDNDTERSMmdIjBCEqbPkbdWHVZIbDh7e6XcGa8Q?=
 =?us-ascii?Q?aMaMK25VpiAt3QDZQMxcy4TBUZHnQGtXKGpRg/1Dw4eyxuE5TKeRZtJy+vKz?=
 =?us-ascii?Q?hVrcOLm/nK/0pULltkN3b1Kww3QFEtiQ4oapY4vLwJTxb7xU5KdIVG0z5/8A?=
 =?us-ascii?Q?T8yvV25LEkYdSXnhYvTIL8aElYGAzKKHk7I8x/CM2paRsa3bLaKbRs/fMuBA?=
 =?us-ascii?Q?2lZKDKhMm6xvFTdqRzLT+UF3C3kkiDakn9bglquSNniE5ZXrFuoZSg6SQXMb?=
 =?us-ascii?Q?ubpavEfJlhTqakr7NcS8S9TXJ/ofe1vcHuCYux79hLajwjM6dTFY3CQSW2Io?=
 =?us-ascii?Q?p3uE9wsaWiE0wfmOj7axl/ie+l3laH5nih0U/q1P4AB2jVTQcKz0fa7hpJQe?=
 =?us-ascii?Q?KXhIngsFq12TuhXryiXiL5fFUwb43QusdwxbjvBXFgAn02RQfzlpCCB/pRM6?=
 =?us-ascii?Q?pObfMPSKDt9dXOQHCcoW3ck6l9Ja/iI50dyfcGZ7othALuEXkfE/KMqnaKc/?=
 =?us-ascii?Q?hwmyOhXC2ZULZh4grBng0EatoCmM95lEInSbeNSKT/3j6gHyzK1F6fPDiHsL?=
 =?us-ascii?Q?HT6q57/CvtUtx+OrYQqklUDp+3gY286LFXYyBD8FNzsuYy/+ZpIOtS+cklns?=
 =?us-ascii?Q?AQlyK/GB7LqIfPBRKcPg5fGjoLdJcq2jqm6W49e/gEqvxvAfFzcN2A8l++WL?=
 =?us-ascii?Q?h857OibGCukuVc2chYSB0qQqWqlGHinCMtSpZqW/ANsWescPIec7jltl790B?=
 =?us-ascii?Q?6SZIGszcZ/LFKcnjCcM7JhV/dQcKqjUK6AprVMhK1IJ99d17+SZSgu/QMWMP?=
 =?us-ascii?Q?gghvea3zREUMLynTegxi5dD8JRJgFOwIcxgWOw/La4fPLh+uecdsLJBX3iQz?=
 =?us-ascii?Q?MhFi7N7YiqD3ekLpgoLcPEX3wxAcGw6QePFwNbqr5c5Sn1MHpb6PGuyEiZ1e?=
 =?us-ascii?Q?+tYayQafbzQQ35Mc+kKl+/E9TA95AdVIkSMqrkz9r/E6OZDEwBDft1nTah4i?=
 =?us-ascii?Q?8VHtwde/R0Fyz0WIsFc3NRZqmlaXpMg1E4x0yQnuu7zfBZCgYobNCcZl8ln8?=
 =?us-ascii?Q?DYtPVNk94hErNETHETuPGrvA6G/4yCb9X3XK42wn3eYECTLs3xnDLcfAMOtZ?=
 =?us-ascii?Q?TszXRgIdJfrQOusyaeycZ/od7XpT1yIaqnH+Iln4o1Zx9HvQqS0jY6zaA1hQ?=
 =?us-ascii?Q?NGNwhB4DXTtjtv29Z18dlWIhbcQDl+26ZLbaKm2IIzmbxvKktbx0XLPKKJ9c?=
 =?us-ascii?Q?wsrYPwLFMB/11mcvg82wKDvFXVAn4M6oEkmOignCwhCuK1NkTDmPdoh1AaQQ?=
 =?us-ascii?Q?0tV81OAP/yBB6NXR94nhGH/R2XBlN08O5GtY7uAqxtTdKoeFcbCG+9ofeuOA?=
 =?us-ascii?Q?1kyVAImJwSJRIRVMonjn1irpZ/pScyCrvtUcS0lUlsej/c6QI3ES630H27IM?=
 =?us-ascii?Q?gPObZE9zEGOEdsmiU7hPHpxZ0fFYmjzqv0vj7eAbw7k6PxF9rgNYj8AwpW9L?=
 =?us-ascii?Q?p5IkRXjjUoPYIGobPvKd2OI4ANbz9vGyuGuB9v850YBtFKzMl3LMiPx/uSST?=
 =?us-ascii?Q?b8ItEMpl/w=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 234fd317-5c10-4f4a-71ef-08df542be0dd
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 06:32:34.5169
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z6pStt/RpR0EJz3zOk+Q5IALdMFlj7q5y4ZI03altjVJOrgJ94rRHV1k6x+Ngs1ih0rZMf1UHpB4EGaXW429OPlZbDfyF6dBhdgINrJfIxY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2P189MB2656
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 06:32:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252174
Content-Type: text/plain; charset="utf-8"

CompareLog: https://gitlab.com/redhat-crypto/fedora-crypto-policies/-/compa=
re/14a7b30a95489e38e63c61779e2410cbf5884613...e8bf08b2eb8b9ad6dddd2090e2aad=
54fdb6d21039

openssh: remove @openssh.com off ssh-mldsa44-ed25519

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../rpm-sequoia/rpm-sequoia-crypto-policy_git.bb                | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-devtools/rpm-sequoia/rpm-sequoia-crypto-policy_gi=
t.bb b/meta/recipes-devtools/rpm-sequoia/rpm-sequoia-crypto-policy_git.bb
index ab6a3755e5..35f849f05c 100644
--- a/meta/recipes-devtools/rpm-sequoia/rpm-sequoia-crypto-policy_git.bb
+++ b/meta/recipes-devtools/rpm-sequoia/rpm-sequoia-crypto-policy_git.bb
@@ -10,7 +10,7 @@ inherit allarch python3native
=20
 SRC_URI =3D "git://gitlab.com/redhat-crypto/fedora-crypto-policies.git;pro=
tocol=3Dhttps;branch=3Dmaster"
=20
-SRCREV =3D "14a7b30a95489e38e63c61779e2410cbf5884613"
+SRCREV =3D "e8bf08b2eb8b9ad6dddd2090e2aad54fdb6d2103"
 UPSTREAM_CHECK_COMMITS =3D "1"
=20
 do_compile () {
