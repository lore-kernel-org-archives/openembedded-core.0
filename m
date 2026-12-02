Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32566.1796203248430891023
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 01:20:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=cUasbCpK;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=67963735c0=abhishek.bachiphale@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qUPB3980049
	for <openembedded-core@lists.openembedded.org>; Wed, 2 Dec 2026 09:20:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=1MiCuVozMZ4Jj4y4GsPazzRUtGPb16DXeCeErZ0WUKc=; b=
	cUasbCpKsL8Byz2nMEqmES4ew4Za64Ux1il9RWX2F+5SfoydenLQpjzzvHOQXn02
	tpReYLXQVMAlXZQCsN8cU+qSxirx5sv6yYLK/4nVfEHYzUNVC1hzp2j08uMipgi+
	LJXGswLTRoK3NayYp8YbJkFbXlgvaizLUXAbECchl+LvG2O1GkZQZPpvWzEnO9Zf
	5BvxOj+Ag9Oa/9zAUaRTxZwWwcZcQ/39W8oFvxQMFMtXdjjhFsjBom1kFdJBGiNk
	s/hFGL85iNQTQ43YTvkWsKXJjBIJ9dYt365fmKWxKR7Qh3+p3mnnjV4teCJD+uKj
	YnxQEfhg9SfUIhiejqJaNw==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11023127.outbound.protection.outlook.com [40.93.196.127])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7nx76f9e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 09:20:47 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GZvsemEDRz9SN1ou1kESoPAAGwVwzPruMTNJ31HbCYTSo5YzaKz0vjjXqMLxtL7s99348BlxtZ4LIh06NEPWJsWMa1dVgEvbFdTz2bDyIU6MY8ZAU75M0kq7+R+mv62fqnZOfIda3yrn1Bw2GStstoj487e02LkHhFyvhF/Rm+uebcGG8ncD3IqpjbwsacpiofYfKBghzQ8qpNbkbj8B7CCB4oqtyXcIwDMvK9ichH1ON6oTCc5fuJk89A6n+onA1bJWI5ou/8mrHwE5B+W4sMEJJYPfWKIPYTnUX+EOteGmGEYwdzvKOUPbNzVg5p1vqaR1Pl6+/zSpoOIqdXzHtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1MiCuVozMZ4Jj4y4GsPazzRUtGPb16DXeCeErZ0WUKc=;
 b=TbK0huy6E+v9yuU6Kvq/PgYrFgLzUTFbFu33RmU/C1vXf02117nEHo3uTZ8gtM5a6SbwMBWj/UVpNPoUwC3vTS/XFTY6NAzf7v3hylZ32aLynJxK2+CsHj+saUUVPcTBXsqnO8HImlF330tsfncmtDO0zhNDTFI0pzIMoSL3GK+m0pmD8XfdyEB3bd7sp1Eoer0qMw1ED4Q0n4voXF27CPfNZktCPxDL/Q8BgUoHLP59YuKOp/VbNmSkICPg8t2PZ3J7YEiOKn9ywNj6Y5zN668HZGY/DSH6nmRlFLiKH6SL7C+ts2KHq2L6xZi+E96ZqsnHelzXrOo/gT5gww/YFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from LV3PR11MB8695.namprd11.prod.outlook.com (2603:10b6:408:211::15)
 by SA1PR11MB5804.namprd11.prod.outlook.com (2603:10b6:806:237::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:20:44 +0000
Received: from LV3PR11MB8695.namprd11.prod.outlook.com
 ([fe80::ccc3:3fd6:58f5:927]) by LV3PR11MB8695.namprd11.prod.outlook.com
 ([fe80::ccc3:3fd6:58f5:927%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 09:20:44 +0000
From: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
To: openembedded-core@lists.openembedded.org
Cc: Shiva.Komati@windriver.com
Subject: [blacksail][PATCH 2/2] ffmpeg: Fix CVE-2026-135743
Date: Wed,  2 Dec 2026 14:50:12 +0530
Message-Id: <20261202092012.672164-2-Abhishek.Bachiphale@windriver.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261202092012.672164-1-Abhishek.Bachiphale@windriver.com>
References: <20261202092012.672164-1-Abhishek.Bachiphale@windriver.com>
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SEWP216CA0056.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2bd::18) To LV3PR11MB8695.namprd11.prod.outlook.com
 (2603:10b6:408:211::15)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR11MB8695:EE_|SA1PR11MB5804:EE_
X-MS-Office365-Filtering-Correlation-Id: d4513663-094f-45f4-2108-08df50558acf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|52116014|366016|23010399003|11063799006|18002099003|22082099003|12006099003|3023799007|13003099007|260925021311599003|260925022911599003|10067099003|56012099006|260925021911599003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|38350700014;
X-Microsoft-Antispam-Message-Info: F1H4uXmmu/oOZ2cv6xddf1aL0KJ03N5rLywHMNr0e2X7HRpl7efiJq1hbDUzW+966Ih4Zl/uNIv45TLJwd/lI30rYhjnT9MhJ95qPpBc08e2NCHrEW0kC/ZwIr1BHw+Y3dj8YnZ7yeza/IgVI5zoRfRYLwf0Qwv0UwMmrGznQCk7oUZuATTpjApHUGsbarYhB0i/6vV/gSMPx5/IK2GP0fPTCbU8BzvTJtojd6Qvgj9QfbEwzqrGvm2VRYGANdhY7obYxYEA/AKelz4jj6HPCEJkIPeuwQm4obO0cpWjP8PYl/8JWouzWs6v11gJX2PqlkdvkI83xBnXUaNAvDf0lgWxRTAdwQlnE5bGqKUAo0gcI/8AeZizNbglQ1tegGIN4e5j4P5G8FTuHfzMs7OR2xakcCciSST8ZxU4QBPdwB46JMhH9pg0pWbx5GbWTVj4LsAiFU+NqBfArKTjcyGAjqSaebSf6rBRm/18XvqHkDCQwZCho2rC38yoSb7JFvRLkvFBAoeXuz46/QIK0xwnC31mYji//Z9x2F1PFJ+MeUoAzf+TqgMZLfUn35FXQP/PbRvQpxLjsXI18/t2kI5W1CzooFKOHTyUy/8t41HuNg9A6AoLsSwpO7516jGRjMhXCCVc+9BJ1A4E1y6a7zbEROFPSCFZAHXT3fezHz6BiXg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8695.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(52116014)(366016)(23010399003)(11063799006)(18002099003)(22082099003)(12006099003)(3023799007)(13003099007)(260925021311599003)(260925022911599003)(10067099003)(56012099006)(260925021911599003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bfj8zw1z4Td6+rAXsv+hxSLDndsRwdiNCkjoHKrq3suIdumgEReQBwqsQXEt?=
 =?us-ascii?Q?gOxEuk8FSmRmLvuJ6ipsuk60TnKum2nBb4hkb2Ie3CnGoq3efuQK/NzJnfLd?=
 =?us-ascii?Q?AGaI4kPcLRz3GGm3xgfynh5xHosr1ZcOkD7JmEtNYLcCGqATa1Ird/uihzq+?=
 =?us-ascii?Q?h750Dm3rLMYqHShKHUn3oWUy4cwNeKKPiAbl4DPz7g5sNNxwcM9WckFmmOZk?=
 =?us-ascii?Q?gKh7prVcFahFdn+JJLfXyKI8Jq1KHUJbYiVQt1/N43a+h8qXWoXu8YVwK0e/?=
 =?us-ascii?Q?O/pRslh+TuW4kgCxJYXyD2IhrlEj166bisRpdbxMvBfMkj51J/PAVb/45VNU?=
 =?us-ascii?Q?RS+EdZFzG2pf/RrNi4wzyx8qfrLEFB1ip7HxJzlDxjPXhSmXAdovLg6mI0o4?=
 =?us-ascii?Q?jCeeXQzL7Vta1WLUP7Lj9iAupJLRzBIU8sTV2FkBBFN7TZD1ep/FAFaC0U/S?=
 =?us-ascii?Q?4d0T7P8afqT0ya+T7bh+WSuwKRuxieOGuMXqDHoIxxs/yKfIy7rZ0RkEUKHJ?=
 =?us-ascii?Q?gpVS0znkD13zoBjswKGRxNyIXgvy2YIEbUlhfjO5i2G9+5WabDOTb1l1EmCI?=
 =?us-ascii?Q?YC4pHoVL4r179X9+0bonbuWSGtWO+PiH8mS3BtdGph++HHa/C/DnEE3e/HBo?=
 =?us-ascii?Q?mNW3vamsT0/eoJWEyB1mM8gnOW27hNZ03MU/PSFjOZ6hw8wasRkJrQl6KGic?=
 =?us-ascii?Q?A/Bc+LrAKngp4Z1VCp6z/XuRFsbplfKtA3TRyKDpM3QsOztxU2VIcJKdWEH3?=
 =?us-ascii?Q?3dBGKFnoPpR8b1rTLZFjkBB6eIe4TJ9xrbzK/R3n/6Xq8aN9nfFeXeUhDPtT?=
 =?us-ascii?Q?SSB/x8z1O5rwDAW1rOuAXsXdfoiOkRVZ1LRINgQqcCG7gZavQenYLEB4GoII?=
 =?us-ascii?Q?Cs6hJsoU38qyD4l09A1spPeUZQAfkzFHbgnPu4vLkXaCG3rMaa6IVmm6hAHe?=
 =?us-ascii?Q?6ZqSh3dK/cr67/BPy8Qk+61G+MqvGZkXWdIoW3rQxsvktSRx/v99Sl3tO/y1?=
 =?us-ascii?Q?P8zop24oU9skWlby2HBAjw7C5VG7XUOn0Ta3mh1ovT1nr6XuIY1nO0o+YGn9?=
 =?us-ascii?Q?jav2MUqr6MtHvXrjmjvPhgeu6GmoYtRz/albPQNehBI4vCSfNPbJ6/tXfaq6?=
 =?us-ascii?Q?5A0hIc5+4mF5zYPU29i8PiVToJwjzXkVpHaO9RPbOUmGZI5s2jeZJhwtmzVR?=
 =?us-ascii?Q?CK2Vfu1BG9+52kFnTms3Saqh9jTMQ2x51++OF9cakEdl3v8kYEBDcKRGGePo?=
 =?us-ascii?Q?U8lvYnI6QEDxftv2p/TkRyNMZ56C44i4g+AM3i9ETSgpqW5vOlwoYpW8gIxx?=
 =?us-ascii?Q?5hu3rOPlRrEm8X1XdVRef9jfRUQw3DbIOAr9WNlljBGlQC6JjPx5HX7K9P6z?=
 =?us-ascii?Q?KGdMFto0XFuXvp3r3HuImw5gy/R3vMoob6IPHny0MZ7Hzaf/WO0W+SN7G2AV?=
 =?us-ascii?Q?lobhT8ZdndJ6GsbW5l7GoiwVWzhsV67iEsf1vD8kCLZRYu3FLjM87nkCo5Np?=
 =?us-ascii?Q?L8RvQev8mkH4uL++3cVc37TyBnd+6xMnazc3O4rgtoNQyHz8tn8INWoCOuHt?=
 =?us-ascii?Q?tifW4kmM4xHCHlFSqAq/KEayPklKYL1im8ikDAgMkK4pZ0lEuXT52EcEj6x8?=
 =?us-ascii?Q?S/3GxBxUPRUGp6RDGABMrtekJ9cJ5Z38cQpo0GKEMkGJCVL0fJCsunIhpAg8?=
 =?us-ascii?Q?mXKqlmOlb/iR26rKfs2Ex3ucpWDAFBqRmZ1ha7i6JKgqdnbqPpRZWgcAVyEH?=
 =?us-ascii?Q?wyRRsfZabazzjZ72plu7OZNu/Fjkoc2yRZzU2eRFVAPjRjg2/7Km?=
X-Exchange-RoutingPolicyChecked: SJrTB5lb9g9jloR0m/VuRsRU1/9EyZ4Hq7YHmCE+9uNMZhMfCrUKz/N8R9UlrpcsUZUveYv+g10fkBOKW61T1maa040ZPyZ251JXk5AyXiPG8yjNoOof31zsvVF2eTglLezBKoRpMlFS69sTnHfY18EXHrYOCS05xzXYUJZkw+VPEK0EKPVShv/9oz60Ya6iLfs0wi3UYaotPP6sE12UFErQ2kZmlqrr1OC9nd5nNTtLEXjMhJKQi6o+mOMeAnHH6nXVszQMaWKd2Finqjg5tVxqhBXKTSixqhjtlPi6gs/yhgp3uOx9d6MLWhhEyvxeYbNOQzWK7iIf83LSRi2IcQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4513663-094f-45f4-2108-08df50558acf
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8695.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:20:44.3649
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8tQHognNY5Ic7t/nDIUzeTwSkLnXktCFBYWZlrN4n+btL9DYZ537FC9HqTAZE08LqRDx6j9yIZayhAvEou1p/yFhUNfYL3izxhc/ZbLSa4MQaNxkOEKbX4fMoHoRDrAi
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB5804
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfX5ZM8z3iZ5Wmt
 Ik/U5BBYQEZnDqqD7jk3O6xPdOV4Bb9sOPLeNkze4PLzJEkCDmoSsq8S98yac0aS6ykOBEo6k1/
 IwyM6URNCje9XGd7e3nx2q1/oTSCUF/l5EmRQHBiGJg1Hl5ZnWvf
X-Proofpoint-ORIG-GUID: KuKcjqSjP8ckUfwoi5nJE426ScmtjLxr
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b0fe2ef cx=c_pps
 a=wzgbdcG65ZVbW594nUvNmQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22 a=PYnjg3YJAAAA:8
 a=NEAV23lmAAAA:8 a=emhf11hzAAAA:8 a=t7CeM3EgAAAA:8 a=QVYD33iRhbENdOV3x3wA:9
 a=HLUCug_QN4oeKp6PugZw:22 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: KuKcjqSjP8ckUfwoi5nJE426ScmtjLxr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfX+/OL8yJiKnB6
 MTe1vt3RqbW82aaoxDy2tUVpKQwdHoUKVEMHsN/JBKToGZGRAtNSml4qsO+vZbNe5YjmYLOhTKH
 P3kKbrG58KMaoettDuGIqf1HgYhanDUucraG/AuBUdypdfibhzWRdZqliKAJmSd9trcMTXxeWrP
 yttJ7LoHhzlpMjgwb/HGwbkHtn/dLL9jzJiJ9wM9GMc9CLMdrwRSIujyXpsVk82HsdIWK/FdAjV
 smkL43NrKqJhkulBqRvyeBkIEKsaPf98FzdxHBetjREPLl+bSxNRy9aVoKA5nq8L9eKEsu6+6sf
 6F5HTxMcJlxf7h5lRq7O5Wy2Lf9WxABsXposmlIQvxsWeB0/xJWK6vsQ0lUQ5KF0LLpSGNFblvm
 LY/it7crglmgRvhd21hGoCkkn+LFB5wm2NGnKle0OjoMFOyvxSE8tw+rk3AzAYkHVJ5uXwf6cv1
 Gofy+njUyrpV4jNuwBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0
 spamscore=0 phishscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020036
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 09:20:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251804
Content-Type: text/plain; charset="utf-8"

FFmpeg 4.3 before 9.1 contains a heap out-of-bounds read and write
vulnerability in the dynaudnorm filter. cqueue_resize() miscalculates the
gain history queue element counts when gausssize changes at runtime, so
gausssize commands sent through asendcmd or the azmq filter can corrupt heap
memory.

Backport patch to fix CVE-2026-135743.

References:
[https://nvd.nist.gov/vuln/detail/CVE-2026-135743]

Upstream fix:
[https://github.com/FFmpeg/FFmpeg/commit/3dd257f99b5cdc1bf38e1cadff1e34ec559c7b7c]

Signed-off-by: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
---
 .../ffmpeg/ffmpeg/CVE-2026-135743.patch       | 52 +++++++++++++++++++
 .../recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb |  1 +
 2 files changed, 53 insertions(+)
 create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135743.patch

diff --git a/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135743.patch b/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135743.patch
new file mode 100644
index 0000000000..301cd636c4
--- /dev/null
+++ b/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135743.patch
@@ -0,0 +1,52 @@
+From 3dd257f99b5cdc1bf38e1cadff1e34ec559c7b7c Mon Sep 17 00:00:00 2001
+From: Michael Niedermayer <michael@niedermayer.cc>
+Date: Sat, 14 Nov 2026 05:14:09 +0100
+Subject: [PATCH] avfilter/af_dynaudnorm: resize the gain histories by the
+ change of the filter size
+
+Fixes: out of array access (memmove with negative size)
+Fixes: out of array write
+Fixes: ArUvqAYbevNM
+Fixes: AISLE-2026-0166-00680
+
+Found-by: Joshua Rogers (AISLE)
+The out of array write was found during triage of the security report
+
+Out of array access Replicated through UnModified FFmpeg with ASAN
+Out of array write Replicated through UnModified FFmpeg with ASAN
+no further issues found with 3000 iterations of a random gausssize command sequence generator
+
+CVE: CVE-2026-135743
+Upstream-Status: Backport [https://github.com/FFmpeg/FFmpeg/commit/3dd257f99b5cdc1bf38e1cadff1e34ec559c7b7c]
+
+Signed-off-by: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
+---
+ libavfilter/af_dynaudnorm.c | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/libavfilter/af_dynaudnorm.c b/libavfilter/af_dynaudnorm.c
+index 938f99f75ccd9..9bb77d96939d9 100644
+--- a/libavfilter/af_dynaudnorm.c
++++ b/libavfilter/af_dynaudnorm.c
+@@ -259,14 +259,14 @@ static void cqueue_resize(cqueue *q, int new_size)
+     av_assert2(q->max_size >= new_size);
+     av_assert2(MIN_FILTER_SIZE <= new_size);
+ 
+-    if (new_size > q->nb_elements) {
+-        const int side = (new_size - q->nb_elements) / 2;
++    if (!cqueue_empty(q) && new_size > q->size) {
++        const int side = (new_size - q->size) / 2;
+ 
+         memmove(q->elements + side, q->elements, sizeof(double) * q->nb_elements);
+         for (int i = 0; i < side; i++)
+             q->elements[i] = q->elements[side];
+-        q->nb_elements = new_size - 1 - side;
+-    } else {
++        q->nb_elements += side;
++    } else if (!cqueue_empty(q)) {
+         int count = (q->size - new_size + 1) / 2;
+ 
+         while (count-- > 0)
+-- 
+2.43.0
+
diff --git a/meta/recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb b/meta/recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb
index 00ea6ab042..81903e318a 100644
--- a/meta/recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb
+++ b/meta/recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb
@@ -26,6 +26,7 @@ SRC_URI = "https://www.ffmpeg.org/releases/${BP}.tar.xz \
            file://0002-ffbuild-common.mak-ensure-target-directories-are-cre.patch \
            file://makerace.patch \
            file://CVE-2026-135736.patch \
+           file://CVE-2026-135743.patch \
            "
 
 SRC_URI[sha256sum] = "8c3850283eb25fa026482078a04051e0be17347b09ef81a0849bec15a96e002e"
-- 
2.40.0

