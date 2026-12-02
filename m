Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34232.1796211890263085887
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 03:44:50 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@windriver.com header.s=PPS06212021 header.b=jeFRKgjW;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=6796927703=mandarmahesh.kamble@windriver.com)
Received: from pps.filterd (m0250811.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26plTD272383
	for <openembedded-core@lists.openembedded.org>; Wed, 2 Dec 2026 11:44:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=PPS06212021;
	 bh=kHQWno1hxto/6zZuhPPEyJXcx5Rb+VI+22PLDt8SyNI=; b=jeFRKgjW1CMn
	nxvJYysx2z8a8k+5jyO1neRDjfHTy872tFgRbc3pq62k61k0rmUi8yt0Xqf/pYY7
	UwR3L3al6yuKIGS3Hvrc+r1XHYl0GQIgA51EBLFs/4gcst3ta9dgkJmYBQVbrCoh
	KlMup9OILmCorBZP1iLz+YrPUCrFt6pfeW9HZuePljKGud9HC9J5gH6+IH1jK+c8
	JlrrGYWyLBC75t71FXW0+OOiLQ8iasa3Xf2AO7seFVqL48WYXIG0HJPy8+hQv094
	uTk9O+9gSm5TFCKePWlHOJvG0nKFEBQl5IGafNXWTwYTqdhwdhNGJE+wrlwd7n9u
	RebzxF/9IQ==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11020140.outbound.protection.outlook.com [52.101.85.140])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7m5uxsak-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 11:44:49 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CEEg0xFHOw9h5UXlfWog4/QmTcfcxgr/bzaGvq25DshhQJTU/9eXTySTV8ZrIunU397i/nP7R8KHRWBvq9BrL818mMItZTFSeDki0YY+qzdBvp3DlOvCIPyj7RJTPpHrMNgp3VTvfRZuM4BL+7SQf/BIhcIODShWnX0KhFTrAbhPbw/SkihybbiVyE7jJtreOA9lxFD7T/QgnPT1/yBJohI5oGzqKvI0mLiHJP28u/jhO1cCresZ0hMfLb7QrctFBYhuNY8aUXEUtxm4cqMDQuUE93l+uO8VhshAx1zK/2MVnpefNxRxSdKg/cYoX2iH/5DPj9a+ZeLpLaD0HCwn8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kHQWno1hxto/6zZuhPPEyJXcx5Rb+VI+22PLDt8SyNI=;
 b=NuHBv5FScaESCRQ1i0/SAJdE78T6POGLI8XXx8RsLF14COnAepCcP80DWbCQj2QEjYKrZT7IpQjvRk18C7Ac3tnbIHlpODxrncbyip7OdMQcFoC0tsg5ukPYR9cZ2AbMg3aRoKCLVXzm6LiDuByZ5NSqUK0aUxQ9GEaFiNXmHnQaEJLAbZ5vDnCl20H9ebxn7arIigtdVt+nFyU0e8PCVwi+DqSUKj7hcJTbvMZN0GoCOK0uGhKvCJyrxHpZpSy1NC4P9eZTOUqeCWodguKhx2WxrZZT1sfc1PqEf1oaoNezMtrrPj2tehLumZKWMiv8qqLb0LD4A2X7jxKFSXVBQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from BL0PR11MB3124.namprd11.prod.outlook.com (2603:10b6:208:30::10)
 by DM4PR11MB6041.namprd11.prod.outlook.com (2603:10b6:8:60::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:44:46 +0000
Received: from BL0PR11MB3124.namprd11.prod.outlook.com
 ([fe80::7bc9:aa5d:a164:da5b]) by BL0PR11MB3124.namprd11.prod.outlook.com
 ([fe80::7bc9:aa5d:a164:da5b%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:44:46 +0000
From: Mandar Kamble <MandarMahesh.Kamble@windriver.com>
To: openembedded-core@lists.openembedded.org, sumanth.gavini@windriver.com
Subject: [wrynose][PATCH 2/3] u-boot: Fix CVE-2025-70293
Date: Wed,  2 Dec 2026 17:14:15 +0530
Message-Id: <20261202114416.2749848-3-MandarMahesh.Kamble@windriver.com>
X-Mailer: git-send-email 2.35.5
In-Reply-To: <20261202114416.2749848-1-MandarMahesh.Kamble@windriver.com>
References: <20261202114416.2749848-1-MandarMahesh.Kamble@windriver.com>
Content-Type: text/plain; charset=UTF-8
X-ClientProxiedBy: SI1PR02CA0019.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::15) To BL0PR11MB3124.namprd11.prod.outlook.com
 (2603:10b6:208:30::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL0PR11MB3124:EE_|DM4PR11MB6041:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ec3c77f-6cc9-43b2-956a-08df5069a9f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|52116014|376014|366016|23010399003|11063799006|6133799003|18002099003|22082099003|13003099007|260925021311599003|10067099003|260925022911599003|260925021911599003|56012099006|261028144727099003|261102123227099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261009223027099003|38350700014;
X-Microsoft-Antispam-Message-Info: uSV8z49dLAFrbhYjzhj4DNIgrqs4QAh765lpFUTUSyOqW8bin7kzRaEo8ZQxJ+j3+CgpNR/UNoqKPZHxpd+62fFSoPM0nLwwUWDjqSL3XnInvhFqlAtl66X8Tkjlkf/LrzFtYz1hnamFdPougSeSo3TFC/ns/XNVyngqvVmeHCphpTWQAQi7/+Mtj9QSXtMVQOqRTOl1OSDIfVMuGIItFrW8P4BvUVVQILia9CnYDUN4QeqcGiN6uUUuFFZvkUBr4tZc5NXr1B2voZ9r68lzW8kO8RndgZbw6sEQXKrU/DmjVsfQZRhgV7MOB97Fc7LRlKhDUApmSwZxVHqnoneSiBW7gaRW4DEgnD/p+dQmyDg4hojEL2EgiYJnNgMIubkCwg2gT6xV5fh46aPl+yj0T2SLm2m4PvfEAeDp38PghpoXyuAbLukb15uKiwCk8LKCOg+t+i19+s5c5kqpQue2R9aLlGrlKHnSYFHUuwTg+80g0nT8L+927lB0Fz2nrXlKzTLPs2qoafHfke7tMWBmum93SVqUiM8U4sl84F1be7WCJKAUIPzPKIUmQB9jAabl3Pbqs0jyFa6DmLdAmdYrexnnNukJA7mWJ1v9m93IRqwapOptQ5f6KzDbKx6nTD5MWj/SWNm+G7RCMK0bqKB1n/KLoRA9Vwir7HU0AaFhD4c=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR11MB3124.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(52116014)(376014)(366016)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(13003099007)(260925021311599003)(10067099003)(260925022911599003)(260925021911599003)(56012099006)(261028144727099003)(261102123227099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261009223027099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bjZiS3dXdzRYWUtOZkNNSy8vbm1DRmJ1MUtYZEZMK0xGYmJ2WnpLcVZ1dGlh?=
 =?utf-8?B?dncxdjNRQm5ndXhENHd4UzJ3S3A5d2FSQm5BMVk5dFI1dlY0MWlybUxuTTR4?=
 =?utf-8?B?SGFlbU0xUEE5ekZJcnM3ekc2SHJwTEZIOGlDT2U2aUphWHlwMkFBdm1ZZEJa?=
 =?utf-8?B?dW5VdU9BUFFtWFFrZUdSVENyeDJ5Y3ExTnFBK201WWlBZDdiUmo4UmgwSUpK?=
 =?utf-8?B?aDZMTExGV25PMjRYVUJRcjFKNzJEUFAzZjNHcC9PT1hyc2RxdUJMaWlZc29o?=
 =?utf-8?B?QUJuUklnQmZaWVFtWG1BbGdJUkplQnB1bWp0Z0VSaHoreVFiWVo5QVV2V3Yx?=
 =?utf-8?B?V1UxSWlqTnNBTW9uLzhDdC9YTWRVK0Z6VUlLdDJRWEM1alVzQ2pEUkJhVEt6?=
 =?utf-8?B?UjE4cXVpeFpncjlJNlJvUElkTjNnQm50TE5DWjUra2R5YXZxbmhaUnhGQm92?=
 =?utf-8?B?dHNHaG1HcnNNdVQ4ak9XQWdKYlhQcjgxVUkrbzJ3UjJ2MmM1Uk5vTXM0QWpZ?=
 =?utf-8?B?MktadWJ0dlFKakdhZ3FuMjhIOUZ0RGVXdGdOaTJWZTBqN3hjekd3aTFib0Q4?=
 =?utf-8?B?dU1CczFKTHp0ZzBjdktndzNOSzRqZ3RURStaZzgzQzVYQkJMQXA5SDNoY0Iz?=
 =?utf-8?B?VnBJQUVNY2J4UHlhYkYzUmRGbEZpbWpSMEsvL0NDWmJoZ0dlM3dCUU04a3pp?=
 =?utf-8?B?Q3VXaXRwelFyUWxNdU1wWEVxN2lRMGJrS2N1WUFHL0pXYmRYeW04dXRleWxp?=
 =?utf-8?B?MWNhUzhId0dqNmdpZDRqVVNwcTBUTXAveHp4WUZRNDZQVnZkekk0L1VUT0ZX?=
 =?utf-8?B?N1RJc0ZlcnRpQU9vWGlEdDN2dklzdkV4UUhzTlRWVk52NjJTaVNOMUVubjBC?=
 =?utf-8?B?RnlidXBBVWRrbmdJbG91NThQTi83ZytyTHlBRnFONllSd01xSXI5VUlNdm0x?=
 =?utf-8?B?RGxhY3lybUpOaGEvaHpSMEw4dTk3S0hPSjhYRW1CdlJtbTF4UWh5bEo1WjN3?=
 =?utf-8?B?dTZSbjJ3R0dOUS9iVFlZaitBS0xJM211L2wzN2JkSUpkRWZFb0ZOV082L0JO?=
 =?utf-8?B?OExYMXhRQ0FlS09OT1FXQzAvTHBRb3VxeEpET2dtL2dCemJ6VFRYOTVkU2lu?=
 =?utf-8?B?WlBKellkSkFaaEJ4aFNNTnBJMVZzb3N2Vk81UHRQd1FWK2t2WEs2eTIzTW51?=
 =?utf-8?B?aEdCT3QrMExBVWhZT0lWcUg2WDU2OUwvU1FsamZ5V1Q0TWVIbm1QbXhSczIr?=
 =?utf-8?B?NTgrNGlvMTJSYnVsQnhiaVdDbG9tbGVWc0JrdkNZSm12bnN2QWp4VzJuTGlm?=
 =?utf-8?B?czVEODgrZkNMbFRFU0ErWGtQUEV2Mm5XNkRXeXEvMDhjMjRqU243Y1dxdXFy?=
 =?utf-8?B?N296YU4xNEdJZ2RCTXJHb3hwMGZZS2JaNTZmVnBNM3dnMERnYUN3NHFxMGtD?=
 =?utf-8?B?azIvdVg2eEVocWY1MHhET0J0T2RVak1XK0pTelVENnhpL1YrQkJzRUlNY2hJ?=
 =?utf-8?B?ZXNSK0VmZkFFODEwdGJNUE5yai85MlZianY3a1RGSWxZb0Z2cXZacVZyd0pT?=
 =?utf-8?B?enQzaXkxSmVnMUZNL3o0NWZiNmQyVkM3ZWdJN2ZyZjNxRDBkRy9oZzU0b1Ny?=
 =?utf-8?B?aExQSUVicE44YmlVWXZNSDJNcjFkdmtOdEMxbHVISitVMHVWUzNzN3VEMTJy?=
 =?utf-8?B?dDJKOEVwemxxbjdnVHkvV0VzOTBocEpFaFk3dE5kNytPK1ZaMFVCcDRQOEtP?=
 =?utf-8?B?RWdvUVRJYXdjYW5yY3lUZEFIaXR2cUViREQxaVZoWDlGaXlRcTNjQzk2cmZy?=
 =?utf-8?B?SngrS3o1UWRHNmxCWG12cGxINm9seDk4eXp6WHJKYUxRazJjMlptbzJpSmNv?=
 =?utf-8?B?QzZXYUlVeHQxblJnQU80aE13MGpUaFEzWlB5U21PSmlHbEhqdFJvWjdSdUhk?=
 =?utf-8?B?Q2VMTXpldWNZejNrUXRTcWI1dXlBQytLSGVXRnVvaWQ2T1FZQjBWMmNEbUVH?=
 =?utf-8?B?aHJBUHdWVGE2VE9KU0xZRCt6T0VEeGxoNlNkTVpUYXh4MXB5ampyZjl0QUEw?=
 =?utf-8?B?dXdBbWFmTFdkdkhadmkzOWNmeDZ0SHBOcEhRSUViUXZuVnpHRFpRTnRTb0Vv?=
 =?utf-8?B?UERvYUJyOUFrVWFyV3JFTjRlMmxzY21pL2FZU0R0RVRmcTFBMFJuVGlkeUlh?=
 =?utf-8?B?RmgyMUhGTW93TjEvRkZWSWZ5U3ZOTFY2aGliS1JQbGhlVXZIQ0x3QUtSTGZG?=
 =?utf-8?B?QklpeHBrRHdKVi9GS3BFZjZpL1dLR04vckxBVm9DVUNGVS8rMkkweWRodUJt?=
 =?utf-8?B?YTJ4RzRMT3QxbHIzeDJ6OUIxdTBYdTVoOGVIWWZSNlZWRDBvSjhqWWttdHZT?=
 =?utf-8?Q?7P8gOgJS36YCxHikP1WnDynRheQ6b8JrZh1g1?=
X-Exchange-RoutingPolicyChecked: dwtIcwCT1nrmVwthj94hjEb5tdnpJ4E8n+dfWA3XS4UGWE1sF9BimjFqUEV+eZ3cjxgm/7vNC0QMNDdM+wCp29kL2lHEram+Es73UCylDeZTb+Lf+3HKSZT4AsdBHGq3PbSVZOTd/TcvsDWudmsCkmkxI63W/ICBwignmAs3hqoLwQC1xAYuaBNr12TrKcBmd52apO37Fum9TNym4CBXD+LMxWAKtby0IgXOaDmsPi+y26BFY48W9UMuvN3mXhN/nEBdjF8/mtOL8MoqwqhN7KaQxeXPuFhA8Qq0UxWg7rd5hjri+AKVgfRkVpI0TL4xxcipVcGIduTxq6dGwIO4aA==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ec3c77f-6cc9-43b2-956a-08df5069a9f7
X-MS-Exchange-CrossTenant-AuthSource: BL0PR11MB3124.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:44:46.6632
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1eGT9sYVcAJjUXU+EcFMigr+RMqr6budGpsgXZiAdXYsFPRuig+pkqAEys4svbl/iPaDcFmpJhncBA/XzvFjLoog7uYZFWAnYLTViujLf49QBOOrpNYlMbD3RrRJFoKS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6041
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX6JvrcR626QOz
 hQjvY03BEalvHdTuY8sWheurfOWhcfwsjSgsqe84OUYaovwygEafRmqK7pAbN/MEBrZWycq+aX/
 lYza3VAnZ7KYpSrC1WXVAIVt7Y9IHntZRd8+bFPrOrqeE5/PyPZJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX1QUStHZQLqQ4
 J0t/hULijp8TFVKwba2dEuMcKkCyJJDiujaYNli03NWfWw+/Ry1MoeN+uv55+Xw7FcIVxF4Y25/
 08nFQyXWMqPlkj1LO7Xlz1Sf9oCf2E7XWJ8HaTBqLaUtrAi5Sh7jVjTPkK+N2ALZ5RfZXI8/c/z
 1QuALcVlr1Jjix5aYseARNw8ASub0yUrcaleKM1MbXXq3OJwtB6HcNOMznZvnzX0NqzxF0ebKe/
 RQloccbIzRG4T0kKBF3uxsMTHaAO6qgMd3ZKc0DTofHwptAlQO8JVrtOd+Z2cGjx6hzK+VTrSUB
 TRkLhVbVOpKRtUWRt4kPTbc4twWFP4DC/yEpTw+NmMz9jOjqA/o7TAKFusOu+zh+SPZlGPCOiOQ
 QBQW3+TVwOWCNcmrM6+Gagke2VP9IVhqOsqBRfQmjYlPorFZHP4e0GpecEnI5wLMkie+jGUBGs1
 Z+8+bg6j63aFI3Wn2Dw==
X-Authority-Analysis: v=2.4 cv=b5YncdGx c=1 sm=1 tr=0 ts=6b1004b1 cx=c_pps
 a=qT2ADiACooojDGKohgXUBA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=klDOsUkWDRETUCZYPvoE:22
 a=1VxDqnHFAAAA:8 a=PYnjg3YJAAAA:8 a=xNf9USuDAAAA:8 a=t7CeM3EgAAAA:8
 a=DfNHnWVPAAAA:8 a=k-42gJp3AAAA:8 a=JKAq6gFgNEajlAV6N7AA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=aZ5uHUMKh6B-zo3GvD48:22 a=FdTzh2GWekK77mhwV6Dw:22
 a=rjTVMONInIDnV1a_A2c_:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-ORIG-GUID: 8Fmf7XEi2Dg4TBlOj8EQKaraGQHrMb_q
X-Proofpoint-GUID: 8Fmf7XEi2Dg4TBlOj8EQKaraGQHrMb_q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 clxscore=1011 priorityscore=1501 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020046
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0064b401.pphosted.com id 6B26plTD272383
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 11:44:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251820

An issue was discovered in Denx U-Boot before 2026.04. An integer
overflow vulnerability exists in function ext4fs_get_bgdtable, the size
calculation can lead to under allocation and this underallocated buffer
will be used in memcpy() which could lead to arbitrary code execution, a
Denial of service, or other unspecified impacts.

Upstream patch:
[https://git.u-boot-project.org//u-boot/u-boot/-/commit/fc16c847a1c9c6e0e=
e1f605849cc500a04c21602]

Reference:
[https://nvd.nist.gov/vuln/detail/cve-2025-70293]
[https://security-tracker.debian.org/tracker/CVE-2025-70293]

Signed-off-by: Mandar Kamble <MandarMahesh.Kamble@windriver.com>
---
 .../u-boot/files/CVE-2025-70293.patch         | 46 +++++++++++++++++++
 meta/recipes-bsp/u-boot/u-boot_2026.01.bb     |  1 +
 2 files changed, 47 insertions(+)
 create mode 100644 meta/recipes-bsp/u-boot/files/CVE-2025-70293.patch

diff --git a/meta/recipes-bsp/u-boot/files/CVE-2025-70293.patch b/meta/re=
cipes-bsp/u-boot/files/CVE-2025-70293.patch
new file mode 100644
index 0000000000..4287f4e680
--- /dev/null
+++ b/meta/recipes-bsp/u-boot/files/CVE-2025-70293.patch
@@ -0,0 +1,46 @@
+From fc16c847a1c9c6e0ee1f605849cc500a04c21602 Mon Sep 17 00:00:00 2001
+From: =3D?UTF-8?q?Timo=3D20tp=3D20Prei=3DC3=3D9Fl?=3D <t.preissl@proton.=
me>
+Date: Fri, 9 Jan 2026 11:25:07 +0000
+Subject: [PATCH] fs: prevent integer overflow in ext4fs_get_bgdtable
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+An integer overflow in gdsize_total calculation could lead
+to under-allocation and heap buffer overflow.
+
+Signed-off-by: Timo tp Prei=C3=9Fl <t.preissl@proton.me>
+Reviewed-by: Simon Glass <simon.glass@canonical.com>
+Reviewed-by: Tom Rini <trini@konsulko.com>
+
+CVE: CVE-2025-70293
+
+Upstream-Status: Backport [https://git.u-boot-project.org//u-boot/u-boot=
/-/commit/fc16c847a1c9c6e0ee1f605849cc500a04c21602]
+
+Signed-off-by: Mandar Kamble <MandarMahesh.Kamble@windriver.com>
+---
+ fs/ext4/ext4_write.c | 8 +++++++-
+ 1 file changed, 7 insertions(+), 1 deletion(-)
+
+diff --git a/fs/ext4/ext4_write.c b/fs/ext4/ext4_write.c
+index 5b290f0d80d..1483e9955c0 100644
+--- a/fs/ext4/ext4_write.c
++++ b/fs/ext4/ext4_write.c
+@@ -108,7 +108,13 @@ int ext4fs_get_bgdtable(void)
+ {
+ 	int status;
+ 	struct ext_filesystem *fs =3D get_fs();
+-	int gdsize_total =3D ROUND(fs->no_blkgrp * fs->gdsize, fs->blksz);
++	size_t alloc;
++	size_t gdsize_total;
++
++	if (__builtin_mul_overflow(fs->no_blkgrp, fs->gdsize, &alloc))
++		return -1;
++
++	gdsize_total =3D ROUND(alloc, fs->blksz);
+ 	fs->no_blk_pergdt =3D gdsize_total / fs->blksz;
+=20
+ 	/* allocate memory for gdtable */
+--=20
+GitLab
+
diff --git a/meta/recipes-bsp/u-boot/u-boot_2026.01.bb b/meta/recipes-bsp=
/u-boot/u-boot_2026.01.bb
index 409e5b6790..ca7126b485 100644
--- a/meta/recipes-bsp/u-boot/u-boot_2026.01.bb
+++ b/meta/recipes-bsp/u-boot/u-boot_2026.01.bb
@@ -6,6 +6,7 @@ DEPENDS +=3D "bc-native dtc-native gnutls-native python3-=
pyelftools-native"
 SRC_URI +=3D "file://CVE-2026-46728.patch \
             file://CVE-2026-29009.patch \
             file://CVE-2025-70290.patch \
+            file://CVE-2025-70293.patch \
 "
=20
 CVE_STATUS[CVE-2026-33243] =3D "cpe-incorrect: NVD currently maps this C=
VE to denx:u-boot, but that mapping is incorrect for U-Boot; the U-Boot-s=
ide FIT issue is tracked separately as CVE-2026-46728 and is fixed by the=
 included U-Boot backport."
--=20
2.35.5

