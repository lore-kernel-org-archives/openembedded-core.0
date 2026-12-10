Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1160.1796925996806268426
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 10:06:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=Tuykv59j;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=Pd5sfvGs;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BAI5orU704248;
	Thu, 10 Dec 2026 12:06:29 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=TloTR+4mGtkjICKTZHcNrFOy2o705/elu50TOM3R7
	/Q=; b=Tuykv59j+qfdIYhs6JzrMRzc/qjbLexOf/V1Gg1HXrPrCDslsnsQZdR6s
	FhGjJyMhrxtWFjA1H4GhTUzoh+nFHmRmPBJB+01V354p42M/2DtApRRzDn4MxdzS
	cjSW8tJ97SqCMy2k6RKXGDCiUHW0UTHk/N57GnnLpFqej7GOUVv6LuW9gEk3u/xX
	6THY45AqwgEP6MeKL3wWdFinKW7CIiD+/yD/VNd+dnPi45eJ9QyV5tcAD/ZLBQ8j
	CIaD/kjLvYHguQjYlQ2F56fr9z4yJLEzGVSDlbD28gcnBNTU1/bGwWotPLEGWdUJ
	dhxNyJaLcuMYSG3jjIILYJ4OyONgQ==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011026.outbound.protection.outlook.com [52.101.52.26])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jfdt8eww8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 12:06:29 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q2bBtWuY5OObcsNhe1dNV/EfttLcFEDT6s1dj3X17iK59e4s7l4S38uKoh7k9vY6d2o/ix9A+3hYwcF4rV0JUGM2gNIde3K/idY8Vp/4Ct3frIYwwVh0MrTv3cSUC9/TAKkEK+cKADtC2RgYX/PsBY821ZkrluGIXbyjr0vhZyRADS2kMkW0JtsCRKDEsS6+JE9Y0foyICZuCIDgFxhpJt3zQ6SxGIS7/fBfl8QHm7jV5ucePU8/41HAzm8YC9Odu9pKrsHMVv67S7YPgH0zRZ++sgz6rS2YmkbXOC47mTCkl1Dr+7UK6VzcOc2tkHCOg+c73Q9Ja55fHiYGtKwrWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TloTR+4mGtkjICKTZHcNrFOy2o705/elu50TOM3R7/Q=;
 b=C1bMjswUUrPxKibCF9t3UwwcHIpR0Uk35F6pGs25N1Q4Xooq62+LEXbOPoJnxm64he7VPHl4uouoMNB4k21ggjnF5RlmOOqcubZHv1+E0Wc0wrnvlLNY3Jkjf+idT5owp+8Fw0QJ6oGKJe4iQcdWCqWmeraEjdC/zfg3ZbG7Gm2tuUwIKZhugweVy3suJM++mg9bLxKrgN4ajzZSw3Gv+mVQ96ngJ8iPcEbXnte/FUrxamS9tXxj2V06qlH1f/4NuQEsuGksmTe+YPdaal3R/xfJweuBLytJiW8ROlfe7Fe0qK1XHF+1CacHmazKoaLJlq5G6Jj4wFwwjL2VKVQPig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.openembedded.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TloTR+4mGtkjICKTZHcNrFOy2o705/elu50TOM3R7/Q=;
 b=Pd5sfvGsH7jBfRrNQboxzdip3I5O3QoX/81DyBTipA+Gcu7CycHVpnCwTPoU7oNZOAs8lgHmAwhO4G+AZ2wzvrJyKmeX+cKgU1x6BH/03MPlJkg1pRQkoB3Rb2Szh9Z0pp+aat10wT35v6v3KeQff1BlHBNRvWyEePFcxDlsMYg=
Received: from SJ0PR03CA0180.namprd03.prod.outlook.com (2603:10b6:a03:338::35)
 by PH8PR10MB997952.namprd10.prod.outlook.com (2603:10b6:510:3d7::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 18:06:26 +0000
Received: from PH7PEPF00000005.namprd04.prod.outlook.com
 (2603:10b6:a03:338:cafe::7e) by SJ0PR03CA0180.outlook.office365.com
 (2603:10b6:a03:338::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Thu,
 10 Dec 2026 18:06:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH7PEPF00000005.mail.protection.outlook.com (10.167.243.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 18:06:26 +0000
Received: from DLEE202.ent.ti.com (157.170.170.77) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 12:05:41 -0600
Received: from DLEE214.ent.ti.com (157.170.170.117) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 12:05:41 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 10 Dec 2026 12:05:41 -0600
Received: from [10.249.67.23] ([10.249.67.23])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BAI5e9Y1626976;
	Thu, 10 Dec 2026 12:05:40 -0600
Message-ID: <b6f22810-dae5-417a-8ba2-1ab575d5047b@ti.com>
Date: Thu, 10 Dec 2026 12:05:40 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [PATCH v3 3/4] pipewire: rewrite dynamic packaging
To: <peter.kjellerstedt@axis.com>,
        "ross.burton@arm.com"
	<ross.burton@arm.com>,
        "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
References: <20261204153201.710211-1-ross.burton@arm.com>
 <20261204153201.710211-3-ross.burton@arm.com>
 <115d8fef-4b9b-4ffb-8958-8bc81f04d6a4@ti.com>
 <DB5PR02MB1021376D8997A9C5907DBED51EF542@DB5PR02MB10213.eurprd02.prod.outlook.com>
Content-Language: en-US
From: Ryan Eatmon <reatmon@ti.com>
In-Reply-To: <DB5PR02MB1021376D8997A9C5907DBED51EF542@DB5PR02MB10213.eurprd02.prod.outlook.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000005:EE_|PH8PR10MB997952:EE_
X-MS-Office365-Filtering-Correlation-Id: 1907fcf4-bfe5-4a32-6d6c-08df56e84edd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|4022899009|23010399003|82310400026|1800799024|376014|36860700016|4143699003|5023799004|6133799003|261009223027099003|261021121427099003|261021123027099003|261021135927099003|3023799007|22082099003|18002099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6PwNX4oP8s5SOISLf2iRdXPArs4d8lMAHTHTCDNZKYdJNqfVV1iY2OvR4Wkl7zN1h923TyrEXGzQaOKKgIcAfNjMVSle0MgGlKmNJ7bUQophovxGiRlnBE8Di77tJ/6cLcY9cnTeGp1qEBuRCV61f3Y0MlFc5Ye/vVhL/aCj93k4axM6RXiyQUjttkucNUcc8ZqMQ+JW44wNnGNB6zxRAzfakXYN9bIdmbNHS9dmoIRmjnJM5YWpj9YBQFRPuGO5h8WA9bFn6f0F4dPt50m+BYkYA3Q4hYpO3ZRRhlxYRRLbooVkdaojJ7HFMn7lx5O68z9n44ePlAf46T52l9aKgzPRz9GL1NDCsHMsFDWxDgmDCbojXGRDXxW7Bzzjnkf6h1pyUF49DnSsqgLUSG4zPNVYa50Ql4GuiXgCZMcQgHBBLirE4NflPCpwgD0Qyl2Zg1MMlHfPn6EeWzNK8Ds2XOyTrJRDIGIYE7oexs3KMuXpBA7FEb0rSP/uiY3oKryd3TkXPEUr9Skw0B9eRv5pBv5QyygWqlSZu3v22qngsNx3pk4xu/wHayZ/6v4RQHaEEeomz0tHOrg+JBj9TGs5B/ORJ1d1+4fPzmZxO8pJ6VpFsOlXuqs7O9Z0n5Ftefp928oj94iNrh6EC4eZRMVYcU6Im5HsNyE3DA9cJRoBzFM=
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(4022899009)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(4143699003)(5023799004)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(261021135927099003)(3023799007)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SOEOR/fZy4yynJnN8O24AnzFGmTTLpIcmMKgrLFtXlK1ow0Jwx1H7bIjti6pinKkJHLSnKwK7vWl7VU/wR2SUs1n4G/6gSG5FBIY7JND51+bd+/vIOHH/SOp8J9bj+Br+NnpdUWKKbC+412HSOgQcmYHxAbICb/KClJ8bgZp5fsTecP4xeBiZ1fJsCm/cCB9K7et65IwxHXzL+fB9lmDSRT5/wtoUV+TpMfabQeOjZ0ZLNRPq/VE2U9Zr4FhavVR80LxcDW9sZ3IxQ+rp/bvasfi0KDEdpiWtw4VdWcz3690wrp+KEl0DHlGFxvShCcPcC8GpITnEGiHJsX83/qPSB1uVOoHELdg4xtaqz5s/L+NP0gqT4tIYHRboNVGrNx47+9FxrHM9kpL96W9/koy7BZ2dTakt2VSbnxRquchoBrr5KrT7f+oDzAFG6mCeh11
X-Exchange-RoutingPolicyChecked: XoBzlnnQ/FUUxLIITV3bVTGIda0avoPG5YBTixFogP3pkYdW+Que6wIrTWN1AdrUlRv+CYuiX5lXqI0+SP0ritQjanokepWlfZjK49z9fFP54bG7TzQQ88d7YiVgbhGsNfAIwZmdk6ugiSebbJR9Mxs/1TsdZWi6ZKVlsyXdD1jerSt/RTvcGAJdlN0kP6TjCV2It7gBXz2n8+NDYIUvITM1BL0vTxVy1PXtGhY0Hm5TmXzv9nC2tDb2AniVRzWOY0Q7i8vOJlU4jOyg32MseP3vEGL+QZCb2Hnyhuz9dx/6H0pDFMtAuRnP2AR0IhzkmkThbIQ8v5E+wW9Mg3FyHQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 18:06:26.4409
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1907fcf4-bfe5-4a32-6d6c-08df56e84edd
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF00000005.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR10MB997952
X-Proofpoint-ORIG-GUID: Pfp3N5_Zc6Yf0Z-f1g7s7WurK0mYq_nM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MiBTYWx0ZWRfX4HYJag7Z9uMI
 Zn8i8gw5/xh1o7l3jrK0/svlIyVaPepXWBin5IvIaJ0DFEykRaq0cxwIZCBI3q26JIDjd/pJ7mU
 jx6FfO817gk+ONLKHsd4dDa6gWbDx8Q=
X-Authority-Analysis: v=2.4 cv=WOrqzXsR c=1 sm=1 tr=0 ts=6b1aea25 cx=c_pps
 a=hWS9KTtKglmM4LJ/Q12dcg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=Q4-j1AaZAAAA:8
 a=7CQSdrXTAAAA:8 a=sozttTNsAAAA:8 a=B3UTEPbTkUyf9kV4GV8A:9 a=QEXdDO2ut3YA:10
 a=9H3Qd4_ONW2Ztcrla5EB:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MiBTYWx0ZWRfX4qeOmZumNH00
 KtSjxi6mk4dFNNHmIfVqTAcFj0XTgwae9uMsZMlixyM7reKZoMm9ZQAvHmkjOu/NxYXsJ6YoxyF
 PoyIHpINnBKZ9zyry3QDDWePgbYwRlelXFpKLfAm4qE4xyvDytXB9bNa3jXLVeZNXb/RJGP/nsj
 JhyERnoJSM14ix2zTHeLN31ycKxSxgTMVQLMrB8b6j3pvAoTQzlF7P2l/Rwuae1knMmI16C1gBy
 0DwAxCpTEpBkIZi79cSBevOCGc6X4+29rZw4nkHVDhe50uMvgdN9bBaI2R1VF4pX6p1/MRj6GKS
 ezbhmOBGGjYhP4CDN5fRB3bvIbLesHVYOkWGNkUFOPj1Bj3kGhKUre/i2FZFSx5DV4sLHiQDA0v
 aV8uPKnDVqVpyOJnS82mNKIeM2nGEZSysdsrAkoEdzj48jwhtTWN81faSKK6VZ06cyOfHdJRBCl
 pTLJ9e9iOoWduSlPj1g==
X-Proofpoint-GUID: Pfp3N5_Zc6Yf0Z-f1g7s7WurK0mYq_nM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 suspectscore=0 clxscore=1011 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100072
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 18:06:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252555



On 12/10/2026 11:57 AM, Peter Kjellerstedt via openembedded-core wrote:
>> -----Original Message-----
>> From: Ryan Eatmon via openembedded-core <reatmon=ti.com@lists.openembedded.org>
>> Sent: den 10 december 2026 03:36
>> To: ross.burton@arm.com; openembedded-core@lists.openembedded.org
>> Subject: Re: [OE-core] [PATCH v3 3/4] pipewire: rewrite dynamic packaging
>>
>> On 12/4/2026 9:32 AM, Ross Burton via openembedded-core wrote:
>>> This recipe split the packaging dynamically using do_split_packages() as
>>> is idiomatic, but the author was unaware that the function returns the
>>> list of packages it creates.
>>>
>>> Thus, we can delete the manual iteration of the packages that have been
>>> created and set the RDEPENDS directly.
>>>
>>> Also remove the redundant -meta packages, and set the dynamic recommends
>>> directly on pipewire-modules and pipewire-spa-plugins. There is no need
>>> for those packages to contain nothing but a dependency on the -meta
>>> packages.
>>>
>>> Signed-off-by: Ross Burton <ross.burton@arm.com>
>>> ---
>>>    .../pipewire/pipewire_1.6.11.bb               | 98 ++++---------------
>>>    1 file changed, 17 insertions(+), 81 deletions(-)
>>>
>>> diff --git a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb b/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
>>> index 18a586282c3..8c06c451df5 100644
>>> --- a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
>>> +++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
>>> @@ -149,9 +149,6 @@ PACKAGECONFIG[vulkan] = "-Dvulkan=enabled,-Dvulkan=disabled,vulkan-headers vulka
>>>    PACKAGECONFIG[webrtc-echo-cancelling] = "-Decho-cancel-webrtc=enabled,-Decho-cancel-webrtc=disabled,webrtc-audio-processing-2"
>>>    PACKAGECONFIG[wireplumber] = ",,,wireplumber,,media-session"
>>>
>>> -PACKAGESPLITFUNCS:prepend = " split_dynamic_packages "
>>> -PACKAGESPLITFUNCS:append = " set_dynamic_metapkg_rdepends "
>>> -
>>>    SPA_SUBDIR = "spa-0.2"
>>>    PW_MODULE_SUBDIR = "pipewire-0.3"
>>>
>>> @@ -179,80 +176,20 @@ do_install:append() {
>>>    }
>>>
>>>    python split_dynamic_packages () {
>>> +    pn = d.getVar('PN')
>>> +
>>>        # Create packages for each SPA plugin. These plugins are located
>>>        # in individual subdirectories, so a recursive search is needed.
>>>        spa_libdir = d.expand('${libdir}/${SPA_SUBDIR}')
>>> -    do_split_packages(d, spa_libdir, r'^libspa-(.*)\.so$', d.expand('${PN}-spa-plugins-%s'), 'PipeWire SPA plugin for %s', extra_depends='', recursive=True)
>>> +    packages = do_split_packages(d, spa_libdir, r'^libspa-(.*)\.so$', d.expand('${PN}-spa-plugins-%s'), 'PipeWire SPA plugin for %s', extra_depends='', recursive=True)
>>> +    d.setVar(f'RRECOMMENDS:{pn}-spa-plugins', ' '.join(packages))
>>>
>>>        # Create packages for each PipeWire module.
>>>        pw_module_libdir = d.expand('${libdir}/${PW_MODULE_SUBDIR}')
>>> -    do_split_packages(d, pw_module_libdir, r'^libpipewire-module-(.*)\.so$', d.expand('${PN}-modules-%s'), 'PipeWire %s module', extra_depends='', recursive=False)
>>> -}
>>> -
>>> -python set_dynamic_metapkg_rdepends () {
>>> -    import os
>>> -    import oe.utils
>>> -
>>> -    if bb.data.inherits_class('nativesdk', d) or bb.data.inherits_class('native', d):
>>> -        return
>>
>> There is a problem with this patch.  We are turning on the pipeware-jack
>> config option and with the above line no longer gating the dynamic
>> packages to not apply to native/nativesdk  we are getting build errors
>> where the tool cannot find a jack-native package to depend on.
>> Previously we were depending on the the -meta packages and everything
>> built fine, with this patch I am having to force several packages to
>> build native versions.
>>
>> Not sure what the best solution is...
> 
> I have noticed this too. I have sent a patch to restore the
> 
> PACKAGES_DYNAMIC:class-native = ""
> 
> line that was removed during the migration. This solves the problems for
> me at least.

Nice.  That does seem like a simpler solution.  Thanks!


> [cut]
> 
>> --
>> Ryan Eatmon                reatmon@ti.com
>> -----------------------------------------
>> Texas Instruments, Inc.  -  LCPD  -  MGTS
> 
> //Peter
> 
> 
> 
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#252554): https://lists.openembedded.org/g/openembedded-core/message/252554
> Mute This Topic: https://lists.openembedded.org/mt/122592844/6551054
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [reatmon@ti.com]
> -=-=-=-=-=-=-=-=-=-=-=-
> 

-- 
Ryan Eatmon                reatmon@ti.com
-----------------------------------------
Texas Instruments, Inc.  -  LCPD  -  MGTS

