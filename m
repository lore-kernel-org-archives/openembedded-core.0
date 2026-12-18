Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.2])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11186.1797603241806084300
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 06:14:02 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=ieZ2Mgrh;
 spf=pass (domain: est.tech, ip: 40.107.162.2, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=msxxQ/DrAy7FaFl6nD4O/IcnsgwgrxHD5YzTXEdMunxHMJMlbttMQmsyaN2fSbnB/Zbkv/lMGPZie2EWHnhratwQV1hcFAge1ICJfSo7G9tOd1n/4o5RXTJ5mfARumdtiJvZ2lS+rTx3mhhpft84lvitIx6VWH+ruIwv9D0IHybw1uo2NRJGwPdrGQNNwUBFIq3C9SKl4qsFNTyRES38MiqlezQ7saCI0MiJZ5uzP2vpK6A+9ROfZOQS+5O3mVU/7g/94xeel3BmLS4/ge6BZHZ04bepF8XPKHAV+pDspKusjGPV/0McOMvwRxmK9ofxCp3n/1PZ4/ZmS9WRYrtsZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/DD24XwV7Q1+6IP+WS/Nv/jRkR0rjz1HCeGWFDyDi40=;
 b=HW7ixUsFyvJLZcjtvw6x+qQPntx3w+Z3BO5TZ3pLZTJ2pIAGA7pKZaaXzXUy/LWpc5V2ZiYS9mXUEIOqaEsvaCZ5aJP0eWQElSLbrbBEIJaLxbY8gW4RQOQVY9KzbdmS7rlSlmd8Le5o2dvXSz1BFRAY0vC3xv2kXebwVKiifWQMY95bpcNgRpBLx+uq/yxUkF2cq0+2ETDqSdecm9qOxX7rMZKbsyPCkaF+uoBRkq3uc/VjVZ9K30q1UIELlvN5s5sSG1ZI+qoS4G1e85yZgMpblHd5QyHrlCEO1EA24QMHP2SqF1gDJBKFT8Uf2OnSgrTo3hEiU2EZNw+LSC3wfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/DD24XwV7Q1+6IP+WS/Nv/jRkR0rjz1HCeGWFDyDi40=;
 b=ieZ2Mgrher4h6tmTfGwu27saiHBidK7E/T6TV9+bVHheAQ7txxIWDCb6Lajs2TueYZb9RkIxhkMI6UoFXtu0cODE34bBEg6peMgVr5Gl30WAc5iSci5OL1yQ2F27C9r8H9HeQ75T7u5hEeXnL9ML8ZY+DkUEuPEujwIwdF4LrgBE1G7xBEQR7LJf8lUBAMjayHOKuIAICAPLFMWUfdf+1bvHgf+oPNKKEZzL08SaKHxcXb69OejU8kd/h0od0TK5xYzFAjhnW2xnMU6NrOeU+93IjSG+u45tr1uYRUbuH5gta1GtElsVNUL1VyKjHqo5QddputirNTpYhV9g4s1QjA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI0P189MB3116.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 14:13:57 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 14:13:57 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [blacksail][PATCH 1/2] apr-util: inherit upstream-stable-release-point
Date: Fri, 18 Dec 2026 15:13:51 +0100
Message-ID: <20261218141352.57000-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218141352.57000-1-jaipaul.cheernam@est.tech>
References: <20261218141352.57000-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0176.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b3::12) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI0P189MB3116:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3dc02293-e64e-4b6a-bcc3-96f6f7903866
request-id: 04e0ab66-91fd-45ad-06fe-08df5d1126e9
X-MS-Office365-Filtering-Correlation-Id: 04e0ab66-91fd-45ad-06fe-08df5d1126e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|22082099003|18002099003|10067099003|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: yAE7ShQ6TSJ+fxGdDOqfMuCxMiZUGDZiQ+xlvbFHRiy6Ly/b0Lat6QymeZPVcO126/NhXPPJ13Y1JeFQ1xVK57vPeVBeseBIwmEgx3c70RHC6BUvoAox8EYkwQYg9/Xdthvcv4Oq8hm/ndULUs1kBzHQLvTEgiBegV3ESllDAxeWsKCPCOM4bUqCXGs7s6UEovRlWh75BQF0cd9dRBxRXj1Q3DmtI7y3+KvyjXkTgMbdjVS6FmNIx4b1HlmYYM+hIERTqzjDNnkKqFU1+/VZHYxB5yLwDjUZJ+5JVr+tWg6g5IAFBIoYSDePc+KQWonwN299DfvyVYCFnRCfeKhd/a+/fClsh4OLf3Ew0rMjIZGcZ4zlJ69Zo8XuDoDexYEz5Ua/uRdwUC17QQ+NJL2hzlwfLh5SlF+m7YEFB1mugeMnvEm79jgDvu/ZuFua6z5b3EI7WH3F1w9yw91YSWSlqJfHQ1/uIvrT7zBJFss86IokOhGx5l1dZt2+NvbIqsOiXqXLKtlxxugxONE1pbY5uFPqW5jcCo1sMoxYNgL1ZkJRWE9OS1imfqpsCSM8cZPxBo22kXwrr1gnFS+qc6dbFBxpJCxe19Qz+UHc2GEEu4byXKmSDsuC7NHi+IeXQjexHAABuzg15AchDGIYwZCQ8/XsaceiAr6UCQ6c/KTqT5E=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(22082099003)(18002099003)(10067099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9YsHfGi1CvapR97j2CjpKIl25aruwhIauI1NcWXeDwXjLMMgQCkbl14yIgN6?=
 =?us-ascii?Q?M/KyKkHnXU9sdgKzRMvyJuTnNMdCBziC+Duuy3J1dkgwixtOhJNNCwlDa9t0?=
 =?us-ascii?Q?af2Rtoriy0gxAtx8SEZ3IpFpVsUSCdpBFFDh8PR3FfiDWVcBUSeDAXOKo8ze?=
 =?us-ascii?Q?IyCJD6Nmea+0bgtYNhBMIO+bhTiRMVu4bGDb5SeZ02Xky1UeY0c5gZcZbPt3?=
 =?us-ascii?Q?3yxo+tmwI9QJ/GZuxzHkm44U1BqHRDVcAQD1m3zVObtJRJiTVdXCl13GCkkU?=
 =?us-ascii?Q?6OnqkbCME6CmSlnUlHKU8KplC5JOtVow+b25Z3vctJ0Ezs6dpm2a8dhzXSF4?=
 =?us-ascii?Q?CZuYDkRjdqJDovRQnhWE1rui3UdURvFZreBlzYYoPwc7kGLAFS+tzpkG7YQW?=
 =?us-ascii?Q?siEsLf3EXGB3R+CBlke/MRY0SC1/lP9vNenFHWgkFAnLgOTKNELUlh2wrwdH?=
 =?us-ascii?Q?RngmyHxvaSA7w3J0VKKrLE6mWtcaLGsmjy8cH2mN3hnzxrSTe8Uul3gH9Bzx?=
 =?us-ascii?Q?eV8OjyvKikYl3JfPmjV7ezwjsZQpXI7O90cIh0coJkl2fVEU8A8bywce+OHx?=
 =?us-ascii?Q?guHcblSbD1hwZEOINV/RuX0YlowVTs5QuuJlC74p/7qQFfhZMeWiTTHOvheH?=
 =?us-ascii?Q?UF2Q9qoAOXBXAwxrmzlIhAQq/8oR4n5WwPeK0I0ZB3Tg3DYcP4PDQk2ej1L2?=
 =?us-ascii?Q?GqXpSoKheWNg0tigEchydgoKa6gPQhtDg49gEYuRc1BVXJ6dCkyxx7OeqUD3?=
 =?us-ascii?Q?Z4xUDu5Lh+86Fj07B0fliL+kd7dBhytEzClbjACNrMVxnW9Dn5CZ5bHKNxM1?=
 =?us-ascii?Q?SDgzc2boGYfisEJbKuZBwOtTY3+7jdGXDqxy3CfCikaLhR/OFl5UpvkTxW1r?=
 =?us-ascii?Q?KPbBtaCrGpphAKP9o7XttEZ2bGE9K3yxtPEpBT4//FxxjCeNmqm+S2lhjf1s?=
 =?us-ascii?Q?kCmrke4bhOyvdPf6yDzU21EmOZCUsHZwBUcA7snoTUXcK2laUOMiwuR0AmNL?=
 =?us-ascii?Q?SozvRMXYvq8Tu/0WLkyqFigyQZ+PZOhqqAW2apqPCsUe/Uj2F8UmLqn14kCS?=
 =?us-ascii?Q?Ss9LkxmJlgs7gX2fl+s7nSxXXtdOjJoUml0UKYcShdCh5azsYD+sx2PhLBPl?=
 =?us-ascii?Q?mC61bWBWWGl4e6TtsLmXZu54H8bl6+etOaUK0mG1VcWTjIqA4qsUFymCZ1Wh?=
 =?us-ascii?Q?GKnEiTUmGnslPYHwFYYRyZUpMoiZTLu6cN9NaYTZ4SwvtB9SrnupXhddAb3j?=
 =?us-ascii?Q?BC2AVz90M/n4olmhJjHQCiRmp7hfKR7lenV20XV4oyN7MtSEqdbk3zpTGcRT?=
 =?us-ascii?Q?TisgTzf8TQNOMiprcZ3eMO6y9EcJ9DOtpPXDk+daSrw1dg6rC+3dGwvCwXG7?=
 =?us-ascii?Q?rPzdUG+Eq7bngf3p0kqlN3T0XJmhVjwH9h5YDvCgJc2JZ0gFTYHi5dH9p30k?=
 =?us-ascii?Q?2XdALbuBenpMtyChGBDUDD39rFCxWdqpjA6rhQvzGP/g58MRY911UfTqBOVb?=
 =?us-ascii?Q?N9w5eEWo631kD76lI6wiZYsOEtkk0ilxLj20cRbv4MIUVuYd9Ch3abGzp8dX?=
 =?us-ascii?Q?gll32Xgod14+T4Dsuukub+4+01Q5E1mpsI2cJTS81fPWHmBIZgrrvXlzlwAi?=
 =?us-ascii?Q?XfYt9Ru602bNCvepMQknKE15BUiT8xEVayqRU4ZBfqlJic29yk6Q9Ekhk+eQ?=
 =?us-ascii?Q?OUZwscklXNWr6FJE018wPIvaBXRqMQBlxCOwHVZRJgQPpjnKg671V4NdZh/4?=
 =?us-ascii?Q?49ztN0TkpQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 04e0ab66-91fd-45ad-06fe-08df5d1126e9
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:13:55.9976
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C0F/OMiqEQ9bPETfFjzvsFWhilmON/shW5tJgPDajKVOcmzw5DNZPB6sTmx9D9EQjKYT0C0myQgjUFGluu5rH0UekXXiZ96PW7lv1foiUrc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P189MB3116
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 14:14:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253313
Content-Type: text/plain; charset="utf-8"

apr-util only makes 1.6.x point releases, with security and build fixes.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-support/apr/apr-util_1.6.5.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-support/apr/apr-util_1.6.5.bb b/meta/recipes-supp=
ort/apr/apr-util_1.6.5.bb
index ba1e3359ff..b3692b4db4 100644
--- a/meta/recipes-support/apr/apr-util_1.6.5.bb
+++ b/meta/recipes-support/apr/apr-util_1.6.5.bb
@@ -22,7 +22,7 @@ EXTRA_OECONF =3D "--with-apr=3D${STAGING_BINDIR_CROSS}/ap=
r-1-config \
 		--without-sqlite2 \
 		--with-expat=3D${STAGING_DIR_HOST}${prefix}"
=20
-inherit autotools lib_package binconfig multilib_script
+inherit autotools lib_package binconfig multilib_script upstream-stable-re=
lease-point
=20
 MULTILIB_SCRIPTS =3D "${PN}-dev:${bindir}/apu-1-config"
=20
