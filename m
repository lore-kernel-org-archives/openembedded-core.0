Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.37])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7460.1797587731701999244
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 01:55:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@est.tech header.s=selector1 header.b=HSJuxT7D;
 spf=pass (domain: est.tech, ip: 52.101.65.37, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DvPhpr+MxZp1DscYUscm4fEE//bUbbTXYMzQ0A97K9E8UDYaAgJJ3julxWTY29mRfs3BMtgF7sK0TgGj1Zm2p3jLHp/E50hklwjTLpmOWD3mnBu7PIPopEUqXYI+AWhJlXDcl5gO47QWs+aapQbhcJVGMPnx4lNkg8n3tOW9kKWqep10smLTrbYyPmd27ac/S5sACvDc8DCLU8bMVKiAkF+oFS2fGuakU2574BzbHL98e/es7i/SyPM3ZF54DVaTf4x/M9XsVlozttmZsdwfXSJAkex/tDc+iTraytRcP+hWIATqdhmx+QJq9O7DB/t8rQYeSNGpqeJtP1nsl/wajg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6/7X/3XmI4ZGXX/7+QgAP7le8E7wbo0W+47toDtsj5w=;
 b=IYHmdzSZCustZgS6Cldo46QG3G8CtD50jpjW1S3o43J+Sop5Xz+96B5igZoTNskdfgevU/gWUjTij+2+rBf1iizTjAtf0xpXuq1DIbl8st4dkVadM7EHOlvOtFVGWdbgypnJIgaYg2VgwFgNW3EGOQFCbtV2gherrXSeTCQZBjnNUUmWPSda8mlMJKYwun3PRZF0q5oFIjuPy1srhRBY+KQHoDk+z7ngEcemgDQZN1G6HMSfE7nuDB5J+1qYQ7djo1g6syHmD1SpCEhsKuRn87PRyEXg+AeBRL7MtDQjscRNXEacCTP1AVCFfSmVJDtG1TEtR/ajG135GogVxPJ+sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6/7X/3XmI4ZGXX/7+QgAP7le8E7wbo0W+47toDtsj5w=;
 b=HSJuxT7DpfYTdrNZMvufB/e8i/9htPXxqOMdInFfFxzOUuld2wPgjH52o2mTk4Yi59ezvJIQTjSZGS3uaF6Ix2zNDOKiSbeKOBl4/n5X8QHc6CYBa/GOrs/Cn+LJG29zzcOXyN1zNeOUmp+1KL+ry8AKRKJc7xoZjehP3lBs64RDevL3NipqhVaQMBEOZTnvIKSWKnir8Qq7zQV8s/rMY/aB9pPT5yiF1+bj4B6FlpwJeH3pgplCQXMQ6JyG7YR6GT3jyTC62OeoLUrWVHKudRIgaw5QM+3uS1FrxpT9jSp6NxMyLOE8LvHSRb9GJ/jafp/VuWMeD2QKpePfPRj2PA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by FRWP189MB3200.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 09:55:28 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 09:55:28 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 0/2] findutils ptest cleanup
Date: Fri, 18 Dec 2026 10:55:24 +0100
Message-ID: <20261218095526.52237-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2P251CA0011.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:10:230::6) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|FRWP189MB3200:EE_
X-MS-PublicTrafficType: Email
client-request-id: d915af2c-6c17-4c75-8b08-1416d59a20e7
request-id: 7990a5f3-b34c-4ba4-7f67-08df5ced0ba9
X-MS-Office365-Filtering-Correlation-Id: 7990a5f3-b34c-4ba4-7f67-08df5ced0ba9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|11063799006|261009223027099003|18002099003|261022105027099003|56012099006|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: YK+5/+6FdhDxqqSo5Vry9j2QGfUi+eVCFy5T6De+991o7d15gXMcx62aEiv5bDO0KjiY33z21dHu5nRZ7kI9KEBHTIaZp+1DNIdg3HfgkmdywbFqg0EBHwB1ndKJCBmH/2SsvgUGs34pMpvDLVYMuozwfP3dsSOhz3Y4o2talv9wx2TYunUJKiZ33K/6ZRA+XqxKrMF+lFDY8b0LzrW3Po3h+4NIOMqp+kIj1/3+gO+6NjHZ6JC/U59oM94qbtWwgFxpfqu6HqUCF29hQnRDjDLLh/WLxKuP00OMUTXH2jxMk+gOcVGEvmOpM7AGgZA4j5Xr7tkMupYtJ9Keat5fD6kHmjrD8cNAtIRYm8cleMtnjLzsqUjuShJQa1iEx1cJE+LfbwouNytUMWinBxrJ3nFyT14tLPjIsVJIyAR0B6RA0k4Fzt6PiJOeBA2aAfay3reI5pPMcX+tXhl7Y3rdqgEJbZExggFsubg1Zv/0pvb2ODjuABFfHGiT7+oiA3mMDFmC8Nb/OF/sv/yTpfmOU615tQBkR/C7JOnjX9b2nZHLPB9IBKgn0uFBgDels9ksesuL5uDef3FJNjgmCHybd+9hYPyPZq8hLTPx95tndVNQ1oexQceL67dudu75SWbq225j8zGwkZhwm14NGGIJhVrNIHPxgItMw1aT5ahYaNI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(11063799006)(261009223027099003)(18002099003)(261022105027099003)(56012099006)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TD8DwSedNmtdHLi27eMAdD9HSQSXPCJEjrrQsBW2AwwqXEGFPiV/ePfwjrrY?=
 =?us-ascii?Q?IWqyIIxZDw61Nm9GXgMbGZs4M4o2Z2T8a+lyjmC/qOHoNURXEuMwyCMlNkG8?=
 =?us-ascii?Q?L5GfXEPQ44bNkuWu14BaRIg4nEDVmTSbRa1/MeFtwL83ZWAsKcmj0dLHMTpQ?=
 =?us-ascii?Q?bjDRIsJ5mN/bMKZN4YJw6Nvj/T+QVaHgEfCS0YQzEh5dLUxvpYEfH2lF2Wo/?=
 =?us-ascii?Q?HLpYziubZ9qLOotzSX3dLCvE9nt0k6Hrf+i/cNv7AkHwpE/wLfjyI7RDVjL7?=
 =?us-ascii?Q?so+8bzV8ZqJPs/6oz6F8qeK9QRtMiBBHg+QDCucbeOaYl77/ff9nYjU9/Jch?=
 =?us-ascii?Q?wCaIpwDpSwYfBIh+JpOW+wYRe2ZLuH/IO+TyaySyVv12taySC6/uR4QNQQuF?=
 =?us-ascii?Q?z7twg/+cAbRJg8q0OIru7fflHiIpaCcFOcazOeKvv0BNvaNKoAaI6RE/g4Gc?=
 =?us-ascii?Q?zZiZvekCBSHi2M+Tl22jdDaHus2pdNHfOu+aPQz1bdpHYuTDYZPC3fUQAjz/?=
 =?us-ascii?Q?IKsOmg/0Mb1ZkdL6ImWFYB4X0FxFdjbFJHQ2WW/B6/S4+gdfkAlsf5Dzw8Ww?=
 =?us-ascii?Q?RO2sjq+DnlR8ZpHT8juuQIk3Ov8gXfpZH/mKJdUxaM2TrgOxvrOzIWYDv/Xf?=
 =?us-ascii?Q?qDloNdTHd0BuvEs1w/+1iIunB9SmUFmW+C68QZqc8/6W325XLtqrspnn/+Dk?=
 =?us-ascii?Q?1PP2Zk6BZFwy2jrPxXpQ5BMYCe9XI3qBv+5LjEl3SBOlFf4XCUqyq4ckNCeU?=
 =?us-ascii?Q?mbsUxO4unJ3LWqtWTLNpGzAY8lY3g6A9rJRzTJrOhIc8jHklzNP6VyiO+Nk+?=
 =?us-ascii?Q?Y4JW87QmgDQL2y0RqDuKqE+i7iz2NYeZd2xe39H44OF0He8YNrA92Cpmke0E?=
 =?us-ascii?Q?QgUIuIaAzd8joGfXBpPT+kmADHfCKTQ5Gz9fD7EZlnVRsYwgk/uaeHjse4MW?=
 =?us-ascii?Q?635bVNpQsidfDmJNZ7DUZpdOghl5PAEI7vKHjFJ3UKAdZhwLw5vYtz4TLpGg?=
 =?us-ascii?Q?ZS5jZZI564PMVs+lj/H7HHuSe8T/7wRLs4TZnxetxss7u9gFhL1JPCSDqXUt?=
 =?us-ascii?Q?W5v3tLtQpn2/2xA6C76HSRCMq3P77TIwq2Xdzgg/+hA1CSoMUh3+6cXZvdRB?=
 =?us-ascii?Q?78MIDHS7+jNIZw/nYpQ2OUPS1Oa85cye6Pn/XIGExXfmu9WmQuQAMm2QM26k?=
 =?us-ascii?Q?lNrvwbWw5l2LGrvb4577rPMD/IdUAVxl4x/bmjVbVBxqGESpRHcJnAdED+0D?=
 =?us-ascii?Q?BIzM3mN8XSRTY+wo7gbkfIfrsf8LmB87cOzl7MM/Nkl6mIvCNSuCjdecyAO1?=
 =?us-ascii?Q?5AbU2kHOQ9rZFhE9324qvlOVn6a7PfcNpdQCRUmooWZoiEORTiTC+zTDlx0S?=
 =?us-ascii?Q?EpcW9J/7+YI7+tGRjietzzHe/3stp8SYL7LOT1dpuZ3caLJ5OWGtW2NkYJgG?=
 =?us-ascii?Q?iv8WTLuL98ZQL3e/jzA3F42Xg6FeCpwKGNoXGC+qySMGg7ARlQw2tjmZlQAk?=
 =?us-ascii?Q?EN5xvyQrdd+u0wJ9v4vnnkLQ7a700VVSxLtjGnIKWB4anPx/oNk9iCX8jbEC?=
 =?us-ascii?Q?eCDtklQ0+77omHqXVd3pP0IzA8/XwnRiNdpLkw+W0kDDK9CawU9A+O1VYhbm?=
 =?us-ascii?Q?nRqnw1S6BV6qRGORZWtC64ZpGo5/2LkxiKnKHjWu/OICTydVPBv25E6A/Y9W?=
 =?us-ascii?Q?LtAQ8RAFg8tFm2agKE9TI1E/e9ZNA88ktbRopl97hanrhZz4qiorPEBXEQri?=
 =?us-ascii?Q?FNqEKKRTEkPoQmG0VvGLvSben/7g004=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 7990a5f3-b34c-4ba4-7f67-08df5ced0ba9
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:55:28.3885
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ubHifzaSN90oH0hI+K9RkeLDUTb4ao+nJCqS+6ymzoi2LFt8yyaeolLtGAzHbSgk0WatF//gEly67EX/kMzALpEOGcmoj7Ew70VNiXlQi3E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWP189MB3200
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 09:55:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253273
Content-Type: text/plain; charset="utf-8"

Jaipaul Cheernam (2):
  findutils: drop the oldfind workaround from run-ptest
  findutils: run ptest with sh instead of bash

 meta/recipes-extended/findutils/findutils/run-ptest | 12 ++----------
 meta/recipes-extended/findutils/findutils_4.11.0.bb |  2 +-
 2 files changed, 3 insertions(+), 11 deletions(-)

