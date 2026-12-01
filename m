Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5186.1796103341116950436
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 21:35:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=eJknMbwn;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=6795445c1e=omkarabaji.patil@windriver.com)
Received: from pps.filterd (m0250811.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L9SA1452547
	for <openembedded-core@lists.openembedded.org>; Tue, 1 Dec 2026 05:35:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PPS06212021; bh=Nq8s/Tsrn6Q9Q2LNdz6pwf
	AM197aaq2KBH02alrHWtU=; b=eJknMbwnabEx7EOi4FoTmlr/1uT5YBAMiFWXr7
	RAolLhfnEoJKsyO21SXwyOdpdET6sfMJ6SaODOuqFTTbJYQBWxtGjLf+QdVkjOlm
	Yt90ki1JgWYlH2q3Bt60HWV1ed8DdMsEb+ruGvGPyz/ckCJE8e74UDH6Ui+pPSBe
	aZzdXMWEACo9DrDWesQFumWlxjkQ7q9uacyF2QGn1TJINxQHc3CsmghVyY/B/zg8
	MijyYhr7sRTzdVAFivvmuq8kBLB7Cy+cRO12apoocCZJvlYcp5ELil+4ZENRZRg2
	rCB7pax8iaC9gD9kmqQQ1fReGnphsBlZOFJc6n6d4wNTWGIA==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11020113.outbound.protection.outlook.com [52.101.201.113])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7m5uv2vn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 05:35:39 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GOpHttJ4yUi3+zESqKxq1/E+YELhAT5wYL9+luQe546+7tOgqjcr/lhbGHjOC3h4uKMt0sO5yRwme6AWBV1gmSeRIYKfCPvpxVpgw4HGRQAhXh+jxUlmQkC44eAHznUWcbPZtSFRmndsx4bCVVBfKUIEM2sTHBhLYu2fLMqsYpi+ByI40SrxOX1Ih/OGlWQBLL4JpFZWkmkQjY/BNUNnd+/hOoC9++mE6nbKUyQJ6h675inA8PyLg2OoUmBRKnvBGpyel6eo6OoTuMjE69Y7BOijbu9LiXBMANvmjtwSpslJj6NIECu+2N8VNrQWuwvNuaacJQAvNQG/JA30PXcWmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nq8s/Tsrn6Q9Q2LNdz6pwfAM197aaq2KBH02alrHWtU=;
 b=rVt2PczKX4mGifeilwAtSmvYUG2IJQoZn3BibqF8UcrNX3RsjxvJcaQ9V7GkscmUmTGwpvQJSCJvnzi7ZHvp/huPBbOM0ubnQ9EbBdvK6tsRxrRymbl9E0vfhKzeSRgxI7GPoXs9Q/H6Iw5RDilXjqwvxGwGYFlpO1Xp70o1w19Z8J0Z/oBNTjAjr8zijBB001d1U7kHg9ualT5BOi6VldZ9wEkULx7sJn+BECujO1RWkbldpJZsTcrTvcmXjhRIE6EtkWVhkFoaugXQxnSWXWGFTvsyYp0UQHMDdIEo2jWzMIS/q5Mp71mSsz46jO8nbIjqLRTEBGjG0T2a6wZR2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Received: from DM6PR11MB3243.namprd11.prod.outlook.com (2603:10b6:5:e::19) by
 SN7PR11MB6654.namprd11.prod.outlook.com (2603:10b6:806:262::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 05:35:37 +0000
Received: from DM6PR11MB3243.namprd11.prod.outlook.com
 ([fe80::6c83:d3c:7952:3ee1]) by DM6PR11MB3243.namprd11.prod.outlook.com
 ([fe80::6c83:d3c:7952:3ee1%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 05:35:36 +0000
From: "Patil, Omkar Abaji" <OmkarAbaji.Patil@windriver.com>
To: Yoann Congal <yoann.congal@smile.fr>,
        "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [wrynose][PATCH 1/8] libconvert-asn1-perl: fix
 CVE-2026-126540
Thread-Topic: [OE-core] [wrynose][PATCH 1/8] libconvert-asn1-perl: fix
 CVE-2026-126540
Thread-Index: AQHdfjsouDfEcKaick+zjZ+YlXHLvrdBi0oAgAYjCfo=
Date: Tue, 1 Dec 2026 05:35:36 +0000
Message-ID: <DM6PR11MB3243A98224D41417BAE181E58E4D2@DM6PR11MB3243.namprd11.prod.outlook.com>
References: <20261127064659.2169695-1-OmkarAbaji.Patil@windriver.com>
 <20261127064659.2169695-2-OmkarAbaji.Patil@windriver.com>
 <DN5TUEF580FA.5FW4H5KVK8H8@smile.fr>
In-Reply-To: <DN5TUEF580FA.5FW4H5KVK8H8@smile.fr>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_Enabled=True;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_SiteId=8ddb2873-a1ad-4a18-ae4e-4644631433be;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_SetDate=2026-12-01T05:35:36.932Z;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_Name=INTERNAL;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_ContentBits=1;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR11MB3243:EE_|SN7PR11MB6654:EE_
x-ms-office365-filtering-correlation-id: 821f653e-aa89-4e5e-1227-08df4f6ced7c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|5023799004|11063799006|4143699003|261009223027099003|18002099003|22082099003|3023799007|13003099007|8096899003|10067099003|56012099006|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: BIlA4Dh5i1mVFJxeq9+I51i4b0lV/dEDS/4R4l5xxgIN6BEKwZKk4Nvx53kwW5tHIs4dilYl7bzpxTqjAql++yWe8CH7N7iQOYoPkD8MP4T1iW6BdWrUih8E68e+EoZehgmgMMfPZTYMIRaviZWKd6yJABBI5NabE7Ki9VY39kbubELKVfeY3yNPZpO6LBb280b9bEwS+LHldb+CnayvsyYWC7UZA4jaWjO1/eU7GM2evfmLr4MikIFZ7VKjBcvXPW6k39tAlvFkd6jEm5chcKOuxjeMrLapBGuQJNfF2p39A+Ua4LBbC17cxzJ5IcXXIxsp2zFg6qoArN5AcUnqqFt0dX0r10Foyx5VwxajhkxsZlqutj1s81m5tkXfkDDeQ81ltbrwzUUIwTwM/sP5Ab8Bo9AjLIz0O+4/LmScumxR8v7P8No1LwLqA2FHzAMVn3DvvPhF5wowVxlDGxGU2RpWA+YNRVtLYTooejOvn4RxrsiZSWpEjWqDCwNIVNx0MtZoyvwLS9ltS2yb1afjDo0dtc2DGk60pihqbip4uq5VhGhpHisCDj+N4sMlPUexMN+e2WusHPDQmxqKRR0quOTIH7kPBaBPuECMJ46PETMWWBUVkPE6ishaTMCxirZRO/kTgxMiDEPLeXPG8V51QGuZjkv6Ooeo9HpOe1yEXxk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR11MB3243.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(5023799004)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(3023799007)(13003099007)(8096899003)(10067099003)(56012099006)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?gxWl8nqGQMuDufvjwR1ZDCLSKU6U4zsTxGOWMVEoIgbprcO0KIIFNwUxGZFN?=
 =?us-ascii?Q?qgENzkTezkcZcaidyPM+y2XzRNkn6WuB7ao7vWvy5+MMfcuZZtiWwfR89cjL?=
 =?us-ascii?Q?OJCODo9n8sRfwVc5+YG7azIFxEyccQ1mJDgmLmm4hgCf0lulcywrIOGXJw0U?=
 =?us-ascii?Q?iaduNanDcwxYLagKwizpeiYj9PSn3MXFYtYGIbxL7WNXDBSqz6W3r2o8dek8?=
 =?us-ascii?Q?ap45V4+Q5/THHUOMuzU7eZoHrXzuzqcREdAISUPoL0yVmeJmFkKYZQ3B8b98?=
 =?us-ascii?Q?m8GYF1qWTwjBuz48LcGRCbegaNbG8cDGdlFW1fSbDF0jFUK9BYS9GCceTXEc?=
 =?us-ascii?Q?MV9u2cLINbMfhYOojrXkSI0YsNOd3faNetcOjkd9dTCSXzo2owLgJu0P5n3D?=
 =?us-ascii?Q?xy63xt843WiNHZ63deyvgO4BgCG1XuYOQKiJ9m/hcBjmu2Pikdqn2e6lNkQA?=
 =?us-ascii?Q?6AOeHvMlOqrQ1264hvGTyLgPDhiTTlWV/Ed1FqrbG6a0+W1DLYWWHzcgfj9f?=
 =?us-ascii?Q?ErNRQHDKGtWjCy4eYpbYylWDQaP3/J61VyA2U79GJXEwdEhR4LEBPqTCK45t?=
 =?us-ascii?Q?I0SpZgQajpWuutNkFs/xuDLAFPzhosKMCfr08gCnF4P8fMzSEfTknD+XesQM?=
 =?us-ascii?Q?3FgwZa2r2qaTeOuXd4KpzY5vFIyfcWee1xQm1DxfuojW49nfF0OdDnhKFbT0?=
 =?us-ascii?Q?ueuz38atC29lwRKrOT/bj8/yYmneMDala2esKUBqeXdl6t+vhvDPBNnu57y5?=
 =?us-ascii?Q?VfHUAF3e7h2+eAtnK7V4kLQRNsGhGrAre1jMA5K9dR+vkDUt7OWvaK0TzeS+?=
 =?us-ascii?Q?ASZcEdzvwNkhi2uB981aQgS7txaIQghSFM/BShy+XcAEP+MKyOq/pA0aoohP?=
 =?us-ascii?Q?ggtTqetkNbGa/DLb/U8ZcpDLpP2L6Xdd6Qs4Ngwzd58L76Ud0KZTMDzWpntT?=
 =?us-ascii?Q?mQeT1M++y1Fo3RrUyTwhbozgCZuZTLvP6TEM3VBMfo9D96/f68gVo6Atuade?=
 =?us-ascii?Q?XATubuTk/DfzNOERYuPhjDt2LbJJ54wCGDz2Qj9GHFxFt5bF+1TnVQjGUZjq?=
 =?us-ascii?Q?+DPzLanUZQPhyxOVn4kS8QsVBVMiChB8Qhd3ex5jwEKxDgDLMgTVyS6mdz1n?=
 =?us-ascii?Q?fOVRtckRlW21n2GdbUInF9/gLtMOJrdbNjhxQovZs+HvuhYHveCeBu73XIZQ?=
 =?us-ascii?Q?dJLaIvKe2bLAaPupu9w5OiTZWWPpKTvm9YxbOsqX3N4VthyHbFy7fN5ywktp?=
 =?us-ascii?Q?YqK7eKahVmeqdYfDAEk4t1qHvTRZXZGAWdnRlOArHAt/o6B5OviZiQtkqks8?=
 =?us-ascii?Q?Ax/Sn3JSPgqxQXD7poG5UlsconfVXlf029r6ID3rGBlRLKN1SijQDZe1IRbJ?=
 =?us-ascii?Q?Ea8Aud4MHfTCH2IyNdLtLMKS5DHMK4ptOjTHWsXerttxPqJdIbufpxn7hQQd?=
 =?us-ascii?Q?XMnvFTYhQxHoSFEK719vB720YVNhr//WZrhILrFZ2vupYiZPBGPMBTuc3F6S?=
 =?us-ascii?Q?+7AcG7L5v4/II4qjzRptqQ9n3qB9PVJb6GSKu/B2SdrJUutqSm4SztsX24aR?=
 =?us-ascii?Q?+bpaMP5gOX5K0HN7OxLwS/8u1zR41TviFDtZ+HbDq6g4dI9MDjfWgwiDUfe0?=
 =?us-ascii?Q?XZoFwp4sY5TfYs1NHO9AD0IEXTZWuQ3HDJadQETpD4VpYvFkk76kBtUYO5MU?=
 =?us-ascii?Q?jarIap31HbEg4MhjAOSFr+Hdi5mQAl3baS7aPLiB2Z1eW1RZDOydHlkNyodv?=
 =?us-ascii?Q?++Em5HFCF09YLea+QYE1VnDk1e4QAFg=3D?=
Content-Type: multipart/alternative;
	boundary="_000_DM6PR11MB3243A98224D41417BAE181E58E4D2DM6PR11MB3243namp_"
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: n/zi8E4tlxo6+ieuNryjPy0DbRarU2N7ck0yHRKVdgRbiq48IO4Dqbh0cfnrZjzXOf4KmGGPXwfsPI3MQ09vwkz3gUL3ALQbuxv+JFeRQTtrtu1ZOiOF8jUcKrrSOZmo7qBhSQszhF8fpNngcNZQ186rj1ul3hV7UEGEMlpAl288s7W5X47Vb3Eiba/US7Qe5oydTvjluFxetNXkQqwM7WoT8KYw3ibx9qUrUT91zhY/6fjC25tYPk1r0i/xTFt6xoKAr3UDxAso4PnjdNHu1LVOKD+9ufPf7a+7Bcl+5cnBDL7tnHjwhgrhGp7MwcFNrj9wsK6yH44gTS9KIDK/zQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB3243.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 821f653e-aa89-4e5e-1227-08df4f6ced7c
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 05:35:36.8937
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: h12uNlOHsaCDlbogLkWZXFg9mi3zAee1TbOtjOazvH6L9fG7VpfET+1uJqdB0DwpeEoAPoxk1zTjftP3crgW5v4n73XQXRCTthzUGCa6C3Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6654
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfXweK92cTgXJz9
 /sbFYTDNbhkDOlZZroLeA3MtH/j6cWt4kO+nFIZ3H5DgfV+tVRKC1pPiyzx2UY1fMEdA3D/x+SR
 4DvVEzsjHrB345gz2yaTxstHmSpZsTEyumWyBtekA+d9F4YcGYZ0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMSBTYWx0ZWRfX8JN9ac2bjc/V
 HZZXwTYg2ujjMwh+jKraEjX5xpUkDQ4PC6XMzUdyeXlK389NRlymL0ZitNAjxjWQ5W8J6EUgyOq
 R+LuD/myOyEzUZvwIEQe2yvra/YH1IANvbYHJD8x/11+n7R7cenKNRsX/s0fXPqnKjl7k6wc+Rk
 i8br1ieQ29ZCbLVEPhwi1o9ioHfs6wWeI4U2mW347dz7HWYa55uwVyuHiqDUs6/MDR6bkn/nBQo
 CvHXHBTqlenR9bb6aX0Ae53QfR9cdGeTEVe1TBwNkW9/W4PBKDxbmbiEV4jl2MPdXSPNUpL/J9F
 NCodpBwlmQubyBsxewh+d4RsM2TnwgAAKzThcdWuorM1gsa/+F3Gg7la73yviA5cct73MpDjKLd
 ZPel9LFnxAVwH2A4Jwnsk1JR9cg8vtHwLas8egUKXJV62hwzhZnz/I86EPYAvmt4yy3IBexaWC6
 EEE2p1wgc77P1r1AjGw==
X-Authority-Analysis: v=2.4 cv=b5YncdGx c=1 sm=1 tr=0 ts=6b0e5cab cx=c_pps
 a=ecT/4VdmJWkC/4d2ldM4Bg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=klDOsUkWDRETUCZYPvoE:22
 a=PYnjg3YJAAAA:8 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8 a=Q4-j1AaZAAAA:8
 a=yj-aMKAYKbz0kkd27lYA:9 a=CjuIK1q_8ugA:10 a=4VYZV7MiLHe-ktqW:21
 a=frz4AuCg-hUA:10 a=_W_S_7VecoQA:10 a=FdTzh2GWekK77mhwV6Dw:22
 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-ORIG-GUID: Adqu-MW-4yYH7USg6QlrxZjgFZLQdwfH
X-Proofpoint-GUID: vYq30du_ZvGHeiFUW_WSy2oEfTWIu4DZ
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
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 05:35:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251675

--_000_DM6PR11MB3243A98224D41417BAE181E58E4D2DM6PR11MB3243namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hello,
I have send whole series to blacksail branch. Kindly check it.

Regards,
Omkar Patil.
________________________________
From: Yoann Congal <yoann.congal@smile.fr>
Sent: Friday, November 27, 2026 1:19 PM
To: Patil, Omkar Abaji <OmkarAbaji.Patil@windriver.com>; openembedded-core@=
lists.openembedded.org <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [wrynose][PATCH 1/8] libconvert-asn1-perl: fix CVE-2=
026-126540

CAUTION: This email comes from a non Wind River email account!
Do not click links or open attachments unless you recognize the sender and =
know the content is safe.

On Fri Nov 27, 2026 at 7:46 AM CET, Omkar Patil via openembedded-core wrote=
:
> Convert::ASN1 versions before 0.37 for Perl allow CPU exhaustion
> via quadratic bigint loop in os2ip. Every INTEGER or ENUMERATED
> longer than four content octets reaches os2ip, which iterates over
> each content octet with $result =3D ($result * 256) + $octet. Each
> multiplication operates on a bigint that grows by one octet per step,
> so decoding an n-octet value takes O(n^2) bigint work. Nothing limits
> content length before this loop runs. An attacker who controls the
> decoded data can exhaust CPU with a single oversized INTEGER or ENUMERATE=
D
> value.
>
> Reference:
> [https://nvd.nist.gov/vuln/detail/cve-2026-126540]
>
> Upstream patch:
> [https://github.com/cpan-authors/perl-Convert-ASN1/commit/49b362c527e0af0=
5fca9be1e97e4a340d95afa75]
>
> Signed-off-by: Omkar Patil <OmkarAbaji.Patil@windriver.com>
> ---
>  .../CVE-2026-126540.patch                     | 147 ++++++++++++++++++
>  .../perl/libconvert-asn1-perl_0.34.bb         |   4 +-
>  2 files changed, 150 insertions(+), 1 deletion(-)
>  create mode 100644 meta/recipes-extended/perl/libconvert-asn1-perl/CVE-2=
026-126540.patch

Hello,

I have not checked the other patches of this series but at least, I
think this one is needed for blacksail. Can you send the relevant fixes
to blacksail so I can review these here?

Thanks!
--
Yoann Congal
Smile ECS


--_000_DM6PR11MB3243A98224D41417BAE181E58E4D2DM6PR11MB3243namp_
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
Hello,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
I have send whole series to blacksail branch. Kindly check it.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Regards,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Omkar Patil.</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Yoann Congal &lt;yoan=
n.congal@smile.fr&gt;<br>
<b>Sent:</b> Friday, November 27, 2026 1:19 PM<br>
<b>To:</b> Patil, Omkar Abaji &lt;OmkarAbaji.Patil@windriver.com&gt;; opene=
mbedded-core@lists.openembedded.org &lt;openembedded-core@lists.openembedde=
d.org&gt;<br>
<b>Subject:</b> Re: [OE-core] [wrynose][PATCH 1/8] libconvert-asn1-perl: fi=
x CVE-2026-126540</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">CAUTION: This email comes from a non Wind River em=
ail account!<br>
Do not click links or open attachments unless you recognize the sender and =
know the content is safe.<br>
<br>
On Fri Nov 27, 2026 at 7:46 AM CET, Omkar Patil via openembedded-core wrote=
:<br>
&gt; Convert::ASN1 versions before 0.37 for Perl allow CPU exhaustion<br>
&gt; via quadratic bigint loop in os2ip. Every INTEGER or ENUMERATED<br>
&gt; longer than four content octets reaches os2ip, which iterates over<br>
&gt; each content octet with $result =3D ($result * 256) + $octet. Each<br>
&gt; multiplication operates on a bigint that grows by one octet per step,<=
br>
&gt; so decoding an n-octet value takes O(n^2) bigint work. Nothing limits<=
br>
&gt; content length before this loop runs. An attacker who controls the<br>
&gt; decoded data can exhaust CPU with a single oversized INTEGER or ENUMER=
ATED<br>
&gt; value.<br>
&gt;<br>
&gt; Reference:<br>
&gt; [<a href=3D"https://nvd.nist.gov/vuln/detail/cve-2026-126540">https://=
nvd.nist.gov/vuln/detail/cve-2026-126540</a>]<br>
&gt;<br>
&gt; Upstream patch:<br>
&gt; [<a href=3D"https://github.com/cpan-authors/perl-Convert-ASN1/commit/4=
9b362c527e0af05fca9be1e97e4a340d95afa75">https://github.com/cpan-authors/pe=
rl-Convert-ASN1/commit/49b362c527e0af05fca9be1e97e4a340d95afa75</a>]<br>
&gt;<br>
&gt; Signed-off-by: Omkar Patil &lt;OmkarAbaji.Patil@windriver.com&gt;<br>
&gt; ---<br>
&gt;&nbsp; .../CVE-2026-126540.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; | 147 ++++++++++++++++++<br>
&gt;&nbsp; .../perl/libconvert-asn1-perl_0.34.bb&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; |&nbsp;&nbsp; 4 +-<br>
&gt;&nbsp; 2 files changed, 150 insertions(+), 1 deletion(-)<br>
&gt;&nbsp; create mode 100644 meta/recipes-extended/perl/libconvert-asn1-pe=
rl/CVE-2026-126540.patch<br>
<br>
Hello,<br>
<br>
I have not checked the other patches of this series but at least, I<br>
think this one is needed for blacksail. Can you send the relevant fixes<br>
to blacksail so I can review these here?<br>
<br>
Thanks!<br>
--<br>
Yoann Congal<br>
Smile ECS<br>
<br>
</div>
</span></font></div>
</body>
</html>

--_000_DM6PR11MB3243A98224D41417BAE181E58E4D2DM6PR11MB3243namp_--
