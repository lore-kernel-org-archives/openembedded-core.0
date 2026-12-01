Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5131.1796103069093163949
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 21:31:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=YdITMpRD;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=6795445c1e=omkarabaji.patil@windriver.com)
Received: from pps.filterd (m0250811.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12K38l1450729
	for <openembedded-core@lists.openembedded.org>; Tue, 1 Dec 2026 05:31:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=PPS06212021;
	 bh=6t3xHDgHGZHQA/ANgJt7dVmH0omEdzy9HTrajN8X1MU=; b=YdITMpRDK9zn
	iQaIViTe2wZII65BwIUB1ZQgtMa40rUKM+Ws94xKXUVkZsvCQwa+QgolzD2HB9hc
	knFQzV2B0Tvsg1bHgksz+zqBhzZfgm/wugbhGJkmsbY1P0pEdj59W+VRV8tiEw7G
	BFApITY5eo+XHtp4BreZ4Y0IRqZ0u60wv1mEJOaA7OEetMNoOYOLYee7EIr9a0V2
	Bf2k+EjT6Y3kijMjE3FwJtL/BdM2PGLyPCF4L6dfaAy16FA0ZjL8i5lYmNMaNU5S
	hDJUKxDPZsQ/zfWozB+1SQsYM0tRKok2TJ/uSpvF+kuGcKCLL6v2Wskfds/b6131
	9GG4jiMQyQ==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022091.outbound.protection.outlook.com [52.101.53.91])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7m5uv2hf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 05:31:07 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wKkng2ENjo5Gr5a5SAAKaXgNgcDfTiWwawTDzthSsfKW60rPsU6EUmz0MpZa2UX8vcRZke21VMs72Igrz0rWgp2EAiyIEaUuLTJpROF6gJEjRF64Gk3AgXjUBaKSB+szvXLwH4Il5B9d0NBd/Kw+5/Z5AxfNp2qEGKQKO7fHq55EJGIEr6DPrsezqdmkId+dvNrOr57fgaxEFCKRk4epzpSG901/Lzn5eg91gZBbVGJFG6rtaTgBTQ13oPpWjhsA21HDB7vmPtQ4zOaxYEyOpFfkB5k7AOVplColpWlLekz8ajd0QRVVnAkDYfyMgzXeCmRXEu7Pbca908lEAkRzJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6t3xHDgHGZHQA/ANgJt7dVmH0omEdzy9HTrajN8X1MU=;
 b=ogWFcT6RvQaGRJKyosDajjYxcKngrMv41xUlGrE95AjMuU3SUKsYrEDnTLT40SSFH0QHd1A28s6I/rdZ77VHqCx1Zcw3G4fY9KsrEZJQiM9JwuC/2iiM3cPeNYIj+ML2Nb8Od2D8qqI2NRwNYUA+tSxE9DCs2M30OPriC3JyGfkmE9voUupZY+UtmwE+ZeRyXHi7Xnsxn4ElUpkvg4Aqlje25vRDmrt3Fz8e2yD0/Vz24gJx8vSc3w9sjBkUYkgoZ+fZcNo6VG4qO4jOqcqiIv0YTps6NWTOlEGp2WDOPC0wSt3b+Hwe2Q5YvYCHUgD2vddMt1XOjoP0TnWXWbBaKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from DM6PR11MB3243.namprd11.prod.outlook.com (2603:10b6:5:e::19) by
 SA3PR11MB7488.namprd11.prod.outlook.com (2603:10b6:806:313::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 05:31:05 +0000
Received: from DM6PR11MB3243.namprd11.prod.outlook.com
 ([fe80::6c83:d3c:7952:3ee1]) by DM6PR11MB3243.namprd11.prod.outlook.com
 ([fe80::6c83:d3c:7952:3ee1%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 05:31:05 +0000
From: Omkar Patil <OmkarAbaji.Patil@windriver.com>
To: openembedded-core@lists.openembedded.org
Subject: [blacksail][PATCH 8/8] libconvert-asn1-perl: fix CVE-2026-131877
Date: Tue,  1 Dec 2026 11:00:31 +0530
Message-Id: <20261201053031.3542039-9-OmkarAbaji.Patil@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: f4857205-b88b-4c68-4fe8-08df4f6c4b68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|52116014|38350700014|10067099003|260925022911599003|260925021911599003|260925021311599003|11063799006|56012099006|261021121427099003|261009223027099003|261102123227099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: C/WTrc/Qv1V4etKpcjfMvMyphudeN3qUz2+If5tEW8WUhvPOr0EuqDYiqnCFfXaYOaSWA/EgHYeFAGJ6DQKG+sc5kEuxi6jz5qN9z4+5uFlBtK+Vf73KEgtc3zE21FeiAS5UXd9YL4YCmQ4CdZdvtY599qGdLrPom64z1eow3BxJp1AEhdP6pxSmBRTrX0QOeWxZ3gSLhcE6dMcKu8SLABsQ/7hVbtiVNcaXoTwZY1EAWkyD8K+/3eSxWegAAglhJH47v0Wk7FQSSb6/6LTGcx3r0DM0mKXXo0wB0nT8j5IzLPh2G6r8GooVMliwqR/PjYNXvWsjQY6Gf6F82WJMloZV+KxeOGAyYioY0q+aSXi3b6mnnoRJZ8UveTpqxkzxLRbzSdV1ENJ5VN4VsEqn59Rrlq2PB3WxKv9XjaBBAgrmMKL7DCjjblcdKRHVeQqZKB7tYpjOcEy0io/Dn/gNo7pXlrBCWqoXc5XT7rDm72T/7Yq+Bf5rwHF7CS8bM9c4z+YZ/2/FaXxx0zzKwb5CsWVRSt7W6T8X+tG0oyu5VFM4uNnYHgxuJCWv+HiDW+6DIWLBXphqcoamKqdHbVuGPAPqxjaPlf0A5+lyyiirWLtgZ95nqtzxqBn4dNarWP6XBs9lFwJEDZjbC//ySOVBUM9T3Y7RdFCP53iMhU/Xr7rQgPlmqAhtFTe9tmaZB79++WZTWCLkyyEN97Np7xYOm4AjWTQfZc0PJVY8OLl2TLM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR11MB3243.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(38350700014)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(11063799006)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?w1lFP9lANnPNiVz5JIqudWHzu2e3QjkcTMAqXFNyPYJsj6qa0e3B9QMf+VTW?=
 =?us-ascii?Q?CAUjpRO6R1CYBfJbw58BN03tRJmRJYguk27N6YN143OTP8BnesKbOJoQLRLy?=
 =?us-ascii?Q?J5wx0LEqA0+gY4wVXSI34lhuVWvCZkYEvDJocAbpbr+LcOSTF5zZDf3JLpbN?=
 =?us-ascii?Q?MbnDhUQU9TwbrWTjhGyBU+6wMqdV4DTUurBVKQxfzLrVp0uniBcHF7tSEAj7?=
 =?us-ascii?Q?Beojm/ep7oee5iW/QgVunE7QPGdaAJV7hY3FtscZLM6OI8VQNXv6uIxwCmS3?=
 =?us-ascii?Q?TiJ+t1g+bh1jx7rQ4xm35K9TpkC2bQak7FlkLmHnoWqrtqyr2p6n/REwgecL?=
 =?us-ascii?Q?71JOEl1GIFp2Je8Cx/rF9N2uRjWrpqUXiYB5lmpyK771y/15RW7duuK3hGnp?=
 =?us-ascii?Q?XD4/lpPo1sy7BFOrNtGBfIJ0j+sYP2+M+nMWSsQYQaNoFiZbWXVhzsuVDJJP?=
 =?us-ascii?Q?58vBFLwkoafAzwPwAH0o3/LnZfZ7XnIWvTE3PVCqUEot2VZfzQ8s24FKFvOq?=
 =?us-ascii?Q?6vVoNvr4j8ysnE82NFXp+6fXhGc4YcNGTU+OSn6Wz9Cn/sIWwoiauCzEJaWj?=
 =?us-ascii?Q?fV0fJatUtSotNyrlLApAP8PKJyspEFMpuat8dHzAR72Hdm2saaHNJ8WCGI95?=
 =?us-ascii?Q?p4vb+9E1DlxzEX2Xa4Fb7dVugWo/9KUglLX3uc0pSOr/tC8gNzYBOASk0kP/?=
 =?us-ascii?Q?s8boWxUKgmNEzYG0L7Y9Jl7eyroriw257a+/ZnDKph1L73wrJSn6en4EgZPi?=
 =?us-ascii?Q?2FFMemAjWVElMGmkzPEUU1QPsKCsmPTYsTA8rL0BaDeRrHVKlcDXBj/nbxxM?=
 =?us-ascii?Q?PeqHKrhG3C0Ghh0vRo4j7klaEEZIeoc2UdXQyjQiUkrjV/2SKOpuKGaOZsU8?=
 =?us-ascii?Q?eR/8z8xnDNOO2snD7oPJH1Sx74J/gqFMiGRXvGriX+VTzurCorcM+xSXnxgT?=
 =?us-ascii?Q?kIGCdMUhwl830f+94wWYhHznSVP4gJf/1veKzEA1ncdu2cbrPeoeQsoluj/d?=
 =?us-ascii?Q?4R31axNgb4DmlJjwKEV3K2f5hSkQSSu9bKAbBEFFcixKXKvBPRYHVqcePSWm?=
 =?us-ascii?Q?S1F3LtK57jxnTqw1RMW10zzWuAp52o9qwqm2t1Zv3W5AGEK5LRGiJFvaRM5P?=
 =?us-ascii?Q?BseGiQkW78QPl78cIVU25vHbLRXTRtrDRIl3m2FpTlBEDKyOFkuCELSk7Nej?=
 =?us-ascii?Q?ptz2jzANQ807+CxPlkcunno0VPl1O/IeaPGN1kkge4xbVUyWRKfpAySsxWjz?=
 =?us-ascii?Q?l6wAMkXRtUoH0MmFWqAc3mwLeQnzp+r1YWXjKceWjkSBbkj0wbQl3PP+qpvr?=
 =?us-ascii?Q?ChP6iqz5DaUp2bbJBn4FvcKhx4x2aQD8eeTsgJLCZVBNOnmKBvFciWxJ/rXq?=
 =?us-ascii?Q?TKqTgYL365m9TzznTgH8xXXtn1gk/lnfk+5yNgyd5T6tWTDcHfUXZu6GzJSg?=
 =?us-ascii?Q?VSIZroBWQHPcm+e+cIUbnF55zLGp4ungK4SCgsiw7FEgDnaGco15YgqLwGPA?=
 =?us-ascii?Q?A9vx3EUDfIjfZTw9SkBozxKNwdayhVKPXkwQb4UyRy7i0MvS6ZmCz9mimPOn?=
 =?us-ascii?Q?dOh+bICboQHqnAqqxwwXv3yU9LDUPz0AqkcnyaNESVpaMeJ04XT1cW3++cnE?=
 =?us-ascii?Q?iOkJR9SCajnOyQfwccfwsoGX7QrLylFvENX8jH+8/F1sZzjRTVau9Mo4q0Us?=
 =?us-ascii?Q?LZxefCTK+rpYfacOjYv1Ja6STR/s+sj7iY9gKFR796JWPuASYk19cR4sYErN?=
 =?us-ascii?Q?fZ9671BIuAt/Do2njEcY6zdj7h4nn/g=3D?=
X-Exchange-RoutingPolicyChecked: CuOE98QvbKl3JAhi4BIdpvX/rQLRoB7M8AH0r8VZKUppk8bZv6t6RITXbZBhhuuCmFLl6utfT9U5WDfYe1/SYxM95YDSqwyDJ0YjiVS3UVpD9e9iUEMkWMj2Sa0DdLjPxmxSP382zC8Z9bl35ieMIUzAwkw4cRu6fdGK5uhp2UjIwITdNOQ/3fGp3CL12pgqqwwo3ySQjtfWP1CJXEPXJnoZseuHPcgi+GrD2PN774UnYjJtcDGDxxNXJe6Gq9jIOFd2osSO7XD7hQTCE5B9GbnzSFfXstr8pHadW//4X3e5/LEV7hJq2nHutFQZxEs1O5ypw7xBcMT3zlsPQcnZ9w==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f4857205-b88b-4c68-4fe8-08df4f6c4b68
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB3243.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:31:05.4779
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YUAiLn/SyicF9yK/+8CmUGE8O0G4OVuHQ/6XTVdV2eUWEhiM9VW1x8QG+VsWvxwRhJyT8Pybw8UrGcxcmCwSN/62f+9K2UZUcN0p9J46Rds=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7488
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfX4X2D9F7b4UKe
 rQgIJQYcQHAv7ZY6igeT7PeqO03vHeV6inAZjxInNq8dAhlE43JA3ji35ovT72stp1bDIoDh2Gt
 DDbOKKT+vhbNnbLF9dvWkzkqeUKhaOXIQBzArR3rwLzmCpOqMCQ1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfX7BLKD00EUl+9
 DkBmwjp8gkGR+ppNz2aQyko8McZ9JhBbqGdwzZ3YGBby2lrtyWuiFzctThWT8RMEsnIWSkdfah6
 IHCWW45mJNnEZFdxjw6gZ6Li3z1b8M9sfFruBHX1zl4vG4fpLTe22oj3oZcssxemvxCODkbZv6b
 zSouCchQU5E93M6vx37bfOqoubwzU/b1zMVCRjJ8HlodLF7yMjMjbs9z/ibIpwE5a12U1KjfDSb
 DV6488OmZ4QDS9FW9NEjRaFXaYMi6DlXtk4Iy9URWB/jS7v9qOfKuIcaOjHdSWC73L2GcWHsYPZ
 RFTypiIwqkuiKZdj1ivysoFSggYBUdXErAgrCWGVP/CpQiLaiL1gzJYDIq0guBMbYQcOUbFXOIi
 DFrxFfaitHYoI8DFf7khMbA7dBz9ZJI0XBieDP61plSYWk1EE6G/QkEnQ/ngREE4cf94O789mk6
 asVuLiTn6M0JmVSPiBA==
X-Authority-Analysis: v=2.4 cv=b5YncdGx c=1 sm=1 tr=0 ts=6b0e5b9b cx=c_pps
 a=Xsn+9nYcq8ItZ5QxXIZu4A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=klDOsUkWDRETUCZYPvoE:22 a=PYnjg3YJAAAA:8
 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8 a=pGLkceISAAAA:8 a=tur_Ltz9aGPhrhRrcaYA:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: 7JS_AbZPjkRkS1QKmwvtOAJYzlx08lLc
X-Proofpoint-GUID: 7JS_AbZPjkRkS1QKmwvtOAJYzlx08lLc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010021
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 05:31:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251674
Content-Type: text/plain; charset="utf-8"

Convert::ASN1 versions before 0.37 contain a flaw
in OBJECT IDENTIFIER (OID) encoding and decoding
that can lead to CPU exhaustion (DoS). A specially
crafted OID with an excessively large arc value can
trigger expensive processing in Perl's pack "w*" or
unpack "w*", causing excessive CPU usage and potentially
impacting application availability.

Reference:
[https://nvd.nist.gov/vuln/detail/cve-2026-131877]

Upstream patch:
[https://github.com/cpan-authors/perl-Convert-ASN1/commit/805a7ee7d6c01a7dd6e0479fabcaadd7f9116e70]

Signed-off-by: Omkar Patil <OmkarAbaji.Patil@windriver.com>
---
 .../CVE-2026-131877.patch                     | 216 ++++++++++++++++++
 .../perl/libconvert-asn1-perl_0.34.bb         |   1 +
 2 files changed, 217 insertions(+)
 create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-131877.patch

diff --git a/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-131877.patch b/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-131877.patch
new file mode 100644
index 0000000000..6b8da07d23
--- /dev/null
+++ b/meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-131877.patch
@@ -0,0 +1,216 @@
+From ed9b6afffccd7f24b0bb93fff983065eb9508f2a Mon Sep 17 00:00:00 2001
+From: Timothy Legge <timlegge@gmail.com>
+Date: Tue, 17 Nov 2026 22:31:03 -0400
+Subject: [PATCH 8/8] Fix CVE-2026-131877 Limit OBJECT IDENTIFIER arc size to
+ prevent quadratic
+
+_dec_object_id passed the content straight to unpack "w*", which
+converts each arc to a decimal string in time quadratic in the arc's
+length. A single 80KB arc took about 10 seconds to decode and a 1MB
+arc would take around half an hour. _enc_object_id had the same cost
+through pack "w*" for an arc given as a very long decimal string.
+
+Add a max_oid_arc_len option for decode and encode, in encoded bytes
+per arc, defaulting to 32 (224 bits; a 128-bit UUID arc needs 19).
+ASN.1 puts no upper bound on an arc, so 0 disables the limit and
+negative values are rejected. On encode the limit is applied as a
+digit count that always fits, so the encoder cannot produce an OID
+the decoder refuses at the same setting. RELATIVE-OID shares both
+functions and the option. Document it in the pod and add
+t/28oid_arc_limit.t.
+
+  $asn->configure(decode => { max_oid_arc_len => 64 });   # allow up to 448-bit arcs
+  $asn->configure(decode => { max_oid_arc_len => 0  });   # no limit (not recommended)
+
+CVE: CVE-2026-131877
+Upstream-Status: Backport [https://github.com/cpan-authors/perl-Convert-ASN1/commit/805a7ee7d6c01a7dd6e0479fabcaadd7f9116e70]
+Signed-off-by: Omkar Patil <OmkarAbaji.Patil@windriver.com>
+---
+ lib/Convert/ASN1.pod        | 25 ++++++++++++
+ lib/Convert/ASN1/_decode.pm | 14 +++++++
+ lib/Convert/ASN1/_encode.pm | 12 ++++++
+ t/28oid_arc_limit.t         | 81 +++++++++++++++++++++++++++++++++++++
+ 4 files changed, 132 insertions(+)
+ create mode 100644 t/28oid_arc_limit.t
+
+diff --git a/lib/Convert/ASN1.pod b/lib/Convert/ASN1.pod
+index e52d8b9..87e18cc 100644
+--- a/lib/Convert/ASN1.pod
++++ b/lib/Convert/ASN1.pod
+@@ -137,6 +137,19 @@ limit.
+   $asn->configure(encode => { max_int_len => 4096 });   # allow up to 32767-bit
+   $asn->configure(encode => { max_int_len => 0    });   # no limit (not recommended)
+ 
++=item max_oid_arc_len
++
++Maximum size, in encoded bytes, of a single OBJECT IDENTIFIER or RELATIVE-OID
++arc before encoding is aborted with an error. ASN.1 places no upper bound on
++an arc, but the time to encode one grows with the square of its length.
++Defaults to C<32> (224 bits; a 128-bit UUID arc needs 19 bytes). The check is
++made on the number of decimal digits, so an arc within a few bits of the limit
++may be rejected. Set to C<0> to disable the limit; negative values are
++rejected as invalid.
++
++  $asn->configure(encode => { max_oid_arc_len => 64 });   # allow up to 448-bit arcs
++  $asn->configure(encode => { max_oid_arc_len => 0  });   # no limit (not recommended)
++
+ =back
+ 
+ Decode options
+@@ -198,6 +211,18 @@ Set to C<0> to disable the limit; negative values are rejected as invalid.
+   $asn->configure(decode => { max_depth => 256 });   # allow deeper nesting
+   $asn->configure(decode => { max_depth => 0   });   # no limit (not recommended)
+ 
++=item max_oid_arc_len
++
++Maximum size, in encoded bytes, of a single OBJECT IDENTIFIER or RELATIVE-OID
++arc before decoding is aborted with an error. ASN.1 places no upper bound on
++an arc, but the time to decode one grows with the square of its length, so a
++remote peer could otherwise consume unbounded CPU with a single large arc.
++Defaults to C<32> (224 bits; a 128-bit UUID arc needs 19 bytes). Set to C<0>
++to disable the limit; negative values are rejected as invalid.
++
++  $asn->configure(decode => { max_oid_arc_len => 64 });   # allow up to 448-bit arcs
++  $asn->configure(decode => { max_oid_arc_len => 0  });   # no limit (not recommended)
++
+ =item null
+ 
+ The value to decode ASN.1 NULL types into.
+diff --git a/lib/Convert/ASN1/_decode.pm b/lib/Convert/ASN1/_decode.pm
+index 0450471..9cdf1fd 100644
+--- a/lib/Convert/ASN1/_decode.pm
++++ b/lib/Convert/ASN1/_decode.pm
+@@ -351,6 +351,20 @@ sub _dec_object_id {
+ # 0      1    2       3     4     5     6
+ # $optn, $op, $stash, $var, $buf, $pos, $len
+ 
++  # unpack "w" is quadratic in arc length, so bound each arc first
++  my $max = exists $_[0]->{decode_max_oid_arc_len}
++              ? $_[0]->{decode_max_oid_arc_len}
++              : 32;
++  die "decode: max_oid_arc_len must not be negative\n" if $max < 0;
++  if ($max) {
++    my $oid = substr($_[4],$_[5],$_[6]);
++    # every byte of an arc except its last has the high bit set
++    while ($oid =~ /[\x80-\xff]+/g) {
++      die "OBJECT IDENTIFIER decode error (arc too large)\n"
++          if $+[0] - $-[0] >= $max;
++    }
++  }
++
+   my @data = unpack("w*",substr($_[4],$_[5],$_[6]));
+   if ($_[1]->[cTYPE] == opOBJID and @data > 1) {
+     if ($data[0] < 40) {
+diff --git a/lib/Convert/ASN1/_encode.pm b/lib/Convert/ASN1/_encode.pm
+index b1c0adb..335f3ec 100644
+--- a/lib/Convert/ASN1/_encode.pm
++++ b/lib/Convert/ASN1/_encode.pm
+@@ -190,6 +190,18 @@ sub _enc_object_id {
+ 
+   my @data = ($_[3] =~ /(\d+)/g);
+ 
++  # pack "w" is quadratic in arc length, so bound each arc first
++  my $max = exists $_[0]->{encode_max_oid_arc_len}
++              ? $_[0]->{encode_max_oid_arc_len}
++              : 32;
++  die "encode: max_oid_arc_len must not be negative\n" if $max < 0;
++  if ($max) {
++    # any arc of this many digits fits in $max bytes: 2.107 < 7 * log10(2)
++    my $digits = int($max * 2.107);
++    die "OBJECT IDENTIFIER arc too large\n"
++        if grep { length > $digits } @data;
++  }
++
+   if ($_[1]->[cTYPE] == opOBJID) {
+     if(@data < 2) {
+       @data = (0);
+diff --git a/t/28oid_arc_limit.t b/t/28oid_arc_limit.t
+new file mode 100644
+index 0000000..4de1b30
+--- /dev/null
++++ b/t/28oid_arc_limit.t
+@@ -0,0 +1,81 @@
++#!/usr/bin/perl
++# OBJECT IDENTIFIER and RELATIVE-OID arcs are limited in size, because
++# pack/unpack "w" take quadratic time on a very large arc.
++
++use strict;
++use warnings;
++use lib 'lib';
++use Convert::ASN1 qw(asn_encode_length);
++BEGIN { require './t/funcs.pl' }
++
++print "1..28\n";
++
++sub tlv { pack("C", $_[0]) . asn_encode_length(length $_[1]) . $_[1] }
++
++my ($asn, $rel, $ret, $enc, $t);
++btest 1, $asn = Convert::ASN1->new;
++btest 2, $asn->prepare('o OBJECT IDENTIFIER') or warn $asn->error;
++btest 3, $rel = Convert::ASN1->new;
++btest 4, $rel->prepare('o RELATIVE-OID') or warn $rel->error;
++
++# --- 5-6: ordinary and UUID-arc OIDs still round-trip ---
++for my $case ([5, '1.2.840.113549.1.1.11'],
++              [6, '2.25.329800735698586629295641978511506172918']) {
++    $enc = $asn->encode(o => $case->[1]);
++    $ret = defined $enc ? $asn->decode($enc) : undef;
++    btest $case->[0], $ret && $ret->{o} eq $case->[1] or warn $asn->error;
++}
++
++# --- 7-9: a huge arc is rejected on decode, quickly ---
++$t = time;
++btest 7, !defined($asn->decode(tlv(0x06, "\x2a" . ("\xff" x 60_000) . "\x7f")));
++btest 8, ($asn->error || '') =~ /arc too large/;
++btest 9, time - $t < 2;
++
++# --- 10-11: a 32-byte arc decodes, a 33-byte arc does not ---
++btest 10, defined($asn->decode(tlv(0x06, "\x2a" . ("\x81" x 31) . "\x01"))) or warn $asn->error;
++btest 11, !defined($asn->decode(tlv(0x06, "\x2a" . ("\x81" x 32) . "\x01")));
++
++# --- 12-13: RELATIVE-OID uses the same limit ---
++btest 12, !defined($rel->decode(tlv(0x0d, ("\xff" x 60_000) . "\x7f")));
++btest 13, ($rel->error || '') =~ /arc too large/;
++
++# --- 14-16: a huge arc is rejected on encode, quickly ---
++$t = time;
++btest 14, !defined($asn->encode(o => '1.2.' . ('9' x 80_000)));
++btest 15, ($asn->error || '') =~ /arc too large/;
++btest 16, time - $t < 2;
++
++# --- 17-18: a 67-digit arc encodes and decodes back, a 68-digit arc does not ---
++my $oid67 = '1.2.' . ('9' x 67);
++$enc = $asn->encode(o => $oid67);
++$ret = defined $enc ? $asn->decode($enc) : undef;
++btest 17, $ret && $ret->{o} eq $oid67 or warn $asn->error;
++btest 18, !defined($asn->encode(o => '1.2.' . ('9' x 68)));
++
++# --- 19: RELATIVE-OID encode uses the same limit ---
++btest 19, !defined($rel->encode(o => '5.' . ('9' x 80_000)));
++
++# --- 20-28: the limit is configurable through max_oid_arc_len ---
++my $arc33 = tlv(0x06, "\x2a" . ("\x81" x 32) . "\x01");     # one 33-byte arc
++my $oid68 = '1.2.' . ('9' x 68);
++
++my $cfg = Convert::ASN1->new;
++$cfg->prepare('o OBJECT IDENTIFIER') or warn $cfg->error;
++
++$cfg->configure(decode => { max_oid_arc_len => 64 }, encode => { max_oid_arc_len => 64 });
++btest 20, defined($cfg->decode($arc33)) or warn $cfg->error;
++btest 21, defined($cfg->encode(o => $oid68)) or warn $cfg->error;
++btest 22, !defined($cfg->decode(tlv(0x06, "\x2a" . ("\x81" x 64) . "\x01")));
++
++$cfg->configure(decode => { max_oid_arc_len => 0 }, encode => { max_oid_arc_len => 0 });
++btest 23, defined($cfg->decode(tlv(0x06, "\x2a" . ("\x81" x 500) . "\x01"))) or warn $cfg->error;
++btest 24, defined($cfg->encode(o => '1.2.' . ('9' x 1000))) or warn $cfg->error;
++
++$cfg->configure(decode => { max_oid_arc_len => 8 }, encode => { max_oid_arc_len => 8 });
++btest 25, !defined($cfg->decode(tlv(0x06, "\x2a" . ("\x81" x 8) . "\x01")));
++btest 26, !defined($cfg->encode(o => '1.2.' . ('9' x 17)));
++
++$cfg->configure(decode => { max_oid_arc_len => -1 }, encode => { max_oid_arc_len => -1 });
++btest 27, !defined($cfg->decode($arc33)) && ($cfg->error || '') =~ /max_oid_arc_len must not be negative/;
++btest 28, !defined($cfg->encode(o => '1.2.3')) && ($cfg->error || '') =~ /max_oid_arc_len must not be negative/;
+-- 
+2.40.0
+
diff --git a/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb b/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
index 8c40d06caa..146cf212a6 100644
--- a/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
+++ b/meta/recipes-extended/perl/libconvert-asn1-perl_0.34.bb
@@ -13,6 +13,7 @@ SRC_URI = "${CPAN_MIRROR}/authors/id/T/TI/TIMLEGGE/Convert-ASN1-${PV}.tar.gz \
 	   file://CVE-2026-126819.patch \
 	   file://CVE-2026-126956.patch \
 	   file://CVE-2026-131868.patch \
+	   file://CVE-2026-131877.patch \
 	   "
 
 SRC_URI[sha256sum] = "a628d7c9d390568fb76359975fa03f626ce57f10dc17980e8e3587d7713e4ee7"
-- 
2.40.0

