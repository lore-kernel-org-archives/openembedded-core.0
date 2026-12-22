Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.30])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.70755.1797926515380030055
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 00:01:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ericsson.com header.s=selector2 header.b=eYoqvDmq;
 spf=pass (domain: ericsson.com, ip: 52.101.72.30, mailfrom: daniel.turull@ericsson.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b2DQbr3xVElhGtXBV4V52u+ZUeb0lEVWI6LBC4GJMKKjKenU3B/E/r9NrTu4CJUdYZar8si6egZJYiBqfXk+lQ5L18wtJ3u5RE6FPozpQ2uPQfkY8eSMLrmtsP4EIhQ1KgXQ2NMtuDIY9FJ2DOrjlO/Q703OfjH1UJAlfOzMs7o29/gsihIlvI4qkz2QViUglgxd5N5FR4JCdCaE6F9a1lV7ypY4VHcRg3MY9Xov9xMfsWmU6/BEY0u//2SjZGj3kbOITk4aKU5PPFo1WvBZzt+GZBWlV0h14Uuc1ugqtcwIfkNOzsOFLOxA+pIdouZR8cCIVDFYsUCBFrZS6h7iQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FUmb7jnwSgC7W9Cbtpy+9tMadQnr/kGV02iG3ciuumM=;
 b=cC7ihIMEkS33tuufaeH6u0PzwitwO2n8lXKnsEHrHxdkxNmmsc2jesB0a2CV4TKZk8iBc/mr9SAr5we2TY7Xw1F6zSqZRPuh7ZloqNlH+8HRZYhqYkx3N3R9YMspjWD/Cx5aiZwwC4mZEw0fyrRVoYMpaGrEihMV0Ketw2IyJXPfPdgNbXm/Vjl5hPdJMKIK9v2pQSJ073CFESQiEI55/H3k2HkJLGFw3kwJhj0n8Jti0fUAY+MLFzKC20YnvEaYuBrvoD25+Z3kS0JQT+VVobWTMlBBw596G/2ZKXyNyywtfIaspDnXl+YHaozQBoymsfn7is7kM/YUALJ0intF+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ericsson.com; dmarc=pass action=none header.from=ericsson.com;
 dkim=pass header.d=ericsson.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ericsson.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FUmb7jnwSgC7W9Cbtpy+9tMadQnr/kGV02iG3ciuumM=;
 b=eYoqvDmqUrtz+Hn4kvgOTzbA1JlkxQHwDar506a5DAldJfGfD3KeKkbTPRPkW9jegovQ8qXObEI+oyTW+X1LRXcWHbSodjzbsi+bBvxAXkm8YS9baEBTvLlzio/GE0itShIAzG0MgBB02O4WiP1XOEFdmK8ndeAESkiO0JpCDew+HOkXRSHCAE9F7eLm5omAWD2osvVFbu8TzJG8bCb93zkV+AhCA/rUzDuNr78cg3YhIwZkb0OF+WA7WCiNVGwyebX059WPwv7gdVaz1WjWN2THbhpnbu+hbovnD68JJkLH6Y1flykYxY9485/+nwzayiYzbYyKvQvnSXIrtqmbTA==
Received: from AM7PR07MB6437.eurprd07.prod.outlook.com (2603:10a6:20b:140::11)
 by GVXPR07MB11421.eurprd07.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 08:01:51 +0000
Received: from AM7PR07MB6437.eurprd07.prod.outlook.com
 ([fe80::fb9c:237c:ec12:2db0]) by AM7PR07MB6437.eurprd07.prod.outlook.com
 ([fe80::fb9c:237c:ec12:2db0%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:01:51 +0000
From: Daniel Turull <daniel.turull@ericsson.com>
To: "marek.vasut@mailbox.org" <marek.vasut@mailbox.org>,
	"alex.kanavin@gmail.com" <alex.kanavin@gmail.com>
CC: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>,
	"richard.purdie@linuxfoundation.org" <richard.purdie@linuxfoundation.org>,
	"mathieu.dubois-briand@bootlin.com" <mathieu.dubois-briand@bootlin.com>
Subject: Re: [OE-core] [PATCH] lib/oe/patch: Restore Upstream-Status regex
 into qa.py
Thread-Topic: [OE-core] [PATCH] lib/oe/patch: Restore Upstream-Status regex
 into qa.py
Thread-Index: AQHdj0FceGvxO0rtKEaeIqGkaKIFxrdkPqwAgAARlQCABGahAA==
Date: Tue, 22 Dec 2026 08:01:51 +0000
Message-ID: <b9e8bf2072ea60c89bfb29e25a80abbba4b7f28c.camel@ericsson.com>
References: <20261218224423.554153-1-marek.vasut@mailbox.org>
	 <CANNYZj-=tEvdafzOZFm7HnEvNco5Sp-3EzXruXX=EB3YtOdknQ@mail.gmail.com>
	 <463ba487-9060-4040-9706-798d05d26fe8@mailbox.org>
In-Reply-To: <463ba487-9060-4040-9706-798d05d26fe8@mailbox.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ericsson.com;
x-ms-traffictypediagnostic: AM7PR07MB6437:EE_|GVXPR07MB11421:EE_
x-ms-publictraffictype: Email
client-request-id: 072ea8d6-391e-4413-8974-a1fc7fea6d59
request-id: 3d30c077-d465-48f1-445d-08df6001d60b
x-ms-office365-filtering-correlation-id: 3d30c077-d465-48f1-445d-08df6001d60b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|10070799003|38070700021|22082099003|18002099003|10067099003|261009223027099003|261022113327099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info: d/Wk1zBuLKYY3ZiDS1/PuzxlXKdkMYUEfScf1p/PRZ1DshuBW2arhmZcbneaoB+Rh+x4ey8yFE9fQP7UVV/JIVJB85s7Pa+33TiYZq1GmmH1TZjL3kt4AA3WX7zfnaioDZ2ca2dGewvCe1W4Z6+jMuhBwK6k3gqDdEI4v5jr4sfE0w950RwydUz8sREMHIh+d+ggL9sso3UoxgOfZdQIsGHQqevUgLMOXoXx4na4XJmF4sizeseRx14/N6j5RfDdL3zDwJe/OPdBlC1kq8Pc2ONv9k7J70ASYz4Yt871Axk/c35VlYoMaNfFOMZGbw84X8cw78JdZ+UmEl/HkHFp5EK2s2FnyFls1WlE9sCbrW/QCS3RbgIiIzPgIYnot2+R75OgwXin4tPuOWYZLO8z7oFtn9zJRNgTTiE9GRVfDaduQ5s7pZ6lz1lhXDwS/yUlLh9QuglrqDM1FqbGxRpgoqu1lTLIlpu8XNQCsrR70GK/9akB6WAblw022PmM99J3mhxJ9O8dUBYBFxwqTb7+fSV0fPM0QzNv0KTBTgajpfHMADk09mSTr5esQhqW7v3oghBIot3A/rzm/MPHwOCOoep/pGyKZNV5uX6IbGmP1FQHMPP02b2MIr521oWh+hvSO0AinQua/yWih9p/uXNxyXll2q2knUsHrMWllsBEP0f5VjBP2ARJmf6bn4oEUtjEGreOLSuMRxVUl8dSrR8OgZeVN1yYMpc0Sn4oDDe8/Xo=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(10070799003)(38070700021)(22082099003)(18002099003)(10067099003)(261009223027099003)(261022113327099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Ti9RM2xzd09PdGpyVFZNZTdmam80eE05RFVoK1J4ck5CODhtUHZBTVpzL21X?=
 =?utf-8?B?VGdjcUEwN0YrZmVoV0x1M2U3SlJsYloza2lRR2Q1UFk1bW04cC8rdzJtNVlP?=
 =?utf-8?B?cHF3dFNDOXlVVGVWYmNSOWRmNnRvK1hmdlEyK1VVWGcyUDhNVFFpY3FQUDRD?=
 =?utf-8?B?S3N0M1Q3ckhYcXc1b2hIcEVTS0NzenFDZTRUYVVvYzlaS204Nnd6ZFhiRnZM?=
 =?utf-8?B?WlJXTHdxbVFLMVRDNXBhN3dlM3RPdk56c3Q0eDdTM1MzMEpNS0NyL2hnRkZm?=
 =?utf-8?B?c1JxRzdGdWNwc1RlcjcySmRYRzRmQVZQSk5XUVFhZUZZUDJXbWM0Qm5Yc3ow?=
 =?utf-8?B?aWRCeVIrSExia29zaFNTR1lhYVNLYXpOc3BmSW0xODN3bXI4SFNCa2EraXBy?=
 =?utf-8?B?UU9vWVdOQy9CNjkxdHYzdUV4TVh2M1BndUtGQUhjb2txOXpWWldJZkV6WklX?=
 =?utf-8?B?ZmFYSFVSQ0VWUFRVb3FNcEJvdnJmYlZXMU9FOGYyVjFHK0NjcmhraUxURE5n?=
 =?utf-8?B?S3hWWGFtcXp5R2ZlWjV2ZVM0ZklmWitQR3Y1MzVsWTBEQUd4dEo1YUg3dFZa?=
 =?utf-8?B?NDR5U05WZVc1ZEx5NThGcS9zUW9IdVpMWnd5TXl4SE5iMFNjU2RIRGZxUDNJ?=
 =?utf-8?B?cHpTMzRtdnF1dmFLQWZ0em1TSzFjZ0FRUGpBeC92T1ZRRUhXanByOXhJR0Zo?=
 =?utf-8?B?T1FaUG43NlQyWGxqQm5CRVFBZ1RNYkFaUC9iUmRKc1hjUjlZUTFZazZHVDBo?=
 =?utf-8?B?RmtvekNmOTFCaVZBekYxcW5DTktwMWhXM2V0Z3c5dEpybXF1VkZwWTZ1WFNi?=
 =?utf-8?B?eXdubG9nTVlMQzJnekE4a0xrQzNzNklxeDU2dS9aSjFsQ2dscngzcFdTcC9j?=
 =?utf-8?B?VUErZGUvMjd2YVJxWGJ1dFlzRmZsd1Rnc2hlL3k4MUcwc2htL1NUR280LytM?=
 =?utf-8?B?Wkw1K2t4Vkl3YTNab2xyOG0wRngzdEtlWTFKekVvSFFrcHFUa0dMWHdXbnpC?=
 =?utf-8?B?dlhGeTE0cVBzakhmeHZoYzJnVWpQbTZrUDV1L1REQTJPVEVDNllMdUk1Y1Jp?=
 =?utf-8?B?dkxxSGZSUk11NUh3bVd1U2NJbllzdmlGeUtHZU9yaExjR3B2RlJDcHVjSVUw?=
 =?utf-8?B?WExGVDFYVE5XaXpHbUJhdm94Z3lkRVlWajVTWUZHUXhvU1p6L0x4Qlc5Vi91?=
 =?utf-8?B?TW9TTFIrQ0VWSXIzZFNUcFZGcDFxeHdBNk9TNTc2aXM1bU5uTmR1NnNXVEdh?=
 =?utf-8?B?cjFtK3l1eEZ1TXk2SlBUR1ovMU5Gam1raXFPYUxWbUlzR0NNV0xNVGhUQkZz?=
 =?utf-8?B?YU9pUXB0dVpYVVFCNU84SXhCN0ZMTzBoOC9lWjhKYzNnR1VSdUFtRjErMVhC?=
 =?utf-8?B?aTFJZnpSNVZpM2d3MDZBZEZTdTd4cmRlZFJpLzd6eG1sMUNpei82RVNkbG53?=
 =?utf-8?B?SGNVUVFRMjU5bnFJWmNVSWpqZm90NzhKMEVNeUhsN3JSbTI1Y053eG92ZWRH?=
 =?utf-8?B?RzlNTTBHSW44NmlyZUQwdWZDc0VzZkFvei9XL25iTGx6Tkd6L0pQa0lOa2di?=
 =?utf-8?B?bSs4OGVjVmZlcDBCVUtSdlVIeU9UL1pya2tPRGVSTW5YSUVXMXJTNUordVNE?=
 =?utf-8?B?eFJGaTZhMGJDZGxhamp5MERaeGxVQ1lzak5jSDg3QWtiM0YxWmkvZ3o1NzlP?=
 =?utf-8?B?Q3VWVzhXMHdHaVRyNjR0V2U3eHJuN2JmblkxMjJLQm1xbHlHa1M4YlBLMzQ2?=
 =?utf-8?B?WThDV3VxWXZVNUtFblFScVpCdXFCR3VVK2JKQVJSN01SdFFicVdScmI0MkNR?=
 =?utf-8?B?MlpueHN3TWZPVkhaeWhzSG5LVlM1Uzg2WVlDY2haeWZwelRQUVdtbWYweHJm?=
 =?utf-8?B?bkk3dnN5QTVRYUh5MGdTTVFBbVNoOTNvUEVhUGZzbFRFYm4wS1lyVnc2TjRs?=
 =?utf-8?B?UXQyWXhMKzhsNFhRMlZiOFFQR3d3MCtUbW44N25zUDJMbHZNdVNXbEl6RDFX?=
 =?utf-8?B?d1pnOGtjc0NIa3EwSGc3c2F3WGkvaXkrQnRBcGJ3TTJleitlTjJXL1plQTdZ?=
 =?utf-8?B?RitDQlk1ZUc1SU5yZXY0MmRvYyt4U1V1VUpxT0tKNnlXSkx0TDlneDFkSlVk?=
 =?utf-8?B?SjV6bXZjYXR2S0RLdWh2K3ozNFVvYXdKSnJFSjlKeUJjTmlqT09SbW1EWXVj?=
 =?utf-8?B?dXY5RmtYQUFNL2ZXeURSKzdlbEFlMGU1dDdLdEw4K2x3UG8wa1V3ZEcyRDc5?=
 =?utf-8?B?QTVKZjljcUhWLy9TZ21rWXNsSk5HTlpBQnpSck45V0dBR29rampUald2UjR6?=
 =?utf-8?B?MWhaTVZ4K2IyV3g5Q1NFT056SlJrZnF6eVdCTG5FcDBSYTFDb0xqdTRVMEY4?=
 =?utf-8?Q?wBIWpFXQYXDCjEwQnjvU8R+82nXb/iizsyAX3mywA4dAG?=
x-ms-exchange-antispam-messagedata-1: tQFhFonWIBT2ES9kXaZgskoO+Ekr+e3VNN0=
Content-Type: text/plain; charset="utf-8"
Content-ID: <11E540C0D8E40648920E08F85E022B8E@eurprd07.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: ericsson.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7PR07MB6437.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d30c077-d465-48f1-445d-08df6001d60b
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 08:01:51.1641
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 92e84ceb-fbfd-47ab-be52-080c6b87953f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dBifa2Vp/7LQlODBLU8KSahTYtVgTyd1Fyu+w6X6YJqZAM5mQs0A+PaBVT3ELXtSmPQiRXPWtZrTQ01+ck4ct4Gn//6LTBm1GwX5lvbs08o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR07MB11421
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 08:02:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253551

T24gU2F0LCAyMDI2LTEyLTE5IGF0IDEzOjQ5ICswMTAwLCBNYXJlayBWYXN1dCB3cm90ZToNCj4g
W1lvdSBkb24ndCBvZnRlbiBnZXQgZW1haWwgZnJvbSBtYXJlay52YXN1dEBtYWlsYm94Lm9yZy4g
TGVhcm4gd2h5IHRoaXMgaXMgaW1wb3J0YW50IGF0IGh0dHBzOi8vYWthLm1zL0xlYXJuQWJvdXRT
ZW5kZXJJZGVudGlmaWNhdGlvbiBdDQo+IA0KPiBPbiAxMi8xOS8yNiAxMjo0NiBQTSwgQWxleGFu
ZGVyIEthbmF2aW4gd3JvdGU6DQo+ID4gT24gRnJpLCAxOCBEZWMgMjAyNiBhdCAyMzo0NCwgTWFy
ZWsgVmFzdXQgdmlhIG9wZW5lbWJlZGRlZC1jb3JlDQo+ID4gPG1hcmVrLnZhc3V0PW1haWxib3gu
b3JnQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+IHdyb3RlOg0KPiA+IA0KPiA+ID4gICBkZWYgY2hl
Y2tfdXBzdHJlYW1fc3RhdHVzKGZ1bGxwYXRoKToNCj4gPiA+ICAgICAgIGltcG9ydCByZQ0KPiA+
ID4gLSAgICBpbXBvcnQgb2UucGF0Y2gNCj4gPiA+ICAgICAgIGtpbmRhX3N0YXR1c19yZSA9IHJl
LmNvbXBpbGUociJeLip1cHN0cmVhbS4qc3RhdHVzLiokIiwgcmUuSUdOT1JFQ0FTRQ0KPiA+ID4g
PiByZS5NVUxUSUxJTkUpDQo+ID4gPiAtICAgIHN0cmljdF9zdGF0dXNfcmUgPSBvZS5wYXRjaC5V
UFNUUkVBTV9TVEFUVVNfUkUNCj4gPiA+ICsgICAgc3RyaWN0X3N0YXR1c19yZSA9IHJlLmNvbXBp
bGUociJeVXBzdHJlYW0tU3RhdHVzOg0KPiA+ID4gKFBlbmRpbmd8U3VibWl0dGVkfERlbmllZHxJ
bmFwcHJvcHJpYXRlfEJhY2twb3J0fEluYWN0aXZlLVVwc3RyZWFtKSgNCj4gPiA+IC4rKT8kIiwg
cmUuTVVMVElMSU5FKQ0KPiA+ID4gDQo+ID4gDQo+ID4gVGhpcyBkdXBsaWNhdGVzIHRoZSByZWdl
eCBleHByZXNzaW9uIGluIHR3byBkaWZmZXJlbnQgcGxhY2VzLiBDYW4gaXQgYmUNCj4gPiByYXRo
ZXIgbW92ZWQgc29tZXdoZXJlIHNvIGl0IHJlbWFpbnMgYXMgYSBzaW5nbGUsIGNvbW1vbiBkZWZp
bml0aW9uPw0KPiBJIGNhbiBpbnRyb2R1Y2UgYSBzZXBhcmF0ZSBzb21ldGhpbmcucHkgLCBvciBo
YXZlIHBhdGNoLnB5IGltcG9ydCBxYS5weQ0KPiAoaXMgdGhhdCBhbiBvcHRpb24/KSA/DQoNCkhp
IE1hcmVrLA0KICANClRoYW5rcyBmb3IgdGhlIGZpeC4gVGhlIGJyZWFrYWdlIGlzIGZyb20gbXkg
Y29tbWl0LCBhbmQgSQ0Kb25seSB0ZXN0ZWQgaXQgaW5zaWRlIGJpdGJha2UsIG5vdCBwYXRjaHJl
dmlldy5weSBzdGFuZGFsb25lLg0KICANCkJvdGggb2YgeW91ciBvcHRpb25zIHdvcmsgYW5kIG5l
aXRoZXIgY3JlYXRlcyBhIGNpcmN1bGFyIGltcG9ydDoNCiAgDQogIDEuIERlZmluZSBVUFNUUkVB
TV9TVEFUVVNfUkUgaW4gcWEucHkgYW5kIGhhdmUgcGF0Y2gucHkgdXNlDQogICAgIG9lLnFhLlVQ
U1RSRUFNX1NUQVRVU19SRS4gSXQncyB0aGUgc21hbGxlciBjaGFuZ2UsIGJ1dCBxYS5weSBpcyBh
DQogICAgIHNsaWdodGx5IG9kZCBob21lIGZvciBhIHBhdGNoLXJlbGF0ZWQgcmVnZXguDQogIDIu
IFB1dCBpdCBpbiBhIHNtYWxsIG5ldyBtb2R1bGUgdGhhdCBib3RoIHFhLnB5IGFuZCBwYXRjaC5w
eSBpbXBvcnQuDQogICAgIENsZWFuZXIgcGxhY2VtZW50LCBhdCB0aGUgY29zdCBvZiBhbiBleHRy
YSBmaWxlLg0KICANCkkgZG9uJ3QgaGF2ZSBhIHN0cm9uZyBwcmVmZXJlbmNlLiBSaWNoYXJkLCBB
bGV4YW5kZXIsIHdoaWNoIG9uZSB3b3VsZCB5b3UgcmF0aGVyDQpoYXZlPyBNYXJlaywgY291bGQg
eW91IHNlbmQgYSB2MiB3aXRoIHRoYXQgb25lPw0KICANClRoYW5rcywNCkRhbmllbA0K
