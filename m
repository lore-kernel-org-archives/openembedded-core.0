Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.66])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1810.1797620738941867709
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 11:05:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@axis.com header.s=selector1 header.b=kvyDPCpB;
 spf=pass (domain: axis.com, ip: 52.101.84.66, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HwUkPkGkULFH5/FKOvoQdrgZ9G/JJMQk6mljKyG0DT2YSIJ6npAWkRedt8SUj7JDj/8vaghNZCXz81KCOV8+yAEOROb/8vpsly3AiAJdoAIvNPSLQEv2UfW1YKLtdYCrokYPG9c7607NlHEncQZWaqM467bpv7Z8WNPwpQsVln5KLrdIByM9Ir3jiRI7rfBIQvPzbRqgsJy0rS45j4YjS1XcPZk2+543+9VS8UNp+Y4NSF6+kIxBKLfgXern3s1mYnMN2t0xNws7CcAQ0iiectWRXcMzvokoJbs8tavTAZDoCKAlc5VC1CxPgqafztGNb8vzny7q4OJLTfW86n8JnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K6sGBIDFdYLfdGk3xUkrqueMB4BRbQyNiPEKysD4Y2s=;
 b=dFsD95SJeOqi+U3pwu+ByP6i86dLiHzFE07PeOMaj+bOZLNJMSOzPtQGS55HrDxsu4qEsGCaenz5ox5Me6FkdS0N1Asj0w+VpX/hCekhqv+V718neWiSvHIiPp2UBn64ZR7MDGp3vUo0LXCc/jd8zf7JW/ob1DgSdBsYxydiceLfMR5ldWL9bei++t0IXlV1nLS5UbiGtY0BFjxqANqAYOpPXP4p/9S4UvjNqskCLZd/YO2gRvme9wLUH1pa8xiQgFpXiZ2w21Hng3R9PSeVq7mMUVi+MP/IEgrGQ0WUFk7g2wOzcCY/RHIrIKOi25JM1VjC7EyMpvLwsxiyKqWBAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K6sGBIDFdYLfdGk3xUkrqueMB4BRbQyNiPEKysD4Y2s=;
 b=kvyDPCpBGHrGgZDmZdVLHjxk1MPL9jgI8Ij5uwlIAnNmXPnlQDqhl5S7gfV2qCIWXF1akvrsdseD4CLswft70JpCsngpPSdoXRIobljsAcj/oKBzXppgVv6V+ZipXVm2JlCTE9JO03nHGeZVIQkD+iypp05cc6qJ0feJahBf8yo=
Received: from DB5PR02MB10213.eurprd02.prod.outlook.com (2603:10a6:10:4a8::17)
 by GVSPR02MB865172.eurprd02.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 19:05:33 +0000
Received: from DB5PR02MB10213.eurprd02.prod.outlook.com
 ([fe80::e5b6:b9a8:2a5d:e0cd]) by DB5PR02MB10213.eurprd02.prod.outlook.com
 ([fe80::e5b6:b9a8:2a5d:e0cd%6]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 19:05:33 +0000
From: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
To: Martin Jansa <martin.jansa@gmail.com>
CC: "OE Core (openembedded-core@lists.openembedded.org)"
	<openembedded-core@lists.openembedded.org>
Subject: RE: [OE-core] Adding ssh and other fetcher applications to
 RECIPE_HOSTTOOLS does not work as intended
Thread-Topic: [OE-core] Adding ssh and other fetcher applications to
 RECIPE_HOSTTOOLS does not work as intended
Thread-Index: Ad2Oh7s80PkjPKGWTv67sr2aec+89AAhU5mAAAUZtbA=
Date: Fri, 18 Dec 2026 19:05:33 +0000
Message-ID: <DB5PR02MB10213EADC1D7815C32E2A29C0EF5C2@DB5PR02MB10213.eurprd02.prod.outlook.com>
References: <DB5PR02MB10213FE66B49976A4719C744EEF5C2@DB5PR02MB10213.eurprd02.prod.outlook.com>
 <CA+chaQeY2ACDWWEdPdUM0M5Vt_Z+JzOF1+up4Re4HRddHOrh4g@mail.gmail.com>
In-Reply-To: <CA+chaQeY2ACDWWEdPdUM0M5Vt_Z+JzOF1+up4Re4HRddHOrh4g@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
x-ms-traffictypediagnostic: DB5PR02MB10213:EE_|GVSPR02MB865172:EE_
x-ms-publictraffictype: Email
client-request-id: e05c3f05-5043-447e-b289-9fda77e0f601
request-id: 1dffa8e8-b01c-413e-c560-08df5d39e45c
x-ms-office365-filtering-correlation-id: 1dffa8e8-b01c-413e-c560-08df5d39e45c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|38070700021|261102123227099003|10067099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261009223027099003|6133799003|56012099006|11063799006|4143699003|3023799007;
x-microsoft-antispam-message-info: xTAjV4FwCRvKbPbT8msnNoJL3z2YEg1LJs5jUpbgn51Ldx+XFPEkXvC8qRieLbIS9e+veBcRaWrkCV8UPOrAB2MdL/nlGsYfiEZKWi24pe8nc0H7R5xVkMtUPknfHhepui94mPaUBGEaOkg1CcME2pafkKzI5Dno8r6hbld0mUNnoA3Qj0LmPfiTgTSXAwz+3chKvCerbZ/QjLB7nhiQgM/mtN010R4OtqusNe4I5NovTuRWiTduzjyHIKsA/7FDG06PhneWlJBJi/+7qaYanakB6EsnC6OFxtfyU5txfkUl5+xyruL88z4nta/ZAmYok49rX+Lex1BAztCX6NyafYWL3UZZ+aglqg0TZLTSs2Tm/5avItkVcKqDwFVam8HTRv7AcffGg7sr/Icu5ycHyLlBhI7GxRN1ygH14Yjgj/jyHQMkhWzLFWhcqIUhILa7iU2x1/TO9pDyXQ/lfkqIw8Ab8U8ZFSRWl54+JeYgZTZRVb/7ztYFNMlEeyYvE2KZuCWQ4yzO0ZqozMPjjycEPbZnfq74QVO9vI7XTpKbrwOq/ncZLwF3FK0vlYR+9BTFTgeRkIorOrMFcirQ9xfsIa51vJ4uyZogGd/gmd+pCqRX5qhx8E7KFlT3t/p4DulB1uU5CZpppBtGL3QhKOjIBHfn7S4AIq/1h0eC657Hwcg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(38070700021)(261102123227099003)(10067099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Y2RCMnN0ZEw5bFpWZFlOdWJTTXRwKzdKU3duSDl5M2pwdThKeGhrZTBXTW11?=
 =?utf-8?B?Uzc2L0c3d0JlRUdFVGZpSU5RNmtnRjRWc1RmK0VBTk1LYmxQN0cyS041SFJ4?=
 =?utf-8?B?U0ZDeVcycUVwdGx6aFl6TzlhQncwc2VrZ3Foa2NrK2FWTEQ1eFI5RWtvcWU1?=
 =?utf-8?B?VWtvTnZUWE02NjhpK0piUzQ4Y2drVWFHbGJ2QWo0VVdDQjJjNXRaR2NMN0dR?=
 =?utf-8?B?MXZYaHRmY21zSmxqUTVrendiWDl1UEttRkp4c3BkUW5pYysrSUMxeHQ2R1Jt?=
 =?utf-8?B?OWZ2MzZlRmhUNHB3ZlJvMGZQUmFoWUNyTXpYb3kyS3ArMWRRRkRNK1l1Slpu?=
 =?utf-8?B?bkYrT2dHaThjSEpWNTZMWGNJU0pmQmpTV3A2eDRGeWpBaU1YQm5Zd0tncW5x?=
 =?utf-8?B?RmNDS1g2emEvVEo2YXg2dWtiN0R6czlFcGlFcy9YVnlKa3BuMWoyUGFob2FH?=
 =?utf-8?B?dFNiWW90OGJqczlBMFJINGIySC9xbW9mRHFrUXRuRVcraUh3YXpldnNmZE1L?=
 =?utf-8?B?eUxYVmxMc3lQVmpFNllRMkdFRUFhY3J5clhZdVB4RFVVRExuVEpSOGNCcmlO?=
 =?utf-8?B?N0NVcVVLMkRscThyYk1tMFZnbWUvN1UxY0RLTy9wSGNpV09wS1hJMXpNcDM1?=
 =?utf-8?B?Q2FtY01CbUo0OVNFb0VlQ2hqMUZIbkU0cFFQOG0zclpXc1NnQjRyZnNtb20z?=
 =?utf-8?B?aXFsQUJkZHVFb0w1OExqUlNrSFZEZ21xK0hTNVRXK28rKzB6WFVEei9UNmU1?=
 =?utf-8?B?T01UcTBwQ2l5a3J3RlVlZFhJelJVbEtadVJldkhCNHB4ZkcyM2kyTzBiY1Rx?=
 =?utf-8?B?d1diV2wzVmQ4VVUxQ1c2RUgyREpGMmxhZDBoUTB3MmhUQS9UVml5SENzWjlL?=
 =?utf-8?B?YnFHWUlYMWgxYzlQTWdTZ1hUeS9yNUsrZHRkVVJBeFFJL1FaVzFRNE01U1hn?=
 =?utf-8?B?b3ZKWGpJR0tOM1FMRldwREFzbDJ3QWw2TDN2QlcvU0p5ZlUxOTNTVHVLZEk2?=
 =?utf-8?B?empwdnBVa3BlS0NjNkNSN29nRFNuaEh5QTlFZkhoTWF5SjhCckx0Ukd4L0M4?=
 =?utf-8?B?eU91NkU0NGszdzlpLzdMNTNJWXdlWldXczdRaVFpMkZibERCVzNmRG4rT2FO?=
 =?utf-8?B?MnV3R2Zld0dYRWYzZG9zN0xROUUra2l3WkFLZ3FaUkdyQXFIZnMvVWtpM2JS?=
 =?utf-8?B?M3haWEIwMFVQRmdVUTVWNUd1MjJGU0RORDFyQmN3MjZVd1RMV0lzRTZjcG1L?=
 =?utf-8?B?MG1UM3oxbjZLRDJsWjNQTXluS2pRZmE1emFDZzI3bUxla1VyZGZyNXJOWHpQ?=
 =?utf-8?B?TlZoK0tMaityeGovbW5UVE5TY3BvN21ONEJYLzF1ZDBXZU5jRUpVZEVzMHkx?=
 =?utf-8?B?Z2ovZmVZUDdKaEZtZlkwUkxySVdpM3gzOG14T0xUTnZKekY0SGtOcUFTOUdz?=
 =?utf-8?B?elE1SU1pbzJJcDNnQitpV3NyeEl1eGg3ZHNiblBTcUovd3hiV1NiNkc2bzEz?=
 =?utf-8?B?c09wVGdjVzZUY1IzRFRkV1JHUFNHUkxPcFMrT2lRUkl2bUppNVJRUldlVHFM?=
 =?utf-8?B?MUFzYVlvTXlKWFhWeVk4UWcxL2V1ZEtWUkg3Q3VFbVpiKzlNbmNPM05HZ1R2?=
 =?utf-8?B?UXRCTEg3eEhCVWtBL0tndk8weEdZb2t4dkxKL0l5bFBCNnE2NDJtNDkzdGw2?=
 =?utf-8?B?ak1MME1CSktIQWYyWFFSdnAwMWIzNlFzcEdUUFBEcmxBcVhXWWM5NmhnOU1l?=
 =?utf-8?B?OEN4TU1MODB5eE9jZ1YwWGRTL0RidlJ5b1hvaEVnVzVGZEd5cnplSnFubVRs?=
 =?utf-8?B?MTFPaWVwS05QS3BMR0dmZFVJazc3NFQvT3VaM29uU201WVQ4MFowYzVZWHA1?=
 =?utf-8?B?WjFUNFpmR3g4cGZYVkJ0NmMvU2pqcFRFa1d3UGRiaExaOXpPNXJFQmtlcW1j?=
 =?utf-8?B?amFyZDZ2R0xudlMxcGpROGlJdXhKUlNtTnZHWUlXOHJCeVh0eWEwUGNmZ3NG?=
 =?utf-8?B?cEt5dkx4MUdsTWw3ZWxyN0FWT1FCbDMzY21mcFdHbGhTV3l6N0tFVkdXeGl6?=
 =?utf-8?B?SmxmS3pwbXVlRk5PbnlaWGZHOGYyZVBoaWZqaUNVV0hlNHdRb1c2ZzlQOHNt?=
 =?utf-8?B?UlFWMTE1R3ptUktGMmRkdm1zRkhUQ1k2b2dXNU4xcGtKcnc0d3k1SjNsYnhE?=
 =?utf-8?B?OUdoNG5EbU11K0w1WllkbklZNjFYMmxLMysybW05SFVONlp5WHUrWXhqK25i?=
 =?utf-8?Q?5IjCjtsR9eo3BD6IYih0AKSexvHUg0jhvkitdO7SLI=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB5PR02MB10213.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1dffa8e8-b01c-413e-c560-08df5d39e45c
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 19:05:33.5406
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Yiz96WVLNVQrkhL2mRGxHr5sdumsE7gKU5g89ljKJVVKqG50sMRKnHT/rKAQ529i
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVSPR02MB865172
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 19:05:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253330

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBNYXJ0aW4gSmFuc2EgPG1hcnRp
bi5qYW5zYUBnbWFpbC5jb20+DQo+IFNlbnQ6IGRlbiAxOCBkZWNlbWJlciAyMDI2IDE3OjMwDQo+
IFRvOiBQZXRlciBLamVsbGVyc3RlZHQgPHBldGVyLmtqZWxsZXJzdGVkdEBheGlzLmNvbT4NCj4g
Q2M6IE9FIENvcmUgKG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmcpIDxv
cGVuZW1iZWRkZWQtY29yZUBsaXN0cy5vcGVuZW1iZWRkZWQub3JnPg0KPiBTdWJqZWN0OiBSZTog
W09FLWNvcmVdIEFkZGluZyBzc2ggYW5kIG90aGVyIGZldGNoZXIgYXBwbGljYXRpb25zIHRvIFJF
Q0lQRV9IT1NUVE9PTFMgZG9lcyBub3Qgd29yayBhcyBpbnRlbmRlZA0KPiANCj4gSXMgaXQgZm9y
IHJlY2lwZSB3aXRoIEFVVE9SRVYgb3IgbWlzc2luZyBTUkNSRVYgYW5kIGp1c3QgdGFnPw0KDQpZ
b3UgYXJlIGNvcnJlY3QsIHRoaXMgaXMgd2l0aCBTUkNSRVYgc2V0IHRvIGEgdGFnICh3aGljaCB3
ZSBkbyBmb3IgYWxsIA0Kb3VyIG93biByZWNpcGVzIHdoZXJlIHdlIGFyZSBpbiBjb250cm9sIG9m
IHRoZSBHaXQgcmVwb3NpdG9yaWVzIGFuZCANCmRvbid0IGFsbG93IHRhZ3MgdG8gYmUgbW92ZWQg
b24gdGhlIHNlcnZlcikuDQoNCj4gQmVjYXVzZSB3aXRoDQo+IGh0dHBzOi8vZ2l0Lm9wZW5lbWJl
ZGRlZC5vcmcvb3BlbmVtYmVkZGVkLWNvcmUvY29tbWl0Lz9pZD0zYzBjOWZlYTM3YjIyODA3YmMz
MWY5MmVjZmJlODllNTBjZWIwNDI4DQo+IEknbSBubyBsb25nZXIgc2VlaW5nIHRoaXMgd2l0aCBy
ZWNpcGVzIHdpdGggZml4ZWQgU1JDUkVWLiBJIGFzc3VtZSB5b3UNCj4gYWxyZWFkeSBoYWQgdGhl
IGFib3ZlIGNvbW1pdCwgcmlnaHQ/DQoNClllcy4NCg0KPiBPbiBGcmksIERlYyAxOCwgMjAyNiBh
dCAyOjAy4oCvQU0gUGV0ZXIgS2plbGxlcnN0ZWR0IHZpYQ0KPiBvcGVuZW1iZWRkZWQtY29yZSA8
cGV0ZXIua2plbGxlcnN0ZWR0PWF4aXMuY29tQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+DQo+IHdy
b3RlOg0KPiA+DQo+ID4gSW4gYSBuZXcgYnVpbGQgZGlyZWN0b3J5LCBJIGdldCBlcnJvcnMgbGlr
ZSB0aGlzIGR1cmluZyByZWNpcGUgcGFyc2luZw0KPiA+IGZvciBhbGwgcmVjaXBlcyB0aGF0IHVz
ZSBzc2ggdG8gZmV0Y2ggZnJvbSBHaXQ6DQo+ID4NCj4gPiAgIFdBUk5JTkc6IC4uLi9yZWNpcGVz
LWRldnRvb2xzL2hlbGxvL2hlbGxvXzAuMy42LmJiOiBFeGNlcHRpb24gZHVyaW5nDQo+ID4gICAg
IGJ1aWxkX2RlcGVuZGVuY2llcyBmb3IgZmV0Y2hlcl9oYXNoZXNfZHVtbXlmdW5jOg0KPiA+ICAg
ICBFeHBhbnNpb25FcnJvcignZmV0Y2hlcl9oYXNoZXNfZHVtbXlmdW5jW3ZhcmRlcHZhbHVlXScs
DQo+ID4gICAgICcke0BiYi5mZXRjaC5nZXRfaGFzaHZhbHVlKGQpfScsIEZldGNoRXJyb3IoIkZl
dGNoIGNvbW1hbmQgWydnaXQnLA0KPiA+ICAgICAnLWMnLCAnZ2MuYXV0b0RldGFjaD1mYWxzZScs
ICctYycsICdjb3JlLnBhZ2VyPWNhdCcsICctYycsDQo+ID4gICAgICdzYWZlLmJhcmVSZXBvc2l0
b3J5PWFsbCcsICctYycsICdjbG9uZS5kZWZhdWx0UmVtb3RlTmFtZT1vcmlnaW4nLA0KPiA+ICAg
ICAnbHMtcmVtb3RlJywgJ3NzaDovL2dpdC5leGFtcGxlLmNvbS9hcHBzL2V4YW1wbGVzL2hlbGxv
LmdpdCddIGZhaWxlZA0KPiA+ICAgICB3aXRoIGV4aXQgY29kZSAxMjgsIG91dHB1dDpcbmVycm9y
OiBjYW5ub3QgcnVuIHNzaDogTm8gc3VjaCBmaWxlIG9yDQo+ID4gICAgIGRpcmVjdG9yeVxuZmF0
YWw6IHVuYWJsZSB0byBmb3JrXG4iLCBOb25lKSkNCj4gPiAgIFdBUk5JTkc6IC4uLi9yZWNpcGVz
LWRldnRvb2xzL2hlbGxvL2hlbGxvXzAuMy42LmJiOiBFcnJvciBkdXJpbmcNCj4gPiAgICAgZmlu
YWxpc2Ugb2YgLi4uL3JlY2lwZXMtZGV2dG9vbHMvaGVsbG8vaGVsbG9fMC4zLjYuYmINCj4gPiAg
IEVSUk9SOiBFeHBhbnNpb25FcnJvciBkdXJpbmcgcGFyc2luZw0KPiA+ICAgICAuLi4vcmVjaXBl
cy1kZXZ0b29scy9oZWxsby9oZWxsb18wLjMuNi5iYg0KPiA+ICAgYmIuZGF0YV9zbWFydC5FeHBh
bnNpb25FcnJvcjogRmFpbHVyZSBleHBhbmRpbmcgdmFyaWFibGUNCj4gPiAgICAgZmV0Y2hlcl9o
YXNoZXNfZHVtbXlmdW5jW3ZhcmRlcHZhbHVlXSwgZXhwcmVzc2lvbiB3YXMNCj4gPiAgICAgJHtA
YmIuZmV0Y2guZ2V0X2hhc2h2YWx1ZShkKX0gd2hpY2ggdHJpZ2dlcmVkIGV4Y2VwdGlvbiBGZXRj
aEVycm9yOg0KPiA+ICAgICBGZXRjaGVyIGZhaWx1cmU6IEZldGNoIGNvbW1hbmQgWydnaXQnLCAn
LWMnLCAnZ2MuYXV0b0RldGFjaD1mYWxzZScsDQo+ID4gICAgICctYycsICdjb3JlLnBhZ2VyPWNh
dCcsICctYycsICdzYWZlLmJhcmVSZXBvc2l0b3J5PWFsbCcsICctYycsDQo+ID4gICAgICdjbG9u
ZS5kZWZhdWx0UmVtb3RlTmFtZT1vcmlnaW4nLCAnbHMtcmVtb3RlJywNCj4gPiAgICAgJ3NzaDov
L2dpdC5leGFtcGxlLmNvbS9hcHBzL2V4YW1wbGVzL2hlbGxvLmdpdCddIGZhaWxlZCB3aXRoIGV4
aXQNCj4gPiAgICAgY29kZSAxMjgsIG91dHB1dDoNCj4gPiAgIGVycm9yOiBjYW5ub3QgcnVuIHNz
aDogTm8gc3VjaCBmaWxlIG9yIGRpcmVjdG9yeQ0KPiA+ICAgZmF0YWw6IHVuYWJsZSB0byBmb3Jr
DQo+ID4NCj4gPiAgIFRoZSB2YXJpYWJsZSBkZXBlbmRlbmN5IGNoYWluIGZvciB0aGUgZmFpbHVy
ZSBpczoNCj4gPiAgICAgZmV0Y2hlcl9oYXNoZXNfZHVtbXlmdW5jW3ZhcmRlcHZhbHVlXQ0KPiA+
DQo+ID4gICBFUlJPUjogUGFyc2luZyBoYWx0ZWQgZHVlIHRvIGVycm9ycywgc2VlIGVycm9yIG1l
c3NhZ2VzIGFib3ZlDQo+ID4NCj4gPiBUaGUgcHJvYmxlbSBpcyB0aGF0IHdoZW4gYmIuZmV0Y2gu
Z2V0X2hhc2h2YWx1ZSgpIGlzIGNhbGxlZCwgdGhlDQo+ID4gcmVjaXBlIGhvc3R0b29scyBkaXJl
Y3RvcmllcyBoYXZlIG5vdCBiZWVuIHNldHVwIHlldC4NCj4gPg0KPiA+IC8vUGV0ZXINCg0KLy9Q
ZXRlcg0KDQo=
