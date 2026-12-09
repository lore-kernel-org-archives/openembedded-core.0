Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9989.1796823617649719305
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 05:40:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=M7GrCnrt;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68033d2592=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AST4t1859912
	for <openembedded-core@lists.openembedded.org>; Wed, 9 Dec 2026 05:40:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=XDX/VqLKmYjbyeJriS87dX/sjCOdTUkco1pNYWlN9uQ=; b=
	M7GrCnrtE1LbM1DpIsKcypQgvMH6k4OtVZ/SGNyOz1SXxJ7FkfOAKCS9f8F9IBos
	ruhR9cYeuQKFlmb9jo59UTZ1IQfGLlomvZ8p5YEMQk4eh09kqRTuDWz/Ius/OM6G
	+2aVkgRvDDtmIFKSrEJ6vA78zn3Yvsp890XgFA03ao/RtehoIoITESXVZ3vo0BPp
	akZ9BLZvBS6dlFzKludUDhSQ+dU2xOgc+ra+FAD85qcvLC2RMgqtJ95iNXxIfDHu
	iOGnmWie1Av+G4yoNiHmZYoizSxJJwUbNVuvUydlqx3Xrn0REITBgaQPJUqJCYA8
	7Stm1/nwPl7DE1MBUXQ0hA==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11020079.outbound.protection.outlook.com [52.101.193.79])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jck0j6df2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:40:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UbSNh6CzhtCX8noMAo1SBfeXiPZGPl4z4i3zLBakAUfmXctxRWZcEgSBkzdvE1eaM8JJoI4yYfVX43zufDNTjMGyS4DGaVCExC49E1vfc3uLWCKWrc2+mP41M/kIWFuPgZ71KVtKM6yinl2AqiUs5JVlYbF8bfwTX7sU6mGYWWqsEUegr/rB650KiiNKUT/GaHKNZzl6DOtHAFraQtepPx3gXh7csd0zC/cqiaa8cTZcbcwxatSMoceZ4GIo8pDDURVsPkOeRsl/Eqp61MPkUSN+qc8NbE2gtw+tD+D3qGW3IWsPONulTFAMFrH2OCsAc43/oyDlXmDfjKl31ckq3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XDX/VqLKmYjbyeJriS87dX/sjCOdTUkco1pNYWlN9uQ=;
 b=o5C3tQ9FwvgFyI4yaQu+IkiVIvDlXYG6hi7Myy/OaQ5EAaWL3LD3+Dunolq8uP+VK/3q3F0SeFur6LgDAod6/sy2R3fvE95GeqwP+nv2dkebc/kDhZ8qfzlbg0+QHAiCkkJSsQRpAnWa7Mbaucx2fD4DKaP2I4QQzlbd98uYAp6WhzRa5JGqKHyYyFgcsmTo/n524hCqmfA01esQE7MrETqJEAElsOy1p3oJKA73l7SL9XX1pWPNGF2eR16xBPIf24Y/4F5SH9htvAaZBweISNRntxaQQn3yXv/DHUS1h6TnN08lptUjwcraiSpqwRS2FYzrTmVRTeNYsrG0wNLDsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by DM3PPF1939049CF.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f0b) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 13:40:10 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 13:40:10 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [wrynose][PATCH v2 2/3] rust-cross-canadian: install target-specific env scripts and fix rustlib lookup
Date: Wed,  9 Dec 2026 05:39:49 -0800
Message-ID: <20261209133950.186052-2-Harish.Sadineni@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: a898a621-fa05-46f7-9697-08df55f9f21b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|52116014|1800799024|38350700014|10067099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261102130727099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|56012099006|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: SJddNIXA8hizCyJ8q3ie39QuokC1XmeicpnFmOQa9m5EYrtZzMMV7u6gYClGvP0ypmmXQZ/Y/+JeaeB3z4KgYqO2PsBWoo7twDyH7b56eUHQmfxbzPu2j1Enye/fBmMOQFBPGDeeZjVqzJSSmHy25HSZqo5xIfADUO+EZ4gqeihCy7G7CtX5vMH1iyQbkItJ/lgyyHE45uc35faTkdR+DJgCwOsQVsGL7uQhuIxzf4QfqQ4qI9BJdnvB4q8JbzQ7ddEvo9DMTAtxdXTRWLEFED2+aEsjEzY5cuQuXDvLYiG49hw/jShHdT7EMXjSNcb115a/61Umm2FGpWnRGJsCOe/wrIsTq5TKgY3xV92JVFLwKipxgQIT2M3fdl40ECT+ZTCr8OqUeE63s3m35AWC1uuDWNaOW4d8rUxE8+WJNnfR7Onx/vDh/epUJ88/PfOcgbAij0ow7uIG/9lxL6vnaCsDk8gg/EJDvWIrDLVJu8XZ4Sr8qakTQWY1R2BbeVsjZ0WkWL7Ql3uJFF68aZiiQSPnRqBSd4GJYd8MzM5mBq1yNJQxZsyH08alkq4+xlVevEPJ3CBzgp0yjLVstcOLOX2zKdNO6mF4zAPnDrz0VRel5VK92DJCUa9cWpH4cOKPYPx09sF7AnqalAK1aB4V7LCtnakv1utzFoziz9n42Z+4vO1qYnRAw55goTfHQHOpSzI1f3RCTvsLQyhY75e5GcvNunQbE9A6DOAqYf1WmC8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(52116014)(1800799024)(38350700014)(10067099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261102130727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(56012099006)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?61oDFn2Diy4UVfzTwmKu7Z8yv8NuihmQtC/lneD8A4ZeZPBhidNW9m1BIzGo?=
 =?us-ascii?Q?x4Qg5j7y74WXPVTXHfo5r8z+XwjkJt7MDdhYx6LAN2/0xy+TFdftvmHdpqjX?=
 =?us-ascii?Q?3AvBXMT0F0cnfhG+YFcb7bHxWw9C2nFdUPkmkWs6XQnynWLfYJ1Gmqrk+qoJ?=
 =?us-ascii?Q?lPHh/BSswGXq7JTsjBfy1d3G4AIo6VKVSTqct0G5IKxfOTYT/tH4i/AFCrvt?=
 =?us-ascii?Q?wK3nVU9+QPNSPospPTe53RDzI0yetUVxCrUzxzP3GcpgN0/3y3v8+weMhebL?=
 =?us-ascii?Q?bssLu3uK1IdBTjzr8dB1vAQaKP4K3kuFbjT55NgVmTf92AQ15T3Y+8kHFS7N?=
 =?us-ascii?Q?fusKaidsdYzYXzmC5kTw5RYNEQGdRs5mBd0LucVJXgw7G5/e/3t91yzYwm6H?=
 =?us-ascii?Q?tc64fA96Qy/nFBbu5edlSVZUcPhYo7/B2O0dta29ZcHOE7f3n4AWFo8DSyhk?=
 =?us-ascii?Q?b6lVdKxyEl2t6TsDaJbHw7GeAmiMOesgoHqDMAah6kemZIXNMu7YcertYd3x?=
 =?us-ascii?Q?5mYLGUmZjc7eyrChwQtPJfR9WmUw3aJuSYTeWNGJNTtbg2C4Bhn8EK34pem4?=
 =?us-ascii?Q?jUF9H/MoFXPWRZ1cdmPm9mykjTFpKptcKXG9b3+EL28Icrq0dG6vjegHDEoI?=
 =?us-ascii?Q?ku9plwEPBPXqSIVjm09fsOYznAWW131cbb7VS16Kfo9CRRoFCyKNjU8dVi9S?=
 =?us-ascii?Q?iO1fDFsPrzEofq4izra7OD1JbktLH6g135YWFIkipCv2XVUS0qpblOGuxdIS?=
 =?us-ascii?Q?T7yDgld2HzxhtsfLSl0wYHf0UMRo7uFDt1wOsePKolucVfpCj1KKbyZxnrxH?=
 =?us-ascii?Q?O0RD4Obb0wV3cH2oM0QQ/ZlYEyKU8nyTpou0Dj1S1CyczrH3eut/dPOXMTv9?=
 =?us-ascii?Q?M+vXUDNEwp8oepx/sycdhk9CxFu0xHl7gK6G49B/pyBAmYrlbVGdc3S+529w?=
 =?us-ascii?Q?x0EcoCje1pZCJYl6GHc/J3YbQoyfZWDP0Pc/dDF/zcVDYb069+M/jA0/o+PM?=
 =?us-ascii?Q?am86EzBGrC4VnHIvmaPbPV920+yjJ2TnX8LPcn9mU2w8PjrzRVZunmKAzJ7i?=
 =?us-ascii?Q?qdcZ05xNOgrSTd3BNxpYMSmRO8CP+z334SDKTNPRm8/DZmtn5o8YYx+fmel6?=
 =?us-ascii?Q?FI5VTI9TDz2xEWfsg+Eh1v/VB5Oh6e8Mfj7Y1p1z2BWaxuHLAEtWklPWpHyC?=
 =?us-ascii?Q?44JcqPZV5MW5dVe1o0ncYFswwfSTFgp0gvrUVESr1LXnPQfppgqqQcpm0IaF?=
 =?us-ascii?Q?wnnJRV6Q5IZVn4cnfAz+bVqLUDhHBXs0v04xeq1OWjzNu+qI2sEkZ1YJk31r?=
 =?us-ascii?Q?ic0DK97SgUdy/DHJhTyQp6gGxOhUSCL7RW3DSx/H9qtEYrr7FH76bU956EOi?=
 =?us-ascii?Q?9p/Rb7LrTPvdxeVegHwcEa7YVS8F/9h3lswaIQBA+GERPBk7bFFnHdJj3p/s?=
 =?us-ascii?Q?JiDAuzdHAJJTGNVh4+G18/IRLVktzbl0eVKVO9lKkeszM5ORwBTOai/bVMIZ?=
 =?us-ascii?Q?OmDD0Or8YlE6NfFjXaknpSTxM4P/yHPUdOksAU99Ln3Rt+GHlxmaUhfFrXIa?=
 =?us-ascii?Q?4VffK5WidP8nTWdHrr0guP6IIKy/7WTDAnY8d+cIoRDcgzfmWcGsGOJ0B/aN?=
 =?us-ascii?Q?ZiV+IurC3dJVoWUbP/X0KzV7FuBN8a8IqGrYWC89FEHGCjqMc/lAqPx3Ok1f?=
 =?us-ascii?Q?6oQhnvAIslLOnd6ZJmr02IFh7raZKrozwpBiYAQ6skSLez34Rs1ehZIQWmCJ?=
 =?us-ascii?Q?ucbj4+/J0hnJvjZ4DJq0l/tO/nThmb0=3D?=
X-Exchange-RoutingPolicyChecked: LfmVlVrBn1rdi7S8P2uCMlTWJGzEA2/aESGIBCUkuFoEi9bM/mrjgxHnpeKWF5WopPp5SIqBp52E153606wDXO9IF+qTxmPHxDTiejcE0H9G8qHJgcyfwYHYR1VFA3Jjv5JdXJZENnGX/scZNmzB3AAxUjEXiCj1LppoL4fZfVVatjGeogXx8I3YSvSatdIyflUpwLpELXJEh8i8K9f7FXxcx+ScCqQFj5DvSKQL2cP/2gdoeOYGuh4CrRN04EqXzsvYRkk0r35+hlgi5GBK3pIHFULYJsJKCDheG2E2vgt2u+R6C8Ncq/NspM7xbuPv6K9/ZRl93HeNwT8suDBEUw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a898a621-fa05-46f7-9697-08df55f9f21b
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:40:10.7650
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ffAnrVeKIsUlJ7aE/mVwctu1wG1SS++L5AQtlC81JVHi209x+5pfALjZCm/4TVtG4UjZ13wXv1162r6LnWVYr/UtkZfrtugQ8dCaUFPCmf4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF1939049CF
X-Proofpoint-ORIG-GUID: 3oSBPmQ9Qi9icZ0HVsLoj4n7ISGxfcec
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MSBTYWx0ZWRfX4i7RlyGeFf10
 U0DyEPjUwn/awRj3ZrwC7BX+OqNDP/TOSCVO0LAD+0QCPoqmszfVpIB9GR6ikhqINGiIWym7JRb
 Xl/fnw/Cw8tiKYPF9BI1eA8GtcVOujQs8TNjGbCEvaWaVER9YjJH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MSBTYWx0ZWRfXz+0WMmoq3VPz
 B5+4Vf3rH+va4dgJgX4ej4y29T3u0NMuP/TI11bdXs3QBTuY3fyfJvNUIKgyMtoUYF4m1hQMcgd
 sENARZkLW6qmmjM3LhSGGaYck3HDi7VZxQXNOMpbwZcjgFBotxTk702k1TSc1SkPfE1fp+1bfQJ
 aMFYBboKyWUQPsSOXmqhuu6lczgG3uekPVG0Q0dAo3Rd6ph/rj9G4WVCQ1WYGwoCaqi4tYUijxe
 EjegwGsFcFg9pw3w2uyWz+h21UO0mFAR/BtEBBrIhgbCP+Tzjv5JyWD8UhHkWcX020AIXUufYHh
 8uUmxsviMVN6yL9D2N6z0xZkr3frWfqs6Bw5KIZ+XuEvGZvmEndU/V/ZHh0mkb+eDSPoxRDKDGD
 We12UgKnajnY8D3rjL0TrFXAUDTVg+Vg8hoNcIYySU0uKS1ZpsU1QEMX572bnJYwtYOR3CZ1HO6
 UTRk+FbzN21gzfdn+ag==
X-Authority-Analysis: v=2.4 cv=XvZvqlF9 c=1 sm=1 tr=0 ts=6b195a41 cx=c_pps
 a=eu25Gv8CuaBvrl3+j+Cigg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=t7CeM3EgAAAA:8
 a=P-IC7800AAAA:8 a=ag1SF4gXAAAA:8 a=EoEa0L0g2eIUafYROuIA:9
 a=FdTzh2GWekK77mhwV6Dw:22 a=d3PnA9EDa4IxuAV0gXij:22 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-GUID: 3oSBPmQ9Qi9icZ0HVsLoj4n7ISGxfcec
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252389
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

Fixes [YOCTO #15061]

Fixes 32-bit Cargo build failures when using multilib-enabled SDKs.

Store the generated environment setup script in a target-specific
subdirectory so that sourcing the SDK environment always loads the
matching script for the selected target, avoiding accidental reuse of
the 64-bit configuration when building for a 32-bit target.

Also update CARGO_TARGET_<TRIPLE>_RUSTFLAGS to add an explicit -L
search path to the target rustlib directory inside the sysroot. This
ensures Cargo can locate the correct target-specific Rust libraries
during cross-compilation with the cross-canadian toolchain.

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 4ded97c2905d1c4ec7911d904cad3a5fce98255f)
---
 meta/recipes-devtools/rust/rust-cross-canadian.inc | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/meta/recipes-devtools/rust/rust-cross-canadian.inc b/meta/recipes-devtools/rust/rust-cross-canadian.inc
index f083bcda82..689ffa7efd 100644
--- a/meta/recipes-devtools/rust/rust-cross-canadian.inc
+++ b/meta/recipes-devtools/rust/rust-cross-canadian.inc
@@ -51,14 +51,15 @@ do_install () {
     chmod +x "$outfile"
     create_sdk_wrapper "${SYS_BINDIR}/target-rust-ccld-wrapper" "CC"
 
-    ENV_SETUP_DIR=${D}${base_prefix}/environment-setup.d
-    mkdir "${ENV_SETUP_DIR}"
-    RUST_ENV_SETUP_SH="${ENV_SETUP_DIR}/${RUST_TARGET_SYS}_rust.sh"
+    ENV_SETUP_DIR=${D}${base_prefix}/environment-setup.d/${TARGET_ARCH}
+    mkdir -p "${ENV_SETUP_DIR}"
+    RUST_ENV_SETUP_SH="${ENV_SETUP_DIR}/rust.sh"
 
     RUST_TARGET_TRIPLE=`echo ${RUST_TARGET_SYS} | tr '[:lower:]' '[:upper:]' | sed 's/-/_/g'`
 
     cat <<- EOF > "${RUST_ENV_SETUP_SH}"
-	export CARGO_TARGET_${RUST_TARGET_TRIPLE}_RUSTFLAGS="--sysroot=\$OECORE_TARGET_SYSROOT/usr -C link-arg=--sysroot=\$OECORE_TARGET_SYSROOT"
+	LIB_PATH="\$OECORE_TARGET_SYSROOT/usr/${baselib}/rustlib/${RUST_TARGET_SYS}/lib"
+	export CARGO_TARGET_${RUST_TARGET_TRIPLE}_RUSTFLAGS="--sysroot=\$OECORE_TARGET_SYSROOT/usr -C link-arg=--sysroot=\$OECORE_TARGET_SYSROOT -L \$LIB_PATH"
 	export CARGO_BUILD_TARGET="${RUST_TARGET_SYS}"
 	export RUST_TARGET_PATH="\$OECORE_NATIVE_SYSROOT/usr/lib/${TARGET_SYS}/rustlib"
 	EOF
-- 
2.49.0

