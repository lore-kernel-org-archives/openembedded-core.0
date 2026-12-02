Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.39063.1796226498040195757
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 07:48:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=kbyhSZDS;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=67964773fa=saisireesha.t@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ERbHf1279677
	for <openembedded-core@lists.openembedded.org>; Wed, 2 Dec 2026 07:48:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=GhJRadm/V
	8e/ImEvQ6YaijLgRL7jiv/1ITwgnoiR3WQ=; b=kbyhSZDScsXQqZjMumXvTQMN5
	Ae7AEs+6NrDMct/bMgFLH96PJONqBFIc30AjTa4W+HNAelC+Hf580c9JDIlhk6b+
	xr050T6R8iLdtv0O9418D3/xeDPE2mk55Ro2c4rVQGE4FcBsxuuSV00C+s1pV05F
	ZehX5PQo4JUoYsb6S+Jz3MJoKb4SZJ/Wn5G/Tp5waD1t1kNVziPiPpTOzWv4eCcA
	bu8lNt3+ATdNNqhQaqKZ17u/gB2Jeb+OmukmK6Ocb9cQHhZ/BJz7WqDjJaoU+PLa
	Y4CLONqIpqxfdNqiQzJ9aw7s5OhRGorjTf9lveVr8qvEKmqWu2MKO0iMnLECw==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11022082.outbound.protection.outlook.com [40.107.209.82])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7ybhxyay-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 07:48:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KqO6hVbHjh2DSgQ81tA43QsyqMxq5Qdg1huBNcHlc0bk1pp3E3JFAsP545tVIh4GzNKIfc1nImgCb+tgoaKZQNQ+cYydKhTAm6gd8VyRVOAi+/Jmkj6DPMzlcx3HR67y0jDPJ9+xTJGqp6zFXBv2+zkexE8Ur0LDDKP6CgmvOC45xYJAz3chh4eo1hwYcdgPdp6jhQu9ZDE2K2YcWSIoQC5mBfTjm+4TT6jtrH4Xz9vD2UivvjI/511wzaw4pK7pwexraUYNahbABNZK4atVmiCBwG8e9qpYHXLC5TpHLutER9MLmA+X/rXcDoswqPinQ/TsIpxloVZpkkzxz/EJoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GhJRadm/V8e/ImEvQ6YaijLgRL7jiv/1ITwgnoiR3WQ=;
 b=UjEUwbOUbBUpukODDPeX2pDzR2oTT2y7JuWZ00Tn8zjoLgwxpQLtW2/WJJFRkE7ne71sVTW0YzqzaUwODtxA29izgpaYmI9RtFYwHqSHYIWUocFtISL2Ivup0OY+SksPTW4GZbF+9SdKlb6cs/cEILvqJ+VnhX6X/1wcksmPHZkC5wbFYK/WpQ+yO6RfnLCmRWIhMJODRwSNn63eISHkGAwaxcbw6tYIsvWZjTZAt9n2/4ymU6R3LXy5UJnsL5gTgEUEpdUPyEbDJ/+AT2J+Jb2l8VI4nO5cPJvmaYlLskgEBYGXdbLpUfyIY9wR8XIPP+R0rtcKsP9sA3d204NOSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA7PR11MB9594.namprd11.prod.outlook.com (2603:10b6:806:4cf::24)
 by CHBPR11MB722452.namprd11.prod.outlook.com (2603:10b6:610:408::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 15:48:13 +0000
Received: from SA7PR11MB9594.namprd11.prod.outlook.com
 ([fe80::8471:23b1:c4ab:7102]) by SA7PR11MB9594.namprd11.prod.outlook.com
 ([fe80::8471:23b1:c4ab:7102%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:48:13 +0000
From: Sai Sireesha T <saisireesha.t@windriver.com>
To: openembedded-core@lists.openembedded.org
Cc: sumanth.gavini@windriver.com
Subject: [PATCH] libsolv: fix CVE-2026-48864
Date: Wed,  2 Dec 2026 09:47:57 -0600
Message-ID: <20261202154757.19871-1-saisireesha.t@windriver.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BN9PR03CA0462.namprd03.prod.outlook.com
 (2603:10b6:408:139::17) To SA7PR11MB9594.namprd11.prod.outlook.com
 (2603:10b6:806:4cf::24)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA7PR11MB9594:EE_|CHBPR11MB722452:EE_
X-MS-Office365-Filtering-Correlation-Id: 27410b02-f030-4c65-1b09-08df508bac7b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|10070799003|52116014|376014|18002099003|10067099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261102123227099003|261028144727099003|261021121427099003|261022105027099003|261021123027099003|261026121527099003|261026140227099003|261009223027099003|11063799006|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: wDQ07+5SNT4BgYW0PevAWkbqErqBlIeLqAd7Slb6RlMS6hu61PcZYKbXGtFB6r7fDesgorjmoKH0REXPwQuzhbiZaqgpp6MZLYt+WuhZdJTtWeM5KUDHILC9bRurSeW+z+uq6oTzGElfpJ3mzjzMw+4qFVrBN9zUdrtDmC0Q9hgpLEfWN37bMTXNA/e6P9sBA7pr5Q7LcV8gawWwOY/9IYjIf2v4fDTKS4Q99IxDq9107CRR6cAr8OQfcj14CD2MPcQK3NAGNd90z/3bJBwjxLXe3HwtcuaCTJOgZNtaeo/vYy6sgBLG1K2F/5U92sr7EG2lq3TJWV+t3FFMcXTb5wHtZIRs82nDngPJ6kF8jebFYKHhNIcEhCYBi+RXl5oWtK6lbwvx9mI5lPyyNol1sYvSS4hoU9iSJ2GUkgwMo0DCkYo7fQDjSAmt4fS9QdUeh3p6GVZCWpjfRTBwKIRVHWfJXStrQkQGsSARME+GVwZdkaUf4yY2LuWzfNgaQDuOdD9siygigpME4rxe4AAqnIhrJytkWEePQlswS6NS8ISd6XT4CGWP9Wxb0QtFPF58hPZUAnkqeeT22rel/Zvl1SMCYrdkBDpvcWxQmVEdp8XR8APthWl1X3WzkiH0v9sB
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA7PR11MB9594.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(52116014)(376014)(18002099003)(10067099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?VL9wCJn71tRoHtrB0GZ77XiP54s8uYoSeTxIQIMmgh9VzmHKxKbCjiWVWnjf?=
 =?us-ascii?Q?gcLhs/Vd0x2upnNGBFxTOSQrDyg4Oqe2Ku9WtHR4XDbI1Af0pqbgV8KhUxDs?=
 =?us-ascii?Q?nToEP2hcIQDyGk1cNiI2qPX3S4Y2OCsSLr5LyOrz3M25gXngTfZdXmUDS5LG?=
 =?us-ascii?Q?j0arclCyq9sL+W7We4kEMrsGeyME46wRQwJl98QP+Y6I+53pbmNzvL9MmDtK?=
 =?us-ascii?Q?+/CY24QHzwmGcTUduNxA827OoJxI/jqszIU6xaesvAnuS/I+k3Vm2bGoFxu8?=
 =?us-ascii?Q?lK1+hi0mBvKdO0VVGLUSbEp5H66bSp0FpN9wFk9WTPgToLnMcu7UFD4PIEbq?=
 =?us-ascii?Q?JwAh9e9JtJ4DqonuzaVH17UlbmKl0YDwCxdAtqrdMxm/letoIjq9RtA/0MPT?=
 =?us-ascii?Q?bEjoL7x0V6owfMtfsBjfkcIej5lL5ZZ17ODjNyfgMN+fqNmv+f65UnIBYG4T?=
 =?us-ascii?Q?wyC0jQuT3lwkQrg9LXBrVCkd9rnS8MHsP0agVFkMK+3xnpwesTbXgZyibUvn?=
 =?us-ascii?Q?JVGrJXvF4ELHB23RKwq/6Y9x0nyXKEjbwNmRXGyyjZvFpicmTAkzEBkzWcVo?=
 =?us-ascii?Q?+hS3F/wbB+A6n3j2S21ptqq4E1efqB9QFaJFfBLiM62XgJUUCcxBGd3DacZ1?=
 =?us-ascii?Q?VmeLsXqnw9kvb0Si3ky1AuQLrJhwqWbX7FYUfxQDjD0reyEfcFNW3AupiLE+?=
 =?us-ascii?Q?UXtwckd7u7dZ7NoIDqT8kduW41KIwVFrm4GwiE0I5D08xdsGqTW2GBrgIG0z?=
 =?us-ascii?Q?Ojw7wG2bED2CSXwfc9lfkh58DdGSIjWSnWr05xgXbA7brmhFSDu5T5Beile3?=
 =?us-ascii?Q?2WHs86ex8npzJ0NwL5ACNbO+bjv3Gn/ONrXY6GlR8NsZJHJ1aotjuyPbxod4?=
 =?us-ascii?Q?EU4z9IU2+OwtiSNQONJH4a3CCvRSdOwPM3YTPTmT7PPC5wU6egEKSUIvEmhF?=
 =?us-ascii?Q?Dz4kQHsbu3B2VOPBspkaUJfQmmz/ce654PfVeFCBMpuEh9SwOFR7tUkx6JPK?=
 =?us-ascii?Q?YrbStBuwrg4BJHm8f3J40jadNPbnKY+g9+aDGOMwZTUuU21rMIYogbKNElbX?=
 =?us-ascii?Q?RSkqX34spC2ynYXHrVhBVMElyjVhN5eq3Ouab8GA+Dup4AK/ewpvklDx9Zpc?=
 =?us-ascii?Q?bEa/uaxnxZra5vcGH97MC+uwUU5UIyJbomD0dKXdAE9p9EoRkIoqMHl2S9Eh?=
 =?us-ascii?Q?1gFhT7hBCLJ02xyQkv669gEcE+A/YvVZ4CNk99M9R2MdRFTpJLTVVcjf8CCx?=
 =?us-ascii?Q?V2FWnzDDPLtZwqmSI22Z+H3ZNatUG7hy0rDl4ZRvQa9sYxYLNo4E0BN2iWZz?=
 =?us-ascii?Q?7EAmUOZRbK411gOkE5LRoSSnMxTQ5tza6T3hVM/oGJBU9GBjdXerf0yqaG7Y?=
 =?us-ascii?Q?t3LzhtEhKU5BQTnDBG8nz6MZKLyGBXclzb4Lbct3qV0VOinABo5B4QXxQR9O?=
 =?us-ascii?Q?kUW29YOMWiKERpGSqxC9ZJqixzebDmt9SwFmge9z7hDGraxCexEJYTTCOsNH?=
 =?us-ascii?Q?SC+Sq+yLVdt+SImlpY7ZWAtAmLUvtt31oHOCWg9DKXMQIPCsgglS12UWf9Fx?=
 =?us-ascii?Q?aEkuEb5UkDpXeoVkjrodWwReHOthskoSW/N7UdrqAIFZNfFxrqZPntS06foa?=
 =?us-ascii?Q?azkrDdwULdxoOSQLzAf5aJ1kp7+4YWacX+TFUqltBz6UW4JSflUhaXX7bpIA?=
 =?us-ascii?Q?Zbfjrkvp+juiiv2kqdnBrFXRirtBfP/M55y8VQDcPPCoawigVOvlcv7DKXcV?=
 =?us-ascii?Q?4rYttMXtbnABHEvIACdxvwLhEP5RJbqjXYjAMbloaV8OfVxGNWrr3jWAlPRo?=
X-MS-Exchange-AntiSpam-MessageData-1: 6XPv4q2GvmICwRczipz8GKQ0Fe2eHwhi/s4=
X-Exchange-RoutingPolicyChecked: bgVwFhlflm6F5rSdZXLj5amzEowXnLcKxoncEbyuTFSmY7TFnPDUIchMIDa9C/hTgeK3ci8+sMFAcsQPM98S0eaxgUoMjIHSH34vt4SHpzhACYIpv9J3CxtQ+Y5OTVz2ySQKJGCDXDsleMqiJp4MkCDnDZlU8YPxvie+WZQgcPC4S6+AOTLxZ5Y8K/YAeyeOXS2Oq06slF54SWde8s+eikShwFHt+uzjYWx2LMlXERH9Tlp/ILryAkgJT14MgX1aSYWvimhhWuVRMjgC5KoQByO3Q++zZhe6hzwLyMPa2kxI63bcdIb5paycYbMnuFAvqTg6GJo5uW1c5HhyYioj8A==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 27410b02-f030-4c65-1b09-08df508bac7b
X-MS-Exchange-CrossTenant-AuthSource: SA7PR11MB9594.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:48:13.5552
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ahBs74UaA9VvdWxwimjaLpuwHaX8AHZBkFPGiLZ8jo3eETMrzRw/9lDUli6yt8Oisknji2FAASs7IdZdn82pezKANOXmQQkSsDAoGYhtyZw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR11MB722452
X-Authority-Analysis: v=2.4 cv=TbEDJhQh c=1 sm=1 tr=0 ts=6b103dc1 cx=c_pps
 a=yElQ4muSOuhJtI3odKz4wQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=NEAV23lmAAAA:8
 a=20KFwNOVAAAA:8 a=t7CeM3EgAAAA:8 a=Bj39mH94fF-Qohj8_toA:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: hC6EOF0Wr643N-QzG0AgpHT7XTZ2Wyzu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MiBTYWx0ZWRfX5wmvltbag1S0
 oAxSsM7/U9JzDB1qBCB+8DLcRvwJRxGHxOwroL5q4adIVaFT6kagutVwBJ+ooCawGREIbvZj2Nb
 8qucKbEs87SCZ3Qi0ErUZxPM7qoh9QrmNwetuvT0fuxhVsJYPospm3iHTLSTlQUxXJbtHAM3/S5
 RHHKzRKkuYh+JWoOrLuaKdmExNW0ist+P8nQub3euARhtySw496MoPlJ961paM//vM7sYGw66EZ
 06p0setGH2yrG87LfX5QpqSB/EMUVFjPge/tuWejXh6Y51F645OU51MblKYjEb7wIaiwYLb6E8M
 KTINNGGmUlwZI9ro3njub02nM+AxQ3dmXIso68jVglVt8rwNOGSOE5keRA0cWCAlr1ZbTPq2nGU
 C8nXu1ca8p8FNkanEr1Wh6LPyxfPhQHjI/1ciSbwBDgqjJN/sg+M6KlZYnHgDcNMv9mpwYToYIW
 JEHYRymnbs6kRB55b9w==
X-Proofpoint-GUID: hC6EOF0Wr643N-QzG0AgpHT7XTZ2Wyzu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MiBTYWx0ZWRfX4Ob8iEZGDg+4
 RX9IVTTqIPgfAr0porckdPvwZmDLsURmxfTHKDYWIVzLdxntz6AV1CnAsL2UQ7aW57Z4YQIuRfO
 s5ET38dficIWOZhHJPxsIVCKILQ9kJQCH/FrikXgdT1OTX8MqKcO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 adultscore=0
 suspectscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020062
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 15:48:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251842
Content-Type: text/plain; charset="utf-8"

Backport upstream PR #622 (6ba8fbf), which replaces unchecked_decompress_buf()
with repopagestore_decompress_page() when loading solv pages, so decompressed
page data is validated before it is written to the output buffer.

Upstream libsolv closed this PR, saying the solv parser is not designed for
untrusted input. Red Hat ships the same commit as a fix for CVE-2026-48864
(RHEL-178270, RHSA-2026:48815).

[1] https://github.com/openSUSE/libsolv/pull/622
[2] https://bugzilla.redhat.com/show_bug.cgi?id=2460425

Signed-off-by: Sai Sireesha T <saisireesha.t@windriver.com>
---
 .../libsolv/libsolv/CVE-2026-48864.patch      | 63 +++++++++++++++++++
 .../libsolv/libsolv_0.7.41.bb                 |  1 +
 2 files changed, 64 insertions(+)
 create mode 100644 meta/recipes-extended/libsolv/libsolv/CVE-2026-48864.patch

diff --git a/meta/recipes-extended/libsolv/libsolv/CVE-2026-48864.patch b/meta/recipes-extended/libsolv/libsolv/CVE-2026-48864.patch
new file mode 100644
index 0000000000..8a778bf9af
--- /dev/null
+++ b/meta/recipes-extended/libsolv/libsolv/CVE-2026-48864.patch
@@ -0,0 +1,63 @@
+From 6ba8fbf6603a7fcfdb1744df52d6f0c291f7b29f Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Petr=20P=C3=ADsa=C5=99?= <ppisar@redhat.com>
+Date: Tue, 5 May 2026 10:52:20 +0200
+Subject: [PATCH] Fix a buffer overflow when decompressing solv pages
+
+repopagestore_load_page_range() and
+repopagestore_read_or_setup_pages() functions called
+unchecked_decompress_buf() on compressed data which were just loaded
+from a solv file without validating them with check_decompress_buf().
+
+If the solv file was maliously crafted to decompress beyond
+REPOPAGE_BLOBSIZE-byte-sized stack-allocated buffer (e.g. 100lllll
+byte with high lllll counter at the end of the buffer), or
+a backreference was pointing out of the output buffer (e.g.
+a reference at the beginning of the buffer with high offset pointing
+before a start of the buffer), unchecked_decompress_buf() would read
+or write out of the output buffer, causing a buffer overflow.
+
+Trival fix would be calling check_decompress_buf() before
+unchecked_decompress_buf() as repopagestore_decompress_page() already
+does.
+
+Instead, this patch uses repopagestore_decompress_page() to do the
+check and decompression in a single step.
+
+Acknowledgement: Aisle Research
+
+CVE-2026-48864
+https://bugzilla.redhat.com/show_bug.cgi?id=2460425
+
+CVE: CVE-2026-48864
+Upstream-Status: Denied [https://github.com/openSUSE/libsolv/pull/622]
+Signed-off-by: SaiSireesha T <saisireesha.t@windriver.com>
+---
+ src/repopage.c | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/src/repopage.c b/src/repopage.c
+index a9a1c074b..0967979b8 100644
+--- a/src/repopage.c
++++ b/src/repopage.c
+@@ -779,8 +779,8 @@ repopagestore_load_page_range(Repopagestore *store, unsigned int pstart, unsigne
+ 	  if (compressed)
+ 	    {
+ 	      unsigned int out_len;
+-	      out_len = unchecked_decompress_buf(buf, in_len, dest, REPOPAGE_BLOBSIZE);
+-	      if (out_len != REPOPAGE_BLOBSIZE && pnum < store->num_pages - 1)
++	      out_len = repopagestore_decompress_page(buf, in_len, dest, REPOPAGE_BLOBSIZE);
++	      if (out_len == 0 || (out_len != REPOPAGE_BLOBSIZE && pnum < store->num_pages - 1))
+ 	        {
+ #ifdef DEBUG_PAGING
+ 	          fprintf(stderr, "can't decompress\n");
+@@ -947,8 +947,8 @@ repopagestore_read_or_setup_pages(Repopagestore *store, FILE *fp, unsigned int p
+ 	    }
+ 	  if (compressed)
+ 	    {
+-	      out_len = unchecked_decompress_buf(buf, in_len, dest, REPOPAGE_BLOBSIZE);
+-	      if (out_len != REPOPAGE_BLOBSIZE && i < npages - 1)
++	      out_len = repopagestore_decompress_page(buf, in_len, dest, REPOPAGE_BLOBSIZE);
++	      if (out_len == 0 || (out_len != REPOPAGE_BLOBSIZE && i < npages - 1))
+ 	        {
+ 		  return SOLV_ERROR_CORRUPT;
+ 	        }
diff --git a/meta/recipes-extended/libsolv/libsolv_0.7.41.bb b/meta/recipes-extended/libsolv/libsolv_0.7.41.bb
index bc866725ec..6698b66b62 100644
--- a/meta/recipes-extended/libsolv/libsolv_0.7.41.bb
+++ b/meta/recipes-extended/libsolv/libsolv_0.7.41.bb
@@ -9,6 +9,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.BSD;md5=62272bd11c97396d4aaf1c41bc11f7d8"
 DEPENDS = "expat zlib zstd"
 
 SRC_URI = "git://github.com/openSUSE/libsolv.git;branch=master;protocol=https;tag=${PV} \
+           file://CVE-2026-48864.patch \
            file://run-ptest \
 "
 
-- 
2.43.0

