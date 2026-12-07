Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10853.1796625153521022418
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:32:33 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=YY3ujJwT;
 spf=pass (domain: est.tech, ip: 52.101.66.43, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XxsGBM3gmoIDXpWWpdr7ZhRxCvuqy7zHr0GEvnvuyTD3nmUgwZPF+zMGjqFqryHsDQ1wYedN7kKUWk2sG6ElA2AQHJx6djl06JFHMz8l56S3y2JnNIPDIIYmSwC5yI/8qgw0BhePSN2LGi7gtpoSPxqCVSslZGpyYrPMGFvF3oMhmR3K/XwTa9BQYdkfOREqZvbji7zVfmjbbd3B0Yjsy1jvRfz8N9dvUuskASs8oap7OQeeOsNZGap+KB3f3vO3jJYWJR9JMJG7+99ZLSoS0ASAAnXnvZrVu/Ej29gekWfIpXCM7AfPIOJ0kMY4a9RlDns1e9zFoWB4y3lJJK2Xxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kZHE3g6/3eYBfAJBIDzg5jYaO7Gra+AeR3YYmOXqrq0=;
 b=UHsR+2V9tm3RcDI/PThAztIWF5WZ8D4t3m3Bw+I6PtTWStOVFLxUMudg2Il+Ebinm5hTe/BNSfcKYAQuPVp0T3vH0L4w999AFr5ku1lEte5hEDCOvqDTYJvm7es6INcBBAkDj0Qll0ZEjwC/WoyishmzbDfoMM/ss55T9GFPwtiPf6KhTzUMMh2udoo+UciBKQRaa6hljdkPEz7on5WXJDCMGMreRCeiJvhfJooDTeRoRC7hdZTSZGpSuPsVDXthIbVsWKf3rwwrapa+loZYZB80niomio4ETSoSDHvz1le4Zos8lUQX5pO4/gaSH07dOCXbec02yyD6HQrQxfiWMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kZHE3g6/3eYBfAJBIDzg5jYaO7Gra+AeR3YYmOXqrq0=;
 b=YY3ujJwTkHZQ9ipklJInVk0FHMLHMQrboAIqqSfAu9R77nm4s2b3B2lmfWaWnOXj4UV6zuXleCsvj8SnPjY4HjqB7XPokdrYiDzwxjc7ceJxtwe/BVaQSsaJuUzAUrdE6W8vWH9GkdHbOqZI8tciD2hU72xKGZtqkX9GWzXMoaWMTNpQJYpXfmKjOA9VWZ53bNWeIX6GenzSNs5s4kS8GV1qmgqW9KZEzxaj0nd01oHil/MFuGMhyFwU8EJnAQltK1PvTdTZ0FXsFSoV+qi8PU2+YAyRLJN+Of1urjR9pYDVm0JNVwBh3Oj0+1iIxj9ke29bI/YpTgjpcqXvZO1FwA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM8P189MB1265.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 06:32:30 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 06:32:30 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 7/9] mobile-broadband-provider-info: upgrade 20251101 -> 20261111
Date: Mon,  7 Dec 2026 07:32:12 +0100
Message-ID: <20261207063214.5535-8-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
References: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZP191CA0063.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4fa::7) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM8P189MB1265:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3921f8c5-e789-42fa-9cbd-760976f97be2
request-id: 2a5f7f98-b424-4727-0860-08df542bde6b
X-MS-Office365-Filtering-Correlation-Id: 2a5f7f98-b424-4727-0860-08df542bde6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021123027099003|261026140227099003|261021121427099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: z5uFB0VgVILXOZjAX107xgV51/EBgVUquLoqqAcaEGr14eUgOuGsBQawXolxPHXNcbgrnEorYgtYizgHG0L1cuKd6fZn7B4kjf9coZATjkIjbTbTFXtpq/5r+ibf5gD/YoF1lbb6HclLFuM74oaPgNUn5TnoKILZFUQc1F6Q83Qd+uFqFvyXwvl1W/XM06YgqVAh3iEvmt7hatzDpWvlNV471d+lUiDGjx8KyWKkfbKBGG77ir+f5sj18SKuNN6LRRiR8hpmccnFNuqA77HJ3CJe16eOkebt/t2y/BDVMq4W5LgBj6k3TPwfhFj+yx9/U4mnT2EbuTYWJ4OgAqjLS04kX3oL0SkICOw81QzhmJ72KLvbdlLLbkJfNsvgyq9mQAyjEFixFxmwl7QNTrFPLuKe91AhcbiLcfiXP1w+V2Bai8lCA+pvfkhmt8/NQzmDGS9oPZXtZZgi9hqVdC8AULnltFHDLbzT8h/lH4DCTtdITjlMchnvGfr/3J+w/KxclqAaKy3ujJHBRzGkUs2ZgG3w3UgJl5zzHSUMWhod9X1KFj8NFE2nFViYRwGKkpPX1rULCFSpfmOgH1Q7vOFX7ZcFPUNPyimbsRn8LfXOc84=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fVuaZskLnj4ninh6PLNCtuYvo9VniLTdjwdfhKQ9/xdslb618mG6eF8xKseK?=
 =?us-ascii?Q?/9qIYeZR0LNt4PJ/Vi0aZ4cBAilmTtrRoJT3wLlXpn7CzU9DHs4fiM0BrC+N?=
 =?us-ascii?Q?9bbctQhEjRKX9g50cNmDQit+zjrSMP5UhIlxtf60f+qWcGBfSb186c/EjL+u?=
 =?us-ascii?Q?VgU5/9pfq4wBfZjlHQiOQzsO0rI7eqCzsjVTyU22/BrQocZYSvgio9ZA4qu5?=
 =?us-ascii?Q?ym5sTDjpud7XbiXi89LbWVymiq4d9FJCSmnXC7IPMc2WBjLS1JGz7JF0lE5Y?=
 =?us-ascii?Q?F07j+LD2U7gpiHAVZtBjUA+MSrbram/jPKg8RN/zRgcrBVuVU2IRWV/BT338?=
 =?us-ascii?Q?42SbtzBkoJDoNvbd3w2zJD07JEzK61a5t49TdximCqPPRu1/80yKhDP3WUIc?=
 =?us-ascii?Q?kcQLaYd9N0sa4P6Eo3PNdyBgUBjTZbV7VsoRbS85u45tx0EeEZs81teuadD2?=
 =?us-ascii?Q?3rLIW8jAMY23UvVwYr+woCu88fpNgU9Dz8NBhJNMs3NsYJRnVuoCfQ0ZBbQ5?=
 =?us-ascii?Q?U9oWXJ7gqTKDNvZGD+6XKHJx1EF9K/obNzYmuEyO/oZO5URguOJGZOThhNce?=
 =?us-ascii?Q?RgBDI75hQNXm9Q9PbddqWPILr0gW6nZ2HDxjqq+JHgvzq8KmB28dUx7O9j3W?=
 =?us-ascii?Q?slkhBFVJnKyU4Zulr3BZ8YBdncHWT1vau73xr1RRNRhBzGtxG6hQRHJtF7tS?=
 =?us-ascii?Q?ypAkAY7XYZSFY1pUdmI2ODcwLUOohfr23B2Qzn67QGz12EjzjoOlYf7rb8BU?=
 =?us-ascii?Q?fgDC/SAkSZiOxrRiqIGxawDfvrClONaqw+sleJYpcd5AJgycpRVX38PO6AlJ?=
 =?us-ascii?Q?j1QjdDODQVDSCRjun1TO3EF7sth8o4046Fgwi6sg6R5GkDFWDUGF3Sqivh3w?=
 =?us-ascii?Q?r8ixxF+6h8p5xK0wYqFwsNkeOF+tHmlaRIKWCh6np2X0RQFW3aIcNAd9A930?=
 =?us-ascii?Q?6DnN9DR3sj7KcHyLlpWyb6Y51nqEetUcGpvOKU5AR7pXallT7ZS+rSlXJbkn?=
 =?us-ascii?Q?5+LaKXAC5QZjoeSXrdW4uBZZwLWSou7sCUpC92v6s/QCuc/jwUUb5Zqwma8p?=
 =?us-ascii?Q?fF5XAQ0zJANmqAOSqavODoqU6yHTACA8eI4LQKqGJTdBzXgAhHuFee+QhMkw?=
 =?us-ascii?Q?OmXZVxGAVtaValtRVJO+fLcGginsL7XwnxqA9W5bYn3XA1sl8gkGgh7HoDAZ?=
 =?us-ascii?Q?98+wdwv6Dm+MY+Ag8HZ9HsDgYD9Be7y4c8UPnE/kjsnRJrWVdtDMzd6c2I1P?=
 =?us-ascii?Q?xyt8G7hi7nEd1sTr19IaVQD0xfeGhsyAMU+w/evxHwqjcqUnHdBNpb2l/oEF?=
 =?us-ascii?Q?K1+EtZVzngGHnOQ7Xsg33aBroJY3MWR1tv583dA7oPw7cYID7t/wqgADaZGN?=
 =?us-ascii?Q?VUCa0V/n1PGmFNtVYYDmKOv2RbaSKRen9qdYh7sbZxMRRy+ssHvN72zBEy0C?=
 =?us-ascii?Q?3dM4vbfLGaeVx/kdussw3Obpm3beKjUZefP33P60QY09t4HKNlfvn3TMHSrU?=
 =?us-ascii?Q?H3U+4634qg99qQJO1DRlC1TlWIw5L5TPwBnikT/+ofvCo2DOm3/TWZI1mpz9?=
 =?us-ascii?Q?fP2Q9/WWwtlDNRVkAs0vAhSrT7SeZA8M4F0GYYj+6szE8kUAut9ehMxWqqvZ?=
 =?us-ascii?Q?wf/CWxD/dO2rS4eODNkvcu9IEhtjkSXURHyFnUYhby7RVhraAIcDab0CFJV4?=
 =?us-ascii?Q?li8iXBfLvrg/O+5oeObuLvEI4m+M6FYf6xogG+PFfVQdiTkFgfbcNHvkvumK?=
 =?us-ascii?Q?6zJC77RsCQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a5f7f98-b424-4727-0860-08df542bde6b
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 06:32:30.3941
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NnKSG8Z/tUMjAq1b7142YPFFt0H8ciSXbt7gYrBEEePoku4HMFds9OOQZPKmMGFoRazMUA1aKjKxSDBLS2zeoMAMcZ8H9TCW7W56ZM2YE+g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P189MB1265
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 06:32:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252172
Content-Type: text/plain; charset="utf-8"

NEWS: https://gitlab.gnome.org/GNOME/mobile-broadband-provider-info/-/blob/=
20261111/NEWS

CompareLog: https://github.com/GNOME/mobile-broadband-provider-info/compare=
/20251101...20261111

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...o_20251101.bb =3D> mobile-broadband-provider-info_20261111.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-connectivity/mobile-broadband-provider-info/{mobile-br=
oadband-provider-info_20251101.bb =3D> mobile-broadband-provider-info_20261=
111.bb} (91%)

diff --git a/meta/recipes-connectivity/mobile-broadband-provider-info/mobil=
e-broadband-provider-info_20251101.bb b/meta/recipes-connectivity/mobile-br=
oadband-provider-info/mobile-broadband-provider-info_20261111.bb
similarity index 91%
rename from meta/recipes-connectivity/mobile-broadband-provider-info/mobile=
-broadband-provider-info_20251101.bb
rename to meta/recipes-connectivity/mobile-broadband-provider-info/mobile-b=
roadband-provider-info_20261111.bb
index a4e93a97f9..2e2b81f967 100644
--- a/meta/recipes-connectivity/mobile-broadband-provider-info/mobile-broad=
band-provider-info_20251101.bb
+++ b/meta/recipes-connectivity/mobile-broadband-provider-info/mobile-broad=
band-provider-info_20261111.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D87964579b2a8ece4=
bc6744d2dc9a8b04"
 PE =3D "1"
=20
 SRC_URI =3D "git://gitlab.gnome.org/GNOME/mobile-broadband-provider-info.g=
it;protocol=3Dhttps;branch=3Dmain;tag=3D${PV}"
-SRCREV =3D "18cb97517d9c831e1d2ec057e62d04fd3665e10f"
+SRCREV =3D "31d5240cc4712f615813aa2bb550244079a61f13"
=20
 inherit meson
=20
