Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.45790.1797838773568631511
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 23:39:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ericsson.com header.s=selector2 header.b=cIZjUaif;
 spf=pass (domain: ericsson.com, ip: 52.101.72.48, mailfrom: daniel.turull@ericsson.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JJR4EVRHVmahnzgnQ78FcVB1ENk5zlWacftCOC071VjI3qDdEIzGQbIFUbInjf1SjSBffPjQfs+CZs0zK6CPkB6zrXWvPQoqJ9YZM2YvEYCZgA9hiaDDbZ04elNfdVQmTv+MuJwWI+gWwp5u4WdVNeigCuezgZPQm3IOgrwEKoTkemeQGoz7zwD4RaNYNxt/AcY83kp8Oj1wfXonvpY85LqLdzGh2bYZ17rnvXnCi4t1A2iDX+gQ9GRGI3xZYuWhIElWPHuu/rsrTIdX20u+JH67BpCRfFKiNcPXAKMyg2Nb6XN1k1CFLqDMNhab0IyatR9gNZE5yc97YrXUD8h9aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1c7X6Kv826KqKRcseACEDZX8NPdK1Fy/AKds6cfbmm4=;
 b=TxSGTOe+PzK5sKCADyA0RqORUYtROWwqNbeUIQ2BZVUatj30KjAbqIz9N80d7jM8ZIHj8resvlX8cNXePvvxj90Oi7GwooYOJ+3qLi4sWOucBTBcvBUXblU1rd8RUHjO/DaqOMJMdbeRQ8IuFFrQp1NJigyA6WmXTRZEtAtJ05jZt3QNocMQCheFFKUOYARdEWegz1QbIRtAUPh3OyuIB96KiyZNng9k5oSekimNpvgS/QM5miuQFNG9SBc57yOqDQkce2zXgksGLnSDaYubh/k1H2xxcQ1W8TaBX6KC8zbwslExXnDKMljZ/OdcOOpGf6/x2WxiD+lZizTOh2tSGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ericsson.com; dmarc=pass action=none header.from=ericsson.com;
 dkim=pass header.d=ericsson.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ericsson.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1c7X6Kv826KqKRcseACEDZX8NPdK1Fy/AKds6cfbmm4=;
 b=cIZjUaifebykT7Ftc2YobpJ8TfQBbIyzXUKMMdnJQ8jlWD2LrsGaizBPmr1qORC0/5Eb/GD9+jj3Hm4udM12VebQQ31Rr8xH2E5hJvEb4AGQR77Px/NB+LRDC6o7Ox4FOlbrPC1Ek6ayTICjtOFb1UnWcEOeLXHksah4+4appAgXAz802CQo5ZIINZQ6Wc1A9XdxvwlfHjDw+wrhD8KdmRNcsGVPbdE0z/vdGqE9XhZ/4QWJ2E5z7WVNRDyHX0jAohU5EpuIqcI6UMRcbQisUkDaMPCqjOvFyb62qe1WIL9IJJSLfZkTyGeYnbtUn4Aas9UKollNLFSwuWZtdd4QAQ==
Received: from AM7PR07MB6437.eurprd07.prod.outlook.com (2603:10a6:20b:140::11)
 by AS1PR07MB8544.eurprd07.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 07:39:30 +0000
Received: from AM7PR07MB6437.eurprd07.prod.outlook.com
 ([fe80::fb9c:237c:ec12:2db0]) by AM7PR07MB6437.eurprd07.prod.outlook.com
 ([fe80::fb9c:237c:ec12:2db0%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 07:39:30 +0000
From: Daniel Turull <daniel.turull@ericsson.com>
To: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>, "yoann.congal@smile.fr"
	<yoann.congal@smile.fr>
Subject: Re: [OE-core] [blacksail][PATCH 0/8] busybox: fix 8 CVEs
Thread-Topic: [OE-core] [blacksail][PATCH 0/8] busybox: fix 8 CVEs
Thread-Index: AQHdiLDMUfMxEzozZkSABVwyQ/99bLdk810AgAI4E4A=
Date: Mon, 21 Dec 2026 07:39:29 +0000
Message-ID: <0a1bf4ee9cb79edae1746a9288829f0858e27783.camel@ericsson.com>
References: <20261210-busybox-cves-v1-0-ad6613d300d8@ericsson.com>
	 <DNP1EU08KX7P.1U5TTQRAG8SG@smile.fr>
In-Reply-To: <DNP1EU08KX7P.1U5TTQRAG8SG@smile.fr>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ericsson.com;
x-ms-traffictypediagnostic: AM7PR07MB6437:EE_|AS1PR07MB8544:EE_
x-ms-publictraffictype: Email
client-request-id: f2ef650b-8bfb-44cd-8451-5c63852bda6a
request-id: 17ebeeb7-89e7-43c9-4215-08df5f358c34
x-ms-office365-filtering-correlation-id: 17ebeeb7-89e7-43c9-4215-08df5f358c34
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|10070799003|366016|261021121427099003|261009223027099003|10067099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|261026121527099003|261102123227099003|5023799004|11063799006|4143699003|56012099006|38070700021|22082099003|18002099003;
x-microsoft-antispam-message-info: h0SyrrnKH0U4zRTYklzUp7Uj74lSwMYDqPJ3N8ef3ZUEq6jJ1cfiXtXGLOZ5r0GD9H/BaYGYbcYqcswJoxVhqWNcWBaJMxSqTkZb5oAyKpLlagR37P/lZDoRiM/WMo6Zy1AkQdvWJj9P6hVpePcpuwGbFyfBqke/EASTWmvs2e/Yhq0CTdxvSeGU2W0th0GoNMTMBChVDd4eqHVsUK5xI8CGoc8Z//Ipy4DA1gaU74XImoXMjm791CtPe54ONcY9BbVu2KSBQxJLVRfMDeYa0ixLMyzo0tBXgJLqSE6wlvHlez5iXdc8itZ0mle8mVANxI++vO5HpxOPln2oI1wQ6Z3RQxWDqcS2tzXEhYdeS+MlQXeHmZQD6PWmqA1MaJqrz5xStkOuygI5xg6GBhp4nVjGSH12nmQQ2wOOJz19topqonVKknKxesl/UUmgpubj2I9Frf3CntJI1wgqLJ0OJYw5Hi84bSZADjsAzgWNlCyR1XBkACy0Vo3AgSeOWDdZEN/7rNGXLDi/cwTiJpF/3rSVpjVTTU2p5Si26zqRp7UH+s5/rBzwhOP1xhu3GodQp+3r12dj45cbqNP7pG1irX6JKOH+63vAnHWt3pDbP6pzt1qkb2Pp7Sz17GZ+l43EdWvJJvhay//Jrt7w79LvoLbr+Wo0UUerEDZtcLn0NkqhvTje7Gm6Cq28EY5uWXW7REBa2yGqUNsGEybL4FIfK0PlLhuGxg5g16abNNAigEQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(10070799003)(366016)(261021121427099003)(261009223027099003)(10067099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026121527099003)(261102123227099003)(5023799004)(11063799006)(4143699003)(56012099006)(38070700021)(22082099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UFJSUEwxVURKK0JKa0R1ZkRjV0RLMlBWRzh2MFUyTWNRUFVhcDdHdjdraTRD?=
 =?utf-8?B?VkpWbnV3czJTdVVqdXhCK0pHeUcyS3pQSGtUY0dGSHhadTBOL29FVXQwZHNQ?=
 =?utf-8?B?WXUvMnU2NlZqYzBvVngwRFkyeFJhSzdsa2tEZnJWdlllVHJVUWlDenhrZWt0?=
 =?utf-8?B?VXZBK2FFNjF3K21XVWNwbHBINzdaQnJSZjlUcXdwMld6YTJUem5SdVg2TWQ4?=
 =?utf-8?B?ZzdzSzI0cTIyRWI1clBqSGdoQnZpblFWdWRPa25jSUZ4RGJaU3pmUVo3V0x3?=
 =?utf-8?B?QkhTTHR2amwvTURNaVlFR2pMTktieDc0T1Y2MnlWMktXQVp6OUNvYmNFc0R1?=
 =?utf-8?B?TjNwbXlCZTNxcWxicFRicWhub2hHRTBZb2dKdEtVZDF3SHE4NjJwTUUrTTJV?=
 =?utf-8?B?TnlBY3p2VjFIRmh0dE1LRXdlRGpUeklJVU9idlJndVdSR1p3cUJPUzJNcXMy?=
 =?utf-8?B?dW9WZVRxYVhtUEpQbktMNGlTaUF0WWt0OVRCSWVuZExnOC8xYVhrVDZNK3FS?=
 =?utf-8?B?K3VPcTAyT1ZtdDZiamY2MG5KNnhDUDNwZnRFVmpURnV2Sm5hMlNNOVZJeGVy?=
 =?utf-8?B?aEgwdXRlWkdlb1B2Zll2Nk1QN2c1ZmV4WlFEbFd0dFE2TlFtRFdwVm1PUzhh?=
 =?utf-8?B?dzRoWUM0K21vNDR6bzNzclFpS0RrL1dPQklIOCt1R2RIYXdCTDhpMWlxcE1K?=
 =?utf-8?B?Q21LK2xKeERKY2U2SUJ1clVwSVlFYUJkdVZTR0Q2cldGbjh0cTdSaVA3dWp0?=
 =?utf-8?B?YWZHQ3BaMEszTUZ5UEFxVHlPelQ5MVI3RHdXcllxUjRLZm40ZU9ZczUySjh2?=
 =?utf-8?B?TFpRQ3FObVdTYjBxWlRpczNIYVE3UFQ5eG5GZ2FqaE5EY2o5OGpEVFArRXNF?=
 =?utf-8?B?UkE3eEFsSUE2S0xtZHR3QXNzUFhFbkN2RGVkTVZNRmRodlJmcGg5ZnZIS283?=
 =?utf-8?B?dG9KbUJuT3FmY0pWcWppMk53RkpTbVVDSkxHRjhBYzcwazJ5dXRWMDFSeUQ1?=
 =?utf-8?B?aHFDUHBHS3VLQlpTeEFKS0g3NzhLOTRCWEtOTTdxM2FnbE80WGtSSTFyaWt4?=
 =?utf-8?B?cmtiK21YNnQ1V2FlWS9EM0JWb3RtaisweFVnekI0R25mOUNESWM4Q1NGazVq?=
 =?utf-8?B?Y0w1bkNEMzFzaDZXcUN0RS9rTjlneGxPYTIvenQ0eThzQzA5VFRmU3c4Uk1D?=
 =?utf-8?B?Qy9URmJOcXFQQ3dpUkMweDl0RnJUclJZNzBOeW9TVUZNcW51bWFxRDl4Sm5W?=
 =?utf-8?B?NDQ3Z1J4ZWJudFl6ai9CN2JYSjZyNDNtdnp2RVdCUSs1VXIzS29VQjkvblNM?=
 =?utf-8?B?c2RHVkw4UmdPa2FCVTNYVGFrS2g5N2JhNmF5VHJYZ3ZsTHY4WUZJd1FQa20w?=
 =?utf-8?B?bUxVTys3Z2gwOGFhQXVtNjFEZE9FVEtKU0UzTENIdkROQ01EaGw2Rm9mK3Zw?=
 =?utf-8?B?VkJ3dmlCbnV3cDBhZWw5MXZMeXo0WnZVYVpnL0dMNmlPWlE2bFVqKy9YUk9n?=
 =?utf-8?B?eXZYcDkzNXV4amczQmVhWGx2RkhKODBSUEdNcFJmUnR3aVVwN21KZ0ZXWTBs?=
 =?utf-8?B?Y2UvdlBQVzVLcGlVdzVoSHUrVEQ3NGxVUlJLdnN2YzZjWkxDeVhlWjZBaUZz?=
 =?utf-8?B?MVprcFFaZnhKSTB3eGRleHA2NG92S1J4ZXNxUlVOM1RQdlVqazZKb2JZNUxY?=
 =?utf-8?B?ZUEzblF0VnRVdy9GNlNlZXdsS1NhcXFtWHdQVEFnV3g2SlZWTm5HeFJzRDBr?=
 =?utf-8?B?UHM2WTMyb25NSUdXLzQ3Y3k3WlpIdHM2NyszS2lQaXJKSXVqdGdLeDlyN042?=
 =?utf-8?B?OTZ0bFAzUkduSnRUazVKRzB0ZzBvTE9iaWR2d1lMZnBaUm84RWtQMnRHNFc4?=
 =?utf-8?B?MWQxcWtPZmpGeGtHYzErdWpIK0dmOVdsRXpTRlFKQXlYcnNxdzI0cFk0bGc5?=
 =?utf-8?B?K0Y3S252dlpqMWc4Y3NnTCs4dEMweGRadXg5aE1zdWZUT204R1V4L2lCcXpt?=
 =?utf-8?B?QkpwRUtDMEhrcittbFZYbnFYbGVObCsrUDdJMjdJY3gyOVI4cThIc0Y1R0pT?=
 =?utf-8?B?WURCNkNwakFpV3lVYWlhMUVZaDFydE1GQUxKWnFsQUVpV2FEaGl4TzYyQkEv?=
 =?utf-8?B?bExDcDN5NVE0dkdNNmpvYVIwNDlvV2JOZDlLMFFQSm13cUtSSzdCb2RXVzd3?=
 =?utf-8?B?ek5Za3YrZ25jVmJZNEx6VTlzbzNYSW5EZzBxQlBHZFZIcTJwNStBYytHWHNi?=
 =?utf-8?B?MEN5NzRyZytUcTd5WGlGQlRnbjJHMXp2VVRJTGpRV0duZlFlL2krbUZYamov?=
 =?utf-8?B?VjdWNnNyZG90QW9paVhyMzFwUUtvV0oyVlNUSHVjVFlqaUQ4R2plSHVjbjlt?=
 =?utf-8?Q?rHgM3zd8gYHbkfzI/0P40nrBvMZqFdk72Va9J9VYlacjh?=
x-ms-exchange-antispam-messagedata-1: tRD6O8OmKstvVxfb2wCRltrHleARAfqG+4E=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2C98471BCBC2F6478888B0B5D7A29AC3@eurprd07.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: ericsson.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7PR07MB6437.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 17ebeeb7-89e7-43c9-4215-08df5f358c34
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 07:39:29.9582
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 92e84ceb-fbfd-47ab-be52-080c6b87953f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rwAL5EKC0YMtvXpXwQlF47q/bDa6cqxrCRHet/1zBdsLPuPgY1xqYKPfoOuepdGMQHocRDStL7y3CK+sd5sXluzAesOCnkySUmcaU/YnLyI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR07MB8544
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 07:39:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253446

T24gU2F0LCAyMDI2LTEyLTE5IGF0IDIyOjQ2ICswMTAwLCBZb2FubiBDb25nYWwgd3JvdGU6DQo+
IE9uIFRodSBEZWMgMTAsIDIwMjYgYXQgMzoxNCBQTSBDRVQsIERhbmllbCBUdXJ1bGwgdmlhIG9w
ZW5lbWJlZGRlZC1jb3JlIHdyb3RlOg0KPiA+IEJhY2twb3J0IENWRSBmaXhlcyBmb3IgYnVzeWJv
eCB0byBibGFja3NhaWw6DQo+ID4gDQo+ID4gICBidXN5Ym94OiBmaXggQ1ZFLTIwMjYtODg4MzAN
Cj4gPiAgIGJ1c3lib3g6IGZpeCBDVkUtMjAyNi04ODgzMg0KPiA+ICAgYnVzeWJveDogZml4IENW
RS0yMDI2LTg4ODM5DQo+ID4gICBidXN5Ym94OiBmaXggQ1ZFLTIwMjYtMTA4MTE5DQo+ID4gICBi
dXN5Ym94OiBmaXggQ1ZFLTIwMjYtODg4MzENCj4gPiAgIGJ1c3lib3g6IGZpeCBDVkUtMjAyNi04
ODg0MA0KPiA+ICAgYnVzeWJveDogZml4IENWRS0yMDI2LTEyNDc0Mg0KPiA+ICAgYnVzeWJveDog
Zml4IENWRS0yMDI2LTg4ODM0DQo+ID4gDQo+ID4gSW5mb3JtYXRpb24gb24gd2hlcmUgdGhlIGZp
eCB3YXMgZG9uZSBpbiBjb21taW5nIGZyb20gQmxhY2tkdWNrDQo+IA0KPiBIZWxsbywNCj4gDQo+
IEkgdGhpbmsgYSBmZXcgb2YgdGhlc2UgYWxzbyBpbXBhY3QgbWFzdGVyLiBQbGVhc2Ugc2VuZCB0
aGVtIHRvIHRoZXJlIHNvDQo+IEkgY2FuIHJldmlldyB0aGVtIG9uIHN0YWJsZXMuDQoNClN1cmUu
IEknbGwgc2VuZCBpdCB0byBtYXN0ZXIgZmlyc3Qgb25jZSBJIGhhdmUgdGhlIGNvcnJlY3QgbWV0
YWRhdGEgb24gdGhlbS4NCj4gDQo+IEFsc28sIEkga2luZCBvZiBuZWVkIHRvIGNoZWNrIHRoYXQg
dGhlIHN1Ym1pdHRlZCBwYXRjaCBpcyB0aGUgcmlnaHQgb25lDQo+IGZvciB0aGUgQ1ZFIGFuZCAi
QmxhY2tkdWNrIiBpcyBub3QgcHVibGljIGRhdGEuIEFueSBwdWJsaWMgJiB0cnVzdGVkDQo+IHNv
dXJjZSBpbmZvIGZvciB0aGUgcGF0Y2g8LT5DVkUgbGluaz8gKFlvdSBjb3VsZCBnZXQgTlZEIHRv
IHVwZGF0ZSB0aGVpcg0KPiBkYXRhIHdpdGggdGhlIHBhdGNoIGxpbmspDQo+IA0KDQpJJ2xsIGxv
b2sgaW50byBpdC4NCg0KRGFuaWVsDQoNCj4gUmVnYXJkcywNCj4gDQo+ID4gDQo+ID4gLS0tDQo+
ID4gRGFuaWVsIFR1cnVsbCAoOCk6DQo+ID4gICAgICAgYnVzeWJveDogZml4IENWRS0yMDI2LTg4
ODMwDQo+ID4gICAgICAgYnVzeWJveDogZml4IENWRS0yMDI2LTg4ODMyDQo+ID4gICAgICAgYnVz
eWJveDogZml4IENWRS0yMDI2LTg4ODM5DQo+ID4gICAgICAgYnVzeWJveDogZml4IENWRS0yMDI2
LTEwODExOQ0KPiA+ICAgICAgIGJ1c3lib3g6IGZpeCBDVkUtMjAyNi04ODgzMQ0KPiA+ICAgICAg
IGJ1c3lib3g6IGZpeCBDVkUtMjAyNi04ODg0MA0KPiA+ICAgICAgIGJ1c3lib3g6IGZpeCBDVkUt
MjAyNi0xMjQ3NDINCj4gPiAgICAgICBidXN5Ym94OiBmaXggQ1ZFLTIwMjYtODg4MzQNCj4gPiAN
Cj4gPiAgLi4uL2J1c3lib3gvYnVzeWJveC9DVkUtMjAyNi0xMDgxMTkucGF0Y2ggICAgICAgICAg
fCAxNzEgKysrKysrKysrKysrKysrKysrKysNCj4gPiAgLi4uL2J1c3lib3gvYnVzeWJveC9DVkUt
MjAyNi0xMjQ3NDIucGF0Y2ggICAgICAgICAgfCAxNzIgKysrKysrKysrKysrKysrKysrKysrDQo+
ID4gIC4uLi9idXN5Ym94L2J1c3lib3gvQ1ZFLTIwMjYtODg4MzAucGF0Y2ggICAgICAgICAgIHwg
IDU5ICsrKysrKysNCj4gPiAgLi4uL2J1c3lib3gvYnVzeWJveC9DVkUtMjAyNi04ODgzMS5wYXRj
aCAgICAgICAgICAgfCAxMzggKysrKysrKysrKysrKysrKysNCj4gPiAgLi4uL2J1c3lib3gvYnVz
eWJveC9DVkUtMjAyNi04ODgzMi5wYXRjaCAgICAgICAgICAgfCAgNTIgKysrKysrKw0KPiA+ICAu
Li4vYnVzeWJveC9idXN5Ym94L0NWRS0yMDI2LTg4ODM0LnBhdGNoICAgICAgICAgICB8ICA1NiAr
KysrKysrDQo+ID4gIC4uLi9idXN5Ym94L2J1c3lib3gvQ1ZFLTIwMjYtODg4MzkucGF0Y2ggICAg
ICAgICAgIHwgIDM0ICsrKysNCj4gPiAgLi4uL2J1c3lib3gvYnVzeWJveC9DVkUtMjAyNi04ODg0
MC5wYXRjaCAgICAgICAgICAgfCAgMzkgKysrKysNCj4gPiAgbWV0YS9yZWNpcGVzLWNvcmUvYnVz
eWJveC9idXN5Ym94XzEuMzguMC5iYiAgICAgICAgfCAgIDggKw0KPiA+ICA5IGZpbGVzIGNoYW5n
ZWQsIDcyOSBpbnNlcnRpb25zKCspDQo+ID4gLS0tDQo+ID4gYmFzZS1jb21taXQ6IDAyMzNmZTRk
NDA1ZWZlZWY4MGY4NTU5YmFmZDBjMWYyYTNiNzcwMTANCj4gPiBjaGFuZ2UtaWQ6IDIwMjYxMjA5
LWJ1c3lib3gtY3Zlcy1jNGRiOTg4ZjJiMmENCj4gPiANCj4gPiBCZXN0IHJlZ2FyZHMsDQo+ID4g
LS0gIA0KPiA+IERhbmllbCBUdXJ1bGwgPGRhbmllbC50dXJ1bGxAZXJpY3Nzb24uY29tPg0KPiAN
Cj4gDQo+IC0tIA0KPiBZb2FubiBDb25nYWwNCj4gU21pbGUgRUNTDQo+IA0KDQo=
