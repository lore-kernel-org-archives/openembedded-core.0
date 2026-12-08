Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.62])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10435.1796729215419363953
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:56 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=EUG6nVp2;
 spf=pass (domain: est.tech, ip: 52.101.70.62, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X7YWr596RxUmQamWyuN7r9wblm5WTKRYHFqZzHGaxsCb3Iz0+YjdgXMDwjy8oUXCwRJNVJU377WLvtrjZxnaYaAKbIbHvv2ud3lrQxnI81CNYhnWqGlCM53mgNYcDAfE64BYODWtH09yvtZD0tdtpRDpMNDtV4lC8/7YClJMXQw5fuqyb+KwbfBR+4JvC+7x4Q8+Z0Q3SeqqFgtb+h13+AoAhXF4A9NmrpO6SOstnK2gBOyh2MAQlxYa1SePLCFNqCrFDN3IlTlTlvmBOk3M3Lu+95LbuDji8zbITwdGIOmqDVGO0yvRNBTe8aLSNVs1ZTyvSpsiRkB52y24/1BlEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BRv8fvTlAYR5R9CwC1sBrqZBwP0CJCmGzqtt3xojF6I=;
 b=Fww/z7gHQBRcWpCp+HMpwJQhqEa9++iKt17h+WZB1TqQBuz4CVsQNLjl4ybUUBxGsfEU8LJCGpUr/4P+NC3tPltb6adqpaiImDta15MTlxZgCF11G9g2GdEwsn3iCS0j9vGcpCwNs/2Brbng2A11X4MemYYRmjYtD+l78kVKQ4S12JVUAXuGqmG03n3xuoKBEIgwa3kR9UFbtRN/3k7iiVAdbOH7kkeHla/FF/7SNWlqFEpWA6/vAsE05y37nevxHOW3jQAn65CXJ8FV1x5SJGvO3ocbz3c+DGNDExuy1jTDWh5J+PC92823L3d5mwwSshrDI0BlcJp0KEodRm6Fug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BRv8fvTlAYR5R9CwC1sBrqZBwP0CJCmGzqtt3xojF6I=;
 b=EUG6nVp29aEOXaMHVkNQ8ISB0whKYX6AAbYQEmoPepJKjMRsTnAX4JN7BDEK4MXQNaZLP8EpeRghx1Doj4/DHzvbcwNJczvfdLy4jFYJj9IWjJIDm95ML7IMXBKKZw3tkY5lFSx7lLkZgs+QSQgCpxuQ9ImbpGp+8C8wnaOryX6w6jURbzcjsCYo7EEIUjTIYOjIgSg+9xuynIbcq4qIdqUxTkCPjxiRl/zuZugSN21yDkz8ieFsXi6YZ40t6ZWLXehz4TWLg84O/nAtfXA58t5LC+4D7R5f6AuJTCLvWbie1CTmAnUwnQYLcSOn7c9pf083ePR0Aut+xigIKedJgQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB3321.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:54 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:54 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 27/30] kmod: upgrade 34.3 -> 34.4
Date: Tue,  8 Dec 2026 12:25:57 +0100
Message-ID: <20261208112600.18869-28-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0252.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a7::23) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB3321:EE_
X-MS-PublicTrafficType: Email
client-request-id: 094432ac-e52d-473a-ad61-1b21c4a4d920
request-id: e4725e0d-c5aa-41a9-6b6f-08df551e2951
X-MS-Office365-Filtering-Correlation-Id: e4725e0d-c5aa-41a9-6b6f-08df551e2951
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|12006099003|18002099003|11063799006|22082099003;
X-Microsoft-Antispam-Message-Info: iQM8djcwlA9pQ3jbR+yU5xi7md9bCXg6GNfbcgtpPxVtjuNrUC2BuA+cwyUGUTAIxfO2f1WjOEQGo3jIyyv00KCEYBZTU9c9oTHdgG1srC6fWfU4+Qdwc+2vf7LrDCD1gU++IfRKxrQ322xhTjP1CHq2snQuBvorVmCIp+aAVk3b0jPz4sYXfLkr66E2w/FG7A8kQ1fjj6bwW8kC0cLLVfvLq/iYG6di5mwcEVTXDBG5U3ezNhSU0EVMCF6ZIioYqWoKvMGDsH4cUW8Vf1QT/csx6WMfP1w013vdEZw3gCEo3PCDkDlkhlVlZqOfI1SF+KIYHunBM2y+6odG33wzUMyb4tlRncuSdNn3hR5MJ9JDrAv/6S16B+kFct0CS/lMkIoW3fa979l7irsitYJVjYgASTwjyH08A4zjXpvq5HrDIpyB3m5dhbXscD8Hz8FKmY6hWd1LJPPcYXpUGZUJWirJVr3asQLqUzbM/Cf/u4+Kosdz8AEV6WTsblq9THv6iJaXiStpytz0LW1DzGK3wqqWR1tHdiLFKW8RP72gnv+JuspuPoFfva4/iYtJXEYC8/r+/WzeWbpVV2moc7yO1tzOR6u2NR98VfmtJzetmng=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(12006099003)(18002099003)(11063799006)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qSbmji5icc8f5HJpfWxx0+XVfreuns/s0G0gQyaKuM7rr0MyMKPV2BJtrNrX?=
 =?us-ascii?Q?9lzrYE720D2AP4pRqNgI9N4C7xasCq5i5dJ4cBcttHynR8oTqMmAav52NY28?=
 =?us-ascii?Q?sJEytHVylgAtfsRSqr8+X+XITD2Px4JXqo0oR4elncfF9jKM9MvJHLymqihc?=
 =?us-ascii?Q?NP3Dqmoaz74r4CM4m6XztbkHLuh7kcE7yQYf364J+Af+4uYpl85ASK/xrEp0?=
 =?us-ascii?Q?RvYHjOEgCgcT6E/pQkmX0KEoZAYo+qsvj3KWaisBzqVhOXzqcQL0r5D3wcs6?=
 =?us-ascii?Q?JylBRE6Cbn+pQ06gA7PbdyKKKsQ2VoHkvfCaeHnrWWDdvSGX004cROR5v/C1?=
 =?us-ascii?Q?R2IHZ9HhZ6mRAekXeUfb5wxTQ32Sevs0ZRVS0Mj0QTbSDfSQYxnEecJMKHSK?=
 =?us-ascii?Q?7rnrP7i7rzXWg7qfZ+rqF0xzacXYtr+1iElU8DqpoCRnpM53prBCa19Y1yHT?=
 =?us-ascii?Q?wCDNYULkj+pCaVA6f18QA2IGEg1dqrEt/9snksWLILkx7S+KTKd2j1q+s/pu?=
 =?us-ascii?Q?q1U7q/fHr0Au2VFFz2fzfphGytueUYSiVvmZmaJxJYKeR5er/NXFbz9pZZsj?=
 =?us-ascii?Q?Aj/7IjseFsL0N4S152cbrnnJ78/YEuhrSVShab3RYoNRMVdZqHy4wFE2HDmR?=
 =?us-ascii?Q?zsGbEeaiZrmzrb4kgwX4TG1G78iAWbKhnKkBxnx03nKkQby3pqSjT8DLZIpn?=
 =?us-ascii?Q?iqsk5G3Ym4Jx/s7AI1J7AnQNbAsbYSNwKJzzHlL8K2q00rdeaCrWGVVVzaVG?=
 =?us-ascii?Q?1rNonFSfWHlCpTcMtallUFIih6ieoo+VWrxGc28hQ9YGMsnr5EXMRAVH4o0a?=
 =?us-ascii?Q?2Y0ux52GH7wwbKbhS+4kPKW7bH90MSEJwsE5pkrj3+ktNViIbKAU69VCXjPb?=
 =?us-ascii?Q?jxs/JZXjVX2svVVPYjcoqz/mXHRrcWAR1S67t0DJyhEPizaf8kaTK5ug3+fc?=
 =?us-ascii?Q?7Q3ha5DgMluWfNmtI3/DXQ+YWQoh3uQtaCxR7eZ4SMTKUMuuZ1BQ+dmc5lMI?=
 =?us-ascii?Q?+YDCTxTo7whodSNcOfUiXVq4RDdHzeSp6w5JlPvgAuWtdnhhWMEJSI4DgeqD?=
 =?us-ascii?Q?YSWwTeHlYdMnIxXFO8tv8wAPBkcutElzdCYjpx/ye5mIfGkgVtp+k4lKrc5Z?=
 =?us-ascii?Q?2wWebwzU16oK82kN4BbiXCAZruhWdENZOgiGVgZD1fOZ/tDkqpcvBTZ+UJ7F?=
 =?us-ascii?Q?O/eVTUe+zNbio/3FKgEEIOJs3sbjjA02myt4oAMUP/sQH16uwCraVr7Qd/BU?=
 =?us-ascii?Q?BIYcoNfBJoRM74kDXwjmBNTYuQPsvS1595UwtX2rFywYbxUMYJxheBfnYPxa?=
 =?us-ascii?Q?TTM8ak0opQKyNQZ/TlIvT5WI5ttDMC6nCstTkybKbqOcvvX4narL+HYwugFe?=
 =?us-ascii?Q?JgvNvuXP18VF1In1vNBlYZDBPboqT18QGn5z7ZlswUwiXnJxM2a2dItqm65u?=
 =?us-ascii?Q?j65WHTFmlnHia4MBtlh/3YY4hQGc9tki0KSeT5SJjKjETunTkiW3QwQ21xzA?=
 =?us-ascii?Q?7gAYnNaz6LzsEQGkva4Ek2bfS/xvPeNMPXjvJ4wgDxmIDfM3txKUwPTU/OmD?=
 =?us-ascii?Q?not41OIj18RvJvHa3bU35Srj0/DTOLkosi1juFkWCi73jNMEVNSqpP1knZOa?=
 =?us-ascii?Q?7EDW6mUu4vAg2thgC4oWdkznoicoyXMOkC2t8082wrP1jIG3d4MfOb4s/zK1?=
 =?us-ascii?Q?w+H4RSK5c8nvYSVlvT8+HkKWqvE+16gej3Q0NMe6szcOsaTHVym8Fc6HgpHp?=
 =?us-ascii?Q?0sQKfD5cwA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: e4725e0d-c5aa-41a9-6b6f-08df551e2951
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:54.2077
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Cl5LmYiyTTPHu1IQ9bXNbj2MappJ52Il7uXe3sC+jJDMqWL0sir64LfVHTpI3Z2NPYh7MqXF50Ow8Uv+fgffsBmXQ0aHBDznbnuTCcl4Qa8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB3321
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:27:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252286
Content-Type: text/plain; charset="utf-8"

CompareLog: https://github.com/kmod-project/kmod/compare/v34.3...v34.4

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-kernel/kmod/{kmod_34.3.bb =3D> kmod_34.4.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-kernel/kmod/{kmod_34.3.bb =3D> kmod_34.4.bb} (97%)

diff --git a/meta/recipes-kernel/kmod/kmod_34.3.bb b/meta/recipes-kernel/km=
od/kmod_34.4.bb
similarity index 97%
rename from meta/recipes-kernel/kmod/kmod_34.3.bb
rename to meta/recipes-kernel/kmod/kmod_34.4.bb
index 435ab4f47cd..e4913a988fc 100644
--- a/meta/recipes-kernel/kmod/kmod_34.3.bb
+++ b/meta/recipes-kernel/kmod/kmod_34.4.bb
@@ -18,7 +18,7 @@ inherit bash-completion gtk-doc manpages meson pkgconfig =
update-alternatives
 SRC_URI =3D "https://www.kernel.org/pub/linux/utils/kernel/${BPN}/${BP}.ta=
r.xz \
            file://depmod-search.conf \
            "
-SRC_URI[sha256sum] =3D "985554de49c21a58abd68c6cda2251384e1e5bb08b3b14c7f0=
2b51f4c90c2958"
+SRC_URI[sha256sum] =3D "4c7942dda4793d08f975270322db582c9701438afd4d76ed9e=
6e7cf4094cb967"
=20
 EXTRA_OEMESON +=3D "\
     -Ddistconfdir=3D${nonarch_base_libdir} \
