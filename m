Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10092.1796823613935929854
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 05:40:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=HXr7MVLW;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=68033d2592=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AS8FR1183640
	for <openembedded-core@lists.openembedded.org>; Wed, 9 Dec 2026 13:40:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=UhUPGQghJ
	xQu5YhydUc6uqXRDr89wylvgW0ujMhfyfc=; b=HXr7MVLWwgJsLGvOEf1wJC4Bp
	tra+EsSGUgSOlkchfp6G3oxAw7jfCnCbPAoEnxoccE5Vhvsfa9SsSP40O3M6lL2O
	FGxxnCM9dieEdhiQz6oL/2ylCJgrduh3xw8WeZDi4qG04ZnKFAFr1pT/lGv9ztlM
	TFCsJzFIs4Ha/HqsW6dNk+aIHsMNZfeWlNT3lTkLgbEmKTXCP6IjOSUrNx3/YEBR
	GC6Pw0uM4O9Xjjb99XCwbf5EBdnafrug524hFZLJl4+W62lrlWQGigKmYtjH2Wj5
	sVB8QfNDtrLm5gc54+yWSY3sTG1WzbNSfuXaeMTDqubvowUEgX+AFuSsp4gXQ==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11022072.outbound.protection.outlook.com [52.101.48.72])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jc9k3xsq7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 13:40:12 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RCgfLzOQGbWduVqGJs5sShf4L9nBVwip/Rnv3OfZYi+ZlAOhMUJ5PWc8COwVfbRkUeSaisMM9cfA+JsnI8VZOsTF3aO4kmYoJSe5j++hUfYPUudtGDtTbvgqplZIyhUGEyf9pZA1Y+hwvZ+07pEBBIPYlBlcpHlsf0+WVVdaK/evF9GWyj3ezcJnExYvaQs2/TTNspjTPNYzJZJEFvVtgoGRjiHL+bIAFfwOaTye5WpITxsnJo4qjiV6+dDUWalEiynl6d59AcQ/1h63n4YMM0PA8OSJNLajMIklCTzFRIINoTlNYyjjFRsY/Lmx/b9M/SaNAiUcqHg4wffGjg20WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UhUPGQghJxQu5YhydUc6uqXRDr89wylvgW0ujMhfyfc=;
 b=J9DR92hSgRoWSyfHJucJjO7EvGMWxROftiXdyVYodFPWWJSkuUClUDSZO9H9cUUy0Glv5gsR3Akwpc33v+MC84CTAgCxAA4M1s0bFQTG2S9tmp6JHaVtgu+ryGGOtYTkyUpTw+2Qjt9SLQwKZHDU71Yyve6HDRP85W3EltNxp0rBK7cEq+Xn0mXsTbWjpsb9zq37yXYsJfL1Of2ciuLWau1hgGvCbZqH1NF1CTpzuFEQx61kNY0FNiMkP8f15Kod1Wj66qUQgnMTaObkfNKFbQtgKeGWnJYMikC7aq7TZclplFKo9IEtgcmAwMjd807qhUN9w9T1bAF6u/u9UDcpjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by CH8PR11MB9457.namprd11.prod.outlook.com
 (2603:10b6:610:2c3::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 13:40:08 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 13:40:08 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [wrynose][PATCH v2 1/3] toolchain-scripts: source target-specific environment setup scripts
Date: Wed,  9 Dec 2026 05:39:48 -0800
Message-ID: <20261209133950.186052-1-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0174.namprd03.prod.outlook.com
 (2603:10b6:a03:338::29) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|CH8PR11MB9457:EE_
X-MS-Office365-Filtering-Correlation-Id: 582bf0b3-f44a-40bd-3acc-08df55f9f08a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|366016|376014|1800799024|23010399003|11063799006|6133799003|18002099003|261022105027099003|56012099006|261026121527099003|261021121427099003|261026140227099003|261022075727099003|261102123227099003|261009223027099003|261028144727099003|10067099003|38350700014;
X-Microsoft-Antispam-Message-Info: h9Q+oVU/dts4tx46TKcsoZ2T1Z0ZN5iMHeifORQLcxnfp+spx43+2uZWVc15jlQvzjZuy1IP6ciPNsBTTcO9V7OCI0ySiSCS4MY3I8m31l6AkyfRv1xwruz2vYyK8KlQRY27Ftv7+deMGh+3ER2TMej7Mlc77d6VnMWzn2gnaAeiQ3tPMRLM2C1X8Q7mxmMw7VVPuXTjPvhfMf3XTfFzft/F26PiVzz8wtafmJfqapeZJeAOLyosTKzOJK5V8lLfUYZ+pe9yzF+ZUpRVij11WGfvAc08135/2GVo7K5g7mvDPaoc+Ljx9xKd1f7p3Sy+zcQjxhCr9VhPCrm77xzMpMlov8CBhjQtsL2yooqHyukiIg76vLkbjy7jAOVBZxWt8k/v+MNV8J0Fi7rpPM50hG6Fw35cJTfqAdvV9omqZxDTN1cy+ZKXi4dYnvK2adL6I3V6aoZuLwzvTBp5lEZVqD9tGFrloFINn/ry9KlTuwkYqOUAMe18lLAXzgjHQGrCDiueGXhgmAV8bQ7MycrMr9jC/ejgmEwPbXC3x4J9/SgDemmh9nx0+xksrVx3nKe6sK8QeWPkwlpQdn0v6e1mWMJPmicMbD2INo1LTOKsMpe6s//fHV6Gikuh0freahm3D+BbssC/hKqnLN8U/8diy1NIgCEbWk1mWiEDXpD/gDnovpQok0Yc4gzpuXumf3oE6JUnvYhU4GvD8+7aamH1w/ZxD4FXJLLXoXsHURAnlB8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(366016)(376014)(1800799024)(23010399003)(11063799006)(6133799003)(18002099003)(261022105027099003)(56012099006)(261026121527099003)(261021121427099003)(261026140227099003)(261022075727099003)(261102123227099003)(261009223027099003)(261028144727099003)(10067099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BvcHtZroyF88IrAl0BMQ7gzJpKWWZh782t0LP9Bb4OpmVCkJi37sIu9ZAfaB?=
 =?us-ascii?Q?h6vpEXmgkQDVXkMyDZBrtLDzRCyQFMIky45uyQhtIOprJ9TdLdGlOV+ZGEnH?=
 =?us-ascii?Q?vm7X3UW4PCccAs2aUjpCQ3nvJuIc0iiGZXOLAqSQjt2m5AGVDsKSPS8VbnjM?=
 =?us-ascii?Q?Wh5NWBeRqPQ4fPNaYKZGY078QO9tfB62lFA0qd0HI2bC5CyJCF9ZQkKLsg1P?=
 =?us-ascii?Q?e14huDwE5jAIxUOXKL7C8fga5ljnzg2qnLVs53WVL7KC3dq5UIwvzBZRYAZp?=
 =?us-ascii?Q?gnRBUb8o9RkzTA/OeTKE/e+gRTHiQWjOFEYff58I06Ct59lBtxHTShR91klm?=
 =?us-ascii?Q?lEg8hI6Vwj6iY9DgXEB3cTvo4C/AiVpQ4Y6ImDR46LjrajIPfwd9FarTlNYi?=
 =?us-ascii?Q?C9nPgJ2k0YH/hQ+ZiNBLZNCchGTUromiCRIVJJ1kuo0tha0iz4AYwTuu0plP?=
 =?us-ascii?Q?q3AUSilyBq6f+Vaobl5tXa72Are9ymD1kJHNn0rTD5bpTDPPafhFvX8/W35Q?=
 =?us-ascii?Q?5kXyJNZU0QZ1Syuf48H4uMNakI110yqWudTqMfwX58ez0SyLljUWm/CtOUei?=
 =?us-ascii?Q?3ac4vu4q16Fn3VOHTGR8qrmVYzfg26AGa0BtV3vipDwJfiuArxj4OCEJuqdT?=
 =?us-ascii?Q?fa5DxNfjPsZGA/KWcLx1On0g4b9xMeJBxUpPQHTI+nc2PY6PX4PfSD775v+R?=
 =?us-ascii?Q?ffXTi7oLbvgimHoZJRGaUlS8fs5CKU+ZlK1iJ/jLHentiYReYnS+dG71yGAB?=
 =?us-ascii?Q?Y2OPjMsYRNiKQ85Ex1xtLS0p1iSQm8TG6g4vTysz2GrC27C7P2iF5sWJ7uC6?=
 =?us-ascii?Q?0Q7GfhpreMHO4uEQ3gHqw+LaCPgp8nuSH9CvnzJwyOOTTCa7qfDkNWLk1Gr9?=
 =?us-ascii?Q?BKp8z0UsTOs44KhjsMKLMduHgLdjSS7TdVWtafq5k4SkDhT6r1h4eUHN/BeO?=
 =?us-ascii?Q?145Nd7UnTypXfQfXfeM1iptov95wwjG/qaT3YX3mheg8X2MHvUnMlFH/0pyC?=
 =?us-ascii?Q?SjgNyoGgul1YQ49C7baCxjOsgn5AUhY9VVHHHPGVz6VYMsI91QBDdqnlhh/N?=
 =?us-ascii?Q?zpIOWHk91A4DugkpFC7dslnkXr8Zhd1Suyh9bxHLamF9oTrXrvel2X917tLs?=
 =?us-ascii?Q?+rw1aE+Pn4OUZ0daiuFS/6VJcmBdv71gooibriiw0WM7sfIWmEQUYk6iRbFl?=
 =?us-ascii?Q?dwFbymmIcLPkEQSw4Xs+NOLwvcDZZe1NqqmIeTqGggYwXUJShpilZAuPVe/C?=
 =?us-ascii?Q?jHiopaPxYEXhkqvJuNAFCJx1OYh4J2pZ53JJgOebW+1xCau0ZKCrttvJDcJp?=
 =?us-ascii?Q?Mq5OLZ3ejwgV34vDvLmlHA9yHApJXNcXXMoVXw1Q4OELH6pebze5RhKUOJTB?=
 =?us-ascii?Q?7p17aMl0QC/9Vmp/BdPhxv/euBpGQfPxeFzsanM6Pt3z2vdUMHntpHyj0WA0?=
 =?us-ascii?Q?+N13lbp2IGq1wZw35i8XqFTjtncIb2oE6vWoZxgVDTyfVVBeOyr48KvOYUFx?=
 =?us-ascii?Q?Hag+7uQ20EX0SV9LqVWx1f1T1YKxhTiFBcTw9dXIJ6wpUA3idWEPVg55BNk+?=
 =?us-ascii?Q?nHJC88+QJq4du2YwIrNoEhPdWZM2uu1es2RlNQ9f5O+7xGK5bBuYdivU8+10?=
 =?us-ascii?Q?Q4nzGrbZMkBrzJRvCM/oLU+zfa0SsaN0DoXtE+YqQkgqaxxw4dk2znDhKuhS?=
 =?us-ascii?Q?9UMP59sSivxzw63UnbFZpeSO4OVWt0fEw+fZK7A/UZt8lpVRmu0eO6BGHNmD?=
 =?us-ascii?Q?mWkTDkRKx0mfGSF/nefpBZV1xtrOfLQ=3D?=
X-Exchange-RoutingPolicyChecked: YETswtPjpTYK4AR3Tl4c3fmwy7LIFG6LrWW3hW5IPNLzGLz46Yollmyjqgzk9Dzb9BpkAmdYbQbWp5VQ8D7JqSDDvEnfrtCTeiCIkAsWd/tnlpqyXG+5CZxzWksOBLgNEl2cMTCxCSurlDacwhbbblf0T9D54gpKQUCD9aS4xrjEifCnPAygOR08klkxRjbr2zUmmBwNcBZEBbnwSXy3Rlp4e59XwZFpGq0dPTnTXYMWTcwnDFRrVDYimi5Pc4L6+N2AcMcOYU5/rPczp/NflpyipMLcI6TAW4fXjsQP9KGPRuudJMqt0xR1iCpHROfDpjErw0+nlEaWHCIl82giBw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 582bf0b3-f44a-40bd-3acc-08df55f9f08a
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:40:08.1894
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cPTpR6ALbeYZi7NfvzBrVRI8rHpRjH+Qi2T7C42d36mMQRAlCa2SxRDvTxwkCIxeXJ8HS8+3T1qifWN9mFWTVUoYIMM2y7dleKRui5dcTaY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR11MB9457
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MSBTYWx0ZWRfX02Gz1jsxJs0s
 qiwKGVUXmz23VT3HDL4ye00e4A1+iqi/MgxJcfBn+g1j1PdORGfPyEkaQDajtzPcgfgCI4E75gX
 tZj2ANzHTCwRLgvqkNZkTJ5sGNiBv77wtGoAQ1yCGMfi5gRx8T/ljz5b0JoaHLhzIBd1tG8LUgn
 Phq2SYsPNlVKX71SBatW8iXsMbjt0C9ZHTOu2IQpRupDUCN0RmzN1K6C6j+puls3a/sQn0AGwLW
 h6UTmWOKbDJOg8PsYaD/nPlXbPXl6Km0Z3Dujxz+dYLp84V7eozByGiJxW03SB8zsxLT8CX0bPT
 NjpnLbz0RCAOze9iUXeCp035L6ztQFqMOynE71MBykzjaHnKUF2fz+iiZPqoVjMKJZFunxj3Y3s
 +IS+sJxECjynox3uvfmIbFTR6UV6QnyNn7BZRttvSCgOF4IPJHxTII6zv4OmMDgYR3/QLIoQZvw
 v2jqaTim1bpLYVFT7ow==
X-Proofpoint-GUID: xhV0DokD7IDgYNfNUG-2E4WqxumUU-DV
X-Authority-Analysis: v=2.4 cv=ROUmjIi+ c=1 sm=1 tr=0 ts=6b195a3c cx=c_pps
 a=hro4gVXncoUBxB/Amc69HA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=fTW__CHxibyLmBMfj2wP:22 a=t7CeM3EgAAAA:8
 a=P-IC7800AAAA:8 a=ag1SF4gXAAAA:8 a=Tl7k0uHhNXCwjdlcZD4A:9
 a=FdTzh2GWekK77mhwV6Dw:22 a=d3PnA9EDa4IxuAV0gXij:22 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MSBTYWx0ZWRfX0IA7w6BV4Lm0
 UTjd3wiALpTZQyf3wUMtdUJp/3X6qpL99DYpT7jQxxBZHdyZIkZ5YRoB2cavTLFQOOquKSCB0S7
 RL0mJqkDLVUlaMGC9xg1BEvHzUk5sse/uQ9qi3PBnvk+3jWCwvqE
X-Proofpoint-ORIG-GUID: xhV0DokD7IDgYNfNUG-2E4WqxumUU-DV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 lowpriorityscore=0 impostorscore=0
 adultscore=0 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090051
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 13:40:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252388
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
index 3c1ceb32bf..809eb91f65 100644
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

