Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2953.1796347401599199877
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 17:23:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=DdS/gEEv;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6798450dcb=kris.gavvala@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B40kvfS317270
	for <openembedded-core@lists.openembedded.org>; Thu, 3 Dec 2026 17:23:21 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=/JKiyq4wd
	dza7a2nztSCkWz2NOk2qNaUSGj9rQ8+5JY=; b=DdS/gEEvHj7ONYqYBmTOcXooY
	2+p53HpxEkj6u+CQWgJ7yH1G94X6S/DvN2QEZt03NA/tzKtw+r09WJF4pn4zP+7p
	WbfoaL2ptgFKhskAL9mXVOE4Yr8bQRRUKdzKWvYS1JOH9naG9pF2URQR4RQlrhR1
	wBMqKyjkRStPnf0e5nu5m/AtOUNV/HjFU8q4+seNpsh3f8zMtjPkMwxABEcoyIkV
	pJtwh6qRzyZm7L1zP2lSCz2C8SVwUFYCOlGbDzdLHi/Kn/JyPtDPNyScTM7cBNmz
	U3oLNzjli94lFO4Ee6hOOh5W6GjABTdzyvofxfoClDd7616qfAxL/Z3zVOBGA==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11021129.outbound.protection.outlook.com [52.101.57.129])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jbg2507vn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 17:23:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iA3Rew75mzgEaISzBON7hQ8BmJ3Yi7Nn+w/LwooWJ3caLjllzOGLDSsFbWd7n0ptuL+NCLt8OiaX4sF35n6iu3bOrpe7WPbl4gOAwFEJ3C5dmeWfJtvdxpHUvDt26yhYnH4AzxrZgY8/SzGcLZqRSR8cN2iBfoEF9jNDEeqnHqlMGj4ClSb5bM/U5WxMbecQt/X7AG1eGSVwSAD/THPNWBJHmBd0JZvngh5Vo04Sqsgy3ympPxyUB2Dw0oKrLvkXLTXpyuFOUwnqy9t/Wo5+e84KDWv5UVBWGV5tP60beyMobhiFe9/fPEDHeDtzak6GQXezgi4adgR7RSHSY/gdgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/JKiyq4wddza7a2nztSCkWz2NOk2qNaUSGj9rQ8+5JY=;
 b=p5RqctGBokoxM4BufBLD+7JzJPS+pJm5pBtNRriLzXN+OecEusI8oBZCEP9PnWgGfTyd0ilk4my3hKhp7+OvbNp9Hox0cxiuIfdNbc+jnq2cCoePbQVY4i5Pj/yfSehgAZxdZIsG2c4t0CAG6rdw3m0/XV27Av+wNwtM8nVYFy2YD8JeTRQVFcwgXpJ7dOGw1FsoO1D9BLxlCIRUFcv04FJM4VN6tLHGW1WFuQIt/BiSqUJ0r4kO4NkAVF0DUCY+RzlAynhnlBn3931MJo2uhHfywZZvar59BWnZxstHD/PXMhj64nSfHBi4wLsmKG5JCfBewJP8Tw/6G5pI3Ezc5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from DS6PR11MB854799.namprd11.prod.outlook.com (2603:10b6:8:4f4::8)
 by IA4PR11MB9299.namprd11.prod.outlook.com (2603:10b6:208:565::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 01:23:18 +0000
Received: from DS6PR11MB854799.namprd11.prod.outlook.com
 ([fe80::18cd:5694:cf98:cafa]) by DS6PR11MB854799.namprd11.prod.outlook.com
 ([fe80::18cd:5694:cf98:cafa%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 01:23:16 +0000
From: Kris Gavvala <kris.gavvala@windriver.com>
To: openembedded-core@lists.openembedded.org
Cc: kris.gavvala@windriver.com
Subject: [OE-core][PATCH] libcap-ng,libcap-ng-python: upgrade 0.9.6 -> 1.0
Date: Thu,  3 Dec 2026 17:22:59 -0800
Message-ID: <20261204012259.3959935-1-kris.gavvala@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY3PR04CA0018.namprd04.prod.outlook.com
 (2603:10b6:a03:217::23) To DS6PR11MB854799.namprd11.prod.outlook.com
 (2603:10b6:8:4f4::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB854799:EE_|IA4PR11MB9299:EE_
X-MS-Office365-Filtering-Correlation-Id: 6ec99cd4-0208-40d4-2059-08df51a52c75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|376014|1800799024|366016|23010399003|11063799006|5023799004|6133799003|261009223027099003|3023799007|18002099003|261021121427099003|260925022911599003|260925021311599003|260925021911599003|261022105027099003|56012099006|261021123027099003|261028144727099003|261026140227099003|10067099003|261102123227099003|261022075727099003|261021135927099003|38350700014;
X-Microsoft-Antispam-Message-Info: 0DIXLt1skXS186DAjz4yXxd/tZ5146t0bHhAvAmmRLRvYmnpmGiltCMETQ1rPYQQe3IOZheI2KLI0PMrS0miK6kMwfFdb1apGZtaCT8F7RzHgt8d1qQE0Viulm3z/iVfPC97lx1NmwBcGi3SMrGHE8CF2nPNinVOCgHX24Dt8LwE5sdNtqNd2YXWZrAnpCxMS2oCYzJOYeG6/AJVryL4SyGsWTeKrXC7Ti9j6f9Q8xDGsD7fV/m/8p3rF1YeCRMV8LFAk1lYr26yIYfFxW0aGihD2rgwsMytZzaqRyoo3P4QW/TAvDmP3ohaXJ2INN3N3UCoXsIjA8383BXKr+FSmReui2JcSEB2H/fDRuch/v0RhrOqQcd0TcgbQA5vW0LQtSNMlCrPwc4XXhFAiBwjw1SQeY96LTLRdEZoVYMm0gY68U210Xa9lgS9JHdvnMHjeSbmvIWqH2BkoQ89t/cOPyHQ18+xx3+bZBwdiJAWuM6U9+5ySExuH6y7l3ffozq+4q2yInK394G+dib00TIKJ4LdLzFihgQcz5ti9pN8RC3FbwBDAxPMPiXAIN2EdI0euo4zJYfwxOHnRwextUxBanobBUJkfloc/+In/ceaGzapIndWtvR8VZifsOjyVQ7neu/vUUClZSRk50SkgG1QIxJxGTz0Am9Pjgtr+kO1YqHZmIZfkNIVNQ73//jF+iNR9vr68evEbGdWx9pwzOzERw5c2Crve6NhSYKYdCNrQpE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB854799.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(11063799006)(5023799004)(6133799003)(261009223027099003)(3023799007)(18002099003)(261021121427099003)(260925022911599003)(260925021311599003)(260925021911599003)(261022105027099003)(56012099006)(261021123027099003)(261028144727099003)(261026140227099003)(10067099003)(261102123227099003)(261022075727099003)(261021135927099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BOiLUAKgX49LJTD7d+Ibea9Zt9lO1ZyE7/lzZSBzC3xAYUGm73C2URLm94Ta?=
 =?us-ascii?Q?ld5QHn93KOXOj/hhMm3YC7BXankwIE8ZjxZaj6Te4jZ/b85eF4ucEYc9W1Pq?=
 =?us-ascii?Q?I8hsq6VFfMsjzwg0ev03X2VIpJtDlpZrd2WPWoL/zOw3xt9UIsUZRqt/3QrL?=
 =?us-ascii?Q?Ij8uVosceRO8yWUAJjdF8CEUYmmpraFRJKHZid/GEg7puU8vJvs0Uz3IGNCy?=
 =?us-ascii?Q?WUNL5+eMK6R8NMr4q1O/9vScsezsgU6v68xbV/Tdgc76U7/el0t2T+/DHhJM?=
 =?us-ascii?Q?eqQfREdZTY4eLaXJ9UybjMQqBduMAplIpE2mR+U/Qy1mh1c2WQfhWGm+0r2e?=
 =?us-ascii?Q?VQ2qVWA0CvR6rNn0JpTG7vzTMGUPCwgl3Ab46FpzZhhESodIMVeNiGRaT5QI?=
 =?us-ascii?Q?uU6Y+FgA5rsk79rKkOJOhv9L2rIxx4GiBqaHHfXdXSBQ5G6GZtRTGoOr7MRE?=
 =?us-ascii?Q?jp9ZgRIzpGkvgfIlOfEQEVjIxX4piQnQ5uHXj+JmB58ES69o8Xx6+k+953zK?=
 =?us-ascii?Q?cMBL/AgWXT8K9EHodyRYg3E+a+m+GtgBEW5fvQLTwphMdJ0nZFYUC2LW8JYa?=
 =?us-ascii?Q?VT4fS5+/aRplrHwFsoFQvfirFiAHLtm74EkRYctLo7x4oDZ0VTFfm3UgRCA2?=
 =?us-ascii?Q?9F9uSaYes8kOH8vzS/4ak3sSCF3TrQSm92EXvYDnhvyZGpz0WMoaYA9P+f1n?=
 =?us-ascii?Q?2eFBfews5ccc9jtRbYYtQQcg9Pk7RWPjPywaOxGif2zkblGLY0BrizlzBl7e?=
 =?us-ascii?Q?WnpgLoirj18DHi9F1G4u92rvEuDtEc3x32mQEJwSz7c0gwi4CBtQ5V+Xo+mh?=
 =?us-ascii?Q?m7eNk0m5x3yuYNthcGyQOIrzTZclKw+kbiQ51QvAXgmp+3ZNzA7VkLYUvHWb?=
 =?us-ascii?Q?/SAnDM+1ailHpHIews02C7/xpiPr+KMwpkueoskcRPgLIAiK55wd60PdFpuH?=
 =?us-ascii?Q?sP5gzSBKyjC1r37ZQu6vVx671F+fxsTTC7kK3eS1fI6FOHi1PAKDOjYmkn38?=
 =?us-ascii?Q?RqM0VCkP/KGX9ObNgh7Jt2fANmx2bTRVmIBHgvDG+vefwlf/6HmIQonyTBMs?=
 =?us-ascii?Q?f7LXCTtbgi42+pM/Ccjx2IroZQK2RmVl+/Ml23O7oh3Gj4sK0tjSXeYCksKK?=
 =?us-ascii?Q?lN6XPkjRA+1TkD1fuOyb9N7Xv3P0s8ZGzKqQHhIEev0SjJURiXakbHSvCypr?=
 =?us-ascii?Q?4CXrhMgxb3L2eAnMWknf94tCCQiHn9jlPf1QxvApStEDTBGzuhwjBPAJErIs?=
 =?us-ascii?Q?QlpOMLwtJDcFSaakKBjo2gUWfS8UmtXWhT9E2FBLXEuekaFLwZXTMqsjV7QA?=
 =?us-ascii?Q?+DPn1ZlrVYwgfwW+OQrdlL4CF5BgbKuUX9AH71zpj+OqJJih+7KwBSODVJ2L?=
 =?us-ascii?Q?r93qgDufEUx0iIQ2VLJkCFoZNkUemZq4zXRu+XLlhm6h5U2auJYufsMcOr99?=
 =?us-ascii?Q?Xc/sMO2XnlcRctfawQs0MI8N8z7C/qC3rQdM8jLFoCUpxESAa2tl6LI/pJU3?=
 =?us-ascii?Q?aKGKNhVpGcFGIFx108PtokmBhtQAbNOfjqQRGW1GHVcbjozWmxiS0CqTFXv3?=
 =?us-ascii?Q?gdfQIWSOFT7c01dmGBRvYtluVfbOBsNCvBS+UPUxMY2lXgMS2mQDhtJll6Oc?=
 =?us-ascii?Q?2HeP6oZO3csHbV2VcFnLpTJNlW22gva9StjSsaGiGAIoGv943xh4DrQCzsyo?=
 =?us-ascii?Q?bsk02g4dgDxVkZjPlVALQxokWsTxKirCdjmZ4PEhyu3r1lnESilqQeXolYCl?=
 =?us-ascii?Q?JNquNAykJVozMr/jFbfiKFqjSAI1M10=3D?=
X-Exchange-RoutingPolicyChecked: JdSgapY5H36rp4YzfRFoNPMUbeqQmMK4iCWgdHwEvCw3p3b6UUzuiJNlIUyExwprpgYtL9leGqxVKShImnr84r5nD73ZotQZ2eCqMUvLUcAe2TKemz+QD16eN4BHHgaPyJWGZy5+/n4Ia2phu/qkJU5+mmKkwfoj+mlasLRRaTbu/YrD9vTOoR4C5kR//3ab8bllPFRcfheO0w7o2kkZzWha/MvsHfOoRiIs3CrJrnQbuwzOUVQN9liNEXbX4vAY60qVlXjGkyP5uzlrdhRJxQtIy6D6wlaZFzz/mrn+vNIIbc02E3Jvi1dEkca2RIey2pQhHqQOvrpI7wd3g6gxCQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ec99cd4-0208-40d4-2059-08df51a52c75
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB854799.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 01:23:16.7944
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 56pt7lOyaFF7sgJeWNL82c6gq5g6MM2F2IGnOmABsDqep75tldb9bvQMzXeq8eG1K9F4MYdWbGOgk0nIu9Qa3rD+EjVpfJyTjRSVpGYuUkc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9299
X-Authority-Analysis: v=2.4 cv=ENKTQFZC c=1 sm=1 tr=0 ts=6b121609 cx=c_pps
 a=0kdhZxwYHPUST2xGnFlr3w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=P1OIpmoYAAAA:20
 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8 a=mNga6rq3ZKTKkFs_fMIA:9
 a=FdTzh2GWekK77mhwV6Dw:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: n-xSrsWmQ-9FogH_RJwdzKic1CtKgnXO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAwNSBTYWx0ZWRfX72caPb8zHgFV
 xkvHU3Ab0zrgMfk0C14XM0kYxQI+CoDv0YQ9fvMm4pucqO3Sqh6OIgvsNazw5heiLZdnZFQ0sVY
 Kx3O2lY5XFn8++BNRgkNUwm0FeJifCU8vm2fTF+KhUxZjMoSDIxK
X-Proofpoint-ORIG-GUID: n-xSrsWmQ-9FogH_RJwdzKic1CtKgnXO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAwNSBTYWx0ZWRfXyMcGjQH+H+9i
 1GqEfHO7JyLdi7zkqzRIgQ/ihAVLK+IU0pRdA9hT8eN5G5BVY1cgLPaWOblseEVPjF88Dv+xTLD
 i1LTPWZKJB+2zp7+flcGPK8s6/IDYvFa03o6ArOT+pb78LHrnZjlCylC4PCGDRA0l+br/pI9Dg/
 KCbo0Iq+4GiE/dOKOwjjOSFM6k5/2GmU19t/tWx+uOSqiPIKK2mARGJgMbXFs6fuC6VVtuNPDhW
 Uu1/+vrqPX+lmhCGh+Uyu7MLgtI31PF0a/cAuYmJVppPKJwexpciwuf1W7DNTNbdXYEvs3xCgKP
 aT1IF3Mo26r6CtbuJr3YI9lV13GKWhKJVUZN8C7i/TamPR17nMXozLHnYbnS/dEv4hT48D/eVs+
 oPO4LRPy23yQ6B8vsieDLVR4AkmG0v9CiqfzTTb7iD6RRZU/ilrmaitf3dXk0YbbUrVTMWTZXef
 3yYt5+9YqB4ka6itSMg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1011 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040005
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 01:23:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251917
Content-Type: text/plain; charset="utf-8"

Release notes: [https://github.com/stevegrubb/libcap-ng/releases/tag/v1.0]

1.0
- fix IPv6 procfs address decoding in netcap
- fix UTF8 text wrapping
- Correct capng_apply_caps_fd behavior
- Fix cap-audit command lookup when PATH is empty or unset
- Preserve the effective flag when writing V1 file capabilities
- Fix capng_get_caps_process reporting success after a bounding-set read failure
- Report retained permitted capabilities consistently in pscap and netcap
- Fix netcap skipping processes with short names
- Fix user namespace detection in cap-audit capability checks
- Preserve cap-audit tracing when the main thread exits or a worker calls exec
- Fix cap-audit task cleanup on newer kernels
- Honor supplementary group DROP precedence in capng_change_id
- Escape terminal controls in filecap pathnames and utility output
- Prevent false capset evidence from corrupting cap-audit recommendations
- Detect compat-ABI capset calls and phase transitions in cap-audit
- Fix malformed UTF-8 handling and preserve Unicode metadata in netcap JSON
- Fail if another thread's bounding or ambient capabilities cannot be read
- Invalidate the previous capability snapshot when capget fails
- Fix cap-audit JSON output for executable names containing invalid UTF-8
- Add on-demand tests to verify kernel interaction. tests/privileged/README.md
- Fix Python capng_updatev calls that fill every optional argument
- Prevent filecap from writing partial capability sets after a staging error
- Preserve configured ambient capabilities in cap-audit service recommendations
- Report incomplete cap-audit traces, return status 2, and withhold advice
- Separate cap-audit JSON/YAML output from workload and diagnostic messages
- Add namespace scope and recommendation eligibility to cap-audit JSON/YAML
- Report unknown privilege state and incomplete inspections in netcap advanced
- Use effective UID for netcap's non-root status and report both UIDs
- Fix cap-audit YAML output for executable names with control characters
- Mark cap-audit traces incomplete for capabilities newer than its build
- Reject systemd specifiers and ${NAME} in cap-audit --service ExecStart
- Keep DynamicUser in cap-audit service advice instead of naming nobody
- Report the actual error when cap-audit aborts a target launch
- Enforce NoNewPrivileges for DynamicUser services in cap-audit --service
- Add capng_last_cap to report the running kernel's highest capability
- Add capng_update_list for counted updates in C and Python
- Add CAPNG_SET_NO_NEW_PRIVS to capng_change_id
- Remove temporary staged capabilities when capng_change_id fails
- Keep staged settings and apply other sets if capng_apply probing fails
- Add cap-audit --follow-descendants to trace children after parent exit
- Honor repeated AmbientCapabilities= directives in cap-audit --service
- Add L2CAP and SCO socket inventory to netcap --advanced
- Show packet sockets receiving on all interfaces as wildcards in netcap
- List capabilities newer than the build headers in netcap --advanced
- Distinguish absent protocols from failed socket reads in netcap --advanced
- Fix netcap --advanced builds with Linux 3.8 kernel headers
- Report unsupported ambient sets as empty with older kernel headers
- Keep filecap reporting after a file with malformed capability data
- Fix netcap --advanced attributing reuseport to the wrong socket
- Accept cap_N capability names in capng_name_to_capability and filecap
- Reject unrecognized flags in capng_change_id
- Add CAPNG_SUPPORTS_NO_NEW_PRIVS to detect CAPNG_SET_NO_NEW_PRIVS
- Fix capability names in cap-audit's Python code recommendation
- Check capng_updatev results in cap-audit's code recommendations
- Escape backslashes in untrusted text shown by the utilities

License-Update: FSF postal address updated

Signed-off-by: Kris Gavvala <kris.gavvala@windriver.com>
---
 .../{libcap-ng-python_0.9.6.bb => libcap-ng-python_1.0.bb} | 0
 meta/recipes-support/libcap-ng/libcap-ng.inc               | 7 ++++---
 .../libcap-ng/{libcap-ng_0.9.6.bb => libcap-ng_1.0.bb}     | 0
 3 files changed, 4 insertions(+), 3 deletions(-)
 rename meta/recipes-support/libcap-ng/{libcap-ng-python_0.9.6.bb => libcap-ng-python_1.0.bb} (100%)
 rename meta/recipes-support/libcap-ng/{libcap-ng_0.9.6.bb => libcap-ng_1.0.bb} (100%)

diff --git a/meta/recipes-support/libcap-ng/libcap-ng-python_0.9.6.bb b/meta/recipes-support/libcap-ng/libcap-ng-python_1.0.bb
similarity index 100%
rename from meta/recipes-support/libcap-ng/libcap-ng-python_0.9.6.bb
rename to meta/recipes-support/libcap-ng/libcap-ng-python_1.0.bb
diff --git a/meta/recipes-support/libcap-ng/libcap-ng.inc b/meta/recipes-support/libcap-ng/libcap-ng.inc
index 0f3179f59f..65de06e71c 100644
--- a/meta/recipes-support/libcap-ng/libcap-ng.inc
+++ b/meta/recipes-support/libcap-ng/libcap-ng.inc
@@ -4,11 +4,12 @@ with POSIX capabilities much easier than the traditional libcap library."
 HOMEPAGE = "https://github.com/stevegrubb/libcap-ng"
 SECTION = "base"
 LICENSE = "GPL-2.0-or-later AND LGPL-2.1-or-later"
-LIC_FILES_CHKSUM = "file://COPYING;md5=94d55d512a9ba36caa9b7df079bae19f \
-		    file://COPYING.LIB;md5=e3eda01d9815f8d24aae2dbd89b68b06"
+LIC_FILES_CHKSUM = "file://COPYING;md5=221fe32b39ddfe4181d4ad339c399d05 \
+                    file://COPYING.LIB;md5=49661bf6d27e417182aec780342f41ef \
+                    "
 
 SRC_URI = "git://github.com/stevegrubb/libcap-ng.git;protocol=https;branch=master;tag=v${PV}"
-SRCREV = "c382c641ca5730442289c09d3c3d30cc2c8635a9"
+SRCREV = "442be80d643ba0cb5f8d43b4588621440cc248cd"
 
 inherit lib_package autotools pkgconfig bash-completion
 
diff --git a/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb b/meta/recipes-support/libcap-ng/libcap-ng_1.0.bb
similarity index 100%
rename from meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb
rename to meta/recipes-support/libcap-ng/libcap-ng_1.0.bb
-- 
2.49.0

