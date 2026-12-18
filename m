Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.57])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9796.1797597960806147689
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:46:01 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=lZC6as+/;
 spf=pass (domain: est.tech, ip: 40.107.130.57, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XvRCZQaBJjPd+G96TZQkLVTF0ugMEmu3aljhnLDKXPXxGdhvlxEiw9qDSfhOmKiF+evHiBXytiO9GuIg5ZQnzdAPnQ2XNRNxNohgMcqnhSb3zNySqJnEyMvuw2JcxpAIIPTQPK6fw0iY+YdWhnhe20pZ83K5BLH72I14/eMq2Cp2T9Cr8p//SqAMH+o83C6wB6JU1MiZxM83tVhqXQ3Ghzc53Lz6NJhcXAdlcQb3mHu6Pf3evbPiAiPAfBlfkWQYF3fH91GugFrBooyO8UH0TtflM5geh2kRiG/GvdVbcDFaIlXR9RXtg3kUaj4m4Z60MVNsPWRKBFeU7EKQl7PqWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E3kYRg+K9s8FXHbg7W+wkWVUbmC1VnOKvh6kymPHp1A=;
 b=Kz4ts+4BG7wFb/sanwxtOwovFJLMl0cDLmDLrK9BlFaH7BMe5xD5z+48mO0Deh4P4S9B2LwC70WPuTVv4jO4uvAd2n0b5BBGIFL5+MuHuaJ3F0gMJtMLG77yzbnexD40J/PmfTcT1o5qeOKdhHNWzs8m+FJt+W3BnWlIXIkEuAdGmHJiw1P7DIM6gApCzYJqJZVjdTV/TyflUmwRURt4yI4Hx4oLWUuZEysXFUpYpZ6M4THpUoXODf6RKa89g1dNNC2+CZ+8ogq0NFqTVObXAuD63DK8VIMueAI/Poh3CUNDxNFiAyPY4nIhvGPg+FBgVVPLn5CVzu1wQCoUJs5RcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E3kYRg+K9s8FXHbg7W+wkWVUbmC1VnOKvh6kymPHp1A=;
 b=lZC6as+/dobUe040Jk/rYhZyw+WmN7vwrJVd17MTCXpUv1wezmwMBcikCGzme1PVFNEa7wpUmmPs2KrhfToB1XJ9R/LGk4FyTlf3WB1RUAHlfxEQKzjq88i2az/6MqCCFVd33q+XFsLylw9GxTQ6+C1kkrFK7mYlnjA5IwaGPDwWF9xXmJF4tZxJnpi/q96ZBX/XB5/6NMSvi/6wuGvJyav4OJVuQhDffN8vaTZxDaQIOsSp2/+Rsdu9NS2t7FyaX6wQS6s+E7dMRiohCJF6Reoss8GOyM5KCce8XW3hxbnSZDEyjy8ngEFZvSqHFnBmljFj+KNQ7sSNezHizZtcdQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM7P189MB0932.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 12:45:55 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:45:55 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [scarthgap][PATCH 5/8] babeltrace2: upgrade 2.0.6 -> 2.0.7
Date: Fri, 18 Dec 2026 13:45:15 +0100
Message-ID: <20261218124518.54785-6-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
References: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0310.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:391::18) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM7P189MB0932:EE_
X-MS-PublicTrafficType: Email
client-request-id: a0d27f8e-9e1f-4851-b3af-0ac72da6eb42
request-id: 1b830a23-6092-4d71-3bc3-08df5d04db33
X-MS-Office365-Filtering-Correlation-Id: 1b830a23-6092-4d71-3bc3-08df5d04db33
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261026140227099003|261021123027099003|261026121527099003|261028144727099003|261022075727099003|261022113327099003|261021121427099003|261022105027099003|261102130727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: lFaRsefu6INU/awkjrovKqYKuY3+NFdia/rgh4iLMxWCx4ggkYQtf4qR53udUfteYzhhrUO6gl8IWmO0GjKCR8O0Gh7GMNOFfW6ERaa3pRa6gHyWYhoPunhGVPZSWygbYbpLu29/jFVRFYFTNkJEBP+peeByWNzw0xiuneYWJQilrmoLZ0IL/Ult/yVyElYmTDpgXIkJY4WuehOsx3H1QKap1a4wl6kc7CJJ1BKkKqNQSCakCL1YAGYoF//38kwbJsKEkJF126FEf9XAt4U+XizHOgkgHBLT3NSw4+q1tCQtu2TJZEgfG3atwDtxvk3O/hwGUe+aUtLgYqmlCIICG5i+NoK9VZ0sx7tp6y+jGaUDPY3STS07nVtuOArndV57E+/VdmAcRzLHEwN8MUz38cYa8a8Te+xNTKc4VVRUk3YRdjABF0Q2C/tfNyYC5LxyifKli/GhJjkCQ1VXnRc3EzEoysnWIJM7M6EUdIKikdcPi7NQL0F8YrLHytrHJes4+F3LcGVjmSTB4slw5aVhBlit4XVu3Z+HpTFkV3b3wv7foCHi0jJfi/HYuNIGpHO5473R2NTE1NQNcLdjFH1YxPU6y1Cc++ge/5kCalGbng29rSZcjXDcWnmlN8v2e5/dLopucczbmktDkWXYUdjVt67lO9h0RYeJ3ro+NW8MqkA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261021123027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022113327099003)(261021121427099003)(261022105027099003)(261102130727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?IXnf617k5rDmZYtQ5JeosLCFHABe67fgoB5evzhHdgvgWzlx/Fkk0UlJS2dB?=
 =?us-ascii?Q?EDFk1XA87QlP3EOfcqXaw5sHoZowjuULH2xWnFTI9lZ0niAagRhGPAk7Cem5?=
 =?us-ascii?Q?XVekKa3LLHbLJPo9zEng0rE55eBA5t1Jeq0qizStgYUSga64tTqz9n3QIW7w?=
 =?us-ascii?Q?wOIsV+yPK3S3NKb/MyR6Ye2OuxKjc2qMQq3pBwzkkQ0x+lMfjgcH5lXNRUb5?=
 =?us-ascii?Q?mhoDSu6shDzl46Z8aOGFo+yxr/G32aVQkKt9knzaN5cc0VKrStbhVn+hTgI2?=
 =?us-ascii?Q?AjoRUm6XWsfxc0OcdARK26vGpWd2x6SBZ/QwDKaeXExeQTNMR87VLA7WqjDt?=
 =?us-ascii?Q?hqIaH0u3TDu4jEmymFHNSe/YG56VJAS2bivv72y56w66/vSpmm89pencwdWc?=
 =?us-ascii?Q?t9WtN8Q21/8V/atyhniDDMx+HGwViXYjAsd9rWC6He2gMNzZFMth9L9m8Oad?=
 =?us-ascii?Q?9HpQPz6UYiKUD08lt3jkHBBCXGxpH/x1RlsIX+arwvxFuW0wxGxL+UPmXySO?=
 =?us-ascii?Q?ok0cSloTBh0TD9SeH89qPfCZO0SQVn+yLEUGlnUuXWheE6Cfx/XNqmqn4LqY?=
 =?us-ascii?Q?5wTLOtUdWr/OJXQqbeZvZE8BelMN6DU7IbF8BD9ahluqYYTX+a5LUztRHsZA?=
 =?us-ascii?Q?vjXhxqXeOpKtWqK4mKzw+lkFq05pomryC8/IHTal+74LlmsPV1cU2FHEzTag?=
 =?us-ascii?Q?WURGOt6KDHghEGcID+Hv/EBzhrg5uQsSHO5Dn5G3VmiTxVTRj+GJ68gBNxi1?=
 =?us-ascii?Q?6taGUV/qm2zx8JYV9R9evzn2CFacB17tFOsPVUxK+Zcix3kT9QiAJrIOGqUY?=
 =?us-ascii?Q?Y79HJjT4+5X7ncTN4HBro0rzcJTI8xsUUWyZWdi8AUW5bNs8uX+0Vrl5lSZA?=
 =?us-ascii?Q?kXzA5cul487JT9R3NAbjjkTrHaojJcAquIcQ6nAodCJDd4Y+eavKggYQslR+?=
 =?us-ascii?Q?J2/xN6HZV12fR9fVRjSwPYn68n7huUprUuRdwSvmPqhrDrY6IPz4dXAu9nfF?=
 =?us-ascii?Q?XoZws9+0yXSOtCL+QsPHQeJ8XJQvCTLS5yqoVDAIYwWqZt+LRe7GxP5vq8qO?=
 =?us-ascii?Q?ytE/pPzV9uDt8HCiZ3ftgQgxCKBuJduhw8iF1zbPI3A9TQamruXiO/rpML+G?=
 =?us-ascii?Q?RmvY8UVcDBeepeEEym0o30x5KLYCptC3odRH+wRhYCN4NM9CN3wrgKXcC+2Z?=
 =?us-ascii?Q?jyDtx7/UoTsWl8JO64Z+okEFodKZ44gNm8vsEhO6phxklkzqrTz9jNdc77Wi?=
 =?us-ascii?Q?lY3QdXDx3k/FDCMWVwf3JnsOaBGC3y0OFjdRJQp6RQpLh6Ynlbt9L89G9DLJ?=
 =?us-ascii?Q?tk6xZwktmzWGth82pH5jrCrDuNKUC4EMe0+N+ME6NVBNwa2psWGZDO7/Ng1t?=
 =?us-ascii?Q?gIiGysS4rO7DiT10YQ8Gq1H8OsaV81E89mOFYajcM0zzEFL8O+vJyP7cam4h?=
 =?us-ascii?Q?9GfMvRoI9ktNX+MHyZ9fP4eVY3SJ3xIs5tA+CRANCPhh+jHCSuV7AscbDtTv?=
 =?us-ascii?Q?+HLF7CvLV+GpCs6wZxmlCRyur9MM1FLF41N0JdLNsdFLpFtGELMkGsnraDAI?=
 =?us-ascii?Q?6gVq/INxyJ3804IewMQNzy2Lyfl8WKTHgpHiiFKMSF8L8lAZEf/IWNOQE9Rk?=
 =?us-ascii?Q?oxBYdwwrw9s1JY31ZYZZ0eZXDT8Su3sYKYoCWljlsKnrHNh+xkTDHl61JbyM?=
 =?us-ascii?Q?mm9irKddexifdx63UPL76Do0B+vwWLTK1gKeIN5USZ4vyDLf2E+wQR9a1cXt?=
 =?us-ascii?Q?kWzqZOIS+g=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b830a23-6092-4d71-3bc3-08df5d04db33
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:45:55.0497
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BFN6SMJu3+/0r6uiJuzA/SkbBCV4gTnzn1WDemsBE1OAvquFQ6bwpDPWfX5/aCxIrIryCNW1VsGL0YzUj9DLRkvCLBPOZadODif4UTaDRZ4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7P189MB0932
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 12:46:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253297
Content-Type: text/plain; charset="utf-8"

Release information: [1]

2025-07-22 Babeltrace 2.0.7
	* Fix: set proper size when creating new strings
	* Fix: lib: pass correct argument to
	  BT_ASSERT_PRE_PLUGIN_SET_OUT_NON_NULL
	* Fix: lib: handle BT_FUNC_STATUS_NOT_FOUND in
	  bt_plugin_so_create_all_from_sections
	* Fix: bt_value_map_borrow_entry_value(): use `@bt_pre_is_map_val`
	* Fix: bt2: "trace class" -> "trace" in error message
	* Fix: bt2: correctly handle empty result of
	  bt_field_enumeration_unsigned_get_mapping_labels
	* fd-cache: fix copy-pasto
	* Fix: lib: destroy streams first when destroying trace
	* Fix: lib: call destruction listeners before changing the object
	* Fix: bt_plugin_get_version(): set `*extra` to `NULL` when missing
	* Fix: bt2: delete some exported module names
	* Fix: ctf: handle non-map value params in queries
	* Fix: src.ctf.*: the default CTF 1.8 clock class freq. is 1,000,000,000
	* fix: python: monkey patch the proper sysconfig implementation
	* python: replace distutils with setuptools
	* python: Use standalone 'sysconfig' module
	* bt2: use SWIG_AppendOutput (fix for SWIG 4.3.0)
	* tests and documentation fixes

[1] https://github.com/efficios/babeltrace/blob/v2.0.7/ChangeLog

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../lttng/{babeltrace2_2.0.6.bb =3D> babeltrace2_2.0.7.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-kernel/lttng/{babeltrace2_2.0.6.bb =3D> babeltrace2_2.=
0.7.bb} (98%)

diff --git a/meta/recipes-kernel/lttng/babeltrace2_2.0.6.bb b/meta/recipes-=
kernel/lttng/babeltrace2_2.0.7.bb
similarity index 98%
rename from meta/recipes-kernel/lttng/babeltrace2_2.0.6.bb
rename to meta/recipes-kernel/lttng/babeltrace2_2.0.7.bb
index bd6eb9ba1c..6079477e81 100644
--- a/meta/recipes-kernel/lttng/babeltrace2_2.0.6.bb
+++ b/meta/recipes-kernel/lttng/babeltrace2_2.0.7.bb
@@ -12,7 +12,7 @@ SRC_URI =3D "git://git.efficios.com/babeltrace.git;branch=
=3Dstable-2.0;protocol=3Dhttp
            file://0001-tests-do-not-run-test-applications-from-.libs.patch=
 \
            file://0001-Make-manpages-multilib-identical.patch \
            "
-SRCREV =3D "0a6632f77801f3218a288604c646f8a39cb0d2c4"
+SRCREV =3D "b348a2faaef87a86f36bc83a30ec96713a138d78"
 UPSTREAM_CHECK_GITTAGREGEX =3D "v(?P<pver>2(\.\d+)+)$"
=20
 S =3D "${WORKDIR}/git"
