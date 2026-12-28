Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.5])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27077.1798448217573240506
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 00:56:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ericsson.com header.s=selector2 header.b=BCX9Dua/;
 spf=pass (domain: ericsson.com, ip: 52.101.69.5, mailfrom: daniel.turull@ericsson.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kKmXA1BVjVR9At9d4ZRF01ZkuBz0RP644Nl9A5/zJR432WQv+n6RvAanDyB8pbHo1YNACRFPs54qKpBdK2wT9ndHQs5MXFvi/c6hp69ESsVyFX5UX0RiRg+3UcDq4mNAVHXXkBafYJY1MBkX+m1DKfXiWgYUuhEb6gLg5mxifzv7ebAEQHnEAki01r4xb/Q2OrWzdVq/9xu+FM/M6dT9R1uxouj1ivHt31y7IMD+Htl26aQW6rsBeml/ApqmcM+dDNAuNNPAG0+5kZWrHtFxniLh9b+aWWtAHM7/x4ME5jfPCzTyRIfelYfry3VNH+LrjJpDc5MTsuU4BTWf+ZT5uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r5CCuBAp7IhqdDWNOFrhi1cLX6CUcoDz3ceCUe75aik=;
 b=lWkb5W6hOXVChFVinEO1tooHJq5DqowEZx3c7LQhb10GO1XF0s2b0PqLzErghvV2ORDlufD0rFzTf2umPhBKdzUo+OBDURDd61K0EOhUzlp+3dtxnRYfKTmIxNEkUWZVJ0qKJiPSQGW4C8c+Acn5QnF9t2U8kG171nCnX6dhm4N3Yi0rqVKAZtnSy+wEiUcvwZCKjBa2nbKzjb88cSLkltP4zqbmqZWjWGNJtc3FTu9Elh6rkRt9Ce1p8C6UzO6Lo/2U2p6nc+oqznk+hCx2TqBPEOjZq6/Th92sPOYkW0iAhPPH8wkBOxf+/ET+IB6SUE2HjxZZYcURxAM3eOyL6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ericsson.com; dmarc=pass action=none header.from=ericsson.com;
 dkim=pass header.d=ericsson.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ericsson.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r5CCuBAp7IhqdDWNOFrhi1cLX6CUcoDz3ceCUe75aik=;
 b=BCX9Dua/8FIKhIbusBQlohRCSSYeuNr39ulDPp0ZdjBkWEIzoTARpWZVXu2ROZS7qeZfm43/uxBvOb9VfZ9117ZwUi8NDQbZ1z/Lw5v2NDbjg/++MckgLMpcyUyrV41BQMX98AOl0J5ZSN8ljdfeGR1S8yOgMLlZibh0SeO405qzx5VIZBEB8TmdmhHq37rhzLp4uh3lgOI+ikFweFeN1Is3BKOGZxLa79SA1b2oTlf9tpJL0/pk/tmQ8iGYv+o26kWkDhq24UT+ymmvYX+c7O+6ZiMjsVUaR6vpDUX37wCidtVMLWVlogb0AuL/f2Ukqwo4g6IIuibdp0a96RwBrg==
Received: from AM7PR07MB6437.eurprd07.prod.outlook.com (2603:10a6:20b:140::11)
 by GV4PR07MB11316.eurprd07.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 08:56:53 +0000
Received: from AM7PR07MB6437.eurprd07.prod.outlook.com
 ([fe80::fb9c:237c:ec12:2db0]) by AM7PR07MB6437.eurprd07.prod.outlook.com
 ([fe80::fb9c:237c:ec12:2db0%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 08:56:53 +0000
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
Thread-Index: AQHdj0FceGvxO0rtKEaeIqGkaKIFxrdkPqwAgAARlQCABGahAIABuU0AgAAgyACAAAE9AIAApNWAgAb9NwA=
Date: Mon, 28 Dec 2026 08:56:53 +0000
Message-ID: <8af24ea993499c89562522168a713180bbc4ad80.camel@ericsson.com>
References: <20261218224423.554153-1-marek.vasut@mailbox.org>
	 <CANNYZj-=tEvdafzOZFm7HnEvNco5Sp-3EzXruXX=EB3YtOdknQ@mail.gmail.com>
	 <463ba487-9060-4040-9706-798d05d26fe8@mailbox.org>
	 <b9e8bf2072ea60c89bfb29e25a80abbba4b7f28c.camel@ericsson.com>
	 <CANNYZj8Zg6m0cAEsYuOsfM4uONiM9iHV=N_4n_nkCOir4aWtwg@mail.gmail.com>
	 <422b136a717d8e3635f4517987e892804b918c88.camel@ericsson.com>
	 <CANNYZj-pRUdtUddzt7Fjbu9ssUF15YCgEMuzLtjHV0+VAnHo5Q@mail.gmail.com>
	 <dbd2169c-b89b-46e6-a26f-77bc2ae4c67c@mailbox.org>
In-Reply-To: <dbd2169c-b89b-46e6-a26f-77bc2ae4c67c@mailbox.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ericsson.com;
x-ms-traffictypediagnostic: AM7PR07MB6437:EE_|GV4PR07MB11316:EE_
x-ms-publictraffictype: Email
client-request-id: 24c0f782-44dd-4e6d-915a-8490548c742a
request-id: 27fc7ac4-4ec3-4ddc-ccb9-08df64c0849b
x-ms-office365-filtering-correlation-id: 27fc7ac4-4ec3-4ddc-ccb9-08df64c0849b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|376014|261223233116899003|22082099003|18002099003|38070700021|10067099003|261022075727099003|261026121527099003|261009223027099003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: uLwJzgaj2cMqDJcB13Nopai3nFxcG9Lo4oT+XP4JZiPO5FleNIKuwtwapCDtxDHeSqlJiYoWmtA/CEpnAbRAnexpmDuyiAGINkLpPKENPmpAl/D1ArqUkFqs/ZAcSHUmVYGTprCw47Zj8bnlQVtJMxuHNMiUS55FADRS/f3hIX+v4bCSgSyiPeetEGjlYTiXegNkcwpOt1nkf5OWO4XETnso+2uTLrJwUA86XotDPB+vnda1rEX3W2H8Whfu7+a1dWydkewJSb22tr7aiDLAJY8dTFv3azXEBVyzod0lsblvxNhX+yGsz8YHAOJzq70abUTXkvRIbHI96HoxsA+vLj58PVbcLpCMRZYCMoj3R6/lsE0skjKqPv6XSp8BwnA3yrotvbW2Tj6ojHyxhq6zY6xfFSPXOxlV0dXBbh5A0NfKQbgpWm8oY1D50zXOyCjmayRfAOTvICHCTMn2lDY83nxjotYk9tlpcSkffcYatN+bfm53gXzixYjT1KYke45l6x0CRgfzO+sXLEx6y9MTnf71PjYKJKE4yGUvzNv7ThHAHTg2ygN5+DtPHPuwSAup9Qjg60g366zkuJSEqzY9gXpQmLHvipr/Mzar84oI60bFICRtqNxFdmekHNgSB+cFqCx4VMt+yc+KGXtGZIYcjFfSOvcy8pQgoD0ofmMUAF9ZlgkDNPE7wlYV5MrpShpUXPSqQBv/0J8we0MWrgwDzd+e5G1x9TX063DBUi/PKuA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261022075727099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?a3htVU9HekdxWCtPN00waHZVRTZ4WVpnK3dYakNYRXMxUHNnOExEMUVaOUZn?=
 =?utf-8?B?MktJSWdTTXFpSFdTdm9zMXgzQ1gwYnJMdGlaNUJoVWtCNXZONFJteE9NeWJO?=
 =?utf-8?B?TVJsdDlwMDhKSkxFMzRYTm1KMXJmaFN1Q1VJNmw1dzVJNkV3ZElEVTJTYjdN?=
 =?utf-8?B?VW9jMVZGb2hZUi9jeUJob05oWVRsS25rTFZNR3ZlcmZSd1hwS1J0M2E4OENp?=
 =?utf-8?B?OVhKcko4YTNFaHkwQzZIdTJjUHRBaGhmdmM4amhSR1IxZWhUcEw5RVViaGFl?=
 =?utf-8?B?a3hrV0JsanpEcU5zclhsb1NScVdaRWJjNUlSUzgzcTVPWi9mTHF6OFpIT3Z3?=
 =?utf-8?B?enl0R1VpMmM4dTgzaWRQVFpmV1dvUWtxRGdxcW9UeGo1SzduZEVOZ0JZWlpx?=
 =?utf-8?B?dzlseDVOQkVPSXN2Zi94RCtTYkVPSUlTTGhneEpZb1NGa1FleURYL2RwSVhF?=
 =?utf-8?B?aTVTVVJqNGYrc3BFaEg1RmpiM3U1cUdqNnlIbWFZRnlvM2V5QXRLWGNaMWVD?=
 =?utf-8?B?SGR4Ui9xaDhubDBodUFEeElxUTBRTWVvT3hrVDdOVGp3c2lTb2lGenN6akVR?=
 =?utf-8?B?elp2M2x2Ykx4Q2RDNDhMaEllKzBaUFRGNWo5TE1lMFBta0poMVpQc29yT1Nj?=
 =?utf-8?B?YnMzYW1mWXpXUmhEVFBWajFHaHdNT1Q5WTlLQ1pYOWp0VkR1QmVWZXY2TDU4?=
 =?utf-8?B?NUZQQ2dKU3ZuY2QwRVFCbDhzTlJkcURvaWcxcUtoOTAydlhjc0FNS0FyNnBq?=
 =?utf-8?B?SFpqRTZ1dFRPNUlWR3RsRDliZjRnY0hDVjZZbkZVdm1WZmJXeUN4TjAvN3hQ?=
 =?utf-8?B?aHQ2T2o2Zi9NNkdXOTZZaE9yUVdVUHc3dXAzZTBocE9XaUw4NjdSV2FkT2hv?=
 =?utf-8?B?THd2T1IxaWF0b2JrYnJRUEdkRUVOZ3RRVm1RWW0vYjJmQXJjS2VzNFNtVHhI?=
 =?utf-8?B?aHQ1c3pvZkcvNzdYQWdxT09kcWRZNVp5aGpaeWNMblJFazJtWGx3YlBmNlBS?=
 =?utf-8?B?Z1EySWVNN2xnbGcwSVU2cHpmVm5GOFd4b01kd0hzYTl3anNvYlRvRGlITWZD?=
 =?utf-8?B?QjBPL1I2bjl1TzBhUmVxSkEwTU5oSFhZV3Vkb05LdWQ0L1NkQy9ac3ZMUS9V?=
 =?utf-8?B?WDhRdGdjNHpkM2FoUTA0RkVvelBEWVl1QUdoVjhWY2Q2M2J4d2IxSUFKdlVJ?=
 =?utf-8?B?NHlYd3cxa3JxZkZIb21zWlFUaHorbnMrejM5NGdLcnVzT0IvaWRYejkrTnVo?=
 =?utf-8?B?S2pFZFZpZmJ4VExVTVFzTEpkcTVheHVCZ09pWjJjb0VBQ0U3ellnZWtpbnBO?=
 =?utf-8?B?S2JQNEtERHRKZVg5S1ZGNFpmR0wzTlRlaDdNd2dQSDhFUGZtaHVWMDNINUdp?=
 =?utf-8?B?ajQrMGRSQitTNUFSeGxJMVViczlnR3E2empDOCtTYzg1NHNUdFdqbXRMK05K?=
 =?utf-8?B?eXJ6N3padC9Cdis0TmNmSXlSeEFJQlpGL2tOZWwzSnd4SUxvT2xwT0JuaXVh?=
 =?utf-8?B?aU04a0h4NE1YWXBnN29Ea0dJSk1qVVFKbytNRTM1TTd2eU55N0RoeFFZU3hR?=
 =?utf-8?B?SEk3dldqSGpLSTFmbTAvbCtwOEJVOExvaTRlTm52R0FJbHNxTjIyRlV4ZytW?=
 =?utf-8?B?NHhRbFFqMzROLzNLVCtaUEdDQUZ1RlkvU2dzd1lmektxeHd4TmhkbFJHbzVi?=
 =?utf-8?B?WDJIZDMrZm52WnBOREhvcTh3SklsRnp0RlZZRmErS1FXSy8vZVRvWFRBSkFt?=
 =?utf-8?B?YjhvSXVRMkp5M01HakNCYS96bkJwZ3F6UnV1dDZkRlp4TVNtYUxxQ25SckJy?=
 =?utf-8?B?WW5FVjJJdmtlY3BUWHcvcC81ZDgzeWd1MnFBMURaY0lXNmxjRXAwOHIzczV0?=
 =?utf-8?B?NnUzRkxzckNTc053Q0x2WW1BQWlIMFJzWmlZc2tXb2lJS3VrejVXNTF5RVFm?=
 =?utf-8?B?Ym9YNkxRQWlCUUFnblVUOWZjWGx6NG5Lb0tlOVZrSzFtSjR6SXJ2MHQrblB0?=
 =?utf-8?B?aWZTVmd0ZDRTU2MrUlBhYlpGdHZhTFVHQ3A4blN4QzFvU1BRcnpVeHZoemIy?=
 =?utf-8?B?dTB4eUJtUHFWQUhTZ01DZEtISlFjcCtmbHVrT0ZXa283akY5M1FkdFIyb1VU?=
 =?utf-8?B?SkRUczhGWmsvaTBYUzF1M1pmVitMTUZNYlJRQjlPNnhkbEtFazRFYUVFekU0?=
 =?utf-8?B?MW1nN0dWVkRnQldaWk5SRHhobWcvbGdLR004STdpTUNuaVhvc3JheDBQQUJI?=
 =?utf-8?B?VzRlTmVKQTBOb1NWb1dTZW5oL3UvN21VUWQ4clRVc2J0QUdjWjFJeVVicHFO?=
 =?utf-8?B?WjBrMnQweGdKQXpLR3FkeXhIWUhJVmpFVkhGVGZJbndoNlI2M2JSbEJFUHhD?=
 =?utf-8?Q?JFh3v9GxS+TeqIS/hQrHfheb0KmK0ESca0NFeRxkm/ue9?=
x-ms-exchange-antispam-messagedata-1: /jKK+BKdhzco0y0s2EFQHcHN4SrbJMTi6n0=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F897941D6E1BDC4881560F8F3F2C0E03@eurprd07.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: ericsson.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7PR07MB6437.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 27fc7ac4-4ec3-4ddc-ccb9-08df64c0849b
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 08:56:53.0807
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 92e84ceb-fbfd-47ab-be52-080c6b87953f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +ZqdGk1kjfMTtLnMU/gnOailjazVRGbE2JR1C3dozRoj4ivgJqb24lp0xVRyeW3Uj1femQyTVSFFXZYPmI9Zs/tITKBvymXndne+pyB7fgk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR07MB11316
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 08:57:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253739

T24gV2VkLCAyMDI2LTEyLTIzIGF0IDIzOjEzICswMTAwLCBNYXJlayBWYXN1dCB3cm90ZToNCj4g
T24gMTIvMjMvMjYgMToyMyBQTSwgQWxleGFuZGVyIEthbmF2aW4gd3JvdGU6DQo+ID4gT24gV2Vk
LCAyMyBEZWMgMjAyNiBhdCAxMzoxOCwgRGFuaWVsIFR1cnVsbCA8ZGFuaWVsLnR1cnVsbEBlcmlj
c3Nvbi5jb20+DQo+ID4gd3JvdGU6DQo+ID4gDQo+ID4gPiBJIGFjdHVhbGx5IHRyaWVkIHRoYXQg
YXBwcm9hY2ggYW5kIGl0IHN0aWxsIGltcG9ydHMgYmIgZXZlbiBpZiB5b3UgaW1wb3J0DQo+ID4g
PiBvbmx5IGENCj4gPiA+IHZhcmlhYmxlLg0KPiA+ID4gDQo+ID4gPiBvcGVuZW1iZWRkZWQtY29y
ZS9tZXRhL2xpYiQgcHl0aG9uMyAtYyAiaW1wb3J0IFVQU1RSRUFNX1NUQVRVU19SRSBmcm9tDQo+
ID4gPiBvZS5wYXRjaCINCj4gPiA+ICAgIEZpbGUgIjxzdHJpbmc+IiwgbGluZSAxDQo+ID4gPiAg
ICAgIGltcG9ydCBVUFNUUkVBTV9TVEFUVVNfUkUgZnJvbSBvZS5wYXRjaA0KPiA+ID4gICAgICBe
Xl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl4NCj4gPiA+IFN5bnRheEVycm9y
OiBEaWQgeW91IG1lYW4gdG8gdXNlICdmcm9tIC4uLiBpbXBvcnQgLi4uJyBpbnN0ZWFkPw0KPiA+
ID4gDQo+ID4gPiANCj4gPiA+IA0KPiA+ID4gb3BlbmVtYmVkZGVkLWNvcmUvbWV0YS9saWIkIHB5
dGhvbjMgLWMgImZyb20gb2UucGF0Y2ggaW1wb3J0DQo+ID4gPiBVUFNUUkVBTV9TVEFUVVNfUkUi
DQo+ID4gPiBUcmFjZWJhY2sgKG1vc3QgcmVjZW50IGNhbGwgbGFzdCk6DQo+ID4gPiAgICBGaWxl
ICI8c3RyaW5nPiIsIGxpbmUgMSwgaW4gPG1vZHVsZT4NCj4gPiA+ICAgIEZpbGUNCj4gPiA+ICIv
aG9tZS9kYW5pZWwvZGV2L3lvY3RvLW1hc3Rlci9vcGVuZW1iZWRkZWQtY29yZS9tZXRhL2xpYi9v
ZS9wYXRjaC5weSIsDQo+ID4gPiBsaW5lIDEyLCBpbiA8bW9kdWxlPg0KPiA+ID4gICAgICBpbXBv
cnQgb2UucGF0aA0KPiA+ID4gICAgRmlsZQ0KPiA+ID4gIi9ob21lL2RhbmllbC9kZXYveW9jdG8t
bWFzdGVyL29wZW5lbWJlZGRlZC1jb3JlL21ldGEvbGliL29lL3BhdGgucHkiLA0KPiA+ID4gbGlu
ZSAxNCwgaW4gPG1vZHVsZT4NCj4gPiA+ICAgICAgaW1wb3J0IGJiLnBhcnNlDQo+ID4gPiBNb2R1
bGVOb3RGb3VuZEVycm9yOiBObyBtb2R1bGUgbmFtZWQgJ2JiJw0KPiA+ID4gDQo+ID4gDQo+ID4g
UmlnaHQsIHRoZW4gaXQgc2hvdWxkIGJlIG1vdmVkIHdoZXJlIGl0IGRvZXNuJ3QgY2F1c2UgaXNz
dWVzIGFuZCBpbXBvcnRlZA0KPiA+IHNwZWNpZmljYWxseSwgYnV0IGRvbid0IGNyZWF0ZSBuZXcg
bWljcm8tbW9kdWxlcyBwbGVhc2UuDQo+IEkgdHJpZWQgdG8gbW92ZSB0aGUgZ2V0X3Vwc3RyZWFt
X3N0YXR1cygpIGludG8gcWEucHkgLCB0aGlzIGlzIGRvbmUgaW4gVjIuDQo+IA0KPiBEYW5pZWws
IGNhbiB5b3UgcGxlYXNlIGNvbmZpcm0gdGhhdCB0aGUgc2VsZnRlc3QgaXMgbm90IGJyb2tlbj8N
Cj4gDQo+IFRoYW5rIHlvdSBmb3IgeW91ciBoZWxwICENCkhpLA0KSSBndWVzcyBpdCBpcyBub3Qg
YnJva2VuIHNpbmNlIGl0IHBhc3NlZCB0aGUgYXV0b2J1aWxkZXIgYW5kIHlvdSBmaXggZ290IG1l
cmdlZC4NCkknbGwgcmVkbyB0aGUgc3BkeCBwYXRjaCB0aGF0IEkgc3RpbGwgaGF2ZSB1bmRlciBy
ZXZpZXcgdG8gYWRhcHQgdG8gdGhlIGNoYW5nZXMuDQoNClRoYW5rcyBmb3IgcmVwb3J0aW5nIHRo
ZSBpc3N1ZSBhbmQgZml4aW5nIGl0Lg0KDQpDaGVlcnMsDQpEYW5pZWwNCg==
