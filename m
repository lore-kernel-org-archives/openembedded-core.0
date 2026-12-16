Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2950.1797390754806911432
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 19:12:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=YXbOskQW;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qti.qualcomm.com, ip: 205.220.180.131, mailfrom: wenwfu@qti.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bQF43734199;
	Wed, 16 Dec 2026 02:45:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Cm667n9nLN76nBWTzIpPBpHg
	mEnNFySs6v9QMu04xik=; b=YXbOskQWE2gjMliAGqyQSA3vVKubtaUYTnQ02p6Q
	inJPJ47WojXasug3dK8Ga5TQev0+8XAOgh0Qn3G0OTznEsis/F5FM2MI1wdyLy8n
	dbmT6+Tmnl1C1CsdQl27BjcHxRKISfFzX2/3nNEx671yhCwe2PaGQKrBQt1wdIRP
	y8gA9dZtZ0gsLi46ABo+LJz5EbR4oBPFSr3Q2GEeEmxdsCYcP7MZgWB469S16dAu
	V1qA7OkZfx3E90OW98zZjJxiKrCfwOng8c4mY2RxUL/Rkp513482U9ykKzogt/Sd
	JZ6uH50lFJUfzLKL7ciHUuxrj+bvQNbPnSXEoVAcjBENVA==
Received: from bl0pr07cu001.outbound.protection.outlook.com (mail-bl0pr07cu00104.outbound.protection.outlook.com [40.93.4.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yyaqcu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 02:45:45 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hcZWHfgPuBhvL5KVoPuF/QGsRoC/Ya4yKibYrOr/r7t8mu9IMlqO9nGfK9gF4FNsU1zqcvyEHpZ4eAIeFj4mHB9zoeIz+zkXNy0NN8dQtVoilyc8axgDTQ7t+2obikoi5WcLMX84il4w/nzQBykBrmisDhXzk+/DIy56AVg2oF7BDSqwChcOtlVjHTz8dGQ0TuSWCkb9YmenLB9yjycZh1zyKmvYLfJ7DdRWXYAQDRrTkrOuwbntK0AMZb3mzFqChK3FB7GHdQgMvzpy3ayHUjx7XC99Crmc6wHeJZxM8xoVjN2J4EpvKtnWYNHHFHEZQLMDOyTo01ofqrAxYSamQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cm667n9nLN76nBWTzIpPBpHgmEnNFySs6v9QMu04xik=;
 b=GCkCY4eb2HcB96HtwwiN5TfUSoc/qUvG5vxmI3r5nz3A2TaS/fl46Ieax2zjdEb1sr7XccrNKV8aW4K67Y7hiF4Nrw0IBlGwqTue3kkzpUHyh89syTu09AXVabQF4bvywQpQCH0RpfnUoaZ9M3nmdVuzziG7yuCvK6/wygGp83iGBaAtC2NgVhTp+JyfizcpvCVGD04e5Sg9mdDbt8ac8mylzBMbN2c6NQfd7VLdKGMQ2SbrUFGPLe21pIWKXNtKJdLPQtJYbL7X7bFBeo0ARRKzMxTGkYAMHy24sfybSiKnFzNYwCsf3aPDiB31YcGkfRxnowYb8Bb+8VRDXEwaWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=qti.qualcomm.com; dmarc=pass action=none
 header.from=qti.qualcomm.com; dkim=pass header.d=qti.qualcomm.com; arc=none
Received: from CH3PR02MB9660.namprd02.prod.outlook.com (2603:10b6:610:174::13)
 by IA3PR02MB12086.namprd02.prod.outlook.com (2603:10b6:208:629::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 02:45:43 +0000
Received: from CH3PR02MB9660.namprd02.prod.outlook.com
 ([fe80::79fc:dd07:fa8a:522b]) by CH3PR02MB9660.namprd02.prod.outlook.com
 ([fe80::79fc:dd07:fa8a:522b%4]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 02:45:43 +0000
From: Wenwen Fu <wenwfu@qti.qualcomm.com>
To: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>,
        "richard.purdie@linuxfoundation.org" <richard.purdie@linuxfoundation.org>,
        Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Subject: Re: [PATCH v3] initramfs-framework: process extra partitions with root-only udev
Thread-Topic: [PATCH v3] initramfs-framework: process extra partitions with
 root-only udev
Thread-Index: AQHdhuEDRRL9Tc+Ma0WwhDiANrxuvrde/+c8
Date: Wed, 16 Dec 2026 02:45:43 +0000
Message-ID: <CH3PR02MB96605BD942C43431EAD3C61DEA5E2@CH3PR02MB9660.namprd02.prod.outlook.com>
References: <20261208065440.3923312-1-wenwfu@qti.qualcomm.com>
In-Reply-To: <20261208065440.3923312-1-wenwfu@qti.qualcomm.com>
Accept-Language: en-US, zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=qti.qualcomm.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR02MB9660:EE_|IA3PR02MB12086:EE_
x-ms-office365-filtering-correlation-id: 2794ceb3-71ba-4001-04ce-08df5b1eadfe
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|38070700021|261021121427099003|10067099003|261102123227099003|261009223027099003|261022075727099003|261028144727099003|261021123027099003|261026140227099003|261022105027099003|261026121527099003|6133799003|11063799006|56012099006|13003099007|3023799007|8096899003;
x-microsoft-antispam-message-info: FEwuZmrbD1PUNlwET00lpeEvFSd03lJpc1dHOsF/co4CM4K/QtmHPH7VdVyGSuh+RU8WlUmkuwwNQa7lZvhwWb9rSt4RTTvFd8JPr+p0/oOdo320hxtLdPOuKQD/FSRKzlJipwDO8E1Xf3BtbcKZKt6yBHJzq37DvyDcKAmUTse2HpMbGEzONsa1XQA3k4os++wm1a1N+AWgZmlio7KXaaaOLws8HB2lYIxSamdsR8JA82xpsq+Es8OGoWlWrWaZD1CQrSDmWP6F84jbAasuOK3MtSsNuXxed6xjSHeAXDo63ggqmwlEgpDriPuMunVJmdB2OVQJoYHEJjc9mYqrFWjxLQynbUiY6N7gbHHYLdq2UJMOxvDOq6z9HTQdXk+UwxZOai5wI5zHVO4Ku5Otx26+og39gxotYWxtjVVRpfSPsSyQkHM7hh0I2w4Z+Yn67/6PdHfr6kLJKPWeBsS/GKPPJZQlxRtc0PPQ0Stg/my/hZbEbIFr4sVygx0hxYGFkeVV1cGuTJ713Sa5BYKXXWDhZh5S5QtzM+y1dVuHEXPgi5M6HJLobtoovjPfalHZWUdIYQ6w4YKkQHCPWNDR8Wr/C8QDRbRzx4MjrkX8cjtWT+W0iyU13lZdnk4rA41ppe0l5fPpSMkd1gGLEhCAevcAwbEnqekN9jJQDYCptIQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR02MB9660.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(38070700021)(261021121427099003)(10067099003)(261102123227099003)(261009223027099003)(261022075727099003)(261028144727099003)(261021123027099003)(261026140227099003)(261022105027099003)(261026121527099003)(6133799003)(11063799006)(56012099006)(13003099007)(3023799007)(8096899003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?SmYKvX53rKlzkbCDGMkidc3uQfEHoUCK2Ng45xba9vQnXdfhivlsqGRTXoGV?=
 =?us-ascii?Q?eEZvwqU74DswyqmspMvtbXyuPyqjSAMXeT6FUtWN2A5RARJLyFQguWi+ROXf?=
 =?us-ascii?Q?5mo7hYWo7nIOTHHC3kG1OcJWxCXR82rxwN0qyed1xVHC3IEEHfb5y/gR29A3?=
 =?us-ascii?Q?DMml1aQgCZwd2RrydlXPEf6n2FDJ1MplVXslKnyMx9qlAikcpL3DzI2hMxdb?=
 =?us-ascii?Q?Q3fV1qy3irJXaRBCVpeuz1EK0TIGf8ywjAmaBRHLbTIUAMas0ft9FVnJmXTn?=
 =?us-ascii?Q?VM9X1nxJS76vT0k5T2wORC76bDtfu7rYitl8LMSQPriDVOyfPqOAL7d+qvVs?=
 =?us-ascii?Q?Gn2XRvcii3SV91l4w9CdKLUpL7BG5CE6yFT5n/Jtgd2e6TgEsWjXATulmffK?=
 =?us-ascii?Q?4nJReL/gi+FfYsDahxipuLlilgwNJ8q7+A2IMyvFFm1ndG/uyTLGDmHXGoWp?=
 =?us-ascii?Q?KwDQhBwDKFqAu8Whfx6K4cOkS8sCPKJhIHQBjXckEegkR+kyx8UD3QUx5kgV?=
 =?us-ascii?Q?lqIKYSFQlbhSe/gvt8QXc4y2h5fy71Kp4YNGoLRy+o4H6AKTtyFBCBzMiV3F?=
 =?us-ascii?Q?6DHFB1GJqbVmtR8s3zTslJu+l10W1DztzIRyR/Uu6THMnl0rvsFExINTPG53?=
 =?us-ascii?Q?A/vV0Wodv9+yRvqeK9VseXBGraeB0/mBkQ0TP+o6sqJLGLcwCu1Oqld8dgk5?=
 =?us-ascii?Q?KihASD1IFeJ6OWecSVHyKm5EXdv51SvWCF7Bms3QB8CPxkXhTMdR6LNOUY/j?=
 =?us-ascii?Q?JSFGDf/H6VVE3mQq9QlNrA4s/3WZmNAKyxUmf+an1nzQXSyy1jrTIMgNTPvN?=
 =?us-ascii?Q?BLiPhcK/oTQydmcWL6vWb8L1jiQruN3ixgxJCGexnkS2p26FgKNn8wyCkimr?=
 =?us-ascii?Q?4sVqWCgvuuBUhy6C2ZYkJPMyCLaEr+Nj+a+HJhu/hvcxMCexuZPZOXfio3ys?=
 =?us-ascii?Q?WDcsWwSG2Hnpq4qGfVc8fF7b6b/Ca/GmNhqKaMVMGXDskFx696E47DFwqJNh?=
 =?us-ascii?Q?ITnJk/tWe1ShME3FvjTjk5dB0dXHbPYyKJkyLUPe5Hf55HAhy9uRgJ/dFYKr?=
 =?us-ascii?Q?sl+alDtn+EgMJY2kbyAZexYKdXurVNTAPQg3gHrIw7yYDOtb8awpoiO3tdKd?=
 =?us-ascii?Q?bLsRmjbmW2MeQcvh8xre5kyy2MzpubMwpVINAMW/OxOsvn92Jt3/zpEp12gH?=
 =?us-ascii?Q?oebk2mnLFlq6Tp0nWR/8//h2bQkD1E8OyZ9P7e6EkoOwwSMFqbBwVm2xg8ur?=
 =?us-ascii?Q?PaO8IG0PNVg9Yn0IZ+J8+LelsIyOintIy6oicvS2LxmXZQXz9hpLYxhgcVp6?=
 =?us-ascii?Q?qDqZ195QtYVf3BxRmuFlaCOd3HoRQi0/UFCxAkidP/CVHMuilYdRBz9Ay4+a?=
 =?us-ascii?Q?ethukzzLm4Xzx6jxcEIqwFl6/3gNBQIwEkEdhhTKL1B4fY1ez3y7nunCwiAn?=
 =?us-ascii?Q?yxxnnZXckz22EjSSVYc+GamQXqCmVqaQZ2St/J997pDEx5/lj8XBDcLYm9LM?=
 =?us-ascii?Q?zIGUuDLmactuDFunjgQ4q1rPVfHgPD6HatJXeYn8DDC6nv5+kHBlGTRUKFfo?=
 =?us-ascii?Q?avrJYpfQ3Nn5pIBWO+KiyasLN2H0z2AaZMSYr6ZnfcuM6ZN+eJQCdb33vo/T?=
 =?us-ascii?Q?hPfPGXvV5or+SDLEES7l6O4OJ8lVQQ0hpDeDbwxDdkzTNsq5zfjBdrlWCgIL?=
 =?us-ascii?Q?u7yCcWT2fBK4h3r931pHK3IUqy1C+9ye9eMKcI8oAx9IhNmi+oiutOGiRWGU?=
 =?us-ascii?Q?NNxFmSKpUg=3D=3D?=
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: PFiNV4N9r87Qsk27mKCwV6SwFGcKq3vTlzdemZa/PjK80s5GBZx0IiUI0uFQnFZ563OsZnc3A9uoeG/+9PjEfNr0OiL2+70KriT7jt3lwrf/zcxsHKsS0yl4UoVo1y4CBjckgL26H3Yg5o4J7zJJmCPY+p/jnnE41liJVvDG/aiAe926bfaVCef62Bvn2oZcrmGvK41GP8qD6etxOenykDJY/uqNwt/lLe7OwGUjsm6Vz4LNNCYhfUJZIT5Q/k8wO/6dBpm6crtXN2hhHNwV5NrcbT2f76mYwCxsVPD5RSRdqLH1DXX3I0i345J4eWVh4/AKrap9Zqy19+AJSTcXaQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: yt07WiVMAlaumzBEB6Zu5rdOWRO8C328Qe/0nw3Nqlb48JCJ6JokFMPhvYBI76S8JDT3Q7nBLE+h5cW79BNAn7OS44EUrmFufjWc77gFaYwGWRp0cyFvW81YmdWtU/Z0Mdom30WZ1leI9Oy7DaNnutDVWAMJi05Ald3Qz0SuYTNA+W5gjdWswrLJUIvTcuiSRxY5B3HkNJCbNl8X+EuBu0MuMGLi4dpf0po34jJ9LZXz2V1v/Bj4ywwog2frAgvldSRhhq8R3qXW+luazqJOhfPH+fFDvEbDkZNBowHv0fvamNQzD/T0i/haZKYA31wODKeSZccXGR+repkbUAm7cegDcsjx8E7pgEEg0XLzTgpSBWVpYqwpsYZhLbj6jiutNhRZ8n9HxfFq/OhUpi8lM1p3sDfejbq1+ZdOYaLaIth5ce5FXSxGm1OENhsy6GtlPXg+pTqBKglsXC3VnelBLpxiH4ZsoyL9diV2HkfdaVFsW4BSr5Y+hmj3PhTXp5WkiTRJIvbLiCtHVVX0G3jRvRfwuk2V3J7plmMqkL9Zk976OYTMA9i+FtktDb0pEFc3UbBfFguk00YDS4oZZv0WBchrLNZE3ivuh8uublc4pvdQUGwI2ITqWVgXjmxIUNFp
X-OriginatorOrg: qti.qualcomm.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR02MB9660.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2794ceb3-71ba-4001-04ce-08df5b1eadfe
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 02:45:43.5609
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 98e9ba89-e1a1-4e38-9007-8bdabc25de1d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: X/5LhflsQKilY9XCU1rGw9GnqnQxBiGC8GpMD0axDZeLJkDhetIJPV5Swe6Zra9v9M8vNwokn8cJlgYNbTgxjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR02MB12086
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b21fb59 cx=c_pps
 a=t0WQTshIcrb0rYmG/vIo0Q==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=iGHA9ds3AAAA:8 a=EUspDBNiAAAA:8 a=Q4-j1AaZAAAA:8 a=7Y8ecH-0ud1StiBGeJYA:9
 a=CjuIK1q_8ugA:10 a=nkCFlzQ1jcQwXoIihXEA:9 a=23DEiTLJwpphffP1:21
 a=frz4AuCg-hUA:10 a=_W_S_7VecoQA:10 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-ORIG-GUID: eATAYw_PJ9qkjm2HGiNfB8m0fVtEbh0w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAxMCBTYWx0ZWRfX/O4UlgyCqlTA
 2RPY3uMAZ/yCOEUCoFVYDcMvOPQKOnPVve77C+LQvgYLQNkDyy0KroHJ/xckn4LvqsbYm+4LzCY
 NVsIAOkXwJSsmBb/hGA2xVSFv3HB1y5D/t3WLjHOmQvFIiDIqk69KIIS6Wf9in7uFm2oodvzsph
 gWpLvMxYuAvtzdsVsfX1eW8RMt3M8K1oltX7ekOAnXII3EVf+uTeKYMCzZ4t1d/+8d6bz+JOzje
 BkFrYts7+Bx5P/aRMJ63Pq8B8CJvBfZjwTUUlHd6kaJyEODCNb4PhsTnwrnVL3PPYiePoxe3t3Q
 zSJR77987jNYL/swcUM9vY1P18sOlhZjSHytWuRadQResWIaJwgF0ui4ZDkq1m8JPAJwF7xqS0y
 hs0ki4ZgJnef89m/+BrAUEp2vOBdQ1xuczsS+QEtyI0Ds3xNhALZiHH5C44BsaTIyeN+bSEBDiB
 extxFYmD6b7nzxc5tXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAxMCBTYWx0ZWRfX7db7hlbZWH3j
 3mm8/5gN2uZiPIf7pRYUy4GfpwP7PVdzBsPeJk+eV/+NevmItZ2tzLoOQ1fkrwmtGyqY839Gvgm
 4jfq5xwOT3GYqQ4DvwU6aHnC0g06pXM=
X-Proofpoint-GUID: eATAYw_PJ9qkjm2HGiNfB8m0fVtEbh0w
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160010
Content-Language: en-US
Content-Type: multipart/alternative;
	boundary="_000_CH3PR02MB96605BD942C43431EAD3C61DEA5E2CH3PR02MB9660namp_"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:14:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253037

--_000_CH3PR02MB96605BD942C43431EAD3C61DEA5E2CH3PR02MB9660namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi,

Gentle ping on this patch. It still applies cleanly on current master.
Any feedback would be appreciated, in particular on the approach of
writing a temporary udev rule in the initramfs so that systemd sees
the processed partitions as ready after switch_root.

Thanks,
Wenwen
________________________________
From: Wenwen Fu <wenwfu@qti.qualcomm.com>
Sent: Tuesday, December 8, 2026 14:54
To: openembedded-core@lists.openembedded.org <openembedded-core@lists.opene=
mbedded.org>
Cc: Wenwen Fu <wenwfu@qti.qualcomm.com>
Subject: [PATCH v3] initramfs-framework: process extra partitions with root=
-only udev

With initramfs.udev-root-only=3D1 only the root partition is processed in
the initramfs, so other partitions needed early after switch_root, such
as the ESP, wait for the coldplug of the real root.

Add initramfs.udev-root-only-extra=3D<entry>[,<entry>...], where an entry
is PARTLABEL=3D<label> or PARTUUID=3D<uuid>. The listed partitions are adde=
d
to the root trigger, so they are processed in parallel with root without
another udevadm call or wait. A missing extra partition does not cause
the full coldplug fallback.

The initramfs has no systemd udev rules, so with
initramfs.udev-root-only=3D1 also write a rule to /etc/udev/rules.d in the
initramfs that tags the processed partitions for systemd. The udev
database in /run is kept across switch_root, so systemd sees them as
ready as soon as it starts, while the rule file is discarded with the
initramfs. Whole dm and md devices are left to the rules of the real
root.

Enable it on the kernel command line, for example:
initramfs.udev-root-only=3D1 initramfs.udev-root-only-extra=3DPARTLABEL=3De=
fi

Tested on rb3gen2-core-kit (systemd 259, UFS) with root=3DLABEL=3Dotaroot
and initramfs.udev-root-only=3D1, with and without
initramfs.udev-root-only-extra=3DPARTLABEL=3Defi (average of 3-4 boots;
"userspace start" is the time from kernel start to switch_root, the
other rows are relative to it):

                      without extra   with extra   delta
  userspace start         1.20s          1.23s     +0.03s
  ESP device ready        3.46s          0.77s     -2.69s
  local-fs.target         3.69s          2.18s     -1.51s
  sysinit.target          3.94s          2.65s     -1.29s

AI-Generated: Uses Claude Code
Signed-off-by: Wenwen Fu <wenwfu@qti.qualcomm.com>
---
Changes in v3:
- Drop the udev trigger hook API and the earlyesp module of v2.
- Add initramfs.udev-root-only-extra, handled in the root trigger itself.
- Write the tag rule from the udev module whenever
  initramfs.udev-root-only=3D1 is set, and tag all processed partitions
  rather than only vfat ones.

v2: https://patchwork.yoctoproject.org/project/oe-core/list/?series=3D54586

 .../initrdscripts/initramfs-framework/udev    | 41 ++++++++++++++++++-
 1 file changed, 39 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-core/initrdscripts/initramfs-framework/udev b/met=
a/recipes-core/initrdscripts/initramfs-framework/udev
index 85c5ba1178..8eeee1ec40 100644
--- a/meta/recipes-core/initrdscripts/initramfs-framework/udev
+++ b/meta/recipes-core/initrdscripts/initramfs-framework/udev
@@ -66,8 +66,35 @@ udev_trigger_root_device() {
         # udevadm succeeds even when no devices match, so check its dry-ru=
n output.
         [ -n "$root_devices" ] || return 1

-       udevadm trigger --subsystem-match=3Dblock \
-               "--property-match=3D$root_match" --action=3Dadd || return 1
+       # Repeated --property-match options are ORed, so the partitions lis=
ted
+       # in initramfs.udev-root-only-extra are triggered together with roo=
t.
+       # They are not part of the dry-run above, so a missing one does not
+       # cause the full coldplug fallback.
+       set -- "--property-match=3D$root_match"
+       extra=3D${bootparam_initramfs_udev_root_only_extra:-}
+       while [ -n "$extra" ]; do
+               item=3D${extra%%,*}
+               if [ "$item" =3D "$extra" ]; then
+                       extra=3D
+               else
+                       extra=3D${extra#*,}
+               fi
+               case "$item" in
+                       PARTLABEL=3D?*)
+                               set -- "$@" "--property-match=3DPARTNAME=3D=
${item#PARTLABEL=3D}"
+                               ;;
+                       PARTUUID=3D?*)
+                               set -- "$@" "--property-match=3DPARTUUID=3D=
${item#PARTUUID=3D}"
+                               ;;
+                       "")
+                               ;;
+                       *)
+                               msg "WARNING: Ignoring unsupported initramf=
s.udev-root-only-extra entry '$item'"
+                               ;;
+               esac
+       done
+
+       udevadm trigger --subsystem-match=3Dblock "$@" --action=3Dadd || re=
turn 1

         return 0
 }
@@ -81,6 +108,16 @@ udev_run() {
         # Workaround if console=3Dnull, systemd-udevd needs valid stdin, s=
tdout and stderr to work
         sh -c "exec 4< /dev/console" || { exec 0> /dev/null; exec 1> /dev/=
null; exec 2> /dev/null; }

+       if [ "${bootparam_initramfs_udev_root_only:-}" =3D "1" ]; then
+               # systemd's udev rules are not in the initramfs, so tag the
+               # partitions processed here for systemd. The udev database =
is kept
+               # across switch_root, so systemd plugs their device units a=
s soon as
+               # it starts instead of after the coldplug of the real root.
+               mkdir -p /etc/udev/rules.d
+               echo 'SUBSYSTEM=3D=3D"block", ACTION=3D=3D"add|change", ENV=
{DEVTYPE}=3D=3D"partition", TAG+=3D"systemd"' \
+                       > /etc/udev/rules.d/99-initramfs-udev-root-only.rul=
es
+       fi
+
         $_UDEV_DAEMON --daemon
         if [ "${bootparam_initramfs_udev_root_only:-}" =3D "1" ] &&
            udev_trigger_root_device; then
--
2.43.0


--_000_CH3PR02MB96605BD942C43431EAD3C61DEA5E2CH3PR02MB9660namp_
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
Hi,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Gentle ping on this patch. It still applies cleanly on current master.</div=
>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Any feedback would be appreciated, in particular on the approach of</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
writing a temporary udev rule in the initramfs so that systemd sees</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
the processed partitions as ready after switch_root.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Thanks,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Wenwen&nbsp;</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Wenwen Fu &lt;wenwfu@=
qti.qualcomm.com&gt;<br>
<b>Sent:</b> Tuesday, December 8, 2026 14:54<br>
<b>To:</b> openembedded-core@lists.openembedded.org &lt;openembedded-core@l=
ists.openembedded.org&gt;<br>
<b>Cc:</b> Wenwen Fu &lt;wenwfu@qti.qualcomm.com&gt;<br>
<b>Subject:</b> [PATCH v3] initramfs-framework: process extra partitions wi=
th root-only udev</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">With initramfs.udev-root-only=3D1 only the root pa=
rtition is processed in<br>
the initramfs, so other partitions needed early after switch_root, such<br>
as the ESP, wait for the coldplug of the real root.<br>
<br>
Add initramfs.udev-root-only-extra=3D&lt;entry&gt;[,&lt;entry&gt;...], wher=
e an entry<br>
is PARTLABEL=3D&lt;label&gt; or PARTUUID=3D&lt;uuid&gt;. The listed partiti=
ons are added<br>
to the root trigger, so they are processed in parallel with root without<br=
>
another udevadm call or wait. A missing extra partition does not cause<br>
the full coldplug fallback.<br>
<br>
The initramfs has no systemd udev rules, so with<br>
initramfs.udev-root-only=3D1 also write a rule to /etc/udev/rules.d in the<=
br>
initramfs that tags the processed partitions for systemd. The udev<br>
database in /run is kept across switch_root, so systemd sees them as<br>
ready as soon as it starts, while the rule file is discarded with the<br>
initramfs. Whole dm and md devices are left to the rules of the real<br>
root.<br>
<br>
Enable it on the kernel command line, for example:<br>
initramfs.udev-root-only=3D1 initramfs.udev-root-only-extra=3DPARTLABEL=3De=
fi<br>
<br>
Tested on rb3gen2-core-kit (systemd 259, UFS) with root=3DLABEL=3Dotaroot<b=
r>
and initramfs.udev-root-only=3D1, with and without<br>
initramfs.udev-root-only-extra=3DPARTLABEL=3Defi (average of 3-4 boots;<br>
&quot;userspace start&quot; is the time from kernel start to switch_root, t=
he<br>
other rows are relative to it):<br>
<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; without extra&nbsp;&nbs=
p; with extra&nbsp;&nbsp; delta<br>
&nbsp; userspace start&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1.20=
s&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1.23s&nbsp;&nbsp;&n=
bsp;&nbsp; +0.03s<br>
&nbsp; ESP device ready&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 3.46s&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0.77s&nbsp;&nbsp;&nbsp;&=
nbsp; -2.69s<br>
&nbsp; local-fs.target&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 3.69=
s&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 2.18s&nbsp;&nbsp;&n=
bsp;&nbsp; -1.51s<br>
&nbsp; sysinit.target&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
 3.94s&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 2.65s&nbsp;&nb=
sp;&nbsp;&nbsp; -1.29s<br>
<br>
AI-Generated: Uses Claude Code<br>
Signed-off-by: Wenwen Fu &lt;wenwfu@qti.qualcomm.com&gt;<br>
---<br>
Changes in v3:<br>
- Drop the udev trigger hook API and the earlyesp module of v2.<br>
- Add initramfs.udev-root-only-extra, handled in the root trigger itself.<b=
r>
- Write the tag rule from the udev module whenever<br>
&nbsp; initramfs.udev-root-only=3D1 is set, and tag all processed partition=
s<br>
&nbsp; rather than only vfat ones.<br>
<br>
v2: <a href=3D"https://patchwork.yoctoproject.org/project/oe-core/list/?ser=
ies=3D54586">
https://patchwork.yoctoproject.org/project/oe-core/list/?series=3D54586</a>=
<br>
<br>
&nbsp;.../initrdscripts/initramfs-framework/udev&nbsp;&nbsp;&nbsp; | 41 +++=
+++++++++++++++-<br>
&nbsp;1 file changed, 39 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/meta/recipes-core/initrdscripts/initramfs-framework/udev b/met=
a/recipes-core/initrdscripts/initramfs-framework/udev<br>
index 85c5ba1178..8eeee1ec40 100644<br>
--- a/meta/recipes-core/initrdscripts/initramfs-framework/udev<br>
+++ b/meta/recipes-core/initrdscripts/initramfs-framework/udev<br>
@@ -66,8 +66,35 @@ udev_trigger_root_device() {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; # udevadm succeeds even wh=
en no devices match, so check its dry-run output.<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; [ -n &quot;$root_devices&q=
uot; ] || return 1<br>
&nbsp;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; udevadm trigger --subsystem-match=3Db=
lock \<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; &quot;--property-match=3D$root_match&quot; --action=3Dadd || ret=
urn 1<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; # Repeated --property-match options a=
re ORed, so the partitions listed<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; # in initramfs.udev-root-only-extra a=
re triggered together with root.<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; # They are not part of the dry-run ab=
ove, so a missing one does not<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; # cause the full coldplug fallback.<b=
r>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; set -- &quot;--property-match=3D$root=
_match&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; extra=3D${bootparam_initramfs_udev_ro=
ot_only_extra:-}<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; while [ -n &quot;$extra&quot; ]; do<b=
r>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; item=3D${extra%%,*}<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; if [ &quot;$item&quot; =3D &quot;$extra&quot; ]; then<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; extra=3D<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; else<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; extra=3D${extra#=
*,}<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; fi<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; case &quot;$item&quot; in<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; PARTLABEL=3D?*)<=
br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; set -- &quot;$@&quot; &quot;--property-matc=
h=3DPARTNAME=3D${item#PARTLABEL=3D}&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ;;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; PARTUUID=3D?*)<b=
r>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; set -- &quot;$@&quot; &quot;--property-matc=
h=3DPARTUUID=3D${item#PARTUUID=3D}&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ;;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;&quot;)<br=
>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ;;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; msg &quot;WARNING: Ignoring unsupported ini=
tramfs.udev-root-only-extra entry '$item'&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ;;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; esac<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; done<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; udevadm trigger --subsystem-match=3Db=
lock &quot;$@&quot; --action=3Dadd || return 1<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return 0<br>
&nbsp;}<br>
@@ -81,6 +108,16 @@ udev_run() {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; # Workaround if console=3D=
null, systemd-udevd needs valid stdin, stdout and stderr to work<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; sh -c &quot;exec 4&lt; /de=
v/console&quot; || { exec 0&gt; /dev/null; exec 1&gt; /dev/null; exec 2&gt;=
 /dev/null; }<br>
&nbsp;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if [ &quot;${bootparam_initramfs_udev=
_root_only:-}&quot; =3D &quot;1&quot; ]; then<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; # systemd's udev rules are not in the initramfs, so tag the<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; # partitions processed here for systemd. The udev database is ke=
pt<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; # across switch_root, so systemd plugs their device units as soo=
n as<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; # it starts instead of after the coldplug of the real root.<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; mkdir -p /etc/udev/rules.d<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; echo 'SUBSYSTEM=3D=3D&quot;block&quot;, ACTION=3D=3D&quot;add|ch=
ange&quot;, ENV{DEVTYPE}=3D=3D&quot;partition&quot;, TAG+=3D&quot;systemd&q=
uot;' \<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &gt; /etc/udev/r=
ules.d/99-initramfs-udev-root-only.rules<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; fi<br>
+<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; $_UDEV_DAEMON --daemon<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if [ &quot;${bootparam_ini=
tramfs_udev_root_only:-}&quot; =3D &quot;1&quot; ] &amp;&amp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; udev_tri=
gger_root_device; then<br>
-- <br>
2.43.0<br>
<br>
</div>
</span></font></div>
</body>
</html>

--_000_CH3PR02MB96605BD942C43431EAD3C61DEA5E2CH3PR02MB9660namp_--
