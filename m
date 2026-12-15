Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.29])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.101460.1797346059660628792
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 06:47:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@nokia.com header.s=selector1 header.b=BCaRsLzc;
 spf=permerror, err=parse error for token &{10 18 %{i}._ip.%{h}._ehlo.%{d}._spf.vali.email}: invalid domain name (domain: nokia.com, ip: 40.107.130.29, mailfrom: jakub.szczudlo@nokia.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sj/LDg3jPgkhSdQVuQ94DO6x0WBqOJmP5GZ2sCjyGmaH5QDLr78CSk4az7jb/SFO0wpvsyh9tRN+cav2U9weLR+64SKs5fRBoCjkl6djQ8FPeEZXw3/N5XzpEw9xWQoJy52Mj65KfZGgUXqwIzPVZkmpv8jWbV2EeKs5n6AALtAq21gegx5/I0pji8oPESSeTy9gj8zwt3vYJco4y1GkWmY3BKWf3KtggIRLMgym3opxRGZcB/VFx0Wge030rLFjp2ShA8Hw7OOOxT78abc9var3FeMzXzHCHd+Dxa0v1b0w0n2a+Tw6cLQKBvZg9WAi0GtWpNtTziS2r2XZ/H5HLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cdPQxqQa2BKmVo0063uvFUuR+EUtfKi63HA9bkUDxj8=;
 b=Sy5QM05EcBoNUn61iffwHWewiwlTkikdByYL/FsVVXWnUXzmwdWSBTsnfiTlFmZr+LvDVXbPBR48tvYmDGrDs7OeyykLYbMOVBMXCN2sbKEW8dd9N9YJ0pdyXq4REo3kCZXhS4iHLreB+1/Vm236yTvVYKjrOG0FnyBRid48j83b+NwMueGCp2djaECIuspj1eGR2qcV4wQPFYjERf1IHjUyhVFiwGtQHNywFk2vVPnC34iPhil8iUYJon5MjJdQGINb7og+qXqzh7iSAYkp7SXaLrQpi+4nG+J3qHw/8Y/9EhE6jg3oJ9wXk7d+0eM6ru/by819JeYbKkqZRnm1Fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cdPQxqQa2BKmVo0063uvFUuR+EUtfKi63HA9bkUDxj8=;
 b=BCaRsLzc+q6p5yjO0Eyh4W0Rznv0WnBwxr7EcR73Sm0A9GVK3PBpWpuijXh999dobWpdQizbwt5sxkGg785QIq44oHkHmZsLYZG4lZ70TpvwSwmI7Nu/3m5mTrim/n7wuFGMqTG3ecSymMdB5IjiW521uCplta5WgZaKLtSo/Ih63Y+FEfigWW/JONh8rQNgafJBA8bxULawm7DVGW0mH7UQIxc1ru2HhztXoKTcttrA1JnYOBguGuLAsVXRWHQcjwoDuP4K6ha92jjmyA5Tjt2lrFZhDW7Ftm2PDSsGxXaT44YJxU+xBBQB1M8u1MDqtPXsKRhFWF3VKqVF7m+MpA==
Received: from GV2PR07MB11919.eurprd07.prod.outlook.com
 (2603:10a6:150:357::20) by GV4PR07MB11315.eurprd07.prod.outlook.com with HTTP
 via P2P; Tue, 15 Dec 2026 14:47:35 +0000
Received: from GV2PR07MB11919.eurprd07.prod.outlook.com
 ([fe80::159a:9a82:1362:e680]) by GV2PR07MB11919.eurprd07.prod.outlook.com
 ([fe80::159a:9a82:1362:e680%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 14:47:35 +0000
From: "Jakub Szczudlo (Nokia)" <jakub.szczudlo@nokia.com>
To: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
CC: "yoann.congal@smile.fr" <yoann.congal@smile.fr>, "Jakub Szczudlo (Nokia)"
	<jakub.szczudlo@nokia.com>
Subject: [PATCH] sqlite3: set status for CVE-2026-50812, CVE-2026-50813
Thread-Topic: [PATCH] sqlite3: set status for CVE-2026-50812, CVE-2026-50813
Thread-Index: AQHdjKM50FlCEA7zDEyLEezCbbUxWg==
Date: Tue, 15 Dec 2026 14:47:35 +0000
Message-ID: <20261215144734.4771-1-jakub.szczudlo@nokia.com>
Accept-Language: en-US, en-150
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
x-ms-traffictypediagnostic: GV2PR07MB11919:EE_|GV4PR07MB11315:EE_
x-ms-publictraffictype: Email
client-request-id: f679f558-3865-4535-bc7d-61c26494f8ab
request-id: 89dc6dea-2bee-458f-d58a-08df5aba5b95
x-ms-office365-filtering-correlation-id: 89dc6dea-2bee-458f-d58a-08df5aba5b95
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|18002099003|38070700021|10067099003|261009223027099003|261102123227099003|261021121427099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|11063799006|56012099006;
x-microsoft-antispam-message-info: HTy0de136gdizi6otyFYVxhQNxMbMOuWBs2tEuTglXadlhXkDM+oGZ1GP4bL9fMaZhqhyIcLemHD8rT2+maDbdQVkel5LKOAs5QtF+7uo0DrkFQHYAVrbaqyEMgvzKi2PIzyjajvcGXes3I6kmfmzCntUb4oAdEpg7jkEavpT8C2rsajVjDHTCmaCrw0RseQS46EsFKTEzVInpe0jooQY+weZSw6hJEDmt2u062qkffBNhYQwo5LYIaAOrXPI/1ffD9pwcaQLG4qvltqIYNnCulkVVp2mVn6wBl1ub/wDHAZa97GbKSI8DliD8iHX+Qa3SUpPvLTb7Mo4StZIRognRKtf9OIsQmPjXpGpc2OlhfcaLZnQWJ/sGug4JbruYq7v3a9bX2wg7GF1ITEefOci3AvwYUnydbqJNkrAy9AEQTrxVk0khpTUcyiIV+cdlzAmd9QnKChqQVphQ2JgUSiBcZv6y6lw0vdzc20WYlpaCsYKvWy69Q8UBppG6LAgGeTXTsAIESxMWXPBdWdSIA3/hAiE0JFOLe9hpyg/c6weIali7C4REl84Lw81zpc6xqFwTjVrM0/0HFNBX2nNZqkEH30IOhpE0yihMCObO3Lw9FbkhGg+WeHdaKjLzhBOB14xCzVVQjew2Xw/U0IY9DkE6rRv+4RlMHfna9F3NL+xmu0sCOU8kPvP502B+2QKvcXHK1OnwXRdZkdRpJtn9FN8X6GeHZ6HlO6/zSMJqbrBc8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(38070700021)(10067099003)(261009223027099003)(261102123227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?G+zUD2LPICeQd/uHqsDugexqa1YTKbmiO6Hy12ouShtkx9PqtIk8vxyK2+?=
 =?iso-8859-1?Q?TMRLlgUlnQbADmkYQymbzTqTqXMYj07x6C9n10WFSyqySxRGSvv6y3Unrr?=
 =?iso-8859-1?Q?HdTZRyxMVwS5IKZ5+9JWNKPTPJ4k3rydvFF66V5L9YlfSEKXee5ktz0NDM?=
 =?iso-8859-1?Q?SMCzHmNfVcC3NuncBZjAEdkaHkm737KsRe7w0WwOg/8hrASiWO9QmgUoSo?=
 =?iso-8859-1?Q?M4NUDQuPv2ss7VBjcTKw0QtkV6UfJZuYaOY5LSFp5R/99vlTEeZLZKxeN5?=
 =?iso-8859-1?Q?AwiR1jXQ6cCzJufbpT2r/5s5HLKImuw24WLZt3/jKWI/7vGlJmOSKYcAlt?=
 =?iso-8859-1?Q?4QrTJDXiwOMwZNpaYSz1MTMePnOPgWfUYPw8JIlschh9zWA99EwCBs8uZT?=
 =?iso-8859-1?Q?SHfsOV8QF4evWdmLcmxejM/P7Yi8/gFYtxjOu81ccF5CQ8W4nmouHyN9jl?=
 =?iso-8859-1?Q?qKcOMKUWTrmc3WUEH0P5K0KGql9XA/GC49Gx6o41dzQ6IS+C5PbA666M9S?=
 =?iso-8859-1?Q?8WRo4NYG/K/betjqEeZkIzz2q3kpFCEN/EwbYn19rPXaWLst5ymUutlIlt?=
 =?iso-8859-1?Q?T573+oPQVdjiMi5F9vNCBVhmKVrXdYBmfEDVZ8GrPj9jhc42/3KhvFp3Tq?=
 =?iso-8859-1?Q?P6/NGkkz7Xm3NuHZlV5vfwlY/NRoLRmXz+hXKCyqPNmeFA3Ols4DzNREVe?=
 =?iso-8859-1?Q?lW3Xg5zh1bViaAlDEDNKjjZk1ymR+JqvQ+vF0aNEyxoqSGmnhQd5skDvmi?=
 =?iso-8859-1?Q?uLhlWMCbzjXE7aFRaMSCL8TzmDaMYimgziH91i2I7byFsCL51gVKpKq6fG?=
 =?iso-8859-1?Q?Soi0czQR/ke+MLSK3+vy+d0HuhiOj26vNCqc8n5OoZzacpZkq+eaRWr6W1?=
 =?iso-8859-1?Q?rh/9Kj0xAIEel60GmoNr1QoZ4C4LAXue1UdUKWyzlE21jJ/pKHn/QaXBti?=
 =?iso-8859-1?Q?TlGwGR+MICaZj8pCxh2ClbnaXUDrPbrCmY2GzZthb4yXYmcnCz/8sbpAQL?=
 =?iso-8859-1?Q?iVRIuP7lOk9ActkMA8/6oRRjQLmBv8DofpCDAEdrj2sVUb5f4QvL2U/ct3?=
 =?iso-8859-1?Q?SMjulR/EM9wl0Xwc6tAZ/r3csdGpL0IA3FDwIQ/n6AsSMMQwCTvJYSdTBt?=
 =?iso-8859-1?Q?MhdYGd4HPnUB1HJNm809wYEAE8dT0UCv/ztYEgL+WGFRQNA/OQzu7X+8zz?=
 =?iso-8859-1?Q?/kjlFmdvyQ+nYGK1ltc5a+2JXZSaFwqawg0JbnNsVnoJV4WtVBGDtnZTlR?=
 =?iso-8859-1?Q?XKV1gmnvb6cARgh5f2ajIEuY4b/NnNVZaK+a6lfMerLqghhtBb7Y7JeW2X?=
 =?iso-8859-1?Q?1ozHD0QHS7TuzOsb++pz/S5uvcWSzW7Conii2zo87BJW+VAb9mvFzL2QpA?=
 =?iso-8859-1?Q?6GAPrYkF/oq0pg7B4C6jEAYaKKntws2kfRY0xzOluWAcyDCPMFbayBdxki?=
 =?iso-8859-1?Q?unyeqoMMQqrWieqFaOCG7vff+aE+YLckndPNBQiEDpE79iz3SICBBXZELF?=
 =?iso-8859-1?Q?AWNBDmAGUOJmqAduCVTcX8IlIDP7aeqe33C3muVonBhUlZKfKyBRjs8y3p?=
 =?iso-8859-1?Q?31sMtyQcilfrGGfqVoI2Ppd1IrL4z742lwwYznFvU2Y84Bltan23ENrQIr?=
 =?iso-8859-1?Q?EPVmci/QSspVwbtTJutUIH8qGExkp70Oml0dQ7uCElBt9vTZ/vzf6ihTYD?=
 =?iso-8859-1?Q?KMcgxIjg4JzMlRDBTKr6qqrK4LFQUWv8/ncM1pL+tO64XLzLcWP+akHe4K?=
 =?iso-8859-1?Q?HIxWRO1V1OeZdaSj5D1QtSndLk/ieKe9sqlQmZFBYXNeQELtCghfVDLKJz?=
 =?iso-8859-1?Q?DB9ooF7fGw=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV2PR07MB11919.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 89dc6dea-2bee-458f-d58a-08df5aba5b95
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 14:47:35.6404
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: TZUdz9hmjPnlHaLRrIInCUzycgwGMd1k/uuO8K3yj5eOC25A/kje9RWOJNSFaCfwg7eI8tHNSHAedsZFOe+sCTZnSa4nIQYpg2cdQfy6Of8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR07MB11315
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 14:47:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252903

Set status for CVE-2026-50812 and CVE-2026-50813 as they are already fixed

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-50812
  https://nvd.nist.gov/vuln/detail/CVE-2026-50813

Upstream fixes:
  https://github.com/sqlite/sqlite/commit/b869ed6b067d623cb1383549f2a18aa35=
508385d
  https://github.com/sqlite/sqlite/commit/c597ed79d1bd03f57198d10d1f431adda=
293cf2e

Signed-off-by: Jakub Szczudlo <jakub.szczudlo@nokia.com>
---
 meta/recipes-support/sqlite/sqlite3_3.55.0.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta/recipes-support/sqlite/sqlite3_3.55.0.bb b/meta/recipes-s=
upport/sqlite/sqlite3_3.55.0.bb
index db869255c1..134d876e4d 100644
--- a/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
+++ b/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
@@ -96,3 +96,6 @@ do_install() {
 }
=20
 BBCLASSEXTEND =3D "native nativesdk"
+
+CVE_STATUS[CVE-2026-50812] =3D "fixed-version: fixed in version 3.53.2"
+CVE_STATUS[CVE-2026-50813] =3D "fixed-version: fixed in version 3.54.0"
--=20
2.45.0

