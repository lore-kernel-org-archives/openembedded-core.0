Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7505.1796813858653912879
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 02:57:39 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@windriver.com header.s=PPS06212021 header.b=nXte0Tyw;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=68033d2592=harish.sadineni@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASBJ81388782
	for <openembedded-core@lists.openembedded.org>; Wed, 9 Dec 2026 02:57:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=S+2TuNU3A
	ke5Vl6bd2+SZA9asgoxC9vczuEDxmZTPmU=; b=nXte0Tyw3GEWg+l+VSOYdu/FD
	4viGBXsT5WBwg74WVy+Wlu8ECN+MK6uGWJZQjjudRo4WKO3XvLiOHB2LLIXcJ6dY
	MsgtSzpM3FK/xt8+nL11JqXEdWz504eiYH2hb1lz7yUwGugS43Xk+tQT2dxbU3Op
	Dgx527rJe1U7cw6IjpaWAzGgQVdWde2FHSEo8zOGKaYqGXo5Sh3PnZhkhaG/oVGJ
	OQX2EWGJAsUN/QYlJUb8xHa3XwrpfP2N32YHf3qmB6pKCGeytqNR6zY/O7T2r8MP
	NXniPchAXljntlhC39D60sJ86k69o60VZZItEctS62fEGNrcVuBqixi+eIJGA==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11020121.outbound.protection.outlook.com [52.101.85.121])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jces56c86-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 02:57:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PsdNR6RzTSCbkUZ1nR6rrp7LGNKjVyzRXF+GIi+SFNRA2olbyPKsoIC65Ng2EzGZ3JIRyigftGwE2e9Hz0CS9bEqSxfjSwkGMM9K7wtIdZzytR+L5OhAAeCSZmZJoITG8eKksb7GjMRkqjAxF79BXyv4COTPmIhslfSv0Tg2Sx+elJSOycc+HugGZ55u/txCgHE5G+lMJlLswiNHm4PFng1Y0d7YSLJxTyz2EZqRH/mQz47BfvSxFe3uIAaNZPAtWBOhgnc8MVcJPgkHn3FKPXlnYoKp9hTRkknAAsWy3jRSxrIyBsQ/s6bB6uP8eU2Xrz8xTr1KaiQzSTjAIWgQAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S+2TuNU3Ake5Vl6bd2+SZA9asgoxC9vczuEDxmZTPmU=;
 b=hPRo0pIZEFPW6v1dbq5ntQ1fOEGqWRCLjNhabJ430XyKA39UYojuCZz+COiybILJ6CJYOI+8mRzqRtjteQl2ZyStTNIW28VyuuIQFYiDi847SbVOTEzupmWcMhskql34KarZGTF57gnudDASwKyfY13ZhpW4tLM0yM428wL6nOSWtb1AbV69LEw7OJXdg0QkdrtaNDO8qbbPKo/GXXY1k5peZPkzAA1dxRcEZFnOwiEEidGtiSoWZtpEZ+L66u7GyfkDRxSwXGknmdTvq0xmPzEIQkjXL0J/lay8vEEwVAHL3S4ZyR1ayi6+wEYdI6azX9Y+IuF84YUwm23WmKJMMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14) by SJ5PPF183C9380E.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::815) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 10:57:35 +0000
Received: from SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080]) by SA3PR11MB346485.namprd11.prod.outlook.com
 ([fe80::7e79:2dbb:6903:6080%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 10:57:35 +0000
From: Harish.Sadineni@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: SunilKumar.Dora@windriver.com, Sundeep.Kokkonda@windriver.com
Subject: [blacksail][PATCH v2 1/3] gcc: Fix for CVE-2026-115456
Date: Wed,  9 Dec 2026 02:56:38 -0800
Message-ID: <20261209105707.999121-1-Harish.Sadineni@windriver.com>
X-Mailer: git-send-email 2.55.0
Content-Type: text/plain; charset=utf-8
X-ClientProxiedBy: SJ0PR03CA0242.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0::7) To SA3PR11MB346485.namprd11.prod.outlook.com
 (2603:10b6:806:5a4::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB346485:EE_|SJ5PPF183C9380E:EE_
X-MS-Office365-Filtering-Correlation-Id: e9f88af4-34e4-4726-7505-08df55e33b52
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|52116014|1800799024|23010399003|261009221227099003|38350700014|10067099003|261022113327099003|260925021911599003|260925021311599003|56012099006|260925022911599003|261021123027099003|261009221727099003|261102123227099003|261021121427099003|261009223327099003|261009220027099003|261021133027099003|261026130827099003|261009223027099003|261026140227099003|261026135527099003|261026121527099003|261021135927099003|261022115727099003|261022105027099003|261021130227099003|261028144727099003|261022075727099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: amYkuZ8d4Jn1kvqPZ2WnWuC0NlHGuzkZGAHxZd+fz/yHGg1KlyMAnQ/9UkJ7yGMXOVFQNnutW9Fmb/9Cjot5VvqP6LG6wfhl72ky93O4hoNRgNnfty4/sANCeu659ss/GiiCl5ScO+q1dsXNmGK/GlLFKwMuEymV2pmijpyiqG98dIXoKXcRm3QtdINmEDfTe5hTRCWr7kKFOKKXD0Bj0yE/lZqOl6UoLLEEbfkqZbZa0ebzHCqbuiX/6ywhnrg1brRBjgV5WaDLg/MxtRxEhlBtnwmfP9jczUb92kgA8Tr0wnSL7YjO5vGIlEOSKOvFi9eyMP7S5tGta7Teoa/S/7r2ZpeP/0v4LtvFq28vmIDDjzRaeyk43xwy8MQBaY3Z2qId9prJcQf7o7kK6oQFKWHqVilaJrv6KuszU2b7ZYg/2nwyKN4k9G06eo192zmgt4e+q0VCNSZvFdiSnA+6RdTH+zJUUYmWp16NglXigepCJplprh6EbjtQ5czqhpRRMTiqoJ6lHQ0Y65XHxjVlP5bXSehLXVMAZVwSTWYvJclbLI5niLfWb7SG571JcEMcPQPbbSttoim5wy7EswTDouPp5dsDWMBwbzDEAgpvv32j0vDJ698PcjOPsUIuDek5FP3/lEXKhvQliYn+FyXeAoOwvnpnaZCEPb49B1MMFrQQB9CbNgmCgtrdgGAdMtA8
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB346485.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(52116014)(1800799024)(23010399003)(261009221227099003)(38350700014)(10067099003)(261022113327099003)(260925021911599003)(260925021311599003)(56012099006)(260925022911599003)(261021123027099003)(261009221727099003)(261102123227099003)(261021121427099003)(261009223327099003)(261009220027099003)(261021133027099003)(261026130827099003)(261009223027099003)(261026140227099003)(261026135527099003)(261026121527099003)(261021135927099003)(261022115727099003)(261022105027099003)(261021130227099003)(261028144727099003)(261022075727099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M1JtNXVEeGNwYTIwTnYwLzJ5ZFhEMG5HeFNOMlJ6RGxYT0lpdkxFR1ZMaUgv?=
 =?utf-8?B?Y0NBVk5YcG9DVWlRcXBNeXZvSTJhZUx1M0NGalNtdi80MmsrWURWZEcxdlZ4?=
 =?utf-8?B?Wml0MjBlcWxVdWZNQWxiRjRZbnJYMXBrTHdKdXo1bVhQRnVDSmJvTnl6c3ps?=
 =?utf-8?B?OEIrTlJ0ZTZFYTRzOUR5bHVPWEMxaU9oQlc0TUJkUXdGZG80eGtjWTNOUmdp?=
 =?utf-8?B?R3VtOENMVWo0YVEyZjF3aUxyb2FKU090TFBNRElheXJzOXRHRjBQLzZGWVV1?=
 =?utf-8?B?d1h0VVJ1OThlWmVEd21NdTdNSHd4VDJ6VnpXZnN6VGVPUU9OQ1VWMyt0WTVV?=
 =?utf-8?B?SENZenc5Yjd2YXZydytXQ0UyUGxMWWY1VFJxSjFQQ2dtQUtETWEwZ2FRUC9h?=
 =?utf-8?B?SkZrRzRWeTZjelF0aDIxdDh4eEFUa1FuaVk0ZU1zcUFNY3lZNDFITDhqYWtW?=
 =?utf-8?B?bTI5d0J6N2xTWFNyaFNDOStoOE51K0F1cTdQWHRtVXowYnpGUWJjemsxR2Rw?=
 =?utf-8?B?d0QzZ0xzZTVudXpaK0tCcTY1RExHVW8zZUJ1RElrd2dSYXo5RlRhenZLZDl6?=
 =?utf-8?B?NTJUL0tIQWozMFBDMTJxSWtHY1crenUzK1BWMzdpTDYxaTN6WVI4ZzZjUkJ1?=
 =?utf-8?B?aDYydEZ0VENpd2w4WUxwRDFpV3Bmc1NQUm9SamxuT0tha1MzNTJUVnpWNE9P?=
 =?utf-8?B?TlBWbnUyaElPQzI3TkVvTXhFR2ROTGN4YURjQThvZTJ3ZDUwMitGY3BzYm9Q?=
 =?utf-8?B?REdwamlPT1Rpdy9NYnJIQmx3VmVZNjU5VWpEMExFUjJXYjArNmlXZnNBSWRP?=
 =?utf-8?B?Z05HZXg1amVJM3k5VWNkUnBJRVF1USszMm8xTkRQUmtpVDN2S1FWL0NpbzBs?=
 =?utf-8?B?a2lMalFRRVgxajJEOE52cDhuMEd6UWpRSE5wNFJzNy9GcjRqeDNPMEpkeEkx?=
 =?utf-8?B?a3lvSS9LZWY2SFBYTHJVTnB5ODdRblJ6Z3FPNGFiMWtYZm5hVHJva1NwY1Zw?=
 =?utf-8?B?SnRFWDhBSzZUOFdVVHBkK1Q1Rng4biszM1daOWplWGh1QjlqODZHUzdpTVk5?=
 =?utf-8?B?T0N5Tm1ZeXVwb2NweTllQkwvOS9WUnFKSlZnZ2swNlFkWkloM0E4Qzh3REN6?=
 =?utf-8?B?clBlTGY3ekd2Q3QwV1lqWEJGNm95NG1HRGYrMVQxbkM0T2VHbzIwYUxXYUJK?=
 =?utf-8?B?NmdqN3R0b3pydnhyNEdwTXhTeDh5blJ3V3Qyd2VSOFAwbVRrSUVBdFh3Ri96?=
 =?utf-8?B?VDlLSnB2c0EzWlRvb1I1OWhzVUtvQnRJS0Q4blM4RGc5WW44a1ArUHhpckMz?=
 =?utf-8?B?U0VMMTFsZ1QzdFNxejJ6VjNLNTM0Y25aRXRyRHVzbjYySkFvcGdFa0NxWjhl?=
 =?utf-8?B?QU1WNHB2b01LQnUzWTV3TGdJdU92UFJYNzA2azB5dXJLK29iYkEwMzVwT2Fy?=
 =?utf-8?B?R0FVemNCRUUyaDNPYTkyZVFIS0R4UkdpcnhnVE9kbnRZSDNTM2xGTnc0MzVi?=
 =?utf-8?B?T0Y4SGpRYmZuNGpORHFRZElBajdKUnN2RzIxMVU5emZSK0dVTkl5cThKTExZ?=
 =?utf-8?B?SGYxQ2FrdEtoODhXdG43TTFpdG91WnRPYTFTc2ZzTEhXTjNnbkZRczhzM0Va?=
 =?utf-8?B?cjdaZGUzeWdYeCszQ2hZN1RMZDRaK1M0K2ZvL1lvbFNrLzg3MFA3Vi9IbEtM?=
 =?utf-8?B?MDhTeGg4K0x4Q04xNlJxVnRDaEpkQ25KYk9SaWxVVjRmV3crVnI4SlVvcE0z?=
 =?utf-8?B?SERKdVFnd1N4blk5VFhmR3M2NVJrdThMWjRnWm5KVGVtSmdLM01ycWVIa2wv?=
 =?utf-8?B?U0NYeXdSeURnWG9QUG5ncWV6S0FsNFAxTzJEOEdZMnNBdXBKNGczZHgyUzY5?=
 =?utf-8?B?YVN3WnRvTksrU2IvNHNxR3p3VE13YnVhb2Zjck04ZjBBNmNseit2NkVEaHE1?=
 =?utf-8?B?Mit1K2ZSeVhHajUxd0JoRnk0V3V1YUUvbG1RQldMRmpzanhFK040VkpUaUF1?=
 =?utf-8?B?aFF3Z2VQaDhLK1YyaG9VeEZ0d3pFV0hRNEVVV1RSc3dmQkNEd2NZakdKNkdU?=
 =?utf-8?B?MXRRbkVOQUVkQTRFUEZla0EwcEM0K2xFWFk1cUE1aUF4VWpCbUdnQ2pSdjZQ?=
 =?utf-8?B?MzNZMU9WWWVuM1JJOFNzK2FYcDlkcS9hTi9TMVZEZ1E0VVJmLzE5YzdCeDAx?=
 =?utf-8?B?QTlDRjJKTzloeVNXTUZDd25ENmtMWjVISkJaS2lUMHdsaUthWjBWWjJVT3Nq?=
 =?utf-8?B?VVA3bVp3R243dHNIdXVkQmxFUW1Ud0J4ODdwdjAzdWZDRllUR3dPQnZ4Z3Qy?=
 =?utf-8?B?UnNpR1V3b25OL0hKSlQ0YlpYaU5NbnBRL0k2OGFCbjd5djBVM3QyTlk2WnpH?=
 =?utf-8?Q?OcuZnrsq7lQb0SCk=3D?=
X-Exchange-RoutingPolicyChecked: FHhr3+LJlA3AdDk9aOB4tH/zspwRWicnwlA7c+SH49UjLQNV4YUVVoPm33++FYsgciOjZdIeKbg40zIU1zhhMmQWsRHKRm749M5egxO6z4brbgH2SEdwlLDPrH48sHKVXqW96JgL0bqt771ra7WeUYSVMZHZplm1fZ3SyPFKgvXq21dzUg0zHzSuNuzw8C+ir08ciasI+9PwvGB9tSmSsoX3MyPJxZUOaZZ/F1+eIpeZRT6MXY7Z1aeaBdfpeXdmFjol/rOWgzoyxH+RhdxKFG98fhxMTZClnKkEPW+SldMR624rjyUpM+LQu08XPOJiRRO5tesKef5XdUULbsceOQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e9f88af4-34e4-4726-7505-08df55e33b52
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB346485.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:57:35.2280
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MLfN2d+7jVTMjBcrPBdjMqBFLpvDfO7Iw6GK4qiUNWAsvHfcakYgqBq9rYPayrseXYtCnj4NlJctO7QCv82d1+5k2MSUxw5+EMTVbosVrFQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF183C9380E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfX6F4jb6YThMlD
 n14svPKDWXy4ZDaQBSlT3hqTH2qsdZ/5VGBGCicgHXxuxwFccEkHvWxCiKMEi5G5oCqqagJZSsC
 mAw7Kpan2CMbePQ7vsJvyKEGe33Uk6eRAsfj9mzAme95KWp6NctS
X-Proofpoint-ORIG-GUID: -LZtmob4pvQg81o5adnSV3ebXIWpKj0b
X-Authority-Analysis: v=2.4 cv=HJFWhYtv c=1 sm=1 tr=0 ts=6b193421 cx=c_pps
 a=Yi5XoY1Pvk1/bV4Hj+lk7Q==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22
 a=PYnjg3YJAAAA:8 a=20KFwNOVAAAA:8 a=mDV3o1hIAAAA:8 a=t7CeM3EgAAAA:8
 a=ChX0DKMaeTd55rmnkw4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: -LZtmob4pvQg81o5adnSV3ebXIWpKj0b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfXxS/YOcwm1wlt
 k26IyYNxMXMn/76c2/9VYnwYVUGl4bMj/MYKqEdr1SeN3I0BOwghOSz0ir8ivUh4fsxkni3qW01
 y+7dNQPM2O/csNNKjiBqW9qBVnG57vPqp8scAQBkCKUH296CioWzKktT2Wnc/HHjopaei+o7l8W
 XSm8NZgJvQ+0aMsqULLliMFSZr+B6jkfmPU+z60OFVl31QIcZLd8dQT4N8RBBzsG8zpa0WxArsE
 ZXYbf9kNTqPEGLO9BVfxFlqGQ7lqFzdTPK4vFkETFOIdOvZeuMCzJXAm3szPha6FOf+xu7AM/qa
 qO7FlqFs1+jJ5v1j/C+Pp4lrttqLGGr7NS2Vax+JjtnX5GFJG7LSzRZftqo0ZkVG5Nz+2mRkwIf
 VFoaKelt7PNaZ5N1M9KQIY5WHdyKCgoslo5crtJzsUKhPHizhQ6JeCrTMiA/PnwfqCvTLZjg3fU
 UoSXCgT59UTeUvZj4VA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090040
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0064b401.pphosted.com id 6B9ASBJ81388782
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 10:57:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252368

From: Harish Sadineni <Harish.Sadineni@windriver.com>

libstdc++: Fix std::from_chars to not read past end of input [PR127666]

The bug report points out one out-of-bounds read and the second was
found by an LLM. The testcase was generated by an LLM. The code fixes
are artisanal handwritten code.

References:
https://nvd.nist.gov/vuln/detail/cve-2026-115456
https://bugzilla.redhat.com/show_bug.cgi?id=3D2563044
https://gcc.gnu.org/cgit/gcc/commit/?id=3D816c1a39ca9b656ba2d001c7b6fa421=
ebe44b3a0

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
---
 meta/recipes-devtools/gcc/gcc-16.2.inc        |   1 +
 .../gcc/gcc/0027-CVE-2026-115456.patch        | 146 ++++++++++++++++++
 2 files changed, 147 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0027-CVE-2026-115456.pa=
tch

diff --git a/meta/recipes-devtools/gcc/gcc-16.2.inc b/meta/recipes-devtoo=
ls/gcc/gcc-16.2.inc
index 3497493619..ea7b25b6f5 100644
--- a/meta/recipes-devtools/gcc/gcc-16.2.inc
+++ b/meta/recipes-devtools/gcc/gcc-16.2.inc
@@ -75,6 +75,7 @@ SRC_URI =3D "${BASEURI} \
            file://0001-mapper-localhost-might-not-be-known.patch \
            file://0001-Fix-check-for-working-assembler-gdwarf-4-option.p=
atch \
 	   file://0026-CVE-2026-102010.patch \
+	   file://0027-CVE-2026-115456.patch \
 "
=20
 UNPACKDIR =3D "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
diff --git a/meta/recipes-devtools/gcc/gcc/0027-CVE-2026-115456.patch b/m=
eta/recipes-devtools/gcc/gcc/0027-CVE-2026-115456.patch
new file mode 100644
index 0000000000..6d5d3bca43
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0027-CVE-2026-115456.patch
@@ -0,0 +1,146 @@
+From f69969225a091c2dc6c70f0cf2a43cca1ec25318 Mon Sep 17 00:00:00 2001
+From: Jonathan Wakely <jwakely@redhat.com>
+Date: Thu, 1 Oct 2026 17:39:33 +0100
+Subject: [PATCH] libstdc++: Fix std::from_chars to not read past end of =
input
+ [PR127666]
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+The bug report points out one out-of-bounds read and the second was
+found by an LLM. The testcase was generated by an LLM. The code fixes
+are artisanal handwritten code.
+
+Assisted-by: LLM
+
+libstdc++-v3/ChangeLog:
+
+	PR libstdc++/127666
+	* src/c++17/floating_from_chars.cc (pattern): Avoid reading past
+	the end of the input. Remove unused variable.
+	* testsuite/20_util/from_chars/127666.cc: New test.
+
+CVE: CVE-2026-115456
+
+Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/commit/?h=3Drele=
ases/gcc-16&id=3Df69969225a091c2dc6c70f0cf2a43cca1ec25318]
+
+Reviewed-by: Tomasz Kami=C5=84ski <tkaminsk@redhat.com>
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+(cherry picked from commit 524847fec983eaedca147840ce46fcbb0cd38952)
+---
+ libstdc++-v3/src/c++17/floating_from_chars.cc |  9 ++-
+ .../testsuite/20_util/from_chars/127666.cc    | 70 +++++++++++++++++++
+ 2 files changed, 76 insertions(+), 3 deletions(-)
+ create mode 100644 libstdc++-v3/testsuite/20_util/from_chars/127666.cc
+
+diff --git a/libstdc++-v3/src/c++17/floating_from_chars.cc b/libstdc++-v=
3/src/c++17/floating_from_chars.cc
+index ed434b39528..c28fc9a459e 100644
+--- a/libstdc++-v3/src/c++17/floating_from_chars.cc
++++ b/libstdc++-v3/src/c++17/floating_from_chars.cc
+@@ -451,13 +451,16 @@ namespace
+     // fmt has the value of one of the enumerators of chars_format.
+     __glibcxx_assert(valid_fmt(fmt));
+=20
+-    string_view res;
+-
++    // Fail if the input is empty or starts with '+'
+     if (first =3D=3D last || *first =3D=3D '+') [[unlikely]]
+ 	return nullptr;
+=20
+     const int neg =3D (*first =3D=3D '-');
+=20
++    // Fail if the input consists of a lone '-'
++    if (first + neg =3D=3D last)
++      return nullptr;
++
+     if (std::memchr("iInN", (unsigned char)first[neg], 4))
+       {
+ 	ptrdiff_t len =3D last - first;
+@@ -489,7 +492,7 @@ namespace
+ 	else // Only need 4 chars for "-NAN"
+ 	  len =3D neg + 3;
+=20
+-	buf.assign(first, 0, len);
++	buf.assign(first, len);
+ 	// prevent make_result correcting for "0x"
+ 	fmt =3D chars_format::general;
+ 	return buf.c_str();
+diff --git a/libstdc++-v3/testsuite/20_util/from_chars/127666.cc b/libst=
dc++-v3/testsuite/20_util/from_chars/127666.cc
+new file mode 100644
+index 00000000000..25989f2cfee
+--- /dev/null
++++ b/libstdc++-v3/testsuite/20_util/from_chars/127666.cc
+@@ -0,0 +1,70 @@
++// { dg-do run { target c++17 } }
++// { dg-require-effective-target mmap }
++// { dg-require-effective-target sysconf }
++// { dg-add-options ieee }
++// { dg-additional-options "-DSKIP_LONG_DOUBLE" { target aarch64-*-rtem=
s* aarch64-*-vxworks* x86_64-*-vxworks* } }
++
++// Bug 127666
++// std::from_chars(first, last, long double&) reads past 'last' for "in=
f"/"nan"
++
++#include <charconv>
++#include <string_view>
++#include <cstring>
++#include <sys/mman.h>
++#include <unistd.h>
++#include <testsuite_hooks.h>
++
++using namespace std::string_view_literals;
++
++// One past the last writable byte; the guard page starts here, so read=
ing
++// at or beyond this address faults.
++static char* buf_end;
++
++template<typename T>
++void
++check(std::string_view input, std::errc ec, std::size_t len)
++{
++  // Position the input against the guard page so an over-read faults.
++  char* const first =3D buf_end - input.size();
++  std::memcpy(first, input.data(), input.size());
++  T value =3D 1;
++  auto res =3D std::from_chars(first, buf_end, value);
++  VERIFY( res.ec =3D=3D ec );
++  VERIFY( res.ptr =3D=3D first + len );
++}
++
++template<typename T>
++void
++test_type()
++{
++  // The inf/nan forms used to read past the end via strlen.
++  check<T>("inf"sv, std::errc{}, 3);
++  check<T>("infinity"sv, std::errc{}, 8);
++  check<T>("nan"sv, std::errc{}, 3);
++  check<T>("nan(1)"sv, std::errc{}, 6);
++  check<T>("-nan(ab)"sv, std::errc{}, 8);
++
++  // A lone sign used to read one byte past the end.
++  check<T>("-"sv, std::errc::invalid_argument, 0);
++  check<T>("+"sv, std::errc::invalid_argument, 0);
++}
++
++int
++main()
++{
++  const long pg =3D ::sysconf(_SC_PAGESIZE);
++  VERIFY( pg > 0 );
++  char* const base =3D (char*) ::mmap(nullptr, 2 * pg, PROT_READ | PROT=
_WRITE,
++				    MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
++  VERIFY( base !=3D MAP_FAILED );
++  VERIFY( ::mprotect(base + pg, pg, PROT_NONE) =3D=3D 0 );
++  buf_end =3D base + pg;
++
++  test_type<float>();
++  test_type<double>();
++#ifndef SKIP_LONG_DOUBLE
++  test_type<long double>();
++#endif
++
++  ::munmap(base, 2 * pg);
++}
+--=20
+2.49.0
+
--=20
2.55.0

