Received: from alln-iport-6.cisco.com (alln-iport-6.cisco.com [173.37.142.93])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12467.1796634245496913733
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:04:05 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=jn2Dkfa4;
 spf=pass (domain: cisco.com, ip: 173.37.142.93, mailfrom: asparmar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5199; q=dns/txt;
  s=iport01; t=1796634245; x=1797843845;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:mime-version;
  bh=e/74u0W2+9JgI8PE2GqrWNjcRflcNxfEy/1TMn2iv/U=;
  b=jn2Dkfa4czFbqfedr5IEAnWA8Szo4qrwCfvY6mTc5PGLchOHoSs2jvKT
   MZ4uuKuzjW+WQAlmRxcbB9km+sBaZsZ509grzyEEWZmMgKFv5Qduivo+A
   xA/fRdwhxMQdBSUX1srA6K2pcNq4BxJU0qKzWL87wYSJ1w6m1nZdTUVan
   UIIH7TgF1yS6YDj6sEARi+8XkY5BQiKRyzR5F8/FHemcmMaWFQlplugBp
   7Zzc/NNQ5xWBxyXpFdXljKFM5dHLP9wUEnqM1iaqKM/VWWw24/Lms+tOd
   nhaP3hHq9nWcuzSGBEzP7HEVOXKc12aENqlvhR5Nzld/l8uT+DBWARCwb
   g==;
X-CSE-ConnectionGUID: t48qgghxRomf3ErVwuhFsw==
X-CSE-MsgGUID: s2k02VUFRBu6ny1MzmkIbw==
X-IPAS-Result: =?us-ascii?q?A0CfAwAndRZr/4wQJK1agS6BK4E9MVOBCQKBERJJAwGII?=
 =?us-ascii?q?QOFK4h9niqBfg8BAQENAi4BFQ0EAQGFBQKOJAImNAkOAQIEAwIDAQEBAQEBA?=
 =?us-ascii?q?QEBAQEBCgEBBQEBAQIBBwWBDhOGTw2QEgEBAQEDARFnEAIBCAQNBAEBAS4nC?=
 =?us-ascii?q?h0IAgQBDQUIGoJhgh0WQQMBAg6uU3MCih14gTSBAeA3BhWBOIVCgx8BASuBN?=
 =?us-ascii?q?oJegSQYARuEYycbG4FygRVCgmo+gQWBXAKBNyuEFIIwBIIiehIbgjsJjAYBA?=
 =?us-ascii?q?YFIiXJSciIDJjMsAVUTFwsHBYElEDMDKi8tI0sFLR1wDCcSKRcRHlgbBgUSI?=
 =?us-ascii?q?CpAQ1uBEoEDW4ErJl0BAh9ELRWBdgKCUYEjXQIBRkEOB0VTCSU+BRJHJCIIE?=
 =?us-ascii?q?gkBExosCoEaNTwJJj8VDFsMCxoFGkcIAgsCDHIoERATHRwkLwUXJjwbB4EMJ?=
 =?us-ascii?q?x0bFw4CKAYVIQuBCxoFB2ZtPTcGDxkDBIE1BZQsB12EUwZPgV2jDYF8oX0KK?=
 =?us-ascii?q?IN7jCWNP4gyF6pzC5h9I41omxMCBAIEBQIRAQEGgWg8K4EucBWCbgEBMhNAG?=
 =?us-ascii?q?Q+SJIUTySd6AgEIAy8BAQcCBw4DC4FokACCAAEB?=
IronPort-PHdr: A9a23:UH+cix0/+A8yj0x9smDPmlBlVkEcU/3cNwoR7N8gk71RN//l9JX5N
 0uZ7vJo3xfFXoTevupNkPGe87vhVmoJ/YubvTgcfYZNWR4IhYRenwEpDMOfT0yuBPXrdCc9W
 s9FUTdY
IronPort-Data: A9a23:8741o62cmK0uC8vdO/bD5Ytwkn2cJEfYwER7XKvMYLTBsI5bp2MGy
 GccW2HSaKmMY2L1e9AjPIjk9BkB7cLVnNU2Sgtu3Hw8FHgiRegpqji6wuYcGwvIc6UvmWo+t
 512huHodZ5yEzmE4Ef3b9ANlFEkvYmQXL3wFeXYDS54QA5gWU8JhAlq8wIDqtYAbeORXUXX6
 Lsen+WFYAX7gmQsbTpNg06+gEoHUMra6WtwUmMWPZinjHeG/1EJAZQWI72GLneQauF8Au6gS
 u/f+6qy92Xf8g1FIovNfmHTKxBirhb6ZGBiu1IOM0SQqkEqSh8ajs7XAMEhhXJ/0F1lqTzeJ
 OJl7vRcQS9xVkHFdX90vxNwS0mSNoUekFPLzOTWXcG7lyX7n3XQL/pGEB1mJIIX+vZNBmRAr
 tECFi8Qbj6YmLfjqF67YrEEasULJc3vOsYb/3pn1zycVa1gSpHYSKKM7thdtNsyrpkRRrCFO
 YxAN3w2MEyojx5nYj/7DLo3h/+hnHz2aRVTqUmeouw85G27IAlZgeG9b4OPJIHVLSlTtl3Cp
 TqcwVnXODsHatqOkB+X93GNjPCayEsXX6pXTtVU7MVCh0WewGEWAhAaWVa35PK+kEOWX9NEN
 1dS/TIjq6U3/kGnQtTxGRqirxa5UgU0Ut5UFag+rQqK0KeRu13fDWkfRTkHY9sj3CMreQEXO
 payt4qBLRRksaaeTjSW8bL8kN94EXF9wbMqDcPccTY43g==
IronPort-HdrOrdr: A9a23:YXOlZaAbxABhIGvlHeissseALOsnbusQ8zAXPh9KOH9om52j9/
 xGws576fatskduZJhBo7y90KnpewK7yXcH2/hhAV7CZniohILGFvAZ0WKP+UyFJ8S6zJ8j6U
 4CSdkxNDSTNykGsS+S2mDReLhQoqjjzEnrv5aj854Hd3ASV0gU1XYDNu/tKDwPeOApP+tfKL
 OsouB8i36Lf3MRYs6nBn8DcdTiirTw/q7OUFotPTJizBOBow+JxdfBfiSw71MzQjlPybAt/S
 z/lRDl5qKsive/yhXN/W7e5ZZblbLau5p+7cq35fQ9G3HJsEKFdY5hU7qNsHQeu+e08msnl9
 HKvlMJI9lzw2m5RBD3nTLdny3blBo+4X7rzlGVxVH5p9bieT48A81dwapEbxri7VY6tt0U6t
 MI44vZjesTMfrzplW72zH6bWAtqqNymwt6rQcntQ0abWLZUs4IkWVQxjIPLH5KJlOL1GluKp
 gcMCib3ocXTXqqK1bEo2Jo3NugGl43HhuAXww+n/b96UkNoJi8pHFomPD2WRw7hc8Ao5Uo3Z
 W3Do140L5JVcMYdqR7GaMIRta2EHXERVbWPHuVOkmPLtBMB5vhke++3FwO3pDgRLUYiJ8p3J
 jRWlJRsmA/P0roFM2VxZVOthTAWn+0UzjhwtxXo8ERgMyxeJP7dSmYDFw+mcqppPsSRsXdRv
 aoIZpTR/vuN3HnF4pF1xD3H5NSNX4dWssIvctTYSPCnuvbbonx8uDLevfaI7TgVT4iR2PkG3
 MGGCP+Ic1Rh3rbE0MQQCKhLU8FVnaPiq6YSpKqitT74LJ9QrFxjg==
X-Talos-CUID: 9a23:VFZWJWHviE+49JC4qmJ7qB4NFc8lYkfayXmLDlWGFntpZqaKHAo=
X-Talos-MUID: =?us-ascii?q?9a23=3AzFFT+g3aAaDRsZ2QkqeMXWVEzTUj+P6tUBozrLs?=
 =?us-ascii?q?8kdTaMz0pHiWYjxW9Xdpy?=
X-IronPort-Anti-Spam-Filtered: true
Received: from alln-l-core-03.cisco.com ([173.36.16.140])
  by alln-iport-6.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 07 Dec 2026 09:04:04 +0000
Received: from alln-opgw-3.cisco.com (alln-opgw-3.cisco.com [173.37.147.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-03.cisco.com (Postfix) with ESMTPS id 61AD218000420
	for <openembedded-core@lists.openembedded.org>; Mon,  7 Dec 2026 09:04:04 +0000 (GMT)
X-CSE-ConnectionGUID: mtY3W/Q7ScG24F01XH5TPg==
X-CSE-MsgGUID: owDi40k8Qq+287m6KLlC6Q==
Authentication-Results: alln-opgw-3.cisco.com; dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,83,1794873600"; 
   d="scan'208,217";a="73284955"
Received: from mail-westus3azon11012028.outbound.protection.outlook.com (HELO PH8PR06CU001.outbound.protection.outlook.com) ([40.107.209.28])
  by alln-opgw-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 07 Dec 2026 09:04:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wFmbVNkxufLafnV+4h5jzOJiAfw8kH9iFSVPT5nkQfj4OqBHxOkTW5gA+6K+q75lEXJwggh4fBv5ffeBrWZaxg9f9k+lLwfYp2+8xuxkLN398QlT9AcoWQlNKQmjeyNfYDZmIRQLp6i7uvltsLdZ16x7tP1pJWdhvJEViWDp0yfazLWxl5GyCGHGUJndN5BAFAIORY42R05YcjHqPM8vrSMIl0vSVRBZ1O/wkwmD8fpbh3uerzMV6sfkY51qyxgSDUEN+vWBRoZ6bAnp3oK0scALsmoo4JV2w2N7+nGJvCLD+NXQrBfAXfN3CmDmmig3Is2H3ZjxzHjw+EeLFePbUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e/74u0W2+9JgI8PE2GqrWNjcRflcNxfEy/1TMn2iv/U=;
 b=ZsG+ZZY47rwJcyGNehvl0KvFKK93hpkAMRQLvOl96euEILkBHUothvrvU59Fw4JJjNRGbKp590s1STptO25nKW9JcXiIY70ZCjeHZFfHZj9etMStgqiG0q/SW1u3L1wJsL1H2U9JI6b269Ei9oozvhozdZbz4hroSrWQHTDvOLqBE9RGPU80w0QcARW3SCemsiGfaIOwqqK7sKSFUQ9A+rTpxQI94+Ef3oOZA1gzFHfc5bFelgZeo95rsUkjZLkbpui/iAuZhu8v9rSidor79IqhiebtlFsCOD51BPImgjEoZLuol3q82Xqi76A3QYzZMbGFCff8UrEnfa/sxcMsvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by CY5PR11MB6164.namprd11.prod.outlook.com (2603:10b6:930:27::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:04:01 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:04:01 +0000
From: "Ashishkumar Parmar -X (asparmar - E INFOCHIPS PRIVATE LIMITED at
 Cisco)" <asparmar@cisco.com>
To: Bastien Jauny <bastien.jauny@smile.fr>,
	"openembedded-core@lists.openembedded.org"
	<openembedded-core@lists.openembedded.org>
CC: "xe-linux-external (Internal Group)" <xe-linux-external@cisco.com>
Subject: RE: [OE-Core][wrynose][PATCH 8/8] cups: Fix CVE-2026-107885
Thread-Topic: [OE-Core][wrynose][PATCH 8/8] cups: Fix CVE-2026-107885
Thread-Index: AQHdeN4CWypDvG+qvkGtoljEl9qhYrdJxSEAgAecen8=
Date: Mon, 7 Dec 2026 09:04:01 +0000
Message-ID: <PH0PR11MB59023F93DD12D5D900FB0369CF572@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261120105720.2197092-1-asparmar@cisco.com>
 <20261120105720.2197092-9-asparmar@cisco.com>
 <DNA9BTNV9LF4.2S273CUE0OJBB@smile.fr>
In-Reply-To: <DNA9BTNV9LF4.2S273CUE0OJBB@smile.fr>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|CY5PR11MB6164:EE_
x-ms-office365-filtering-correlation-id: eb855043-64d5-4f0f-a7cc-08df54410925
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|11063799006|4143699003|261009223027099003|8096899003|13003099007|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261022113327099003|38070700021;
x-microsoft-antispam-message-info: n9jewzPEwpSDuMIVLhRuGBYlIvNG/KoOjUpbnSTvPIYGw3VOOaOfr5qBWuabVLzfkAfa5jYciqr5EePZunqU674bcpZXcl86Fb+yYjqKNl8k7d5BLLwzpLhK3x2/iX75tMKgNS9CN4JvUTkO2pz/pxMu9/F/joa67OmEKyiqFbpTHT3QUu9FSaEzN4aTcnVInsYidCRKFItD7n3fUo/glV7jLzAZ3sShniALmM41LM1ojblGcEy++FDX8IMb7kAwoV28Tc0R7CK9DBte4ZCb5vHepQYQUIOs0U+MwXmWHodMGXWAP7MhqFgKylbokPwcEW/rcj1Hqmbe8vzf+dL1ZzcpH9OWr4pA0bPNnkE8sMfw7fctjtkIeizMIyEkD83Cdt8VAQetrZ4RZNgeRdx+wKKYZ2UORuU/ce4BTEVdtPwBvjy2cz0pJpNC6Ty7tcp4oAp5GnLo7hcCQtOJpEs35u4f9er9CK4A3pNulUtiXnxpY/E5Pqyuq5ofqwSK6k+TK6KFmc4RekoXqXuGSH/69DTAwv7eZGikSIkuu0DH4otrtd6q0mPksHwdkrLmDxstH5wDiY7YCATJy0i6k8/skK0eWTbDBjKlBiMb7OnomLPU0AI1vNPVp0gEmG3eD9cRmfmLc9tUIAgg9DlFUO9FKv0JR/+LkRlSJbJUZ5jXClA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5902.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(4143699003)(261009223027099003)(8096899003)(13003099007)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261022113327099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?3PvnRQUWLpl0iNmthPHcC+fnzzOoUZWDaYR2jfi73Bqov/wgl5RUHSJ3Tq?=
 =?iso-8859-1?Q?Vw6G2ZEbsx6Am7c6RohEizo657Wo4Yyie8ADjKwFu8QJrCVmoVJHcG46oM?=
 =?iso-8859-1?Q?MrRtKzA3Ll8yAiwv0c5oFAR42ZIZ6KX93f1eqaKLOeHlrZchRL86nlh2LF?=
 =?iso-8859-1?Q?mpNn0qSPFgrCN51qsupdFh7AcfEeykTkSlTfSk88Mi+0vGz0k0yeijtF3H?=
 =?iso-8859-1?Q?FO1puABX9aeaYSQe489x5jtAY1sBSSmi/QoEby9WSglPiyouUeesRdf5Jo?=
 =?iso-8859-1?Q?T/NfG+VTl2+WDvaWHm6RQ0le21k3oJTexXk7VQk3JDj7A6zWV3iy3dkd0O?=
 =?iso-8859-1?Q?I4nDR2fnTNKgEFVQfC9YJRW5wJd5hKZWlFk/FmByZW1l5ZsCve824oy252?=
 =?iso-8859-1?Q?2RF6Tgyok7y+73ra5ronIdVqUXFf8vN2rFSPRKEhOL/6BmZMQ+AHtqhlTB?=
 =?iso-8859-1?Q?WtGNXYjFf/5b7o9XQ1XzvEzOdMdFis3nF9/mrnY/K7FYReoKNoTNW2f2Hl?=
 =?iso-8859-1?Q?+3zb6bCSqVxKCDOt8FWGJrBAxEKICA5I7phcntu2vdtxKRhWq0TjZfndy2?=
 =?iso-8859-1?Q?6dUxTlrS4+j41hOmmuPTpcBB0feba1MyPRxhD/iHREzZNG7XIf2+5sYiIJ?=
 =?iso-8859-1?Q?+9+3qx905vvm9aKBb64ubNpYPhVV4cKNbVJKwcYaHxLUEdujO8hsHYE+Ea?=
 =?iso-8859-1?Q?R55VZf++aVPRp6VfYjFg56i42v7SgbkTjYSuv55JCYp8SVO0YeUzpmqnRC?=
 =?iso-8859-1?Q?l6F/aVsFn0foZqHyoWvjtVePWG0apsWQbRWdE6I/o+Yd2Vb0w9KEtSyMPa?=
 =?iso-8859-1?Q?DGTIYqv5MHhXzEPq+FjmuAqpe3PcYgKHBQ6Tm+pPU0BtjVwD0Mw5zDTjlq?=
 =?iso-8859-1?Q?r3FdDdfgtM9EJs1g3KbudSh9uTu//eCKZkaHryG/+kCAa5gGEmfHhIg2Of?=
 =?iso-8859-1?Q?YjffdMV5azC8vNptAxMBygsn/XA41xdevfHebxCh16zZ6/n8xad1FMr+mS?=
 =?iso-8859-1?Q?bYdHSHLpGSPkqfdDk9B75bbIeRkP+dQyAixNT0S+ecGnAqxI8fJhE2IDz4?=
 =?iso-8859-1?Q?Ru8nokZ+jKUcOG2wZwogXhoEQq/6KU/mmdvQ7jIoAw8yOkxON0KrhHLHLV?=
 =?iso-8859-1?Q?Ff2VgYkOkq3WYDiG0wjtG3alfE1xuiH75CNplX84PyHRHI1wNddffjqZtA?=
 =?iso-8859-1?Q?Qu32f3imBVnGn0534cBlbnVd4r5yZFnR/7LLrtZDA6b4Ol2HHeuWIT72ht?=
 =?iso-8859-1?Q?eCuWgVJPJ5gLB9PXsgpCozno1dxDga5DWd1aFEIsLDnkYjHbDUdvwcaT20?=
 =?iso-8859-1?Q?aEWL/AJ/SyQLkZRtyMYrFRw15NGN3FGUYkOJ50kWjRRdZ58DZf4ekjT5/7?=
 =?iso-8859-1?Q?LMP5E+iaJVRG6bA0No/T3QGBZKQqkJ/q9EtQuLWXMGrFCpsTQUDPq2m44J?=
 =?iso-8859-1?Q?fioJX4NZuE/SJNR7GXuJS+afCXwUd6wZjIuGyhLLAr1fxgNOqDaxDewbvL?=
 =?iso-8859-1?Q?4iKOjd04YRKTlzMpnoebt30/uOYlJ7IYxODFZW5ALH6aQ2arSNhyRMw9l3?=
 =?iso-8859-1?Q?qtPPdAEk+jnhMcJHUUDR7PDx2xflgDyjKaxRuf0XHnPSJobFwwXfvPoP3o?=
 =?iso-8859-1?Q?c03dYCFvi2//Uph5FgryWRYNH4ypljYCdgEHCkytbb0fC84ZC3I/0Bc1ce?=
 =?iso-8859-1?Q?k1JesNHxwtZvo+EUOBnlWL0avOtFLaLkDkE/kUOr6NsL3jxSCi2TxFdTJ6?=
 =?iso-8859-1?Q?g9ZZrmpd721XkJsAlNppanN3CQdYltJ/kstUMknr25l4meuZnN2dq7HRU4?=
 =?iso-8859-1?Q?qrG39a0AKA=3D=3D?=
Content-Type: multipart/alternative;
	boundary="_000_PH0PR11MB59023F93DD12D5D900FB0369CF572PH0PR11MB5902namp_"
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: MfekjlHNH3qPhQv4yGnTBKqc3XIS13ojQM5g/doP98aou7G89g/Mbg4y19uqeMndgfuMsTY3uMgu+1rE3JV0FoqFD/LhCeJOUVFA5YA3Kwrzlj5GjNTnxn60gFkXjLqin/TsDU6R1L/v5zLqrp7GEk3Tu6xa13EXIgwkED68kKiGXVeg1Z+oKqFtZcYVl6j+1wA65rotWgPVeqx4u/zsvOQkFLpVmGVUApukZh4Qq2LZ1zmAiOMcwxKKiKjgvzzbtv7stxIdfm0zaaGYw+tXkQqZ06UV5HOQrYrGgJlQIVCTdWDH1eoznpWaAtthwjTqCXHlfK9WcZgMIPmla5XzJw==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb855043-64d5-4f0f-a7cc-08df54410925
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 09:04:01.1796
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QYf5seWFz4KEK1vW6lZtYBLtr86mqBpwhUB0pTd9CPgq2zTp2fJAlwuT4NCiXmpw0zXhc4ZKTxBal7Qdj0L7pQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6164
X-Outbound-Client-TLS: ANONYMOUS;alln-opgw-3.cisco.com [173.37.147.251];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 173.37.147.251, alln-opgw-3.cisco.com
X-Outbound-Node: alln-l-core-03.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 09:04:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252179

--_000_PH0PR11MB59023F93DD12D5D900FB0369CF572PH0PR11MB5902namp_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Bastien,

Thanks for the feedback. I have submitted the corresponding CUPS
CVE-2026-107885 fix for Blacksail:

[blacksail] cups: Fix CVE-2026-107885 - Patchwork<https://patchwork.yoctopr=
oject.org/project/oe-core/patch/20261207085246.3200053-1-asparmar@cisco.com=
/>

Regards,
Ashishkumar
________________________________
From: Bastien Jauny <bastien.jauny@smile.fr>
Sent: Wednesday, 02 December 2026 12:48:30
To: Ashishkumar Parmar -X (asparmar - E INFOCHIPS PRIVATE LIMITED at Cisco)=
 <asparmar@cisco.com>; openembedded-core@lists.openembedded.org <openembedd=
ed-core@lists.openembedded.org>
Cc: xe-linux-external (Internal Group) <xe-linux-external@cisco.com>
Subject: Re: [OE-Core][wrynose][PATCH 8/8] cups: Fix CVE-2026-107885

On Fri Nov 20, 2026 at 11:57 AM CET, Ashishkumar Parmar X (asparmar - E INF=
OCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Ashishkumar Parmar <asparmar@cisco.com>
>
> This patch applies the upstream fix referenced in [2], using the commit
> shown in [1].
>
> [1] https://github.com/OpenPrinting/cups/commit/6c61d23f5523055ec4374465e=
85d1dec9396994f
> [2] https://github.com/OpenPrinting/cups/security/advisories/GHSA-hhw5-qq=
mc-p6rg
>
> Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
>

Hi,

The CVE mentioned here is also affecting the version of cups present
upstream (2.4.20) so I will hold on this one for the moment.

Could you submit this patch to blacksail? I see it has also been
submitted for scarthgap, so this will allow us to unlock downstream too.

Thanks,
--
Bastien Jauny
Smile


--_000_PH0PR11MB59023F93DD12D5D900FB0369CF572PH0PR11MB5902namp_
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
<div class=3D"elementToProof">Hi Bastien,<br>
<br>
Thanks for the feedback. I have submitted the corresponding CUPS<br>
CVE-2026-107885 fix for Blacksail:</div>
<div class=3D"elementToProof"><br>
<span style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService,=
 Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);"><a =
href=3D"https://patchwork.yoctoproject.org/project/oe-core/patch/2026120708=
5246.3200053-1-asparmar@cisco.com/" id=3D"OWAece43b76-6ce0-8b64-4524-d7b0bc=
ae2189" class=3D"OWAAutoLink">[blacksail]
 cups: Fix CVE-2026-107885 - Patchwork</a></span><br>
<br>
Regards,<br>
Ashishkumar</div>
<hr style=3D"display: inline-block; width: 98%;">
<div id=3D"x_x_divRplyFwdMsg" class=3D"elementToProof">
<div class=3D"elementToProof" style=3D"direction: ltr; font-family: Calibri=
, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<b>From:</b> Bastien Jauny &lt;bastien.jauny@smile.fr&gt;<br>
<b>Sent:</b> Wednesday, 02 December 2026 12:48:30<br>
<b>To:</b> Ashishkumar Parmar -X (asparmar - E INFOCHIPS PRIVATE LIMITED at=
 Cisco) &lt;asparmar@cisco.com&gt;; openembedded-core@lists.openembedded.or=
g &lt;openembedded-core@lists.openembedded.org&gt;<br>
<b>Cc:</b> xe-linux-external (Internal Group) &lt;xe-linux-external@cisco.c=
om&gt;<br>
<b>Subject:</b> Re: [OE-Core][wrynose][PATCH 8/8] cups: Fix CVE-2026-107885=
</div>
<div class=3D"elementToProof" style=3D"direction: ltr;">&nbsp;</div>
</div>
<div class=3D"elementToProof" style=3D"font-size: 11pt;">On Fri Nov 20, 202=
6 at 11:57 AM CET, Ashishkumar Parmar X (asparmar - E INFOCHIPS PRIVATE LIM=
ITED at Cisco) via openembedded-core wrote:<br>
&gt; From: Ashishkumar Parmar &lt;asparmar@cisco.com&gt;<br>
&gt;<br>
&gt; This patch applies the upstream fix referenced in [2], using the commi=
t<br>
&gt; shown in [1].<br>
&gt;<br>
&gt; [1] <a href=3D"https://github.com/OpenPrinting/cups/commit/6c61d23f552=
3055ec4374465e85d1dec9396994f" id=3D"OWAb0e166e7-24ce-92bd-5e45-4b98cf97304=
b" class=3D"OWAAutoLink" data-auth=3D"NotApplicable">
https://github.com/OpenPrinting/cups/commit/6c61d23f5523055ec4374465e85d1de=
c9396994f</a><br>
&gt; [2] <a href=3D"https://github.com/OpenPrinting/cups/security/advisorie=
s/GHSA-hhw5-qqmc-p6rg" id=3D"OWA2161d1a4-756d-4f45-885f-33759ad3672e" class=
=3D"OWAAutoLink" data-auth=3D"NotApplicable">
https://github.com/OpenPrinting/cups/security/advisories/GHSA-hhw5-qqmc-p6r=
g</a><br>
&gt;<br>
&gt; Signed-off-by: Ashishkumar Parmar &lt;asparmar@cisco.com&gt;<br>
&gt;<br>
<br>
Hi,<br>
<br>
The CVE mentioned here is also affecting the version of cups present<br>
upstream (2.4.20) so I will hold on this one for the moment.<br>
<br>
Could you submit this patch to blacksail? I see it has also been<br>
submitted for scarthgap, so this will allow us to unlock downstream too.<br=
>
<br>
Thanks,<br>
--<br>
Bastien Jauny<br>
Smile<br>
<br>
</div>
</body>
</html>

--_000_PH0PR11MB59023F93DD12D5D900FB0369CF572PH0PR11MB5902namp_--
