Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4122.1796795971139643660
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:59:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=JW12euzl;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=68039545c7=kris.gavvala@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B91wWM4289745
	for <openembedded-core@lists.openembedded.org>; Wed, 9 Dec 2026 05:59:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=wV93xfLjD
	tB8Ih0i3gKUF5kkB2tY5RO7HwQbdLu/oAc=; b=JW12euzltmo5n/oxQqq1nE8Uo
	lhZf2wk5xN+HgVtAhlsFxlQr1WPdfSzRkkfRJfK+nwkbJQ05KwYErAPYixLf6NJu
	qtLQpXq9z6l8P85fysgWt/A21anFJsBGq+5bDpdemPMa8DvGl5yfAa4L+3W0mMNJ
	r/lXDQ81dxr8wa6cqGRcx7LA+jcL/BGcMSX9YEMsiKTKwZUEMnmxjITsLJek9ivY
	lMzqjmWbFARGlKp18w6lF0yvjCLlKKKs16t6572WPvF85haGDfl95vHrqb5SoUAR
	JfI8s62SQPXdeOyrT1iGywH9LKqN4qJ+lkSaa1fzdaZAggax4RZ5o4ocP2byA==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11021115.outbound.protection.outlook.com [40.93.194.115])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jc9k3x3qf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:59:30 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dCEv0vps893wSyEX5mpqB4FetmlfY8o9FBAZMakILeIcW0MkX20/A6z1JIvzlYQwx56wFY3FCnyJnv5O1UIoNvF6+eMWA6Na9rXhb7mv/YPUJnI+OnwIBc03+qZrhI14dXu8OOj55GBWz81+2uFmMNZyuoWcj8sqZlqK87M4tHj8JjeTG2K9l9F5f01gm2rIlKZ+KxGeIoo7ZfJkddO6b9HS508Fg9akJ1J/gUE0zR/Bmx/RnFe+hvOoC6+Gx367w3c1HNdtT4V9apEioOP3J0VrzFrCkX0pG7d2iiFbf6S34OOQpsuYUkj9OtaGZE0TN5jqWpN8ziyeY2psvKoRRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wV93xfLjDtB8Ih0i3gKUF5kkB2tY5RO7HwQbdLu/oAc=;
 b=D3nBoyhhDgarPcLrNmv7kNj0Az95DK8LbMh2JoZ8smOqtj6flHieAxcE4dasFn+KKpv3C51210w8/AlrbTF79SJ7OnGvJY9ivMYfIvim2V1RNS434mfg1/EKQb17mo6RQ7cxesfe++H/rcXU6nK/PtDlpgKB0WPszm2QxXbCRgp8g9RvPBVYgNKDE5lRXHdh6wSoEoae2+L13Rqu4HJZsm/cdTqU8UfiAJpL9UbSfQlSuyPLaXHJR81p2jNvR3VpxtiFYAaiYSs3YuKV1oHe7SzSqZFw+9ghYG0HPfUaM4oYTHZW0peRYCurb3I6EU0bdN6pe2YWf21RuVo9zCS77Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from LV2PR11MB361656.namprd11.prod.outlook.com
 (2603:10b6:408:3ae::9) by CO1PR11MB5138.namprd11.prod.outlook.com
 (2603:10b6:303:94::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 05:59:27 +0000
Received: from LV2PR11MB361656.namprd11.prod.outlook.com
 ([fe80::fb0d:7da7:5fab:8718]) by LV2PR11MB361656.namprd11.prod.outlook.com
 ([fe80::fb0d:7da7:5fab:8718%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 05:59:27 +0000
From: Kris Gavvala <kris.gavvala@windriver.com>
To: openembedded-core@lists.openembedded.org
Cc: kris.gavvala@windriver.com
Subject: [OE-core][PATCH] strace: skip qual_fault.test in ptests
Date: Tue,  8 Dec 2026 21:58:44 -0800
Message-ID: <20261209055844.3705533-1-kris.gavvala@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0123.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::8) To LV2PR11MB361656.namprd11.prod.outlook.com
 (2603:10b6:408:3ae::9)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB361656:EE_|CO1PR11MB5138:EE_
X-MS-Office365-Filtering-Correlation-Id: 63d0d59f-97fa-4196-225f-08df55b99571
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|18002099003|38350700014|10067099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261028144727099003|261009223027099003|11063799006|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 5xE3M2f76xIXP4FCO4vgixXpa5jVzvj7uOL1GadUDdHgBSjzw94OjSNyt65etWKG5pl4iM1iPkTAgZO4c1rJ1eeUfQLgw1sR7LxuSl5+xQ11KNAOCqnh2GfPezhlQM2FszA7vYAyVC34AEFyp4scQ2RSVGlPh+ABSkrzfixOesVK8S0k78eUD9rxjTxajddFsqv2uU8j8gdujDgXb7za/6BWyn7aminTQ2pyGd0VuAPAZPSF/5CYnqNVZInq8vxbYl+/GDsxj5Qdse1jJ1iQm0jnxefRPBO0Fixf0f++1XwkwmTlH2cmyBDl33wIgT2AWtBGb87n1yzA5qWA8ZYtC9ByiXo6ccaRjatvlZRYRFZwkzeOawqzbNQbbpgoHJP9zpzozrYlNZTMcJCFUCcMaM/YBCi1tZQph6RsYvhpnEWrUEtroUvbUjFCGeCM3B5pm9DSmM2W9d2oN951H0Dwjg2jWWkHwR3lMy8jOuG42hjqiMaQkZ1zcVyYF54tDBiWtLly11RrryrOKNEWDSeRRa8vwjuborVU14sJ3ZbjZG0Bl3r37YyY3Yi1dyS9E5nf+bjohVx0j83oF7eA2kXT5gXiBZ/3dmy83caD1fQqeMnWi7p6h61k1Lb0iePMnmzWdIk3nzg2++1FQcHMGMw4/hLUoAdQL458jqq+7j0SujM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB361656.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(18002099003)(38350700014)(10067099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261028144727099003)(261009223027099003)(11063799006)(56012099006)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?L1Sw1kjfeQMj1dZzrkAzGJFhTCfj5yuTg0sDF1gc4EaQpK0bvD/v7PEbyiWC?=
 =?us-ascii?Q?6NKd/AyBvYeHiJZndPllm2cw3WOnKo+m1lctp5+XXhEvEj8JUEV/p8aJ1pq5?=
 =?us-ascii?Q?ekyhPXxih4IEkv2tJ9mYgtMnkz1yraaLU8Czzbacdx8P8ydBQ4yTmUCx7cNH?=
 =?us-ascii?Q?8KOjlnlFSPdi4KfVSXJXU3GQCgEEf/9onN18ZYEaZY/DtSzwfG2zT4asB+3V?=
 =?us-ascii?Q?xzXxpQU/C13Ll2YTN80mq1kv5APhx3rYJ/oBm5u7AGyKN0ud1FQYBElgAfVN?=
 =?us-ascii?Q?Y2avOsKh021xynTEeB5IgtXqwcRv/n8H7JnlrJ0AnWPxtK1Wz9OBjQxHooG5?=
 =?us-ascii?Q?ccWmQPaZ6Ge7YjSvAU20qX+fz1TK4vJZ9wplRlpsVxMZXBVlRW7gKunoVnEJ?=
 =?us-ascii?Q?jO4NnrhdeXTwMig5dWpOvvVr31R7kJQFFnI4XFd2eoBHAMQDvJmH8ZFv+vhU?=
 =?us-ascii?Q?8iXBfg+eHwHt2fPOKKFA37H9IDdhTp/lLQTEW0h+xnICGdYC8qUrNej1NTDt?=
 =?us-ascii?Q?Q9X+kR1BHoYx/OseQZO129QFb68/CEIuBpP8oMMp5T1nS2t7nIVjdnznrsNe?=
 =?us-ascii?Q?21KFal930CGOQSosd4kHTN27Vrit2HsytraAodzfQVKA+OVELzJkV5xBDb1X?=
 =?us-ascii?Q?zJeVaDk+vDXrrTDL9RbuedRMe5kMJuCVkNIQcj3GMY0ZgNFM/eHxu5d5NzUU?=
 =?us-ascii?Q?vMCUASNuAxRw6H8C8QRXKVX1m5D8Iq8AwLmD5jbMXSa7NA/gwKRSmZKMwiPo?=
 =?us-ascii?Q?/OviqcWzG+0n05cewJXKRzsFI7ffuXEbmKockz/osXrojpRWC1TW7d34whL9?=
 =?us-ascii?Q?h4G4Ws9QpYJ1F3wXinTeStwmyMudx9vI92w3rLufUrx9EFeZEDO842pAElPJ?=
 =?us-ascii?Q?Bsi1ez/AIrkXNDoUVWrveHUB/Qr1hZoZWslmbhHDLjXFJKfHHNbuvHrKEVBS?=
 =?us-ascii?Q?CMtu3SeLU+UNr8SGNJpgOjUcZPhTS/MeNeNzLYYBOuV9CPFr27f5bUUsJJrW?=
 =?us-ascii?Q?3+trF5S9uNdlb7/+UiKs4UkADz89A1dE5LIadoTYXPI5fxoJxclOkKo+Ceu9?=
 =?us-ascii?Q?aapR7JxJYCbh90N/4O3WhMuXy/M5zg2uEtGo/KpbxjpLupiICyFtrws/ACNX?=
 =?us-ascii?Q?0sf8SmK5uYCzKW5rqkW8d6pU2HPHquw8A+SBKk+EgtqZvofgsWnV2Q8ur9U4?=
 =?us-ascii?Q?akqDADiUhXvyMSwBiTJXXUG1cEEDe2B4+7JN8ykFaac70dzBd79xDvT7aXBE?=
 =?us-ascii?Q?i3E4eFR2oZ2rpTtBmCDNKm4jSFXqvUedRwtf5kvlr6FnTg5cUij2KZztGVGC?=
 =?us-ascii?Q?P/rMpqyniDAgAq4Qv+I4LBBc9YLutVSBVdVIVMIdYNFJWdNli0FEMHZcVlr6?=
 =?us-ascii?Q?zX7E/A0zS6oKf1KBAegk0KxJrwmWSAcVPSLSYCQLE0qQ2VeD6/TMpK+VPrC4?=
 =?us-ascii?Q?ZyKfv6YzxmZX4cOgRIw7mBnUg3/YPR73wYJsejqZu7IGh5H18zyddlCF8vZ2?=
 =?us-ascii?Q?pUM7ZN3fALtxnH1UZW0RW2+1UDHGzhjGMLlFMuMqpq34LZOVUaytOiGTFwrq?=
 =?us-ascii?Q?fXlmw4AUkqmlHYi0wmUU52tEWOX3uH5ouQKkC7ISXTPkk5srDmjdLqZknTt4?=
 =?us-ascii?Q?2/2S4ads0UjV9V9E5waTLiuxaZiXs7kMG2btSyQw0w1OQdnvSWyujzLLPjH8?=
 =?us-ascii?Q?lHxaI8FCAgtBkY5bzcvGmWc4ViC5corhk9D3moMibq1g5bqKzU84jX6xyZ8G?=
 =?us-ascii?Q?iQyfik8zDrm0VmO+mP4Wk/tnJpny07k=3D?=
X-Exchange-RoutingPolicyChecked: UZf5dlPQLYRURI9gkqE/swlABPcMEPaTdibk/EMEO526h9FJCNpsficD419jPWMLfl7FC/qazkQzIRkSqTMWdwADbs7zVZTqpNnM48iuXcsMWtq/KohT1Xh/0crt5lPiUEhsKE6iSEQB2bH8g5JeUxRmOg9z1+u1yfPpMW1bnMCzItFXB8JSWU/GGe5ZkFCWnVNP2gYQzw2i5SY9kkdVl1vLy+AVFcoMF2ivPRyvPxRC5jFLF8hqAq1JwcQf5lMUGx3Cv80ytVeqOQeeeWgCVY0GiFbeD/DeFiD+Y7hQvTZ5t0fvcEJGJ//83hv61OC8wvIr3gv74A/nSZVAo8hJpQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63d0d59f-97fa-4196-225f-08df55b99571
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB361656.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:59:27.6050
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G9MahWpT8cpjUH099yRC6ACFV7EIrA1cGLXBb3UUYmGTaeffo//En9EzTAupsA/QTnAPyH5hf9fm1jCTjiKLX3XAcNsRZodhCiCcc/3wzXA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5138
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX+bDnyNMvwo0F
 aN6hKDKw9VxpzxWlJZuUWxqBNgm+TsoWwU2WH+qavBP0RQwhf/fTB3UbLGdHd/72XyotOxaiI1x
 oTOulTcLDpbfeJr4a3T+lUTYd2nmvMzcITiFec3XttDb700PuLOPAgOuc1q5raPSvPYjSjTlDd3
 nM7Y/XvnuOS8G+82cNcsG7QeXJtsz+UMa75/+ZtVO725K65KValdk1fC928Qsa4zWVJ151Q1Vme
 cZ+HXbXo06KLmdKNVERXtIkzZ1JnbYxNhitaE3BPTRy8OKn0k9QwvCNYtvZtqTmN1knQRf0jOzi
 SID2+EI5+eCWfI+nWUZ0DRE4CVGNm4LkaQpzwN45iLn526S7VxCIzs/upMreNkXHJxrc+r6zEHM
 zUftx/E7HVttS/l7z+W0eFDQYD+4TbLwnvNldvpo5xyeK9ANlpJiZgECvqxAYVRdCzKaR0EwWGs
 4mg9xo/vRM6AC9/BvXg==
X-Proofpoint-GUID: 1Dapw7k3haA6mw8BKuUrdI4Om7HXV81A
X-Authority-Analysis: v=2.4 cv=ROUmjIi+ c=1 sm=1 tr=0 ts=6b18ee42 cx=c_pps
 a=oHfrqWki8W1Zk6zcsj6tgA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22 a=iGHA9ds3AAAA:8
 a=t7CeM3EgAAAA:8 a=oOjA_OfTOTmFEfdLi4MA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX4azn84wH+Og+
 n8PHPsdVmPvPVXpTYlIMindsQQ/cH3VqaY9MlLr8M7wLp8RWSDGCd815RakrDdLa5ZFJWkoEASU
 FeqRolFEsfVDB4DHqDlTaYCB/HgO14IFJC5LJZZerK5huG+oElS8
X-Proofpoint-ORIG-GUID: 1Dapw7k3haA6mw8BKuUrdI4Om7HXV81A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 lowpriorityscore=0 impostorscore=0
 adultscore=0 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090020
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:59:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252341
Content-Type: text/plain; charset="utf-8"

qual_fault.test runs slow and exceeds the time
limit on qemuriscv64, causing a failure. skip it for now.

Fixes YOCTO #16545 [https://bugzilla.yoctoproject.org/show_bug.cgi?id=16545]

Signed-off-by: Kris Gavvala <kris.gavvala@windriver.com>
---
 meta/recipes-devtools/strace/strace_7.3.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-devtools/strace/strace_7.3.bb b/meta/recipes-devtools/strace/strace_7.3.bb
index 8f1cc5fb93..6e5ade9ca0 100644
--- a/meta/recipes-devtools/strace/strace_7.3.bb
+++ b/meta/recipes-devtools/strace/strace_7.3.bb
@@ -59,7 +59,7 @@ do_install_ptest() {
 # Too long without output for ptest-runner on qemuriscv64. Keyed on riscv64, as
 # strace is not machine-specific, so also skipped on riscv64 hardware.
 STRACE_PTEST_SKIP ?= ""
-STRACE_PTEST_SKIP:riscv64 = "qual_fault-syscall"
+STRACE_PTEST_SKIP:riscv64 = "qual_fault-syscall qual_fault"
 
 do_install_ptest:append() {
 	for t in ${STRACE_PTEST_SKIP}; do
-- 
2.49.0

