Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8434.1796719458179545287
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 00:44:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=fhH3Gm3g;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qti.qualcomm.com, ip: 205.220.168.131, mailfrom: wenwfu@qti.qualcomm.com)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B863Pxw864182;
	Tue, 8 Dec 2026 08:02:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Se4bCfv81vOviil66h7OWrtE
	6nMpoWaGT1nuWXLe6K8=; b=fhH3Gm3gFVvAKyCEd8jAMQDB6RbUAENZo2e9f7M7
	FbQT73NjLx92wrgquKgheDKXZr5EMv/rIZZKbGFbojqLNVVCex/Y0LsnkbEH94mP
	PNt2YiPbcuEmdbbkaF6gIGAFLxjXJnua2AT1Qg30T8/vnmzcLhsHADTQ2s1cKj8r
	1YmOMeiPEhEft/cx4MMZ7J3WwXGbGmVG7ifwbm9wYIfguXmhl3kGk8XqbUp+0p+/
	TWJh757Pcn/qM5NvR9KK/E/xDdHGTFsyRZMvd7wa3VE9W5BAWDk575MHExWoymIC
	axUfmyuUwXNH4FpLOxl3gr+znn05aS5iZB8inqdRkNgvSg==
Received: from co1pr07cu001.outbound.protection.outlook.com (mail-co1pr07cu00102.outbound.protection.outlook.com [40.93.10.90])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0eccr2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 08:02:48 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bG5ONFLcUaOt/L+bppeKy3b77CO9DyaeZZSCuZZC5xgndrWJ9TLgnOekPXNVa2PLbEAlA/mzij/ll+6L1NZp8xkKjUz20+2oowikisdhLg9vMWGBgRNRW0JeEnmpJlOvWM74fn6bH5i+Gsc3NCX5b81+3Hyrko06DMCnpXJ6jChzw/V38CQCdoj1ER0e5v8F3LrPer+twYHKZK6R5zantCiHgr9WqecHU+abvIcUSEMn7tDlbk7mJyqqvw+vBH2dKBnJj1TsyadMdf79MksfNBOJfIVi0juG33syPwR+4hlMqGqgLWLhf5EVg45cCn94wYyChGCc/a6xTi13S7zqSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Se4bCfv81vOviil66h7OWrtE6nMpoWaGT1nuWXLe6K8=;
 b=ymdbXHw9xdc6Zwuh/Zkd79QrDDU23rKaICHBU71CiC0OvBrYcSbB3bj4qF8QuZLLGQBqFF2vTyl10Zntn+Uo+bniixEwFcfbccbRI2SLopp8sX6rKNIvkkVtITSai1ATpWohMS9omOJREJhwujdze77m9IN7OH6v9vMpkPVc6YSKfy2gkYJNMuecfLiB4v5htBnqZ1Nnd1QWXkWyTh3bgJVFt9NV7fAZ9EZkJHW8b0PIq9XuqcuFZKMr4LrsbUvK06Tn3MfrYDr6Q9mTQ4RhRvnIDc8rzG3CH79FgvoXR0+V7RpNl++mcq8NOTdNMtOE+RYmsGfq5oNTRrryRScpnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=qti.qualcomm.com; dmarc=pass action=none
 header.from=qti.qualcomm.com; dkim=pass header.d=qti.qualcomm.com; arc=none
Received: from CH3PR02MB9660.namprd02.prod.outlook.com (2603:10b6:610:174::13)
 by DS0PR02MB9197.namprd02.prod.outlook.com (2603:10b6:8:13e::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 08:02:30 +0000
Received: from CH3PR02MB9660.namprd02.prod.outlook.com
 ([fe80::79fc:dd07:fa8a:522b]) by CH3PR02MB9660.namprd02.prod.outlook.com
 ([fe80::79fc:dd07:fa8a:522b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 08:02:30 +0000
From: Wenwen Fu <wenwfu@qti.qualcomm.com>
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
        "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH v2 2/2] initramfs-framework: add optional earlyesp module
Thread-Topic: [OE-core] [PATCH v2 2/2] initramfs-framework: add optional
 earlyesp module
Thread-Index: AQHdhjNFu9QA85FV2kSlWNGi43ADYbdSxkAAgAACFRQ=
Date: Tue, 8 Dec 2026 08:02:30 +0000
Message-ID: <CH3PR02MB966000EDCF329DD1FD6FABF6EA562@CH3PR02MB9660.namprd02.prod.outlook.com>
References: <20261207101050.857125-1-wenwfu@qti.qualcomm.com>
 <20261207101050.857125-2-wenwfu@qti.qualcomm.com>
 <DNF6TU82LQ6G.3Q1P64A4L9FVK@bootlin.com>
In-Reply-To: <DNF6TU82LQ6G.3Q1P64A4L9FVK@bootlin.com>
Accept-Language: en-US, zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=qti.qualcomm.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR02MB9660:EE_|DS0PR02MB9197:EE_
x-ms-office365-filtering-correlation-id: bb098c11-7c7f-4b12-81da-08df55019b80
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|6133799003|261009223027099003|261021121427099003|8096899003|13003099007|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|10067099003|38070700021;
x-microsoft-antispam-message-info: /P5dLzYy3fOgupsmGCKSO+Si0BGvRRRxb3sD/L0xwdhMCng9v4ihvqxcIkQAVFvPS6o5GLpw7hjt3dpboWj1CudrfYZ6BTklGcAgP1nUrQyIDbTkcewE8lWG3xqVZK2bg2qG7wjdTRIJ2Js81oYinrITQCNQpylqk2y/O14wlAUhGwUWyCNjf2URsujqG2ucGy5dNz7h+Ec5acF2z5tgjb3scKEw8Vgu522awpER+E+I5XhN2uXJDnX6ojsJaTz/twSosZmLitsvnlLiQU4iZVyAllkm21ecFimxYXPir+QLeXhOHJUerGbwqwP4I10GKq+Yti4Fo+TlNSQfrgMLy47KTONKqmAJKxfF7uE3wKucdTPlqMp67SEcsLefvdrS7hJ6woiNb4gCb+O4Q0wmmSIyGrmjlFfxtch2Z0n8oeJ+F3QVgrFBmPPZcTF89WHHb9TaisXm5qYp4TxtmXy/qMd31FH8QhgoOJUzoqA2FqTNCIEqqqUI7JC5sf3FPRHtoQt9GN+Gti7orN0VlDiDNdjyt4DL5QvOdnFmtkMJqZc4kI/CElLXW4wEt+dYi847lbX1eCpNgDQZ/wRsmvAcPt4mdm+xdnAnNycU8kkZfU+futh6dqJyHWBrHlElYfwOcRuCFBBmnLk8qZVRM9n7fhesDyQ2dQb6Gt+NJvHAE1U=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR02MB9660.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021121427099003)(8096899003)(13003099007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?BerveeKX00/j1LarzOn+4L5jd6aoIMt4NzF5WFdB5zOttQpOkJAHcF6wVxmW?=
 =?us-ascii?Q?wFQfF4d9SHJNPrm5r3Dt5IbLnmqkbxCFq05Y1hKV6e2XbZNUj2IG5fVXaiH3?=
 =?us-ascii?Q?r+9/h+tIpt4aX95Sy5ISrw8cKLs3LYf9jhmPtvkPtqOBTOdRb8SLj6LPciE8?=
 =?us-ascii?Q?EcDJQdrq15Xwa9rT3wYBQFOrBd2G1kCAmUucdmDpxhjIU1k+IJ8fBhHJZYVk?=
 =?us-ascii?Q?dxCTpGpN0UNxFmEP0UsG5Odbzm8dtZ4REtP3eDlsB6eeSHo0pIDqt+TRhle4?=
 =?us-ascii?Q?P5cVHtPHcAWz5icDRvl8xaXgiiWnJIeki4QOELzxdM7QZqEZrsfmM/fLelFt?=
 =?us-ascii?Q?DDaOI/Lnv+z1jRSkA4DyZW7hs90Y7UB9DMdh8V36qzQa9CPvzzvrzV9K40YA?=
 =?us-ascii?Q?+I/otQsXd2Yq331CBY1+lUJZ9YV3Kx4iD9ddx3VbUPGQlThZpripI2YZon+v?=
 =?us-ascii?Q?D1c/b1HVDGt7zQEIw7MINof1XlW7A3tiSD7ZVf7M5zhFZ0l5WfnX8bF2M4Hq?=
 =?us-ascii?Q?/9A5JS+2qg7Koz8nOCLPTv+rJc99NHbseboFOYNmmNDiCZllPfrjrHyYqils?=
 =?us-ascii?Q?VhCp03nrgkoPYml1ob8/Aj5+DMxraULitfuG3XbNWZULN2KNSdXRRdwb0CdP?=
 =?us-ascii?Q?igqZma1FRgT5ZgI7t08kECmv0NzSdneABj7tRAekOLsgu+4FNsy40hm+vGJ7?=
 =?us-ascii?Q?7i8COshXx/fFFQcej15AGL2RqiLoZciSMQnSqqyazOLuFbfD6oAqeesN5PBq?=
 =?us-ascii?Q?10YDUPGrqRwc5ghG/jg8tQ5odPyY2DlAP9UbJ42fu0K7v/4EorRgwogkUNfq?=
 =?us-ascii?Q?viEthfLPfacbDZ0AQFNNGbphX/nBeFe8d8hfA7nzqZk1b/yo4bhk5s+z8uv7?=
 =?us-ascii?Q?RQrHReFAInpXmeJdiA5N7fvZlqHYgP+vrAKGIPlSIalbfDgDkIif5FJe3Pc+?=
 =?us-ascii?Q?NUdYZBSoH0oYFRDWGujKJ11b9nj2eHTSpMVVS8V7ALlkEckpPIcioujm2E9v?=
 =?us-ascii?Q?jf+GI2wuoM6Vp0NgcxZWuWeFjNc3R03D6J177TOciLRQUpdX1KzHBlh95zFK?=
 =?us-ascii?Q?EVz35jmnSnVhAQtbnjl9c28rgUzJKYJr29uxE6pkhCoNOAByCJY7tWkG+ZZc?=
 =?us-ascii?Q?8GJ1N3oOwJ5yT9E7JffIBk+hOjowEP/CCCoIoIaGliNBMdVo+f6w8Pec6uyI?=
 =?us-ascii?Q?c2xfQQuXuFysDgxMkiu1vKJK+EJDATbANwKhif8dgD5rkmlDJBZHqBbt3EtK?=
 =?us-ascii?Q?wd+GeRb4WQMypIbVjQaYEfTc1cZjyyfrAQCfRxjh0n8vMFqlIC3Di2pgV3bA?=
 =?us-ascii?Q?8aa9jgE/ECyojeYaWhRRoC+MPHXwLZohmposb38VyGZ97Hot5Bz+K6bLKX1C?=
 =?us-ascii?Q?NLf4IG+qfmshF2OgTMCjvMKeaxz72msUNTw1Zny2B546mKCBI4Z4Jqv0BF7H?=
 =?us-ascii?Q?rqWMX6BUaG4QNnHt+0IQPbwGR1L8yNM25ym+DrbUAOHhWw0BuTjnZfPevVKW?=
 =?us-ascii?Q?1HJS1O+sHlBrNZYDZWCMSU7tbMf1wNCGyhlJgPGnxY0nD0CbhX4bgb1SiWeM?=
 =?us-ascii?Q?wiejyR2IhpZFRsGbNRq+GhugrtO+PZHMsnnHJeYDBKRBKoVAkdmxMlVL3UMu?=
 =?us-ascii?Q?5RSE1V/46At49ALhutm0bRKS0FVY3CaZjrVWqYwE2JJV1Nnbd6Sbm3FcThsP?=
 =?us-ascii?Q?Yul7OtBUyeLsUwhL+X5bFscWjNvkIyEOUavOqtbmv78DNO9EfSrU+rJ3aPo0?=
 =?us-ascii?Q?swITsfl9rKI+zzZwHnXAgWxJfHa4vas=3D?=
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: OfG+Rr9U++sgqyz85KLJr1JfGjSZ+M8Af4bEsTo3cae5mFoXNBpmpxEyB44qve6V3Xf7r5T9yc82/K2euHHSqumC4X8hLTbX+TFod3a3JJcFSBU4c+tJ/opCC462IMSTMnV4SJJUz8USijV6GUcsKK4orWHR1vHBmq9avGMq+Ewsjdu9e7nqRvEiv2VEozIqjhe6EBEEc2zaRnZFHri5TFnfnAD5VQBb8ImDXGdzMbAkrwZu90fo6uI3yDWpKmtw5ZfcA6KMhatIFcILNsOJo6m6mbmqvpttlRMhNly0+AduxWfHSSkIKSBh55nTM8CL3O2DEnUwDI/sHkOb0bNkpQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: IkNQV+H5OS/XCfFc+Kr12OZurrRsPuYQUxoZ7qZITdPlnQrKgZI5w0l0IUYZIWMLj49AL8iz30UNePwTdeyrI7otbcynJT/W6Amr7zb8pv/OzGfEqwYT4O6u3LrppmyOE6ksw/sskeSZOfcct6CJHj9nJxjataMMmYz/ebuycDBmzif4HU7NEwXbrcXufGHs/E+rUTMy/ZdAhsU7USUk+Fy/n2IUcN1ALPXuPh2hMVbja1ch5Mc43/AF31ue+K2pYZJDKpy+PWodvNcHY06cdaM0L3CpyHdZ+fFNp34KVK7VqlxrGPszJLElNRf8xRSYO9+fW4TtN9XeHS5jN73dkc1cmiV28sSXqkEavOteYHRGpmIb+Gy9uLSaFBaWI9T0lXBFaoBBIfEyQkV9gl/nHUhP1jCABVCboixtT4s79WJhueaikKWdbHH9xTFGqUxcr78115++76Xjg/RQs19JSELNjrlNTFXl3n3BOCQXVGjnAmanzCo2EwBv50k9uISgYxGzzXVPp516YCxUy0TRM/ZVTpNuDwnSH72voP5T+m2wDMmwYM4g/QPdR6zJGzKJnPltBCDS6Ztc8wvaxBLTFoIIQDkx4xJohqzLXL8D1nxC/0or2Tdw5sTRkCaihFtH
X-OriginatorOrg: qti.qualcomm.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR02MB9660.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bb098c11-7c7f-4b12-81da-08df55019b80
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 08:02:30.1950
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 98e9ba89-e1a1-4e38-9007-8bdabc25de1d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7gncyLco1Ddi6Li0TKEkmo8EEb48fE3xjOpQ9aqRtM79A8Bhs1AUGiiE020wZNRz44iVhWMfbvrQjoz/SEFXJg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR02MB9197
X-Proofpoint-ORIG-GUID: P3mpS4xcu9oOgTNdNDEBA22vnCSatzpT
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b17b9a9 cx=c_pps
 a=s1B6KbOLKPxgfRSf6UFSLw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=iGHA9ds3AAAA:8 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=Q4-j1AaZAAAA:8
 a=mcBCkR1xMe9Aiq8rT-0A:9 a=CjuIK1q_8ugA:10 a=h7_c0Rt4U1j-J9l4:21
 a=frz4AuCg-hUA:10 a=_W_S_7VecoQA:10 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=d3PnA9EDa4IxuAV0gXij:22 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNyBTYWx0ZWRfXzwm5IPHoAqcN
 Nzt/yfiPBxIDwO5RwsQrmQteVM/+4O1R6jlwTMH8ciOy0om8YhyzuBoDoa0yWssVutWUQooQXG5
 yt/Y1hBxI9Pp+n/CG2a3MlivRDajEwCcfNf9UQ/BTKwYsqiu6uYORYCenx1QgGmV1Y+DAqMo+ZV
 mAiljZTMt9AvRoxJ9/TkIDpTW8JHohoBvbLDpNovVpkcHroNh8xlipAI1VaCQjhJTaaDzxc/7yl
 PfxjeLNm16OH6Q+9LAY8zm727wAukHDvOTWwBvqqUMfmvfjCOaeomTrg2lFifjYfw7k3fbpITAw
 B5prNt8zjWVWq1gl7pFCVlPHe2itVl9NkjInUkya5bFoLcAeyiPNy37kOd8IQUX9+SSNf8zWZwC
 wuX9Zp+Geclf+kZ2MjjcjjxLHfDjhT5V+57Q//scggK5cUbI6GzIVu5j7xkL8h53sKsJ4Auzm8v
 TtWLhqtYQiF474PsPnA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNyBTYWx0ZWRfX9ejxy+wDMWus
 HGPnDdHRIyw+4zilqL/Gri9wm0fnitniDMVB2P84RxsCt/xMkomBWV/J3KkLvMN+XDA8HOhhAi4
 HRZuq6IEkHWCn5kD57NFOLvosvY3oaE=
X-Proofpoint-GUID: P3mpS4xcu9oOgTNdNDEBA22vnCSatzpT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080027
Content-Language: en-US
Content-Type: multipart/alternative;
	boundary="_000_CH3PR02MB966000EDCF329DD1FD6FABF6EA562CH3PR02MB9660namp_"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 09:22:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252246

--_000_CH3PR02MB966000EDCF329DD1FD6FABF6EA562CH3PR02MB9660namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi Mathieu,

Thanks for testing. This series is superseded by v3, which drops the
earlyesp module and does not add any recipe or package, so this
packaging conflict no longer applies:

https://patchwork.yoctoproject.org/patch/107714/

Sorry for the noise.

Regards,
Wenwen
________________________________
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Sent: Tuesday, December 8, 2026 15:54
To: Wenwen Fu <wenwfu@qti.qualcomm.com>; openembedded-core@lists.openembedd=
ed.org <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH v2 2/2] initramfs-framework: add optional ear=
lyesp module

WARNING: This email originated from outside of Qualcomm. Please be wary of =
any links or attachments, and do not enable macros.

On Mon Dec 7, 2026 at 11:10 AM CET, Wenwen Fu via openembedded-core wrote:
> With initramfs.udev-root-only=3D1 only the root device is coldplugged, so
> the ESP stays unprocessed until the real root's coldplug and units that
> depend on it start late. Add an optional module, selected by
> initramfs.esp-partlabel, that tags a vfat ESP-type partition with that
> PARTNAME for systemd and enqueues it through the new udev trigger hook,
> sharing the existing udev queue wait. It does not require root-only
> coldplug; without it the extra trigger is merely redundant.
>
> Install initramfs-module-earlyesp and pass
> initramfs.esp-partlabel=3D<GPT partition label> on the kernel command lin=
e
> to enable it.
>
> AI-Generated: Uses Claude Code (Claude Sonnet 5.5)
> Signed-off-by: Wenwen Fu <wenwfu@qti.qualcomm.com>
> ---

Hi Wenwen,

Thanks for your patch.

It looks like we can see a warning during the build:

ERROR: initramfs-module-earlyesp-1.0-r0 do_packagedata_setscene: Recipe ini=
tramfs-module-earlyesp is trying to install files into a shared area when t=
hose files already exist. The files and the manifests listing them are:
  /srv/pokybuild/yocto-worker/no-x11/build/build/tmp/pkgdata/qemux86-64/run=
time-reverse/initramfs-module-earlyesp
    (matched in manifest-qemux86_64-initramfs-framework.packagedata)
  /srv/pokybuild/yocto-worker/no-x11/build/build/tmp/pkgdata/qemux86-64/run=
time/initramfs-module-earlyesp
    (matched in manifest-qemux86_64-initramfs-framework.packagedata)
  /srv/pokybuild/yocto-worker/no-x11/build/build/tmp/pkgdata/qemux86-64/run=
time/initramfs-module-earlyesp.packaged
    (matched in manifest-qemux86_64-initramfs-framework.packagedata)
  /srv/pokybuild/yocto-worker/no-x11/build/build/tmp/pkgdata/qemux86-64/ext=
ended/initramfs-module-earlyesp.json.zstd
    (matched in manifest-qemux86_64-initramfs-framework.packagedata)
Please adjust the recipes so only one recipe provides a given file.

https://autobuilder.yoctoproject.org/valkyrie/#/builders/17/builds/4998
https://autobuilder.yoctoproject.org/valkyrie/#/builders/25/builds/5161

Can you have a look at this?

Thanks,
Mathieu

--
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


--_000_CH3PR02MB966000EDCF329DD1FD6FABF6EA562CH3PR02MB9660namp_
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
Hi Mathieu,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Thanks for testing. This series is superseded by v3, which drops the</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
earlyesp module and does not add any recipe or package, so this</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
packaging conflict no longer applies:</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
https://patchwork.yoctoproject.org/patch/107714/</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Sorry for the noise.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Regards,</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Wenwen</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Mathieu Dubois-Briand=
 &lt;mathieu.dubois-briand@bootlin.com&gt;<br>
<b>Sent:</b> Tuesday, December 8, 2026 15:54<br>
<b>To:</b> Wenwen Fu &lt;wenwfu@qti.qualcomm.com&gt;; openembedded-core@lis=
ts.openembedded.org &lt;openembedded-core@lists.openembedded.org&gt;<br>
<b>Subject:</b> Re: [OE-core] [PATCH v2 2/2] initramfs-framework: add optio=
nal earlyesp module</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">WARNING: This email originated from outside of Qua=
lcomm. Please be wary of any links or attachments, and do not enable macros=
.<br>
<br>
On Mon Dec 7, 2026 at 11:10 AM CET, Wenwen Fu via openembedded-core wrote:<=
br>
&gt; With initramfs.udev-root-only=3D1 only the root device is coldplugged,=
 so<br>
&gt; the ESP stays unprocessed until the real root's coldplug and units tha=
t<br>
&gt; depend on it start late. Add an optional module, selected by<br>
&gt; initramfs.esp-partlabel, that tags a vfat ESP-type partition with that=
<br>
&gt; PARTNAME for systemd and enqueues it through the new udev trigger hook=
,<br>
&gt; sharing the existing udev queue wait. It does not require root-only<br=
>
&gt; coldplug; without it the extra trigger is merely redundant.<br>
&gt;<br>
&gt; Install initramfs-module-earlyesp and pass<br>
&gt; initramfs.esp-partlabel=3D&lt;GPT partition label&gt; on the kernel co=
mmand line<br>
&gt; to enable it.<br>
&gt;<br>
&gt; AI-Generated: Uses Claude Code (Claude Sonnet 5.5)<br>
&gt; Signed-off-by: Wenwen Fu &lt;wenwfu@qti.qualcomm.com&gt;<br>
&gt; ---<br>
<br>
Hi Wenwen,<br>
<br>
Thanks for your patch.<br>
<br>
It looks like we can see a warning during the build:<br>
<br>
ERROR: initramfs-module-earlyesp-1.0-r0 do_packagedata_setscene: Recipe ini=
tramfs-module-earlyesp is trying to install files into a shared area when t=
hose files already exist. The files and the manifests listing them are:<br>
&nbsp; /srv/pokybuild/yocto-worker/no-x11/build/build/tmp/pkgdata/qemux86-6=
4/runtime-reverse/initramfs-module-earlyesp<br>
&nbsp;&nbsp;&nbsp; (matched in manifest-qemux86_64-initramfs-framework.pack=
agedata)<br>
&nbsp; /srv/pokybuild/yocto-worker/no-x11/build/build/tmp/pkgdata/qemux86-6=
4/runtime/initramfs-module-earlyesp<br>
&nbsp;&nbsp;&nbsp; (matched in manifest-qemux86_64-initramfs-framework.pack=
agedata)<br>
&nbsp; /srv/pokybuild/yocto-worker/no-x11/build/build/tmp/pkgdata/qemux86-6=
4/runtime/initramfs-module-earlyesp.packaged<br>
&nbsp;&nbsp;&nbsp; (matched in manifest-qemux86_64-initramfs-framework.pack=
agedata)<br>
&nbsp; /srv/pokybuild/yocto-worker/no-x11/build/build/tmp/pkgdata/qemux86-6=
4/extended/initramfs-module-earlyesp.json.zstd<br>
&nbsp;&nbsp;&nbsp; (matched in manifest-qemux86_64-initramfs-framework.pack=
agedata)<br>
Please adjust the recipes so only one recipe provides a given file.<br>
<br>
<a href=3D"https://autobuilder.yoctoproject.org/valkyrie/#/builders/17/buil=
ds/4998">https://autobuilder.yoctoproject.org/valkyrie/#/builders/17/builds=
/4998</a><br>
<a href=3D"https://autobuilder.yoctoproject.org/valkyrie/#/builders/25/buil=
ds/5161">https://autobuilder.yoctoproject.org/valkyrie/#/builders/25/builds=
/5161</a><br>
<br>
Can you have a look at this?<br>
<br>
Thanks,<br>
Mathieu<br>
<br>
--<br>
Mathieu Dubois-Briand, Bootlin<br>
Embedded Linux and Kernel engineering<br>
<a href=3D"https://bootlin.com">https://bootlin.com</a><br>
<br>
</div>
</span></font></div>
</body>
</html>

--_000_CH3PR02MB966000EDCF329DD1FD6FABF6EA562CH3PR02MB9660namp_--
