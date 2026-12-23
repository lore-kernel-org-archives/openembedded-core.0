Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9308.1798028324653566107
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 04:18:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ericsson.com header.s=selector2 header.b=L9xCUekT;
 spf=pass (domain: ericsson.com, ip: 52.101.65.43, mailfrom: daniel.turull@ericsson.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i1VnZAsrzY8lznaZ7xLQsl8ZT1QmHdk7QIREpPbLhmB8NWfwWEjohiLDL3QZMyZ3V6Uhn2K3fEWAMUZHyAy6mqExUPs5KH2zogYFW0FAMA9zqzIIpZlltjw72cVsU/4ZhnFecD8fHb7HcPUlfTFesmFUh08w1oDE2PW9nJPEr3Ditu+WguDCr6Y0rOu4Q0NoLi93TX1C8Myd/dpthy1xwO9qJbf+XLn6NQ3csTQH5rxSUV3xT9npHSL0GpV1sXbAn66UCjz5wX/g4N+NZdc1Mc95swBFXJ4jPk6t0Ht1VDEn+kIcA3/EcnTA6ZPUQtzxDfQQuAUbWaFHe0RfVWHggA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8OBmfdoozFOvHB+EUCRhIxhgV5RCYcB+rA67b9QgHMQ=;
 b=QDRZQaVSAVgU5eClWsOKTorfogFgTmzYTrtxImt+ljboibZwsZ4W5Fhx91NHfeVFvivd8LtmfXGc8UN4dLCq6PGbw3IjL9BXq7Jyz96NLBc1pu5uMzXDjOV9pJoIgp/gnE6wGLmlXdziIMrGrUksdRdJ92FsjHAsSzD5Ovf2Ttuo08lYq2uG+KhZFfrcEqzGPAkxVwIDLCgkkDI0+bJ2LQMGChZ3Knnj2oWdbaVnb5jE3iGt2UKMhD2AGMfKGKeHMPWf+1es95eEHph1fSxYYyIq/+gNzaL5VFrTd3tv/7ts26mKDbtQUWUvxVDc4p8sDZKFnDklVW3zPkWac113wQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ericsson.com; dmarc=pass action=none header.from=ericsson.com;
 dkim=pass header.d=ericsson.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ericsson.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8OBmfdoozFOvHB+EUCRhIxhgV5RCYcB+rA67b9QgHMQ=;
 b=L9xCUekTb4qri7hbjqgvU5wfC9GCFJ3CW4RfGEsx03+sudg9sji95/W4GpJyfbmdMQOKdpNs4SGK1QDPom1g7mYsrKGveV1sudtdmKeQNp9oN/RhdxSKKBbg18m5/42P+xzP/Z3nSYjJemcZtoOwtT3e4B6/MxZ571uMp9fYc8aQoLy2mnoqJtcj7arGz8LmKmMkLOeNcA4CDB7kGqq8ndiTlTLCmFRbaZCGzzm0HKbiqdZZ9OHO+uMEc5DoDNQ8mDaEfCxNotK6XrVG0lcz+sM/XubWNSc5lO3rPN6S3a4bAgymzeBb9yC16TKtnS+czfzhrZlZGt5ymSijSwej/g==
Received: from AM7PR07MB6437.eurprd07.prod.outlook.com (2603:10a6:20b:140::11)
 by MMZPR07MB12209.eurprd07.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 12:18:40 +0000
Received: from AM7PR07MB6437.eurprd07.prod.outlook.com
 ([fe80::fb9c:237c:ec12:2db0]) by AM7PR07MB6437.eurprd07.prod.outlook.com
 ([fe80::fb9c:237c:ec12:2db0%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 12:18:39 +0000
From: Daniel Turull <daniel.turull@ericsson.com>
To: "alex.kanavin@gmail.com" <alex.kanavin@gmail.com>
CC: "marek.vasut@mailbox.org" <marek.vasut@mailbox.org>,
	"openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>,
	"richard.purdie@linuxfoundation.org" <richard.purdie@linuxfoundation.org>,
	"mathieu.dubois-briand@bootlin.com" <mathieu.dubois-briand@bootlin.com>
Subject: Re: [OE-core] [PATCH] lib/oe/patch: Restore Upstream-Status regex
 into qa.py
Thread-Topic: [OE-core] [PATCH] lib/oe/patch: Restore Upstream-Status regex
 into qa.py
Thread-Index: AQHdj0FceGvxO0rtKEaeIqGkaKIFxrdkPqwAgAARlQCABGahAIABuU0AgAAgyAA=
Date: Wed, 23 Dec 2026 12:18:39 +0000
Message-ID: <422b136a717d8e3635f4517987e892804b918c88.camel@ericsson.com>
References: <20261218224423.554153-1-marek.vasut@mailbox.org>
	 <CANNYZj-=tEvdafzOZFm7HnEvNco5Sp-3EzXruXX=EB3YtOdknQ@mail.gmail.com>
	 <463ba487-9060-4040-9706-798d05d26fe8@mailbox.org>
	 <b9e8bf2072ea60c89bfb29e25a80abbba4b7f28c.camel@ericsson.com>
	 <CANNYZj8Zg6m0cAEsYuOsfM4uONiM9iHV=N_4n_nkCOir4aWtwg@mail.gmail.com>
In-Reply-To: <CANNYZj8Zg6m0cAEsYuOsfM4uONiM9iHV=N_4n_nkCOir4aWtwg@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ericsson.com;
x-ms-traffictypediagnostic: AM7PR07MB6437:EE_|MMZPR07MB12209:EE_
x-ms-publictraffictype: Email
client-request-id: f14ed56c-fab8-41a3-998e-e80545ea63c5
request-id: 828cc840-c7a0-4a51-da35-08df60eee0b6
x-ms-office365-filtering-correlation-id: 828cc840-c7a0-4a51-da35-08df60eee0b6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|10070799003|18002099003|22082099003|38070700021|261022113327099003|261026121527099003|10067099003|261009223027099003|261022075727099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: WYYA0OQ3KVLGYEjqsvWUuVrRiySW6s4P5KPq/N3FjfV+46e6Zw3Owof0VMcPKNt6y16Y9VdzO2L1UVkiXnphFNMr4otkp3QMCrVZTzrROEysvgWLXcHT3t+RGq5lICuF/PE2l2PuKZXDe33AnSjGDl/9n/1LAUNyOPqK7IDNi2XSSHirAe4G6pRU1strVg1TbBQ5pqonQLS4JYxL40fQcDm90pu1yAZpZ82GpvpChOOByso7ZOg2yAU4LgXIC1eX8Q0fLF3a065qBA71RSZl+xWlZr6MmDrpEyYkh/1crI7ozz67Vhs8BQ2lgImUrJSI3ChxhLWiwCbfYa3A7nzRy9asXoYgKwx4MZpCKzpxyp1tUbr8mCCDp4Bvw/thwGnc6P7HOumF5Hz1eLyimvX2wJDYn39vKxlXbZtw1GhaQkHdoIwts/55PQzzC7kZx2wH9/YV2wQQI+CQp+Nw1eT2UwxZfbdKB2OKikKDgWZKpoB1C2atyr9J6m0MsKQKkptaYXj0aimsDJhd9fYOFbfux76EzrDdBjEk9w/+aOUEyJ7VTImcejWA7h1dSVTp7jCAV9I5rn8amxl+ncw97bt/Pc+qqHzrFxNbXUTX6Qr/8SwheBwJBZuQ7REc8l92S0NrladOwG/Xqj32QMvuyfWH9NxkhMe/W+1BbTf8skqlBPfsNjmELPJ8gg46SU0YFg2R+PoN1YndAwHqkq8WPm+FVIgqi79XqlZvRaW8BPsIpFs=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(10070799003)(18002099003)(22082099003)(38070700021)(261022113327099003)(261026121527099003)(10067099003)(261009223027099003)(261022075727099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dXBXV0FWMllsTmFzZkkyWHdxRzNteFllYytYVTA1YkF5Q0Q5S2tSSjNGS0g5?=
 =?utf-8?B?QjRnRE8yWFhpSzhBaTRrckZoQzFZU0c1WFpIdTdGekxGSTZEVk1zcWtxOE9X?=
 =?utf-8?B?V2JGOUJ4eVkyRjJDZ083eHlwTU9LVDBlWkRLK2M0S2FCWVNpci9ndkNFTVN2?=
 =?utf-8?B?UFRWUW5COElCRXg2eVprdnpWUm01VUZxaDdmckFndmhFL045NDhKSGFOdk9W?=
 =?utf-8?B?bGJBQlpGWUllUXBMV2d6R0JGcnBGa1hQTmZJQnlKbnp3dkJxc0wyRTdzcklr?=
 =?utf-8?B?RFVtcnNVZ09BV3ZqbE1vL3FRU3AxK1EyY3paV2R6NnJOdFRNMnJud080cTFG?=
 =?utf-8?B?S2gwUGlOM09lRUVMNHUrOXZQaG5KSDJIeDFLcEg3d3AxZXBFME9CT3JHeDNp?=
 =?utf-8?B?SFlCYWJCMWlUQ0JpTXZBVnpQb1ArVTlBTG03V0greG5RMG83L0NCQVVSVlBm?=
 =?utf-8?B?VSs4VGZQWEk4K1o2ZGFIVHBMVm53MWRZOE10bzk3VDFjN3dINE83OXdVbGw3?=
 =?utf-8?B?Nzc4SkhqYWkzSldFOXVwYWtUZEU4VGhPN2hrMmlXY05lUmN3SWkwdlhvSjh4?=
 =?utf-8?B?cGdIRS83YUYzR01tanlmdHRaYlVKNzNEeWhhQ082clk1aUx3VmRCRHJZNWJj?=
 =?utf-8?B?YkNyVEU1QzFQREtGV0FhM01rZGVmNEU2VjZXL2htU2NOeExSUkIyWUxibURC?=
 =?utf-8?B?MFByenFjeXlRQ0RzbUxzMFA2em1xYm1XMVhLY1ZhMmFLQVB6TmgxMHhYUHRZ?=
 =?utf-8?B?ZWJUM05mRG1QWUpVUjdrQld3c0xjb0lrYUlpMDNnQWVDYUJVdW45ejJ5VWNh?=
 =?utf-8?B?OWVoUmphTWp1d2VjQmNVTnNDWHdQSVhVanVaT0thWjhsVVNHcjYvTHB5Rk5E?=
 =?utf-8?B?a1EyVlZtM1NTK1Q1VlY0cktnSkFWc2xuZkFlVjNkS3dGdjlpNHFCNXBkV3c0?=
 =?utf-8?B?R3h5dFlacTRTeWh4L29TeGVXSCtDNjA5SG9qRkplQjR5YXdCZEgvNnFnMFlY?=
 =?utf-8?B?aGZPTkw1OEpYOUJaaTFNREVQNDluVE9UOFNqdTZkNHlsVE1wWndmbmNRdlpT?=
 =?utf-8?B?U2F2ZnFERUNqTEVaOEowSWIyQW04eHNMZTZlSEdHU214ZDhPekREamU1S0JK?=
 =?utf-8?B?RjFLUUlEejVqK1lTNUkvck1Xck90QkY4bDMxUUtjRjFzL3U2YWR6eWl1amVh?=
 =?utf-8?B?akdtYW9URnJiUXBtUE9NMHd6bnZSWkIxZFd6c3hSQ1R0azdxa2RNaHdMTHk4?=
 =?utf-8?B?bjloeHZ1ZnZRMkFQRHliUytXUTMyL2o3ZlBMc09VZWZSV2tRZDYxWHgzekVx?=
 =?utf-8?B?QUlaUUNySVE2Y2hQVXlBTWQ4M2FWWk5wMUZkVmxzYmFIZ1dFTEFNZ3FLa2NH?=
 =?utf-8?B?YUNoU215RWNMNGpzVTlhY2Y2cTlTTUVzZnhnZmYyQTBSdnRKTlVyYXlBc0hq?=
 =?utf-8?B?dkpCakdkZmNsNTM0d3QwOG9OaW9lL1doVnNUZUFqN2YveWVRcDFIQVhhT2s1?=
 =?utf-8?B?ei9yL3BiMThRNm1tOUk4RklyeFdmUW1wT3lrcmpyZDVBMHQvMWc1eDJoZ0tn?=
 =?utf-8?B?b3U3Q1Q1QjV3VHVMTzhTdXZpdm5UTFNIc1kxUDViNm5HYUNXS1l6a2FkaUhv?=
 =?utf-8?B?eERIclpvNEtRbGRONTR2dExtWEJVUGlZNEwxY1l2blBNTWtKTFdnUUMzdFVj?=
 =?utf-8?B?SjB1dERUVWF0TDd5WTRGWDJMVGJ3cHBoMmtmOE1MRUh6NGpsNllWbjZZU0or?=
 =?utf-8?B?U05DQVlqc0FTbkVQdzBUUnFKTnc1dHBVN2VtL2R2UVRqTGc0MkI1WUVRZ2R3?=
 =?utf-8?B?ZG5LMXQ5YTI3TmFRdytjd1oyeXJRUnkybStFNlJUUVh6MWpxT29BZEJ2QUl6?=
 =?utf-8?B?Y2M0cExOU0FhRFdUeWdpbnlqQW9CNkZWVXNqOVN4Wit3aFp2WnJSeGJqRWVz?=
 =?utf-8?B?MTlKUTJtSytmcGNXczkrS2Q5UUJwNWRuSFMrNFdwU0dPcXR3OGtlYnRQcDEx?=
 =?utf-8?B?OFJURHA4bkRhM0xLNlpoUWpEL2RkbzdJa3YzZy9DUFQxRXg0cWVsTDJyS0FH?=
 =?utf-8?B?OVhYUUxNeHBqWGJnbnFya0N2NDBhd0orWGp2T1BtNTR3SFlnV2ljSWoxS2RV?=
 =?utf-8?B?TXhqWHJkaVROdzNRbEpxUm1RcUJkeHlxaWZaSWZGVXZJb2hLVWpNMC9ZSmsv?=
 =?utf-8?B?a1F1MXhiVkdaZXpaSEdWVldmaDZ0dFRFRkNwd3VaMVVWN0ZOQkp4ZGsvRlAy?=
 =?utf-8?B?bS8vU3R6amVNejM2WGJGTHp6TVJhc3hsQXJGYUtLSWNINzlJMG1wU09yNnpn?=
 =?utf-8?B?dUp2RnF3Wit2b2FFZm5EYzJFS2tpd2hBQzlmenN2TFhENUhWRTBSSjRoM2E1?=
 =?utf-8?Q?F9b795x1XtXlnhBMpTm7EWTTzzGj/E5uJDJpaJ/zqcv+f?=
x-ms-exchange-antispam-messagedata-1: aGFj2Bw72ebC8vYDTEkl8GHLoo2Mu8LaPfU=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9C6758D85A4B394E81BC561C9F4C97E3@eurprd07.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: ericsson.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7PR07MB6437.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 828cc840-c7a0-4a51-da35-08df60eee0b6
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 12:18:39.8094
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 92e84ceb-fbfd-47ab-be52-080c6b87953f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: RPNQKttCrxlI4eFdgYjFCwpEf9/yrjUahrf9y0KbGf2TGkbVh9ngeIcx2Cn1q8ZPacHSCIYGHrNHC+oDT/dZJwW1yGWcV5V6qM0mn3ek73M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR07MB12209
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 12:18:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253597

T24gV2VkLCAyMDI2LTEyLTIzIGF0IDExOjIxICswMTAwLCBBbGV4YW5kZXIgS2FuYXZpbiB3cm90
ZToNCj4gT24gVHVlLCAyMiBEZWMgMjAyNiBhdCAwOTowMSwgRGFuaWVsIFR1cnVsbCA8ZGFuaWVs
LnR1cnVsbEBlcmljc3Nvbi5jb20+IHdyb3RlOg0KPiA+IFRoYW5rcyBmb3IgdGhlIGZpeC4gVGhl
IGJyZWFrYWdlIGlzIGZyb20gbXkgY29tbWl0LCBhbmQgSQ0KPiA+IG9ubHkgdGVzdGVkIGl0IGlu
c2lkZSBiaXRiYWtlLCBub3QgcGF0Y2hyZXZpZXcucHkgc3RhbmRhbG9uZS4NCj4gPiANCj4gPiBC
b3RoIG9mIHlvdXIgb3B0aW9ucyB3b3JrIGFuZCBuZWl0aGVyIGNyZWF0ZXMgYSBjaXJjdWxhciBp
bXBvcnQ6DQo+ID4gDQo+ID4gwqAgMS4gRGVmaW5lIFVQU1RSRUFNX1NUQVRVU19SRSBpbiBxYS5w
eSBhbmQgaGF2ZSBwYXRjaC5weSB1c2UNCj4gPiDCoCDCoCDCoG9lLnFhLlVQU1RSRUFNX1NUQVRV
U19SRS4gSXQncyB0aGUgc21hbGxlciBjaGFuZ2UsIGJ1dCBxYS5weSBpcyBhDQo+ID4gwqAgwqAg
wqBzbGlnaHRseSBvZGQgaG9tZSBmb3IgYSBwYXRjaC1yZWxhdGVkIHJlZ2V4LsKgDQo+ID4gDQo+
ID4gwqAgMi4gUHV0IGl0IGluIGEgc21hbGwgbmV3IG1vZHVsZSB0aGF0IGJvdGggcWEucHkgYW5k
IHBhdGNoLnB5IGltcG9ydC4NCj4gPiDCoCDCoCDCoENsZWFuZXIgcGxhY2VtZW50LCBhdCB0aGUg
Y29zdCBvZiBhbiBleHRyYSBmaWxlLg0KPiA+IA0KPiA+IEkgZG9uJ3QgaGF2ZSBhIHN0cm9uZyBw
cmVmZXJlbmNlLiBSaWNoYXJkLCBBbGV4YW5kZXIsIHdoaWNoIG9uZSB3b3VsZCB5b3UgcmF0aGVy
DQo+ID4gaGF2ZT8gTWFyZWssIGNvdWxkIHlvdSBzZW5kIGEgdjIgd2l0aCB0aGF0IG9uZT8NCj4g
PiANCj4gDQo+IA0KPiBHb2luZyBiYWNrIHRvIHRoZSBvcmlnaW5hbCBwYXRjaCwgd2h5IGlzIHRo
ZSB3aG9sZSBtb2R1bGUgaW1wb3J0ZWQgZm9yIGp1c3Qgb25lIGNvbnN0YW50PyBJcyBpdCBwb3Nz
aWJsZSB0byByYXRoZXIgJ2ltcG9ydMKgVVBTVFJFQU1fU1RBVFVTX1JFIGZyb20gb2UucGF0Y2gn
IGFuZCBhdm9pZCBhbGwgdGhlIGFkZGl0aW9uYWwgYmFnZ2FnZT8gT3IgdmljZSB2ZXJzYSwgaWYg
dGhlIGRlZmluaXRpb24gaXMgbW92ZWQuDQo+IA0KSGksDQoNCkkgYWN0dWFsbHkgdHJpZWQgdGhh
dCBhcHByb2FjaCBhbmQgaXQgc3RpbGwgaW1wb3J0cyBiYiBldmVuIGlmIHlvdSBpbXBvcnQgb25s
eSBhDQp2YXJpYWJsZS4NCg0Kb3BlbmVtYmVkZGVkLWNvcmUvbWV0YS9saWIkIHB5dGhvbjMgLWMg
ImltcG9ydCBVUFNUUkVBTV9TVEFUVVNfUkUgZnJvbSBvZS5wYXRjaCINCiAgRmlsZSAiPHN0cmlu
Zz4iLCBsaW5lIDENCiAgICBpbXBvcnQgVVBTVFJFQU1fU1RBVFVTX1JFIGZyb20gb2UucGF0Y2gN
CiAgICBeXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl4NClN5bnRheEVycm9y
OiBEaWQgeW91IG1lYW4gdG8gdXNlICdmcm9tIC4uLiBpbXBvcnQgLi4uJyBpbnN0ZWFkPw0KDQoN
Cg0Kb3BlbmVtYmVkZGVkLWNvcmUvbWV0YS9saWIkIHB5dGhvbjMgLWMgImZyb20gb2UucGF0Y2gg
aW1wb3J0IFVQU1RSRUFNX1NUQVRVU19SRSINClRyYWNlYmFjayAobW9zdCByZWNlbnQgY2FsbCBs
YXN0KToNCiAgRmlsZSAiPHN0cmluZz4iLCBsaW5lIDEsIGluIDxtb2R1bGU+DQogIEZpbGUgIi9o
b21lL2RhbmllbC9kZXYveW9jdG8tbWFzdGVyL29wZW5lbWJlZGRlZC1jb3JlL21ldGEvbGliL29l
L3BhdGNoLnB5IiwNCmxpbmUgMTIsIGluIDxtb2R1bGU+DQogICAgaW1wb3J0IG9lLnBhdGgNCiAg
RmlsZSAiL2hvbWUvZGFuaWVsL2Rldi95b2N0by1tYXN0ZXIvb3BlbmVtYmVkZGVkLWNvcmUvbWV0
YS9saWIvb2UvcGF0aC5weSIsDQpsaW5lIDE0LCBpbiA8bW9kdWxlPg0KICAgIGltcG9ydCBiYi5w
YXJzZQ0KTW9kdWxlTm90Rm91bmRFcnJvcjogTm8gbW9kdWxlIG5hbWVkICdiYicNCg0KQmVzdCBy
ZWdhcmRzLA0KRGFuaWVsDQo=
