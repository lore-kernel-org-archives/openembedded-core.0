Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5128.1796103056671328965
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 21:30:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=H1siIOSV;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6795445c1e=omkarabaji.patil@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12JBM61631655
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 21:30:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PPS06212021; bh=dI5oroqRmHjCWurDVoqg
	HZgE5DV4Br2hoN4dY4CdtbA=; b=H1siIOSVu08aod99xzbQyQdp7zn9t2+OGL02
	dwZfyYhHkxEROQgFS5hbLrdelxbw3CF/nmQymN4KHBt8nhsq2PfOe8j4UmepHGwd
	4SELCFqf2kQ36wA4dc/3GWYibNn6rzSW4NfMRurs8rqoWPk35ii+pKHZ4R0MVHBw
	1UmYSu7vikYUpDcs+JKDGoPMJyNfTKaOBL0kgwgeTa6IiTAiHnavxMXubfZMQc3e
	69CN3gCa3f6/GEkBE8jsvy12tRpulxBMzsp896R7yxZZEldSStqF694gpMNSYbYq
	317TiP1CoC5SAH4Pa8KPtfsE3HYiAmcrgZWRDxzxK8M2qk3I0Q==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022085.outbound.protection.outlook.com [52.101.53.85])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7ybhumv2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 21:30:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CG1gb2sdWOpGVpcy73TAbutaf2Vr5HI40K0heMtsmznXCy3AUykkJGYXH+u8I/3FR/i4n0z1uIF81MqR7iISRS9iEFukxZAXjaz1Dh0mmnOHX3NMCCB2MuItfvRyow3ULK0ECaURZW5g04JWfe1Ea7Ye2r0KgjxYkYAJ+HnWU7SzDfPImF9ABNYSCozcCHv64AieavP1ANL6j1Hwe9skdvHvxkJn4+fLn7YyTMKPDY9QqwseUidZ0nGR+NtuGwl9oAe1hJjcxKMz1QukWRHxzqPVtfVvEPu5eMsN+zvHlpMWKcZvP9hEaNaBovQ6EI305rQ8jawETQiMuN5wtHgTIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dI5oroqRmHjCWurDVoqgHZgE5DV4Br2hoN4dY4CdtbA=;
 b=rrWge2b37kjOXeK8zSMHeHvvlOlAzLSNDVR1O98gXlOoIoCBY19VK5ZWh9jg08Ahi9B/kPkQ4/6QR5xkQpkqZnmOfvvI3/sKFuS9R4oC4rjNQZ30jL2NPHFCWr3/SJva9ysQdiyoqD/5+QN2gxqul1qFbSZUphmW01q/Wa8NPD/X3ZKOoFPOFRUUk+rKwR9SiTMLXcOlmRUqkd71mS3zmLidJGJLmqUSvxi+WqYMVUyN916O5gv2G+zGOUoiI8tLTJbWlMGEPHhTV8m7hdLSDqUpE1d0C5SYPDfeUQDY1oAMYW7Coqx5fTDTrHqCuhI0TvuyjNL09uar2dEwt8Pgnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from DM6PR11MB3243.namprd11.prod.outlook.com (2603:10b6:5:e::19) by
 SA3PR11MB7488.namprd11.prod.outlook.com (2603:10b6:806:313::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 05:30:52 +0000
Received: from DM6PR11MB3243.namprd11.prod.outlook.com
 ([fe80::6c83:d3c:7952:3ee1]) by DM6PR11MB3243.namprd11.prod.outlook.com
 ([fe80::6c83:d3c:7952:3ee1%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 05:30:52 +0000
From: Omkar Patil <OmkarAbaji.Patil@windriver.com>
To: openembedded-core@lists.openembedded.org
Subject: [blacksail][PATCH 0/8] libconvert-asn1-perl: fix 8 CVEs.
Date: Tue,  1 Dec 2026 11:00:23 +0530
Message-Id: <20261201053031.3542039-1-OmkarAbaji.Patil@windriver.com>
X-Mailer: git-send-email 2.40.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SE2P216CA0205.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c3::12) To DM6PR11MB3243.namprd11.prod.outlook.com
 (2603:10b6:5:e::19)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR11MB3243:EE_|SA3PR11MB7488:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d4901cb-fafd-47a3-04f8-08df4f6c43c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|52116014|38350700014|10067099003|11063799006|56012099006|261021121427099003|261009223027099003|261021123027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: meaqzQcTPtc6ZglfMTsGOXjWR0i/wmHDUdhrDIUhC8DmnNtSc5yPwmxe7xwZQ3x++Lcf0+n3oAqmYhI+PJFdEdjSUcKZs/FGEwXFzKzNf8fEJUUsSTMsBVn/e0cZTw2aD1T7IEt3IuHTmu+0ro4dUAJQJtMKlVQctg1inpvnW0TODCs7kaI6dBTra0oT9QFvvPohGzncwQO9+GRkhURfc1bnQyWgdtMvaYqmVuelk80vNua9FLuCX/6d76zWPVyjxG1c5SNMmLKD071Xmm//zoyGlPeIcLUPiu06/1Nu/J6mz0eKYDeaBsmKxokvF3a66doSfpE9iDgbCJNnjVEWj8Wq54YLF84RhACdOXhmZwtiXBouFKBInLoEvcrglvXspZJchZD1pn8rASq0cRrM5pblCnG2fYYSxTRsnWiKPfcrSak5R8BWrbqRCI3lmzll4uYWjAQSpHOtyOmBcmNxDP8q2zawEc7R+ggR0gbIo87vI85dR988v0wP1ECYDTEaBlbr1KjIDRSe3RwjqhCDE1kjLzo7tzVlpSFhq0tguUeZxMHtq0i4aVB5CqBbdyrqNp7UIff1cFfzrplczH/XCLsOahNvoDh5CYgYKzetX/7fUZ6nhljYVUgEu9OTrkOrpWlKPy75drEC1eX3Hk6jZA8Ijbs5q2dQ5gpmVnuGrkbNV97Ahbrn26HIoi+49LvJHNHatFRppNI6EB3PpvIOnpv8/D3IEBn3Zs0o0lYyIOA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR11MB3243.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(38350700014)(10067099003)(11063799006)(56012099006)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(18002099003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?J72ByazGF6yDBAVNrTf8aH1GAhsQ/i6OiTzjVG4kLy/DiieYWEPDMWESMEct?=
 =?us-ascii?Q?NF6tPbW2CPSe9uPGRLH/ndomREC4C7GyU9pgZUMJSiR2KwqrPirsHqA10ibO?=
 =?us-ascii?Q?+YfR9fUU7DXkZ6SnZf5onQsxAaC3ouYvVXcH3FKgqm6VXTkd+MCYBvytQ4HI?=
 =?us-ascii?Q?sIfKcd1CDugiaBPEi9jPjFDoN71C5u7/gthGUcaS7RMcGEi3YHkdaBKWcNDp?=
 =?us-ascii?Q?zAk4NXtCHkj5GnTB/DYmk6/4qCcUZTOpS1b7omf34PLV1aUeLv9AB5NqXmmG?=
 =?us-ascii?Q?sicxXOpWrDxHjUqg9g+jW6NNqoSgLqtN6+Nj0LyHpqBzLU9gEMdO9oIJTdwD?=
 =?us-ascii?Q?ZmeLxSWue7pRP9IGVhp5hxOJPsn/7tXE5r22XDsGD0DFU07Kv3vatvEGx14d?=
 =?us-ascii?Q?Wuky95UfSkN74KQfJzlQjZhXYAKG/fidmYQlDcXIyHAQmIHtUkQlc6OcSk41?=
 =?us-ascii?Q?T5gc4uw3rr/J6audIll4+ILoYp/KucpNg37P/fSXzEdSfOzWDdWJAou1lt3Q?=
 =?us-ascii?Q?RteUBKvnRdZOpULSByjFDsOCeDRkGsonX/mCXPz1ZGfoRqn7F4zb+cu8eRbP?=
 =?us-ascii?Q?MrnmW2B7lOfdnzFN2x7NDePWaow0Kx3u8E5HSmkTixLAyG9vp9VqcpfSc43c?=
 =?us-ascii?Q?qbMPLtEiZUMX3Shwq87zpJeS0W+3vof9iSkotRmf3XHz8w4MCagzxbDD32HL?=
 =?us-ascii?Q?P8+qlZbpfM1Nclv0CbDg61HBH5hpHVgr+9rOxXOFIeUM9umvV9Vj3K2ulk9/?=
 =?us-ascii?Q?Nl6XADMnbLULHrlwkBNZeOXuVv9MHhfwtuhVH0RDCfnrlY6kw5IS1SdKp1wm?=
 =?us-ascii?Q?VMIbXGJQq5zGbeYYVh8cJeeOa26zaFdGfNLGSwi7NU1lqQnsNYfk2ufext5K?=
 =?us-ascii?Q?Ilml29jsrQ1yKAAOzWqDosC5FU/unGoUGHLvyiiAc8m9YV297v5DLaBtR3rt?=
 =?us-ascii?Q?CWlF9Qh57bciGP82/iE3Awl4FwY+932GM8VXRtZ9srJfqu0YwK1n07wqwJGT?=
 =?us-ascii?Q?HS792Hn+2Dy6cjwj+1dslsq3G+mGjx7F8c/8ZQRp27uN7hH0CDLEjFzPOo1r?=
 =?us-ascii?Q?xydcrszymK3sNFsQfxJbtwLdff70f0g77PYkOGAdJpNUHEuWOmUxwBA8vZYN?=
 =?us-ascii?Q?Ewe8Y5A6lIdmN/ENyzBENOM4ZXvFcXsl4zEsFPXk/ZFVKGjADOCqKmeqGwdv?=
 =?us-ascii?Q?vAL6tTW8XPkdTaHTFJdVZvGBRUhSvrSnAbHOmfhA2nbOvWOEy4LcRBhtio3X?=
 =?us-ascii?Q?rXQ07bPIX21kCLaiXFTykKPyJP26NyJYnJGyIhznsAKmubwoTOyXkdgSuXwA?=
 =?us-ascii?Q?WAoetBE2/0PXODpBEMSnFcXU0cwum0IfARo/9L5JxvlyDHvh7xC/LIQqfUc2?=
 =?us-ascii?Q?/h1y9ibyEaKMhaMMem29qTExfp3++PChpuBRZD6gNdVSBN4D19PB766Da+dd?=
 =?us-ascii?Q?oOP9ClAYfFB13MC1ZhJ5/GsoHrfX0PU/oLofM7F+YOSzjCFk5fttYEpBkfsi?=
 =?us-ascii?Q?z+kHyBGRx9ZNwSlgu/ZsY39DMSgaIsFNT8xIEfuAtmBohScQS0r56/m9hJF4?=
 =?us-ascii?Q?fIIsfWGQ8HykKsO7xG8nt9tvaVn2uojDXKV/p/WV16z1yVdKnD14GXYk9VFo?=
 =?us-ascii?Q?KoGRME/p76jflTtA1/K0I7PjgjBqWa2Twxxh7Ow6ojypiZ9vF324mL36x9ro?=
 =?us-ascii?Q?BMTkOWxVzDyHLph8JyUb5WdQl8BFKFucORjB2iirsTbQu2nznoFHeEsR/cG/?=
 =?us-ascii?Q?5prXL9sTudWb9ki5f+U9u7LGC5W8JzVA2C9uzL2niv0dE7XQairN?=
X-Exchange-RoutingPolicyChecked: QGeTUx7xr5rzhlGZcIOrOE9SCeiu4LUHifqOlbEJIv60n/+qpvIJcABI1ikALUt29oRNUOipq8WRPNh+3OOL3j+Ms80dZQzuRPxapYhrC9gn49nVf04XxvH/YcuSxGFrHCc03ik64SUX0lgjqKzNhQX1yrA7pGLw9NkUjZbSiTDQk+u8iSxrUREMabJewmDBX+hWXdkPhR6zWklosW6hKafvJAngZPzClTjuD8fckB8Qfl/DMQUXoor4kzTyafkrasKBb0ZACvGoTC2KdIbg3AOgYQGkMNkamOw+UPqs2CCf7RnJRbP5JQrKLzHIhChRt+NQjQp08REDE3V+iksjIw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d4901cb-fafd-47a3-04f8-08df4f6c43c8
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB3243.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:30:52.4703
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UgmwmxhaJc+SCgxWSURklz0isWIad6bn48wfko8Y+F6UH8QJf0iFMmtJ+qBDP6fBYEuxr1fkMrjAWons36mUPkoAhDhZsUTsaBwE3bCkD8M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7488
X-Authority-Analysis: v=2.4 cv=TbEDJhQh c=1 sm=1 tr=0 ts=6b0e5b8f cx=c_pps
 a=jgSDuZMfJWq5ef40Xplyjg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=XCw7qs2ybBNZiWVovgAA:9
X-Proofpoint-ORIG-GUID: -mtLOj41-PlyNimz3FE5SvpK-qQ-QYeD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfXy5QLhMx7ONOW
 PSplZWnPlO/SY2boJsEbVQDpu6ZULHwtAVgc25OURyYlHpzK0XGsgHSmSOGstPvJ0aS8ni24oa2
 HTjGVIC5uFw0h+7yLSo2svfa+4Z22tKy9KHFKIf4LdK23ufgnCdzE1OinX+PsmrAgJTpM+t2I6L
 f+ZUOZjjmnKsd4Ka3umCjt2n7aawGkHnCAFAeEwM7WS3Fn+8+qm9tj3/mKc4OSU6C6bb0BF17gz
 kiUDM5sR4zPQp2hzKJAlByMgyeVRI0GGJR4JRiNW18SeGh60zrM9HsYtP2bPcTd1b/jCMg5cFui
 feG0liTlxHmqXc6erlmdMTwGWNVikCh8rfIVnz2RLt2sgORKdr0chd9UYVH7/HzZ3GfM5XnAZCZ
 gj9Pu0LPlYY2woKjegOsCQzHNHNtbOfS1GRUrv9ryjuviQ2OiCxf6j4gWq2yydgV31wO8z/zraT
 2k3/qL57xgCr/6DCm1A==
X-Proofpoint-GUID: -mtLOj41-PlyNimz3FE5SvpK-qQ-QYeD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfX5itvfffMCtpF
 JpRkAqMvUEREDu1Ch0kTuN7qsYDFUykLi0HrgeTua6A/TQUUzQume2l0HG9WcHznaMW1LS/otF3
 vsq6qfyRULzMGWf9GBj5CaDQ91/nfp+KVActX91WqWXUbAa9Sh/4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 adultscore=0
 suspectscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010021
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 05:31:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251666
Content-Type: text/plain; charset="utf-8"

This series backports the upstream fixes for 8 CVEs in Convert::ASN1
to the 0.34 recipe on blacksail:

CVE-2026-126540  cap INTEGER/ENUMERATED decode size
CVE-2026-126568  fix asn_recv OOM on truncated header or huge length
CVE-2026-126576  bounds-check REAL exponent length
CVE-2026-126682  cap INTEGER/ENUMERATED encode size
CVE-2026-126819  fix zero-length BIT STRING reading past end of buffer
CVE-2026-126956  add configurable decode depth limit
CVE-2026-131868  prevent huge allocations in asn_read and asn_get
CVE-2026-131877  limit OBJECT IDENTIFIER arc size

Why backport instead of upgrading to 0.37:

The fixes are released upstream only in 0.37. The 0.35-0.37 releases
also contain changes that are not suitable for a stable branch:
  -The fixes are released upstream only in 0.37. The 0.35/0.36
   releases change the year interpretation when decoding UTCTime and
   GeneralizedTime (upstream commit 1d6fb48), so some dates decode to a
   different year than with 0.34. That change is not suitable for a
   stable branch and is not included in this series.
  -Note that the fixes for CVE-2026-126540, CVE-2026-126682,
   CVE-2026-126956 and CVE-2026-131877 add new default limits
   (max_int_len, max_depth, max_oid_arc_len), which the 0.37 ChangeLog
   lists under "Incompatible Changes". They are part of the fixes and
   are included; each limit can be changed with configure(), and 0
   disables it.

NOTE:
 CVE-2026-126682.patch has its context refreshed against the CPAN
 tarball, which has a $Convert::ASN1::VERSION line that is not in
 the git tag. Only context and line numbers changed; the code changes
 the same as upstream.

Testing:
  - bitbake libconvert-asn1-perl builds with no patch-fuzz errors.
  - ptest passes on qemux86-64.

Omkar Patil (8):
  libconvert-asn1-perl: fix CVE-2026-126540
  libconvert-asn1-perl: fix CVE-2026-126568
  libconvert-asn1-perl: fix CVE-2026-126576
  libconvert-asn1-perl: fix CVE-2026-126682
  libconvert-asn1-perl: fix CVE-2026-126819
  libconvert-asn1-perl: fix CVE-2026-126956
  libconvert-asn1-perl: fix CVE-2026-131868
  libconvert-asn1-perl: fix CVE-2026-131877

 .../CVE-2026-126540.patch                     | 147 ++++++++++++
 .../CVE-2026-126568.patch                     |  88 +++++++
 .../CVE-2026-126576.patch                     | 125 ++++++++++
 .../CVE-2026-126682.patch                     | 204 +++++++++++++++++
 .../CVE-2026-126819.patch                     |  90 ++++++++
 .../CVE-2026-126956.patch                     | 182 +++++++++++++++
 .../CVE-2026-131868.patch                     | 190 +++++++++++++++
 .../CVE-2026-131877.patch                     | 216 ++++++++++++++++++
 .../perl/libconvert-asn1-perl_0.34.bb         |  11 +-
 9 files changed, 1252 insertions(+), 1 deletion(-)
 create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126540.patch
 create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126568.patch
 create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126576.patch
 create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126682.patch
 create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126819.patch
 create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-126956.patch
 create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-131868.patch
 create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2026-131877.patch

-- 
2.40.0

