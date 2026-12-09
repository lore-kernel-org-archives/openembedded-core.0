Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9990.1796823618063443583
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 05:40:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=apOWG24F;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68033d2592=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AST4u1859912
	for <openembedded-core@lists.openembedded.org>; Wed, 9 Dec 2026 05:40:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=ditEhERJUhgHdVVHYDyQikd/oJ8/BjkQKVOkuJnf6S8=; b=
	apOWG24F8ttpw9lI5TceOlDjN2kFrk2mzi1K/IXZ+W+M5Jr/yEwgqEPz/XEjGIGl
	kRQXCZ8H7b1ye/WZtyVc1wL/3oTGqSjDxuQjmj/HLo206YjwfBXmxTfnbG8wLwmK
	5Ld4c9tot3mTnrosGOP5F1u8j+f6stBGP+h40TeF5p2vkZ7apP0PAJQuM/aSjkgB
	K1XqE3/mee8aJlN/hVZSpWZxPynTvvI873JI/gF6iVTJJx+n888dCPYHog/sQOQ8
	3/Idw6uqxh5/QeBvrNZBNKhm37LmTCOzKECJADgU0yB9Yn97sf9jI5tCXfAHaqRn
	mASBmDlWHOEgUbjQ7wEG/w==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11020079.outbound.protection.outlook.com [52.101.193.79])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jck0j6df2-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:40:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LCfWjSACKCcQtpfnwElkmd0EseIYoJwXowR/+H+sLRju6rWqPNHR3XkaBiWGC5clpWma6NXgopOcLvoAbSO1wOHRJQbeZGu9I3jIFTH4kkcWha9DJtGmVXJ8GXkZo5qYh8uvUd9bhvwoP2UQDAGtbUDsSLXt58IjhwnExNEcKJmOVnopiOdoH8LTMqwkjbXSJjJAP/D1M8GvpDJy4dydzirET7gk+CDAm3FDqhAIQcbnsyN6L5z2cBrHLEUEtMkRlLh5Pglkj1z78x+tuX03sqy2f/DzAUUdfZR+sgJfIE7xUlyEdlKpD2tXPCxSbdlq2Y61nXSnqknue1qMiF+ztA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ditEhERJUhgHdVVHYDyQikd/oJ8/BjkQKVOkuJnf6S8=;
 b=ZIWQH7Gmz1uxFsDfRC7/VrMM298cQjzo15zTjl1nNBGumnHfD/2PQzorZjyMPl5Rrw++w0HSJhFyaSDkb17Zq4KxUUUiszcgP1RM0+LaHTLazMoI+kpsF6znuH4vljUGPcbmHKP3592grkVb840Oqi+jLeLXjAUDt4RdQ2/UrM8h9rQkJZVZz+25NNhRTWy6s81pMUIpM23GypiXafalMyXiWoxMh7pP53u8HmkASn/d4gaqi1tJxzU25RR1rL3x06VLSFzzDm+NLYf8dAtcTSUTHT8WZbsRomh1ZXxaA4vFJreNLYNmg1kzGJPplgAVo1D3QlqkQRffRsKMAWCqUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by DM3PPF1939049CF.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f0b) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 13:40:13 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 13:40:13 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [wrynose][PATCH v2 3/3] oeqa/sdk/cases/rust.py: Expand test to verify cargo build builds for target
Date: Wed,  9 Dec 2026 05:39:50 -0800
Message-ID: <20261209133950.186052-3-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261209133950.186052-1-Harish.Sadineni@windriver.com>
References: <20261209133950.186052-1-Harish.Sadineni@windriver.com>
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0174.namprd03.prod.outlook.com
 (2603:10b6:a03:338::29) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|DM3PPF1939049CF:EE_
X-MS-Office365-Filtering-Correlation-Id: 6fc37c24-352c-4369-d2b5-08df55f9f383
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|52116014|1800799024|38350700014|10067099003|261021121427099003|261021123027099003|261102123227099003|261022075727099003|261009223027099003|56012099006|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: T3C4ZhabeGQ6bmjjQt0lZZ0Y0xxjlQQphNEfsep5Q11feL4RSU0059ZsSYxQsD86snA2me4Dn55kBSQWE4Qqv7NfeJOpZiC41oexarmS3XRsQOVZj+hA7/ELvSz+9gz+1r7EGKLmusHgMH/l2BFOcQWFvwnwaQUG5w88Imq2W246/0MuegHSIbB0BC1G4Lnc1WQIHH25Q1/d+f10svLBsLAT2HRIV1LRf5dk172wztVtqWvfjawR6bGZUc+WNWn2ZszEv9tasN5/pH5/LtgH3XaBP+Gm4LQH8ckPRMyve4qfEzuQg6YD5fScE4WxP8R045VHOnG5/1NyRAN9Wrk/p2LBS6gVsFaFUKIIuOf3txBb4A1ZuIMVWoiEbpCLDfGihUONyN1tJ+IFDmvz4ePeP5k4Qo7n0woZ17CkEQDUoJyssW77TP8VIzyjceHZTFebeANSJ3Xu+iPgf8xo8rveIFTC50Ssz9k/EEZcgoyrUEuNrF/C37+EI7Ewz6hBkzJhzWOJ9VKhn0uWaRt96A5esA5GTj3fLCB0QcN8YkZevIdTyH+JO2Wmmhkf2MwYRREkziQJ5R8ksjP3Ca7MxDZFFKYUYqk9G7X1dGNj4bISadV1ZKb9DL7L4aCOjuHggBalXuu+B6ym/V9rcCVwUDzyH4xyQ7YU8ktCxMQAehU0I2jcAbUm9c6STYoNKl27ZbTJD8XeHaAQR4qB5GgKbM0CYZp43jZSEkfIr4pIG01wGpw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(52116014)(1800799024)(38350700014)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022075727099003)(261009223027099003)(56012099006)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?luFesE+2+SunWrnQU4wiZXwkpE3EJkQIVsHviViJOav4OpY52e1I89KR8/aZ?=
 =?us-ascii?Q?MF9qSkYFJptbCysm1n+HeqGclYuGDpTQKk6vOZ+zOsmrvmhHKMIyIz8fYr2O?=
 =?us-ascii?Q?6uNdnqxOrUpi0BVB+BZ4wEtgX4nuC9gtB7mawvfqVi4hXH5oTSWAFA7vEWYr?=
 =?us-ascii?Q?UvjW4tCKDRtXXE8Ea7KLTkQfL+ozanJ3IL3koXCeqLmqWwOmJCdur/QSv54r?=
 =?us-ascii?Q?jPpLVOiXHWcOpHqxg5lDTP/CovNQqdm5SePne2drWQjHK9h40jSahRF+DSzm?=
 =?us-ascii?Q?hkPp2x5jKqG1qfjQhzmfXenXZNZMw91x2iVo5R40qHW6QvCC5yRdbuJC29rP?=
 =?us-ascii?Q?6ZlFWRTTRoWcWORKv+UveifgeAV/QZnOJhhs40BPvKIW/rZx/bGOHZues6Vs?=
 =?us-ascii?Q?d/uO32EvfD3h0TQ2lFGcD0wCyvBxT91V0yie0vH21W3RSBnRIv16Zg5MIAA0?=
 =?us-ascii?Q?ZgZrF6m9HSvpjSRT4ywSoIfEtqAdaUECY4irgWiIeUZDcAhRDcyq6SbYZH7d?=
 =?us-ascii?Q?7ZuOZOpKIYrr8vPZVeSW5miHghPZ84J7IHq8Av8Y8rsrLlxsY3eJi0skJMax?=
 =?us-ascii?Q?5lDZrSY+K24CsrcWzqDSa6i2HbKiDorg6l4wBAdPmt9LXSCCLvcjpbWEk0nD?=
 =?us-ascii?Q?x2k5TqnF4TORMefPoyIsNoh2iaszW/o2yDT/JPhjgdoUWqw5teyeqS0DqdqL?=
 =?us-ascii?Q?NQdAglobuBuBgcQ3d4hBDxshCJSL6VkzDqbvjvzc4mfZxiu3US/5HwUW16Kl?=
 =?us-ascii?Q?Ux0gXutjygRk3XpiJwgCL4CAFoHxgKV/iOfCAl3YorvPQI7oMI/Lb0eudMmq?=
 =?us-ascii?Q?GCSePy8eNMcU62cjp/n0+oISFnK0bv5kWXqIlK1Q4YDYc7HHQfun77C1kP0R?=
 =?us-ascii?Q?T9NJR3x/ysaMhPnFeX6jk1Wak44as3WJ+fZGWJ9EtKmD51mpfL9vFTpthpgT?=
 =?us-ascii?Q?zS/ait2dTS2Yt6CpsIHlnV4LMa69hr6XQ9uCblfi4WH5amOXfyTNJdfmAxPP?=
 =?us-ascii?Q?EsnGNRf526pYt7PYxEk8Lbrw1zVpLqjTSGAUQ0FNNw6/CS3Ee06jI0hHBN4l?=
 =?us-ascii?Q?DMbdP0NatSLNZhmqcCWXdcOdCuAW1DEWuxtjkXelBDkQWC9yw5NBEVNGGKhU?=
 =?us-ascii?Q?/9ijXaLa3GMizcmBQ1mb5Pm6fVEU6QIOJYgA+jFBQIO2Bf2uUX7MBreyV6Uv?=
 =?us-ascii?Q?3lBV+W6u9M7O+EMThzfuPfPARt27gHK/+A2KWcMEvhGpwzZd6Xhh7dAxbjXr?=
 =?us-ascii?Q?yp/8crxsoZ0KR5A445c+Sf4RoJtodRSxrnvnoaw+ZeuHep78cGtj0HU6Xebc?=
 =?us-ascii?Q?GrreudeeX3xLrIxg/rJo6neMvnBPiZO8TlfWex14sH6dPB3bhtaDmW02n0R+?=
 =?us-ascii?Q?frGQdOdUexXBZ17BjnEARpAfS0m9WGpkxJWYQ9B8T5RhNHK0RqmY6hIBN79b?=
 =?us-ascii?Q?UJbl9KsY3zJFaA/pRJmPepBTxWPvjo9LCcifjpASOxdbsxbnuIfadcZdAmzJ?=
 =?us-ascii?Q?bD7O2xVfMTuKqAtfkHgY9uEY7p3IL7WSPc0NpWVDQ0GAehyHiEJjuo3b5mU5?=
 =?us-ascii?Q?PbGtRIl9sMqEX6i2zzHwAqttpes0IMWCwJvFVISexcLB1C/edSUebAfcpJtD?=
 =?us-ascii?Q?Zmx47tDocfG1QKsZ5f5msXvdA6lLOwAu1vhNKkgGR2wAFLVQON34JyinJWC0?=
 =?us-ascii?Q?TUI33NzwESA6TlIt8ICMaNBhYy/tvQQ5Qh34El15aj1OSjjsDb+MHP5WB5o1?=
 =?us-ascii?Q?Ez0miE62qRIbIJkInLBRrR92grPBe9w=3D?=
X-Exchange-RoutingPolicyChecked: ifRJ96V4FNRRQ7ocbA87A2SJmP7yCwDD9+74L4I1MaXKKfBH409OZ3P7jhMZdClS+5ftXTL/2M4B/eD3tPF7OJQArwoNFJgfghOxDItcozdfhY01FQ3NwhmE8yu3O+dNrzXLsvmT8BPDcXJqsPexKLIgRC7Mqlo9/5JS2yOj0magGBIgTH+hyOLJcwv4w0FDSzJBe0qMogBEMrVeczbKw5iQPcKCojTPtn0yQANO7p6fWR5ENaAQpYwEvdAlayeF9gOP9Ix3iAu7J3gFZ0YM8EvtKjAVhWH45O9E7OjfTpB87WfeOoEficb4+TbMMPd+3yB1jMvHVIrvzSZvlOFSPw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6fc37c24-352c-4369-d2b5-08df55f9f383
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:40:13.1225
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VqRg0nb/cf31IuTaSKuF/ts0Miedi83Cl8AY7qYDYTYl5/pmFD7amw89sMsjMhlL7EOYfqce9OKA0ljklctnE3YKFh5gc62fT2lantxm6KU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF1939049CF
X-Proofpoint-ORIG-GUID: 5QAAxFOJAUGNUskQQgPRXZWilIbVPiLR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MSBTYWx0ZWRfX+jGl0gPi7hvV
 x3H410Y0WJ83JqOatF/YxFaDXGgDyvXQVOcpVhEIczJhvQ0vK+KsFKVIW8i6Dh0s5uPhtu9k/Fy
 qgRt92hSHRqRl8c69BfKBLmVbKvIGerc20YhE4gBhexKWq2ecB5p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MSBTYWx0ZWRfX1odlxumWzQiT
 CHixOrr/pSOSnBT3HTyEuMn4p4On6G8Ovpfh+oDZvhMZv3lcXDmodmBQueiRwH6VCcqBrOScQ6u
 PQnt/6rSMPSuXy3IL4iIrYZJwW/5mYUdSbYcU708zvVT+bQRAkzX3NHMTL3jO7lOYyJ7N/XDXTU
 iY+gCsXK81bgCdRzpcrsNiGHeNWukoExWVmhoElS+fNwa3vNATn5icXDiXedrlJS8SsFi2NxOIe
 Q14mfM/3Zle2fY+qkI5JUcYsDoPoSnwHZeh+gLCjNiUt6qCYecV04Ccgdo1P2nGezHW7Sz7sCkG
 YKAQbKaEMnHpTesSHHVlhLLj/8CquOnOi+yJpZrX8DhUe9yG4fugiqvgpro8nA/tfzTxz6Z1wiL
 zw5p4kOdh2T2Fhioi22FAB2mw/Sh5cDKpdLUZIecEpxktHtq5pC3Ff8uYnM6YIjhYktlmw7sDuX
 4L73KdSqMpllTcLWBbw==
X-Authority-Analysis: v=2.4 cv=XvZvqlF9 c=1 sm=1 tr=0 ts=6b195a41 cx=c_pps
 a=eu25Gv8CuaBvrl3+j+Cigg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=t7CeM3EgAAAA:8
 a=P-IC7800AAAA:8 a=ag1SF4gXAAAA:8 a=vbqt8YWObaADYMrP3jIA:9
 a=FdTzh2GWekK77mhwV6Dw:22 a=d3PnA9EDa4IxuAV0gXij:22 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-GUID: 5QAAxFOJAUGNUskQQgPRXZWilIbVPiLR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090051
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 13:40:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252390
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

Fixes [YOCTO #15061]

Ensure that cargo build successfully builds the binary for the target by default.
This test validates whether the default build process produces the expected output
for the specified target.

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 482cc0ad714e60adf670b07fdd5bd8b0255ab1f3)
---
 meta/lib/oeqa/sdk/cases/rust.py | 37 ++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/meta/lib/oeqa/sdk/cases/rust.py b/meta/lib/oeqa/sdk/cases/rust.py
index 4b115bebf5..b4a8a1b671 100644
--- a/meta/lib/oeqa/sdk/cases/rust.py
+++ b/meta/lib/oeqa/sdk/cases/rust.py
@@ -7,6 +7,10 @@
 import os
 import shutil
 import unittest
+import json
+import subprocess
+import re
+
 
 from oeqa.sdk.case import OESDKTestCase
 
@@ -32,8 +36,39 @@ class RustCompileTest(OESDKTestCase):
 
     def test_cargo_build(self):
         self._run('cd %s/hello; cargo add zstd' % (self.tc.sdk_dir))
-        self._run('cd %s/hello; cargo build' % self.tc.sdk_dir)
+        result_env = self._run("echo $CARGO_BUILD_TARGET")
+        rust_target_sys = result_env.strip()
+        result = self._run(
+            "cd %s/hello; cargo build --message-format=json-render-diagnostics"
+            % self.tc.sdk_dir
+        )
+
+        executable_path = None
+        for line in result.splitlines():
+            try:
+                msg = json.loads(line)
+            except json.JSONDecodeError:
+                continue
+
+            # Cargo emits multiple JSON messages; we want the executable
+            if isinstance(msg, dict) and msg.get("executable"):
+                executable_path = msg["executable"]
+
+        parts = executable_path.split(os.sep)
+        target_index = parts.index("target")
+        path_component = parts[target_index + 1]
+        if path_component in ("debug", "release"):
+            file_output = subprocess.check_output(["file", executable_path]).decode().strip()
+            match = re.search(r"/sysroots/([^/]+)/lib/", file_output)
+            target_triple = match.group(1) if match else None
+        else:
+            target_triple = path_component
 
+        self.assertTrue(
+            rust_target_sys == target_triple,
+            f"Cargo built natively for the nativesdk host instead of '{rust_target_sys}.\n"
+            f"Cargo build needs to build for target by default not nativesdk_host"
+        )
 class RustHostCompileTest(OESDKTestCase):
     td_vars = ['MACHINE', 'SDK_SYS']
 
-- 
2.49.0

