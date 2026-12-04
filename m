Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3292.1796371872777350408
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 00:11:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=V3IfXo4d;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=679879a703=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45K3tl793888
	for <openembedded-core@lists.openembedded.org>; Fri, 4 Dec 2026 00:11:12 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=PTQ4Yj9pcmxfbDhRy/kBrxmjbc3Ik/YYOW+0WKvYsCY=; b=
	V3IfXo4dzXgjbAm3/GBcZZHEzlrHffz01Jeqf2EMcPOlTfApwCZXdG99zhwrJV/k
	OTMOvFsLKVvy4G6zUVgvI5qiFEARV+6SGwJdHavnlP0QU84seVDUfqmLPMCa3rr9
	c/8PSMiLBojk0Ow/kE+eboVQUI5QafQpPhTeBDVLond78PHI201Vp9npYqxkpMLH
	/Si1jJWZa8u/YyZ7qdIj60c2EZcG9ivfXm3WeXd0ezZSpJisto7RIQLgIwY7pZDc
	YaVx51TUuY5aPmKOpbuXUPlZHH3sKqQp+/v3+NC5AktK8PVtKQiBe5VfB7Fuj1zS
	vEvMOA4tQmuGtw45qKaUjg==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11020106.outbound.protection.outlook.com [52.101.85.106])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jbq898787-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 00:11:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b8n35pWqJvw3g/EFQ4yVvsTMOvhFjzXHx2JmCbXzcTaFkq34+1YjQouu7rRmnmgKo8B8zrddi7hF1e6ruuBQvONvEaIBIdaex27xXcUycsXjCCdRBWslPm2/rPa5TBSxNqMrXMEZr3j1KIgJr8pltKEEFUn9WQX7ITQ7CgVlPVUB1e0DdumZouOby1akGqa/HweZlng1320q/v6CVgJ3DHLpCsrDP/CAePe2jSXXRJQRrqbB2re7HmqHI+EMZEgghmXS8II8UwtMs7Z9GeYSSExxumuYOZ1AR/ul/ZmdKtXYSyC6dbRZoiQiyXV7cx48MuRoYHvo24tZ9tJQ1OVAcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PTQ4Yj9pcmxfbDhRy/kBrxmjbc3Ik/YYOW+0WKvYsCY=;
 b=VVGSmlcHWtkCSO4k5g7BjlD0NPAzO0jgozBi7mccYvYasJBFviRWLfg2V16/O4bozaYpNlm/3XX9XL9l+tz8HABX18EqJ5pn+KaRes7lnXlLoeQvmHaZgjjFTWbi1cldGmHhsp2IOWyT39YWKh+inBCkp09AGlPgFhLu8uMFVVQF6EZutVefuafwv5+xuL2S2gCwPEa4aNcuX6s4xR+/9/L7fFgyaxcF8Lcp/1iqIpwkcj/h4kfqbV1CN/c0bgW67fwK9jYJaMNvLAl/oJ6OfI97SaLFhHtHBt2gsSHKxsHnJ+AC34yMfbn92mEQQLeqrrnGjx64zsKwhmFlVe/HFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by CO1PR11MB4932.namprd11.prod.outlook.com
 (2603:10b6:303:98::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 08:11:11 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 08:11:11 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: Sundeep.kokkonda@Windriver.com
Subject: [blacksail][PATCH 2/2] gcc: Fix for CVE-2026-115455
Date: Fri,  4 Dec 2026 00:10:14 -0800
Message-ID: <20261204081014.2995513-2-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261204081014.2995513-1-Harish.Sadineni@windriver.com>
References: <20261204081014.2995513-1-Harish.Sadineni@windriver.com>
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0049.namprd03.prod.outlook.com
 (2603:10b6:a03:33e::24) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|CO1PR11MB4932:EE_
X-MS-Office365-Filtering-Correlation-Id: db418a98-a348-49cb-5aad-08df51de282d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|376014|18002099003|22082099003|38350700014|10067099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261102123227099003|261102124527099003|261021121427099003|261022075727099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261009223027099003|261009221227099003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: Dv5XFjjKIsvL/wHLIzMNcDqm+XJeJOCTWZ/dh3qXp27XWr9EaInIZ8QAUk5MJIgAO5esyyBE5KFKY4906QPh0iADDOjdsJJglHLL/nHTJghYYyaLeJfRs7PreXpDSMJpnDPFqh72uI0T3TmL8MxIYLkZZLuYT6W1hIziRw7FYeX+brsR5fk4IfdlZ531Za6L/2siIpF0K042kk4/i06xr/Kg9xB1pOnQ1rw9EY+alG0emb/4iDhl6jbLz0q/IpBRh+rS3ddP4CEfIl/7HVYybp/9jjZq4n8MnkBMFSv88cj9e61V7mqSpSPi8t7V+/0eyV40CcgMcKagVYb7cFXScrOVXNo7z2XJb1DfAXvGu9owewArg0upLGWIj1tLNSWN4LnItgb8iMlY/Nz+w7/IGePOqZze0qwql80k+GpbHFCOWSv38qK+0RWbqonDOczrZ7IQnYWkAuH2h530IogbpAK8GpaAV12OssZ2doHc5TFH1zp/DvQjeJIFGXKF9+vV4FjXutH48ebLT8p1V2lBOKymXEsitF0qLHSBqiwukv0yicpNAVlsTbQI3S3YK9z/XjZwLBY27sKNdXGTlSvaLmdAZSUA7VlPf+AqEUNjZ38xYDwwdaW05QEvNCBejQ74BrBCa5a6wT2vUastjIRKSAo9KKIxdM4avg0KbX+3UoJevKLtYEHRIr83ofNuCWE3aOAseHIL5KMFylkH9puUd2IZ4Grqq0fqRCuF6zyEyQ0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(376014)(18002099003)(22082099003)(38350700014)(10067099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(261102124527099003)(261021121427099003)(261022075727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003)(261009221227099003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4Djk6C7q19EC8epW7sLO1VVfNfiqvEVqL7nE95Bz+ypNn9Klh7eeCslXpO+J?=
 =?us-ascii?Q?i+Bc9wd0sW71R+wr7/i+JAFCCkIQeYTSWMCrkwenP3i0UGQK6efd5PhB4Ecd?=
 =?us-ascii?Q?Bel7VIC3lPx5Cl3KUVuDYirTbzOfr3HYSHByQJTFz/BCnJ8cq+aVlJi96X5v?=
 =?us-ascii?Q?JHGyoxR2HTEEUUm8LldKYB5duhqgryN8wvlLXtjvHP5hV+s86PlaOhMvFznh?=
 =?us-ascii?Q?85rN9TVgSdhtJtenGOODphOF29wgd1LBp7eTt5j5gi+HaGprORq181vfmRUg?=
 =?us-ascii?Q?Sm+hWo3yBr3pNMS2APoLMxA+4ge+7p/oQGH0RmoVSGK2ed/Z8xQz9gLqrNDM?=
 =?us-ascii?Q?LEGxoAvfNJR0loueMr4nSFAVGf7Cz5wPxblxGQ+pNVK6K7QCFKcDMfKuNOKh?=
 =?us-ascii?Q?0gogluhQqvyrgeqgT8Go60KNMChZa/ltV0O8IXU53ned54lEX+c9ECz+vchW?=
 =?us-ascii?Q?4nfPd1fsUyh4NUoanU8glVmOUQNbhd/IH7DZEe104BflydZfqrhaC0nkM0P1?=
 =?us-ascii?Q?hdPsoHDWNJBRyvko0gad1++9cZEY25vA2pXXALcY7clCXOOeCqzxAt2Vxp1z?=
 =?us-ascii?Q?PMpI5XySnl20UjyQuHvrdEzpevHzGtBJkgWJ1Y+fiAfMgDbNsKparIFqu6vl?=
 =?us-ascii?Q?zEBAbnnY/olOVKBr68Y5rkPplGtUrO7juHkjy/oyHplQMiWe5Bsw4rRwJaAB?=
 =?us-ascii?Q?tynqSFFq4am1XiLa/0T1jeLNFWeFtOAqdnKRAi3f8AFbDiycRfnMV4lS0/DR?=
 =?us-ascii?Q?OXgxzEZQgB049pKyKZrcVFVlkdTWA9qtwusPcmEHU5sMOUGYyi9Xvgfvalxo?=
 =?us-ascii?Q?HF3uNFRKkGziln0HmokVHKgThWDZqoEAVD+5txBtvez4QpI5qoPd09QL7DE2?=
 =?us-ascii?Q?o8tge2zMXvHgT5c7DiKJehMsj3pAaJngA66XK/kXBT7VQGdUwHwplJQNbsFV?=
 =?us-ascii?Q?IFuEfifndBREAJA6BsGgWd70V7IJ32Vq+cwTtnTV7Km5TxM1Z3zfTsKkaGaS?=
 =?us-ascii?Q?0Y2NUZt5if1imxsx6mkU0LeZAA5tr+fmcsQZ1nZD8leHXVHoBWN2BeTkdJ5W?=
 =?us-ascii?Q?2X6+cpfUpzxfCQUShRKOU08sS3XRxrTC82MlXjtnZLRUM+/7i16VP8pMYTU1?=
 =?us-ascii?Q?8JYk+pAa4aC2ku1UdwmUJhB4UyiPEtv61oxnGrl8I7HfjgA3EFcnIdmmpjvI?=
 =?us-ascii?Q?pz3pI+Nv0owoyFkpm5U1lrkDXaccxNtxr9LQBhJcjrsWf+AiNv33HQCEFTYp?=
 =?us-ascii?Q?L5pzq1XO99nWmp9seeON4CQSsShAliCHak9bPmEhBv4YZssh1igcUduHUrHL?=
 =?us-ascii?Q?doPxdWcb1Xv3sYKfR0y8749N4Dlnr0+OhqIfVGVq8bKS6gKkdMiRiZ54PHq7?=
 =?us-ascii?Q?g28ZmidWZpK6uMMb5y3u+t9WrYlx2Lgecq3i73Oy+5h3hEVovQbGSCn9SX3K?=
 =?us-ascii?Q?SHA/3OAz5aFSyWye0BqUAeu4I65kPB6lRGDtme/P1oT9cldjbCQ96pmsabQA?=
 =?us-ascii?Q?7wmAOEebToPMS9xSr6UHBcreADwOzbQBNkxldM9/imf9I9fsf7tQpOWqzXXq?=
 =?us-ascii?Q?iY9y8KxKU400XQpE0x8YdrugcDFSwN1EMG3JKGuZVQyQJxWOvMb3/YPRJn66?=
 =?us-ascii?Q?iRyQNzQYCrr7BdXaJQWVL9SzprJXtGR+jj6IEcoJK/mHOLZqPAPicu3ZfTtK?=
 =?us-ascii?Q?hDswb9O/D6RxAhp/1YBmos2ekk/D9CdAFu0BaD7/gdxEQFuR69bTJ39KFqp0?=
 =?us-ascii?Q?WE+payu0j+CDsId9avFSsNQg9XfOT+g=3D?=
X-Exchange-RoutingPolicyChecked: jcwsGvQi149IAsVT/pfVK0zIu5DTrOiJqMYe8JTWdnq3DQrtDKr4tCQfosOU7uzRHrS+domuYlCWTAmRtEy02h0kxaEq6mqLT8OVSSAa/HLntG/hpkexygZpWveODRYhffx+ejcyM+yoJOQ0Bteh6bCXfEnixy7XbGvWcxHaMojhVHcy9GuqPeKoevZ/YmKfHXi5oJJZu+65SJk783ls7WWTs41gvRWByv96fYVjsr9VPL0VynhGJ/uRulMokqvm1OI1pTE7eGAkJHANjHCr3uboZDwDrH2AT1W7SlgGLQa7MzIeuzoHGQweLy1ZPa7LSoe+uADfjcRqZrvazO6d5A==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db418a98-a348-49cb-5aad-08df51de282d
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:11:10.9402
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LMASP2aemjaYD8vGdqvWzgINmdm2fbHYJUz/j9pTAnN8vCCuokD59A/v2NGQg7lRXugUba7289LaVFn81Hik0KfsRIa4GsdoGsFuB+H7HsA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4932
X-Proofpoint-GUID: zMvHEzE7ZbqFMxzkcpi3JazVpOKDV_e_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMiBTYWx0ZWRfX5cxkptj2NNxl
 5XMpz3PU7N+5sFMn5PK59fcZe9aIqxmd2Dok96u0dPLIq4c7+Nl50pVJENZNfqpDj74pMZdj+eC
 dP61df9bslNZF80fZfAd/fB2w34G79DA5I2rdMqmH9YXwe2EM/Lg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMiBTYWx0ZWRfXzvMovQYxBux1
 RJ0QfKPSoz+AIceSGC8gd5AzlRugUh1zhJm3WKPIMHICqzniNVQDW6QMfv66gi1bFB4Z4g/AgaL
 WlsHiZ43A32+n2MNljAKItzuAIxO+rlTDOv4212Sg2WX3DgJaW43Ve2MpbKbVl0+ply8lh/qH/5
 v7e6azOQI0q5rHVKAK6iuaaIxEucIwAmJKv9PEm8Gtmh9nnQ7xdAR5xYFoGkfRAcAGcBbpAAHfO
 NFd/O3aUYoor4zpgoBRZfkMf6Z8xHKS63tThNUx65rvS6rMqzZLnpIYYKODER8GVTkMLHBqital
 JFcxreHaid+YU+jiS7QcGh+LlBbJRFYLkwGfxmoPelSRs9ZFNsfuEvqprehLAlaSheitIe7+Wlf
 VxZtYJzfOAR7Kir89s6ps/TwWl7vRIMmekEOXPjzhWqNq/+S23Y6qcFLtWnREgMfoSQdTbjZ+15
 8wN8AHaHbxOM1BtefDw==
X-Authority-Analysis: v=2.4 cv=e8WT2qp/ c=1 sm=1 tr=0 ts=6b1275a0 cx=c_pps
 a=cFfp9J6W/iLkiH+l/RQb5w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=PYnjg3YJAAAA:8
 a=mDV3o1hIAAAA:8 a=t7CeM3EgAAAA:8 a=20KFwNOVAAAA:8 a=5uHtDAzNaJ_H4I_E8DUA:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: zMvHEzE7ZbqFMxzkcpi3JazVpOKDV_e_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040032
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 08:11:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251941
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

libstdc++: Fix stack corruption in std::bitset stream extraction [PR124370]

The __builtin_alloca argument didn't account for the size or alignment
of wide characters.
Replace __builtin_alloca with an array _CharT[small ? N : 1] which is
used for small, or a heap allocation otherwise.

Refrences:
https://nvd.nist.gov/vuln/detail/cve-2026-115455
https://gcc.gnu.org/cgit/gcc/patch/?id=5d419c69ce2e6b86d7da75f18736904885674219

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 meta/recipes-devtools/gcc/gcc-16.2.inc        |   1 +
 .../gcc/gcc/0028-CVE-2026-115455.patch        | 145 ++++++++++++++++++
 2 files changed, 146 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0028-CVE-2026-115455.patch

diff --git a/meta/recipes-devtools/gcc/gcc-16.2.inc b/meta/recipes-devtools/gcc/gcc-16.2.inc
index b5a7079a10..7ac7d427a4 100644
--- a/meta/recipes-devtools/gcc/gcc-16.2.inc
+++ b/meta/recipes-devtools/gcc/gcc-16.2.inc
@@ -76,6 +76,7 @@ SRC_URI = "${BASEURI} \
            file://0001-Fix-check-for-working-assembler-gdwarf-4-option.patch \
 	   file://0026-CVE-2026-102010.patch \
 	   file://0027-CVE-2026-114691.patch \
+	   file://0028-CVE-2026-115455.patch \
 "
 
 UNPACKDIR = "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
diff --git a/meta/recipes-devtools/gcc/gcc/0028-CVE-2026-115455.patch b/meta/recipes-devtools/gcc/gcc/0028-CVE-2026-115455.patch
new file mode 100644
index 0000000000..5ae5eb14e3
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0028-CVE-2026-115455.patch
@@ -0,0 +1,145 @@
+From 5d419c69ce2e6b86d7da75f18736904885674219 Mon Sep 17 00:00:00 2001
+From: Jonathan Wakely <jwakely@redhat.com>
+Date: Thu, 1 Oct 2026 22:50:13 +0100
+Subject: libstdc++: Fix stack corruption in std::bitset stream extraction
+ [PR124370]
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+The __builtin_alloca argument didn't account for the size or alignment
+of wide characters.
+Replace __builtin_alloca with an array _CharT[small ? N : 1] which is
+used for small, or a heap allocation otherwise.
+
+libstdc++-v3/ChangeLog:
+
+	PR libstdc++/124370
+	* include/std/bitset (operator>>): Use array inside _Buffer
+	instead of __builtin_alloca.
+	* testsuite/20_util/bitset/io/input.cc: Suppress pedwarn about
+	C++14 binary literal.
+	* testsuite/20_util/bitset/io/wchar_t.cc: New test.
+CVE: CVE-2026-115455
+Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/patch/?id=5d419c69ce2e6b86d7da75f18736904885674219]
+
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+---
+ libstdc++-v3/include/std/bitset                    | 31 ++++++++---------
+ libstdc++-v3/testsuite/20_util/bitset/io/input.cc  |  2 ++
+ .../testsuite/20_util/bitset/io/wchar_t.cc         | 39 ++++++++++++++++++++++
+ 3 files changed, 57 insertions(+), 15 deletions(-)
+ create mode 100644 libstdc++-v3/testsuite/20_util/bitset/io/wchar_t.cc
+
+diff --git a/libstdc++-v3/include/std/bitset b/libstdc++-v3/include/std/bitset
+index d581606e7dde..469c8da9ece4 100644
+--- a/libstdc++-v3/include/std/bitset
++++ b/libstdc++-v3/include/std/bitset
+@@ -1705,30 +1705,31 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+       typedef std::basic_istream<_CharT, _Traits>  __istream_type;
+       typedef typename __istream_type::ios_base    __ios_base;
+ 
+-#pragma GCC diagnostic push
+-#pragma GCC diagnostic ignored "-Wc++17-extensions" // if constexpr
++      static const bool __use_local = _Nb * sizeof(_CharT) <= 256;
++
+       struct _Buffer
+       {
+-	static _GLIBCXX_CONSTEXPR bool _S_use_alloca() { return _Nb <= 256; }
+-
+-	explicit _Buffer(_CharT* __p) : _M_ptr(__p) { }
++#pragma GCC diagnostic push
++#pragma GCC diagnostic ignored "-Wc++17-extensions" // if constexpr
++	_Buffer() : _M_ptr(_M_local)
++	{
++	  if _GLIBCXX_CONSTEXPR (!__use_local)
++	    _M_ptr = new _CharT[_Nb];
++	}
+ 
+ 	~_Buffer()
+ 	{
+-	  if _GLIBCXX_CONSTEXPR (!_S_use_alloca())
++	  if _GLIBCXX_CONSTEXPR (!__use_local)
+ 	    delete[] _M_ptr;
+ 	}
+-
+-	_CharT* const _M_ptr;
+-      };
+-      _CharT* __ptr;
+-      if _GLIBCXX_CONSTEXPR (_Buffer::_S_use_alloca())
+-	__ptr = (_CharT*)__builtin_alloca(_Nb);
+-      else
+-	__ptr = new _CharT[_Nb];
+-      const _Buffer __buf(__ptr);
+ #pragma GCC diagnostic pop
+ 
++	_CharT* _M_ptr;
++	_CharT _M_local[__use_local && _Nb != 0 ? _Nb : 1];
++      } __buf;
++
++      _CharT* __ptr = __buf._M_ptr;
++
+       // _GLIBCXX_RESOLVE_LIB_DEFECTS
+       // 303. Bitset input operator underspecified
+       const char_type __zero = __is.widen('0');
+diff --git a/libstdc++-v3/testsuite/20_util/bitset/io/input.cc b/libstdc++-v3/testsuite/20_util/bitset/io/input.cc
+index b0e301a42b10..a01e48cf2847 100644
+--- a/libstdc++-v3/testsuite/20_util/bitset/io/input.cc
++++ b/libstdc++-v3/testsuite/20_util/bitset/io/input.cc
+@@ -42,6 +42,8 @@ void test01()
+   VERIFY( ss.rdstate() == ios_base::goodbit ); // LWG 3199
+ }
+ 
++#pragma GCC diagnostic ignored "-Wc++14-extensions" // 0b literals
++
+ void
+ test02()
+ {
+diff --git a/libstdc++-v3/testsuite/20_util/bitset/io/wchar_t.cc b/libstdc++-v3/testsuite/20_util/bitset/io/wchar_t.cc
+new file mode 100644
+index 000000000000..6c7c496daa17
+--- /dev/null
++++ b/libstdc++-v3/testsuite/20_util/bitset/io/wchar_t.cc
+@@ -0,0 +1,39 @@
++// { dg-do run }
++
++// C++98 23.3.5.3 bitset operators
++
++#include <bitset>
++#include <sstream>
++#include <testsuite_hooks.h>
++
++#pragma GCC diagnostic ignored "-Wc++14-extensions" // 0b literals
++
++// Bug 124370 - Out-of-bounds write for wistream >> bitset
++void
++test_pr124370()
++{
++  std::wistringstream input(L"10011011001101");
++  std::bitset<10> b;
++  input >> b;
++  VERIFY( b == std::bitset<10>(0b1001101100) );
++}
++
++// Round-trip through a wide stream.
++template<int N>
++void
++test_round_trip()
++{
++  std::bitset<N> a(0b100110110011010101101010), b;
++  std::wstringstream ss;
++  ss << a;
++  ss >> b;
++  VERIFY( b == a );
++}
++
++int main()
++{
++  test_pr124370();
++  test_round_trip<0>();
++  test_round_trip<24>();
++  test_round_trip<1024>();
++}
+-- 
+cgit 
+
-- 
2.49.0

