Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.58])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15196.1796744717816866889
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 07:45:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=IET8WpZg;
 spf=pass (domain: siemens.com, ip: 40.107.159.58, mailfrom: peter.marko@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PBoszK2JU2L4rH57NFNMOER+OU7SKHbU3WrjNtOFAaFvyjrfs52NmjXQJpvhqRu0Yga088b27Y9kCSnwkLtNfl/dJD++W12tQvZ68pr7dQmdw9ul/HDyDvBDCUyFC98V343Ot+Ci11UaFIqVRTsbXVdFWEuIJHe1jkf3+H0mYHrk0KTtupz67mza0fQElR1pKFvGNZNOocYrrthd6GWzf2Gyuzg0ubMneFpDpopJ7bAcuOntDR5VpApJd7M4GjNtO6rkEvKoEhKaRLPqIy67KOA+UbVY1x7AhIt7Vumic7UOafmTvnfC8Px0vnLVOxKDelsfy+djXvBCeTc5Slo4wA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t7xFirHXUYPmPkS+cVsSpkhOi+QlrFv8VG9+XdwYM4Y=;
 b=qysH133CklhXSykA/m+Aw5lOyL8pE9oiows/E/HsOwd/S5/GMZecA+E0fF9EAh9P53P81e6gCnVxV3N2bj4nckmsskcKJHAKV03OhKy4985AsA8Lf8E/NQj2fMRK4p8Dt88C0qXNs0/JIJkdnC1oj+nRAZWvvB1xFwRMPXmILsMje+dSxR+mr/q7liYxHmRTvBoHLeRo7hX2nkL4jsT/QbDY4PLFbjhqMuyiKoJA3YC1R+wp2QZmmKeW8IecUb4YD5QDYymiuh6JPbbOeuBLz+iu05NaPqmd5+e+Q7nGBAVpp8Y6XHUbZ1BZxzhHcM4k8kenxsK0zCBZHhUPkFLOkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t7xFirHXUYPmPkS+cVsSpkhOi+QlrFv8VG9+XdwYM4Y=;
 b=IET8WpZgHt4BSnhDTy/Y7xTOH2GaN0A/YT/wt0BFArT51UtPHyV26BE7qa+BHuPWKBJcY2KVkTzsBTi8yeYiWUtHND7nRZsgHJyM0FaoqKqoIULd1+dAsd5rQojznmenknJMEavi8xBMFRoSMKCef67LilDT6nkg3vCqfTx7XixAXle4e2HnbiHNnl3Dl9m55T5linFsD8OJRzyQjrZfiG4xFXDcGOuWQZZNuqzX0HZTetJIpMQbJP4s+s56cCZ55Nw25Dty/PhRo/1tdq1zuQTzRzGef3R32uvjHc9rwhGmVxjhr9Vbh481EIQbqZ9e/YtcaZlCP1Kl+G60wLLthA==
Received: from AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:420::16)
 by AS8PR10MB8014.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 15:45:13 +0000
Received: from AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a905:57e5:8858:d008]) by AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a905:57e5:8858:d008%6]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:45:13 +0000
From: "Marko, Peter" <Peter.Marko@siemens.com>
To: "bastien.jauny@smile.fr" <bastien.jauny@smile.fr>,
	"Harish.Sadineni@windriver.com" <Harish.Sadineni@windriver.com>,
	"openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
CC: "Sundeep.Kokkonda@windriver.com" <Sundeep.Kokkonda@windriver.com>
Subject: RE: [OE-core] [wrynose][PATCH] gcc: Fix for CVE-2026-115456
Thread-Topic: [OE-core] [wrynose][PATCH] gcc: Fix for CVE-2026-115456
Thread-Index: AQHde+2gpMHhXJh030mHBk+BQ0NJKbdTVmGAgAAHFqA=
Date: Tue, 8 Dec 2026 15:45:13 +0000
Message-ID: <AS8PR10MB5073B251EAF412A594929A95FD562@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
References: <20261124082639.4060759-1-Harish.Sadineni@windriver.com>
 <DNFG8I407IB8.16T9S3XE231CO@smile.fr>
In-Reply-To: <DNFG8I407IB8.16T9S3XE231CO@smile.fr>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ActionId=11a4ab53-0462-40dd-bc99-4b0488bdf9d2;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ContentBits=0;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Enabled=true;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Method=Standard;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Name=restricted;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SetDate=2026-12-08T15:41:58Z;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SiteId=38ae3bcd-9579-4fd4-adda-b42e1495d55a;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB5073:EE_|AS8PR10MB8014:EE_
x-ms-publictraffictype: Email
client-request-id: 1f29c74e-28e4-4161-ac03-a0a370255af6
request-id: 672d3a70-f7db-448a-2f49-08df55423fca
x-ms-office365-filtering-correlation-id: 672d3a70-f7db-448a-2f49-08df55423fca
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|55112099003|38070700021|56012099006|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261102123227099003|261026121527099003|10067099003|261009223027099003|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info: pgCHgsq4sEs3nFEzLY5lni//1KEI0nOE/bZZ9j5vH3aeUw1zo9863kFWzLyD1U77gk6BSsSZ6b/eSCwV3AqZb1yQUSTwqbZR9YFZ/nDunnxFClKbZITMRW1uRqlw8eByE9aWH0tX4kTa+tvPT0Il8FbynkIMjN3MY8web86HCqrWOVbAnMOn818Y18pJWzrbErJo28q332GBfDKvEPGu10Wa0+VH2HYR6UiUMX/937gBuEesaM2MdBj2TM/pPKsfNpCgxMzg5rYB3/5JjE0xFpdyHdeiO3cxjRt3AXRUq9a5SvZxP4VxWHdWXOGirEf+bJuRuJuPg7Jf2U1ahoiYPfdV4FKh1oVgnr86Q7o55hXVFE5iTuYJCynSxoWr+QFv5Fn7DksxRx5fbcoLRNI5tLIx4zhNiKbt0Z+2VLN/gdpvDo3e+TwGiPfPHuEfuVNVH0hfdb8a5y8MovagGPytSRfurg9Bl6MavaEG3NBtmrjmmbf/Wg+kl8GzbHLmgJjN2sisZO2Syhzsz9rhgIlgZ6LTlLwoiJRfuFljZ6my2CEpif/RIAJDs4udGZahnvld2vKu9WG7h2iI1r1KfTozEGN6/25T6gskxuermnn9wRwHxngoeKjWpu0rGeaJPdCJ/FdW/yARoljiRyKyNQD5XsZZPcdVXlvoiiW1lZsuQSE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(55112099003)(38070700021)(56012099006)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261026121527099003)(10067099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Z2JOamx4UzJRQ2JhczkxT1hDZGFiWENVQVc0ckhWcUdhc3BHdmN6ZVI3Q2V3?=
 =?utf-8?B?R2pmNFF3eWxvMVZBZEU0U0JwekdFZzNmL05naitTemVBclgrckU1cEw1OWdi?=
 =?utf-8?B?R1J5cjhvNUo0Y3NWaDZwK0hEa250b01HQkVnTll1V0QyZTI0djhpRzhDOVRJ?=
 =?utf-8?B?YWRlQVYydHhFOS9scFR6WWQ2ZitJZldrOTNnbHc1TWZCZDFzbXRIMUZidHpk?=
 =?utf-8?B?K2dwcGV5KzNsU3JmcS8xMVlSYllscEU2WG9FMmFUSkEyT09XNUw5SUFvK2FH?=
 =?utf-8?B?bHVTcG5Cd0g5VnlpTXVDbHh1VURJWTVpZGsrVCsrZE9hc1drYko1TGFKRkRx?=
 =?utf-8?B?RHZxbFZ5em95L2dtS2tUc1d2S1pLaHN5TUYwZFF5anJBZldsbHo5QnIwdlNu?=
 =?utf-8?B?ekJVbVZoWGRYdHlzTm1SS2N4MW00WXpIWVVJWUkyUGZVcDRMeXc1MXdvL09y?=
 =?utf-8?B?clh6WEdWQnduT3N5Uy9PUDhVdDNOZWpnbHNuSWgyaDFqaDFPRUR2TXRKRHBu?=
 =?utf-8?B?MThlVk9HU1FmdkNJajdkdHRpUWl3WXlXU01jOFJaSk5YZ0x4WktWKzU4bng5?=
 =?utf-8?B?TUUxYTRjYTVWcnF4NzZkVFhiV0k5RGtqdUlLZUV4Y2NzaXRQekpKTy9jWVUz?=
 =?utf-8?B?UzViWFlvbVhFdDRCSHoreTNsTjJ3clZucmJkbjBad1dWd3FBQ3FQNkZjWHNM?=
 =?utf-8?B?K3lyRnFBb2MzVFZWNmtpVk0veGViYzRYWVRSSTMyQnBwZzJMNDIySUR6MDdK?=
 =?utf-8?B?aU02MjVUYlZaSmMzV1VqNHRTeVdxNE1ZWmVmb3JQWm9PcEgwODJ3RWhreEcr?=
 =?utf-8?B?T2tIalQreDNXaGdDUFZPOTBBaXdLeUtMSWJibHpYd3BMdmRJSjg1SUQwNWpk?=
 =?utf-8?B?UzNrYXBPU2x2OUQ1Ung2NklMTm5HdVgrVWxpN0c1N0RkTmxsZ1UyU3dQdE5m?=
 =?utf-8?B?ckFZbUU4MWc2ZXRoQ0FuMDFWSVM0am14SVkvNHA0WDBWSkwyR1E0dDdQVk5k?=
 =?utf-8?B?SDNxSVFsek13Mlp4dVJTTWNpMyt2VzdZWitSZHNDUXJ1NGtOWFZjNDhOV1Rq?=
 =?utf-8?B?MzNMdmVndWUzM296aXQrMG5LdTRmZ0thTnZ5SVgzLzIvYnhaM2JiRjZCUllQ?=
 =?utf-8?B?enBLczFNaURic1pVb1J4VkU0Qjd3ZnVycDMzd1lKL1ZjeGQra0R1eFdDbXV0?=
 =?utf-8?B?Znp1K2VxYSsxSmRzeCttYkZVSlBnYlFUMlJxQUJ0WDdXQjkrM2NHcHdFcHJ1?=
 =?utf-8?B?MkxIS2JFazFyamNHZktvOFdKOHpnVkZxWTgvVVBiUHpWMVRZSmlwU3ZCWnhm?=
 =?utf-8?B?MmlnbGhVZDFvOWNXNW00ZmpjRUFMZkRLVnZITHREY3Q3aHZQcDFFVGhveDkw?=
 =?utf-8?B?QS9EVlV2eDZkQzdySzFwOWlvMnJ6N3ZYMlVvNDJhNjNYOGEyTWhZeDdYc0xO?=
 =?utf-8?B?V3NxMUdnTXF2Z1NhUStIK1R6OS9IaTE1YzhLYS9TSnFLUjdQY0liTEhpV3VN?=
 =?utf-8?B?TitjWFZSdklSL0Ewb1VvSmhPMTVHQXRaUXF5ekR2blVYQnFHVlhzNmwxOTZJ?=
 =?utf-8?B?NTVrdHREbzJSUHFHTzFveVFuRWdLYndsT0ZKcGg3V3V5OU5xK1JEdjhGVDcr?=
 =?utf-8?B?aGNVZGNiVVN6UFVJbDIzOUdQSDBHWWV3WnhneGduNHMrMi9PUWs4SWtSN1NT?=
 =?utf-8?B?RVVIUWFreEd1NEVEMERGM2xlZkVHRTl4VGIrUlBBNDZvYS9hVHRuMXhkNmFB?=
 =?utf-8?B?ZGc4NS94dTFLb2RZUHc0SlRLbCtFYzNmTmJHWWdzYUN6U3hEbTFGVGMwbThN?=
 =?utf-8?B?S2NmWUZoczBBNTBucVIweG1kcHZvbW55NHZuK0tRd1kyQU4yRThMc2JBSXNP?=
 =?utf-8?B?WWhGS2svYlFTcTk4d2tBS3dpajhLOURqWWhISmQvTzBGY050eDduSERRaURI?=
 =?utf-8?B?TEJzVFNaZlVYUkVGVmJGV0hTUEg2ZmhkTnFaR1dCZzQ0R01KL01IRkpobkhR?=
 =?utf-8?B?cXVBVFExa1RHTm1YVnBHam5DWGZvcTNTNHNubG50Wm9zWFZnd0FUSkdIM0R5?=
 =?utf-8?B?OFJKWDE2a1hIK2M0eVgxdUdvOExkMTY4WHJEcG1LYVp5bDF5Wkp2WDBKMmFV?=
 =?utf-8?B?RUxWM1REYzJBSGVvNmZqR2FHcG45cGVKNnlpYzNReXI4RzFCbFpseFNSZFJh?=
 =?utf-8?B?YklReXY5TklqNFMwU1FubkE4S1B1MURiNjFhdVpUck9pdVJFWHBTV2h5S0FX?=
 =?utf-8?B?Q0gxVkQxcW9uODgwdytlaDhEbnc5U1FsT29GdWRtSWFrbm1lS1p5RWUyMEov?=
 =?utf-8?B?SXlsNFozcXhYbldpTG9OTW5zUndiR0dFUENIR0c1UWhHTDRuR0dlQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 672d3a70-f7db-448a-2f49-08df55423fca
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 15:45:13.5704
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Wi10lG3oHwSigXu+OPeKFOfFYoKO/dQHsFVliY4ffkeco4o0QxalJOjnkDZrO5ichdd5UMMGeIbMPr2wZBcmbQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB8014
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 15:45:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252295

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogQmFzdGllbiBKYXVueSB2
aWEgb3BlbmVtYmVkZGVkLWNvcmUNCj4gPGJhc3RpZW4uamF1bnk9c21pbGUuZnJAbGlzdHMub3Bl
bmVtYmVkZGVkLm9yZz4NCj4gU2VudDogVHVlc2RheSwgRGVjZW1iZXIgOCwgMjAyNiA0OjE3IFBN
DQo+IFRvOiBIYXJpc2guU2FkaW5lbmlAd2luZHJpdmVyLmNvbTsgb3BlbmVtYmVkZGVkLQ0KPiBj
b3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmcNCj4gQ2M6IFN1bmRlZXAuS29ra29uZGFAd2luZHJp
dmVyLmNvbQ0KPiBTdWJqZWN0OiBSZTogW09FLWNvcmVdIFt3cnlub3NlXVtQQVRDSF0gZ2NjOiBG
aXggZm9yIENWRS0yMDI2LTExNTQ1Ng0KPiANCj4gSGkgSGFyaXNoLA0KPiANCj4gT24gVHVlIE5v
diAyNCwgMjAyNiBhdCA5OjI2IEFNIENFVCwgU2FkaW5lbmksIEhhcmlzaCB2aWEgb3BlbmVtYmVk
ZGVkLWNvcmUNCj4gd3JvdGU6DQo+ID4gRnJvbTogSGFyaXNoIFNhZGluZW5pIDxIYXJpc2guU2Fk
aW5lbmlAd2luZHJpdmVyLmNvbT4NCj4gPg0KPiA+IGxpYnN0ZGMrKzogRml4IHN0ZDo6ZnJvbV9j
aGFycyB0byBub3QgcmVhZCBwYXN0IGVuZCBvZiBpbnB1dCBbUFIxMjc2NjZdDQo+ID4NCj4gPiBU
aGUgYnVnIHJlcG9ydCBwb2ludHMgb3V0IG9uZSBvdXQtb2YtYm91bmRzIHJlYWQgYW5kIHRoZSBz
ZWNvbmQgd2FzDQo+ID4gZm91bmQgYnkgYW4gTExNLiBUaGUgdGVzdGNhc2Ugd2FzIGdlbmVyYXRl
ZCBieSBhbiBMTE0uIFRoZSBjb2RlIGZpeGVzDQo+ID4gYXJlIGFydGlzYW5hbCBoYW5kd3JpdHRl
biBjb2RlLg0KPiA+DQo+ID4gUmVmZXJlbmNlczoNCj4gPiBodHRwczovL252ZC5uaXN0Lmdvdi92
dWxuL2RldGFpbC9jdmUtMjAyNi0xMTU0NTYNCj4gPiBodHRwczovL2J1Z3ppbGxhLnJlZGhhdC5j
b20vc2hvd19idWcuY2dpP2lkPTI1NjMwNDQNCj4gPg0KPiBodHRwczovL2djYy5nbnUub3JnL2Nn
aXQvZ2NjL2NvbW1pdC8/aWQ9ODE2YzFhMzljYTliNjU2YmEyZDAwMWM3YjZmYTQyMWViDQo+IGU0
NGIzYTANCj4gPg0KPiA+IFNpZ25lZC1vZmYtYnk6IEhhcmlzaCBTYWRpbmVuaSA8SGFyaXNoLlNh
ZGluZW5pQHdpbmRyaXZlci5jb20+DQo+ID4gLS0tDQo+ID4gIG1ldGEvcmVjaXBlcy1kZXZ0b29s
cy9nY2MvZ2NjLTE1LjMuaW5jICAgICAgICB8ICAgMSArDQo+ID4gIC4uLi9nY2MvZ2NjLzAwMzAt
Q1ZFLTIwMjYtMTE1NDU2LnBhdGNoICAgICAgICB8IDE0MSArKysrKysrKysrKysrKysrKysNCj4g
PiAgMiBmaWxlcyBjaGFuZ2VkLCAxNDIgaW5zZXJ0aW9ucygrKQ0KPiANCj4gRnJvbSB3aGF0IEkg
Y2FuIHNlZSBvbiB0aGUgTlZEIHJlcG9ydCwgd3J5bm9zZSB2ZXJzaW9uIG9mIGdjYyAoMTUuMy4w
KSBpcyBub3QNCj4gYWZmZWN0ZWQgYnkgdGhpcyBDVkUgKHZlcnNpb25zIHVwIHRvIDE1LjIuMSBh
cmUgdGhvdWdoKS4gQ2FuIHlvdSBkb3VibGUgY2hlY2s/DQoNClRoZSAxNS4yLjEtNy4zLmVsOF8x
MCBhbmQgc2ltaWxhciBzdHJpbmcgYXJlIHJlZGhhdCBwYXRjaGVkIHZlcnNpb25zLg0KVGhlcmUg
YXJlIGFsc28gc3RyaW5ncyBsaWtlIDE2LjIuMS0xLjQuZWw5Xzkgb3IgMTQuNC4xLTUuZWwxMF8z
IGJ1dCB0aG9zZSBoYXZlIG5vIG1lYW5pbmcgZm9yIHVwc3RyZWFtIG9yIFlvY3RvIGdjYy4NCg0K
UGV0ZXINCg0KDQo+IA0KPiBUaGFua3MsDQo+IC0tDQo+IEJhc3RpZW4gSmF1bnkNCj4gU21pbGUN
Cg0K
