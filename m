Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5126.1796103063670719158
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 21:31:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=NKB0sAxH;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6795445c1e=omkarabaji.patil@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12J5qo1631591
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 21:31:03 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=PPS06212021;
	 bh=47ZkBULorpSwwvZmC0hzPAF3u4KHHDUdhjNGfxy4GAg=; b=NKB0sAxHlz3B
	Rm+Gcs0FpGAzulgttRW8vUi3WgaBhb6kWh95h03j/zSX0WxkAfAx2LtmWyir5/8f
	8tVN0yn7S9mjfPE+eImRkzpilxWXEVtOvL68NKXWlCXNpagxpqe7zjTr3/oqRDAu
	R/UZrk7OEwVzu69D9yKoomM4Yh7pO4lTO/1uPcnCC+dDwDSsMMp9rY8WuxWeuyZi
	MP2qykOXyhR1QmA1AcVPIa23ee0XorMN4ukfV8G0dtYUGARM+v+wUfn/VWePypw1
	aKp3eUmj8SmURm8v1zMzy8aDNVNr7AdubLI27ECU8RcHwpY1E68FKINrUiN5/STm
	4DgClg4UyQ==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022081.outbound.protection.outlook.com [52.101.53.81])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7ybhumvg-3
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 21:31:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kNzoikpf4uizJq5TOlEGhdCJrRCg+L7iLjxq/28+T1DaK3Wq1q7hQEu8wjVVIVbkRJukMhwYVWClwZB5SLsJXnP36nlcNyou7c5McY4oYyC+oMHNZ4iQfAopYfIdmU5izWsfOGPeHC7/WjbskvjKSBEIn7QXzVDHmQY231GaZqFjgDY+MNu9IwQBxbR57zrRSB6WzMyC/HTZUWJMP9MEI8p/AdyvnO8eV9aN8/IYrD7uqEJWxkSOiYg10oTys0qpRBGD9sXkvqDbT5E/B+Zwg/3UcoXEmf6ZO8NAeT6mUPD5LwhbQ2+bqnL9AtQqXNtAcBFwaQRKH8KElviVOo8Biw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=47ZkBULorpSwwvZmC0hzPAF3u4KHHDUdhjNGfxy4GAg=;
 b=Z2fLs5TeBWS218Yq0sdjAF9RRLuSsmFE1iqYRrpqf/Z6URIOwKJYc3U8/d1h+pxgzMhOc9WzMyaIeZQsQFAg7Er+GefLSUehdGiAPXRFtsep9VV7MU+8lUMz17jyeR8mr9FTMv2WvnxjZuUGyYdLwTpcrsb3DaJiHMVCw+MF+ToBqgJFOSkX6EnVOzKDsmFuiafGxKMk7y1XzpZJms8Y94FFfXLRoFLM7XrPNBEGiSRY+ymIAXA1oUiYtGVoULUjxJcByjkwZGzPBmDXdjE7Jr97wFNX2x75i/fmLcM6LB2/pynM/VbuvJPyfDTs2chuHO3q96D44i3wxawh07VQww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from DM6PR11MB3243.namprd11.prod.outlook.com (2603:10b6:5:e::19) by
 SA3PR11MB7488.namprd11.prod.outlook.com (2603:10b6:806:313::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 05:31:00 +0000
Received: from DM6PR11MB3243.namprd11.prod.outlook.com
 ([fe80::6c83:d3c:7952:3ee1]) by DM6PR11MB3243.namprd11.prod.outlook.com
 ([fe80::6c83:d3c:7952:3ee1%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 05:31:00 +0000
From: Omkar Patil <OmkarAbaji.Patil@windriver.com>
To: openembedded-core@lists.openembedded.org
Subject: [blacksail][PATCH 5/8] libconvert-asn1-perl: fix CVE-2026-126819
Date: Tue,  1 Dec 2026 11:00:28 +0530
Message-Id: <20261201053031.3542039-6-OmkarAbaji.Patil@windriver.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261201053031.3542039-1-OmkarAbaji.Patil@windriver.com>
References: <20261201053031.3542039-1-OmkarAbaji.Patil@windriver.com>
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SE2P216CA0205.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c3::12) To DM6PR11MB3243.namprd11.prod.outlook.com
 (2603:10b6:5:e::19)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR11MB3243:EE_|SA3PR11MB7488:EE_
X-MS-Office365-Filtering-Correlation-Id: 43571633-1999-42c6-02a8-08df4f6c487c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|52116014|38350700014|10067099003|260925022911599003|260925021911599003|260925021311599003|11063799006|56012099006|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003|13003099007;
X-Microsoft-Antispam-Message-Info: Kk5S+jnoiXPhDgaHnRMy/DlLlmrPReKlaq6wg9mXecrc6Zceeor60qsmmMW1688rF8sgELLqdQ3qBPSGRVvmTZ2l4VNalnNJqYWbFX3UKhBLEqvjK97UGuIBa1y5tIkWRfXebF4nO85UPZMFPddA1AKdnxOLtvutF3t5gQuebaJaQp+ZXnaeJPITOiLJ80UAljKI/kuVFhxzg41Rb0RDlO3MvoyxcH/WmuFSVyN9I3n5L0Ycfd6TZ3/TDRZCbTr8oYyEfGOXpC6wfWpWMeb7BGcqRjrGlcN6jv9hja6v+RKiGjRy0m7ZMCB26+6Fh0Y2z2Olk7FD74RSe7HNn4psnrNeVCmTwIJRSKkxWMkrgd9myfZwQ36ckCophaB4mzyMHRzQbInppIXpFoWPjCG3EoqS+Li9UKy73qHdpOwHaDQBJEMQfXeXEsNDwRlkPbEzbqANvL7k6eVwpWXZLNIvwm2rplhiXThoimV9MUH3R4oeMdCSlKwUJJmDumwMJ8IQ4wYHK2+4tgMsN7E6UmF93pcZHduetqhnohFVrOVncS5iqzEU37JdYKanur6KBUAhagCmlXcQAUO8nhx3VREzXEq3CVE5jcI0qfhJE7y8wxj8/3STTAI3uOq5YM2l13dVfP6LqLpxYOgDra8u1guXc3G2YWlRgmC4gxj39hXYh0JSXaaORD9XDYtDn5Ezz9Hlc+vMI0i8AuF6ROKvlaFkIk9xUcL2XMpCcczGjcQKUjw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR11MB3243.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(38350700014)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(11063799006)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?szD39KBgZdDDAbdM5XQplWTxqVijF1mpX41kCar1fGt4vFNPo6n8fJhwHa/0?=
 =?us-ascii?Q?81+6Zvvh4wOKFR3KfIn3xT1gUI5neapLQMoyEPGstb9sJGzF18tJJS9jysM0?=
 =?us-ascii?Q?h1z8aTQ64XXtpDpJeFLeoLIEdUA5hnnNJ7hxzFOrvhH1fjr4NehB84uv5L+Y?=
 =?us-ascii?Q?eMPAXFBL2eEyy9S5u6aj2nTWHgzBgkndtjwzKzoXqpGgiB40FIawEbgW3/3l?=
 =?us-ascii?Q?eBCilSY7UrbCZLkuWjUEjfCcTHeshuNZaBUun6VaGodcXMHomQckhLfGyU5D?=
 =?us-ascii?Q?51hq+hxv7xpGlnsMgRLYozcutsVrCt2gJE0pwS1NH9T2OysQRXoVAqP2N57v?=
 =?us-ascii?Q?cSfw1AHTWG98iIKm3UqhgSk3Xi+7FzqhdqBU+qKtlwDacsyKLPiWES0/avgV?=
 =?us-ascii?Q?J2Kb6ZahHvrUsLubLcFnUE8TWNzsdAJJB6Uryl2hrVAL9nq1BuTtffvVFlxu?=
 =?us-ascii?Q?cH+P8Qc8egVdJD4B8DIgTwsRw3dd663xrqzhvKKtzSQ9OrvYyCmS9DtPLkf0?=
 =?us-ascii?Q?+W7RiRyo+Bjh8j+mDtGFlPCcIHFC2tSRqcWI7ixr6QfWJT9vZXAs9TePKEA1?=
 =?us-ascii?Q?L6xg+iIbdT3l4SD9xRnfIujHG38UeCLFKw2RwPeLzPMw+Dg0jWxyh79Q4u8E?=
 =?us-ascii?Q?+poVRBL4szmS+1g3HCjsv4yvSCZAOgCHqGs8o3lMrCOqzyW8w6J5zGpTpits?=
 =?us-ascii?Q?+vDkKUErs0ztO2BBeP6OAxiurFl99sXqlupESQdhr3wWy93a5v8iCeM3xMnz?=
 =?us-ascii?Q?E241GcJn+IJuyhFnOj/m7jf/iALZJq4JxTPgObQfUimmmj+kjh49mpzbYgIK?=
 =?us-ascii?Q?aera2jZ23jD8pqth4byGTZuplc1/9PLzOH8Es78WHog4pPNCdDUs5Qvbc+j2?=
 =?us-ascii?Q?LkOpwVUjJssXmaQ7mrPTqtRUSA/N3Ls0tSDzZwr+blpMqzDpkcpJtvpVa88C?=
 =?us-ascii?Q?rm1wFRgSZ+3ioj18scfbpSoOmH5yyUb5NKCJ97OGaxRIBfEI78ug1HNPIva6?=
 =?us-ascii?Q?NB+cvjYs68JzWyAxSb7PHdMx3toMB5sfXwczMXkJfUO+9FUfL6OhoO+qKqww?=
 =?us-ascii?Q?FsXSFTWSsBX7WMKbsYCcuVRBtBAkf3TUusdZUmDVukS29ckbjmT7PqG2SEE4?=
 =?us-ascii?Q?ErpLORfrKDbYt2+9H7hRS3XTCn4oSSRduuQYp9K1NStxGvr4GWlEwu7ELNqd?=
 =?us-ascii?Q?lqUWIj3WU33JQt6udAp2xIVrR2JnZiKzJmF4wi42Vny6w6DB+Ix9X+wAkShY?=
 =?us-ascii?Q?05F6I1Ysy5NWyBQ4C8GnsS903ttUiGOS+fwR+qftxckvtvtIU48RuIY1JSO9?=
 =?us-ascii?Q?EoQ24C1n9QxVhXNdzDMG4Dcbn/Nsj107i/+iGCGSyJoPWQDZ18gjD4jkC+rl?=
 =?us-ascii?Q?2ijBkD5PFmcoOdeXwmfctLzk9yBry73GYIwoKMepuzt35Y868jxxfQhzqQZJ?=
 =?us-ascii?Q?q58d+s2GZiXCA/98TsGW7olklMT37+g5WQT1vNu628QifNN1R24L1exTP49H?=
 =?us-ascii?Q?0RqDpXDLwy+IpKgulfkAupqpacDzQog6qQaJ/aRMLRYx3GxD5JnCnUMze4b0?=
 =?us-ascii?Q?JE23HCpOon1GDLacZ9UhGYPi1qTS6+TYa5JRh8PYlKYOFCYxcOQ8/iNXVOOV?=
 =?us-ascii?Q?R5ElkzRGP4lE6t7z7qxNN0tgy7nVzH85tvCu9pgy+zuAvBY9Ep9fb3WI7elV?=
 =?us-ascii?Q?4g9cFSjaQN2yNmi5tVk+8bjsFrMsR3O6vUsYA3JyKlFfKrfORpDSs9qeV4q6?=
 =?us-ascii?Q?CbVCmguZYe60q/xcOFK/8/Nghlv6+YE=3D?=
X-Exchange-RoutingPolicyChecked: MYxMR8DbY3vQSNvl+3PW5HU4hCl0yyvaretgT2lkVy4q18ovh+hU9T7KUsTK6B9ImGX331Zy4gHuz1NVLC5kdKcC/nwJ0gDhTOldEXUvN9MkgKWNqATUL0usR5T8CNqBIzp6EwWGQ/yz8uaHKNl9Z6pox2VFQY2TEgufmMe38+BSWrsWQmSWAEGgVUTedlA0LH0mI+OwoyONMAnD5O3s4ADR8i0aAEisTC0BxlyBORUAHDIkyhGb+pOXbJ2KL86pTR0GFNTOarECPKzqtj0RxSmtGk3qxESH+nW8noDF2NAy9y/D3aEF+tv+Lsk/WPf7qk6UlSlD06uQZZuJLVmLIg==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43571633-1999-42c6-02a8-08df4f6c487c
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB3243.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:31:00.4190
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: haSl9WuxSkdTbXg/VVlRpnBqUOF0st3ReMiN9auPFa+rVNBfpUACeje1IoBaO5n6vqKiUjnPWx5+H5PrFG1OuN2DGkMLwQtkuifRfwemKFU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7488
X-Authority-Analysis: v=2.4 cv=TbEDJhQh c=1 sm=1 tr=0 ts=6b0e5b97 cx=c_pps
 a=MVTdNaybHAW3nHwJGrV5wQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=PYnjg3YJAAAA:8
 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8 a=pGLkceISAAAA:8 a=Aszx6E9rKxf-qG8e45gA:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: asQ51jeV789O9cZ5aXwWpYJxwBWua3h-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfX7dDzq9ZdXoth
 lu+IJuApjOK9bfso1IfTJlz63FFtjBfzvcMgm6rm4dsJP5DUOpa4oFbc9wT8k+jNzR3rrRLcx/5
 G4CpyhBGohs5vlNgam36r42aKW9QukwET9J+S9hNUFrsn9zwzJRaiQHPrhnDVCfCSqn6CAztajI
 YD+SK2OYUwZZ5XH/1QRtK9D9+eVb08XgOphUmFUunosahgHOJK68g1BN9aHSrUaAbaMA+tOsN93
 TFD2XSYj7rTHOpVxqMLh7U4wxbohOpgD/hjuGOzxJ+zp31E7zQ8zd7OeRV7Qw5GZh0VekQVh/GV
 KZw+NAA/osUv0lGc6/24gysCW3PdmF4px4TlIFTwUvYHWGxxpx5943oIF2ODdAwPBgJtFbRCTH3
 /J1hLC9YtegENzFjbuAT9DbzmjYFPQaCDaJnE6eGV2qQLUOXklIYfJXl4IFFqETXYnKb3TgbXet
 Qv2uW8D6z9Is6oL978g==
X-Proofpoint-GUID: asQ51jeV789O9cZ5aXwWpYJxwBWua3h-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfXwFTJlSmZ2XBN
 9cVO8endxaASS/y86sPVCfkqpOAL/5Pv+ef3hHD4iNxn5mchgYNfON74iBzsRVmY7c6PJBrpuc8
 6KK+h0mT+scOGG9cUDbrMdw9PI4JlfY1hv0V0+u5Iv4K8Sq/8W9k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 adultscore=0
 suspectscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010021
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 05:31:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251671
Content-Type: text/plain; charset="utf-8"

Convert::ASN1 versions before 0.37 contain a flaw in BIT
STRING decoding that can lead to memory exhaustion (DoS).
A specially crafted zero-length BIT STRING can cause the
decoder to copy large portions of input repeatedly, resulting
in excessive memory consumption and potentially crashing the
application.

Reference:
[https://nvd.nist.gov/vuln/detail/cve-2026-126819]

Upstream patch:
[https://github.com/cpan-authors/perl-Convert-ASN1/commit/a369bb1c39061d67454216a6a1d0eae11932806e]

Signed-off-by: Omkar Patil <OmkarAbaji.Patil@windriver.com>
---
 .../CVE-2026-126819.patch                     | 90 +++++++++++++++++++
 .../perl/libconvert-asn1-perl_0.34.bb         |  1 +
 2 files changed, 91 insertions(+)
 create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126819.patch

diff --git a/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126819.patch b/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126819.patch
new file mode 100644
index 0000000000..58d2f2c324
--- /dev/null
+++ b/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126819.patch
@@ -0,0 +1,90 @@
+From 51c154f2922c268bae7498016607776c8b5333bf Mon Sep 17 00:00:00 2001
+From: Timothy Legge <timlegge@gmail.com>
+Date: Wed, 11 Nov 2026 20:42:29 +0000
+Subject: [PATCH 5/8] Fix CVE-2026-126819: zero-length BIT STRING decodes to
+ rest of input buffer
+
+A zero-length content field caused _dec_bitstring to compute a negative
+substr length, returning the remainder of the input buffer as the bit
+string value. Add an early return of ["", 0] for zero-length content, and
+reject unused-bits values greater than 7 (invalid per DER/BER). Add tests
+covering both cases including a 500-fragment constructed BIT STRING PoC.
+
+CVE: CVE-2026-126819
+Upstream-Status: Backport [https://github.com/cpan-authors/perl-Convert-ASN1/commit/a369bb1c39061d67454216a6a1d0eae11932806e]
+Signed-off-by: Omkar Patil <OmkarAbaji.Patil@windriver.com>
+---
+ lib/Convert/ASN1/_decode.pm  |  5 ++++
+ t/25dec_bitstring_zero_len.t | 44 ++++++++++++++++++++++++++++++++++++
+ 2 files changed, 49 insertions(+)
+ create mode 100644 t/25dec_bitstring_zero_len.t
+
+diff --git a/lib/Convert/ASN1/_decode.pm b/lib/Convert/ASN1/_decode.pm
+index 72db28e..3e1978d 100644
+--- a/lib/Convert/ASN1/_decode.pm
++++ b/lib/Convert/ASN1/_decode.pm
+@@ -300,6 +300,11 @@ sub _dec_bitstring {
+ # 0      1    2       3     4     5     6
+ # $optn, $op, $stash, $var, $buf, $pos, $len
+ 
++  if ($_[6] < 1) {
++    $_[3] = ["", 0];
++    return 1;
++  }
++  die "BIT STRING decode error\n" if unpack("C", substr($_[4],$_[5],1)) > 7;
+   $_[3] = [ substr($_[4],$_[5]+1,$_[6]-1), ($_[6]-1)*8-unpack("C",substr($_[4],$_[5],1)) ];
+   1;
+ }
+diff --git a/t/25dec_bitstring_zero_len.t b/t/25dec_bitstring_zero_len.t
+new file mode 100644
+index 0000000..c8ae4d1
+--- /dev/null
++++ b/t/25dec_bitstring_zero_len.t
+@@ -0,0 +1,44 @@
++#!/usr/bin/perl
++# Tests for _dec_bitstring zero-length content guard (F6).
++
++use strict;
++use warnings;
++use lib 'lib';
++use Convert::ASN1 qw(asn_encode_length);
++BEGIN { require './t/funcs.pl' }
++
++print "1..10\n";
++
++sub make_bitstring {
++    my $content = shift;
++    return pack("C", 0x03) . asn_encode_length(length $content) . $content;
++}
++
++my ($asn, $ret);
++btest 1, $asn = Convert::ASN1->new;
++btest 2, $asn->prepare('b BIT STRING') or warn $asn->error;
++
++# --- 3-4: zero-length BIT STRING decodes to empty string with 0 bits ---
++my $zero = make_bitstring('');
++btest 3, $ret = $asn->decode($zero) or warn $asn->error;
++btest 4, defined($ret) && $ret->{b}[0] eq '' && $ret->{b}[1] == 0;
++
++# --- 5-6: a valid non-empty BIT STRING still decodes correctly ---
++# content: 0x00 (0 unused bits) + 0xA0 (data byte)
++my $valid = make_bitstring("\x00\xA0");
++btest 5, $ret = $asn->decode($valid) or warn $asn->error;
++btest 6, defined($ret) && $ret->{b}[0] eq "\xA0" && $ret->{b}[1] == 8;
++
++# --- 7-8: constructed BIT STRING (tag 0x23) with 500 zero-length fragments
++# doesn't cause quadratic memory (mini-PoC scenario) ---
++btest 7, $asn->prepare('x BIT STRING') or warn $asn->error;
++my $frags = make_bitstring('') x 500;
++my $cbs = pack("C", 0x23) . asn_encode_length(length $frags) . $frags;
++my $t = time;
++$ret = $asn->decode($cbs);
++btest 8, time - $t < 5;
++
++# --- 9-10: unused-bits byte > 7 is rejected ---
++my $bad_unused = make_bitstring("\x08\xFF");   # 8 unused bits = invalid
++btest 9, !defined($asn->decode($bad_unused));
++btest 10, ($asn->error || '') =~ /BIT STRING decode error/;
+-- 
+2.40.0
+
diff --git a/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb b/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
index b33663a51f..0525e73e74 100644
--- a/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
+++ b/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
@@ -10,6 +10,7 @@ SRC_URI = "${CPAN_MIRROR}/authors/id/T/TI/TIMLEGGE/Convert-ASN1-${PV}.tar.gz \
 	   file://CVE-2026-126568.patch \
 	   file://CVE-2026-126576.patch \
 	   file://CVE-2026-126682.patch \
+	   file://CVE-2026-126819.patch \
 	   "
 
 SRC_URI[sha256sum] = "a628d7c9d390568fb76359975fa03f626ce57f10dc17980e8e3587d7713e4ee7"
-- 
2.40.0

