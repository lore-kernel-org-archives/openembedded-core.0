Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14768.1797486527231031730
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 21:48:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=hj5LG91W;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=681126fbb6=deepesh.varatharajan@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b1mM4107457
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 21:48:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=6E7aMo6VF
	8pYjplL1smFMjjIVJslnY7ddnIoVFGcMic=; b=hj5LG91Wbip6/t7uCVYwgTdzP
	s++043KO3HpujyiLmdQbs2N6ye14KCVK9Rl4FxAETTo5zmXzllMspVSUOm3+Qwyi
	QLrH+MdJvR1385iA2ul5RyyAnNtGlcRaMVt44M1CiHF779aanIPz4D3bJsArNp80
	97MtZjjcN4l+svtYqEBASqp9gmBrH5LTZPDfvhs9jIERCVbvUyPHgs6x0R0NyTRy
	TOWthl8qwZLYme/BtctQ1egIOzcAdEaCj47FXJmhvQqpe97Y/hVOd+VC7qw0kvfB
	VT5ScPa3bJ1EGVAuyi2pLGGFLStJwiWmE42uKkDoKcPvYI30i7JSiTTc6r24g==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11023116.outbound.protection.outlook.com [40.93.201.116])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jh2e3xv2u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 21:48:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XZBJFrthggQ/a1WNLQxiOuklbPS3AqXT6BNKHqGg2YFc2tcpArCnM/91APyAj+tmeHy5xbjxzmW59dozEwYP7t2azIJa8qa0tzVOpHpWWZDCE3f/hpQUc15nqDaTj1SurKBOrfecFTBGYTm63uyn0BBo54rT8Ra8y70b5uluRo9YpIzYgdnraof6FAU4DuNgEoXvzwEzoQWT3+2fpcuBdUFO1goB48H7D4dzSw2qq4PlEHbK+cQH50zZeLCEjg3esI2O995AwkrbPxUueicPbq3Xva/gI07xd/dwYQoOZRT624M6DtG2nRvUnKTlF418voa0xtP/NZXgTdqXFiqmzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6E7aMo6VF8pYjplL1smFMjjIVJslnY7ddnIoVFGcMic=;
 b=XaP2OwHuorgOVIRFFVpwki3e/j1xjAzp7MrkBix28NeySVdDH8vVG5ib9nNk38gut/f8C6bvQrbqx+RkyCJRaFpQ8L9a7SmZDuvd7QcAogmiBQneYRqsIac3VeVX6l6UyNqjxsRhymG0iJEGWkVhj6+1WLj4H55F1vJYVSTwQaITguv/EDergV0cG4HbGR4xM+2qEhInwEkHDoDu2nH/lauA/yIF2EDrgnq7ALsjM1STD2ZfeY6EX+hhpCNNFYiZn8OlEF8klojY2sXUMnddnJYcmJBiVMU2IlNvqA0nenVkYdbVDkucY4+5qbk+D0q2rPCcm5K4GxKyO/ZEgzS8Ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from CH3SPRMB0031.namprd11.prod.outlook.com (2603:10b6:610:14d::10)
 by PH8PR11MB7072.namprd11.prod.outlook.com (2603:10b6:510:214::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 05:48:41 +0000
Received: from CH3SPRMB0031.namprd11.prod.outlook.com
 ([fe80::edd3:84b0:a509:60df]) by CH3SPRMB0031.namprd11.prod.outlook.com
 ([fe80::edd3:84b0:a509:60df%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 05:48:41 +0000
From: Deepesh.Varatharajan@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: Sundeep.Kokkonda@windriver.com, Deepesh.Varatharajan@windriver.com
Subject: [PATCH] rust: Enable parallel-frontend-threads
Date: Wed, 16 Dec 2026 21:48:25 -0800
Message-ID: <20261217054825.3821299-1-Deepesh.Varatharajan@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0286.namprd04.prod.outlook.com
 (2603:10b6:303:89::21) To CH3SPRMB0031.namprd11.prod.outlook.com
 (2603:10b6:610:14d::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3SPRMB0031:EE_|PH8PR11MB7072:EE_
X-MS-Office365-Filtering-Correlation-Id: 4228079c-5206-4954-62f6-08df5c01673f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|52116014|1800799024|56012099006|11063799006|261009223027099003|6133799003|18002099003|261022105027099003|261102123227099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: IijjHWln64v5j+0IlpzPdtMkDjAhPexC/ucPBkRePraKVqGlcEXMCneSdn5IG+tiY8jf7iswqVBi9UcQWsjAsRZreTNuxKOZLq7NXrWJ4hxuzcc6h3WB9op1Q6+9hmCREdJf7IoCZw1v5KSSWlzTYInCeTsZLCUYz1LyMGzFAU4q6AsVqIVYGXtZ9S45ToSyTA6eWcPbXnWxzm4R75bFXl3eyhx+l3IVfCAI1qHOBusjA6DiI8Wqnke5WusBc1r3xiRS0gGD3RWdQS4P1hLd2kEtowEHseIVmqy9ysh5NWWcZqigmKSgvdT8iaVVvDg6ooS2WiHOhvI4WnFCzqFw8FHb3bfQh+w5dAfOJqx9CBW9nGCrrzpSxA+HE9iKylsg4UHExDxiFhD1oOD17ZUCwO5Y7ltjn/sbH/apDBFNMxbsM0rYqz9TFK0UHJWjMYga6HxS/9lK0EN+hIuFe3RextmHskodtYu0VxPpzju0nPgcFUhX1z5wxL2fjfox6zVHOuEr0JNenW/IUUy4f1BVWZKrMm4LA09OiR5yJUBZ+qk70XSY7uL9mogK8tKlu3utVnC01Tum4yPvOVDRYxcipdFmgzZ1UisvRGzxEow19FdrOqHWlKz0UB3VFSgfjBnBm3eABSSGAX2F6+m0CimJCvhRYZTzViTXrJui9S/RqrQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3SPRMB0031.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(52116014)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(261022105027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EFiZrOMhLRsPj49kmpuHnHCn08cXUJKS87oTyRofoxuYp96c/0em8Q+0heew?=
 =?us-ascii?Q?iPplyDj1wb+uA1nKiKT2+ACjnIowEFSemPLw85H64Gwf5Hg4enFThCoe46IG?=
 =?us-ascii?Q?9Ufeh6QFVZKZs/0qDDAcPI3vMLTp+WZcP4OQOAYSr3HJ9nYfUpWNxQX6ljYL?=
 =?us-ascii?Q?dszRYdRRLj8Xkw0r8OHsIsJeyqy2SF8TJYvDweZUiN5owsybL0PQjeM0dwtA?=
 =?us-ascii?Q?XmNBnjDWBs5BCG7BHA0h5o1UWf2Po7rIFxTfH95CpgZnt78DyR/Ppt56fsWr?=
 =?us-ascii?Q?ubRkiVZ53SIgnh6U+P8HRd8mxMvqdvwRnPRSqOTAO78oFrwc4ne4bAFevVxi?=
 =?us-ascii?Q?0MrgXhjSgQ4dfWgWE/tPGZhlVb9ssMRbiZh3kwRIDG1yKLszB7yCWGvd1jwu?=
 =?us-ascii?Q?Xylpl76NqpPKNHQung5hMNJ6tllLJcKzAK9AGorNEmLMZ3V5Sh/Hsa3aHcE4?=
 =?us-ascii?Q?OGgFaOiZPS3+rpWadWrELUwvwrHkjskbTGo06hZJsET+L1fCv6LbgaZ8pM+Y?=
 =?us-ascii?Q?0Ytgk4pLqwlNyz1ICG+z12nU3YgfPYZlFdoHckQqZQ+1tVeVwSL7MqTmdJ4G?=
 =?us-ascii?Q?9Rzhsp0y6H9VgO8qJbR/HqsZsWTHDGp5++9fyDtlFHoQM+29zSYs6cOXN9Ud?=
 =?us-ascii?Q?McwCF+xkhzICG1W5K7siHAgpeSfi4mKuljtGuwkVOqPdYBiaYLIV194PjmMc?=
 =?us-ascii?Q?PPVr8zZ3NQkkFvNSv8im4nRWsqicb7mwbelRU9lyw8D84o73PSoENI//8hFq?=
 =?us-ascii?Q?19n4aajAUbY2J5Wc3s4uW+FSw4kHb1UvnARG+9QOOqr6F1Ow8XqehwC490Ic?=
 =?us-ascii?Q?FVxjMwlPTlp/B+Se5Uts6/s6ghsbiqrVBoGFzyOZFzjtwJqWRtzefFgM0PQK?=
 =?us-ascii?Q?demBEUSD8Z806dGfdxRmjaUhe52NGCUhs3bAvYoeYvVeoK7syCNmS5BGmUO8?=
 =?us-ascii?Q?tnwlYTpGy4Hdob7lEdX+jLTSCeTDaJSBukENW/lSIs9br/+xpEN/A9VihCwb?=
 =?us-ascii?Q?89sAiKz/dd1DVZ+ev1I/KoBKNP29d1nCqfZ9dI1GXlke/LSHMupI+E4ogymF?=
 =?us-ascii?Q?Q4zDOvMQPwtYi4wW7ukYeerXI1ptADIrdhySIg0Ig7VD46kozSCFNGebLuOx?=
 =?us-ascii?Q?is2GePIUML0YB6tDpEH8wzlrLnzbvNieXB9hMmEO+hH5Cnbk9z8O5Zr4SA7T?=
 =?us-ascii?Q?K7JLZI13KbSwxECBNPdUD0ZPtndjMe7LDbjBvOIsd0lSaK4py16kmPtIUyyI?=
 =?us-ascii?Q?1x/uQpP+QVSOBM4Mx79HcZ85jCtYKSd6ok7jkhsBrG8WERdn2WrcqgTMWh0d?=
 =?us-ascii?Q?psGWT3/anAvQiPNqZduRF9c2hwxuByOX6ho2KbDMa/3gN1tCQD4ejDuDWYIP?=
 =?us-ascii?Q?ZbqwX8Vndmnc8GP84hHkTXuWPzgP0dyp9ZOYaHm12YmMWjjgj/csSXUHdaD6?=
 =?us-ascii?Q?vZIP7xg0CuNxJpfxZIGiN3V7oao5cHgFiCB+niu268WN6/toNGFvKMuPmvsA?=
 =?us-ascii?Q?AAKrKNKwWdtGWUr968pppbEOIydpOvFVPUI/wdw32+4f9Txmm2+l9msbN9IX?=
 =?us-ascii?Q?1yiQ4YrdcRr/08dI1ifkDT0SYbhXnxCN+/Z15S13+4sYvVftCevsJJawMvJN?=
 =?us-ascii?Q?bSLjLrmSOT7b22jIuUA9oQ3VquvOVoGwsezvUmpJCXcetmj806Rcgju8L/1h?=
 =?us-ascii?Q?AAHqSO3P5CCbbukFfXtmUKiA5QhBVWbQuKjU7nevnHfZUl5RGcba0ytKgaVp?=
 =?us-ascii?Q?RyUQJ8bxY862e7/1kr0EmNkS23yEWckefu++26/UlmAwB7MJ+i9o?=
X-Exchange-RoutingPolicyChecked: D6pLhsxpW2347Kp4FjWd9ZNRyIm4C0xJL6IC5C/rhpEJ9C0+yjDxQkoqRliMqP5vYr8I67HXjOhZ9af7gihl0vlERUaGTVyryOvt8nMV4CCEe3aJAVJr383o7zY8yQ3UAToc4HR0ng1jkWTLioxzJuUg8CQV9bXr/ZBoTOvuiwRksB2ijZU0L7msJJe0XmGvB8YyW6s342bvbAJlj0j1cW0yeE0ADveELSt7Es5Mf/chFc6Syb+LfEeTkgpngkvg2wLaNtp08rLzAS5Obt75kOBjFNcZlOQTEgWUUQTwCJnpzHhHyx/w9Z7jKDdpEfjQhw9aIt6K27HgKCelfqPzSg==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4228079c-5206-4954-62f6-08df5c01673f
X-MS-Exchange-CrossTenant-AuthSource: CH3SPRMB0031.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 05:48:40.9350
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7CMi0rygWU9KkqxjzpfrDUY5sND1hq/ptdNkgmCdH8sqQrqxh1PcopGpr28Nor7whQ5aYslS0fRo9VAWh6dj12xeNn9MletlPcWOWXyyb2hlTUnWDDIA+v72n1fJtZoS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB7072
X-Authority-Analysis: v=2.4 cv=SvAFe/O0 c=1 sm=1 tr=0 ts=6b2377be cx=c_pps
 a=0c6nIVSIW9eNWsIgvcvAAQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=ei4SEBeUAAAA:8
 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8 a=KyjDgB2PAbsWTIKPEyoA:9
 a=8zIOOLb7Ym0NljyPXbuS:22 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyMiBTYWx0ZWRfX1AHt2SnF3M3O
 IIOw96b/cM0zqORkkA0jQekHjpaaIBM7gA9UMNPwXhNstv5nPVj4fk/yyqTGzoE7LXTN2uyGXom
 vVC/jC2rO1vpiNRatwDfpYw/DqPN2CgKmPxPamcUacGDIKl1NJnouzD8DKp6fdsHfen6gJUobQn
 SDSqzaxrzNIyIn+ntwu/fhOnl7FX7B5NfzSvwOgiJf3X2sIT8hliAftfjgQE4821uFXMr1BP9SB
 4PZcFUx72xooMdNrL2AwcGt/jyEboFlV+PMhJE8+Vd8aUxdV3l/pd5Q6OgTDA4os27a/ugEclCr
 0x4rsDvv9XPolgWWJavUC/z+/el34l8+fIdgAzumFV0Ai+PzUfqslOVt5A2xdFhwiJLcgbBFPc9
 gW1gO4Gb6gddvoUMgh0elqpL/k50K5OKOW0T8725o6EAdBrfB9pMlX2ZLyFZZaFU9DLRP4099Ik
 Yihy4xmhaqybiVre0fQ==
X-Proofpoint-ORIG-GUID: MZgcEoiU0T52Gc8NiOJsQCjgGP90NqDW
X-Proofpoint-GUID: MZgcEoiU0T52Gc8NiOJsQCjgGP90NqDW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyMiBTYWx0ZWRfXxqr4FH9IxFB3
 +1E1BCgGgZXQBFK6Ow4vZZ4AyXFzX82MJtQmnpSsawhsj+z2ks4/ntFhS8Evgu39Nwzk+TcPdEU
 zcTasP4XCsNXNL6JzTKp3Rh4gKbJHTDcu+OlXfbrYOe3fcBo0eTs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170022
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 05:48:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253140
Content-Type: text/plain; charset="utf-8"

From: Deepesh Varatharajan <Deepesh.Varatharajan@windriver.com>

Enable parallel-frontend-threads to speed up compilation of rust code.
The value is taken from PARALLEL_MAKE and capped at 8, since that gives
the best results. If PARALLEL_MAKE has no -j option, fall back to 1
thread so that do_configure does not fail.

An earlier attempt to enable this option was dropped because of
reproducibility issues in rust and rust-dbg (rust-lang/rust#154259).
The cause was nondeterministic inline asm location cookies, which are
raw source map positions that vary between runs with the parallel
frontend when bitcode is embedded or LTO is used. This was fixed
upstream by rust-lang/rust#160197, which is included in Rust 1.100.x,
so enabling the option is safe now.

Test results:
Builds of "bitbake rust" were run with and without this option.
 - Machine: Intel(R) Xeon(R) CPU E7-8890 v4 @ 2.20GHz, 192 CPUs
 - Avg. build time without the option: 44m 15.162s
 - Avg. build time with the option:    39m 19.534s
 - Difference: 4m 55.628s faster (11.13%) reduction in build time

More info:
https://blog.rust-lang.org/2023/11/09/parallel-rustc/
https://github.com/rust-lang/rust/issues/154259
https://github.com/rust-lang/rust/pull/160197

Fixes [YOCTO #16264]

Signed-off-by: Deepesh Varatharajan <Deepesh.Varatharajan@windriver.com>
---
 meta/recipes-devtools/rust/rust_1.100.1.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-devtools/rust/rust_1.100.1.bb b/meta/recipes-devtools/rust/rust_1.100.1.bb
index d0943b1941..66f4ea1d7f 100644
--- a/meta/recipes-devtools/rust/rust_1.100.1.bb
+++ b/meta/recipes-devtools/rust/rust_1.100.1.bb
@@ -153,6 +153,7 @@ python do_configure() {
     config.set("rust", "remap-debuginfo", e(True))
     config.set("rust", "download-rustc", e(False))
     config.set("rust", "llvm-tools", e(False))
+    config.set("rust", "parallel-frontend-threads", min(oe.utils.parallel_make(d) or 1, 8))
     config.set("rust", "channel", e(d.expand("${RUST_CHANNEL}")))
 
     # Whether or not to optimize the compiler and standard library
-- 
2.49.0

