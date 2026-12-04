Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4790.1796378180271984851
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 01:56:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=FJ8kU8FF;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=679879a703=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250811.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45LF3L1015424
	for <openembedded-core@lists.openembedded.org>; Fri, 4 Dec 2026 09:56:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=c8kZa7vAY8VueUnmlO1ElD7qgF+nQxhuz+Y1l+6SCOc=; b=
	FJ8kU8FFPhAHXBrOGyp9gCmp8Q8XMtIYdTZGl+ga3CI20YWt0rHavGpEiDKQcP3p
	h82PevZye/4qQm0oOXyQ1nX1x+4FFrrfRXudtcrq68owwfTymWAv4L4TRoiGoOwR
	neqjI4Lsy/GP5j9reu64T/3q/f4D0+9/fUYcrc4F4UW0501YOeLXDoa6tECpm4Wj
	9f6WztG6xmdfjiSn2ib9LZRE/g9Swa/RW5mIpv3SdDzCeNWtCnq/AxbPdrgKiD+7
	iGYUM3Ggl2wXNGUZyfV9U3J7UzpKoCtBho2myap9sI+XO46VlfL7zeu2s/Es3E08
	r+k2flcFXryRY8mQUxZS6w==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11022138.outbound.protection.outlook.com [40.93.195.138])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jbq7w0bpd-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 09:56:19 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jbhe1A7P35ML6NaSHxU5KkaoHDz+V6MO6WmIlrQNlVLJz+A0Ab2zE+Rqs65cHa3ToogLJWWaXa/XMhR3/zZrY2upkVVxDYaDWPs3geNCiRtpODwG9IiC7Hd4K6Dhyz824+W9VWCyMe7JAReYaegNto980zwKMtxDVgydeFfRbZp9BOQVMs1bEJrb2hlmgO2uquveLlWfB4+q9vCPTNLVsDuu8N0LLdxHnZdcLhPkAaJHI6eeP7KkqjV36hZc+xoWKvjy/QJOpOyeiSjHf950SAdKArftpKGjtyAnIMumHQHl/7bRIRp+PYPOswwwSpHmwKyLPlJKQnv6NxCs7kNaCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c8kZa7vAY8VueUnmlO1ElD7qgF+nQxhuz+Y1l+6SCOc=;
 b=ALRYv9P1JpPK0cOZtXThkXEP++Qy+pPvA8ujmrKsb6MtTAJkjzysO50Ii8smSNaRFsmFw4QyVDu/7voNfD1ccpIX4bQ+VPiNIPXEuy0kcoGV50Det8nCc54/D7Pd3VonnNgDlN5nNs15O9jyEQvoLj1xmvjXJSYN/rN26GcbtIvVWJCzZNJeTJFsNz47K3oBfwaMvgFqeKuLIYSAB+0F+3FoaHwnomvrSu3XoYTinXdqBwytfmfFFEu70ZFlV/e35b4TFjW00zGyJv4c6RquRX2rUKAJbVLCPtXz9KaoNvx4tpNEBoARHGHVRB557Graa/Nsj/GTLTndu+yPyjhOFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by CYXPR11MB8755.namprd11.prod.outlook.com
 (2603:10b6:930:e3::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 09:56:14 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 09:56:14 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: Sundeep.kokkonda@Windriver.com
Subject: [wrynose][PATCH 2/2] gcc: Fix for CVE-2026-115455
Date: Fri,  4 Dec 2026 01:55:24 -0800
Message-Id: <20261204095524.1907176-2-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.39.4
In-Reply-To: <20261204095524.1907176-1-Harish.Sadineni@windriver.com>
References: <20261204095524.1907176-1-Harish.Sadineni@windriver.com>
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0072.namprd03.prod.outlook.com
 (2603:10b6:a03:331::17) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|CYXPR11MB8755:EE_
X-MS-Office365-Filtering-Correlation-Id: ebcc7a16-8866-45de-cfbc-08df51ecd59b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|52116014|11063799006|6133799003|261009221227099003|261009223027099003|22082099003|18002099003|260925021911599003|260925021311599003|261026140227099003|260925022911599003|56012099006|261021123027099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261102124527099003|261022075727099003|261026121527099003|10067099003|38350700014;
X-Microsoft-Antispam-Message-Info: SdxoeCaCncghLq2fFZ5rvjWT/B0U33Sb6yEccnlmzO9FcpoV18ITZthP/hj7+9R2Q8PKOSrmfCC0Fx998GnvU54HkLqVSQBfjNO+nSfA2uQclrhUvQa4BXS1mlt55OxVstGXM70nEBbQRppwdhKs66nC4qoQru8FMkHD0LqXSM81+1qgg691BMeIVv77/jvbhY9qtFab/WeEqS8JlQEWZ94LtBa9a7xZ2VBbzvtPrV+x2mO/ur/3oqX/OsQKd18I9JGv+atk+Fiqzx/+CVNDUc8R2g6JBrjxoA35Z0tgR3hkOdGCxmC+Na3BynbC9lPSyDGMuqDgykE2r16DxXnwf+sTHz02Rs48JFvLx2QC9NSPJyHbOJQUaUeKbhC33v/PomFihSSSEKm9jwfmxQ1FeIDjQsCt83Km+UsNUkeuBovQkuSIyXifuctRG8/FmNc7Bmi+S43hnt62HwNX66UxpTLWYzvs3JGrBgnUsSAJ8oSfkvgSJZ6v2MZi5zy3whsAftio286uVcLqXF6nHyJN2SzMu1yBJvNXmXDoT6NE6wbBzYdbioGjFYX6Mz+QiFvTAHBmqBbCMQ1aU6JD1sBndFwpuSQeAKz71TV6w15D9ggsw6LGpV6KxPzy0YAlRSUwApCCNqb/1p7TjoxmPu3Zfv/njkVmzhA2gBBKF9l/o7TXS3BAFBeJXYJ66lKdwpVfrvRKgPCnNU5ps1ef0D2FEvkSmz4X99Zyk5sH2bTiwKQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(52116014)(11063799006)(6133799003)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(261026140227099003)(260925022911599003)(56012099006)(261021123027099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261102124527099003)(261022075727099003)(261026121527099003)(10067099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1WtblBEEErLwUzcZ3JJkbHHyajUJf+kzQ3hZkBZrKeF+0q00m8PExWJLlQjT?=
 =?us-ascii?Q?YJoYZrg8bJ7POE/pP8Ec72Ww12ph+qiMJt8qJUffgCY98nbkBn/jKZ0ZrjBd?=
 =?us-ascii?Q?aMAVe2sO1kbexWPIe1H/wP6lEYLj1JROpqZ6l7d/D6SuXRGtUzihtU7JHtB8?=
 =?us-ascii?Q?rNHQGJ/ONrC1kFRAbgwx67lMQuoaAXMvp0HYFe8Lv1dbB2moHNkXd8lz2Pw0?=
 =?us-ascii?Q?bCwkoFQQlinXuibFl7nU6NYCXZHPI6ldBPn5QD5NGFec3FYPWqx45hLUhHkI?=
 =?us-ascii?Q?wg5Ha1Y2uipK/VgM8CoqBpUGsd/d26nicHEOCyZHDpgcDzyxiSdCYQ5tcwcs?=
 =?us-ascii?Q?EsZV4ejMnZR0C2EBSt9e19Wrq9/bxwPhcYzdtMGeDRMXOCBCVCYowyna6LDq?=
 =?us-ascii?Q?sRHE6rtVMJxs90DY8hixU61pvEPqnsNrGClUUU3y5dW4wid+4QmFN1SZrz18?=
 =?us-ascii?Q?4vf9CjlN+KJN9fQSo6ai6y/GITamxqO7K7Af3SRFkq4cmBZNPX5CryiJ6+0/?=
 =?us-ascii?Q?Ts0kr1lS7hzjgZC8rK0988pkG+dWKJREdqQCekkmzHqqMGkw3HlbHKbejgrM?=
 =?us-ascii?Q?I5x3ef7SAF/K2eknaIeXIQe8R+RXSE1MiecsCtkrLkcFBJcns+zDB9BL9qvY?=
 =?us-ascii?Q?zXJKVKDe++I7yqHKaDZbLnLnDL7q7zK+jDy4IrldapdncylHuRJqvsubG9s7?=
 =?us-ascii?Q?T+mUrRoejuYpaZ4g70aKeW68DDy7/U4grMnlY/GNMTHathkPgTgMIYxj9uZG?=
 =?us-ascii?Q?lxsGS5IqitLHwCuCILX7xsf2bD09nc4c2t9jYXzJmIRAf7APLY9Tz9d8+B6D?=
 =?us-ascii?Q?RZCCPvCzpKPlZyYu3iWQn3Mg1Vw7UvMC1S+pZcJnS0ZouCupMChWYWlVeSp3?=
 =?us-ascii?Q?hDwzydn8l/Bi5CRUdLsf9pExAttxmzKpmIMBA8sD1QCI9dz4EENsrENDjuPu?=
 =?us-ascii?Q?H7W1JYEXZvK7+QWGaY87ZzSRzeNB/zI7Lg149rotOOBYxX+objNilVw7kP0v?=
 =?us-ascii?Q?spQMPZ1Iw77xF7aOf1WaVhnjDArWo9vMTb+0x4mPOz8cT5ERA/kBEujPuWfg?=
 =?us-ascii?Q?YZjzehzT6hihlfo0/4Gh9W5Ulue4aPEq4oQrngAKD3k6pRnG6u3hzi+8p3hb?=
 =?us-ascii?Q?ZN0aks7uA+lmOxPNpnCG5+cnrftF/A3SWSuU9IgBwymxHvJ8yGktQ40WIZ5C?=
 =?us-ascii?Q?eaGuCDtjPqqS/q69B5VgfCg8YCn27ZOD1qbOy5/n4TKEQqpPTNOwoP1h0cYb?=
 =?us-ascii?Q?v3tGgtJXeEf54S5zvOVm/8Ye+O7bCtPw2oF1giJxZNt5U0pc/IqBcG+L/smZ?=
 =?us-ascii?Q?BaSOWN5/Em1Gdi3AnUFW8G7b9oeezkP7nsVEYF8z+42cvbElsBo0A1Kk4lan?=
 =?us-ascii?Q?S06fQFFVpbpmyH6YWtl2p1d269xU8p0+jlPF+mEoxq8v/5EtkJbtSW7mRqzA?=
 =?us-ascii?Q?TB0QMNt5qhL0OoaO5/cxPwXEbjHkFEhb5IpTaWRtlm0w0c8S6J21EDx84jDG?=
 =?us-ascii?Q?pYE6H62ay52XZwutGvWyiDaS0srg7Xz5xXtc1iDIG4OI944rxx230obxe5/1?=
 =?us-ascii?Q?gL/YdT7dLfQFz6fV3jYKKpAtDStPKvxinxarDyKl0XAVHkjElee/P5wUCLS5?=
 =?us-ascii?Q?mqiS1IlZDx67knHHDneY95IJPNiZ1/2CgZUSH8JtCcqWjHSX3xYUXys4dnRd?=
 =?us-ascii?Q?RsWMXwpJV6LeiD4ZREgY9CwBCNW/1fbx2KtY0PCOW7b9FSOZ+UOOU5Djgd/o?=
 =?us-ascii?Q?M1Hjl6dMAQK+B6FDC36/xBJC4WecAU0=3D?=
X-Exchange-RoutingPolicyChecked: V70GRfwMV7n8RlRvRZHt9K7yJkWDu0TVlOJCAq4hwdmI0grtEVG7SCRreS4KFapbhXkEhojtSK6KzDObUxfvc84tjLm7ZfulL6TVniFJvIi9sRIBjAE+hKFXSeON7YmNsnCHc78SAXL6IDkBQbAQzUTA8rinqu9nRObsQBR3JQfDiZHs9QY5bEvbznirpda2WiFRaYC7iKCxdvizU6mpbZTXgEQtL6LJbosEjs1Xs+E1fNueEp8yAe2RlHg1OXRFfYBqtNz3bzfRmyKxlYmJbsXU5dHVuld+rPXDAiqVw6jjOrfYocAMaCdoySvIknPcjEdZLMF1JBuLu25Fy/o8gQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ebcc7a16-8866-45de-cfbc-08df51ecd59b
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:56:14.8477
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cpgwbikCAgFzY9WakF+RPfNLOGrjqg+1mN1QY20dnA9XmqerqFJgf9JN6XuT9xBAyjNdsUrUZ9avlvPhlQXh1LsV0pakOD13DLT07E1a7oA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR11MB8755
X-Proofpoint-ORIG-GUID: EAOIDeIbbDX-Ktuo_9pnxsT05R6KriVk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzOSBTYWx0ZWRfXzB8t6iAVzahW
 +jayKMDezO12IZrhhzycBZ6RXfxu+8PPIzsDDjDm58zETqkHx9D3mN/Cj4S9YW9quMNau1eWMwm
 dL5za57XVKttNryToQGUlbzD4q1mo8EoLSiRNUnSBnIast9jZQq8folcGxBW2IlZ684StuRombB
 qHiCPB/VE7qU+eJZtE87yPhagnCA1iYCT7uk64FXESKqPS9ppe57i4vrZbd1U5DdNRIaRKHL42g
 hWQq4PBbkIDV3saYGPDz1MqKsHyUCa5ETMP/sQf4wWhnE8YBzAgSHerppE+zX7ck+aI/s+HhCXD
 w07zzYzNw9z6upjcvCI0qFjJpZuh+9nodYsRK2owFvYKOf9WLdVrTUlg6xFPbBj2+O4FiMFXQYL
 RYv72vwUwOjXYQxcgM5U69ESZY+J9l4uq6LsmcNIbzFoXvZGkn7tPX4FVtU9ZgTUFJ7rQ8NrrAn
 kyx/KwsaguF2arDD2lg==
X-Authority-Analysis: v=2.4 cv=C618WgP+ c=1 sm=1 tr=0 ts=6b128e43 cx=c_pps
 a=ZVJWEtTsqHd5Y1/ROadkLg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=klDOsUkWDRETUCZYPvoE:22 a=PYnjg3YJAAAA:8
 a=mDV3o1hIAAAA:8 a=t7CeM3EgAAAA:8 a=20KFwNOVAAAA:8 a=YjGzch1LcDp_m-q_AmMA:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzOSBTYWx0ZWRfX2ba0bj7UKlLx
 QRPFRMKn5yH7e3/6MQNNNwMSkDNfaXfwEuIVu6f/2fhcRJW8Be08a/v5uFs7hq/klsx61xp2DF5
 uXiaE/fJBeN3lK56TkBE/k8mG8nLoPOiOX6V9BphGJC90pzBV2AA
X-Proofpoint-GUID: EAOIDeIbbDX-Ktuo_9pnxsT05R6KriVk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 phishscore=0 clxscore=1015 adultscore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040039
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 09:56:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251949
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
 meta/recipes-devtools/gcc/gcc-15.3.inc        |   1 +
 .../gcc/gcc/0031-CVE-2026-115455.patch        | 140 ++++++++++++++++++
 2 files changed, 141 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0031-CVE-2026-115455.patch

diff --git a/meta/recipes-devtools/gcc/gcc-15.3.inc b/meta/recipes-devtools/gcc/gcc-15.3.inc
index b87b4ce9f4..8898a4a207 100644
--- a/meta/recipes-devtools/gcc/gcc-15.3.inc
+++ b/meta/recipes-devtools/gcc/gcc-15.3.inc
@@ -77,6 +77,7 @@ SRC_URI = "${BASEURI} \
            file://0001-mapper-localhost-might-not-be-known.patch \
 	   file://0029-CVE-2026-102010.patch \
 	   file://0030-CVE-2026-114691.patch \
+	   file://0031-CVE-2026-115455.patch \
 "
 
 UNPACKDIR = "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
diff --git a/meta/recipes-devtools/gcc/gcc/0031-CVE-2026-115455.patch b/meta/recipes-devtools/gcc/gcc/0031-CVE-2026-115455.patch
new file mode 100644
index 0000000000..91ad4bd216
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0031-CVE-2026-115455.patch
@@ -0,0 +1,140 @@
+From 2ffbcde8634f69ae6086e2677bd90ecbad687f9f Mon Sep 17 00:00:00 2001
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
+
+CVE: CVE-2026-115455
+Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/patch/?id=2ffbcde8634f69ae6086e2677bd90ecbad687f9f]
+
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+(cherry picked from commit 5d419c69ce2e6b86d7da75f18736904885674219)
+---
+ libstdc++-v3/include/std/bitset                    | 25 +++++++-------
+ libstdc++-v3/testsuite/20_util/bitset/io/input.cc  |  2 ++
+ .../testsuite/20_util/bitset/io/wchar_t.cc         | 39 ++++++++++++++++++++++
+ 3 files changed, 54 insertions(+), 12 deletions(-)
+ create mode 100644 libstdc++-v3/testsuite/20_util/bitset/io/wchar_t.cc
+
+diff --git a/libstdc++-v3/include/std/bitset b/libstdc++-v3/include/std/bitset
+index c07117ae8d82..f9ec96fbb5dd 100644
+--- a/libstdc++-v3/include/std/bitset
++++ b/libstdc++-v3/include/std/bitset
+@@ -1605,26 +1605,27 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+       typedef std::basic_istream<_CharT, _Traits>  __istream_type;
+       typedef typename __istream_type::ios_base    __ios_base;
+ 
++      static const bool __use_local = _Nb * sizeof(_CharT) <= 256;
++
+       struct _Buffer
+       {
+-	static _GLIBCXX_CONSTEXPR bool _S_use_alloca() { return _Nb <= 256; }
+-
+-	explicit _Buffer(_CharT* __p) : _M_ptr(__p) { }
++	_Buffer() : _M_ptr(_M_local)
++	{
++	  if _GLIBCXX17_CONSTEXPR (!__use_local)
++	    _M_ptr = new _CharT[_Nb];
++	}
+ 
+ 	~_Buffer()
+ 	{
+-	  if _GLIBCXX17_CONSTEXPR (!_S_use_alloca())
++	  if _GLIBCXX17_CONSTEXPR (!__use_local)
+ 	    delete[] _M_ptr;
+ 	}
+ 
+-	_CharT* const _M_ptr;
+-      };
+-      _CharT* __ptr;
+-      if _GLIBCXX17_CONSTEXPR (_Buffer::_S_use_alloca())
+-	__ptr = (_CharT*)__builtin_alloca(_Nb);
+-      else
+-	__ptr = new _CharT[_Nb];
+-      const _Buffer __buf(__ptr);
++	_CharT* _M_ptr;
++	_CharT _M_local[__use_local && _Nb != 0 ? _Nb : 1];
++      } __buf;
++
++      _CharT* __ptr = __buf._M_ptr;
+ 
+       // _GLIBCXX_RESOLVE_LIB_DEFECTS
+       // 303. Bitset input operator underspecified
+diff --git a/libstdc++-v3/testsuite/20_util/bitset/io/input.cc b/libstdc++-v3/testsuite/20_util/bitset/io/input.cc
+index ab7cc36fc833..6bd658f7e911 100644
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
2.39.4

