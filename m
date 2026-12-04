Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3291.1796371867526969360
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 00:11:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=fatTCXLv;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=679879a703=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B47fakY1468193
	for <openembedded-core@lists.openembedded.org>; Fri, 4 Dec 2026 00:11:07 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=HfgNPWvEd
	zo/2uGUi/qMe8ke/aBFP7lf36Inr+uMLp4=; b=fatTCXLv/KdM7iXGTBtyX1kf4
	BwCd6WYIb381bUkVrGxz7PxRudoWclvjLkQA8dsv1vxPnhGB1IxUuT5OY5kyHKLr
	B59hjjIs4SI1FAWFt/l+HduHOyCiMHEsCLvMolaAC9JpoPkB2dHNE+Ur/wESn0X8
	ED/qw8cw5qKIGcakOu4NLl2mjfZCDx2oY7BOyh/SepiC094FnCE3T2Wl0iRMuB6n
	i47EexSGi5L0uiSGkP3/484/oGV1gqn0LvftEcZofnq4ZScGY76YcOjFLSfI4H07
	6aVpsxmVfItjyH8h1PnG7ioKzUt4+V7dxbL11JR95M6rrzFbQp7kbauUtg0jw==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11020105.outbound.protection.outlook.com [52.101.85.105])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jbq7xr7cw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 00:11:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sNkWmxUQLbAjcsEs07CJxuWjb6Qg3jGbc5z2asObwj1dD/nE5fhcGToOeLA48SZd0eJPdpOBr4p0UfBXP7UB/4B89ds/lkQE6HjxFAckDIu16q/ntf5RPqKz6kK+lt5+oC0p9hGJDpPNj6bfU35OC3F1FKG3g9zGzn1N2K29HzaYtXVYXRsqGGsxdQ0hk09j7EGWlW9xqdPrnPjmOR5PLFIO2tXacPqb9AmqHetWqsQypWhTWAI2bvzMxyffr6thpafWOu6rg9zJGstwVecBMw7u+PuOX1Pusc4/KqGiBCg7KdJywMmf+e2gxaQMpxxJAQzgXNpbaomedNjo89XqDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HfgNPWvEdzo/2uGUi/qMe8ke/aBFP7lf36Inr+uMLp4=;
 b=cUT7g20j1lxn3SMLfVwFK7+uPHeTu+sVfLohMsGtJ9d471Oi5VogWT6CVcmEN6ZUw240J5d5452qnWJUNRpmHGwfl5gQtBGI+ozKwMupgtCvNOH2HQ0DmvU0kfmIHDvHlC8/SAqOzCpn+ORn05sVmR4Oue9YNQP+DFbHe7Ydm0EWhuuHPkmf9lDIpBKzugPmsnvCSdr70wxOvu2ePb1rGQptjHXKIPPo+Q2l0ZZiLK5AUkWmPhe+D9U2uhgbGTyAQQEZfZLQgsy7u3/CwGpc67aRvnlGUOMtFORyI/3pI7EvcfUUdUivhe3xGYTluyln5QFppKK1+rM/1jb2rKzrpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by CO1PR11MB4932.namprd11.prod.outlook.com
 (2603:10b6:303:98::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 08:11:04 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 08:11:03 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: Sundeep.kokkonda@Windriver.com
Subject: [blacksail][PATCH 1/2] gcc: Fix for CVE-2026-114691
Date: Fri,  4 Dec 2026 00:10:13 -0800
Message-ID: <20261204081014.2995513-1-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0049.namprd03.prod.outlook.com
 (2603:10b6:a03:33e::24) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|CO1PR11MB4932:EE_
X-MS-Office365-Filtering-Correlation-Id: ba0bb6f2-1aa8-4fff-f0e9-08df51de2397
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|376014|18002099003|38350700014|10067099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261102123227099003|261021121427099003|261022075727099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261009223027099003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: mBoBvhee7tHUK7CMuEoGpnp/2oObJZ8NRyl+cRHg1HEAyXQVKJdiJ+6Mwk/xuVRuOes2NPjVA/R3pobgYqFxWlbet0liIXkpvpDDIZb9oLjv1PYv/8j4h7HkoBbsaosXwFSrbYcIyx61yLgh/gi54kK9H22wBxso9GLb/7jMor3LcUrfSP3p7eiJIeCmHLAfFG/TQpJ+UEurm15ZAILrJghyR/STx9IBkpIjto2GkFtHFuR72gh2HFO2FMiH6pTgPidvInORIreLHDWOnneE8lEVpjhQTSJyNpZcJVFx1QuFFuAfD+eMcBPEstwynqmNLH51G0K2vKToDvoK1dndBUI/AbKeK/KP6ZDeRPVk+Q0QS4SlbnLyzqvOKfMCnJ6WJQUxSz+KMl94QlsI7Pj2nSmCX7ICtZ2skkugLOQwEnsxF74f8dCEOwx2nmXNSmRxCiZexne9oK82m4Hr8r3sB82xyVl75U96mLnxqdZ3EshmF6FzDyVQ8mS5RlBOgLpI5u+OUIhsJSgdvGGpX7qxlLKYVp1GmzLtbYF2EMi3txyMKyfhMDdWe7/J/ATxodRsRvU1CKvGf+66WqkpKdzjtcpeVxfyULTMtGaysYJ5LvbfQiGZNxs7KoJ6M2tabFDLCPfXZQNDTVC2CGZ1qNdEbwXuJxxyJDO4ZoABNm8qzrN2C8q8fd2ZiI3LxgzqpJo0c2KrNJyeIKDImhUCG6TP2WwzhmZgZqY0D2szY9Kcgkk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(376014)(18002099003)(38350700014)(10067099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?YloD6uYlqic44Xdx35GYIRcfoA3yblNk2mEQ6N+yflfqUgZPDIg39rYTqUi/?=
 =?us-ascii?Q?tGllVTOQng9fX6liXrE+sXQhViKVA2SPUZ0mUa7wixA6IwTmK0ckWUXHoaW5?=
 =?us-ascii?Q?kFnwB3CQFOzHkUfBqIZtnJsLDg9XmhFCF1sBVmOYQ6zL1CVahpMf4iUqZYee?=
 =?us-ascii?Q?aGxHc7O5o34bzQtqD2Djjbf4dfApr1vaa/sZCq5ttoq1BNmdsbyWrzmE87Gj?=
 =?us-ascii?Q?DVy09zcGK1+e7QY0J8t9OLwdliYlf7KwY8npg1kNNNAd62fhL9ODVukBGKw2?=
 =?us-ascii?Q?criwRbfl2GkOE30sLoGPo2jnFcQ2dc7+OutblRI34r9TuWSVNeVHEMTyUVH9?=
 =?us-ascii?Q?j4J9fynw/jduaWOY5Sa8VERE4GVOrdB2WdK2FqBHh9OV2qNtJxnzTC1pvC3K?=
 =?us-ascii?Q?Y6KXuAOPd2JmI/Krde1gAe+RTIkR4NOLKwW+zaw6YrORqiFYHpEpJ9VvdYBr?=
 =?us-ascii?Q?E8HmhyAScDwmLVnVdwIF2ame6k8DnQjUKQjc84ct8ZIkxIfVzimuPAch9rlI?=
 =?us-ascii?Q?HGKSpL07exqx7YzzwSCmcu7uJixRcdaGsT683lN/FELcPhpxZSxtc9Q0Kigi?=
 =?us-ascii?Q?/BPZ5YOxBjlJdynfDgqiYGUft8qE8GcM+WvlyWCJ/40z/2Gv82Io2qbTy5Kh?=
 =?us-ascii?Q?GPZHWbgCppvBOs2kNvnoypGhqAhLJ+ef0CshFz0+8hh9nCK0tZgUf8jRM8rQ?=
 =?us-ascii?Q?BfXiowjVOZSOD/8FxNRy1EFQ7vqRofhQZaxWECKiDXSvdG1K5PfKbNULJidE?=
 =?us-ascii?Q?ClGDG7vFgu5csOG/ghS5jLK8AyZmyzqspWgcX49Oxe8nSlIoVDUeqGuu1Ge0?=
 =?us-ascii?Q?Pw/6pA/e/mAlSGiAM0QLbPjZix2mM4WOWWJr9dftEqaditwvJ4MH455YFt97?=
 =?us-ascii?Q?Xv4jcPQ14aHJEEGqesXAOPkGPrqNQaUKGC634LbBw3ObxZG6UaiXWLu5GdS7?=
 =?us-ascii?Q?NefkXoABEqYzt6r17y1JY0DjVKnOuIn1KlLUztC+5oFaNDVcpJ86OPi4F2z5?=
 =?us-ascii?Q?hotYuVcaM7EHz3caxkveJlhhlng6fuDakF6hmjSKJrVsnL8bd8sRqOSpHSs2?=
 =?us-ascii?Q?GHAvcZhR1fP45VyWzHHMyGew3/fBnbFPAg5Fba7AYpXcnVDQjtYtDyg1Bx7p?=
 =?us-ascii?Q?VCG1NpiR12uklEWWMZkOooxo0/9bzcUUDVAprrPWOSlekRAJTG9oizXGz06V?=
 =?us-ascii?Q?8sLfytGqKBJv8LQZR4wm1UsJDEvrDS3o8io+AtyDiFOzw/40DAGWmqRQMTKN?=
 =?us-ascii?Q?iNz2CrxdE3CrXEgZrCaNYlfOnpkJhhafZFfULzBDsQR3CYqoIhp7iAmmOJDZ?=
 =?us-ascii?Q?ilQUogFRi/Jnzdlvf9sCz0zT7fQBlQp1Hdtgk1I5bPpG5NdMshruxPB+fpfX?=
 =?us-ascii?Q?ft9AtSSIdfOrj2kSQbXetpLycjE48hOsch4p0hQTDqkbDEExip8CKmBB/NG8?=
 =?us-ascii?Q?+uGxdwn/h/nr5WeiaBaeOXjRkbiMhSMmEsQuWAYGvxPVPVlZADT7lXXZDFeq?=
 =?us-ascii?Q?brc9i6gpuOc2lUeIQSWHCp8CxC8WARhcg6CZ9UN4paVsG3LsHfQ2bWv+n0pJ?=
 =?us-ascii?Q?oztLf49ED8wdmwTjzjX4yKk8mqtdWU+4xNR8SPlzaRnG85R1ipVF4Cetcljq?=
 =?us-ascii?Q?tR92sQO3Fh1NQ8ferRfcO/g9iro4ZoTcYWgnPPTKREyUwXxmcC4wyx1iWWs5?=
 =?us-ascii?Q?zweAvkGS+SKQ0Uv134HfKM0vYfcYM6UDhzTeL77EVVRnNOdR1jnz/bZO1pDM?=
 =?us-ascii?Q?fIQ9A6JMFDIi6h5kq9eFt6vnFG8om3c=3D?=
X-Exchange-RoutingPolicyChecked: CbiyJ6u4bwILzp14NdRop0YuJ9ZBL6ckmYryjaiFz6gTQr7Tp5MehP4C934SFJZiL53tLscJlP0ZC/j7oPtTXX7da0DmMKQZ5TSnCxGVI1nKbzvs8czxe+ODuTiGYQCDbpjBialq1bextybwPV7wJ+GEA5Xz9W9DEaI75lXXFwEBddq9RkrHSHHnDHj1t8DTKax+p04cxgRa8UPycXBrOxBoH/2m9LwHbuEo+92VaXuYuFLMnxhSSDQPZBARmlgPmeArBSfmszp6qyxs7QnC/QReXZBBiywmUGHi/LyzDc6rH2EoeXGOzEFOQLCEoFyAmRNr/S+74dQG3CNgM8GaMQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ba0bb6f2-1aa8-4fff-f0e9-08df51de2397
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:11:03.2905
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EbdmLbHCxh+3mELKY+Jdk7ddbJwXT/RQfZKp86EzVnBaIOi2tyyvVtgj3vyseI8mqMOHFOvBzbML7ZUWZlO9zbiSBTO6vgzuVrMS2QgwtSk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4932
X-Authority-Analysis: v=2.4 cv=bNKDs/+Z c=1 sm=1 tr=0 ts=6b12759a cx=c_pps
 a=KI7s4FTSNOfRXFB7i9gQ4A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=PYnjg3YJAAAA:8
 a=mDV3o1hIAAAA:8 a=t7CeM3EgAAAA:8 a=20KFwNOVAAAA:8 a=Ts-6AtMENj6w9u1THSIA:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: 3MSE8eXT4CrGHShYmbdRNQLbV5lI8n-U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMiBTYWx0ZWRfX9WGIEBNk66/4
 jcgb76f9blLKQW5kzv7/MiBg9itKttWcwo13TPvQPVcIXa3mgn/zluDKnYU18iQmsZJuwD6n3Qi
 fYgKCBlEtEKG0ZUcVngCvNfFJJc1hfSyfkskKTEWfd8r2Fl+enqBQlthxlNQ3isWWowAy36ZqQp
 qMZOGLynTqYLEmcLJpJVwG9Sk07tvXcNDZZEbKLL/vwLmbVVFUAL6d0mS1sUGR8F1/++blSHylj
 /jfVb9d1iwoRr7FhNVoAvvU5S/Owfabh7ikMCwJ9zpeMW6VhT4lwIEhP5qSeVsbVsbcb5yp0wHc
 j2+bpMx0gfn236xZBBGC1oa2eQp+YU/RiVmv1P2mAskK7RFxlwGwvIcjQ1cIW412vYyydEJpbTR
 nkc5NLpARNUTyAm+zn6VhXWow0ysjLKdxFADH6duk2aY8EKLE7Lh6obyFoLgsrsgzpYxt/CCrLt
 suwu96UzsxcyM/laZEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMiBTYWx0ZWRfX5lf1YLUk9t18
 vmS+CC2ILqgCGhpXtqtLpv/x5jX/8o+9lcwoweNEr+Kj/UilStebLSCaylELTfo2PwL4factfHA
 /DI9FVzibHgxYr97Dah1yepLMBng/EAflDoSWrhNVCAd/Vb463jt
X-Proofpoint-GUID: 3MSE8eXT4CrGHShYmbdRNQLbV5lI8n-U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 clxscore=1015 impostorscore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040032
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 08:11:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251940
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

libstdc++: Fix overflow in std::vector<bool> constructors (CVE-2026-114691)

Some std::vector<bool> constructors pass a user-provided size (or a
distance derived from user-provided range) to the _S_nword function
which does addition to find the number of words (of type unsigned long)
that are needed for that number of bits. If the size is close to
SIZE_MAX the addition wraps to zero and the number of words needed is
incorrect.

This adds a new function for initializing from user-provided sizes which
checks against max_size() so that out-of-range values are rejected
before any call to _S_nword.

The new function rejects negative values as well as large ones. For an
invalid range the result of ranges::distance or std::distance could be a
very large negative value that would become smaller than max_size() when
converted to size_t. This detects some invalid inputs (last before
first) at minimal cost.

References:
https://nvd.nist.gov/vuln/detail/cve-2026-114691
https://gcc.gnu.org/cgit/gcc/patch/?id=2ab9ded76e8714b1654260ac68a815c20567cc09

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 meta/recipes-devtools/gcc/gcc-16.2.inc        |   1 +
 .../gcc/gcc/0027-CVE-2026-114691.patch        | 294 ++++++++++++++++++
 2 files changed, 295 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0027-CVE-2026-114691.patch

diff --git a/meta/recipes-devtools/gcc/gcc-16.2.inc b/meta/recipes-devtools/gcc/gcc-16.2.inc
index 3497493619..b5a7079a10 100644
--- a/meta/recipes-devtools/gcc/gcc-16.2.inc
+++ b/meta/recipes-devtools/gcc/gcc-16.2.inc
@@ -75,6 +75,7 @@ SRC_URI = "${BASEURI} \
            file://0001-mapper-localhost-might-not-be-known.patch \
            file://0001-Fix-check-for-working-assembler-gdwarf-4-option.patch \
 	   file://0026-CVE-2026-102010.patch \
+	   file://0027-CVE-2026-114691.patch \
 "
 
 UNPACKDIR = "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
diff --git a/meta/recipes-devtools/gcc/gcc/0027-CVE-2026-114691.patch b/meta/recipes-devtools/gcc/gcc/0027-CVE-2026-114691.patch
new file mode 100644
index 0000000000..636e981575
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0027-CVE-2026-114691.patch
@@ -0,0 +1,294 @@
+From 2ab9ded76e8714b1654260ac68a815c20567cc09 Mon Sep 17 00:00:00 2001
+From: Jonathan Wakely <jwakely@redhat.com>
+Date: Mon, 26 Oct 2026 17:21:01 +0000
+Subject: libstdc++: Fix overflow in std::vector<bool> constructors
+ (CVE-2026-114691)
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Some std::vector<bool> constructors pass a user-provided size (or a
+distance derived from user-provided range) to the _S_nword function
+which does addition to find the number of words (of type unsigned long)
+that are needed for that number of bits. If the size is close to
+SIZE_MAX the addition wraps to zero and the number of words needed is
+incorrect.
+
+This adds a new function for initializing from user-provided sizes which
+checks against max_size() so that out-of-range values are rejected
+before any call to _S_nword.
+
+The new function rejects negative values as well as large ones. For an
+invalid range the result of ranges::distance or std::distance could be a
+very large negative value that would become smaller than max_size() when
+converted to size_t. This detects some invalid inputs (last before
+first) at minimal cost.
+
+libstdc++-v3/ChangeLog:
+
+	* include/bits/stl_bvector.h (_M_check_and_initialize): New
+	function.
+	(vector(size_type, const bool&, const allocator_type&))
+	(vector(from_range_t, R&&, const Alloc&))
+	(_M_initialize_dispatch, _M_initialize_range): Use new function
+	instead of _M_initialize.
+	(_M_initialize): Add debug assertion.
+	* testsuite/23_containers/vector/bool/prX.cc: New test.
+
+CVE: CVE-2026-114691
+Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/patch/?id=2ab9ded76e8714b1654260ac68a815c20567cc09]
+
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+(cherry picked from commit 2fd8866591b5aea7098835f80ab7e176382175ae)
+---
+ libstdc++-v3/include/bits/stl_bvector.h            |  24 +++-
+ .../testsuite/23_containers/vector/bool/prX.cc     | 160 +++++++++++++++++++++
+ 2 files changed, 179 insertions(+), 5 deletions(-)
+ create mode 100644 libstdc++-v3/testsuite/23_containers/vector/bool/prX.cc
+
+diff --git a/libstdc++-v3/include/bits/stl_bvector.h b/libstdc++-v3/include/bits/stl_bvector.h
+index f190d1be5cec..24e5e7bf0420 100644
+--- a/libstdc++-v3/include/bits/stl_bvector.h
++++ b/libstdc++-v3/include/bits/stl_bvector.h
+@@ -715,6 +715,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+       { _M_impl._M_move_data(std::move(__x._M_impl)); }
+ #endif
+ 
++      // Caller must ensure the addition won't overflow.
+       _GLIBCXX_CONSTEXPR
+       static size_t
+       _S_nword(size_t __n)
+@@ -811,7 +812,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ #endif
+       : _Base(__a)
+       {
+-	_M_initialize(__n);
++	_M_check_and_initialize(__n);
+ 	_M_initialize_value(__value);
+       }
+ 
+@@ -909,7 +910,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ 	{
+ 	  if constexpr (ranges::forward_range<_Rg> || ranges::sized_range<_Rg>)
+ 	    {
+-	      _M_initialize(size_type(ranges::distance(__rg)));
++	      _M_check_and_initialize(ranges::distance(__rg));
+ 	      ranges::copy(__rg, begin());
+ 	    }
+ 	  else
+@@ -1553,6 +1554,9 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+       void
+       _M_initialize(size_type __n)
+       {
++	// Caller must ensure this, to avoid overflow in _S_nword.
++	_GLIBCXX_DEBUG_ASSERT(__n <= (size_t)-_S_word_bit);
++
+ 	if (__n)
+ 	  {
+ 	    _Bit_pointer __q = this->_M_allocate(__n);
+@@ -1563,6 +1567,17 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ 	  }
+       }
+ 
++      template<typename _SizeT>
++	_GLIBCXX20_CONSTEXPR
++	void
++	_M_check_and_initialize(_SizeT __n)
++	{
++	  if (__n > max_size() || __n < 0)
++	    __throw_length_error(
++	      __N("Cannot create std::vector<bool> larger than max_size()"));
++	  _M_initialize(static_cast<size_type>(__n));
++	}
++
+       _GLIBCXX20_CONSTEXPR
+       void
+       _M_initialize_value(bool __x) _GLIBCXX_NOEXCEPT
+@@ -1588,7 +1603,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ 	void
+ 	_M_initialize_dispatch(_Integer __n, _Integer __x, __true_type)
+ 	{
+-	  _M_initialize(static_cast<size_type>(__n));
++	  _M_check_and_initialize(static_cast<size_type>(__n));
+ 	  _M_initialize_value(__x);
+ 	}
+ 
+@@ -1616,8 +1631,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ 	_M_initialize_range(_ForwardIterator __first, _ForwardIterator __last,
+ 			    std::forward_iterator_tag)
+ 	{
+-	  const size_type __n = std::distance(__first, __last);
+-	  _M_initialize(__n);
++	  _M_check_and_initialize(std::distance(__first, __last));
+ 	  std::copy(__first, __last, begin());
+ 	}
+ 
+diff --git a/libstdc++-v3/testsuite/23_containers/vector/bool/prX.cc b/libstdc++-v3/testsuite/23_containers/vector/bool/prX.cc
+new file mode 100644
+index 000000000000..bc97b9bfde5f
+--- /dev/null
++++ b/libstdc++-v3/testsuite/23_containers/vector/bool/prX.cc
+@@ -0,0 +1,160 @@
++// { dg-do run }
++
++#include <vector>
++#include <ranges>
++#include <stdexcept>
++#include <testsuite_hooks.h>
++
++static void
++test_n_element_ctor()
++{
++  try {
++    std::vector<bool> v(-15, true);
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++}
++
++static void
++test_n_element_ctor_dispatch()
++{
++  try {
++    std::vector<bool> v(-15, 1); // in C++98 this calls vector(Iter, Iter) ctor
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++}
++
++// A Cpp17RandomAccessIterator for which std::distance always returns an
++// impossibly large distance. This implements the Cpp17RandomAccessIterator
++// API but doesn't meet the semantic requirements.
++// For the test below, all that matters is that the huge value from
++// std::distance(first, last) causes std::length_error to be thrown.
++struct FakeIterator
++{
++  typedef std::random_access_iterator_tag iterator_category;
++  typedef bool value_type;
++  typedef std::size_t difference_type; // should be a signed type
++  typedef const bool* pointer;
++  typedef const bool& reference;
++
++  FakeIterator() : val(true) { }
++
++  reference operator*() const { return val; }
++  pointer   operator->() const { return &val; }
++  reference operator[](difference_type) const { return val; }
++
++  FakeIterator& operator++() { return *this; }
++  FakeIterator  operator++(int) { return *this; }
++  FakeIterator& operator--() { return *this; }
++  FakeIterator  operator--(int) { return *this; }
++
++  FakeIterator& operator+=(difference_type) { return *this; }
++  FakeIterator& operator-=(difference_type) { return *this; }
++
++  FakeIterator operator+(difference_type) const { return *this; }
++  FakeIterator operator-(difference_type) const { return *this; }
++
++  friend FakeIterator operator+(difference_type, FakeIterator i) { return i; }
++
++  // Return an impossibly large distance
++  difference_type operator-(FakeIterator) const { return (std::size_t)-8; }
++
++  // These are meaningless results but not actually used by this test.
++  bool operator==(const FakeIterator&) const { return false; }
++  bool operator!=(const FakeIterator&) const { return true; }
++  bool operator<(const FakeIterator&) const { return true; }
++  bool operator>(const FakeIterator&) const { return false; }
++  bool operator<=(const FakeIterator&) const { return true; }
++  bool operator>=(const FakeIterator&) const { return false; }
++
++private:
++  bool val;
++};
++
++#ifdef __cpp_lib_ranges
++// Wraps a std::random_access_iterator as a Cpp17RandomAccessIterator
++// except for having an integer-like class type as difference_type.
++// This one is _almost_ a real Cpp17RandomAccessIterator, except for the
++// difference_type. Again, we only care that the huge distance is
++// detected and std::length_error is thrown.
++class Iterator
++{
++  using View = std::ranges::iota_view<std::size_t, std::size_t>;
++  using ViewIter = std::ranges::iterator_t<View>;
++
++public:
++  using iterator_category = std::random_access_iterator_tag;
++  using value_type = bool;
++  using difference_type = std::iter_difference_t<ViewIter>;
++
++  Iterator() = default;
++
++  explicit Iterator(ViewIter iter) : iter(iter) { }
++
++  const bool& operator*() const { return val; }
++  const bool* operator->() const { return &val; }
++  const bool& operator[](difference_type n) const { return *(*this + n); }
++
++  Iterator& operator++() { ++iter; return *this; }
++  Iterator  operator++(int) { return Iterator(iter++); }
++  Iterator& operator--() { --iter; return *this; }
++  Iterator  operator--(int) { return Iterator(iter--); }
++
++  Iterator& operator+=(difference_type n) { iter += n; return *this; }
++  Iterator& operator-=(difference_type n) { iter -= n; return *this; }
++
++  Iterator operator+(difference_type n) const { return Iterator(iter + n); }
++  Iterator operator-(difference_type n) const { return Iterator(iter - n); }
++
++  friend Iterator operator+(difference_type n, Iterator i) { return i + n; }
++  difference_type operator-(Iterator i) const { return iter - i.iter; }
++
++  bool operator==(const Iterator& i) const { return iter == i.iter; }
++  auto operator<=>(const Iterator& i) const { return iter <=> i.iter; }
++
++private:
++  ViewIter iter = ViewIter();
++  bool val = true;
++};
++
++static_assert( std::random_access_iterator<Iterator> );
++#endif
++
++static void
++test_range_ctors()
++{
++  try {
++    FakeIterator x;
++    std::vector<bool> v(x, x);
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++
++#ifdef __cpp_lib_ranges
++  const std::size_t min = 0, max = -8;
++  auto i = std::views::iota(min, max);
++  try {
++    Iterator first(std::ranges::begin(i));
++    Iterator last(std::ranges::end(i));
++    std::vector<bool> v(first, last);
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++
++#ifdef __cpp_lib_containers_ranges
++  try {
++    std::vector<bool> v(std::from_range, i);
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++#endif
++#endif
++}
++
++int main()
++{
++  test_n_element_ctor();
++  test_n_element_ctor_dispatch();
++  test_range_ctors();
++}
+-- 
+cgit 
+
-- 
2.49.0

