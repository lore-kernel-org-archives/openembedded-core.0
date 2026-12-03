Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8938.1796282383195305804
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:19:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=NBcDZXyq;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6797af1ae8=abinivesh.ga@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kXtx3019816
	for <openembedded-core@lists.openembedded.org>; Wed, 2 Dec 2026 22:55:39 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PPS06212021; bh=VM2Nuga6uR7EWB6aQYCIkm
	W/ZpzpCNnxk+SKHuBEvXg=; b=NBcDZXyqZ9ES6WRPILNp68Bxa+Z5yPhWV8kJBv
	gaTrVJc63P6BqYvIjDbD2ysiaj9BcMpFDoExANkz+fn5WxetfQzvcaM/Lg0nOLyw
	vUMpI4yxsvco2mzEmdN3f9h2FMhUFbII95i6BoEF6yJ0SF68MQ2sG3M1kd6Mg6bo
	WgVSlYoswAfsCT8I5ILJaOf3XhpE9PxXpuxLqt0gOTfrMNuB8NxjG28sLi6GfnJM
	lsYRG2uEe75NuNc7Lfu/E6fYHFtx4dsccRUDZuCGDLDxqgZmbi91FSoDIBGJVxOz
	776Cs3LnXHY1feMF2uesG2OatRI+uhpFdBKLfxJ+aPztwMkA==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11020136.outbound.protection.outlook.com [52.101.193.136])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7ybj08jh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 22:55:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UtYe38Lw403cZQsXd2n0iYU/4MpvMermoFlFBueQ5mMKkba/7wjyhicQL4D6WjA3KNtPtySVYf6s0pQqwbCuxaV0qJelx8VM/o0m+g+Km93qvqS3iM1Pjlz8S3UYM9VmiPIvPLXjGZV3PDEFufTiMjB7W6HGRVREKJQQAVBrqkvvsTBRqW3Dmb1rxjMSV0xWCZznDrFOMQykAWpwauUq+ZfTc0SyVlz6bwqFAbihh+FOvwCKpSP9inH+tbo7UHn/xNltW+kuKUUhatpfsvhogzzO+NnUF9kJVF0Nylc7OG1n9357Udrab/+q0ES5odHUcSGdaObGXJvg+YflKMnr3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VM2Nuga6uR7EWB6aQYCIkmW/ZpzpCNnxk+SKHuBEvXg=;
 b=jOiSGJU61tQTCUj/E61CjfCr4NY0GjqelYITb9/MPgOxnwTxqs1mbjUMGSqzp1M8lz1hb18Wn2nDexGTjd9AgDxGo36uwxz9TuWweYXkVlaLdlhmmlfS3Ah3+QEVFbLMDEhQDr6aFyQjLng5mGImLEimqyS1XrCIsFjf3BCtkj2i7/gFj2xSiXiNxL3DLpfzMjgXvXs6rTpgupaYdiE0vkQaUFb/tHIiwNSUPP3JhFKlzacAwz5PbAC5o7U90cIcsFhsE52Qx32fvJ7cHkNwLizGQMO/OLo6E6cLxS2A2oKLYro82KTfB1PccsP/JtsUhAPU9YZImuuI5mSIspVi3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Received: from PH7PR11MB8012.namprd11.prod.outlook.com (2603:10b6:510:24b::7)
 by IA4PR11MB8915.namprd11.prod.outlook.com (2603:10b6:208:560::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 06:55:35 +0000
Received: from PH7PR11MB8012.namprd11.prod.outlook.com
 ([fe80::71b7:7099:a6b4:4bbf]) by PH7PR11MB8012.namprd11.prod.outlook.com
 ([fe80::71b7:7099:a6b4:4bbf%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 06:55:35 +0000
From: "G A, Abinivesh" <Abinivesh.GA@windriver.com>
To: Yoann Congal <yoann.congal@smile.fr>,
        "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
CC: "MacLeod, Randy" <Randy.MacLeod@windriver.com>
Subject: Re: [wrynose][PATCH] ffmpeg: Fix for CVE-2026-75143
Thread-Topic: [wrynose][PATCH] ffmpeg: Fix for CVE-2026-75143
Thread-Index: AQHdfL7fYIe0ns467kiwmMx0NY00yLdJ6YCAgADbfd8=
Date: Thu, 3 Dec 2026 06:55:35 +0000
Message-ID: <BY1PR11MB8031386978451C8AB5BAB695964B2@BY1PR11MB8031.namprd11.prod.outlook.com>
References: <20261125092501.731392-1-Abinivesh.GA@windriver.com>
 <DNACOR9LS1X4.1074TBIETFB4V@smile.fr>
In-Reply-To: <DNACOR9LS1X4.1074TBIETFB4V@smile.fr>
Accept-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_Enabled=True;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_SiteId=8ddb2873-a1ad-4a18-ae4e-4644631433be;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_SetDate=2026-12-03T06:55:34.360Z;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_Name=INTERNAL;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_ContentBits=1;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH7PR11MB8012:EE_|IA4PR11MB8915:EE_
x-ms-office365-filtering-correlation-id: 2f477f84-6af1-46b9-a508-08df510a6e42
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|4143699003|11063799006|13003099007|8096899003;
x-microsoft-antispam-message-info: jxKmpp66OPvMYMCiHFU6NlkdMWQoW4j8oGZ7Sm8vkuTQe87HLlicTY0ktkZqllvqNgWFgE5/eUmtjsbSv/QTc6Wxu9SopDFbrGpqHrXILc5378KesaqHnjd3UTNs/YQ/n2Ox4KbAyb4Qm1MpJps27COb+P79uPXxAinLOkfpNwmL4pf2z2ktAetVhMkI6wnvO0A+c6ESakv1M2M2V+L7JvodsxJGMEaT1IYI/6GbLLP6SBwE3iIyGaeTC/fQiaErYscLxoXbjCRGG+KDzcRlUeqZ8KuIXZTwJh/0Y58PVeXSMBkGSgEiRBoT7jYip9EeassEBYP2MShk+ZyRjHAWXUIvq0/j2nh4OzhwqczXqPK3lE87HbZnryvRSVCI+cCBElgzE1Jle58JgLE92ZrkK46RMktIsfkMqMzrJTB80gfl8i6tm+8rAnxeSfhEqCFLPXZpgGdDd9i28XzKvZeXVXK+baFKpA0oo0Xk4GGrZsySjjiTg9E92B+jjGePV9NAzHj22/eXE7ZXwfkd8hiCP9lWJDXVDzNNsxpVSUgdln6s892LEqsPXBkgHZJnFRTr4lKLgElXlwSEPAZgmewJjhrnWA9ZQj2WIwpKDXq0vDoTChZKusF5SwYUJZjDW5BrhQ+FsmD5vCfmok4SiqOde0zZI2hY9/V2qphVdLe16SI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR11MB8012.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(4143699003)(11063799006)(13003099007)(8096899003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?JLmR+qHuChVtIZemLJw9WqzMy3GBGZvhYbjZa5D3oXRwVKQnxwuwUpSoRZ57?=
 =?us-ascii?Q?QK19IhaCCqStpz6FS8ErQhLb0cg6BNZHfgUpOAnAzZUvTlj4TI+0jYbLZjgy?=
 =?us-ascii?Q?svzo1pJx9F6ibnQ8kEwqqiqVwHojqHCAWo7G0gexXBRb+ea5qYGHok6oRUMJ?=
 =?us-ascii?Q?WThGAXICyO8QNkcSu6wXWMeZvouIhWKuLy0Xjaqlzvc77LQ70A2p9USfLqcj?=
 =?us-ascii?Q?j5G0ZPwJDfohR6Oi0dpRY48+NHdx736SSWiGkeUI8mg0kSNg6XSllYofXAkU?=
 =?us-ascii?Q?8w2RkmGYynFWHnGPrxxa28NrVyorqRhW5sgnf5J375JfvqhaYUog7z2x89sI?=
 =?us-ascii?Q?jn8pco2OFwsn/BDKSNWqYZqiMZG0B5YMNzYbxpuEm6xS1k3R95xA1kgOE/34?=
 =?us-ascii?Q?Yp+NnLD7u722jMlWzhIUiT3SUorzosoT2aeJHrUsw5svf+q29DapRKrQX/H2?=
 =?us-ascii?Q?gvruxH9j/R75ntQvJHPcY0pm6OXXH91dVNdzur6QQr8ZNuAIlzdIIj2D5+C3?=
 =?us-ascii?Q?8ceJRq8JeMo+m5FwB6H8xTr6NBvXKEWPHmZ7/h57b3ZbynnfPdtOU+c4mMdK?=
 =?us-ascii?Q?VXSKo5y5jKHL2W8ReVPJeGrUXpr/fMEMzFR5w+CqmXsdNhs//ovcmBtMfuOG?=
 =?us-ascii?Q?eY0/ltUlGeQKCR/HaZjsz4PV+1venPglrRgdHI8Xlzxb7ddIFsI6LnJwZ0CV?=
 =?us-ascii?Q?gQPtm4rpxeo0kVqYfZC8AJCNjROetN711Xk7exRMdVT+YRr5yy6swLaNKdiq?=
 =?us-ascii?Q?tIc6gxJ57BdFdi8eRs+wXVCkyzkzZeMdnrHdNdjJOAI57l5f7wkXbFNqhUTb?=
 =?us-ascii?Q?YitG0+9Xw/4eSDP/Jyon6Z54qs8I3yA5wcGfksdFZbsZ0AaRZDgYc4qp6iAb?=
 =?us-ascii?Q?2JFpmayOiRC7PF8d8G9kD5f10foqlO4qqe7SELG1L1PtO26gSZM3zjSKqG1z?=
 =?us-ascii?Q?Fd8StlONsBxa2S8WA706F2DyLbWMl9TI+LsoMhmaDjBkeGXZ17tQg3hQsJ0q?=
 =?us-ascii?Q?afF6HqiFEfrD+2U7tbGBnOKWYUBlFZ7hTl6KIrYV0O8MSdM309KvXcib+5VC?=
 =?us-ascii?Q?HOGlMjnBzvwj3UZDA4p8vI3coQdkyspsUIer/QSX41T6E7zaYGg5hsLfRSTC?=
 =?us-ascii?Q?oOz+g+7DuGTB0zGdWfv6CfJIQg65hC2WxbBrUEwrS32eITYyrIAnDHmYJ9En?=
 =?us-ascii?Q?7d+EUqY1yF8jaZIWwrr1P+Dsg6Reyc4p7EXGwygsF8cNPX48FKBVdqcX9/Jd?=
 =?us-ascii?Q?4iu3tu/yImuGck5Brbj8OXh1YIEX9NlpT63DVV5hhF2CD9SjrDcKfTDyogbk?=
 =?us-ascii?Q?9FcrIv+Y+5BaGhyXET0xS1NdarhsX94yT58NDT4wpPQa+sDt2e2zqC594jyT?=
 =?us-ascii?Q?NJ660UkROnMTu1J9VUcvelq1iLfycBHXGbmE8YhmYJpIQ/yl/kKwmkBogXfU?=
 =?us-ascii?Q?/K0SpHuwRMNDzA6+JQ33t+FY+UI320Dzj65ODtVwDCWoVff8Din+UrRIAIOF?=
 =?us-ascii?Q?4/S3zGqzp+QOWFzXITg1c0sLvDqgGbRscQIWxfCjKfzfhWzhdYhpZ039kfae?=
 =?us-ascii?Q?UZR3a99tfop7HFZsrG5gU/hWPLnJH1qrgVIIaA/ctFIAaZRAY4jDt/6cXw+E?=
 =?us-ascii?Q?uvDw+H/PY2naqSZVG5JjMrLmvy5s5vPTE+R0gUK8oBv9KOk1YrhTWHHtP4fb?=
 =?us-ascii?Q?/GGUGvxFbG2Tpbykrc4rq3WsK+YZa7jIcRTsSJ8nMYldiBXJcQ/786k9/7ZR?=
 =?us-ascii?Q?GbWYnLvjWA=3D=3D?=
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: j0+M3Ek5b4xcyMifsgtbqCjA9G9d0xTxbb2kfDpbggYTxbiu/4MdXBpRd37pttx0vFZscOcHGDXeXReG7PG++ebDfDG6g9UmlO4vkJ2GqXNHy4MGfGe7VbjnjlVB2nCuwhF3pbI9BKVtmEbNPMHLAhLw7YsNn9fPHQc90Y+p6p1bwrV3FWuGVnmm96NrEwnczwoGYXTDk2sPVRFMZhRQW9ue0KBx9x8LQJTCFKMO7LCZHvc9x3mJh5xpEpkAdzB3+riZoovEIZzo1ZRNnRnuNO8gbq5LSzTAG1AcsCudrPuZ6Bo1vNXIFrA3nEVGG4Uy7VxG+I7QsdH6WqlqtvW2Xg==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB8012.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f477f84-6af1-46b9-a508-08df510a6e42
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:55:35.0993
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PfkvzlJ8nBvq+Gjp3Az4wmM0P7PQv4KFaaTphMJw++BjaSFO1UEDSfnDLFT79DB3qnDeoE3gvS93li8WcADoz6MlcZ6wTqmcX7ypi6aoCbI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB8915
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=TbEDJhQh c=1 sm=1 tr=0 ts=6b11126b cx=c_pps
 a=7KKYEoKmDP67vAiH5G4Tpg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22
 a=emhf11hzAAAA:8 a=PYnjg3YJAAAA:8 a=VwQbUJbxAAAA:8 a=t7CeM3EgAAAA:8
 a=Q4-j1AaZAAAA:8 a=wvPkM9v7g1_ikmSEda4A:9 a=CjuIK1q_8ugA:10
 a=QU4iSr38xhXz8vZc:21 a=frz4AuCg-hUA:10 a=_W_S_7VecoQA:10
 a=HLUCug_QN4oeKp6PugZw:22 a=FdTzh2GWekK77mhwV6Dw:22 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-ORIG-GUID: XrERB7RODWQtJ4_f35nUpr2QR1jzTZRz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX0c32wSIeOfQ6
 h2srqNQzqMovHXhjhDPODvek1WT99vqGXmF0jBB12Nv6ejdFS8FkfPITyVgNf+Za96APdkDrlRJ
 fNeiTPPIGdO0ZKtYiulN558hUH7YI8/1BlPe8sfFiH9HtSXuZLIp6YgkXWZilgV6jMzjxSLBkyN
 R4KM6QErbl1HikyZSuJzJlGcBNZ+wBH1mGmEfn8aua3EMwVNxVwC0OedTr/AGGywYHvLinFORp0
 xQOX5VYXb1A0wybape0ObgNZYxKDbACO4BxS+t6nna1wVSeaGknFXUANbtCRxGNXz1kqnUkm7Q6
 gW7VjdYA4ps4o2C8fXJ/a6ixvJ92uKbQP4BJq1ZU3n+5ITpn/QBj7hEHu6ZK9Bvta14Rl1kYe6z
 GdyjiT75Or06J+e5O5WwWP+uMX/m4rjm35oQv75CC9xLQzLNgGrbBw8qHgiRXYvJdEIj5jXRbu5
 +YPX2kEHlIjr7AQENpA==
X-Proofpoint-GUID: vOcJjecTXqe45zyz--oGOXPpn7z_Lyy4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX9ZnkL2gsDXrg
 i6qX5EG4AknC/+lZpcr6assScQ0aYWs/Y87Pwrpxrj3/CiGDc4+gjdajeGtOX9QsX6UWxXhZbc3
 1K43i7Bw2CksLBWkqeqzKFLm5sCFhI8VW1EA7MEXnuWJyCIpKVkw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 adultscore=0
 suspectscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030027
Content-Language: en-US
Content-Type: multipart/alternative;
	boundary="_000_BY1PR11MB8031386978451C8AB5BAB695964B2BY1PR11MB8031namp_"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 08:28:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251879

--_000_BY1PR11MB8031386978451C8AB5BAB695964B2BY1PR11MB8031namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable


Hi Yoann,

Thanks for flagging this. I compared the two submissions. The backported up=
stream patch and the recipe change are identical, so please take Abhishek's=
 patch (the earlier one) and drop mine.

Sorry for the duplicate.

Regards,
Abinivesh

________________________________
From: Yoann Congal <yoann.congal@smile.fr>
Sent: Wednesday, December 2, 2026 8:56 PM
To: G A, Abinivesh <Abinivesh.GA@windriver.com>; openembedded-core@lists.op=
enembedded.org <openembedded-core@lists.openembedded.org>
Cc: MacLeod, Randy <Randy.MacLeod@windriver.com>
Subject: Re: [wrynose][PATCH] ffmpeg: Fix for CVE-2026-75143

CAUTION: This email comes from a non Wind River email account!
Do not click links or open attachments unless you recognize the sender and =
know the content is safe.

On Wed Nov 25, 2026 at 10:25 AM CET, Abinivesh G A wrote:
> Pick the patch from [1], also referenced in the NVD report [2].
>
> [1] https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/1c10bcc2e17255dacb717a25=
ab3db142ce390602
> [2] https://nvd.nist.gov/vuln/detail/cve-2026-75143
>
> Signed-off-by: Abinivesh G A <Abinivesh.GA@windriver.com>
> ---
>
> Notes:
>     Build-tested: bitbake ffmpeg on qemux86-64 (poky wrynose), patch appl=
ies without fuzz.
>     RIST support is not enabled by default (no librist PACKAGECONFIG).
>     master (ffmpeg 9.0.2) already contains the fix, so this goes directly=
 to wrynose.
>
>  .../ffmpeg/ffmpeg/CVE-2026-75143.patch        | 33 +++++++++++++++++++
>  .../recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb |  1 +
>  2 files changed, 34 insertions(+)
>  create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-75143.=
patch

We received the same CVE fix a minute ealier for someone else at
Windriver:
https://lore.kernel.org/all/20261125092434.1291033-1-Abhishek.Bachiphale@wi=
ndriver.com/
Any recomendation on which patch to take?
My default rule is to take the earlier one.

Regards,
--
Yoann Congal
Smile ECS


--_000_BY1PR11MB8031386978451C8AB5BAB695964B2BY1PR11MB8031namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Hi Yoann,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
&nbsp;&nbsp;</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Thanks for flagging this. I compared the two submissions. The backported up=
stream patch and the recipe change are identical, so please take Abhishek's=
 patch (the earlier one) and drop mine.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
&nbsp;&nbsp;</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Sorry for the duplicate.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
&nbsp;&nbsp;</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Regards,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Abinivesh</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
&nbsp;&nbsp;</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Yoann Congal &lt;yoan=
n.congal@smile.fr&gt;<br>
<b>Sent:</b> Wednesday, December 2, 2026 8:56 PM<br>
<b>To:</b> G A, Abinivesh &lt;Abinivesh.GA@windriver.com&gt;; openembedded-=
core@lists.openembedded.org &lt;openembedded-core@lists.openembedded.org&gt=
;<br>
<b>Cc:</b> MacLeod, Randy &lt;Randy.MacLeod@windriver.com&gt;<br>
<b>Subject:</b> Re: [wrynose][PATCH] ffmpeg: Fix for CVE-2026-75143</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">CAUTION: This email comes from a non Wind River em=
ail account!<br>
Do not click links or open attachments unless you recognize the sender and =
know the content is safe.<br>
<br>
On Wed Nov 25, 2026 at 10:25 AM CET, Abinivesh G A wrote:<br>
&gt; Pick the patch from [1], also referenced in the NVD report [2].<br>
&gt;<br>
&gt; [1] <a href=3D"https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/1c10bcc2e1=
7255dacb717a25ab3db142ce390602">
https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/1c10bcc2e17255dacb717a25ab3db1=
42ce390602</a><br>
&gt; [2] <a href=3D"https://nvd.nist.gov/vuln/detail/cve-2026-75143">https:=
//nvd.nist.gov/vuln/detail/cve-2026-75143</a><br>
&gt;<br>
&gt; Signed-off-by: Abinivesh G A &lt;Abinivesh.GA@windriver.com&gt;<br>
&gt; ---<br>
&gt;<br>
&gt; Notes:<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp; Build-tested: bitbake ffmpeg on qemux86-64 (po=
ky wrynose), patch applies without fuzz.<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp; RIST support is not enabled by default (no lib=
rist PACKAGECONFIG).<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp; master (ffmpeg 9.0.2) already contains the fix=
, so this goes directly to wrynose.<br>
&gt;<br>
&gt;&nbsp; .../ffmpeg/ffmpeg/CVE-2026-75143.patch&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; | 33 +++++++++++++++++++<br>
&gt;&nbsp; .../recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb |&nbsp; 1 +<br>
&gt;&nbsp; 2 files changed, 34 insertions(+)<br>
&gt;&nbsp; create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-202=
6-75143.patch<br>
<br>
We received the same CVE fix a minute ealier for someone else at<br>
Windriver:<br>
<a href=3D"https://lore.kernel.org/all/20261125092434.1291033-1-Abhishek.Ba=
chiphale@windriver.com/">https://lore.kernel.org/all/20261125092434.1291033=
-1-Abhishek.Bachiphale@windriver.com/</a><br>
Any recomendation on which patch to take?<br>
My default rule is to take the earlier one.<br>
<br>
Regards,<br>
--<br>
Yoann Congal<br>
Smile ECS<br>
<br>
</div>
</span></font></div>
</body>
</html>

--_000_BY1PR11MB8031386978451C8AB5BAB695964B2BY1PR11MB8031namp_--
