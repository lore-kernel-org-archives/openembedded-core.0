Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.16])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9147.1796283635375934518
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:40:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=VrXYLkFI;
 spf=pass (domain: siemens.com, ip: 40.107.162.16, mailfrom: peter.marko@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pETXIwyG1guVPmryeq/czqrsxLBhNLYHcFQtRhibZZ/BBeH5ZXEGrxkP0wYmANMb+VBUrJtES/QeLvrS3vpk/NIJ52FBvC/GYy03maX6zbJ7wfgLodzOmlOIAZ6xI9KKtZHr6fcbOBPUrUaeS3DPO43Gy7O/6K6aKuUgzi5iy83hFDLby1IcvOeofAEj9wQu+b9X849pHbwSycvCXz1RvJsYXiDH/Ipn/R7fhOE8QdOS4LqG1aC0lKK0XupOK4GqgXof6GoHeaEe3RazMbB3LnKGbSLA8EK8MWDK0KJHmvvCkuN3V45lmEo14Kj8EZIqIWRVi8i6cqRliUiPo7Bz/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4gnQHi3I4aKUcWOmmNo1uFQh+WYzh0vKfh/d01SRXpA=;
 b=CvtB/AivMlL6HRIv3MwDewGrY21QCnAsSLXEMs6p9wI9+UIhwZZnwpChmkw/lNYiZNnJRuteMGTjONrlcbNJW8o6RUiyse5LrDA5oDZ2qA7h+cCGVCXcNHK0v1Lhnu60Ymn0OA8tarAVoofakwj4BpyZgzo1jeH4bqZ5bChpaENeFNz46+JV+dg/rDP730rqHNObxE+VjGwDgpo5mZiFMWLA8/6gULJh6+ZkTEKHe2VG6+5oy0wFCrO+mSPrBtmJ8U9JxxbMK7tFoIPiN1v693Yuz0j9WPeXWKovvmDgzbU9SpMnaRFu+MRRWp4uu8dVA6xwo3yp6sPcTqxDfF/s/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4gnQHi3I4aKUcWOmmNo1uFQh+WYzh0vKfh/d01SRXpA=;
 b=VrXYLkFIveXRnT1rrJHD84MZ1bQ3DeVc9ccr04n8pcaH4kyDyq3UP5rfuZ/7h2setbysGyT8lcnhqvS/Y1KdH0p9YwQEYsURUYt2JdIX1OSn/PbcycetrC491UD2uze9rES8ETbZ82fzOowwJ930b3Luo6Rq02G1el9JtfqRnlXH/Jm8zvR8snZwpTLhRZsuKFGxAUl+IuoUrao0up6oj6g7jVMML3HbWBfRZilW/W/5RRkihRQDkUot229iqWjoskRs2gfVIViHgTh2e/DP2UB9s038ud2txBsrbxHzr6PXzrmxypTYtO5TYaY9BAAQd6t3Qhi52JRMjKouivOzdg==
Received: from AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:420::16)
 by AMBPR10MB830290.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:7b3::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.6; Thu, 3 Dec 2026
 07:40:31 +0000
Received: from AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a905:57e5:8858:d008]) by AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a905:57e5:8858:d008%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 07:40:31 +0000
From: "Marko, Peter" <Peter.Marko@siemens.com>
To: "hprajapati@mvista.com" <hprajapati@mvista.com>,
	"openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
Subject: RE: [OE-core] [scarthgap][PATCH] curl: fix for CVE-2026-8458
Thread-Topic: [OE-core] [scarthgap][PATCH] curl: fix for CVE-2026-8458
Thread-Index: AQHdgvguA+Tx63NZA0iYd1PnKvdrvLdK7QEA
Date: Thu, 3 Dec 2026 07:40:31 +0000
Message-ID: <AS8PR10MB5073F33ACA93770BE9BB67DDFD4B2@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
References: <20261203073002.22963-1-hprajapati@mvista.com>
In-Reply-To: <20261203073002.22963-1-hprajapati@mvista.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ActionId=df079091-2976-4130-93da-fead4b8bb90a;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ContentBits=0;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Enabled=true;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Method=Standard;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Name=restricted;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SetDate=2026-12-03T07:39:47Z;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SiteId=38ae3bcd-9579-4fd4-adda-b42e1495d55a;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS8PR10MB5073:EE_|AMBPR10MB830290:EE_
x-ms-office365-filtering-correlation-id: ce27a57d-0c5d-445f-3de7-08df5110b56b
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|55112099003|38070700021|10067099003|260925021911599003|260925021311599003|260925022911599003|56012099006|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261022113327099003|261022115727099003|261026130827099003|261009223027099003|261026140227099003|261026121527099003|261026135527099003|261028144727099003|261102123227099003|29003799003|22082099003|18002099003|25016099003|12006099003|11063799006|6133799003|13003099007;
x-microsoft-antispam-message-info: 1IOHr9bfrLVooE4MR85OtIAY6hhRviBZ1mw6vHLS88QQOZF6jmtB33GRFyJKCyEyedQlKa8QF9qdeBd2vNUqck5iXqH3HtYFhrmD8cmW1RaC6jC/mPQLr/bzHoP/TzApkS/eY8IqujkQ32+fxOwyjdy8Fi4OmjYKgjGGEpUJOyOZgmehdBySIBbsnaxIxMybJoUZqOISHBPDzEOY0GdVUgdfETW2RAPYb3pM07bH8ALwJHglShvEXijy6wvr26Vfu9bPdCIru2XSRvJxXpvce8iDPmxirawVEJ81GhcAoRWYEVDpi2CGR1FTM1Ybp24CEyvPhzriEecsshRmlFfKDyB1g4XQL/Pd0HvFBzmuesKEy+2tOqGBJAJodWMgyLanzW+kSi1mq0X8I7nfXLmHv3Bem8kqgjdRprhivWYuYb+og/clTUa+YG8oGkj7Ey+pD6dqVAQvJ2ad4sGepoQToqaYaKTyRa1P0dH5STUmrtk8Rqj1EeMPbHW2EhUlafobR1XFb+3c8LlhegDktay8k56O/x38dE4bJW7L6YevAJgxkdARnlbYXzw0GwYAx18cjDy0yEX/YK7Z7S+2xqZ1XSjrX0JApxLJvEppv1tjx69o+Ptyxx+q3pGj9ozGtK9FhAj1F8leCykuhShJI74VBc8p8bfZpST7t0MpUNt63X0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(55112099003)(38070700021)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261022113327099003)(261022115727099003)(261026130827099003)(261009223027099003)(261026140227099003)(261026121527099003)(261026135527099003)(261028144727099003)(261102123227099003)(29003799003)(22082099003)(18002099003)(25016099003)(12006099003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?8lc76MpUv+EKBxUbOI7z1NsjvZgm2/rq+OsVgarr5+TtNEXpQeAwhQD73GTo?=
 =?us-ascii?Q?xRDw1/DSuDPoUhw+42+yIRqIrgvqMj26P+VNoNN1fdpvqwo3KPZ6PlII7e1Q?=
 =?us-ascii?Q?NYF7waa8aEwtIQGr0ODE12gZ6sRID1arTzZBwcsNZMfyNzrugxnximMRTVrp?=
 =?us-ascii?Q?ihX6Tsgrnrs0g3UFJqQCQFzrCocnQVRdjJNoP9/fP9jHRDfsIBTN462Wqe+m?=
 =?us-ascii?Q?2bYnSJluruIArm77jq735WyCa4EztQIQ/hceVxkHafz35OMxnlMbS0JXv3Hj?=
 =?us-ascii?Q?qX3AxovFI+VcvFydqhnTkjEtrACEJrM8s0u05gblYEuumjEoIfmndUb4wRAa?=
 =?us-ascii?Q?/y7Zb5ZAYOMvGpbAJvSZ7KZeQYg0Tckh8kBAaizoRTKE2fO7DDcAw8LTcV7F?=
 =?us-ascii?Q?hPul5HC++5CUeXIAzagq8VWG8Ikl2n4sa6aMKHHkBoyYX0M6b5gaoMdPnfQX?=
 =?us-ascii?Q?OgFq32duUe5CygDLNF821OhmCxzunjl4hG/pC5KC1bmY0dseTW1ykE45k5Fq?=
 =?us-ascii?Q?udV0qrXe+4EwXYG4bspBkpg7LHlkplC6JHaYWhvYYelv+DBNhDk7NTiRRN4v?=
 =?us-ascii?Q?63vr9INFwohruE9bQlGLW8N1AkB9BSwtDoSj+COELM3MByK0aEkpb+xfQdQa?=
 =?us-ascii?Q?dZ5xqhunXeoe7ffR6wJ2lFNDgkJNmo51M6GdYELiiqJYEVC46O8kHA2GuKgR?=
 =?us-ascii?Q?Oo5WPtFZxEgncEG9MVuZeytA2ICBwLdXZBqg3cZ+Wq5cM7xXkbQD3Trl3d0Q?=
 =?us-ascii?Q?Ny1OW6HVZGvmrhmb82vtX9oLjVGq80hvlbO9Jk4AvPP8km4RgKvvRt7qk1Zl?=
 =?us-ascii?Q?G8egVWrfNfNa+8IglSslHg3MBOv5Eje5lTB2dFcAcp+mzN7/+u4zKZdRLDqj?=
 =?us-ascii?Q?9NMwGD7lakj5QUNpABkcHnOytlc5EreLnKzURSeEkKbqXQ43wZLu4WdT1uHi?=
 =?us-ascii?Q?LOOmuM6AxYU34Ao+4AVK6nwaiMxHdeMUal9odxDBCTPXrItU+c8VJDRUSFik?=
 =?us-ascii?Q?tBsiIDBycl7GYE52eu+pH3GAYnnyOeSfVCN+GGTcxxOE/c5YgM/nz3lvdNbS?=
 =?us-ascii?Q?FzcVVfdggjvXbk/JBPLKWyAaIr55D47N9f1ZHPqsXS7+n60I30L6nDnFHe5H?=
 =?us-ascii?Q?y5LMF5COgDC1wZPFCE22ebN/DSZGdCK7ya7uJXEpYj1KyHq1b3XyHA6QkPVn?=
 =?us-ascii?Q?Ml/x7xPDEQWuGxvDNvpJHIaV6a/mpz0kb1N1zUVGTZaWWLeZwLbvV1z81zUH?=
 =?us-ascii?Q?ZDe46jVkRHbLsSMYAKTpUNH8BjOd/4jjSk11xxIyGA3B9T7yT6yJl2nc5sFG?=
 =?us-ascii?Q?8w2UASyQWK6pipDqaj7qrDzmvu6ErpgFbFDrCoQI30sTJzR5iNGWUyJTeVMU?=
 =?us-ascii?Q?bqEbR/wfhEoG+cjW2u4LGswOn8EoqO6iFSCIMD1rQAHOcBsLdHu5nw77CrGR?=
 =?us-ascii?Q?BxOt3Eub6awAocRd6fHhmEWLEywcVOu9jVXz7kj865vCicGFGRwxoCEXiox6?=
 =?us-ascii?Q?ctD1SAlZSpBw9t7z0hlvU+6RFUeJ5+0O9iI012XvqLIniy1N5C/b4zq6KDCS?=
 =?us-ascii?Q?W25vyWNGS93NCUOlorqF5C72wEmAoUGN8iC86I5dHmjng3GYuRX3jkB+HU5l?=
 =?us-ascii?Q?gbGv7zFjvDHK2E6KQxR9s+7Yp3DtQeLVYwIpM5lYX/yb74HYCtnBL/Dn7m3c?=
 =?us-ascii?Q?Z4PJr+JJRjBsbxQmSG4trf37Nh0e3crk2Iw0SnoKak9/R4HpQK+nfsxl7CAB?=
 =?us-ascii?Q?TzXahGvrvA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: ce27a57d-0c5d-445f-3de7-08df5110b56b
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 07:40:31.4374
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sMOIg1RoqVwXvv4eJzjh7VoL+grBT59JJ91Pmt7mfyXThlEsZELHkPDN/qlf5uL/k8HG5dSDHRFf+VhBWR3TZg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR10MB830290
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 07:40:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251877

Please remove CVE_STATUS for this CVE when patching it.
https://git.openembedded.org/openembedded-core/commit/?h=3Dscarthgap&id=3De=
986fa2c8d74c1b943bb9069e47d1a9ae7dee9e0

Peter

> -----Original Message-----
> From: Hitendra Prajapati via openembedded-core
> <hprajapati=3Dmvista.com@lists.openembedded.org>
> Sent: Thursday, December 3, 2026 8:30 AM
> To: openembedded-core@lists.openembedded.org
> Cc: Hitendra Prajapati <hprajapati@mvista.com>
> Subject: [OE-core] [scarthgap][PATCH] curl: fix for CVE-2026-8458
>=20
> Pick the patch from [1], also referenced in the Debian report [2] and
> Redhat fix [3].
>=20
> [1]
> https://github.com/curl/curl/commit/5e99b73cf441d9c369768b9cd48b5389b9a25
> 03d
> [2] https://security-tracker.debian.org/tracker/CVE-2026-8458
> [3] https://access.redhat.com/errata/RHSA-2026:100686
>=20
> Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
> ---
>  .../curl/curl/CVE-2026-8458.patch             | 118 ++++++++++++++++++
>  meta/recipes-support/curl/curl_8.7.1.bb       |   1 +
>  2 files changed, 119 insertions(+)
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-8458.patch
>=20
> diff --git a/meta/recipes-support/curl/curl/CVE-2026-8458.patch b/meta/re=
cipes-
> support/curl/curl/CVE-2026-8458.patch
> new file mode 100644
> index 0000000000..97e07431bf
> --- /dev/null
> +++ b/meta/recipes-support/curl/curl/CVE-2026-8458.patch
> @@ -0,0 +1,118 @@
> +From ebefa482235931dd30fb27ee1398572b2a2caf0e Mon Sep 17 00:00:00
> 2001
> +From: RHEL Packaging Agent <redhat-ymir-agent@redhat.com>
> +Date: Wed, 29 Jul 2026 11:59:24 +0000
> +Subject: [PATCH] creds: add sasl service name
> +
> +The SASL service name, used in authentication, is part of curl's credent=
ials
> +when authenticating to a server/proxy. Store it on the connection and co=
mpare
> +it during connection reuse to prevent connections authenticated with one
> +service name from being reused when a different service name is requeste=
d.
> +
> +Adapted from upstream commit
> 5e99b73cf441d9c369768b9cd48b5389b9a2503d for
> +curl 7.76.1.
> +
> +Closes #21585
> +
> +CVE: CVE-2026-8458
> +Upstream-Status: Backport
> [https://github.com/curl/curl/commit/5e99b73cf441d9c369768b9cd48b5389b9a2=
5
> 03d]
> +Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
> +---
> + lib/url.c     | 31 ++++++++++++++++++++++++++++---
> + lib/urldata.h |  4 ++++
> + 2 files changed, 32 insertions(+), 3 deletions(-)
> +
> +diff --git a/lib/url.c b/lib/url.c
> +index 9e1ca03..acc508c 100644
> +--- a/lib/url.c
> ++++ b/lib/url.c
> +@@ -589,6 +589,10 @@ static void conn_free(struct Curl_easy *data, struc=
t
> connectdata *conn)
> +   Curl_safefree(conn->sasl_authzid);
> +   Curl_safefree(conn->options);
> +   Curl_safefree(conn->oauth_bearer);
> ++  Curl_safefree(conn->sasl_service);
> ++#ifndef CURL_DISABLE_PROXY
> ++  Curl_safefree(conn->proxy_sasl_service);
> ++#endif
> +   Curl_safefree(conn->host.rawalloc); /* host name buffer */
> +   Curl_safefree(conn->conn_to_host.rawalloc); /* host name buffer */
> +   Curl_safefree(conn->hostname_resolve);
> +@@ -1139,7 +1143,8 @@ ConnectionExists(struct Curl_easy *data,
> +       if(Curl_timestrcmp(needle->user, check->user) ||
> +          Curl_timestrcmp(needle->passwd, check->passwd) ||
> +          Curl_timestrcmp(needle->sasl_authzid, check->sasl_authzid) ||
> +-         Curl_timestrcmp(needle->oauth_bearer, check->oauth_bearer)) {
> ++         Curl_timestrcmp(needle->oauth_bearer, check->oauth_bearer) ||
> ++         Curl_timestrcmp(needle->sasl_service, check->sasl_service)) {
> +         /* one of them was different */
> +         continue;
> +       }
> +@@ -1222,7 +1227,8 @@ ConnectionExists(struct Curl_easy *data,
> +        partway through a handshake!) */
> +     if(wantNTLMhttp) {
> +       if(Curl_timestrcmp(needle->user, check->user) ||
> +-         Curl_timestrcmp(needle->passwd, check->passwd)) {
> ++         Curl_timestrcmp(needle->passwd, check->passwd) ||
> ++         Curl_timestrcmp(needle->sasl_service, check->sasl_service)) {
> +
> +         /* we prefer a credential match, but this is at least a connect=
ion
> +            that can be reused and "upgraded" to NTLM if it does
> +@@ -1253,7 +1259,9 @@ ConnectionExists(struct Curl_easy *data,
> +       if(Curl_timestrcmp(needle->http_proxy.user,
> +                          check->http_proxy.user) ||
> +          Curl_timestrcmp(needle->http_proxy.passwd,
> +-                         check->http_proxy.passwd))
> ++                         check->http_proxy.passwd) ||
> ++         Curl_timestrcmp(needle->proxy_sasl_service,
> ++                         check->proxy_sasl_service))
> +         continue;
> +     }
> +     else if(check->proxy_ntlm_state !=3D NTLMSTATE_NONE) {
> +@@ -2455,6 +2463,15 @@ static CURLcode
> create_conn_helper_init_proxy(struct Curl_easy *data,
> +       goto out;
> +   }
> +
> ++  if(data->set.str[STRING_PROXY_SERVICE_NAME]) {
> ++    conn->proxy_sasl_service =3D
> ++      strdup(data->set.str[STRING_PROXY_SERVICE_NAME]);
> ++    if(!conn->proxy_sasl_service) {
> ++      result =3D CURLE_OUT_OF_MEMORY;
> ++      goto out;
> ++    }
> ++  }
> ++
> +   /*************************************************************
> +    * Detect what (if any) proxy to use
> +    *************************************************************/
> +@@ -3533,6 +3550,14 @@ static CURLcode create_conn(struct Curl_easy
> *data,
> +     }
> +   }
> +
> ++  if(data->set.str[STRING_SERVICE_NAME]) {
> ++    conn->sasl_service =3D strdup(data->set.str[STRING_SERVICE_NAME]);
> ++    if(!conn->sasl_service) {
> ++      result =3D CURLE_OUT_OF_MEMORY;
> ++      goto out;
> ++    }
> ++  }
> ++
> + #ifdef USE_UNIX_SOCKETS
> +   if(data->set.str[STRING_UNIX_SOCKET_PATH]) {
> +     conn->unix_domain_socket =3D strdup(data-
> >set.str[STRING_UNIX_SOCKET_PATH]);
> +diff --git a/lib/urldata.h b/lib/urldata.h
> +index 4fc595a..e4293a2 100644
> +--- a/lib/urldata.h
> ++++ b/lib/urldata.h
> +@@ -840,6 +840,10 @@ struct connectdata {
> +   char *options; /* options string, allocated */
> +   char *sasl_authzid;     /* authorization identity string, allocated *=
/
> +   char *oauth_bearer; /* OAUTH2 bearer, allocated */
> ++  char *sasl_service; /* SASL service name, allocated */
> ++#ifndef CURL_DISABLE_PROXY
> ++  char *proxy_sasl_service; /* proxy SASL service name, allocated */
> ++#endif
> +   struct curltime now;     /* "current" time */
> +   struct curltime created; /* creation time */
> +   struct curltime lastused; /* when returned to the connection cache */
> +--
> +2.50.1
> +
> diff --git a/meta/recipes-support/curl/curl_8.7.1.bb b/meta/recipes-
> support/curl/curl_8.7.1.bb
> index 4f6ffbbed5..db5a7ddeb6 100644
> --- a/meta/recipes-support/curl/curl_8.7.1.bb
> +++ b/meta/recipes-support/curl/curl_8.7.1.bb
> @@ -50,6 +50,7 @@ SRC_URI =3D "https://curl.se/download/${BP}.tar.xz \
>             file://CVE-2026-92388-2.patch \
>             file://CVE-2026-87864.patch \
>             file://CVE-2026-7168.patch \
> +           file://CVE-2026-8458.patch \
>             "
>=20
>  SRC_URI:append:class-nativesdk =3D " \
> --
> 2.50.1

