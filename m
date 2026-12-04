Received: from alln-iport-3.cisco.com (alln-iport-3.cisco.com [173.37.142.90])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4986.1796379146266392058
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 02:12:26 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=XmBDrj4Y;
 spf=pass (domain: cisco.com, ip: 173.37.142.90, mailfrom: yurade@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=20097; q=dns/txt;
  s=iport01; t=1796379146; x=1797588746;
  h=from:to:subject:date:message-id:references:in-reply-to:
   mime-version;
  bh=XDQBE/5b8Lk3tvyrDP+e6jOC0NXKULeO72ScCZlH0K8=;
  b=XmBDrj4YyIx7/H+AzSZzc5EuYLR8JcDsmev9E1tI1c9gf8IvmSo1L+3N
   XBYukaBDusnvl38iE4kkqFU8dFPDRSFeKPJPVUEqzuDhCw65paGLTkEyK
   pj3sczKGEIIFwWdlK1hzwhbduRdzHtLBYDkoSiuNFPgap9HMtouGaTu/H
   DGC0AAjdtGJp+ho1JlaBW5FNVKyUxQXKNp9c0IXL1nJ/rto/+aAO3NeVz
   mOer49LtLPmJB/poVYs/2Mj264PSL/RL6JSOscZjMuLDe8zqMPmZpWGIl
   rSKe3nflmdqnlTARsskeKBRH5hl2+l8qK5lbR2FWiOZ8M3COlv2Ysctfs
   Q==;
X-CSE-ConnectionGUID: PAf6fAMtSPW6qTiT6GM8sg==
X-CSE-MsgGUID: GQ3nrw7oT6CcsPmKwMgrMg==
X-IPAS-Result: =?us-ascii?q?A0ApAABwkRJr/5UQJK1aHQEBAQEJARIBBQUBZYEXCAELA?=
 =?us-ascii?q?YE8MVMWcwKBIxovA4giA4RMX4ZZgiEDgROdF4F+DwEBAQ0CLgEVDQQBAYUFA?=
 =?us-ascii?q?o4kAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKAQEFAQEBAgEHBYEOE4ZPDZASA?=
 =?us-ascii?q?QEBAQMBEXcCAQgRAwEBAS8nCh0IAgQTCBqCYYIdFgcDNwMBAg6tVXMCiUsbN?=
 =?us-ascii?q?3iBNIEBg2kCQ9kcJIJDAQsUAYE4AYVBgx8BASuBNoJegSQYAYR+JxsbgXKBF?=
 =?us-ascii?q?UKCMjg+gQWBXAICgTURGh6DdoIwBIIiehIbgTkeZAmMBgEBgUiJVVJyIgMmM?=
 =?us-ascii?q?ywBVRMXCwcFgSVDAyovLSNLBS0dgSMSKRcRHlgbBgUSICpAQ1uBEoEDW4ErJ?=
 =?us-ascii?q?l4CH0QtFYF2AoJRgSNdAgFGQQ4HRVMJFg8+BRJHJCIIEgkBExosCoEaNTwJJ?=
 =?us-ascii?q?j8VDFsMCxoFGkcIAgsCDHIoERATHRwkLwUXJjwbB4EMJx0bFw4CKAYVIQuBC?=
 =?us-ascii?q?xoFBzRtPTcVGQMEgTUFlAwHXYIjfIEOASsELBYJfl8eBJMMCjmPHEeBNYIhi?=
 =?us-ascii?q?kOTW4E+CiiDe4wljT+IMheqcwuYfSONaJsTAgQCBAUCEQEBBoFoPIFZcBWCb?=
 =?us-ascii?q?gEzCUoZD5IkzW56AgkDLwEBBwIHDgMLgWiQAIIAAQE?=
IronPort-PHdr: A9a23:ZDVdfh2ABuNIMWhfsmDPmlBlVkEcU/3cNwoR7N8gk71RN//l9JX5N
 0uZ7vJo3xfFXoTevupNkPGe87vhVmoJ/YubvTgcfYZNWR4IhYRenwEpDMOfT0yuBPXrdCc9W
 s9FUTdY
IronPort-Data: A9a23:MDDvc6002Ef9BwfglvbD5Y1wkn2cJEfYwER7XKvMYLTBsI5bp2RTn
 GsaXmzSPqyMZmvye9B1O4W28x8P68TTnYBrSldk3Hw8FHgiRegpqji6wuYcGwvIc6UvmWo+t
 512huHodZ5yEzmE4Ef3b9ANlFEkvYmQXL3wFeXYDS54QA5gWU8JhAlq8wIDqtYAbeORXUXX6
 Lsen+WFYAX7gmQsbjpNg06+gEoHUMra6WtwUmMWPZinjHeG/1EJAZQWI72GLneQauF8Au6gS
 u/f+6qy92Xf8g1FIovNfmHTKxBirhb6ZGBiu1IOM0SQqkEqSh8ajs7XAMEhhXJ/0F1lqTzeJ
 OJl7vRcQS9xVkHFdX90vxNwS0mSNoUekFPLzOTWXcG7lyX7n3XQL/pGNGg4Y4Mx3/pMOV4Q7
 MAZFG4iS0CYiLfjqF67YrEEasULJc3vOsYb/3pn1zycVKxgSpHYSKKM7thdtNsyrpkRRrCFO
 YxAN3w2MEWojx5nYj/7DLovgf2hinTXeDxDo1XTrq0yi4TW5F0qjOCxboWPI7RmQ+16px2ev
 H2Z+FinKRoBDNm81h+K6Fej07qncSTTHdh6+KeD3vlyjVuew2YeBBEbWR6wpuO0okq/QM5Eb
 UsM9ywjqKI/+ECmQp/6RRLQnZKflhcYX9wVF6gx7xuAj/OOpQ2YHWMDCDVGbbTKqfMLeNDj7
 XfQ9/vBDj10u7rTQnWYnop4ZxvoUcTJBQfuvRM5cDY=
IronPort-HdrOrdr: A9a23:0fUXDKlBozjwfO7QN/uIZ/sWNPLpDfMliWdD5ihNYBxZY6Wkfp
 +V7ZcmPE7P6Ar5BktApTnZAtj+fZq9z/JICPoqTMmftWjdySeVxe5ZnPDfKlHbaknDH6tmpN
 tdmstFeZLN5DpB/LzHCWCDer5KrqjkgcWVbKXlvgpQpGpRGsddBnJCe36m+zpNNXB77PQCZf
 2hz/sCjQCNPV4QacO2DGQEWe/sm/3n/aiNXTc2QzQcxE2rlz2H1J7WeiL04j4uFx9fy7Yr9m
 bI1zf++riitP+DzBrd3X/47phdmtfto+EzSvBkjPJ7FhzcziKTIKhxUbyLuz445Mu17kwxrd
 XKqxA8e+xu9nL4ZAiO0FvQ8jil9Axrx27pyFeej3emi9f+XigGB81Igp8cWgfF6nAnoMp33M
 twriGkXttsfFH9dRbGlpz1viJR5w2JSL0Z4KguZklkIM4jgXlq3NUiFQ1uYc899WnBmfEa+a
 FVfbHhDbBtABKnRkGcmHVzy9qxWXl2NBKHTk8e/vGx6VFt7StEJ49y/r1Dop/Gn6hNEaWt64
 n/Q9dVvaALQckMYa1nAuAdBcOxF2zWWBrJdHmfOFL9Ccg8SjnwQrPMkfwIDduRCdQ15Yp3nI
 6EXEJTtGY0dU6rAcqS3IdT+hSIRGmmRzzixsxX+pA849THNffWGDzGTEprn9qrov0ZDMGeU/
 GvOIhOC/umKWf1A45G0wD3RpEXI3gDV88evMo9Rju104j2A5yvsvaefOfYJbLrHzphUmTjAm
 EbVDy2P8lE5lDDYA6PvPEQYQKbRqXSx+MFLEGBxZlg9GEkDPw4jjQo
X-Talos-CUID: 9a23:y4obMG1q/gy7MIy9TLZJM7xfIukrLHP06WvrG3DmEFpodOO6bA+L9/Yx
X-Talos-MUID: =?us-ascii?q?9a23=3AOPTDWwx2FGilMsTZbAonyKSW5BqaqIuXU0YXjso?=
 =?us-ascii?q?Bh5evPjdIPhSCqTutZ4Byfw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
Received: from alln-l-core-12.cisco.com ([173.36.16.149])
  by alln-iport-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 10:12:25 +0000
Received: from alln-opgw-3.cisco.com (alln-opgw-3.cisco.com [173.37.147.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-12.cisco.com (Postfix) with ESMTPS id 1F1E918000857
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 10:12:25 +0000 (GMT)
X-CSE-ConnectionGUID: 8A47k/FTTNuRf4DgpJb2ng==
X-CSE-MsgGUID: EGM5sl1WQYqi6TCHwg4wIg==
Authentication-Results: alln-opgw-3.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208,217";a="73110447"
Received: from mail-eastus2azon11011054.outbound.protection.outlook.com (HELO BN8PR05CU002.outbound.protection.outlook.com) ([52.101.57.54])
  by alln-opgw-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 10:12:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CI/YW98IHkPrN3UuHMJpCAWJK5sx+VEkdiinG2QEtMfw6LZgym1qm8l3wjWxLo4u5U0skTZrtuVMRrUg214R505wboUoBKJTU2yioU0tMXhZcdLrfwW/3jhbkfTywGiyvT7T1gAvf/yLeCgbvAb3aCqdqBq/WokNB34cPh6Zz0MtFDZWf4cEyAmFdjp8mDESCqvVvlLYeCNVFFjlf4Svo/IzIxPdduURUgullT1+idfh++gM2SXsXMaJtT90o8GUk5bOCRnOzDNiGC6W/hHJ9dgSREKpmZZYn6OMLk/5nK7CRxrESTtDaDuWZiH78sDjCmg8JlTcwpT6s1ovhXL4YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XDQBE/5b8Lk3tvyrDP+e6jOC0NXKULeO72ScCZlH0K8=;
 b=A2qwSg4CRxArykclKy3WnE5UQvJwjpd41hD2rDwfVp4hfvgoePteSXlHgnRT3CI/NXNrwMD8L68F3iZ3Klbiesbwmj2Isr+xrKyDrwIMpNywD3XIQvbsK4T9ymlNhCGkgP9XaXUj4M+/63lnVoMW814apPIMDHYmJazN5wopZKc5IfJX6dUxV5sswKvAboMlp47WBD2rscp1WelxL2Q7XYyKREawPXW/ZW+QInWv5sXjHHxAssXYz6bL0vMBVxr0bTvR/EjqZ5BxK4Ahn7uj7ARizZ/SjCxrS2+Lb8/1MB1Ogi5aSarS8LIqzG0yJm0yjbfhQpXxqwRr+/P+X0A/ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from BY1PR11MB8127.namprd11.prod.outlook.com (2603:10b6:a03:531::20)
 by SN7PR11MB7041.namprd11.prod.outlook.com (2603:10b6:806:298::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:12:22 +0000
Received: from BY1PR11MB8127.namprd11.prod.outlook.com
 ([fe80::a22a:283a:642b:9c74]) by BY1PR11MB8127.namprd11.prod.outlook.com
 ([fe80::a22a:283a:642b:9c74%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:12:22 +0000
From: "Yogita Urade -X (yurade - E INFOCHIPS PRIVATE LIMITED at Cisco)"
	<yurade@cisco.com>
To: "openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>, "Yogita Urade -X (yurade - E
 INFOCHIPS PRIVATE LIMITED at Cisco)" <yurade@cisco.com>
Subject: Re: [OE-core][wrynose][PATCH 2/2] avahi: Fix CVE-2026-59987
Thread-Topic: [OE-core][wrynose][PATCH 2/2] avahi: Fix CVE-2026-59987
Thread-Index: AQHdg9UTcVcvB9lckUa0U3o5oPKj5LdMp4Iz
Date: Fri, 4 Dec 2026 10:12:22 +0000
Message-ID: <BY1PR11MB812770B7347DC8C67F972EDCDE4A2@BY1PR11MB8127.namprd11.prod.outlook.com>
References: <20261204095125.3240890-1-yurade@cisco.com>
 <18EE042CD1F0D740.1012@lists.openembedded.org>
In-Reply-To: <18EE042CD1F0D740.1012@lists.openembedded.org>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY1PR11MB8127:EE_|SN7PR11MB7041:EE_
x-ms-office365-filtering-correlation-id: 0c7a37fe-b274-4748-eb15-08df51ef1679
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|261102123227099003|38070700021|56012099006|10067099003|261028144727099003|260925022911599003|260925021911599003|260925021311599003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261022113327099003|261021121427099003|261009223027099003|18002099003|22082099003|4143699003|11063799006|13003099007|8096899003|3023799007;
x-microsoft-antispam-message-info: AaH068Rw37dSBqCpK+J/RYCyU0hQ4F4PIe1qzZG+XDB0Jnqgc5Dy4fQFi4GRmkQIZ1U2Xgh7uMPmFq9vnTa9G75RijlHXwQw3tEUaj6ZNEdXS9dt9FAiuSgb/C3wShDPR1ci3Cx9o+PJWIZfFjtt95hDn7Hzik2x3jjDROf9T0LfdxLm6/5t782pFHLombufZhkahr1Rl5bKGyFdAqKyVGkSkUxblF7hiWUb2szteEkZ0yPZSLnz4ZUkfqwqcDpR+PLg27CbtP0l17xogx18qDSHiQeUxgjSywOj5BdoYKYR9v34Nb1pyM3Jw45WocUMcmbzfMvcLJhXsDqZI4tNJb7rSuUx5yM1mXFOS8TmHuqKfDvbUmt9F1P7yyynfAAL/j7UDFWerItlnsUIKNlKQQVriDUTBaEfuVrj1FoA+OmrYSxwwslZK3CFWK9T9XFkGuxR7wkqpOy4O02LsUR2TB2bQm0JvYOurf+XbLU8yzGbntohHPlas/hs/Db69rRSC8HPD1rE7u5iacz33mdMjkNmnbbxZ/Ld4vMpg1lgyslEEtEjE8XiqvK/VP8e1JkIBjIZPXCmaGE9yAR03zsUy8kM3hLDCoJWxA8EUioKiqqekbJ8wcFNFppTY8KqEmVaPRqlejy65xKtq8nRbChkbBijL2uMhlohujdTXQ52ubY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY1PR11MB8127.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261102123227099003)(38070700021)(56012099006)(10067099003)(261028144727099003)(260925022911599003)(260925021911599003)(260925021311599003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261022113327099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006)(13003099007)(8096899003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?jlgiKXdMVEEGPE6Cu7pAmYkeIJucatTSbHe8Ieo3NU6QYGP8c0bSt69b/E?=
 =?iso-8859-1?Q?OuLS77NPai/OQzio4eD2n4PxgicHDhvlEFMHSEHgmUCmhiv+gR0Cs6QZ18?=
 =?iso-8859-1?Q?ooflVNLW5UBQFusntMAnZxFMtuUJVW5RGfQtv4NFUr5u4yYVva1SYtzm8c?=
 =?iso-8859-1?Q?16BPBhrsrSeRT7PbpWAVlHZ/t/SJx7WRnQAIXlmiC8yT8SUcqIgqIYXc0e?=
 =?iso-8859-1?Q?fUJ1LZt8A9UgngqFP0eJo29FwUDh7MiuHNnSum341PZ96NgPZIqyfOevJV?=
 =?iso-8859-1?Q?vQoqQ55wRcR7J2AxsbRe0NmrWhy852+dG42fDyeBNis2P+7GZKFG6PMvuE?=
 =?iso-8859-1?Q?rxWHFzyIUtpY8Yzu0+IPtb7xesGsOlmwM/qUDPQD9QMQd7k42S5OW9Rcux?=
 =?iso-8859-1?Q?TpPxDsiupLwSJRxDHkmRAPIOYkCddE69NtnVCtpSZD9r8YxlaEiZyNpZer?=
 =?iso-8859-1?Q?9RzK0puFkS9EpkigJyqkKidso3xJpP+mNNJ+jefSYWdalcuX2KaQqDOf7W?=
 =?iso-8859-1?Q?EoDgzEydiFgE6eDxTfwsjQJ9C0CwTuNzjdKkerAwadMVyHEXhsvg68sUEJ?=
 =?iso-8859-1?Q?SzezMx8N8a57vPWSIjztlG8Wy36Kd7kmbzY5PBGoHZCloIwRAsTI7NR1JF?=
 =?iso-8859-1?Q?doS4DoOvqxTuYQgKJPaJxE6go51ugk+nZIGIdxA9exsN7ReDfichUWovno?=
 =?iso-8859-1?Q?9NZ30J1Kx/AfqVHHBl/5WZYYvBDFquBtz0G5m49/ffrSQOcU3R5c8DQq8w?=
 =?iso-8859-1?Q?YonDymPnVUjaeFwtR6s/xMioSkV6LFmSyl1Sbe4ZQLKTKl6uIc6V935amX?=
 =?iso-8859-1?Q?kmdCDjldpD7qKgi2ObUjHbAmoUbfmxdZgk3ANWtkwz0G0DJppsJWvGnjWE?=
 =?iso-8859-1?Q?K+1KCwXmnyJMdDPm54edyUHem3RvhdnvBW5dWRc7Hv4lCANpqL79fsL6sw?=
 =?iso-8859-1?Q?ARFfKani9tG6mdrF+vTWUt/f58n8pE/UEoKWPHPNj8X22rhi9fby69pzfU?=
 =?iso-8859-1?Q?u+X+mOMA4JVTwaZA0GK88DxcfwrkDRirwXttthTfreokcTH02kdWAkVJpM?=
 =?iso-8859-1?Q?oOW6zoLHSzg/M9w1IpNqM5jHZuqVuBbzXcLYHuTgdFVf/8QfH3z5Ltajig?=
 =?iso-8859-1?Q?L4sPzXf1JoFK5ZUqeD2W1Pd7VWwXcKzBueawVLsW4XVOeSLl1EX/oPTG5r?=
 =?iso-8859-1?Q?O6S1VvLtWPG8Nwbsqxa6qGwVzvJOtGpRkHgL0rilD80E6xuuS659Um1DBc?=
 =?iso-8859-1?Q?nffso4y+sjk7uFRXhfmKhAMbL30aEqzJMa4BC+KS5sBvesWJkvJvNwqiuL?=
 =?iso-8859-1?Q?5L8G6PqmOxLIVZVa6BUXJxY9rKr5PAvzrBhlCP4kz0ungL5jBymyI/wa52?=
 =?iso-8859-1?Q?Sg4ZUwq10oyBCXT5HrbEuKrQf6zvBPhkOstXIwIGD95WWpXQjXk5V9b3Vn?=
 =?iso-8859-1?Q?2HmEhaEG8dtqJXau8PHWUYZM5ZWDbczQ2+C/itIMYOnjA2SCGHGbzO82lh?=
 =?iso-8859-1?Q?Mb1GlTTpb/6uurjAGqpee6CnjHOygVirIuPf7OVp6qNx4cJ8501jf56q8O?=
 =?iso-8859-1?Q?gG2LOYcFwLEEEcdpWmdRlssK/kuaFl7PL+1JlYtv9HXMxQRjz8X1+JKFOc?=
 =?iso-8859-1?Q?NOUC8SNzij8/bT05mBR6T0Ziv7tVtbN8UUO/MhblSLUgne57hZt+1hH+l9?=
 =?iso-8859-1?Q?WJ5ZAqSfXNLbgFEVDV+bCh/2iMF/lviA2AyfHHH69RTiW+RLnrNvtFMx63?=
 =?iso-8859-1?Q?fWwykQGLTjO8zYfZFp6H+JYLrwQbydcPj/7tXB+1oPuZBIDIpmU48Z14ZR?=
 =?iso-8859-1?Q?SSiZPW7e5g=3D=3D?=
Content-Type: multipart/alternative;
	boundary="_000_BY1PR11MB812770B7347DC8C67F972EDCDE4A2BY1PR11MB8127namp_"
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: DB4PtgLYY58ZDOoOsQFlAHuZ7My0Nhe76yNnwtqbslANSZdKB6AtAQLBRW4D5xktC4+xkv1BqRLuUfIUPlCAAt/BCQyxBhs+vRWlNUgkG16+TOmNE1rhq7nBe2PTBejuxa53qg03zt7MyS4k0PDrT3yMO4Z0NRo9LtP+gljtAVZqJe7zU15yU0L7m5VH2CZjzpJ0wdn4AZcRRgGOeFTwe8tW7EiGPv1IXwHXRuS+D/dpz8C3LuLf6As923w4NZ4Xfx66H6aNlWugQNhzjFf+UujqTVV8Uba7STmUiRPPX9C6e62gkVOn/8UtG+1yFJAe+4iwD9d9Z2DmFIunEGf4yw==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BY1PR11MB8127.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c7a37fe-b274-4748-eb15-08df51ef1679
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 10:12:22.5313
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FSxGQshK2XW7Q1nsodM+nn73jEy4PiKeqVl0EgBE7HqYO7dAdDjoCtUg4zdztZbG0GyeNPP9v86z4e37bRL3/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7041
X-Outbound-Client-TLS: ANONYMOUS;alln-opgw-3.cisco.com [173.37.147.251];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 173.37.147.251, alln-opgw-3.cisco.com
X-Outbound-Node: alln-l-core-12.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 10:12:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251950

--_000_BY1PR11MB812770B7347DC8C67F972EDCDE4A2BY1PR11MB8127namp_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Kindly ignore this patch.

Regards,
Yogita
________________________________
From: Yogita Urade -X (yurade - E INFOCHIPS PRIVATE LIMITED at Cisco) via o=
penembedded-core <yurade=3Dcisco.com@lists.openembedded.org>
Sent: Friday, December 04, 2026 15:21
To: openembedded-core@lists.openembedded.org <openembedded-core@lists.opene=
mbedded.org>
Subject: [OE-core][wrynose][PATCH 2/2] avahi: Fix CVE-2026-59987

This patch applies the upstream fix as referenced in [3],
using the commits shown in [1] and [2].

[1] https://github.com/avahi/avahi/commit/41c005670c596e1f7c5fc00c5a47cffa8=
185ef25
[2] https://github.com/avahi/avahi/commit/5456796db28204c8dfc61b14814f52f4b=
3645530
[3] https://github.com/avahi/avahi/security/advisories/GHSA-4v6h-9g73-wm5j
[4] https://github.com/avahi/avahi/pull/939

Signed-off-by: Yogita Urade <yurade@cisco.com>
---
 meta/recipes-connectivity/avahi/avahi_0.8.bb  |  2 +
 .../avahi/files/CVE-2026-59987_p1.patch       | 64 +++++++++++++++++++
 .../avahi/files/CVE-2026-59987_p2.patch       | 43 +++++++++++++
 3 files changed, 109 insertions(+)
 create mode 100644 meta/recipes-connectivity/avahi/files/CVE-2026-59987_p1=
.patch
 create mode 100644 meta/recipes-connectivity/avahi/files/CVE-2026-59987_p2=
.patch

diff --git a/meta/recipes-connectivity/avahi/avahi_0.8.bb b/meta/recipes-co=
nnectivity/avahi/avahi_0.8.bb
index 7c4ec2b935..1ffb029200 100644
--- a/meta/recipes-connectivity/avahi/avahi_0.8.bb
+++ b/meta/recipes-connectivity/avahi/avahi_0.8.bb
@@ -43,6 +43,8 @@ SRC_URI =3D "${GITHUB_BASE_URI}/download/v${PV}/avahi-${P=
V}.tar.gz \
            file://CVE-2025-68471.patch \
            file://CVE-2026-34933-1.patch \
            file://CVE-2026-34933-2.patch \
+           file://CVE-2026-59987_p1.patch \
+           file://CVE-2026-59987_p2.patch \
            "

 GITHUB_BASE_URI =3D "https://github.com/avahi/avahi/releases/"
diff --git a/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p1.patch =
b/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p1.patch
new file mode 100644
index 0000000000..9c1f3c95e7
--- /dev/null
+++ b/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p1.patch
@@ -0,0 +1,64 @@
+From 41c005670c596e1f7c5fc00c5a47cffa8185ef25 Mon Sep 17 00:00:00 2001
+From: Evgeny Vereshchagin <evvers@ya.ru>
+Date: Mon, 22 Jun 2026 03:30:28 +0000
+Subject: [PATCH] common: make sure valid domain names can be normalized
+
+It fixes a bug where it was possible for unprivileged local users to
+crash avahi-daemon via D-Bus by calling the RecordBrowserNew method with
+bogus domain names. For example when the following commands were run
+```
+l=3D$(perl -e 'print(join(".", ("["x63)x15))')
+busctl call org.freedesktop.Avahi / org.freedesktop.Avahi.Server RecordBro=
wserNew "iisqqu" -- -1 -1 "$l" 0 0 0
+```
+avahi-daemon crashed with
+```
+avahi-daemon: dbus-protocol.c:984: dbus_prepare_record_browser_object: Ass=
ertion `key' failed.
+=3D=3D2424=3D=3D
+=3D=3D2424=3D=3D Process terminating with default action of signal 6 (SIGA=
BRT)
+=3D=3D2424=3D=3D    at 0x4B31DCC: __pthread_kill_implementation (in /usr/l=
ib64/libc.so.6)
+=3D=3D2424=3D=3D    by 0x4AD6F8D: raise (in /usr/lib64/libc.so.6)
+=3D=3D2424=3D=3D    by 0x4ABE7B2: abort (in /usr/lib64/libc.so.6)
+=3D=3D2424=3D=3D    by 0x4ABF803: __libc_message_impl.cold (in /usr/lib64/=
libc.so.6)
+=3D=3D2424=3D=3D    by 0x4ACEE44: __assert_fail (in /usr/lib64/libc.so.6)
+=3D=3D2424=3D=3D    by 0x4002FB8: dbus_prepare_record_browser_object.cold =
(dbus-protocol.c:984)
+=3D=3D2424=3D=3D    by 0x400E4E9: dbus_select_browser.isra.0 (dbus-protoco=
l.c:1119)
+=3D=3D2424=3D=3D    by 0x400FCA0: msg_server_impl (dbus-protocol.c:1185)
+=3D=3D2424=3D=3D    by 0x4A75DA3: dbus_connection_dispatch (in /usr/lib64/=
libdbus-1.so.3.38.3)
+=3D=3D2424=3D=3D    by 0x4014122: dispatch_timeout_callback.lto_priv.0 (db=
us-watch-glue.c:105)
+=3D=3D2424=3D=3D    by 0x489CB4F: avahi_simple_poll_dispatch (in /usr/lib6=
4/libavahi-common.so.3.5.4)
+=3D=3D2424=3D=3D    by 0x4004EF7: run_server (main.c:1279)
+=3D=3D2424=3D=3D    by 0x4004EF7: main (main.c:1708)
+```
+
+https://github.com/avahi/avahi/security/advisories/GHSA-4v6h-9g73-wm5j
+
+CVE: CVE-2026-59987
+Upstream-Status: Backport [https://github.com/avahi/avahi/commit/41c005670=
c596e1f7c5fc00c5a47cffa8185ef25]
+
+Signed-off-by: Yogita Urade <yurade@cisco.com>
+---
+ avahi-common/domain.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/avahi-common/domain.c b/avahi-common/domain.c
+index 88c6f01..5923a29 100644
+--- a/avahi-common/domain.c
++++ b/avahi-common/domain.c
+@@ -369,11 +369,15 @@ int avahi_is_valid_service_subtype(const char *t) {
+
+ int avahi_is_valid_domain_name(const char *t) {
+     int is_first =3D 1;
++    char normalized[AVAHI_DOMAIN_NAME_MAX];
+     assert(t);
+
+     if (strlen(t) >=3D AVAHI_DOMAIN_NAME_MAX)
+         return 0;
+
++    if (!(avahi_normalize_name(t, normalized, sizeof(normalized))))
++        return 0;
++
+     do {
+         char label[AVAHI_LABEL_MAX];
+
+--
+2.43.0
diff --git a/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p2.patch =
b/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p2.patch
new file mode 100644
index 0000000000..527c37eab2
--- /dev/null
+++ b/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p2.patch
@@ -0,0 +1,43 @@
+From 5456796db28204c8dfc61b14814f52f4b3645530 Mon Sep 17 00:00:00 2001
+From: Evgeny Vereshchagin <evvers@ya.ru>
+Date: Mon, 22 Jun 2026 02:07:24 +0000
+Subject: [PATCH] ci: add tests to make sure valid domain names can be norm=
alized
+
+The unit test makes sure the specific domain name is rejected, the fuzz
+target makes sure that the invariant holds in general and the
+integration test makes sure that it all actually works via D-Bus without
+crashing anywhere.
+
+CVE: CVE-2026-59987
+Upstream-Status: Backport [https://github.com/avahi/avahi/commit/5456796db=
28204c8dfc61b14814f52f4b3645530]
+
+Backport Changes:
+- Adapted the focused domain-name unit test to Avahi 0.8; the upstream fuz=
z
+  target and D-Bus smoke-test file are absent from this source version.
+
+Signed-off-by: Yogita Urade <yurade@cisco.com>
+---
+ avahi-common/domain-test.c | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/avahi-common/domain-test.c b/avahi-common/domain-test.c
+index 3acc1c1..ca70a40 100644
+--- a/avahi-common/domain-test.c
++++ b/avahi-common/domain-test.c
+@@ -120,6 +120,14 @@ int main(AVAHI_GCC_UNUSED int argc, AVAHI_GCC_UNUSED =
char *argv[]) {
+     assert(avahi_is_valid_domain_name("."));
+     assert(avahi_is_valid_domain_name(""));
+
++    assert(!avahi_is_valid_domain_name(
++        "[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[.=
"
++        "[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[.=
"
++        "[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[.=
"
++        "[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[.=
"
++        "["
++    ));
++
+     assert(avahi_normalize_name(".", t, sizeof(t)));
+     assert(avahi_normalize_name("", t, sizeof(t)));
+
+--
+2.35.6
--
2.35.6


--_000_BY1PR11MB812770B7347DC8C67F972EDCDE4A2BY1PR11MB8127namp_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<span style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-siz=
e: 12pt;">Kindly ignore this patch.&nbsp;</span></div>
<div class=3D"elementToProof" style=3D"font-family: Calibri, Arial, Helveti=
ca, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Calibri, Arial, Helveti=
ca, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Regards,</div>
<div class=3D"elementToProof" style=3D"font-family: Calibri, Arial, Helveti=
ca, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Yogita</div>
<hr style=3D"display: inline-block; width: 98%;">
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<b>From:</b> Yogita Urade -X (yurade - E INFOCHIPS PRIVATE LIMITED at Cisco=
) via openembedded-core &lt;yurade=3Dcisco.com@lists.openembedded.org&gt;<b=
r>
<b>Sent:</b> Friday, December 04, 2026 15:21<br>
<b>To:</b> openembedded-core@lists.openembedded.org &lt;openembedded-core@l=
ists.openembedded.org&gt;<br>
<b>Subject:</b> [OE-core][wrynose][PATCH 2/2] avahi: Fix CVE-2026-59987 </d=
iv>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-size: 11pt;">This patch applies the upstream fix as refe=
renced in [3],<br>
using the commits shown in [1] and [2].<br>
<br>
[1] <a href=3D"https://github.com/avahi/avahi/commit/41c005670c596e1f7c5fc0=
0c5a47cffa8185ef25" id=3D"OWAec2b112e-3621-ae50-933c-77a5c7c9afe3" class=3D=
"OWAAutoLink" data-auth=3D"NotApplicable">
https://github.com/avahi/avahi/commit/41c005670c596e1f7c5fc00c5a47cffa8185e=
f25</a><br>
[2] <a href=3D"https://github.com/avahi/avahi/commit/5456796db28204c8dfc61b=
14814f52f4b3645530" id=3D"OWA71d16912-cd59-f359-c8bb-acb20604887f" class=3D=
"OWAAutoLink" data-auth=3D"NotApplicable">
https://github.com/avahi/avahi/commit/5456796db28204c8dfc61b14814f52f4b3645=
530</a><br>
[3] <a href=3D"https://github.com/avahi/avahi/security/advisories/GHSA-4v6h=
-9g73-wm5j" id=3D"OWA201e6726-64a4-6b04-6003-532eab60a957" class=3D"OWAAuto=
Link" data-auth=3D"NotApplicable">
https://github.com/avahi/avahi/security/advisories/GHSA-4v6h-9g73-wm5j</a><=
br>
[4] <a href=3D"https://github.com/avahi/avahi/pull/939" id=3D"OWAeced7021-7=
8f2-8c0d-5c61-ac14166239ff" class=3D"OWAAutoLink" data-auth=3D"NotApplicabl=
e">
https://github.com/avahi/avahi/pull/939</a><br>
<br>
Signed-off-by: Yogita Urade &lt;yurade@cisco.com&gt;<br>
---<br>
&nbsp;meta/recipes-connectivity/avahi/avahi_0.8.bb&nbsp; |&nbsp; 2 +<br>
&nbsp;.../avahi/files/CVE-2026-59987_p1.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; | 64 +++++++++++++++++++<br>
&nbsp;.../avahi/files/CVE-2026-59987_p2.patch&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp; | 43 +++++++++++++<br>
&nbsp;3 files changed, 109 insertions(+)<br>
&nbsp;create mode 100644 meta/recipes-connectivity/avahi/files/CVE-2026-599=
87_p1.patch<br>
&nbsp;create mode 100644 meta/recipes-connectivity/avahi/files/CVE-2026-599=
87_p2.patch<br>
<br>
diff --git a/meta/recipes-connectivity/avahi/avahi_0.8.bb b/meta/recipes-co=
nnectivity/avahi/avahi_0.8.bb<br>
index 7c4ec2b935..1ffb029200 100644<br>
--- a/meta/recipes-connectivity/avahi/avahi_0.8.bb<br>
+++ b/meta/recipes-connectivity/avahi/avahi_0.8.bb<br>
@@ -43,6 +43,8 @@ SRC_URI =3D &quot;${GITHUB_BASE_URI}/download/v${PV}/avah=
i-${PV}.tar.gz \<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=
=3D"file://CVE-2025-68471.patch" id=3D"OWAc9ffc282-a94d-40e8-01eb-e89106182=
4d3" class=3D"OWAAutoLink" data-auth=3D"NotApplicable">
file://CVE-2025-68471.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=
=3D"file://CVE-2026-34933-1.patch" id=3D"OWAe2a4c584-140b-947e-f92f-60f7512=
61806" class=3D"OWAAutoLink" data-auth=3D"NotApplicable">
file://CVE-2026-34933-1.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=
=3D"file://CVE-2026-34933-2.patch" id=3D"OWAa7a60890-44b7-b897-dd66-648ccd8=
d52b6" class=3D"OWAAutoLink" data-auth=3D"NotApplicable">
file://CVE-2026-34933-2.patch</a> \<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"fi=
le://CVE-2026-59987_p1.patch" id=3D"OWA3f89aa1e-550d-0028-6bf0-8d65f4db989c=
" class=3D"OWAAutoLink" data-auth=3D"NotApplicable">
file://CVE-2026-59987_p1.patch</a> \<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href=3D"fi=
le://CVE-2026-59987_p2.patch" id=3D"OWAd8c50e6c-27ab-71a1-25f7-25d7ded7e043=
" class=3D"OWAAutoLink" data-auth=3D"NotApplicable">
file://CVE-2026-59987_p2.patch</a> \<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;<b=
r>
&nbsp;<br>
&nbsp;GITHUB_BASE_URI =3D &quot;<a href=3D"https://github.com/avahi/avahi/r=
eleases/" id=3D"OWA366d6729-ce1a-1dcf-5ef3-5c82b68f2a43" class=3D"OWAAutoLi=
nk" data-auth=3D"NotApplicable">https://github.com/avahi/avahi/releases/</a=
>&quot;<br>
diff --git a/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p1.patch =
b/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p1.patch<br>
new file mode 100644<br>
index 0000000000..9c1f3c95e7<br>
--- /dev/null<br>
+++ b/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p1.patch<br>
@@ -0,0 +1,64 @@<br>
+From 41c005670c596e1f7c5fc00c5a47cffa8185ef25 Mon Sep 17 00:00:00 2001<br>
+From: Evgeny Vereshchagin &lt;evvers@ya.ru&gt;<br>
+Date: Mon, 22 Jun 2026 03:30:28 +0000<br>
+Subject: [PATCH] common: make sure valid domain names can be normalized<br=
>
+<br>
+It fixes a bug where it was possible for unprivileged local users to<br>
+crash avahi-daemon via D-Bus by calling the RecordBrowserNew method with<b=
r>
+bogus domain names. For example when the following commands were run<br>
+```<br>
+l=3D$(perl -e 'print(join(&quot;.&quot;, (&quot;[&quot;x63)x15))')<br>
+busctl call org.freedesktop.Avahi / org.freedesktop.Avahi.Server RecordBro=
wserNew &quot;iisqqu&quot; -- -1 -1 &quot;$l&quot; 0 0 0<br>
+```<br>
+avahi-daemon crashed with<br>
+```<br>
+avahi-daemon: dbus-protocol.c:984: dbus_prepare_record_browser_object: Ass=
ertion `key' failed.<br>
+=3D=3D2424=3D=3D<br>
+=3D=3D2424=3D=3D Process terminating with default action of signal 6 (SIGA=
BRT)<br>
+=3D=3D2424=3D=3D&nbsp;&nbsp;&nbsp; at 0x4B31DCC: __pthread_kill_implementa=
tion (in /usr/lib64/libc.so.6)<br>
+=3D=3D2424=3D=3D&nbsp;&nbsp;&nbsp; by 0x4AD6F8D: raise (in /usr/lib64/libc=
.so.6)<br>
+=3D=3D2424=3D=3D&nbsp;&nbsp;&nbsp; by 0x4ABE7B2: abort (in /usr/lib64/libc=
.so.6)<br>
+=3D=3D2424=3D=3D&nbsp;&nbsp;&nbsp; by 0x4ABF803: __libc_message_impl.cold =
(in /usr/lib64/libc.so.6)<br>
+=3D=3D2424=3D=3D&nbsp;&nbsp;&nbsp; by 0x4ACEE44: __assert_fail (in /usr/li=
b64/libc.so.6)<br>
+=3D=3D2424=3D=3D&nbsp;&nbsp;&nbsp; by 0x4002FB8: dbus_prepare_record_brows=
er_object.cold (dbus-protocol.c:984)<br>
+=3D=3D2424=3D=3D&nbsp;&nbsp;&nbsp; by 0x400E4E9: dbus_select_browser.isra.=
0 (dbus-protocol.c:1119)<br>
+=3D=3D2424=3D=3D&nbsp;&nbsp;&nbsp; by 0x400FCA0: msg_server_impl (dbus-pro=
tocol.c:1185)<br>
+=3D=3D2424=3D=3D&nbsp;&nbsp;&nbsp; by 0x4A75DA3: dbus_connection_dispatch =
(in /usr/lib64/libdbus-1.so.3.38.3)<br>
+=3D=3D2424=3D=3D&nbsp;&nbsp;&nbsp; by 0x4014122: dispatch_timeout_callback=
.lto_priv.0 (dbus-watch-glue.c:105)<br>
+=3D=3D2424=3D=3D&nbsp;&nbsp;&nbsp; by 0x489CB4F: avahi_simple_poll_dispatc=
h (in /usr/lib64/libavahi-common.so.3.5.4)<br>
+=3D=3D2424=3D=3D&nbsp;&nbsp;&nbsp; by 0x4004EF7: run_server (main.c:1279)<=
br>
+=3D=3D2424=3D=3D&nbsp;&nbsp;&nbsp; by 0x4004EF7: main (main.c:1708)<br>
+```<br>
+<br>
+https://github.com/avahi/avahi/security/advisories/GHSA-4v6h-9g73-wm5j<br>
+<br>
+CVE: CVE-2026-59987<br>
+Upstream-Status: Backport [<a href=3D"https://github.com/avahi/avahi/commi=
t/41c005670c596e1f7c5fc00c5a47cffa8185ef25" id=3D"OWAa56e99ed-ed43-a9b9-872=
6-8668884787cc" class=3D"OWAAutoLink" data-auth=3D"NotApplicable">https://g=
ithub.com/avahi/avahi/commit/41c005670c596e1f7c5fc00c5a47cffa8185ef25</a>]<=
br>
+<br>
+Signed-off-by: Yogita Urade &lt;yurade@cisco.com&gt;<br>
+---<br>
+ avahi-common/domain.c | 4 ++++<br>
+ 1 file changed, 4 insertions(+)<br>
+<br>
+diff --git a/avahi-common/domain.c b/avahi-common/domain.c<br>
+index 88c6f01..5923a29 100644<br>
+--- a/avahi-common/domain.c<br>
++++ b/avahi-common/domain.c<br>
+@@ -369,11 +369,15 @@ int avahi_is_valid_service_subtype(const char *t) {<=
br>
+<br>
+ int avahi_is_valid_domain_name(const char *t) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp; int is_first =3D 1;<br>
++&nbsp;&nbsp;&nbsp; char normalized[AVAHI_DOMAIN_NAME_MAX];<br>
+&nbsp;&nbsp;&nbsp;&nbsp; assert(t);<br>
+<br>
+&nbsp;&nbsp;&nbsp;&nbsp; if (strlen(t) &gt;=3D AVAHI_DOMAIN_NAME_MAX)<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return 0;<br>
+<br>
++&nbsp;&nbsp;&nbsp; if (!(avahi_normalize_name(t, normalized, sizeof(norma=
lized))))<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return 0;<br>
++<br>
+&nbsp;&nbsp;&nbsp;&nbsp; do {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; char label[AVAHI_LABEL_MA=
X];<br>
+<br>
+--<br>
+2.43.0<br>
diff --git a/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p2.patch =
b/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p2.patch<br>
new file mode 100644<br>
index 0000000000..527c37eab2<br>
--- /dev/null<br>
+++ b/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p2.patch<br>
@@ -0,0 +1,43 @@<br>
+From 5456796db28204c8dfc61b14814f52f4b3645530 Mon Sep 17 00:00:00 2001<br>
+From: Evgeny Vereshchagin &lt;evvers@ya.ru&gt;<br>
+Date: Mon, 22 Jun 2026 02:07:24 +0000<br>
+Subject: [PATCH] ci: add tests to make sure valid domain names can be norm=
alized<br>
+<br>
+The unit test makes sure the specific domain name is rejected, the fuzz<br=
>
+target makes sure that the invariant holds in general and the<br>
+integration test makes sure that it all actually works via D-Bus without<b=
r>
+crashing anywhere.<br>
+<br>
+CVE: CVE-2026-59987<br>
+Upstream-Status: Backport [<a href=3D"https://github.com/avahi/avahi/commi=
t/5456796db28204c8dfc61b14814f52f4b3645530" id=3D"OWAb550003b-47cb-dcb8-022=
a-edc676d584af" class=3D"OWAAutoLink" data-auth=3D"NotApplicable">https://g=
ithub.com/avahi/avahi/commit/5456796db28204c8dfc61b14814f52f4b3645530</a>]<=
br>
+<br>
+Backport Changes:<br>
+- Adapted the focused domain-name unit test to Avahi 0.8; the upstream fuz=
z<br>
+&nbsp; target and D-Bus smoke-test file are absent from this source versio=
n.<br>
+<br>
+Signed-off-by: Yogita Urade &lt;yurade@cisco.com&gt;<br>
+---<br>
+ avahi-common/domain-test.c | 8 ++++++++<br>
+ 1 file changed, 8 insertions(+)<br>
+<br>
+diff --git a/avahi-common/domain-test.c b/avahi-common/domain-test.c<br>
+index 3acc1c1..ca70a40 100644<br>
+--- a/avahi-common/domain-test.c<br>
++++ b/avahi-common/domain-test.c<br>
+@@ -120,6 +120,14 @@ int main(AVAHI_GCC_UNUSED int argc, AVAHI_GCC_UNUSED =
char *argv[]) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp; assert(avahi_is_valid_domain_name(&quot;.&quot;))=
;<br>
+&nbsp;&nbsp;&nbsp;&nbsp; assert(avahi_is_valid_domain_name(&quot;&quot;));=
<br>
+<br>
++&nbsp;&nbsp;&nbsp; assert(!avahi_is_valid_domain_name(<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;[[[[[[[[[[[[[[[[[[[[[[[[=
[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[.&quot;<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;[[[[[[[[[[[[[[[[[[[[[[[[=
[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[.&quot;<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;[[[[[[[[[[[[[[[[[[[[[[[[=
[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[.&quot;<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;[[[[[[[[[[[[[[[[[[[[[[[[=
[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[.&quot;<br>
++&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;[&quot;<br>
++&nbsp;&nbsp;&nbsp; ));<br>
++<br>
+&nbsp;&nbsp;&nbsp;&nbsp; assert(avahi_normalize_name(&quot;.&quot;, t, siz=
eof(t)));<br>
+&nbsp;&nbsp;&nbsp;&nbsp; assert(avahi_normalize_name(&quot;&quot;, t, size=
of(t)));<br>
+<br>
+--<br>
+2.35.6<br>
--<br>
2.35.6<br>
<br>
</div>
</body>
</html>

--_000_BY1PR11MB812770B7347DC8C67F972EDCDE4A2BY1PR11MB8127namp_--
