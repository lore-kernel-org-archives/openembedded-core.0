Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8838.1796125123685965956
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 03:38:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=scTHwm+N;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=67958a462f=poornima.lokesh@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AS3pP2084731
	for <openembedded-core@lists.openembedded.org>; Tue, 1 Dec 2026 03:38:43 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=2vk53m5mj
	42j47hk6P+TQkEFQ0eH8Ntc04kt6ylEoh8=; b=scTHwm+NHOfznk48hto3SdPSH
	1OvcczyRB4ashNCpf7fOsXlusxna/XoCbfew2qmPUB2n6b+sxkX2HaLzy8LvKZEJ
	TD1GVTdFXZ0IJMSnbUIpAf5xSvXfJyhlxXB76zNqcrQahI3A4HPZpCUdYh/6CMiW
	lQwpzd50Py7J59koNOI9lNe5txePtDnZ6UhD61FjYWMmzXLmvFj1DVvGTadsUsuL
	A4UJZRbhDpl2lCt1ZFFBmP+l2WYGvJG/drS86VwV/57wES0rApOgVHTLFPUjKoOp
	6C8sasDRIG+BfcbLGcJH3qrrB82BylEIheT4iPSmINXVJFIi/2BylwMTFsLDg==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11021110.outbound.protection.outlook.com [40.93.194.110])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7u454dwc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 03:38:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RjJZem6J306a4604s43gssSZc4mUvVtdVo+AbK5EHGnMVB9zQSlVrODRhUmp6LAqjDOzE+7JqPM1f0xf6opeuKjuNSFXxHY87PW/mqLA7VtWU001BPCxoxf0Zc/4eVSQb0FJm3C5AFy30/mD0oci2hNvPO50w8n++LhgNDqBOVcj10z0Dmni0nqD4bQ9aKYPCaHC3OR0hllVwolbYrthQZiNzJYVR4m6R3pDPCdCbYVsyO47B98/AvwMLsIWCByMSuQBFenmMRI0m4JN6Rm3dWK18HgK9xn2P/qfjKttKkETDP7+k1sJ5bduFWsZTWIxLrLHKYpsnT/tkxHEZ7h2ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2vk53m5mj42j47hk6P+TQkEFQ0eH8Ntc04kt6ylEoh8=;
 b=ljQDkq2ToCYsL66ULFk2vr9/P2qVqXer4D4OQHODaQiTg8EiQiCjzwq/Zc7GIDPbxVXIFKr5w652hvB94wv4ysgzba+DJ41G6luBfHkxZW546aiOiLOgm0mrLZt1SAerrl9zk+BeEuJSOZ71wneOmMmMOX+RvuppnfKMtLGeQdYc0ulsHgtPqiOm6c2D1lMYntbzI48moUccPwxkZhprBzP1KqyLVhDbAvlyETxxL1x+uVTOPqCaWuH2l4pAC8q3gVf3htKsHUcSXTEX3+gAmJbeHZ3TY3/HHqvmJboEhw77bo3YX/doJnLCa6oZDvqAlW8HO+ycVqsxt8uTAzpIYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SJ5PPFBBB839A03.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::84d) by DS6PR11MB943645.namprd11.prod.outlook.com
 (2603:10b6:8:499::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 11:38:39 +0000
Received: from SJ5PPFBBB839A03.namprd11.prod.outlook.com
 ([fe80::a244:ba7:ecb2:ca7e]) by SJ5PPFBBB839A03.namprd11.prod.outlook.com
 ([fe80::a244:ba7:ecb2:ca7e%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 11:38:38 +0000
From: "Lokesh, Poornima" <Poornima.Lokesh@windriver.com>
To: openembedded-core@lists.openembedded.org
Cc: Poornima.Lokesh@windriver.com
Subject: [wrynose][PATCH] ghostscript: fix CVE-2026-39919
Date: Tue,  1 Dec 2026 17:08:11 +0530
Message-Id: <20261201113811.40115-1-Poornima.Lokesh@windriver.com>
X-Mailer: git-send-email 2.35.5
X-ClientProxiedBy: SEYPR04CA0008.apcprd04.prod.outlook.com
 (2603:1096:101:2ae::23) To SJ5PPFBBB839A03.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::84d)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PPFBBB839A03:EE_|DS6PR11MB943645:EE_
X-MS-Office365-Filtering-Correlation-Id: df355e40-55e5-4842-fe4e-08df4f9fa44f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|52116014|11063799006|18002099003|6133799003|261009223027099003|3023799007|260925021311599003|260925021911599003|260925022911599003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261022115727099003|261022105027099003|261022075727099003|38350700014;
X-Microsoft-Antispam-Message-Info: xQ+3pv3da7Fuu3NMj3RXYVM1fawxYLuRRZ91ZOt6d08XqJyALqxFrzRPHs9OgukxTVka0T641/wwceMcXRSeSmpyUcywzs8HXBIy5NZEASzuLUceEQHGatg47yFSiry5DkFHGeCsqHnHrNDDAcB8dwB+O3eoJ2MeN5fpYuGhHxjyidvqyH909WAyyXQv1jcUYkr2ag1i46MeqhOfiGm82KMx7yVoGal83Fh21H1xcAufZbmB64dJsz40sSgseU3BPCKLS+Rv2z4D2Li3d5qVGfabStaLuT3A2DzLk2txkFOxmC5wctf34guvW5gYS75yC7g+X4iVIPKJN6bgpHd8BVNT1Q29ykwZJgPqngA0HlfjVacIyjS2N1SybP2/RC94rg/7U9VBEiGOgY+fSplvbQs1zO5wbyDikzVlw9uRh1ZIQ2gzAdd8WmPJnq/S1jxuU0AsWHQtMOnQRaR6e6v50/X9HM1L8cf9aMVkE652H0gfhk6fLV4zTSXuBieelnQl5k/m7snGWW3Q0nSvYcMyYfjs/pjBeIH88HXliSj9c4yNAJZLgvyVZvGF5qogF1Jii83boYkBXFrVT9/0MdvV/y01o3F9aD9MsdZaIQusoKBzKMy+IeRQ6RzsmGpxg34nv0jkChKmU207ud4ye40oQ6g/z0l961gCkky3b+mpgKM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ5PPFBBB839A03.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(52116014)(11063799006)(18002099003)(6133799003)(261009223027099003)(3023799007)(260925021311599003)(260925021911599003)(260925022911599003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022115727099003)(261022105027099003)(261022075727099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bjoXA2YrJX4Ox2AfFNCnVwRC15bZUrmH6PaJMT/Llf7nYk9H9kS/H45tEO3J?=
 =?us-ascii?Q?BBN/AtxVrwg9J9Svmq1CATBhuTAWFEjMYUZc2fyXaEtPkvtSRQZVAVIAS5Ed?=
 =?us-ascii?Q?WqO5IycJl9J2/C5KuSJIWebihNr1wTt5fSTPu02kuVRFRSPvhyBXfAwpTAln?=
 =?us-ascii?Q?suYay6Q/oNsYguEEKQLn40tqZOz5xxo5CGSJU6K/yi5SKZFtKC36ROZpPNHj?=
 =?us-ascii?Q?SqnwyVeHT3Db4LWghOW2k3teLt/1Lt25oOiCBPiP1vwBlusJeIqNkd/89WiY?=
 =?us-ascii?Q?fdK5nf8MZwzLP2L4ZCQ1owBRqHHYWFkKpQafZiJJ+BWbHIID3j1yAmTm+wVS?=
 =?us-ascii?Q?Vz5GHHmZoJX1oDOMAuJr/YLdoix/WtnaHWHdqyfdoPNVdotIHekSKqjkryMz?=
 =?us-ascii?Q?rG+WxeC3RvaeKmdk/j2oMjAZkXNFte6k1ZrhsH/xRsvMINdrtOzHusYYleZp?=
 =?us-ascii?Q?7LBdDDDr6lWrj74Sxlz3HbbE9cWpZel1CPTetTTmuR/qpWzGV5bcqzdl6LSJ?=
 =?us-ascii?Q?xsEAeOXJDantBiCNRtDO+fEvWARkm55synulVi0KiWbuTaP/NqOC3/l9i2t5?=
 =?us-ascii?Q?QKBCuwLRkovVVmIkrWj3LZGW96VFtdcQEyl9uFg+vdbVUgjVTrOvOxPW883b?=
 =?us-ascii?Q?rGNfPLtBrbg3YjuRsiSeq3AKVa4ZM8cGI1SF0rlbv36biSnkCgx2INaQih7k?=
 =?us-ascii?Q?ESCcxYgIrpcWEHS+PIbMbj69+eSIoFMB2F5OQOb8ZPPoVq6EEl8b8eCKOITE?=
 =?us-ascii?Q?MpZU1YZHrGYfZGkqm2g5U9azgdv9qPAwvA5d8MByxouaFkov1hAS7Gc0n3zY?=
 =?us-ascii?Q?0eFoXobbaBVPGlu3op5MMshLtrMg0fwnomgI0PT0Kv416DDsPmN1Uz94lxJj?=
 =?us-ascii?Q?DRdsdt7z3f8IiaRMfGFKBnftRn27hMj72SkZH272ZB+fEg55Jsyu7J1nvyNh?=
 =?us-ascii?Q?sAbaDg6XBG2BZyjp0jhuovKF6+eJ8ttZqr/QJQo9JU8kDerwRQosIeyY6EGS?=
 =?us-ascii?Q?1QJdFZP9WoGxDmstjk6v/XapJoMAKxGQwc0qvPTUIpr7vz7d8/zuvo42TkiY?=
 =?us-ascii?Q?764HEIjc8fa1SZ5atMQnVMwdeqBZAPpnuZYJtYY2JqsHD8GLVuuSMzS/oYfQ?=
 =?us-ascii?Q?BkerUfsu0WNRlrIK6Jbtwhq3H4+Jezv5rV/tscA5Bm+ra9xOXaEDqzgRdrl6?=
 =?us-ascii?Q?ukwONx1Akt4JN2/KEplphZluO5yRwNs7PNHtkjYo7LdIAfuAxWI6YS8rBNRx?=
 =?us-ascii?Q?6sIzJYTS4ZzVM9TclqnjhAjA1cFruVDCRgDBf02YgtZo8vfZW/pi93xbCFUJ?=
 =?us-ascii?Q?ZERm78/RRMGWf4tDew0NmMTmtV3wnGdmEjXO0/Vnir8+gk5DIjhsnZn8tRBZ?=
 =?us-ascii?Q?hkYY2XBA5xCiC7Msdd0ChB8wAj6wU9e+RGpVbG22IlNnVYS4oP1yl+FR5Tid?=
 =?us-ascii?Q?Zmhx4TeOT4czCa4rqunTtvERujWrvKpbGaGkQQxsk5zc+g2GzC7J4crxW8O+?=
 =?us-ascii?Q?2wQHELVu1J2IGNCOaCZnJ+IOc+WufEoLjkDD0Q9za+2iU9x1NP0rXxZo8sxJ?=
 =?us-ascii?Q?+AJT5jRmZ83Z7p4o/Cd/dwwRwVByrC/G/l8dIr7wfZKf7HCYfi/bAaE1v/AK?=
 =?us-ascii?Q?zmd0g2J/oR15Wl72ggdjOCWBQ3plMGCZ66aDoqhPe+ivXz9osjji84lcQakT?=
 =?us-ascii?Q?8usLazRyXLoKBYrvhutIA0e4gY7Bk4Gz1PccVu4WXNo+amkvmHd6zy9b8oQd?=
 =?us-ascii?Q?/em7cRbz1H2MlWaB/92YcQQ/qqZqcMs=3D?=
X-Exchange-RoutingPolicyChecked: VqoAgEVOjHBGQGkxoGftBXVURuLmQCDlhMcCvzMkh+a9icLjM0gA5ou+5Hqb1BBMSJMO9WBUekGnBAIEtI2CQEopGEnh7kONpaWCRA5WmA6KD1j31iwmxw7Aai4QyyuwRAguM1q/hgeI/U4SievxbnTUSThkVWi/U6KfLVJY6KYuucOOhE/F5oKr4dXVd2lXnBJw9BLZ4DS+OKhS15bI0F8wmVmqdOi/mN4FbJuglVdFH5t+7bkHUg7W1zdsGos2w5bBR4KXgyNhfjDBfIAg9JJw8yfa1SVVa+r0r+4RsUgtiPY55U+X4WvSdUoygowrPrzrdn2N+tWdClj1IT4Opg==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df355e40-55e5-4842-fe4e-08df4f9fa44f
X-MS-Exchange-CrossTenant-AuthSource: SJ5PPFBBB839A03.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 11:38:38.7530
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 49NTZT3LLL+ubno9Ue7GNTsY+wYJp9iBmfAM1bJWCtia7ZftQgbNCjeuf9KeJfzKtKQZbAwzP5EvWh8AZGutIIva3YB/LlrPl9GOLPLmvig=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB943645
X-Proofpoint-GUID: 9O0qE-QSQDVwEcm8pN-URJZ_PBvRIWiF
X-Proofpoint-ORIG-GUID: 9O0qE-QSQDVwEcm8pN-URJZ_PBvRIWiF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NiBTYWx0ZWRfX0UooP5IVUf0f
 uv85wp6Lt5yzeQoKkL9rl7PB3ShKhY7M3hLD9xFqOafR5bEtSdhwkufe6gHAoJqm6db6HBqp+lB
 w9f/k/f2HqPKvYzYodaulcRUt7v/qF2F9uG0tPrjDp+JTXMkwtsL
X-Authority-Analysis: v=2.4 cv=NqBE4MdJ c=1 sm=1 tr=0 ts=6b0eb1c3 cx=c_pps
 a=is1TPszdXRKtgCc8Qn4wPQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=PYnjg3YJAAAA:8
 a=xNf9USuDAAAA:8 a=NEAV23lmAAAA:8 a=s02cFAkQAAAA:20 a=t7CeM3EgAAAA:8
 a=slZ_zXfIAAAA:8 a=fJO_H6BMAAAA:8 a=rwnduOQeCgSZ8n_krKMA:9
 a=FdTzh2GWekK77mhwV6Dw:22 a=WUFrAgOMYDQKzGe6rZ6X:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NiBTYWx0ZWRfXyXl6A/tyI10U
 hT1jFnMiM1LrAoB0QJjFTvyWO9Xw8vR8A8U3IdaN3RnprxTPUsu9ZtAxCCYSlo8eaxBEkSK1Cw3
 0NtdHlaHxS79HtRZVPh9aDGxVgrPOoVOFRI+ZxBjWquJmB2ho0L1hYjHMuf/pyc+OMn3BUWoIO/
 UlNmzUBawJEz8Sp+Hmr0JJ/spC1p/gfGdiVymozCEdOD/fbx15cKHuH+uFwWQ/ggzonOJbxXXF4
 VsSOpbp/ap+d2N6puHF0dP2KLNFKPQIA2NzNOxVif+ECf60Wxs08MhR4XIQmv+BmnK8NIx+X2dl
 tH4zZ5jRoXzmRjwpl+opFDh5pM9kupVk66273V5ogECCiRsHHyD8Alfmt8J2Sj8XxUi83BwuooA
 sxPbRwTVR/PDXsTCQx0alJPyCQuB5oMtEmI0sQ9FKLc/Wzs8ph6YTgFRJDgHyZGY3+ghRtgLu5S
 LiNywN1TLUSYPFHXz5w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1011 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010046
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 13:01:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251732
Content-Type: text/plain; charset="utf-8"

Ghostscript before 10.08.0 contains a heap-based buffer overflow
vulnerability in the JPEG 2000 output adapter (base/sjpx_openjpeg.c)
that allows attackers to cause memory corruption by supplying a crafted
PDF containing a JPEG 2000 image with mismatched component subsampling
factors. When image components declare different subsampling values, the
non-samescale sub-byte-depth output path allocates a row buffer sized
for packed output but writes a full byte per output column regardless of
bit depth, overflowing the allocation and corrupting internal
chunk-allocator metadata to achieve code execution.

Reference:
[https://nvd.nist.gov/vuln/detail/cve-2026-39919]
[https://security-tracker.debian.org/tracker/CVE-2026-39919]

Backkport the patch to fix CVE-2026-39919
[https://github.com/ArtifexSoftware/ghostpdl/commit/0a8bf88e39db07b0751a58d6ec1cf992073e4dc1]

Signed-off-by: Poornima Lokesh <Poornima.Lokesh@windriver.com>
---
 .../ghostscript/CVE-2026-39919.patch          | 77 +++++++++++++++++++
 .../ghostscript/ghostscript_10.06.0.bb        |  1 +
 2 files changed, 78 insertions(+)
 create mode 100644 meta/recipes-extended/ghostscript/ghostscript/CVE-2026-39919.patch

diff --git a/meta/recipes-extended/ghostscript/ghostscript/CVE-2026-39919.patch b/meta/recipes-extended/ghostscript/ghostscript/CVE-2026-39919.patch
new file mode 100644
index 0000000000..4b3325b7df
--- /dev/null
+++ b/meta/recipes-extended/ghostscript/ghostscript/CVE-2026-39919.patch
@@ -0,0 +1,77 @@
+From 0a8bf88e39db07b0751a58d6ec1cf992073e4dc1 Mon Sep 17 00:00:00 2001
+From: Ken Sharp <Ken.Sharp@artifex.com>
+Date: Mon, 24 Aug 2026 16:07:23 +0100
+Subject: [PATCH] OpenJPEG - Fix overreading bytes in some conditions.
+
+Bug #709666 "Heap buffer overflow in the JPEG 2000 (JPXDecode) output adapter via component subsampling mismatch (base/sjpx_openjpeg.c)"
+
+If we have more than one component, and the components are not the
+same scale factor, and the number of bits is less than 8, then we would
+run round a loop reading 'state->width' samples of data to the output.
+
+The problem, of course, is that if the BPS is less than 8, we don't
+want to read that many bytes, just that many samples.
+
+Fixed here by incrementing the sample count in the inner loop, so that
+we correctly count the number of samples.
+
+For completeness, also check the number of samples in side the inner
+loop so that we don't overread. We do need to run round the loop as
+many times as there are samples in a byte, because that pushes the
+data read so far to the left so that any unread data is at the right of
+the byte.
+
+This exposed an interesting bug in a regression file. It hits the
+same scale loop, but has bps equal to 10. This resulted in us reading
+no data in the old code, but in the new code reading way too much.
+
+Added a guard in decode_image to error out on images which have BPS
+which we don't support.
+
+The original issue was reported by Alex Thomas <alext@wordfence.com>
+of Wordfence Argus (AI).
+
+CVE: CVE-2026-39919
+ 
+Upstream-Status: Backport [https://github.com/ArtifexSoftware/ghostpdl/commit/8ddaa67d13daeca55aa13e9e3262172fa93b72f7]
+ 
+Signed-off-by: Poornima Lokesh <Poornima.Lokesh@windriver.com>
+---
+ base/sjpx_openjpeg.c | 10 +++++++---
+ 1 file changed, 7 insertions(+), 3 deletions(-)
+
+diff --git a/base/sjpx_openjpeg.c b/base/sjpx_openjpeg.c
+index 205d2fa71..2e6e90d7b 100644
+--- a/base/sjpx_openjpeg.c
++++ b/base/sjpx_openjpeg.c
+@@ -509,6 +509,9 @@ static int decode_image(stream_jpxd_state * const state)
+     if (state->bpp == 12)
+         state->bpp = 16;
+ 
++    if (state->bpp != 1 && state->bpp != 2 && state->bpp != 4 && state->bpp != 8 && state->bpp != 16)
++        return ERRC;
++
+     /* calculate  total data */
+     bps = state->bpp * state->out_numcomps;
+ 
+@@ -688,16 +691,17 @@ static int process_one_trunk(stream_jpxd_state * const state, stream_cursor_writ
+                 int ppbyte1 = 8/state->bpp;
+                 /* sampling required */
+                 /* only grayscale can have such bit-depth, also shift_bit = 0, bpp < 8 */
+-                for (i = 0; i < state->width; i++)
++                for (i = 0; i < state->width; )
+                 {
+-                    for (b=0; b<ppbyte1; b++)
++                    for (b=0; b<ppbyte1; b++, i++)
+                     {
+                         int dx = state->image->comps[compno].dx;
+                         int dy = state->image->comps[compno].dy;
+                         int w = state->image->comps[compno].w;
+                         int in_offset_scaled = (y_offset/dy * w) + i / dx;
+                         bt = bt<<state->bpp;
+-                        bt += state->image->comps[compno].data[in_offset_scaled] + state->sign_comps[compno];
++                        if (i < state->width)
++                            bt += state->image->comps[compno].data[in_offset_scaled] + state->sign_comps[compno];
+                     }
+                     *row++ = bt;
+                 }
diff --git a/meta/recipes-extended/ghostscript/ghostscript_10.06.0.bb b/meta/recipes-extended/ghostscript/ghostscript_10.06.0.bb
index 1363aa281e..4364ff8916 100644
--- a/meta/recipes-extended/ghostscript/ghostscript_10.06.0.bb
+++ b/meta/recipes-extended/ghostscript/ghostscript_10.06.0.bb
@@ -27,6 +27,7 @@ SRC_URI = "https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/downlo
            file://0001-Fix-32-bit-build.patch \
            file://out-of-tree.patch \
            file://0001-psi-ztype.c-replace-static-const-double-with-macros-.patch \
+           file://CVE-2026-39919.patch \
            "
 
 SRC_URI[sha256sum] = "5bd6da34794928cc7e616f288e32bd0be7f9a5ca2d3c206a0af2c19a4e3a318f"
-- 
2.35.5

