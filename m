Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.53536.1797871341785358237
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:42:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=lpOuiZVH;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68157fe1b0=saisireesha.t@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFRTPj3198396
	for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 08:42:21 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PPS06212021; bh=iQcJ19wsmxLkHVUJzqhLFI
	pV/Xg6lMyqQqKLBhTIpoQ=; b=lpOuiZVHJ9+yXnhpZkoJRyd/3xIdg+yLcKSN1N
	8yUpYAwW7mR24gz27PuNLGH2QiLCmON5N+64A/Sk7Bv2UGzV+0z9FA6GhVYwUkSL
	aCOS/YoHpAmGhR5oJHsM8cJPW15bv9hOHoSiP1KZda39pU+Soxnpy0XG1sXfKqZA
	kpziqF9uChzZIf4AsvMHabZGSfo5irLmzHG1Ll6Svd8nG0G50vONNBZGweoVTRjf
	kWDDUE2TX5hojiOwCp0O5ALDEMAzesiDvgQwVY1vZwFLr8aYclWa8uCUE1UjrW+E
	vv7uq7/tymWyaqAWW8D7SoAJia44jhGV7n4ApZZvjjQvZokQ==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11021079.outbound.protection.outlook.com [52.101.52.79])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jntajhsy1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 08:42:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qavG4fhT0Ib8Dprc7wWnKLj+5nCfflYZ3dhQLCJLPXNlyGt1P1gcmlSANeYwNws9uT4fjt1RkAmMJXxHrEc5lnD93A+v1F4weVBGB4sMC6SUAY9g5hbWX1rLhORDVlUA5i7s+bm4CNECLMR//nVrZ3+7hpsM40iN/gJy7qG5Xssmd0mhVhc9++Ns78GOqwB/6ogDD4m6VXlp0zfWr+3oG0Re5a3mIP4PGeWLDuMmZZG5hfqSNvUbpy7Kf4NHljgdyec+PmTdEeGE3wVzz7ZhplemAv9Pcg2Z5tYMjQoQez99vZnI8Z0c06HJ58/Z+wyDOJMC3TqqkgOyVXNl3Oplpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iQcJ19wsmxLkHVUJzqhLFIpV/Xg6lMyqQqKLBhTIpoQ=;
 b=oLYsbD8+hTu7yXWC9frYeafUkZ8hHohj9eXMVRsp7rMaCbP3HaCmxU8gFuo4aCAtVT8amRccKJpWhJbH2FgljTlUxRAR1mKm08l4rwFpkTgG+IVX1ezRgjbsLt8OR3d8uF62Jl5osx0eJ3haJ0LhlCbH0UzvqhUYeVpB3o1yLZj3QgBLKrya8QhzC3aRdK85kW5LLBoEgGZAg1I8biYpMTfiqPfZUW4en8dzwv2fwFmj0zuGF5CVclrum+PeGDVCLGzLKzprxTjiaHM66/XdubWXTOFJDOGXSGGbY1gGrFejSIi5MyMyrFtBkbLUYlamIQsm+qR/RopaUTkqeonpAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Received: from SA7PR11MB9594.namprd11.prod.outlook.com (2603:10b6:806:4cf::24)
 by SA1PR11MB6758.namprd11.prod.outlook.com (2603:10b6:806:25d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 21 Dec
 2026 16:42:17 +0000
Received: from SA7PR11MB9594.namprd11.prod.outlook.com
 ([fe80::8471:23b1:c4ab:7102]) by SA7PR11MB9594.namprd11.prod.outlook.com
 ([fe80::8471:23b1:c4ab:7102%2]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 16:42:17 +0000
From: "Tirumala Pudi, Sai Sireesha" <SaiSireesha.T@windriver.com>
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
        "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
CC: "MacLeod, Randy" <Randy.MacLeod@windriver.com>,
        "quic_vkraleti@quicinc.com" <quic_vkraleti@quicinc.com>
Subject: Re: [OE-core] [PATCH] systemd: upgrade 262.2 -> 263
Thread-Topic: [OE-core] [PATCH] systemd: upgrade 262.2 -> 263
Thread-Index: AQHdjzVX4fAnh8+OkUSO/KsiXsNao7dnAQCAgACzgrg=
Date: Mon, 21 Dec 2026 16:42:17 +0000
Message-ID: <SA7PR11MB9594D925EC8EBAC4760DAB13E8592@SA7PR11MB9594.namprd11.prod.outlook.com>
References: <20261218211825.3485636-1-saisireesha.t@windriver.com>
 <DNQ6F02P5947.1E7NCJT7BQYVL@bootlin.com>
In-Reply-To: <DNQ6F02P5947.1E7NCJT7BQYVL@bootlin.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_Enabled=True;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_SiteId=8ddb2873-a1ad-4a18-ae4e-4644631433be;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_SetDate=2026-12-21T16:42:16.988Z;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_Name=INTERNAL;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_ContentBits=1;MSIP_Label_3ea094ce-8c76-406f-84c8-0af1663f74b7_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA7PR11MB9594:EE_|SA1PR11MB6758:EE_
x-ms-office365-filtering-correlation-id: 9829c3c7-9d22-4e23-79c2-08df5f815ff9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|6049299003|23010399003|376014|366016|1800799024|261021121427099003|261009223027099003|10067099003|3023799007|8096899003|4013099003|4053099003|13003099007|261022115727099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261102123227099003|261026140227099003|11063799006|56012099006|4143699003|38070700021|22082099003|18002099003;
x-microsoft-antispam-message-info: jdqFU9vU0kV2uNvwD63eIC+FO2zWL0R0EylaBEX/vowBUTMyml7ycDuDvRaSdjTghQeUDVF6gJMBqccxa562RMI2HjvAspJfZpaIF5n74elfShxcLkQZd5X55kskUbRCmwnHqpUsXdJJoUKlJ3BoRKJxot6Be9C3yqMfD6JfdzS7+h+MM1wqx36micmUlIxlhtZ8detmsxGy6OvJlVFseJuaQZzp+IOQkqC8qu/+2hoRDPmTHVJTnh753F4Ozsfiseboz6krbV/Mlbk4cf3uX/LUTWbA8OsKl7VtwGVFCKMRntkwHCC7kBIZL4X5/+/1k0A2duNLaPUYaS2NjDDlM0Da/ZRIJ6iIFDp8mSapEuj0OWepty9TrRfSLKJlbjQqULCHqBBYro50xschnAZpHJ9Ytnpb2QOwHmbAuJredJQ0smD1Mtw7pI4FRzsb7l5MkVXusuJY1oDejsS+yzVazRC//UZ0vV6f69mW2vs5dF9/pvMlVttmvBV/iOUIukBnm94iV6s34boPMfu+z3dsPgYLmcXGecxDpGDcVLGjXAdrwJn5TfvPLZKYhSwvcP9DVYeHhXluEEWxGk+4Zh32F7DYg/pZePB33GmvG36z6GWVz6+pzbuY9NQmhT/9CNBs2x5IMDTXmI292cp0mVaD6KxTnSZ9yoXs8X5s/Cys/As=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA7PR11MB9594.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(6049299003)(23010399003)(376014)(366016)(1800799024)(261021121427099003)(261009223027099003)(10067099003)(3023799007)(8096899003)(4013099003)(4053099003)(13003099007)(261022115727099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(11063799006)(56012099006)(4143699003)(38070700021)(22082099003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?uKr+I073BT51rx4kIMZOyjK8ryrFHFQ/DpNrAYOGyAjLp36GE1ljUAbKwsUb?=
 =?us-ascii?Q?z4mimLGkcXJQTHvkwAJ8ozeBnDO1mEP5zw29s54CqLXl5uP/LLhu9HNVJX+1?=
 =?us-ascii?Q?nW0V+qArySBDSsR7iBDUMsrhD7fVl+HHQsxgIudr28Iqt3EGSWrSiUDPDDB3?=
 =?us-ascii?Q?nBKOos5HI7sA5EKH2zhJtmkaTos53wAai2TPb9fHVTou9YBTRyeVOyiWizVc?=
 =?us-ascii?Q?Pl9RAFcJ91RLX7iZdiYQFzvI5wM7i2P64y7QlgBwa/17nENI7BBJMVFEBcZ2?=
 =?us-ascii?Q?ojkCgb+Rea+hpjvPN6IH9C1VhmuvEhguuuzgxQbmJs7fpgDddfM1JtUnsdww?=
 =?us-ascii?Q?KZ7ZlxqIhMbW1ki8bncuDX7p+lsuvCwQRQIAtog9uEV3g43iBIFxGDVAZmld?=
 =?us-ascii?Q?HzF9EPOO3Ngv/7Am52rLjjU9V0fsjVw5tHaxkbKaXi+oGPKB6venkuadDPP9?=
 =?us-ascii?Q?X0sYFvSbQuwzKtWl5lkEHc/IaVOLBM/JXSnZsEExSAVwYzEr4lBWyZf10ck2?=
 =?us-ascii?Q?IYvO+OqFel+1HIvrzYCCnGWUOxIq66+s0c0C2x4NwtE+/3ZpsFCc9lP9SuVG?=
 =?us-ascii?Q?AGxPjXx61eE6dW8TIm9Yg8YMNxzYE7B1+I9+YDeBA9ifhmrP6rv5X3GpCPzu?=
 =?us-ascii?Q?xUq7iyKsbrMOPkyTIULXyJMVmtdIe75wS/f5nIPsMSswvCRGpMdwsaSz13YO?=
 =?us-ascii?Q?/2/XQYbaVxD7wYAZmKpL61jHg/keOQ/OexNBRuJK3QulRhp71X1lPJrdzglN?=
 =?us-ascii?Q?lEcQ/Kjmn8HWMjDZMx0y8v4LvSfzUA6Jlbmx834m/nXtQjcn9OFnFT6EuQ5u?=
 =?us-ascii?Q?eZSp64vRgTSHObgihmt+orLVeSIZrwm8OfixnmR9E/JcAVlXhBzUqmfFt5tQ?=
 =?us-ascii?Q?sC6A0Kmvt30CnszbpoYWMWvUlyZClmO62RrTLqhlDQvb9pw6QvS5gDEsLDzS?=
 =?us-ascii?Q?SznfXJDCFI54NsAHUh0yb9yFhaDPE6/fZFTZCVBdgv6dK470ffWyH9qmLWJ9?=
 =?us-ascii?Q?bgs8lAgzyG8POuLnU+Fp/9XsbhO3qGrX9s0SrtYQVNTWpumJx1/Vm/tac2rp?=
 =?us-ascii?Q?9NB1k6WJyhNYbg7erAeYBVzKpaum6mwLejhtL6qgQqciEC2foyS97/qosFS9?=
 =?us-ascii?Q?uKeNJsOmDZNCSAYz58K5K7XexcouWyVKjpKET6Zt8ZnpH/DhE8ziRibZaNQY?=
 =?us-ascii?Q?eRVs7dO55JUf9ZrQozNH/b+tq1ivV1QLbFbZHMvZKNkTdNydHjJClKokjM9o?=
 =?us-ascii?Q?DOGyWt5Q1tkUUv/+62MieeGW/wguZ0qZZlDvKkiF2e0Gs/pXBtzH/gx5KVZE?=
 =?us-ascii?Q?sk19qFOWAnOPZONnTLp6VVr3JCNPvKjiT6Q22k/tpo9+WiubpHaanpPB01AZ?=
 =?us-ascii?Q?hjvMXwhaphXQRh2DJZaqXeD3fC14QVH95HINONbMjVIxkhi3FJd0AtPKzXxb?=
 =?us-ascii?Q?mCtOgsVOlFRMGPxL4sTgEW6WNwo9v/bxm3286KJ6snl8a1IQ52cmN3KwXdii?=
 =?us-ascii?Q?5KMQCriAk5jYEYB0roOAl/igVAaT3XBUPWdntUWp4qkFWo/TfyLnGgGoXyZf?=
 =?us-ascii?Q?v5ewLx0+aRwr6wcOtQ5O9RaGQgUIeXDPk7EKOY/G5S7x7EBfNNpMo/UH8JKL?=
 =?us-ascii?Q?Q71gINRfPq1ePMnuTGHZHpf+PGHVu2KwBkcSNptr5HKx8Km1VCmfD0PQpUby?=
 =?us-ascii?Q?Amgmo8HRuARAt8aIt6+fioFe7gu+qqZUSzl898qT09P5jqN+R6Dd4IKoUCkd?=
 =?us-ascii?Q?njgjerDipXQmO5bMSfMgwcOVH4+aS2s=3D?=
Content-Type: multipart/related;
	boundary="_004_SA7PR11MB9594D925EC8EBAC4760DAB13E8592SA7PR11MB9594namp_";
	type="multipart/alternative"
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: YMx8+S8uM1Y3wH4sncURMVn7RDX52K7pW6KZ3pnDnEdzNLTejTv/TEA3F3jx4dCYbyp7di2TDFBKzr4rMlG4/r4U8eIl79T0eVfH/wfN6z5e71slL0voPh68wjvdcVsu3W5DYgIBp+jXAwGYaUauPNfRvEoxErlMsKrFIS/nAVKbcm9Qs9MsxAnvCh8YYZxFxwZhQp6nomdjcRh4ri2P4dVAlMWLnD3i+yYY/HMdDO+LPhexDlGxIrNm2ljNNrS+5ZHijRFQBcNEIpA/b+qFkcHZKk7wCPlwlIfiW7lBd6tUg/dLGTGYXx/J5XhVUl8WojzN3GvBqsPsNRcApZ4FdQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA7PR11MB9594.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9829c3c7-9d22-4e23-79c2-08df5f815ff9
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 16:42:17.5271
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: j0wAGUvry1+lyEDTYyegJpGLjXAi+eqc2ijzX/T9LjatJfITRdjH/RRJA6nlwyJcLQLBNFW/m5SBQPWI3lNSORcCLmbIox+H/YOTDTvxL0Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6758
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: JjVwwZ3vEdVJknE5i16V4iUL-x6FqBia
X-Proofpoint-ORIG-GUID: nDVgaNLjGSNOjqJAej6eJxTTv_wyHzsU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX4Y4EklgSbJfJ
 9ze9KG0i+henqyVNCQx8bn5fZwfXW/Bb82P+02R1U+L3CKwAUO4mrT00bUDqXNbCPs8JZeTLmdB
 QBO5D8lMQXiSGvM7xFTz0vZ3VxUxKVt2sam4WxAGLeOyBZ/amGxUflEzvOkhBSJetBZY75sQLmn
 bLPsjMtHQdC03b1u5j+j0Zvai6wDwoHO6lM3i+ZKHt2+djYMkrOiPOGKTR6CqJn8cBk8HZHOvOP
 HUvynscZpHflMgGPpqkMMjaG0/5K3RX4xNrhUBbImS0W6GWtJ/9WE35+H/diwBDwcgQMr1YdcXo
 9Ez6EIpW2z9amhG8NDGZKeV8+bZ5PkrpmB8g1+aABSzwGTr6aq46OrJQ74g92Jd6UXoEjfPAVi+
 fy/sPVNx/RSmybPxBWmIGtHt9fz/tL9QMW0h9LVhp1KhgSbRV+xoSDxsuE4YN5nafqSGC9h+foU
 fKmbp20TMoipCAxwjwQ==
X-Authority-Analysis: v=2.4 cv=e9aT2qp/ c=1 sm=1 tr=0 ts=6b2956ed cx=c_pps
 a=Lzux+ftsp8NJ2nFuhgYiNA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22
 a=1NWNoF9oAAAA:8 a=NEAV23lmAAAA:8 a=iGHA9ds3AAAA:8 a=P-IC7800AAAA:8
 a=t7CeM3EgAAAA:8 a=Q4-j1AaZAAAA:8 a=COk6AnOGAAAA:8 a=LVVdaqqDU9W9cF4QaU8A:9
 a=CjuIK1q_8ugA:10 a=xN3sc8vnhqCmAyDI:21 a=frz4AuCg-hUA:10 a=_W_S_7VecoQA:10
 a=lqcHg5cX4UMA:10 a=HXjIzolwW10A:10 a=T6a71-JsGAwA:10
 a=97APRTa-CG6DvPMFVxHL:22 a=nM-MV4yxpKKO9kiQg6Ot:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=FdTzh2GWekK77mhwV6Dw:22 a=9H3Qd4_ONW2Ztcrla5EB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX9F6pMrZeOUxg
 fHYbC9aN5DEizWbatEoss87MPlidS+2dxaf+08NEHjliru2qrFpwYWSd4zl1+PTP8ic0mAvyDMV
 CzFx6dOGtFRDA3HX7EesB18ny7aaUAvZLQg4BeJL6ClB4X3Z2HUj
X-Proofpoint-Virus-Version: 
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210040
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:42:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253488

--_004_SA7PR11MB9594D925EC8EBAC4760DAB13E8592SA7PR11MB9594namp_
Content-Type: multipart/alternative;
	boundary="_000_SA7PR11MB9594D925EC8EBAC4760DAB13E8592SA7PR11MB9594namp_"

--_000_SA7PR11MB9594D925EC8EBAC4760DAB13E8592SA7PR11MB9594namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi Mathieu,

The Yocto autobuilder test results for the December 20 baseline build (2026=
1220-49) - the last build before my patch was submitted:
 https://valkyrie.yocto.io/pub/non-release/20261220-49/testresults/<https:/=
/valkyrie.yocto.io/pub/non-release/20261220-49/testresults/>

systemd.SystemdBasicTests.test_systemd_failed already appears in the failed=
 test cases list for the no-x11 builder (runtime_core-image-weston_qemux86-=
64_20261220083049) in that baseline. The same failure also appears for meta=
-arm (runtime_core-image-weston_sbsa-ref_20261220084345).

The specific failing unit in the log is seatd.service (start-limit-hit, sta=
tus=3D1/FAILURE). I haven't traced the exact reason for seatd's failure in =
the QEMU environment but given this same failure appears in the baseline bu=
ild from before my patch, it appears to be pre-existing and not introduced =
by the 262.2 -> 263 upgrade.

Best,
Sai Sireesha T
Linux Engineer - Sys
OSS Platform Group
[cid:81103124-8755-4320-8fdd-6aeafa456903]



________________________________
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Sent: Sunday, December 20, 2026 11:54 PM
To: Tirumala Pudi, Sai Sireesha <SaiSireesha.T@windriver.com>; openembedded=
-core@lists.openembedded.org <openembedded-core@lists.openembedded.org>
Cc: MacLeod, Randy <Randy.MacLeod@windriver.com>; quic_vkraleti@quicinc.com=
 <quic_vkraleti@quicinc.com>
Subject: Re: [OE-core] [PATCH] systemd: upgrade 262.2 -> 263

CAUTION: This email comes from a non Wind River email account!
Do not click links or open attachments unless you recognize the sender and =
know the content is safe.

On Fri Dec 18, 2026 at 10:18 PM CET, Sai Sireesha via openembedded-core T w=
rote:
> Compare: https://github.com/systemd/systemd/compare/v262.2...v263
>
> - Refresh Handle-missing-STATX_MNT_ID patch context (chase.c gained
>   CHASE_MUST_BE_REGULAR_FS between 262.2 and 263)
> - Add FILES entries for new installed paths:
>     - ${sysconfdir}/machine-tags.d, ${nonarch_libdir}/machine-tags.d
>     - udev rules: 60-persistent-usb, 61-block-hwdb, 80-thunderbolt
>
> Signed-off-by: Sai Sireesha T <saisireesha.t@windriver.com>
> ---

Hi,

Thanks for your patch.

It looks like this is breaking the
systemd.SystemdBasicTests.test_systemd_failed test:

Traceback (most recent call last):
  File "/srv/pokybuild/yocto-worker/no-x11/build/layers/openembedded-core/m=
eta/lib/oeqa/runtime/cases/systemd.py", line 100, in test_systemd_failed
    output +=3D self.systemctl('status --full --failed')
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/srv/pokybuild/yocto-worker/no-x11/build/layers/openembedded-core/m=
eta/lib/oeqa/runtime/cases/systemd.py", line 26, in systemctl
    self.assertEqual(status, expected, message)
AssertionError: 3 !=3D 0 : SYSTEMD_BUS_TIMEOUT=3D240s systemctl status --fu=
ll --failed
x seatd.service - Seat management daemon
     Loaded: loaded (/usr/lib/systemd/system/seatd.service; enabled; preset=
: enabled)
     Active: failed (Result: start-limit-hit) since Sun 2026-12-20 19:52:51=
 UTC; 1min 10s ago
   Duration: 37ms
 Invocation: dd47d64180cd48d99d3955a7847c22d0
       Docs: man:seatd(1)
   Main PID: 344 (code=3Dexited, status=3D1/FAILURE)
   Mem peak: 1.9M
        CPU: 36ms
...
RESULTS - systemd.SystemdBasicTests.test_systemd_failed: FAILED (1.77s)

https://autobuilder.yoctoproject.org/valkyrie/#/builders/25/builds/5244

Can you have a look at the issue?

Thanks,
Mathieu

--
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


--_000_SA7PR11MB9594D925EC8EBAC4760DAB13E8592SA7PR11MB9594namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Hi Mathieu,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
The Yocto autobuilder test results for the December 20 baseline build (2026=
1220-49) - the last build before my patch was submitted:</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<a href=3D"https://valkyrie.yocto.io/pub/non-release/20261220-49/testresult=
s/">&nbsp;https://valkyrie.yocto.io/pub/non-release/20261220-49/testresults=
/</a></div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
&nbsp;&nbsp;</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
systemd.SystemdBasicTests.test_systemd_failed already appears in the failed=
 test cases list for the no-x11 builder (runtime_core-image-weston_qemux86-=
64_20261220083049) in that baseline. The same failure also appears for meta=
-arm (runtime_core-image-weston_sbsa-ref_20261220084345).&nbsp;</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
The specific failing unit in the log is seatd.service (start-limit-hit, sta=
tus=3D1/FAILURE). I haven't traced the exact reason for seatd's failure in =
the QEMU environment but given this same failure appears in the baseline bu=
ild from before my patch, it appears
 to be pre-existing and not introduced by the 262.2 -&gt; 263 upgrade.&nbsp=
;</div>
<div id=3D"Signature" class=3D"elementToProof" data-signature-name=3D"Sai S=
ireesha T">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Calibri, Helvetica, san=
s-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Best,</div>
<div class=3D"elementToProof" style=3D"font-family: Calibri, Helvetica, san=
s-serif; font-size: 12pt; color: rgb(12, 136, 42);">
<b>Sai Sireesha T&nbsp;</b></div>
<div class=3D"elementToProof" style=3D"font-family: Calibri, Helvetica, san=
s-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Linux E<span class=3D"spanWithBackgroundColor" style=3D"background-color: r=
gb(255, 255, 255);">ngineer - Sys</span></div>
<div class=3D"elementToProof" style=3D"font-family: Calibri, Helvetica, san=
s-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<span class=3D"spanWithBackgroundColor" style=3D"background-color: rgb(255,=
 255, 255);">OSS Platform Group</span></div>
<div class=3D"elementToProof" style=3D"font-family: Calibri, Helvetica, san=
s-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<span style=3D"font-size: 13.3333px;"><img id=3D"x_x_image_0" width=3D"126"=
 height=3D"22" style=3D"width: 126px; height: 22px;" size=3D"7931" data-out=
look-trace=3D"F:1|T:1" src=3D"cid:81103124-8755-4320-8fdd-6aeafa456903"></s=
pan><span class=3D"spanWithBackgroundColor" style=3D"background-color: rgb(=
255, 255, 255);">
</span></div>
<div class=3D"elementToProof" style=3D"font-family: Calibri, Helvetica, san=
s-serif; font-size: 10pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Calibri, Helvetica, san=
s-serif; font-size: 10pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Calibri, Helvetica, san=
s-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Mathieu Dubois-Briand=
 &lt;mathieu.dubois-briand@bootlin.com&gt;<br>
<b>Sent:</b> Sunday, December 20, 2026 11:54 PM<br>
<b>To:</b> Tirumala Pudi, Sai Sireesha &lt;SaiSireesha.T@windriver.com&gt;;=
 openembedded-core@lists.openembedded.org &lt;openembedded-core@lists.opene=
mbedded.org&gt;<br>
<b>Cc:</b> MacLeod, Randy &lt;Randy.MacLeod@windriver.com&gt;; quic_vkralet=
i@quicinc.com &lt;quic_vkraleti@quicinc.com&gt;<br>
<b>Subject:</b> Re: [OE-core] [PATCH] systemd: upgrade 262.2 -&gt; 263</fon=
t>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">CAUTION: This email comes from a non Wind River em=
ail account!<br>
Do not click links or open attachments unless you recognize the sender and =
know the content is safe.<br>
<br>
On Fri Dec 18, 2026 at 10:18 PM CET, Sai Sireesha via openembedded-core T w=
rote:<br>
&gt; Compare: <a href=3D"https://github.com/systemd/systemd/compare/v262.2.=
..v263">https://github.com/systemd/systemd/compare/v262.2...v263</a><br>
&gt;<br>
&gt; - Refresh Handle-missing-STATX_MNT_ID patch context (chase.c gained<br=
>
&gt;&nbsp;&nbsp; CHASE_MUST_BE_REGULAR_FS between 262.2 and 263)<br>
&gt; - Add FILES entries for new installed paths:<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp; - ${sysconfdir}/machine-tags.d, ${nonarch_libd=
ir}/machine-tags.d<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp; - udev rules: 60-persistent-usb, 61-block-hwdb=
, 80-thunderbolt<br>
&gt;<br>
&gt; Signed-off-by: Sai Sireesha T &lt;saisireesha.t@windriver.com&gt;<br>
&gt; ---<br>
<br>
Hi,<br>
<br>
Thanks for your patch.<br>
<br>
It looks like this is breaking the<br>
systemd.SystemdBasicTests.test_systemd_failed test:<br>
<br>
Traceback (most recent call last):<br>
&nbsp; File &quot;/srv/pokybuild/yocto-worker/no-x11/build/layers/openembed=
ded-core/meta/lib/oeqa/runtime/cases/systemd.py&quot;, line 100, in test_sy=
stemd_failed<br>
&nbsp;&nbsp;&nbsp; output +=3D self.systemctl('status --full --failed')<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^<br>
&nbsp; File &quot;/srv/pokybuild/yocto-worker/no-x11/build/layers/openembed=
ded-core/meta/lib/oeqa/runtime/cases/systemd.py&quot;, line 26, in systemct=
l<br>
&nbsp;&nbsp;&nbsp; self.assertEqual(status, expected, message)<br>
AssertionError: 3 !=3D 0 : SYSTEMD_BUS_TIMEOUT=3D240s systemctl status --fu=
ll --failed<br>
x seatd.service - Seat management daemon<br>
&nbsp;&nbsp;&nbsp;&nbsp; Loaded: loaded (/usr/lib/systemd/system/seatd.serv=
ice; enabled; preset: enabled)<br>
&nbsp;&nbsp;&nbsp;&nbsp; Active: failed (Result: start-limit-hit) since Sun=
 2026-12-20 19:52:51 UTC; 1min 10s ago<br>
&nbsp;&nbsp; Duration: 37ms<br>
&nbsp;Invocation: dd47d64180cd48d99d3955a7847c22d0<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Docs: man:seatd(1)<br>
&nbsp;&nbsp; Main PID: 344 (code=3Dexited, status=3D1/FAILURE)<br>
&nbsp;&nbsp; Mem peak: 1.9M<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; CPU: 36ms<br>
...<br>
RESULTS - systemd.SystemdBasicTests.test_systemd_failed: FAILED (1.77s)<br>
<br>
<a href=3D"https://autobuilder.yoctoproject.org/valkyrie/#/builders/25/buil=
ds/5244">https://autobuilder.yoctoproject.org/valkyrie/#/builders/25/builds=
/5244</a><br>
<br>
Can you have a look at the issue?<br>
<br>
Thanks,<br>
Mathieu<br>
<br>
--<br>
Mathieu Dubois-Briand, Bootlin<br>
Embedded Linux and Kernel engineering<br>
<a href=3D"https://bootlin.com">https://bootlin.com</a><br>
<br>
</div>
</span></font></div>
</body>
</html>

--_000_SA7PR11MB9594D925EC8EBAC4760DAB13E8592SA7PR11MB9594namp_--

--_004_SA7PR11MB9594D925EC8EBAC4760DAB13E8592SA7PR11MB9594namp_
Content-Type: image/png; name="image.png"
Content-Description: image.png
Content-Disposition: inline; filename="image.png"; size=7931;
	creation-date="Mon, 21 Dec 2026 16:36:44 GMT";
	modification-date="Mon, 21 Dec 2026 16:36:44 GMT"
Content-ID: <81103124-8755-4320-8fdd-6aeafa456903>
Content-Transfer-Encoding: base64

iVBORw0KGgoAAAANSUhEUgAAAfgAAABWCAYAAAAjSYRVAAAACXBIWXMAAC4jAAAuIwF4pT92AAAG
YmlUWHRYTUw6Y29tLmFkb2JlLnhtcAAAAAAAPD94cGFja2V0IGJlZ2luPSLvu78iIGlkPSJXNU0w
TXBDZWhpSHpyZVN6TlRjemtjOWQiPz4gPHg6eG1wbWV0YSB4bWxuczp4PSJhZG9iZTpuczptZXRh
LyIgeDp4bXB0az0iQWRvYmUgWE1QIENvcmUgNS42LWMxNDUgNzkuMTYzNDk5LCAyMDE4LzA4LzEz
LTE2OjQwOjIyICAgICAgICAiPiA8cmRmOlJERiB4bWxuczpyZGY9Imh0dHA6Ly93d3cudzMub3Jn
LzE5OTkvMDIvMjItcmRmLXN5bnRheC1ucyMiPiA8cmRmOkRlc2NyaXB0aW9uIHJkZjphYm91dD0i
IiB4bWxuczp4bXA9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC8iIHhtbG5zOmRjPSJodHRw
Oi8vcHVybC5vcmcvZGMvZWxlbWVudHMvMS4xLyIgeG1sbnM6cGhvdG9zaG9wPSJodHRwOi8vbnMu
YWRvYmUuY29tL3Bob3Rvc2hvcC8xLjAvIiB4bWxuczp4bXBNTT0iaHR0cDovL25zLmFkb2JlLmNv
bS94YXAvMS4wL21tLyIgeG1sbnM6c3RFdnQ9Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9z
VHlwZS9SZXNvdXJjZUV2ZW50IyIgeG1wOkNyZWF0b3JUb29sPSJBZG9iZSBQaG90b3Nob3AgQ0Mg
MjAxOSAoV2luZG93cykiIHhtcDpDcmVhdGVEYXRlPSIyMDIwLTEyLTAyVDE0OjU2OjM3KzAyOjAw
IiB4bXA6TW9kaWZ5RGF0ZT0iMjAyMC0xMi0wMlQxNTozMDozNSswMjowMCIgeG1wOk1ldGFkYXRh
RGF0ZT0iMjAyMC0xMi0wMlQxNTozMDozNSswMjowMCIgZGM6Zm9ybWF0PSJpbWFnZS9wbmciIHBo
b3Rvc2hvcDpDb2xvck1vZGU9IjMiIHBob3Rvc2hvcDpJQ0NQcm9maWxlPSJzUkdCIElFQzYxOTY2
LTIuMSIgeG1wTU06SW5zdGFuY2VJRD0ieG1wLmlpZDoxNzk0ZTkyYi03Y2FiLTVkNDgtYWIzNC0z
ZGNjYTFmNjdiZDMiIHhtcE1NOkRvY3VtZW50SUQ9ImFkb2JlOmRvY2lkOnBob3Rvc2hvcDo4NjFl
OWQzYy05ZDU2LWRiNDktOTM5MC03NTBlYmY4ZWE3NTkiIHhtcE1NOk9yaWdpbmFsRG9jdW1lbnRJ
RD0ieG1wLmRpZDpkNTY5MzM2ZS1lNDU3LWE0NGEtYTQ4Zi0zOWI4YjY1Y2YyMzgiPiA8eG1wTU06
SGlzdG9yeT4gPHJkZjpTZXE+IDxyZGY6bGkgc3RFdnQ6YWN0aW9uPSJjcmVhdGVkIiBzdEV2dDpp
bnN0YW5jZUlEPSJ4bXAuaWlkOmQ1NjkzMzZlLWU0NTctYTQ0YS1hNDhmLTM5YjhiNjVjZjIzOCIg
c3RFdnQ6d2hlbj0iMjAyMC0xMi0wMlQxNDo1NjozNyswMjowMCIgc3RFdnQ6c29mdHdhcmVBZ2Vu
dD0iQWRvYmUgUGhvdG9zaG9wIENDIDIwMTkgKFdpbmRvd3MpIi8+IDxyZGY6bGkgc3RFdnQ6YWN0
aW9uPSJjb252ZXJ0ZWQiIHN0RXZ0OnBhcmFtZXRlcnM9ImZyb20gYXBwbGljYXRpb24vdm5kLmFk
b2JlLnBob3Rvc2hvcCB0byBpbWFnZS9wbmciLz4gPHJkZjpsaSBzdEV2dDphY3Rpb249InNhdmVk
IiBzdEV2dDppbnN0YW5jZUlEPSJ4bXAuaWlkOjE3OTRlOTJiLTdjYWItNWQ0OC1hYjM0LTNkY2Nh
MWY2N2JkMyIgc3RFdnQ6d2hlbj0iMjAyMC0xMi0wMlQxNTozMDozNSswMjowMCIgc3RFdnQ6c29m
dHdhcmVBZ2VudD0iQWRvYmUgUGhvdG9zaG9wIENDIDIwMTkgKFdpbmRvd3MpIiBzdEV2dDpjaGFu
Z2VkPSIvIi8+IDwvcmRmOlNlcT4gPC94bXBNTTpIaXN0b3J5PiA8L3JkZjpEZXNjcmlwdGlvbj4g
PC9yZGY6UkRGPiA8L3g6eG1wbWV0YT4gPD94cGFja2V0IGVuZD0iciI/PlYNaPQAABg/SURBVHic
7Z1Pctw4sod/86L3zdmjY8oneOUTNHUCs0NbRXTpBLJ2b2f5BK4+gWsitFU0+gRmn8CcE7gmAvtm
n8BvQZRVpjLBfwAIsvKLcJSUIIm0CkQiE0jgH1+/foUgCIIgCOvif+ZWQBAEQRAE//xw+uGnn376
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
SUVORK5CYII=

--_004_SA7PR11MB9594D925EC8EBAC4760DAB13E8592SA7PR11MB9594namp_--
