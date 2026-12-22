Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.62])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.72011.1797932162740768916
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:36:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=TeX1S87w;
 spf=pass (domain: siemens.com, ip: 40.107.162.62, mailfrom: peter.marko@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xX0qAShmZJ6zJXjbmfjXqYS8qrj6zDH3achDBTQizxG9x1KaZmHxBwsVkplOjQZhw+iIztRkYEFt0pbQM9YsautsyNm493AshgaYKeEk78zlt8K5SEclldyz4ysfYG9IGEO7g+ZKwVw/keSNbXEAaqAI7tjCOKt9A5UNbW8vDMtPFBS+IXmoSjm3h2ahjQ6m62StAhFrAfB2Y5c0P1mjnUVh8a0v4sOELNi5hx1LHMe/Dtt6GGgnYQMdAMHasUpoW4BL3L1iTMa8XcpbN/w1Qb9Z1DW634iaD2DRJNAkz8KuNpoTpVsRfQG/DjaOgK04LlsSqb5SlS6MbE3ZIA8U1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J1s/J4VwtHSbJyySf5fhKxRVr89Tf92AHhZjG3hFz1k=;
 b=XEmzZC7tCXn0daLcKZtE+rXZS+QB9wMIwp+eMu8E+a5I54TN7jntbaAVsH0tm2iNTZX9LQNniS19RLWIdEG5C6WyYMJTpH8KUQB6QzNcHBq3GmpoTAPaAY0cDPsszymL7HPRJx9q3B4flu3489sArQpN0fS3w9dqdF0n0FjJz9jL68OlX7M/l0a2/S4UhZ9X+t+NpGvYCM2UJtFaC7PNd6sKpbSp6qGvSE/Cz1tPa7EZI+uio+4riAv/qy5gLpYZ6p7Eo5hCM8TYdzm2wnsqtQ/TOp6fOIh1+47I4Z3kCUMzttmMGXPScU12mp6c41jXDBg/UkrDrbxsKogFW7SkGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J1s/J4VwtHSbJyySf5fhKxRVr89Tf92AHhZjG3hFz1k=;
 b=TeX1S87wIfOUhZ1/U5N8jF+597BvoqF4Xz5Cu6bJIR17Z9lrPB0Lkfb3rWvB5fZLGG/Ryq1GL0ci2FbwxtgtFL3ByU8x/kNpQn0zL5ifwtE0NMHGiNn8Sz5mflChOvyRpMGB44afWOhF5n/ROFMfbar5Jf6p5+BxPzUSGjBBov51N5al+VSxHyszMMxJeaGW8rRfb2PoK64OvlWpVfCEz34suM1oBMWQOiQcI3Ku1sAwF00kEDWKg1n79h/Z4vahpiol5hn22LxyANFYKF9/dRQIejGg3zA7IOnH7hgyvKiOoK4wWZp+RlsunHL4e32tV/kpGPk0e/iLvcG6Wc/Sag==
Received: from AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:420::16)
 by PR3PR10MB4032.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 22 Dec
 2026 09:35:59 +0000
Received: from AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a905:57e5:8858:d008]) by AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a905:57e5:8858:d008%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:35:59 +0000
From: "Marko, Peter" <Peter.Marko@siemens.com>
To: Yoann Congal <yoann.congal@smile.fr>, "parth.kansara@einfochips.com"
	<parth.kansara@einfochips.com>, "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: RE: [OE-core][wrynose][PATCH v3] screen: upgrade 5.0.1 -> 5.0.2
Thread-Topic: [OE-core][wrynose][PATCH v3] screen: upgrade 5.0.1 -> 5.0.2
Thread-Index: AQHdjikwAxylTKYCGUO8UqrFrdiH+LdiovQAgAYwEjA=
Date: Tue, 22 Dec 2026 09:35:59 +0000
Message-ID: <AS8PR10MB507378DE90EB67F3A9D4DA63FD58A@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
References: <20261217131853.2700077-1-parth.kansara@einfochips.com>
 <DNNT5DON8BRI.160YAT07IEZRD@smile.fr>
In-Reply-To: <DNNT5DON8BRI.160YAT07IEZRD@smile.fr>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ActionId=d73879e3-447f-439c-b400-8ed3c975a058;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ContentBits=0;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Enabled=true;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Method=Standard;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Name=restricted;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SetDate=2026-12-22T09:34:42Z;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SiteId=38ae3bcd-9579-4fd4-adda-b42e1495d55a;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB5073:EE_|PR3PR10MB4032:EE_
x-ms-publictraffictype: Email
client-request-id: bb68d5ff-423c-4800-9a5e-a47e49dde40e
request-id: 68dec03e-c2ce-4b41-20c2-08df600efc75
x-ms-office365-filtering-correlation-id: 68dec03e-c2ce-4b41-20c2-08df600efc75
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|56012099006|4143699003|11063799006|261009223027099003|3023799007|38070700021|55112099003|22082099003|18002099003|261028144727099003|261102123227099003|261026121527099003|261022075727099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: UqrBUEpte6D/RR8cAYYWvQ3m3OhdREhkFrv/FsfoPKC1vVofSHl+98Pa2cIzwMDlW17LA2iT2L1wuXwNZsy+a/LQWE+mAWqbYYcblCTO1ZWXLHijFLHzwix2EtcNkOd6qXcpHQHI24z5K6WHwGkUHmC5EkKNQDrwrH8w+LP1RNt+inQ/KwXIEs8RYdTevY2JbBuxjXF4zTdHgVoVFETwnoIhZLD86jRqnVxN+PoaGAOH5EQb0GmgtMQ7+Sf668+EMMBdZXWzyu0AIvxNQO7ObGEpaAuobxpKjy47VIvrC+9bm4nH61xmp1IID+IAZ+kbTU1WwtSxnX4kQCd+P2zkyS3hiujPPp3hGEoiYw5pZxg8YgpUZZexRUynQKbQ7dWBsxg2CeJLWeo3ek+9vnpaDHV6WI6Q2HdP+YbgreBa8TjVnEDhMCLv8/bC4Etz1NBSu89WE8oJfb0qu3w3Thkm/Wu227dsjk4e5rCbrF3PuDv+E68T8COK7ofRUfuvre3gdusJ2540dY70El/1erUZH3dPH2GNq1YhiLqn4a+EOJrIHO2cYn+8jS95egyWFdRixvEdIYdqXs2wHvnjhgXHc0ZGEtb+8jMa4WdDAX4b1QGcnxuLH1aGiiOdufkMPel3HyOHZPS6coxtUXyF7El/oEMbhvBttJQdX05QTUPfOIQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(56012099006)(4143699003)(11063799006)(261009223027099003)(3023799007)(38070700021)(55112099003)(22082099003)(18002099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022075727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?N0NFcGJ3MFR4QnlRazVYdkM5MjBuSUdTWmwrdDVKbjRFY2Z5TE9yUTF2NTVS?=
 =?utf-8?B?QVVZdXA4NVhzd052dlBHL200SG9CRFhzOFlEQ2luVGZET0dtdmhGVUM4V01q?=
 =?utf-8?B?aklHQ3k5ZmR6TDMzK3YvbzYyVDBuQ2JWSWdiMTBrVGhWVjZnSG14WURzSlNm?=
 =?utf-8?B?S0x0Q1N5Tm1XNktvQWNPS2drK2xIZ241Uzg5NVU2VXgwKzBXWXExd3NCU3E3?=
 =?utf-8?B?TmE1T3pIczBvaExucWlSTVZBOC9YTytXYmMvWGJuYWVhQldBUFVHRzl5R3ZU?=
 =?utf-8?B?VUNEQkZuR0s3UnBOOE94VTBJVEorcDZETVhubFhRTlBFV1VUdVkwdW1BUFVa?=
 =?utf-8?B?eEJDcStyRzg4RnZ0SFh1VksxUUVKUVBRdHl5M3JhcmtqbXRWVmJhd3pjM1JM?=
 =?utf-8?B?UTNhUDdvQU1XRjJRMExHTVFVTEtsOWh1VXMxbzV6VkVSSXBRNUk4RDJ0UnBO?=
 =?utf-8?B?dWp6bkUveXVodlZiZmppanVzcSt6MjBpdzBMVDBPMGhEeWwxeE9QNy9LZ2hW?=
 =?utf-8?B?TURybTZxUmx6RTFMc1JHb2pveEFoajRBakJRQ0p1UFBqdVo2Mi9hY25NWTE3?=
 =?utf-8?B?VFZsNGtURmJ6eGZnQk9VWUhURU92NTZnNDJjdTBMSVZlRmEvREdwSDQ5WGFk?=
 =?utf-8?B?SHRsQkpHLzBYTzFoSlNwN1FpSm1VTnJ0bkJ1bkJEcDdZNHpNZWhuNW15NExL?=
 =?utf-8?B?clp2S2hhWHFNSmlKSXA1KzQvOVI2YlVHa29xM2xlZDlTK2hnRzczbUs4ME5k?=
 =?utf-8?B?VndQOFUzTCswaldzK3ZXMU11b1YveFVkNjhCVDhoQzdDMFA3Q3phakdzQzhR?=
 =?utf-8?B?amdqQWZNNFVuL25NdndRV0dTTk9rQm9xc1FrRzlIZzA4cVIwcGRaWXkzb0VF?=
 =?utf-8?B?RE5UVXRPMUd6TUVjbHlOTVB5MmRXVmllTUpmYmVKTjBtOTIwZlppa1ZUZXg1?=
 =?utf-8?B?TjNvOXJSTGJBZzVneVdReHdHVnNTWWJ1UlI3M255c2l0cTNTZ0hHR2FNVUlS?=
 =?utf-8?B?cXRNeHVEdU9QN3lBUEV5cG5PdUVnUnUyNW9lZ2V3SGM2SG5CT1ZPV3BjTzlN?=
 =?utf-8?B?K3g3K0IrNlExU2oxczFGVnUzMXlPMVhJd3Z1bk9la01nYWxyR2M2cVcyeXJr?=
 =?utf-8?B?ZW9iVC8yMEFVOTR2cytHcHpTUzU0dUtoRVRTSEsxQ3c3clI4SmVWdHVRdUVG?=
 =?utf-8?B?TGVSVlNVWnNWd1FZSm9MMlJZUTNaYjV0bnNIeWZKRFd1M3hhMmNoa05RY3NY?=
 =?utf-8?B?TGxUblUvYXlLcUtSeWV5NHBMYkl0aHJMNEpjTkhEdkNhVkU2S0J4K0ViYk5Z?=
 =?utf-8?B?UzJTSnAwSE4zdWVudC9SNkkzN3V1NTFmRGRYRDRlM3A2Nmkyaml2QWxWNi84?=
 =?utf-8?B?ZUExUlRobWdLQUlvMDIzTjFpMHVJUURKeUlpVWxVL1J6aEdtV2hkR1RmYnIx?=
 =?utf-8?B?K0pFR1czdkROdUczY0FNam5PZnBYSkMzajJ0eHJnZk5MS29EdXV0dEhrNmQz?=
 =?utf-8?B?TngyZHgrS2MyVlpQZjdKd0J3RFpHMG1YK0ZJakxDUHI5bFJvRHl5U0xNUStk?=
 =?utf-8?B?SzN6Qi9sSEtTWWtHblRETTRCTWQzS3p1Umt4YjJDS3YvbHAxZVpSYTQ4VWw1?=
 =?utf-8?B?ZWNzTmRqck1IMVNIQkxwbldNaEpvUC9qQnNkNlkwNWdpRG04aW9xbG9LOXVi?=
 =?utf-8?B?YWpxVHdZaDlRT1RrT0dJVUlmZ0ZmTXkveXE5NDhEMVN4b0EwK2Y0eWFpbHps?=
 =?utf-8?B?WWlXNjIwQmd2VWV2RkNjUDBCdTVpZE5rbFo0TWlScFdiaE12WWtvaTZ1emp0?=
 =?utf-8?B?OWR1M3ZxdDZUWURhcEN3SzJPeU1aU1dpNlhkV3ZGbGRvZWhpZjdTOTRBcm1r?=
 =?utf-8?B?YmliWU8vbUhKaFpSS1BNSS9Oc2hPNGZIRnU2UFIrMTh3ZFo1dDA5NGdxcENt?=
 =?utf-8?B?ZUhxT0tXRUlZeVpnejQ0T3hWcnVtaDNGK1pTWlMvS1B6aXNHbnRKbnpQQ1Z3?=
 =?utf-8?B?cVZqVS9mVzVLaWZpeEs4WTVpMVQ4c0dBeWJXNHdsdWVVbmhCVW4xbmZNcUV1?=
 =?utf-8?B?R2p0MzBjYVg1dkJmYWh0OG1mam01UStaWktZTGJhSWF2MjYxaVQzZGhGVFZQ?=
 =?utf-8?B?VmlNeXltbFdpYVQzbGRJbTUwM3hjb1dBaUMwUTlQRnYzdDRuVjZDa0QzZ1o2?=
 =?utf-8?B?bEdHZ1FOb2hnWTE3ODRSNXN5Rjlvb0JjemRFREJvRnFYUXc2K1d3eGZveEwz?=
 =?utf-8?B?NVQ2aUZ4UlBwOGU4YlpqNlhod0RQSjY3K0lZTFZENk9Cam92bW4vVDdjdEI2?=
 =?utf-8?B?MlBRL1NNK3lrOTllY0NFakxKSHJraXpYMVY5V3dTVGtucDI2d2JaQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 68dec03e-c2ce-4b41-20c2-08df600efc75
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 09:35:59.0967
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Tlcj3H2E40MDB0lq0JwFU3+HxoXhWYIVPGBcy2Lvf89xbDVOZ+Dt4n28afKXCHO704ioeaQRTo6wTDeiiKJsQQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR10MB4032
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 09:36:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253558

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogWW9hbm4gQ29uZ2FsIDx5
b2Fubi5jb25nYWxAc21pbGUuZnI+DQo+IFNlbnQ6IEZyaWRheSwgRGVjZW1iZXIgMTgsIDIwMjYg
MTI6MDUgUE0NCj4gVG86IHBhcnRoLmthbnNhcmFAZWluZm9jaGlwcy5jb207IG9wZW5lbWJlZGRl
ZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmcNCj4gQ2M6IE1hcmtvLCBQZXRlciAoRlQgRCBF
VSBTSyBCRlMxKSA8UGV0ZXIuTWFya29Ac2llbWVucy5jb20+DQo+IFN1YmplY3Q6IFJlOiBbT0Ut
Y29yZV1bd3J5bm9zZV1bUEFUQ0ggdjNdIHNjcmVlbjogdXBncmFkZSA1LjAuMSAtPiA1LjAuMg0K
PiANCj4gT24gVGh1IERlYyAxNywgMjAyNiBhdCAyOjE4IFBNIENFVCwgUGFydGggS2Fuc2FyYSB2
aWEgb3BlbmVtYmVkZGVkLWNvcmUgd3JvdGU6DQo+ID4gRnJvbTogU2lkZGhhcnRoIERvc2hpIDxz
ZG9zaGlAbXZpc3RhLmNvbT4NCj4gPg0KPiA+IEZvciBkZXRhaWxlZCBpbmZvcm1hdGlvbiwgc2Vl
IHRoZSBsaW5rIGJlbG93Og0KPiA+DQo+IGh0dHBzOi8vY2dpdC5naXQuc2F2YW5uYWguZ251Lm9y
Zy9jZ2l0L3NjcmVlbi5naXQvY29tbWl0Lz9oPXYuNS4wLjImaWQ9ZTkyMDZlZmY5YzljOQ0KPiA3
YmRhZTQ4MDljOTdjODAxZTIyMWZjZjY0MWMNCj4gPg0KPiA+IENoYW5nZSBsb2c6DQo+ID4gVmVy
c2lvbiA1LjAuMiAoMTIvMDcvMjYpOg0KPiA+ICAgKiBBZGQgJSogZXNjYXBlIHRvIG91dHB1dCBj
YXJldCBjaGFyYWN0ZXIgbGl0ZXJhbCAoIl4iKQ0KPiA+ICAgKiBBZGQgcG9ydGFibGUgUEFNIGNv
bnZlcnNhdGlvbiBjYWxsYmFjayBwcm90b3R5cGUgKGZvciBTb2xhcmlzKQ0KPiA+DQo+ID4gICAq
IEZpeGVzOg0KPiA+IAktIHR5cGUgaW4gc2NyZWVuIG9uIGJpZy1lbmRpYW4gc3lzdGVtcw0KPiA+
IAktIFVURi04IGNvbWJpbmluZyBzZXF1ZW5jZXMNCj4gPiAJLSB0eXBvcw0KPiA+IAktIGJ1ZmZl
ciBvdmVyZmxvdyBpbiBTZW5kQ21kTWVzc2FnZSgpDQo+ID4gCS0gZGV0YWNoaW5nIGZhaWwgd2l0
aCBlbXB0eSB0ZXJtaW5mbyBhbmQgbGVhdmUgdGhlIHNlc3Npb24NCj4gPiAJICBhdHRhY2hlZA0K
PiA+IAktIGVsaW1pbmF0ZXMgdGhlIFRPQ1RPVSByYWNlDQo+ID4gCS0gbWFucGFnZSBmaXhlcw0K
PiA+DQo+ID4gU2lnbmVkLW9mZi1ieTogU2lkZGhhcnRoIERvc2hpIDxzZG9zaGlAbXZpc3RhLmNv
bT4NCj4gPiBTaWduZWQtb2ZmLWJ5OiBNYXRoaWV1IER1Ym9pcy1CcmlhbmQgPG1hdGhpZXUuZHVi
b2lzLWJyaWFuZEBib290bGluLmNvbT4NCj4gPiBTaWduZWQtb2ZmLWJ5OiBSaWNoYXJkIFB1cmRp
ZSA8cmljaGFyZC5wdXJkaWVAbGludXhmb3VuZGF0aW9uLm9yZz4NCj4gPiAoY2hlcnJ5IHBpY2tl
ZCBmcm9tIGNvbW1pdCA2OThlNzJjZmVhZTMwOTUwZTM4YzAyM2JjZDVhOTEzYzFmNmMxZjkzKQ0K
PiA+IFNpZ25lZC1vZmYtYnk6IFBhcnRoIEthbnNhcmEgPHBhcnRoLmthbnNhcmFAZWluZm9jaGlw
cy5jb20+DQo+ID4gLS0tDQo+ID4gIC4uLi9zY3JlZW4ve3NjcmVlbl81LjAuMS5iYiA9PiBzY3Jl
ZW5fNS4wLjIuYmJ9ICAgICAgICAgICAgICAgICB8IDIgKy0NCj4gPiAgMSBmaWxlIGNoYW5nZWQs
IDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pDQo+ID4gIHJlbmFtZSBtZXRhL3JlY2lwZXMt
ZXh0ZW5kZWQvc2NyZWVuL3tzY3JlZW5fNS4wLjEuYmIgPT4gc2NyZWVuXzUuMC4yLmJifQ0KPiAo
OTUlKQ0KPiANCj4gQWgsIHRoaXMgY2hhbmdlbG9nIHJpbmdzIGEgYmVsbDoNCj4gaHR0cHM6Ly9s
b3JlLmtlcm5lbC5vcmcvYWxsL0RLMTdTSzY0UUhWQy4zQU1IWjZXQlpFRFZHQHNtaWxlLmZyLw0K
PiBJdCB3YXMgYWxyZWFkeSBzdWJtaXR0ZWQgYnV0IEkgaGFkIHRvIHJlamVjdCBpdCBhcyBpdCBj
b250YWlucyBmZWF0dXJlDQo+IGNoYW5nZXMgKGF0IGxlYXN0IG1hcmtlZCBhcyBzdWNoKSA6KA0K
PiANCj4gUGV0ZXIgKHlvdSBhc2tlZCBhYm91dCB1cGdyYWRpbmcgaW5zdGVhZCBvZiBiYWNrcG9y
dGluZyBDVkVzWzBdKSwgUGFydGg6DQo+IENvdWxkIHlvdSBjaGVjayB0aGUgY29kZSBiZWhpbmQg
dGhlc2UgMiBjaGFuZ2Vsb2c/IFNvbWV0aW1lcywgImZlYXR1cmUNCj4gY2hhbmdlcyIgYXJlIHJl
YWxseSBzZWN1cml0eS9idWcgZml4ZXMuLi4gSXMgdGhpcyB0aGUgY2FzZSBoZXJlPyBJZiB5ZXMs
DQo+IHRoZW4gSSB0aGluayBJIGNhbiB0YWtlIHRoZSB1cGdyYWRlLg0KDQpJdCB3YXMganVzdCBh
IHF1ZXN0aW9uIGZyb20gbXkgc2lkZS4NCklmIHRoZXJlIGFyZSBzb21lIGNoYW5nZXMgd2UgZG9u
J3Qgd2FudCwgbGV0J3MgdGFrZSB0aGUgcGF0Y2hlcyB3aGljaCBhcmUgYWxyZWFkeSBvbiB0aGUg
bWFpbGluZyBsaXN0Lg0KDQpQZXRlcg0KDQo+IA0KPiBUaGFua3MhDQo+IA0KPiBbMF06DQo+IGh0
dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC9BUzhQUjEwTUI1MDczNjIzNEM0OUM3QzNGNDk3NUND
QjNGRDVGMkBBUzhQDQo+IFIxME1CNTA3My5FVVJQUkQxMC5QUk9ELk9VVExPT0suQ09NLw0KPiAt
LQ0KPiBZb2FubiBDb25nYWwNCj4gU21pbGUgRUNTDQo=
