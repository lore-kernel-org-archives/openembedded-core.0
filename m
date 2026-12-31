Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.29457.1798690422977236229
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 20:13:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=PuKG1BVT;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=7825ef6f8b=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV40m4m1275664
	for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 20:13:42 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=K6ptAX9+V
	sElcSvvxin6cllEvOziS+71hPef1LREL0I=; b=PuKG1BVTStINfx9aYJlvJlcQ+
	G8eAhp9s5w6QSSOD/n+QE+FnLh8r0aAI5ZVo9tRvFuG97gANxhr8/isxkpAnb2x7
	KRib/nCBWkbKko5aDFzg6h8SarcZS7Hs4gcpIe04vYgTTml2GaT2ao3YrNTJSqVj
	axpmI8hnLdYNcA8bDBp8yIUkCJT4iqC1/IvZZDSIgo//beUUGCuNPlRQclsRQ/+D
	HlV27WN7BRnypYwan0TgQ2g5SHOQc2mvGOFABAWqARDKvKRhTg2PLGcCPT0fEU2e
	ojE0sYH5yLiFwFHh6foj0CTh8tk9A/gIuD43ergCCmBP3UHsxMDKC75NLc2Xg==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11022110.outbound.protection.outlook.com [52.101.43.110])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jv54q2c1q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 20:13:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OBj+C8hLJ2LcWoLk7+pTGzIAkv4YeblfhwdAYMXyipnwh0wYm5cO7lKntImhm7SSkEB1vGj2HP1PgJGZV2061N52zvb5uXdsnQ+fi65DK0+QitY6IxUcObNyjydyYN+mcrbdje6+8qwDj++Vg3jv8FwtEuZ4uYML/z9OXn9V+nOEJ1SOxiGQn0ozy5HZlr0ufrzbCHJY1puuQxMx7/PKQvCKZsIQK0GTKUoPv+69H09H80DoZ6EGkUt/Yl1FG1AGIGuxffLIFJpIzsmg99YTKYeKsXxY78ZVL4wY0iSdXgVpnkLh/pU6SSEv6uadVVnj66Wsg7fwl+0dY1ZRZAdmZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K6ptAX9+VsElcSvvxin6cllEvOziS+71hPef1LREL0I=;
 b=hNVlOizwC9EJC/Qbbv/p0tsaV2qAd/Sbej1JW3OdSyEi9ObdLKKo5JPivN2cZNhVZZxhdBvZWY0Ai6IwBFvWYHh/qWxYYaAQ2Y1yyf06PFliMoM+NuXbA/xOjzEBk9WylzaOMj3O61WYuiRQeSCpso6eDAMMTjnpYRe7lE+vZA0RCrlWZn/PFQ6ZEn4JR7TqPVSODkDggTKlc3jy91Rm9GUvjhtQfCBG2gIkAm1Noetwwb5qA9y956e9FunT9rMfIvFAv1tdO5GpWqydSiKUDp7SUUeHf2NtTniJG7bhhUTcyK+QvRTAEg1I7ub+v1ffVxseTKdE33p6TfdatYSEPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by DM4PR11MB8204.namprd11.prod.outlook.com
 (2603:10b6:8:17d::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 04:13:35 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%7]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 04:13:35 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: Sundeep.Kokkonda@windriver.com
Subject: [PATCH] oeqa/selftest/cases/gcc.py: only install libitm where it is built
Date: Wed, 30 Dec 2026 20:13:06 -0800
Message-ID: <20261231041306.2478664-1-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR13CA0041.namprd13.prod.outlook.com
 (2603:10b6:a03:2c2::16) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|DM4PR11MB8204:EE_
X-MS-Office365-Filtering-Correlation-Id: b7d02b42-ff81-495e-7d08-08df66f4709a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|52116014|1800799024|376014|261223233116899003|18002099003|38350700014|10067099003|261022105027099003|261022075727099003|261022115727099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 4r/fVrWt0fOWTui1HPhbUGbUnW0VGmKs69eDyFP+GOViffM4VUBQn3NMZFLs2hcsdIm//jBBSNkPUfkAQIo+wwfSvSbCF3aR0G0saRNJ2sd/i1e/hdyfCDfbPCx1Qm3bwYAWapEXcIh+D+U3RyuETWup9ZcS0KWSzExSsa2xUG77I5HcKq1OFq2I2W8q8L4aVFjq+1aUWJ3hT/unZdY4bXwr8EKOPGrg7ZhoBeHMfjoIpwDZzT9dYfNJ4Z5Q+30Rf4W5KXY5gVHp/AXFU3MeYvTJ0cYa3i2Db0zpVqPFcNVzw5I/lhD1yoovb2X/bmq9Sf1UUG0p2qDTfiBP1i9I2nuPv4hs1fR+t+olz9aH82Kr1EeKc+LlhncXZ70/ybOkKTf6AD3giOaAO8QiaDJDnrRpLszH8JZLoMa9HDCTsztYgu9Z02HlOcCKN0YrlUBCK9UknPXz6qXcZIS0yh+efilgbWZkkqxK6kRy4WQga+YxWLtDjX2WTVwaq1VDl4JPPbsmIJ+2FMntz4v+V/WYsT0zJq/T15sG/PwxRe2YdphzmdftfR++SeV0zQjQe7/QifvYmo1iB00UgzNoEAcbK3LUFvN+K5m5kv500FkVpTs9DCKkKuvQ9U0x3vrEugqbjGbCjlYIIxlCa0IK/fJMBXMvYVQjd+L/ogMHDhyeCFg8b9rVuAKQQgm4YrZC5Z0PWSyLRXNDvcG3h2qNSM6qbu5dHxOsRDs0AsrRR1FGENY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(52116014)(1800799024)(376014)(261223233116899003)(18002099003)(38350700014)(10067099003)(261022105027099003)(261022075727099003)(261022115727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?SxurfQ90aLsSeJfMkvakMoQM2o4MKcGkSs+BxsTgorCBZnhK2bEBs/wS4pKP?=
 =?us-ascii?Q?3+P5utZxnBmK6yZFuqLal6dLnaZj+gy48LIThOK1hL+piLBpOMNGc4Tx8CXg?=
 =?us-ascii?Q?k/x9eKtz4W+xXptYSvgcIqA7iPcQllavwordYbETWNJO+JzHipPHBrfa60X3?=
 =?us-ascii?Q?bqTX5qgiyqWSQmk/HN+25ACsOOtBxwtQ/z0gklp9to3rlo8B8ob98q48dS09?=
 =?us-ascii?Q?SEZU293TPjqybzR8KLfZyKTTxiJSuVKhOe1X+VRSlT9ANChp3tT/6o79FE66?=
 =?us-ascii?Q?vYMlfbp0yGljBwoHhClJgXjvSs3BioMsXUgCTDf0ZYpxNSXiwUofjCzV2e+c?=
 =?us-ascii?Q?i5bNb8z59SK3Asdk14bvkUgqH03Po37g+IhvR81c6/jE94KLrs41A6pz7Num?=
 =?us-ascii?Q?mt9kIRpaFXwxqwLE8mHGiKOpRONAivHRpAP/5iK3c1e54RSNu5GXOO6X2jkR?=
 =?us-ascii?Q?yTdDZFylm0rW0xvg5y/AREoUJnwc4I1V3vK4NalkWLlFJTs+VRFAbKVu0Guz?=
 =?us-ascii?Q?pwXNZNclDgk4PnxFCG8clyzSRfgRABmtdVRFqQgJ7RZimFFVSdZHrMzAYJx4?=
 =?us-ascii?Q?hlROszEfCf0KZm7/E/+42AWGAWAvJMnfhr0xLsA5/m6TPpCDUvjcYjp+9Szl?=
 =?us-ascii?Q?GU/SlV7EK5tyt3E5NgabRFCYApdMP3veFqkFzsZ0EXzRtwF4vElgEVfqLaEa?=
 =?us-ascii?Q?/ViBWUxtOyVUnVuDe1/bJvWvopIeJaZniFr713KuoKrP6StsBSoz7L05t8AK?=
 =?us-ascii?Q?dHMWQna/Toz6khyPBxtN4vWX9ir3EFLlRrwduFCpmg3o+gP81p+12sn78lt4?=
 =?us-ascii?Q?E94FU3kJKGFlHsf8Lds+FdiE0i7lo1oZ/WzsMOEOXIj8P1khh4qVo3y3Yc4/?=
 =?us-ascii?Q?n0UixLjazdkZTECIsSdBHTyo4FUOrHn9lEyz5rEzQDlO4p8nBSkVKInSsp/B?=
 =?us-ascii?Q?0LBt0r5/S1IApEfhxYGbVg0yq/WzX4ISwmy3obyzvKhPWTPZfcuDEILu0QfS?=
 =?us-ascii?Q?FvE1A01PSdPcyZZuRxxLfwsldOelkxTJhpp1YL6Sq3Uvjiaa0De6oVgDn0Gb?=
 =?us-ascii?Q?39zxjAxddj2/bi7YNr5+3UNbZRtW9l0h4epkxMJXjj/BjiTXaajE80RwDGCp?=
 =?us-ascii?Q?jNDgdvvmKGhMvTORLAP3lfjDMjjh8ADQD1V5PNb/QO7KZfaI34Y0BVdW04Dt?=
 =?us-ascii?Q?0ja+0uEr63pzOrdUVhi1g0rKKSg/frshJnbBRB3LPQ1KCa1AINhCQ43Da95B?=
 =?us-ascii?Q?D+XQQCRnXKY7P800B7XB4FY8W0+YgbgXgqW9kjNMp28BfgF/V1czxirroJZJ?=
 =?us-ascii?Q?rz4qI1RMkExU6DkLws41104OkE9JN34uXAtbaHcxssBWPeIfbOsR3Dd4mAvD?=
 =?us-ascii?Q?9Ibvie/BOSXv7cYkzMraPKmSAbUXRN7TW4xhjD5MUcvu50vCLFqDCUGnKK6B?=
 =?us-ascii?Q?1iwcueA1kjFg9I5Sobont/vJYA0uaQcY8VbWn0VvI1z7abI869cIvPcDdwRV?=
 =?us-ascii?Q?gBq9Cq7UTboyuKjdkMTVu14kw8TGFiXk1491hynRutc9123Irah/jOYozN2D?=
 =?us-ascii?Q?2mS+WmXGojxadO3cruZKa63I6NQXXCCQ6hpDvXgVqvgBrr1YjaypHhGihZgS?=
 =?us-ascii?Q?KYNKDufCVM17XRvU59TUwJXOo4VfLziacC3pU4SS06Qm72BO6UlS2et6V3ph?=
 =?us-ascii?Q?zmMuj8wCC8OKfC40nLp0bSN2KjF42QNxHHWbNz5c1CR4JULz7NdWEaC8W89m?=
 =?us-ascii?Q?W8Sashk8lX3amwn7CDFBoUSbdJC1bPY=3D?=
X-Exchange-RoutingPolicyChecked: gEtmMhQTHJfqcYKHrigvoxwZ374ByC3qIZcksV4BdOZfTNRZC9A4XMJ2YpjxxLaRKOeCW75QhspjYDiftjDALyYvoWGHRxT8uhnSlTDgb48o0q6nj/jTgpSvp735GEbP4cSOqzGhS+qefwjRVM6ak5OxGcRDEBq4vtcUB0cAUP1rkuDIf5zneNDdxJAaevomp8NT0GdgeM7xdcmB8F3iO8Q1SjkX0YMyaGGs50f6N2OUuY/bst9hxsyjWE8TELBzxM6ljUsZ6Mf7TJWqAbCCbgnBHy5WlcnGdnEYO+xPUFSNxIC6pibDvm5mF4922p/3/SOdgcU0k1Y4TV16Npy8Pw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7d02b42-ff81-495e-7d08-08df66f4709a
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 04:13:35.7931
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KXF5lsUJyRKwLfEMfveEVzm0Tu9W98cYF4q23ys7UWmZo0wYAVWFv9+iwl9i8++wF71H80prnlRrdzVXgeiP+bHUhn41wFHO6ls5YqJz3q8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB8204
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNiBTYWx0ZWRfX0SmsOND7G8Sd
 jU6qrAdaqiiLnlVax06NbUJbttk7iis7/FjMjmwtDKWbmOxUYA4YC+Ixr/cAvTYxfbw6unyorEc
 OEYR1kHMK9DbDBcKshC+t0FK7ZCN9ERhr6ZNWtYFZSuCJSv5hBoc
X-Authority-Analysis: v=2.4 cv=NbVzRGD4 c=1 sm=1 tr=0 ts=6b35d676 cx=c_pps
 a=R5lJJwLUw69E8voCr07FQA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=t7CeM3EgAAAA:8
 a=Es7eP_KO3TZCK8VF0ZYA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNiBTYWx0ZWRfXx7n8j+GfEjvJ
 UTdy53pdNfGwWuHYOB6+QtA+qOJynqS9jl0LqW9m4nSlsAw5i5uHrrW2OB1kzyW2dKrDRi/PWwP
 3vZCoy4LVEe5i89tM1RnX19KgbJNUGQDt+OKpwYVmUFIuqJCyYy9mKf2fHRE+IctBX8mw20Ihis
 5cPvPAiafvgaiHpjBHoX03iv0s77V3R/K/ALUeFCQm4PqgQVCwbdPhDgfBJqG1EpPm32x3WC9TF
 ylBnAyKm3dcHr68XFnNNRM3xJdRDmi0CQXdjYuuHaE/afVlAzXp+BJimMqeYi9bLBaTXy1m6mhm
 jF2IJ3Ldd6Dg6eEmXSofb9tuBPTABDlhbToFsfUMvS2KxvyJ+aFbEj7FJa55sZMNJ/Rw1f+o1Q0
 es42oYqHfuJz+FmaY/H4rnEYkqgzTZ6Lfw2oXpJZ1jhcdsuWaIfM54kOgBusYQXQIbDvBfvl95/
 NgLIs+4N4vg57qnREpw==
X-Proofpoint-GUID: fKO-lwCmaZizHK6eHKHQDpZ9hCJQnizn
X-Proofpoint-ORIG-GUID: fKO-lwCmaZizHK6eHKHQDpZ9hCJQnizn
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310016
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 04:13:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253869
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

Commit "oeqa/selftest/cases/gcc.py: add libitm to default installed
packages" made libitm unconditional. On architectures where gcc-runtime
sets RUNTIMELIBITM to empty (riscv32/64, arc, mips, nios2, microblaze,
loongarch64) no libitm package exists, so do_rootfs of
core-image-minimal fails with "No match for argument: libitm" and every
emulated gcc selftest fails.

Add libitm to the package list only when RUNTIMELIBITM is non-empty.

Assisted-by: kiro-cli
Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 meta/lib/oeqa/selftest/cases/gcc.py | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/meta/lib/oeqa/selftest/cases/gcc.py b/meta/lib/oeqa/selftest/cases/gcc.py
index d651db5272..63fa256022 100644
--- a/meta/lib/oeqa/selftest/cases/gcc.py
+++ b/meta/lib/oeqa/selftest/cases/gcc.py
@@ -72,7 +72,10 @@ class GccSelfTestBase(OESelftestTestCase, OEPTestResultTestCase):
 
     def run_check_emulated(self, *args, **kwargs):
         # build core-image-minimal with required packages
-        default_installed_packages = ["libgcc", "libstdc++", "libatomic", "libgomp", "libitm"]
+        default_installed_packages = ["libgcc", "libstdc++", "libatomic", "libgomp"]
+        # libitm is not built for every architecture (see RUNTIMELIBITM in gcc-runtime.inc)
+        if get_bb_var("RUNTIMELIBITM", "gcc-runtime"):
+            default_installed_packages.append("libitm")
         features = []
         features.append('IMAGE_FEATURES += "ssh-server-openssh"')
         features.append('CORE_IMAGE_EXTRA_INSTALL += "{0}"'.format(" ".join(default_installed_packages)))
-- 
2.49.0

