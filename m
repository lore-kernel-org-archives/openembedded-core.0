Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6831.1798016450540388565
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 01:00:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=S3u1O5ay;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=6817f37681=vishalkumarbalvantsinh.parmar@windriver.com)
Received: from pps.filterd (m0250811.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pqcD3107295
	for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 09:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=Oo42RRQ6m
	5qHBTTCdcixxAM5juY4x53u8NAYfIg0Ctw=; b=S3u1O5ayFNcNLn04DN0GWb+jp
	oBk1SyjYZAAAX3NaWzOwqZFWSF5Ib2z8UL2uN98BXWlL82BQdK90istMPWiKvkXp
	BpqXDEq0PX4Bnriqs+/DeOEwcDlWC91G6zN4IWxiNn5WeZjEyPGrPU6wcjkoEMl3
	e67owMqLC1WnFkuoToXY20tGmtGKsGBRPzqEVfCHJkYCeAN/VxN9Efph43vqFx/H
	7ynOpHnLpqjwbnSb/OKRpGeSDa6tdzExDJ+PRCqw3v+XtYXBliRW5EQoaS5ETCY+
	wbyJgmyo5K3AEDt+oChg+PSIF5w6At1OMlqSm+hVZG3lkHsLB/PJNXqiBizWA==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11020081.outbound.protection.outlook.com [52.101.201.81])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jnf4ymj7r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 09:00:48 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rAEG1KgOc9m0LsL5Ykmi3JCc8qAYeW6YQEVN3pi/zpsCTGiNWpKN+yOm3/ty4DeH+vLnK5nuZxFWJvFth5OnOaDJDucMIS1Pkas6dQL1vZ0Zop7OlJa3lAE00pv3jHw6zU2yOw06QCbm0RBSlD1YKqSpbFY9OJFp/WLEjJSnqhbvzuu3bkuVQX2QH6u2fAwIrupFi7NAezO6YYLYyIIVZ8Ef1Sb5wWAWCM3YBWh55nfp5gMlpchBz6A42oiwX3LzTP26pNJfsRWmt5l1FsjGwvoHq9XkmgyweJSUsJ7DniNJ7NEUnIdc7ic2FZ1XQEFSpf/EdYHpRRGx8CNqP+vYOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Oo42RRQ6m5qHBTTCdcixxAM5juY4x53u8NAYfIg0Ctw=;
 b=LfXWI8amp1kU36Kc8+vHeKAHuLuFPKjkZHlkUunCa6Uu/UZXI0gJLLnp3s21VuMnRn4KMl8nmc8ynwhX7ArlxTj7x+XQNZ4G7oOPGHgfAPoFx+A6PhICqsSPo1FDNjloDUUTRMbErAvth2kB3RN+6MBgbMnOUqw1xhC5OBT4GEtIPtzwj3ykyKE7q2ZXGaOvTsiOBrkSmIlakua1wshO8phV8npE410FHeXHNokGwHnMdvtMOnOw3wGrdmcLhYPppprtipvnJN5oe3l6oD0AKnpqFGUPaQHaxGsrsXdAdqLXCYluw/DjJ0jjGy3U9YEqMcMCPzZUMpGoB7b+AcbFJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SJ2PR11MB8586.namprd11.prod.outlook.com (2603:10b6:a03:56e::12)
 by PH7PR11MB7430.namprd11.prod.outlook.com (2603:10b6:510:274::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Wed, 23 Dec
 2026 09:00:44 +0000
Received: from SJ2PR11MB8586.namprd11.prod.outlook.com
 ([fe80::6065:f663:3df5:a9d6]) by SJ2PR11MB8586.namprd11.prod.outlook.com
 ([fe80::6065:f663:3df5:a9d6%3]) with mapi id 15.21.0688.018; Wed, 23 Dec 2026
 09:00:44 +0000
From: Vishalkumar Balvantsinh Parmar <VishalkumarBalvantsinh.Parmar@windriver.com>
To: openembedded-core@lists.openembedded.org
Cc: richard.purdie@linuxfoundation.org,
        Vishalkumar Parmar <VishalkumarBalvantsinh.Parmar@windriver.com>
Subject: [PATCH] sato-icon-theme: fix dangling symlinks in the scalable directory
Date: Wed, 23 Dec 2026 09:00:27 +0000
Message-Id: <20261223090027.3444435-1-VishalkumarBalvantsinh.Parmar@windriver.com>
X-Mailer: git-send-email 2.39.4
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0147.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::32) To SJ2PR11MB8586.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::12)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8586:EE_|PH7PR11MB7430:EE_
X-MS-Office365-Filtering-Correlation-Id: d0fdda76-2c9e-4009-b2c7-08df60d33a04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|52116014|38350700014|18002099003|261009223027099003|10067099003|261022075727099003|261026140227099003|261021123027099003|261022115727099003|261102130727099003|261028144727099003|261021121427099003|261026121527099003|261022105027099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: n86Q7NEBge+EhexcRYZZX9Vv1mf+bSgoaCzM2tlUtDWLE2GM4ZONy9n8eTGTjOzRyypLJA9bXNomCPQCdOyOgGw8ZYYtz/v1A6Qg5SBjD8chnpyBzjARoI5WKlBqcpQYX+H4cl24DcSFT4waTQwhH8tz1DtvoK1gVR1bP060VezX3YyJExjlY/6OHBEzJNdn/CkUTtorvDNbQQgoJxynpMp6wOMUBtXmj0vC1a3ZO2fufb1TCusBnomzN8EE4eLWS+ElHC50QDpwirvA9u25clJJ+DOyX7ucAX7HrhG6PfVvOxTro1E0Ahzb/PvAbw8IGTl5PoTPBNtyi0nNlUOjqpxQD5FvQDV3vxHkoHBO1+uz/3Zvd4x7U7AJx7GDP9k5azQMiexpQS0Ctcs4kiU+1h6/rGZay8MB+ptfDWiVEaVyJjNkjynhEjm6g+rtfFYp2Jnvzsyqo7baQXqxISzwK4e0lPd8sRIzlW2+PeB3hgTT7np9MTq7r1yeN6XzckO4EzmCpobbi5yXTTuidoMImIQSTTFsZA2sMnWYO1Jf+Gtd78xTP6oEl8imXGvOgTzXDwOM6jZjzym8S10zKUFJtFa0eESJ4/nJFb/Scihx2rMto9UczG6yniqml7lRLtnD4CeLQgCwHZncGB0vKQ1KdlMy6d/tu9zIcPjRqdeSGTcVqDTQcbBZDybw2l2QPk2sNUGLAZD6vRfzl+gZK5bHitKpmP1l95sM9VNojht0X4c=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8586.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(52116014)(38350700014)(18002099003)(261009223027099003)(10067099003)(261022075727099003)(261026140227099003)(261021123027099003)(261022115727099003)(261102130727099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dm1DDQ6VJuE0Wst8ctsOJr+gbjsylQuHOR2VTsq6+JRQoj1Pj5f/WXZ1s0nO?=
 =?us-ascii?Q?PDG76wpMOKZikQddfRDrGQ//glVsXvqa8DNalURic8LJWHKSJqrLKR9GBkTa?=
 =?us-ascii?Q?fttjf4Gct6fl7bgK7lFcYsWG+OiW9vHHSKkq3UfidOWCtbHBoPuL9nP0YjR7?=
 =?us-ascii?Q?HDVy/CPvojOSQQkPj3Z1/J4tXnGF8WUdQoJPU/9PusDCj7L2M+K3OeWaeCV4?=
 =?us-ascii?Q?6GvlUiWBQ1E3KNzpJzSFqwGg7+b2ctQJAUosP3RQtmmWEg3c3XMa+ZekmVV7?=
 =?us-ascii?Q?NSRsOYjWcaxWusmIBINfhbqFrn5tGM62w4IU8fYJL6m4HJrT4JIAs6HTQ/wn?=
 =?us-ascii?Q?Op3HDRaj5esFoOd3Orn5AI0inojRsvJT/3OGmSIOyY1BOJBE5oYcQfkjQj+5?=
 =?us-ascii?Q?W03j0ExhjXt1m7f5ERmvUbDiDxGDU4e7mWiaZDXEJLEEQ+lt8zqE3PVNPsvA?=
 =?us-ascii?Q?j6Q/h2WpMHA/Oejg682G22hydg6gqlPPCacdFu+g6NtXmW/tvvnOf2qIK4W0?=
 =?us-ascii?Q?V07HceG7P0c3ukfyLu9b1WbFMu5+I4E8nvWAFih6fZ7RWColGZBK54XIAT8Y?=
 =?us-ascii?Q?Mgs2o0AdJlRz+RyAJfg3AOeW9mzB8SrTxNqw+N2U6+HfvH5EuCBAQG1jIOgl?=
 =?us-ascii?Q?l4gimMfD1M/1UqcNjK5aho4TAC/WTLynWCtAhUIQvuFeKHNONEOOQwguk3aP?=
 =?us-ascii?Q?m3i2w1j5Wv7UhoRlnkT0SRz9IQPCV6crngVuolRDwWxLOrrOrsJ0kG8ko58i?=
 =?us-ascii?Q?a4aGuksQhZZzo8z9YRX0lmahWoBvWMzG9YazBy4U54c9e4hYPpH3At2q+Sdm?=
 =?us-ascii?Q?sqYX7io6c3FHrpROn8BjK38cyk+MYehOtxxTJ2OMjQXb6PEoyluz4+UKNmL1?=
 =?us-ascii?Q?qq6J57HQ+6U17EZXBfaVSBoMAgM/mSsm/W9Zy4Tlqbgf5ETIlgRlhtIGMKmU?=
 =?us-ascii?Q?fxIfdFdujS0PZ+I830wRAcFy2SShdvs9ndxtF3Kb6ralOuEE419GlXy5Y3NC?=
 =?us-ascii?Q?QP1RfWYnBBiLxcDaVIvmFvNVWRH5QxOrQpb4c5jbYdeBm5r8MItE+v2Xg5Do?=
 =?us-ascii?Q?AGW4/k5xnNAQkn3rEBXyUCTMTgGpEnoSLmprKr5KYLvPNu+1ghlMLHNL6UQH?=
 =?us-ascii?Q?qyFqJU3JitF+5nvq04xBxl38X5vwB9Cnd0+6VhYpg7kKD2ikKJTN6URmGD3y?=
 =?us-ascii?Q?yKQPnFQa2Fh6OdL3USXqCWC1EVulDzkxxOB9u9bY/g8lSFi/U2Bo2/cRDYC0?=
 =?us-ascii?Q?BsVbZq8XYp0VNc1jhp6vPKbwaFD3ZnnwHssSR+qyCyk0dAMy73a6i0+fk8QP?=
 =?us-ascii?Q?+qOPyWFBnB2DrlXNr6R+Zs35y9inAQ7DeiF0m+Adr7NDfrXjlPNIJxEiV2Cd?=
 =?us-ascii?Q?wtb7RTwwaySYsEwSK9wUZK0X1re5wAGmNiURMKsHTqjHMDzNwmMAqNuSf5er?=
 =?us-ascii?Q?52uFFP8zvyPdsaQKQwA4pTQQsdMK7LA1oqmFz88LgrFptUzdxzJ4sJvca+zU?=
 =?us-ascii?Q?wlNG+XOCM0DDlKmnyFKtFg2Zsy11qaLoji62AX6qgDwCIkpABraO0ah89stp?=
 =?us-ascii?Q?EvmmZ2MhprC5HsiQamHNcMFTLfYA4wGiIgrgG0Xi9zZEK3PtGbKLLqBIBB3S?=
 =?us-ascii?Q?7JBn4eN87xMyxKl5xngpvjgGxcz/TYz0mwA0C8LVR+OKdw5OpWPXmOSonZS8?=
 =?us-ascii?Q?JgIYws7mFN5C81JmY+Da3NVhq0ZriaEB+IoJVlnBy7sD9qKKa/xbFTYWBrCl?=
 =?us-ascii?Q?+FMKKwjPJ/WfGNY+PtR94Hi7k3VsXM7keFFRM+FaWAXGk5BNCxWmo9nXMoe7?=
X-MS-Exchange-AntiSpam-MessageData-1: 2aCMnexRgjRWOA==
X-Exchange-RoutingPolicyChecked: WZXlvVXPwg0D+U6lmP2IoblNupoLpeYLaOehyO1J6QVUeEkGx14lbEjEbyDGdR7tRIf7Sj28NpwEiqkK2Vf1pPX0em8y7+4F4NBaqAusuVNBBSDgYVsZvPHmy/08VWkfwx+CQQy55DBxM3JIgALAtd44H++OJln0x+HsMo0peIXGpPIfpi8S40NG7EJ8cwR83l9bndFe4OjoPbwAMmV5FshcB6KLbDz2E+qWBQ/m6bTk8d1d4E3p5kb67q1Dd7GDyl0LkvSI0gnsKldGLSFC1oH2bLdTy7gnAAONbLbNs7YPBK3ymrQ+7wJrz0VSGek+Zl22iN2encKj7gCt+RoS2A==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d0fdda76-2c9e-4009-b2c7-08df60d33a04
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8586.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 09:00:43.8976
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AneX74CT/Jm57vFhoaUxxfBJHPtCezzQhQhKQmzUgrwQobchQteJOalcFhQoDA6Pb3h9Sak4XKtotkYaSwSC2y2seFJK1Azo9CzhxCx7JGr0hi4EGj00vxGzzH1WpkKBvEZm1lyAijjJDLmKm1jEyg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7430
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: ggSXf8JsDk2Dqp88vY9ibvtJ31PfsEQM
X-Authority-Analysis: v=2.4 cv=a8KlZkSF c=1 sm=1 tr=0 ts=6b2b8dc1 cx=c_pps
 a=L67c5INE8ymjFE86/o9Zpw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=klDOsUkWDRETUCZYPvoE:22 a=t7CeM3EgAAAA:8
 a=gOgSodxhnNXWWymexQkA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: Fs79IPhGNBYb8sJLBmasiXvq_5x9u0OR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX0QCcS8HrCuT5
 MZV3jJ2/PiGuBMFnRgkyZaXkyFZGnFYgJ79L3G+riLGN2LuOtL1rSXtRBaGLeRAs8S0eZynELvz
 dt/Ec6oTjNYMIqxrq5vcq8QMjcf4+5pF32oFqCU6fW6T9NE/y3/vdy4dSVZoWQ5QLWqPQTC2CjI
 2rgmXKdNCyrZva/cp1Z7pEHtenkrbOpliQIPugK/TCpYo6Be4uaTDYlLTmPFUeNE2mJoDCFKQnS
 hWcOuhfd+QLeFnR8GFGiszNkG1oV3pK7S347yuJ3pwBJhUiZBrPk5qoTz6yFGOtEIVF9/KM7irg
 VJMF0ThftnJnDGChbFDhXW5YRl4ZDg8CgrvPTOkgxkfaOm0zVGFRMfj6bZVpbJ08gxKrMQeja5o
 5ALK6jCJHPTCorY+VwJqIaMrlnqvWHkrEReUxkGwtXghSO8Gb8yzPy6fauhw1YEi/ECfOeMhIPb
 0tdH492qvc5QstSqaAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX1Kz1cPh1deIN
 FSVcUcYigJaqUvjKNE9E2hEPgLlglpOGUz8dpotjpQqPL9ykz+bdus5g+mx5Z1xlwZaTwZAEI1J
 u1n+rrKDhApArXk9xaGRnSpOW7QBoECyssBWy1pjan94x/uSncEL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 clxscore=1011 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230033
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 09:00:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253586
Content-Type: text/plain; charset="utf-8"

From: Vishalkumar Parmar <VishalkumarBalvantsinh.Parmar@windriver.com>

do_install:append creates the preferences-desktop, system-file-manager
and computer symlinks in every icon directory using a .png extension.
The scalable directory only contains SVG files, so these three links
point to files that do not exist:

  /usr/share/icons/Sato/scalable/places/computer.png
  /usr/share/icons/Sato/scalable/apps/preferences-desktop.png
  /usr/share/icons/Sato/scalable/apps/system-file-manager.png

Use the .svg extension for the scalable directory and .png for the
others. "find /usr/share/icons/Sato -xtype l" now reports no broken
links on a core-image-sato image.

Fixes: 6b515037ab71 ("sato-icon-theme: Add back with support for scalable icons")

Signed-off-by: Vishalkumar Parmar <VishalkumarBalvantsinh.Parmar@windriver.com>
---
 .../sato-icon-theme/sato-icon-theme_git.bb          | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/meta/recipes-sato/sato-icon-theme/sato-icon-theme_git.bb b/meta/recipes-sato/sato-icon-theme/sato-icon-theme_git.bb
index 5c4d742f48..a3392e0e61 100644
--- a/meta/recipes-sato/sato-icon-theme/sato-icon-theme_git.bb
+++ b/meta/recipes-sato/sato-icon-theme/sato-icon-theme_git.bb
@@ -21,7 +21,14 @@ export PKG_CONFIG = "pkg-config-native"
 FILES:${PN} += "${datadir}/icons/Sato"
 
 do_install:append() {
-	find ${D}${datadir}/icons/Sato/ -maxdepth 1 -type d -exec ln -s preferences-system.png {}/apps/preferences-desktop.png \;
-	find ${D}${datadir}/icons/Sato/ -maxdepth 1 -type d -exec ln -s file-manager.png {}/apps/system-file-manager.png \;
-	find ${D}${datadir}/icons/Sato/ -maxdepth 1 -type d -exec ln -s ../apps/terminal.png {}/places/computer.png \;
+	# The scalable directory only contains SVG files, all other sizes are PNG
+	for icondir in ${D}${datadir}/icons/Sato/*/; do
+		case $icondir in
+		*/scalable/) ext=svg ;;
+		*) ext=png ;;
+		esac
+		ln -s preferences-system.$ext ${icondir}apps/preferences-desktop.$ext
+		ln -s file-manager.$ext ${icondir}apps/system-file-manager.$ext
+		ln -s ../apps/terminal.$ext ${icondir}places/computer.$ext
+	done
 }
-- 
2.43.0

