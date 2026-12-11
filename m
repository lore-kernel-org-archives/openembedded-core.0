Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3149.1796953457330940936
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 17:44:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=hAaNvnND;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=mVTgsmmj;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAMav0j1609881;
	Thu, 10 Dec 2026 19:44:11 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=xsWJKSIo2b60M0m92DnQHzx7fXc6zfAvokiEHAQ1y
	EM=; b=hAaNvnNDR5Bq5LDoY3POwPz1Y/PkSrsxnUgcHqLMjtvL//GZwbPZiMWzB
	Zr/MYL1aPuv9oaJvBQf0Gn6+rIKOp9PGH7IE9Tk1Bbjh9GnU/Zxjsc24SHVlzta6
	G9Dfygk4+4BGQjSDd57a0Sx1spLy4xgETZiTqgvkXJVJKuV/seDzsT5x+vj5dW5x
	Tz9lpxQn4BbUFzsgREkD54ZXBIgtS1kI5qbuMoxKc2hwlJ/XE/ukowCucGtAk3Zz
	fUV56wgztvb9TkpGsJ3yf3mMH8ysi4HcEe8WekCjV2XBj5YwJZsSg2YOR5HJKe/n
	ye5+8CfWnrpNi6/BwPOa1FAFtG/Cw==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013008.outbound.protection.outlook.com [40.107.201.8])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jfy1dty5h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 19:44:10 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T3W6TS9D6cjpBSoJe2b+/PvLpUhThQGRMknsWmFsEEiNCWJ5nk1C2blOuWJRfWy/rXd6uPIns4xyoiCdGC5ft1sd9qjUybsW0Q0mtcd+VSiamwNh+XlkSvSH8YNrFEdVlVaMwg4+sDvD25JW7hZ6ZzspG1rSJXfG1TsWQB7Bl5OJ8K7PNU4Na7nM9o8iDK/RmTljRxDhkBvHEwUsqVT4BDPSjb3ewFPorpRSC5fgpwknVqtVXI1JwvWxMN8eJ67WpD7FecDTqSo1DKPlsVKcV9+ih4ff1Cuv/8UDVlk3ZNGGlliu+qKGALCbeSotVnYYxLfvcYQR8Eb7zPb4ekRaFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xsWJKSIo2b60M0m92DnQHzx7fXc6zfAvokiEHAQ1yEM=;
 b=IdV8xcua4/CjI2wrXWQezip5dIaAAvyWpvji76bSYPNYKq/q+aa/8yiWFyeFw2aN1uNFc4jK53rq9hnBF6R+pMl0Fq05pQS0ewtQRheZJO4884HM5RWexDzFhnt3ianSjX5NJLjX2anWzItH83EKRzI/qX9mXd2+J0aCr3nRoGNa/tCRu4FzkPyzO9B8P1Wqn0LqSYb+ywGxFcBNJA6xjKSebTA1xbIoUK/ByIyYw5gaLTR7qeTZCSDdMn3N7fMRZbsa51JHsXjnMdTm3ZbxBkeq2EsRWx1UpS6k1Shd+tmKYSUnZtOWds67gsG6763Qn+ViznndbaFrzWCScu4sdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.openembedded.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xsWJKSIo2b60M0m92DnQHzx7fXc6zfAvokiEHAQ1yEM=;
 b=mVTgsmmjUwuSlopXMSSLyZDEEaQVaBOZ83IMJDqQDJQWlhcrOFchzSukKW1l+Vc68I8XMOaS1R3z18bUxpM42E/s7Rv8Fz8ZCFhaAmk1Ri9Fkdg7dntVwBhmovyUNdREVRfHsbVx8n5+Z+wlO6ZCRT2BRGtrr6i4o4hu35u4vsY=
Received: from PH7P221CA0042.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:33c::10)
 by IA1PR10MB7388.namprd10.prod.outlook.com (2603:10b6:208:42c::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 11 Dec
 2026 01:44:08 +0000
Received: from BY1PEPF000264B5.namprd02.prod.outlook.com
 (2603:10b6:510:33c:cafe::2) by PH7P221CA0042.outlook.office365.com
 (2603:10b6:510:33c::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 01:44:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BY1PEPF000264B5.mail.protection.outlook.com (10.167.242.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 01:44:07 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 19:43:39 -0600
Received: from DLEE206.ent.ti.com (157.170.170.90) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 19:43:39 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 10 Dec 2026 19:43:39 -0600
Received: from [10.249.67.23] ([10.249.67.23])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BB1hdlt2260581;
	Thu, 10 Dec 2026 19:43:39 -0600
Message-ID: <97a49e51-c257-4f9a-96ff-222dd346068c@ti.com>
Date: Thu, 10 Dec 2026 19:43:39 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [PATCH v3 3/4] pipewire: rewrite dynamic packaging
To: <ross.burton@arm.com>, Peter Kjellerstedt <peter.kjellerstedt@axis.com>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
References: <20261204153201.710211-1-ross.burton@arm.com>
 <20261204153201.710211-3-ross.burton@arm.com>
 <115d8fef-4b9b-4ffb-8958-8bc81f04d6a4@ti.com>
 <DB5PR02MB1021376D8997A9C5907DBED51EF542@DB5PR02MB10213.eurprd02.prod.outlook.com>
 <C470728C-E7C3-4EF5-9D44-823F58692DC7@arm.com>
Content-Language: en-US
From: Ryan Eatmon <reatmon@ti.com>
In-Reply-To: <C470728C-E7C3-4EF5-9D44-823F58692DC7@arm.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B5:EE_|IA1PR10MB7388:EE_
X-MS-Office365-Filtering-Correlation-Id: e3cc8d0b-7250-420c-267c-08df57283ed5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|4022899009|22082099003|18002099003|261009223027099003|3023799007|13003099007|261022075727099003|261026121527099003|10067099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: OrXs4JwFdW8mDK2iyL4jsnGBo/5UThnaW3ZhjC5J7cxmIjQCL+FTviD+fe/PASY+NL/xHmLFd6Mgr4QRS8HZT5cQicLVcIPPKbdN6GToJTGhmJ+hdU8FqlnG2b08Cu+omvUDtPtqRJBaODiixcCyxhp1IMZqBbt4Q4NXJMiHnitVjvcm2vIKVZqF2GdftMiBlIATGgI68HT97g2/yA4AxrIgvp1hs/cxYEA1LxKLMmNfA+qbVJf9f5ckjCA3slN62qV1UPRo6wZm8t+Y0VQ65s4uWpf78wsXZB1MlxTYab2g+Cgm3YTBDBtYyoL5f4FRgRUZ8PWxVzUulvIDfKSmxsBLWYmDVms7tD1EN7t1rxK38YyTxiyYXo0gtNCZuPyAFpbmxb3tl74jLxXkG3OqBnQ7q2U1JiWfrFcdYCwGCIQ7YPbh9cnIblSucPSUU3yDxIeIqkI0aKCKrt0UL+wIyHHe+G4dnuCs3CjgEyAJCjK+GSLMU4hCME78WGNg1wkrIysGVfzkTnDifazRGjbq3bosYTPaqCXPcwkN1fzfa/oJNauLJGhcySK8Q8cUFcWsVTAuYKv+ZSvVZI7fNUrZlidkhVNjeqBpnpbbXRDotEf3fDg1SSfjacbawVnfTL2VIuWea0H+lTizH9J81UTB3jeefdxfSzf/Wgo+fc1CldM=
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(4022899009)(22082099003)(18002099003)(261009223027099003)(3023799007)(13003099007)(261022075727099003)(261026121527099003)(10067099003)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: LHKescCQbJBhgt8+vaplYC1orcm64Jba0d0fN269HelqE40Vp/TNfK8ZGT3RB/JKb/g0BCZCURuso8ccp5G8NeIPTtExLFHjZvs6McCvStOlEND1WWUDX7QiMEsms+RigWmHGv91C1QZfF7Ae/BWVELHAFv2iA1HY2b+Dsu55DKiHMI/uW8l7Sl9dgsy51bhV+mGL/omSZvQmHhew7oNVGJXL5nQ6WwoXnnT1FFHBAwgCApvAVowaDiSlm/fxTkJEHCWsA/Op2WzRVY6YLNcnDrQz1nm1VJSdEmT1yufKXplURNDi3miWnQ9v5rOntsRKLp2GZM+3mv4JvEmTw+sUL6uB2OXuGnCxarzIiN3ZGV43xG/8ZKl0QyiI6jsCPhmpNMENJ1Fklxx2pwdHAbdCzaery40b24LeGSMvVRgPrXs5QFYdifmMm1IIslx6z6N
X-Exchange-RoutingPolicyChecked: SrgibVOIU+SSDnedMpJwFlLePcPpKLqskWF+2ho3AcFGK+JCx6/YAMzQoap3rMn6XIMQuzfBtyFxArsXdx95NmP77xfno3lf3SLPvhSpu5yvesLozxsRZJVceDc2ydqoy/fYILwXIhQc/xYmCw/WwVipLC5vqQhWJE6MCi6XNtWPoS4+yCf38L7v0jWB1BGNp5QPckPGx1HBMWePG3xsbdtv2G+ix1NybXAaO4dOSY8+ZsarcnndXdsSRLLZ2q6EaGyH2MJRIxnC0iW+GcnsXVA7F7zbwnxItUA2xTqvxVY7zWS8mMY/xiJAdpMvrvsVqK7uOF4iS44o5g9ydogjZQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 01:44:07.2997
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e3cc8d0b-7250-420c-267c-08df57283ed5
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B5.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB7388
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwNiBTYWx0ZWRfXw+cq9nz+jNgC
 GfuLCJdv8Mg7Vpu46N/qgxP0bDbp8K233I9Xnnjd/Y/5ohANBKsHl1BZkj+zEKQvvxu5cofyDeE
 s/l+JWd6Vfcf3jSTtQTM+MVLDhgFe/MWMxkJnsVFuOrSF3ni+m3uUpIKkYcWaoFXcreTbo+jLuH
 JiEo9kpOIHSpMZnNJZ0CCaLa/1vwlvlyCjY6HLlZVBNZzpz/MOqkVWPUJ1ZIiXoxEV8llCTBdlc
 qHpyyBOHihMhQ67keF75SZr5bvAtR/KMDCpLSrDgGYIt7F7N2taPLY6Y+QsbrIeQ3PR9IoYUgEW
 0+F4TmVh/FQEVXWpfz5YXKs4MEMOhnwN1vjfivDdl65+wfPQOys0rTTltlLmigvwh2wF+2HXU20
 QENaNNNe/YkfPbI9WtTMUXe/8Nv7yTNk0yMtORTDhyBpjn3uV8blXxesIRZ124Eu6SGajkJZkhd
 sCscXvAzzS+OKHTo7bg==
X-Proofpoint-GUID: e7_IALfEvUEoXFucZs2mGpF-d0ATW0Zb
X-Proofpoint-ORIG-GUID: e7_IALfEvUEoXFucZs2mGpF-d0ATW0Zb
X-Authority-Analysis: v=2.4 cv=fICsTpae c=1 sm=1 tr=0 ts=6b1b556a cx=c_pps
 a=jhI4MnfeDZ9+1dpq/RhspQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=Q4-j1AaZAAAA:8
 a=3-RhneuVAAAA:8 a=sozttTNsAAAA:8 a=sV5uSkTvK5plycw2P9QA:9 a=QEXdDO2ut3YA:10
 a=9H3Qd4_ONW2Ztcrla5EB:22 a=VLVLkjT_5ZicWzSuYqSo:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwNiBTYWx0ZWRfXzqwr6P0ZnhyS
 mN0DnM6xpl8hT8TnCmnPvKfv5u2aS4/LRFj1ypy5iLE339l+9JIk+ZJM2ObNUb2YR3e1KzdyNd8
 H4vPxBhqrjWy61F3ht0Z7Ov1RWrqr0I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 spamscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110006
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 01:44:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252585



On 12/10/2026 1:48 PM, Ross Burton via openembedded-core wrote:
> On 10 Dec 2026, at 17:57, Peter Kjellerstedt <peter.kjellerstedt@axis.com> wrote:
>>> There is a problem with this patch.  We are turning on the pipeware-jack
>>> config option and with the above line no longer gating the dynamic
>>> packages to not apply to native/nativesdk  we are getting build errors
>>> where the tool cannot find a jack-native package to depend on.
>>> Previously we were depending on the the -meta packages and everything
>>> built fine, with this patch I am having to force several packages to
>>> build native versions.
>>>
>>> Not sure what the best solution is...
>>
>> I have noticed this too. I have sent a patch to restore the
>>
>> PACKAGES_DYNAMIC:class-native = ""
>>
>> line that was removed during the migration. This solves the problems for
>> me at least.
> 
> Can I ask why people are building pipewire-native at all?

I don't think we are directly building it.  It is just turned on 
somehow.  I'm sure I could dig in and track down where the dependency is 
coming from...

> Ross
> 
> 
> 
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#252558): https://lists.openembedded.org/g/openembedded-core/message/252558
> Mute This Topic: https://lists.openembedded.org/mt/122592844/6551054
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [reatmon@ti.com]
> -=-=-=-=-=-=-=-=-=-=-=-
> 

-- 
Ryan Eatmon                reatmon@ti.com
-----------------------------------------
Texas Instruments, Inc.  -  LCPD  -  MGTS

