Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.35])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71985.1797932054404486748
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:34:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=VEUh5D3Q;
 spf=pass (domain: siemens.com, ip: 40.107.130.35, mailfrom: peter.marko@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jeAm1u9hJiS8H1ZNKetUvTifuAgvLuvQbRR+9IuEXwk7FiniizWup3wxC0D3ga0iCw5q2JpnU0/+E3rRwVrfGMLVjkhSqAz8oMqPgJ6ckBWW1KLWgMGcgle6hIMTNZzLi01OKrBrDpr47K4GF7I0WY+g4oG5NPMRyo0xIsqVaQs99HKW8C2Aen6C2QmKMv1OXDMlWwh+3werVs1MC3cMDfj5SKKI6BrQ44UdXSpfCPapbUvt0IA0YQsgQXTHN+z8FfWtXNYBkNoevk6Ni77mjJplhQPYVkjtRkP/ObEO+5DgrY3NRkVyJkm7gdzo40DQjN54i5WVZ3+elK22VskjBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vk6kHU5W02ZTjPVDD5kl90xc6n5UzvbX/u8zAPf/eWY=;
 b=yti2mFjb8+RLvAq2Juq5VuMrRiAfzvc3ZkrDnSbRrzwvcbYRZD6JHwO7eIY1OoA5phGJqbtlSrGSGC/fZQBPEIWfpTyKW6HVMlYOs8Zzj0FK+JJqs+RHK7UTSXNOATrqICI2DbVDIDs+gxgUhv7XecpJVJ6rxSetp2CO8RfBK3kyAm9eKYqoPEhTgJiz1rZSVfHxXszR9lNPaaZMPv3EKBfLw8zCfq8ZC78bq9qTFTyxZQtwP2ZksWbOpV81J5gXpaujmovIGXpcLv71dj0WWUR/0tDACvCTCKdJM684J4nfR/Ysj1mQoDhrA3+GnpomF5drrT83tQx1Jcnmj5SZAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vk6kHU5W02ZTjPVDD5kl90xc6n5UzvbX/u8zAPf/eWY=;
 b=VEUh5D3QCAJGIzeG6Eal332pt8Nh8DfK+2oVSPZQ4Th8sZ79N94PWDq0w8zYtJa4VbWBhbSbjW3fHxUjy3jiI8QkJhtWI5iqMQbyIqaYHNXR+rkmBP1tGUq50jJ/wvElSmPcceAJOpGrPCP1+gPQ74VeO3NlsslwEHY30HliEtCv4lQX9/ieBXGZNtQrFdvDP58BXTPkEUQS4tnedIw9bk0+FaajKSQ/YDVPHn1XHg7lONHPNygqm7eC+rz2FDrdebYRnCuf+EG6YqYt6+WFyrkMDyD4pwzj5YYYDj+cldLc0YSqjKOcYBmfMhNGHAqK3ngHI5M2snK6XxWHrvFMvQ==
Received: from AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:420::16)
 by PRAPR10MB5251.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 22 Dec
 2026 09:34:10 +0000
Received: from AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a905:57e5:8858:d008]) by AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a905:57e5:8858:d008%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:34:10 +0000
From: "Marko, Peter" <Peter.Marko@siemens.com>
To: "richard.purdie@linuxfoundation.org" <richard.purdie@linuxfoundation.org>,
	"peter.kjellerstedt@axis.com" <peter.kjellerstedt@axis.com>, "OE Core
 (openembedded-core@lists.openembedded.org)"
	<openembedded-core@lists.openembedded.org>
Subject: RE: [OE-core] Adding ssh and other fetcher applications to
 RECIPE_HOSTTOOLS does not work as intended
Thread-Topic: [OE-core] Adding ssh and other fetcher applications to
 RECIPE_HOSTTOOLS does not work as intended
Thread-Index: Ad2Oh7s80PkjPKGWTv67sr2aec+89ABJSpYAAJIBzDA=
Date: Tue, 22 Dec 2026 09:34:09 +0000
Message-ID: <AS8PR10MB50733B673035A8FBEF42A3DCFD58A@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
References: <DB5PR02MB10213FE66B49976A4719C744EEF5C2@DB5PR02MB10213.eurprd02.prod.outlook.com>
 <dcc9b6e5d826b69e665629440be418ad241b78f9.camel@linuxfoundation.org>
In-Reply-To: <dcc9b6e5d826b69e665629440be418ad241b78f9.camel@linuxfoundation.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ActionId=a3dd2e57-847e-4df0-8cbe-b91757c42bec;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ContentBits=0;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Enabled=true;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Method=Standard;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Name=restricted;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SetDate=2026-12-22T09:15:02Z;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SiteId=38ae3bcd-9579-4fd4-adda-b42e1495d55a;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB5073:EE_|PRAPR10MB5251:EE_
x-ms-publictraffictype: Email
client-request-id: 0d64f407-6775-47b4-8dd6-4a0d0a9e5f25
request-id: 87facbe0-32a3-4e9a-4040-08df600ebb6b
x-ms-office365-filtering-correlation-id: 87facbe0-32a3-4e9a-4040-08df600ebb6b
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|55112099003|18002099003|22082099003|38070700021|261026140227099003|10067099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|261022075727099003|261026121527099003|261009223027099003|6133799003|56012099006|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info: UTzObMJ9OblCZY+T3NKulYd+VRTS69+jMZVf0DdtMUNSlnrZt4u4KCs+puhQysPdZPiSMtBkhFYrxTVpDp49KaW5R+6yPVCvYYa9keSwoM6z+QEIonoEBgO5yYVj//FaFQ8VlkV/BwMpqr+N4Y5mCmvryGfEuKzsnIZKu+F+XAucqqm8jntFdouaLuvgKct8a4ErQADYgQ36UUxlMm2PfxxYECq3lkT8bENaCFzJ8Yecy9D6mW57+F2VHfHfm81S7V+3gV8pL0TDYZ/Xcq0miKNlsOa4b5ShbhzoBhhqooRBWSBRqAo6nSgjCOboZNQlAys3QJ0X3OAKce3QLb2L/DbSh/ZWxxQ0Q0BF4ZhEAbgKUnqflTJE5HNdNMiWL5kfejGMPJc5+64iSPlIxGy1OBJvyvUc3U7Mz6Wzus/hORnXTvh6iViLvsqReQGP/Z8iVAiRc8MNE8muYfaSUInskR8YuooosqVBVOpEsBMrhQZndKKZ4HfmzjRv8iBl3UKY2VYqCdYwLbRZeUbVg3rXq7zO5n3nbO72X6cQwoDv01wyaQ0DfM9LkH2WFP9koAosYBhcL+kV2i+448fUNqIlWEFsxFqbvOFwuzaWyOr6WObdOZq9jzOGWC3EHl2k/ZkyfQdRuQ6bB5KgtntZwJBpLhsCRJtsvWmDTS9zcAxT384cckQgNpix/PvPYs6f566XB841b1FrLogJX1DpbiDooTXb1jFagVwGAs56y+75kyY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(55112099003)(18002099003)(22082099003)(38070700021)(261026140227099003)(10067099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261022075727099003)(261026121527099003)(261009223027099003)(6133799003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cldzeWp5YklGZFRuaXQ1WkJNdUtEMm9wWkZIbXhTTmZHTlMzUDlKcG8zdGdu?=
 =?utf-8?B?Q2svNlo3NjhpTThUZG03eDROMGFGTm1GYVJEbnVPdFBueTI0VEhNcjlydGxk?=
 =?utf-8?B?MlNxYTJ0Y0x2eENJNk5xUzVYVzRKWndFN0tFYzhVQ2dDRmJPSmk1a0YwQStZ?=
 =?utf-8?B?KzlJNDZxTWxjRVdGNjlMN2RvTCtMRFd1eENjMjRzdFVRRlRBKzZYSmd3VUcv?=
 =?utf-8?B?R1ZTQW5LOEJvYklPYllYZlBaSmFrb3FLS1RpWVdzLzhmVGgzOEhoSVBkb2FU?=
 =?utf-8?B?QzRTUjZYaTIzVXFwVEx4OU5QNHp6bWZMVVR3b05TTTNuMWVBQzRsOHh1OXB6?=
 =?utf-8?B?WTh5czc2OGFvOVp6VzRnWnErUkpQV2F4ZFVVc0ViU0dNV2h2QW1xM1pTS3ZS?=
 =?utf-8?B?VzB5cGM1cGRNN3ZibWtlYXlaOXVaWTdqM3hGeHhqTmh6VkhiUTA1TkVoNWlT?=
 =?utf-8?B?c0FUZHZuOWN5WjZMdkIwRnIweXVSd0ZuMlBZbGtsWGgrVG13VDlnNTVlb2ZH?=
 =?utf-8?B?dWZVcURwMGZVN0dKeWxDVTR1cnBUdkdBN3dJdUZEQTY3bFhoc01sNUZwVENh?=
 =?utf-8?B?c2kzWXBoUE9ZdjFZZ3llaEM0NjVQM2tYQXdCOEREeXFRTnN0dHd6N1VyeGo2?=
 =?utf-8?B?eDBKdFUwS2ZvNGtqYjZNdjlaTStHSXhWYnpIRkdLNjFaYUdUbDJnblFXejVk?=
 =?utf-8?B?N1JGN3FEZkpkbWFDTUZYcDRIcC9wRjNoK2ZqbWdZWTA2T0FjMlRLWHBobHlD?=
 =?utf-8?B?RlN4ZmtvNzBHVUVOOXYvalkrdTBTN0txSmUzdFFVTzJJdkJac3Z0alc5RzAr?=
 =?utf-8?B?LzdxaFRRNVFSMHNscGtpK0dIN2Nuck5yMEcrS09MY2hPbTQvNm9zRG0wRTRP?=
 =?utf-8?B?cHBkN29DR1dyQ0h2ZWRIV2gwTWVSTitaZlhEcVNCSjJqR0k4OGxWWXFnWmRX?=
 =?utf-8?B?d1FxOTlPa1ZzelJJTlI5aE93dmlwTFFLbTkzNXo0aDFKUVdZcFZvZC9hWmVs?=
 =?utf-8?B?d0thcnRPSmpBMHozd0IzeXRZNEpBaUkyWDdCa3M3ZHlNMHhkendiZWZjUDJD?=
 =?utf-8?B?Z3h0b3JnRmJxTFJ1S21QbmpCcFdKVzBpMkNMNWNVdVZFMWlwT1JMWTErT0hj?=
 =?utf-8?B?dUszaFJYTnlSSGV0Z05CUzU4U21ZVnIyY1Y1M0ZpRTlPcDJMWlUzdFp6UStk?=
 =?utf-8?B?UDdQNUFqK2VSSURPZk9JUmNmakxFU3lLVzJoNFVHd0J3alZLeUdFMWJJTkUx?=
 =?utf-8?B?OU11a3crN091aXZPQ1l3dWdyY3JJVmJLVnlaYXBYbHFoRHFTQW9hYVRTNElV?=
 =?utf-8?B?MjdZNmVuUHFueS9Ubkl4YlhzbGhtdjFrNUxHd3lYOEd3N1lySE83OElKT00z?=
 =?utf-8?B?WEZmNFFaU2JJNzBiem5mU2MvcVBMUnlEMlJDU2U1STVxS0c2T0xSUjUrTkVX?=
 =?utf-8?B?WnVOc01zaWZOQ3NmRGFQaXBGb05EOUFMOHRyQytXWkYxbGYvYm5lQ1kxVkJZ?=
 =?utf-8?B?Ym93RmptSFNhZjVHVVloRWlrSUdvMXI3V2dxSkxVbER3OWxlVG9JYzhiampB?=
 =?utf-8?B?Vk1rWVZJMldXL2xjb1pHZGhYelpJS3BrK3JubkxEWGFZNGhvQm4yK215S0x0?=
 =?utf-8?B?UmNURHoxV25oeFZVbXlyRFZUcUQ4TTFmQTFxbnpWbjRHd0g3eGlOZnNLOGlC?=
 =?utf-8?B?V0ZsdnZaZTgySWN0T0IxeWxIVSt2YXArTkdCRTNDSlEyVjBYVEhPTk4va1RJ?=
 =?utf-8?B?VlhPV2dNbkZKbUc1dG5RVjgwZTRyRytZenY5VVZUV0JrYVI3WHRqMHl5eXZh?=
 =?utf-8?B?cHc0OTJwTlVUWkJuM3lWdXdIN3VPVC9VcmphWDUvYUsweGNOSHNBaUErR2Rk?=
 =?utf-8?B?NytuOEQrd1RVQlBLcURCeFJ2N0ZkTWE3TDM4ZWRYMTVMSHBHTVF4YWxTZ2tq?=
 =?utf-8?B?UmN4M1VMRTVEYndvVm9TaDI4aEdTdWR2SDZWUzhJTzFlT3hzUzdxYUllMGwx?=
 =?utf-8?B?dmJNczVvRHlZRDQrODBhZkJqS3hTSEdOb2xQUHdlZzVFamg0b2RqeEZzS0Q4?=
 =?utf-8?B?bElqRXphSlJTNlVUODV3YnlwWE9VcHluaEVpd3kya0dOVmNLSE9vMlpRMlF3?=
 =?utf-8?B?QlIrTkwyZHMvQ0VRME1ldEcvSzZFNVNGV3JCQms0U0xhNjFmVVBSd3NHUzg0?=
 =?utf-8?B?enJJUUhRSjNVb1IreUlpbWw4eDdTOGJOQUtZZU1FMWxjWDJaZkJadWU0S2RB?=
 =?utf-8?B?SU5SaFdoT0dCblRnTDVncUNpdysvY2FJMFdLcTBuYysybnpDczRDNHJlSERK?=
 =?utf-8?B?SHdiODB0U2t4L2FzejRhYkYzVG5vQVEzWks5eHZaTzc0SnNVeVFJUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 87facbe0-32a3-4e9a-4040-08df600ebb6b
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 09:34:09.9553
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xK+l8vbJd9dHV56V4neaPZYLMCFNbPZKBNsTBpxnSeeCelZL17K8J5/TzwOD0lqNd30VEyxfL0E/dY/Q8FiRgw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PRAPR10MB5251
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 09:34:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253557

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogUmljaGFyZCBQdXJkaWUg
dmlhIG9wZW5lbWJlZGRlZC1jb3JlDQo+IDxyaWNoYXJkLnB1cmRpZT1saW51eGZvdW5kYXRpb24u
b3JnQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+DQo+IFNlbnQ6IFNhdHVyZGF5LCBEZWNlbWJlciAx
OSwgMjAyNiAxMjozNCBQTQ0KPiBUbzogcGV0ZXIua2plbGxlcnN0ZWR0QGF4aXMuY29tOyBPRSBD
b3JlIChvcGVuZW1iZWRkZWQtDQo+IGNvcmVAbGlzdHMub3BlbmVtYmVkZGVkLm9yZykgPG9wZW5l
bWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+DQo+IFN1YmplY3Q6IFJlOiBbT0Ut
Y29yZV0gQWRkaW5nIHNzaCBhbmQgb3RoZXIgZmV0Y2hlciBhcHBsaWNhdGlvbnMgdG8NCj4gUkVD
SVBFX0hPU1RUT09MUyBkb2VzIG5vdCB3b3JrIGFzIGludGVuZGVkDQo+IA0KPiBPbiBGcmksIDIw
MjYtMTItMTggYXQgMDE6MDIgKzAwMDAsIFBldGVyIEtqZWxsZXJzdGVkdCB2aWEgb3BlbmVtYmVk
ZGVkLWNvcmUgd3JvdGU6DQo+ID4gSW4gYSBuZXcgYnVpbGQgZGlyZWN0b3J5LCBJIGdldCBlcnJv
cnMgbGlrZSB0aGlzIGR1cmluZyByZWNpcGUgcGFyc2luZw0KPiA+IGZvciBhbGwgcmVjaXBlcyB0
aGF0IHVzZSBzc2ggdG8gZmV0Y2ggZnJvbSBHaXQ6DQo+ID4NCj4gPiDCoCBXQVJOSU5HOiAuLi4v
cmVjaXBlcy1kZXZ0b29scy9oZWxsby9oZWxsb18wLjMuNi5iYjogRXhjZXB0aW9uIGR1cmluZw0K
PiA+IMKgwqDCoCBidWlsZF9kZXBlbmRlbmNpZXMgZm9yIGZldGNoZXJfaGFzaGVzX2R1bW15ZnVu
YzoNCj4gPiDCoMKgwqAgRXhwYW5zaW9uRXJyb3IoJ2ZldGNoZXJfaGFzaGVzX2R1bW15ZnVuY1t2
YXJkZXB2YWx1ZV0nLA0KPiA+IMKgwqDCoCAnJHtAYmIuZmV0Y2guZ2V0X2hhc2h2YWx1ZShkKX0n
LCBGZXRjaEVycm9yKCJGZXRjaCBjb21tYW5kIFsnZ2l0JywNCj4gPiDCoMKgwqAgJy1jJywgJ2dj
LmF1dG9EZXRhY2g9ZmFsc2UnLCAnLWMnLCAnY29yZS5wYWdlcj1jYXQnLCAnLWMnLA0KPiA+IMKg
wqDCoCAnc2FmZS5iYXJlUmVwb3NpdG9yeT1hbGwnLCAnLWMnLCAnY2xvbmUuZGVmYXVsdFJlbW90
ZU5hbWU9b3JpZ2luJywNCj4gPiDCoMKgwqAgJ2xzLXJlbW90ZScsICdzc2g6Ly9naXQuZXhhbXBs
ZS5jb20vYXBwcy9leGFtcGxlcy9oZWxsby5naXQnXSBmYWlsZWQNCj4gPiDCoMKgwqAgd2l0aCBl
eGl0IGNvZGUgMTI4LCBvdXRwdXQ6XG5lcnJvcjogY2Fubm90IHJ1biBzc2g6IE5vIHN1Y2ggZmls
ZSBvcg0KPiA+IMKgwqDCoCBkaXJlY3RvcnlcbmZhdGFsOiB1bmFibGUgdG8gZm9ya1xuIiwgTm9u
ZSkpDQo+ID4gwqAgV0FSTklORzogLi4uL3JlY2lwZXMtZGV2dG9vbHMvaGVsbG8vaGVsbG9fMC4z
LjYuYmI6IEVycm9yIGR1cmluZw0KPiA+IMKgwqDCoCBmaW5hbGlzZSBvZiAuLi4vcmVjaXBlcy1k
ZXZ0b29scy9oZWxsby9oZWxsb18wLjMuNi5iYg0KPiA+IMKgIEVSUk9SOiBFeHBhbnNpb25FcnJv
ciBkdXJpbmcgcGFyc2luZw0KPiA+IMKgwqDCoCAuLi4vcmVjaXBlcy1kZXZ0b29scy9oZWxsby9o
ZWxsb18wLjMuNi5iYg0KPiA+IMKgIGJiLmRhdGFfc21hcnQuRXhwYW5zaW9uRXJyb3I6IEZhaWx1
cmUgZXhwYW5kaW5nIHZhcmlhYmxlDQo+ID4gwqDCoMKgIGZldGNoZXJfaGFzaGVzX2R1bW15ZnVu
Y1t2YXJkZXB2YWx1ZV0sIGV4cHJlc3Npb24gd2FzDQo+ID4gwqDCoMKgICR7QGJiLmZldGNoLmdl
dF9oYXNodmFsdWUoZCl9IHdoaWNoIHRyaWdnZXJlZCBleGNlcHRpb24gRmV0Y2hFcnJvcjoNCj4g
PiDCoMKgwqAgRmV0Y2hlciBmYWlsdXJlOiBGZXRjaCBjb21tYW5kIFsnZ2l0JywgJy1jJywgJ2dj
LmF1dG9EZXRhY2g9ZmFsc2UnLA0KPiA+IMKgwqDCoCAnLWMnLCAnY29yZS5wYWdlcj1jYXQnLCAn
LWMnLCAnc2FmZS5iYXJlUmVwb3NpdG9yeT1hbGwnLCAnLWMnLA0KPiA+IMKgwqDCoCAnY2xvbmUu
ZGVmYXVsdFJlbW90ZU5hbWU9b3JpZ2luJywgJ2xzLXJlbW90ZScsDQo+ID4gwqDCoMKgICdzc2g6
Ly9naXQuZXhhbXBsZS5jb20vYXBwcy9leGFtcGxlcy9oZWxsby5naXQnXSBmYWlsZWQgd2l0aCBl
eGl0DQo+ID4gwqDCoMKgIGNvZGUgMTI4LCBvdXRwdXQ6DQo+ID4gwqAgZXJyb3I6IGNhbm5vdCBy
dW4gc3NoOiBObyBzdWNoIGZpbGUgb3IgZGlyZWN0b3J5DQo+ID4gwqAgZmF0YWw6IHVuYWJsZSB0
byBmb3JrDQo+ID4NCj4gPiDCoCBUaGUgdmFyaWFibGUgZGVwZW5kZW5jeSBjaGFpbiBmb3IgdGhl
IGZhaWx1cmUgaXM6DQo+ID4gwqDCoMKgIGZldGNoZXJfaGFzaGVzX2R1bW15ZnVuY1t2YXJkZXB2
YWx1ZV0NCj4gPg0KPiA+IMKgIEVSUk9SOiBQYXJzaW5nIGhhbHRlZCBkdWUgdG8gZXJyb3JzLCBz
ZWUgZXJyb3IgbWVzc2FnZXMgYWJvdmUNCj4gPg0KPiA+IFRoZSBwcm9ibGVtIGlzIHRoYXQgd2hl
biBiYi5mZXRjaC5nZXRfaGFzaHZhbHVlKCkgaXMgY2FsbGVkLCB0aGUNCj4gPiByZWNpcGUgaG9z
dHRvb2xzIGRpcmVjdG9yaWVzIGhhdmUgbm90IGJlZW4gc2V0dXAgeWV0Lg0KPiANCj4gSSBkaWQg
d29uZGVyIHdoYXQga2luZCBvZiBjb3JuZXIgY2FzZXMgd2UgbWlnaHQgaGl0IG9uIHRoaXMgb25l
Lg0KPiANCj4gc3NoIG1pZ2h0IGJlIHNwZWNpYWwgZW5vdWdoIHdlIGNvdWxkIHB1dCBpdCBiYWNr
IGludG8gSE9TVFRPT0xTX05PTkZBVEFMLi4uDQo+IA0KPiBXaGVuIHdlICprbm93KiBpdCB3aWxs
IGJlIG5lZWRlZCwgZ2V0dGluZyBwcm9wZXIgZXJyb3JzIGlzIHN0aWxsIGdvb2QNCj4gc28gSSdt
IG5vdCBzdXJlIEkgcmVncmV0IHRha2luZyBpdCBvdXQgYW5kIGltcHJvdmluZyB0aGluZ3MgdGhv
dWdoLg0KPiANCj4gQ2hlZXJzLA0KPiANCj4gUmljaGFyZA0KDQpJIGp1c3QgaGl0IGFkZGl0aW9u
YWwgcHJvYmxlbSByZWxhdGVkIHRvIHRoaXMuDQoNCldlIHVzZSBnbG9iYWwgImdpdCBpbnN0ZWFk
T2YiIHRvIGNvbnZlcnQgaHR0cHMgdG8gc3NoIGZvciBnaXQgYWNjZXNzLg0KV2UgaGF2ZSAyIGdv
b2QgcmVhc29ucyBmb3IgaXQgLSBhdm9pZGluZyBnaXRodWIvZ2l0bGFiIHVuYXV0aGVudGljYXRl
ZCBwdWJsaWMgcmVwbyByYXRlIGxpbWl0cyBhbmQgaGFuZGxpbmcgZGlmZmVyZW5jZXMgYmV0d2Vl
biBkZXZlbG9wZXIgYW5kIENJIGdpdCBhdXRoIGZvciBwcml2YXRlIHJlcG9zLg0KDQpTaW5jZSB0
aGUgcmVjaXBlIGRvZXMgbm90IGRlY2xhcmUgc3NoIHByb3RvY29sLCBzc2ggaXMgbm90IGFkZGVk
IHRvIGhvc3R0b29scyBhbmQgZG9fZmV0Y2ggKG9yIGFscmVhZHkgcGFyc2luZyBpbiBjYXNlIG9m
IEFVVE9SRVYpIGZhaWxzLg0KQWRkaW5nIHNzaCB0byBIT1NUVE9PTFMgd29ya3MgYnV0IGlzIHN1
Yi1vcHRpbWFsIGJlY2F1c2UgaXQgbW9kaWZpZXMgc3N0YXRlIGhhc2hlcyBhbmQgdGh1cyBwcmV2
ZW50cyB1c2luZyBDRE4gc3N0YXRlIGJ1aWxkIGFjY2VsZXJhdGlvbi4NCg0KUGV0ZXINCg==
