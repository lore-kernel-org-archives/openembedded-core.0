Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9433.1796821481141587480
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 05:04:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=YXo9RqVP;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68033d2592=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASHBF1859493
	for <openembedded-core@lists.openembedded.org>; Wed, 9 Dec 2026 05:04:40 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=zlpIN64e+
	sw71GjM4CgnGdwhQXwV2ZrwzAP63iI5Kx8=; b=YXo9RqVP/nlJi9XEARdEN7pX4
	lepHKGIVO6r/YEqVU1rB807AIdq70VRYF7fAjKU83mowWLB/MIe89Jo7sSuA2pa1
	SxOBeNPAR/YogAq90eJMuK18+N9j4XKCGSDTiFYOqGjSDct+3lsYc30hBO62z73i
	jKpuWejVcQmekjJ2uy6iF19gSVnNXIvAivkAB2b+bh6OFYOop5qyX8XVz8HY0xVr
	tyn7wpfp3e6Q6S/e/GgzyQwg55HZ/ARb8e8gelUD3Sk90bMU0FSWLoy2GNEhORk+
	VKCqw1aa9qB9vjIpRk/QjXH/r4pl05Qmb5hYrN7zUobqnwv0vFK6z+nXoFQUQ==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11021078.outbound.protection.outlook.com [52.101.57.78])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jck0j6bt5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:04:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fYUyYNC1rkCzdpmlQtvIWwQRkSZIZKLzGh6bt9n9K0braB1UEWeAQgfOHwrLfc3lJpo23UajUq7SJv0ZLkwPOS5JEwwxH44ZRiR5gghWX0uLAtO0vmc5MTKnEamAm2Jac0ynpDZsiTRpWwXf2YqD9IRwKPk4pmuw7ufmoXPVo7SZ4z/ukH2lk5UehjpQq1RWRGza5EWYAMtZQcmuuLfQ5VZrtI1Xirk47DjLm8MtBYyulc3V1KifdKKJTPD4rQdJf5ZPR8oLY1Pd3xjnqL5t3J/eFErmnbXSOddNloNM6SMSnoxojfvuqlSGbLKW60Ps1ENcWoHOj6MZT6L6wjtnXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zlpIN64e+sw71GjM4CgnGdwhQXwV2ZrwzAP63iI5Kx8=;
 b=akt9mHuXXGA0d4VFQUauxv4/YFtTOdpwtUwNnEOn4xoA65cYG0t7/wrC65QLDnjJQ3Ovaq8gvldq4sMJhhkFL9iUaWBCnRpnxOsFX3v0nKGNBYBAYWn56zZp7RfJJC2DZCAcmWnMlqtaJy0dMYQ2kc42dhPnln8P65s/Qmo3K6UR2bPMEENDvp4eFKen1hMNZkW8MEiWvfPshtDq0OMzuVtgedLe4n1/vG2i+uzCI5/ZgIoEmIiJ1hv3QTBzDPWwWI7F/gv1OjRoVr2MeEfU8fJ50OmJQ+UOc1iDm0dAn5bP395RyCL34Ejq/7ut3e6bZX9a5Spooa9rljTbPGrJCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by MN0PR11MB6303.namprd11.prod.outlook.com
 (2603:10b6:208:3c1::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 13:04:36 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 13:04:36 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [blacksail][PATCH v2 1/3] toolchain-scripts: source target-specific environment setup scripts
Date: Wed,  9 Dec 2026 05:00:38 -0800
Message-ID: <20261209130040.2410651-1-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR13CA0205.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::30) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|MN0PR11MB6303:EE_
X-MS-Office365-Filtering-Correlation-Id: 29133e19-ac5b-4af6-0baf-08df55f4f9a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|52116014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|10067099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|261026121527099003|261022075727099003|261026140227099003|38350700014|56012099006;
X-Microsoft-Antispam-Message-Info: j8yKS4E+JcHZFAdwA/pm8F/8VINBD458LofdaVrc3hk1cmO5xGzK6RgMC7Df4Cgo6sOqp4m2zdGyuhcV89y9+WG0W6G7ETcP1E+KRA5TGOavJcwfj6G7BdZIcKHWTxRoVkxF/oBue1Wyt8aqkgKYzVI2UCjgMhAgoQnQT499HszvvhvcSLOF0Kcv2/L97k9YogyYJq/dS9RJ1vU3hPIynKfdXDcfHuDfhUOzt/xzZ1KupNEL0EVsi1UPkmHTFDqUPMkJHdckIKcpWovIBn5Lc4XYygAuefwjwJ7Ij+MaNOibRj/AlPd9D3/MjN+qTOaTSAqfDmw0KRzVtY3v61/FmuFst45tUUPeVS4bax4FflnLHVTOKO8/rVT8nimJ9ePzCSj+Jwtb6pvawHAfXh+7d3JTsq0oLg3haIdT6GXwu4gagaF4+jAXhvtx619oJrBjwuu0VZmX2ZPpZtBgfPhkJ2axhyxbcO5vbdZGuYvT5hNW0lo7VwNfzktGev/ZIO8DknY3Ej7G5jfMp08uOP5EbSTLiQPGLjq6PndlmqP54QQGdtr2XiNZebHLXvq2EBx7wXWLiil7Yfeo7Ss+0QWrugRwOVNJL+C/2Oj6dqI4Wmpy1syYNHJCVG22mg/GmiZpJvqsgKaEuE1RiCjeWbEx87B/bjhuDfwGf+HYKoNKS8aiYG7FRpqpWe7AVOZdmAlUVZWscuuOGvd8p1/h9afRdHtSOPNZyKpeA2G038H6Ozc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261026121527099003)(261022075727099003)(261026140227099003)(38350700014)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lfxd0L5WPNPdmJaeFfc4nN7dK3qVi+LNVJ7xOk7ztQWIy+f0KifGdfWGjjcU?=
 =?us-ascii?Q?Ko3gDN8ODA7M2XBb0QRz7kUyyvHSDSocJyWcLxQJ33y1ozTlLTWa4rKkDZ6G?=
 =?us-ascii?Q?+gOAf9xnz5yoSMmdSow92blSb23+eIHmogF8VWGb9mgndlJHFK7LEpQYaKHd?=
 =?us-ascii?Q?JCwvH4YOmxh1q/fep3oAb0MqW8fc7aKsALfOYe3ein4cXhsTU5xhZ/vRwtn6?=
 =?us-ascii?Q?ZUUz2pnUmix2R1ynR83dmuCoIozuEJPAghuWxj0oNbjEfjS2Oxg+Njr6gnCN?=
 =?us-ascii?Q?oIFXAzTiQHzDkG0xEadVSjyusj/RIuOsDkUOlvKddnBWRBF+R3otGLecuUO/?=
 =?us-ascii?Q?2jvpkqNWK62612b2tM1/zSJL+MysQsbfGeIaMCzRuRBzD+PLtgeEUxsL4pqn?=
 =?us-ascii?Q?QPzQ/1vVS0kvlgKIBQojyP8UYN+Y1Dc8itwYhpINM/9c/nkOPj7OkTZZiW6M?=
 =?us-ascii?Q?O7HlChuLv3JF9QhTq85LU2j8HAD0S8gS/LPtReejQRhNW2YHnhsOl845W6Ps?=
 =?us-ascii?Q?HPwieA9RFqJD0NbzOr0bCQwsFUDI19OWMfU1Z/6DP+YvkNykSNWs0klgKPSw?=
 =?us-ascii?Q?ctCwLK7EV9/zLjXqxyl/wBU97kYoCLnuET1hCBUPxnEaISPA6Ao+AIFVC7qL?=
 =?us-ascii?Q?ptd2y3TZMzOPVf+kqfsIQ8bHowARSRjTuPKp6WpWHU8BuPSZEyfYopaB+V9V?=
 =?us-ascii?Q?5GCM5y7b2lhz4/fJYdRzvBh7h25LKjSupaQwrEel1CIBO66zBTIcnRI4IM+H?=
 =?us-ascii?Q?pOYgDgaEdwXBn8trtSxwP3IKtbvQBCLHqg6m9YPsF46bxwRHm3UpVzM4dBCG?=
 =?us-ascii?Q?mkFuMsFUf2Bu/nGhdGiiqzvjlpV2bBHqQ3DN9wtQRwma/IsR3X9RwCKWNWi7?=
 =?us-ascii?Q?WwX2uENigwczTIPELYDoBnYa2KCS8qL2stBbKrgges8JAlxg4TxUhB/Wtav8?=
 =?us-ascii?Q?KCWKSSd21w5BuBFD5VGk7L1wDm/pPAaVI6qy3DOZyLKbr9IRMCv8j2hWehcZ?=
 =?us-ascii?Q?7nnOE6QmbR+xLZbO+xf8HcN8CUpixGcxBCK/ECsv0W8UlDp9bn/n/Mg7bz9w?=
 =?us-ascii?Q?fxX/Mwiw5MGxPzwICgH6ekPI8UasPX+1pI/lVJXLAITJAe+wHAwMc5FeGlSv?=
 =?us-ascii?Q?qFcSeWi3hxxS9rgwsivv3E5voI87Pc0Fd7IkxIw9zvDaJbRh7rwclj9PqNCK?=
 =?us-ascii?Q?g45PDiooo1P8z0vFIbwWJuMW8dtU3llh4E1IGn3af1pzc7PEFYOKnV0jIOMS?=
 =?us-ascii?Q?o6PDKr3UVSsFxAdKjN1rTNtgPnpqSa2HhiG5vMzQSv8v3zPQxwcuD2amRibz?=
 =?us-ascii?Q?JgC9dqmTvRck3HTaPDUJCY5BQttULXYYnanpKXWVFQxP+7rrlNcbycK/9qS8?=
 =?us-ascii?Q?Mg2U9Wxt0NiOw0nTtWmyuTrtoLG7CRBxUFCHEDFAz/jSH5+gLCznwWDDGbZ5?=
 =?us-ascii?Q?0dPr6PHRsx7r8aIQY+nSvE+B1hY6q0+I82SJ5tn4qiutIjuMafQiE14cu3A7?=
 =?us-ascii?Q?4IZPRVpAOrj7tJVy2G/cfl8Jl9TNlfGdo6GaSw8dkIwdHABvK61E908IRDez?=
 =?us-ascii?Q?eDccm3dIYTd3RNsZjEdFxlw3bLtEbjCO1zyX6Wu6+Zj9GwKDUeCShpugHaYp?=
 =?us-ascii?Q?cdVcvxcWIirdGXI0J466f7jbkTB+joU8UTVZLvj4msN77CbEeekdxSidHvvB?=
 =?us-ascii?Q?a5xffXfTMOZivCDFf3L8G5gSx7v0hht+vDP/J1A5p3uORSQZ8G9mJ6llyRY2?=
 =?us-ascii?Q?w0qwvM8jVKloYjWrsxnevj04Pdrwalk=3D?=
X-Exchange-RoutingPolicyChecked: Cxa53DtgxrLfN0I3FrKI/J009X/69jSevx318YQ3VwjzxUGhKsDq1Olm6/9rYvtfysHqAwcNT8tShUanIB4vGPukY2gxObHkAUsQm++sbrshRbeDtW0wFANDaFCvXLaWLM0d7Q3toXfza5EP1pUYgs/uIA4ApfDDKUW9q9d6N9V++yZNEOmIaAh4J9H7784cRcEIllaN6H4+vrRP9pGoDQdKSAGqRATSkMo6nYlw773IoRgOpvcVD0wBBzLUcnlVQ8n5k2qUVLMEQFURGebOzSh9/QPDUTIvYBDSqFrDaUBQxHrEwEXH/WIZuBBjttq9cxKryGrPCx9RglqhIHhv9g==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29133e19-ac5b-4af6-0baf-08df55f4f9a1
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:04:35.9098
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kJaqXcBdciAOkxH+fICBEHiox3yRiHz65BNHJoYFLul/+K1QlLd7h+FJFeoBr8IxRFmpLpdrcMPs4doGIcEHpt3L4a2MneUJ/mP3vAwZPjA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR11MB6303
X-Proofpoint-ORIG-GUID: DNjAeYQv7uxRa-ZrAyF72iVSbFg2j9MT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX2br4hQocMm7m
 EgvJDX4oYAAieaARV5loZI02WbST8Dpv8Taqxo8t/diblsfqephNOczMXyIbyuFAs2AsY3b4p3m
 oocQL9HH/yfQmSiCsjEA6hQ3vzpT8DuZ8u4VUi6md+E1DzrhjaT4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX7pMwZVpcnSTH
 GPaap++9lXXUqUHpA7vaJnWGbzF+VhtpTbiXiIHooMTmXUPUirmv9hmKZjshsjOugY9DQiBbXL7
 Av9ZuyUCi090tAeTQXUx8Ag2DB5LMc1J6Mprcpp6gaLyFZ7ilsgTwnnKXs/khobjLUTThdOkc0z
 GfXCss3Ti21bHn7x0Pok5j90ct9tE3orsYjQN3D0rdU+5CbZdOjLhSCLGscnxQCM06deVJY8J30
 4G7ppWLEdn6Qg3Vdip/dGF70BvvVZUyzoXaSY8c1cZtaElavL7TfIgCMtHARme6YzT7z5wvzUqJ
 FqaebjdUKZO4fL+eT80bcQudRrJZR++vIt0DxOp0BubzZ5ODMFmJ5UWdKd8HekpsidrZ3VkMLWI
 6mEclFBe0DAzCoGvuT4Tpw8MV5yV9RNJWe0sWo19vMgxoaUOY72fgKS+b8pHgjcyNttPwGlkzJi
 dJRlv2G6DOKy6RTT/IQ==
X-Authority-Analysis: v=2.4 cv=XvZvqlF9 c=1 sm=1 tr=0 ts=6b1951e8 cx=c_pps
 a=sajROsZvL5DJSFuOmYePsA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=t7CeM3EgAAAA:8
 a=P-IC7800AAAA:8 a=ag1SF4gXAAAA:8 a=spLTBgihnLqJK5VAZyIA:9
 a=FdTzh2GWekK77mhwV6Dw:22 a=d3PnA9EDa4IxuAV0gXij:22 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-GUID: DNjAeYQv7uxRa-ZrAyF72iVSbFg2j9MT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090048
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 13:04:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252385
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

Fixes [YOCTO #15061]

Source any *.sh files from environment-setup.d/${TARGET_ARCH} in
addition to the existing environment-setup.d directory in the generated
SDK and tree environment setup scripts.

This complements the rust-cross-canadian changes, where Rust
environment setup scripts are installed under a target-specific
directory. By sourcing only the scripts that match the active target,
the SDK avoids loading environment settings for other target variants,
such as mixing 32-bit and 64-bit configurations in multilib SDKs.

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit d4d39fede00aba9210f38fd780b7fdaee99fa33c)
---
 meta/classes-recipe/toolchain-scripts.bbclass | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/meta/classes-recipe/toolchain-scripts.bbclass b/meta/classes-recipe/toolchain-scripts.bbclass
index e971b9a270..2e60802115 100644
--- a/meta/classes-recipe/toolchain-scripts.bbclass
+++ b/meta/classes-recipe/toolchain-scripts.bbclass
@@ -174,6 +174,11 @@ if [ -d "\$OECORE_NATIVE_SYSROOT/environment-setup.d" ]; then
 	    . \$envfile
     done
 fi
+if [ -d "\$OECORE_NATIVE_SYSROOT/environment-setup.d/\$OECORE_TARGET_ARCH" ]; then
+    for envfile in \$OECORE_NATIVE_SYSROOT/environment-setup.d/\$OECORE_TARGET_ARCH/*.sh; do
+            . \$envfile
+    done
+fi
 EOF
 }
 
-- 
2.49.0

