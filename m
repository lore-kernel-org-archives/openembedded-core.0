Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24262.1796918686269682178
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 08:04:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=m6c6V5X2;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6804d1e31b=sunilkumar.dora@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5U2qH3878671
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 08:04:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=7d7wC5BR4
	FSYFlOYwsPZMXqh1AWnVDePCkTZO1GIoi0=; b=m6c6V5X2WrD8Xhd8C9QTM0cPC
	EiD9J1sJCTZc9fZxHpkX5LtNegnsldsnrNay3mbgL+qLjVofvvhDbWpVS8Zi+Y2R
	ocLmIefJSKZF8LJxn1Zi1zmlUwmlSETd1bW29GcweqoGwE6QRT0knS/G0gza7lCl
	DofydPlREv2e67Civy+9i7rIe0c8b7PvvT22nrW1n2R38/c0sJq8rfkAUmaRC+Zw
	jpM8Wg+D+j5oQLDtVBiTdEWjpHDUqAVwys9FRRadb2Z2SjpI0Kgd97UuzG36slEe
	FpihagWJdtWFAd7/lCU0bctZLmSHMzDdAsPbvpaEio/lV5J6AccX3M92CFSaQ==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11022081.outbound.protection.outlook.com [52.101.48.81])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jck0j9663-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 08:04:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=awu6NQ8RXXF4i7DImq3gDK4R0+6vAEa4XWc0Gzzh0NSGzHqIQEweN0+/J9qAfL74f2dgawkiJ1L3y/jzVW7LNm2C+vIfRaplwWB/btRAfO1bL/2Jo/ZF9Dk2Qfb1dZNfZ3/lUPtrD22WYyoIsN0ElW1zAe2rE411ki2kWZCy/Ob79hoFWvk02ih0n7G+SOFy05P8PuwNsQC2MXsC7DxV7uVZVWRQO5UbhPT7qOba5uTT2Wr434ka3DI8w/k5KOjxRB5zYz438sCjdv3dAMgXgeMQqzj7+SlH5PSevVJFZN9mfZYZgsShjpDXLWyyrfZyR8PT6665qOu3ewlHhSmmvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7d7wC5BR4FSYFlOYwsPZMXqh1AWnVDePCkTZO1GIoi0=;
 b=WKtUD5eota3R/IXgfZpS1b4B37kA9b0pjYAHxmiHTZH0Y8E42h0zsHXpqmWtxGVvhINVzTDE7EmE6bSuu56vZEkI5/uESyd7ythofmERNCxBIoiKC+P4Nhxr7BsXk2V0znnLlH42Z6HeUvJfEZSbBH68diOzEzikjnt+oK1NYhQ5mM80wDfSWSSG8OAlCxaeOA5IUW+RkJtImyO5TVanYz2EHOjdxUeIhiKKHPeqbRS2wX8EP4FytmI05xtlEQNbbalMcj0KxrB83gihHaQCGahDMiW052RPdTs6wXFjH6TuDwphV9hY+cXmRmdNOSMGazcQ1yh1oA2XllsSGQM4Gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from IA0PR11MB7910.namprd11.prod.outlook.com (2603:10b6:208:40d::6)
 by SA1PR11MB8793.namprd11.prod.outlook.com (2603:10b6:806:46b::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 16:04:37 +0000
Received: from IA0PR11MB7910.namprd11.prod.outlook.com
 ([fe80::b63b:e9f8:611f:ea53]) by IA0PR11MB7910.namprd11.prod.outlook.com
 ([fe80::b63b:e9f8:611f:ea53%3]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 16:04:37 +0000
From: sunilkumar.dora@windriver.com
To: openembedded-core@lists.openembedded.org
Cc: randy.macleod@windriver.com, sundeep.kokkonda@windriver.com
Subject: [PATCH v2 0/3] rust/cargo-c: keep the build host out of cargo -C metadata
Date: Thu, 10 Dec 2026 08:04:17 -0800
Message-ID: <20261210160420.2815602-1-sunilkumar.dora@windriver.com>
X-Mailer: git-send-email 2.49.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY3PR04CA0029.namprd04.prod.outlook.com
 (2603:10b6:a03:217::34) To IA0PR11MB7910.namprd11.prod.outlook.com
 (2603:10b6:208:40d::6)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7910:EE_|SA1PR11MB8793:EE_
X-MS-Office365-Filtering-Correlation-Id: 06c580cc-b890-40c0-db45-08df56d74a18
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|52116014|1800799024|376014|38350700014|261022075727099003|261022105027099003|56012099006|261026140227099003|261021121427099003|261028144727099003|261026121527099003|261102123227099003|261009223027099003|10067099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: Kja/4XhMR2E7F+osZtnExA12BUAb9cN13Y+2AECEb76+hx1beaCoNdefX38iGuXqC3s0pZBcTW9PXnMMRpId8RHkOCVf9xHku1FXR7l2gUCVWiVi9DMe6TbINPdGGAhhN9otD+7mtc4AVnqXB15IVgTWRmvdK3ZZPn+ZhcwI3jvzLnJUgb3h0FkGqE7s0ep/PQO6aVxt2uewNmP3E5MDeVmVJDNcTQzSK/WemS52mgDzOkPQfBa6d0layPwrkvja9Hv2AMBRXnWdyAvGwvi6wGODJ2Om3i6xtlFY9SqabfYDyQzzlGAFj51gOK1DHl000KmcIZYbUZzTrH8IE5Uuy7Nbxn2KtVzzNXW4ukNbziSKw07ebhoT97jliNt0/Namr42MV9dLPn2a8nQ7DcaM7NJ9zBeUTADlylqii+XfsPXRNr+AI+NdI/n5CRc0wZmmYZq488oZ3jAozn6VvnRDPkobEcaJ+RMpb/SXne9+VkPeM1eunkM6lsrnNnHI30THaTkXsmDU5JLaE5IRCfv2IH4+xpiMYWiBROnR4Fz/hTIfzxZaPQbU+WAuKX0e1Ro/K0jA9pYCaJ74gzMdfx/UU5H4prW1kattrZfAyjdZOQIE9z7i94Hnh7z5C3uy5kb7E9cWkPAbp9y2NLmLZ57I8cB0xMzxuwZzictK2QjQg8A=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB7910.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(52116014)(1800799024)(376014)(38350700014)(261022075727099003)(261022105027099003)(56012099006)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261102123227099003)(261009223027099003)(10067099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?u9X0teuCVb7gCU15eXBnYxDz7t/8hKaBUHVzSTjsX/tVCqUozNfrKJHa/L2v?=
 =?us-ascii?Q?SaW2Yk3+6IDyAcLgkzIyiYz+wg0fk5TXk+TPpoQ/a97IeN6Cx5xeOGHX8gJO?=
 =?us-ascii?Q?r1zytGh2ucqFZ5g8BLZ/43yH/NZJq//7WXR6SDKWXjrtnIeMqwXVJkyGjV/G?=
 =?us-ascii?Q?ZN8KrXvYo3wGp2lO1I5O3y2reS4ZClxN0QaIT31HaNsA6bm5WcRz5nngEgsI?=
 =?us-ascii?Q?/BE/jhQExJ09YpCoIllsI0AuwRHqBzz+8+yXvqy9tUKuu/xRGy3N+GvVe4+s?=
 =?us-ascii?Q?wVrR/LH2Y3cj89macB+V42/HdXsilNi62IPukp1ekoO7D7jbNZzEoh/rBhtF?=
 =?us-ascii?Q?hzRGEPgLyzaoLNeYeG/sG72LzVUGoR0dTHiFHja+q59r55yaPfseMhkNsiJk?=
 =?us-ascii?Q?eZM8D8fI5r7G8ifiTzrGM/P38lrylqckEyzDSZp50ItBt/XrfXFOs2FJuslt?=
 =?us-ascii?Q?2t5ifx3jhA2rdlVdcaIiJkodqPYhKYMT8W4ye9aMO+8xFOL+eKNa8okxAyoO?=
 =?us-ascii?Q?dpFFJwNyVu5Z8JrI1yGc1+j1dL7kdGfERu80m9dS5jmFhm97bnrE8bGTQMPy?=
 =?us-ascii?Q?wF4iaZ+CLnBflf7KWfq1lh66qmsS72+BT/PZXvY2ifsy+LN3Ows5XM1HleHV?=
 =?us-ascii?Q?81BZWSKkNYzoJVIefLPW0OwpSr/Z/dncfpiK2Zsm/SUzzO9s9XMwOPdUmF41?=
 =?us-ascii?Q?Io7pEiL/5BylaL6Po6vaKafHlBo+YW8FvTLXYYTdSODlTz5XmorUSTn/a7ry?=
 =?us-ascii?Q?P+WsU9gF9YKUREMZ3x176BW4J6mas6BHqP7pLSq6NGcaUk67zDCCK3/D9RGS?=
 =?us-ascii?Q?LsKZRbZBpT2bBvbmyBopqBGyedNUteBzfCH/7amz0/ohDMk+DzDoQ++J3VWl?=
 =?us-ascii?Q?2FGPlxYmjtDR3ofMcmMuDl34KPRFtShfRVkVsb3NkgLUvMjbSgiXGsnzX/m3?=
 =?us-ascii?Q?mdl0bkxJPzjjfYBocjnaP9MZ38E4nRPhziI+RMKyu1SRfs5ikoe1qlPSY4LS?=
 =?us-ascii?Q?fCFDFqpTyDKHo56BrQSohrau+UrJ4v++p+7XgY+3R+PkuV3yRnQ9KdpZ/fCM?=
 =?us-ascii?Q?wWJlwI3cahkBcseo45zrsb1PCw5lVKove5CwZj9lvPyQswAgjMgC4xqN3kho?=
 =?us-ascii?Q?uB8k/GmyHOYQMP01yBa0pUdz1YZlDOcmgdBQ4wlY272AtrvhGvexrX6Nvhbf?=
 =?us-ascii?Q?dWz/YGVGwHAT+CHmuzMLLVGuwRC60ASzQ7i9N6nJ5rsysUsp0DNGJl60k96i?=
 =?us-ascii?Q?LCUGgXckl6NT8w/V6MKX4Skw1yj4PQAEZgl3L+s+Nww8qR2pcYexOTBxtbVo?=
 =?us-ascii?Q?cLDNcfroTXYFg83F8w0EhLwc/RbfTnEW/m995CoNfoIz6m68KKeKqe2jt4Xp?=
 =?us-ascii?Q?lA9dVTvy+3Flx9a605kFFkE/ZLEghlF55rjAW62+Vt94iseDW9+7OMAjLZY0?=
 =?us-ascii?Q?6vl0fDDeKYdxwC95shpF1mUnGoNEAm4rQJnyLGzAL+hXyj0a6P6tOXYFpwol?=
 =?us-ascii?Q?Fci8MEanfmVdnPHmqWj8cdwdrp7tEyOMQniG/lKUJe1FJPgen7Q/4f0u/MH+?=
 =?us-ascii?Q?hQo31FSas/vo3TTmC3f2TAR083mFyc9yy0ykeU2zq+TpPBEh2L45j/3vlbA+?=
 =?us-ascii?Q?LBjlzj2QKKQWuMYpLlsLMYW0SSoYnbro7NGZY1vZgr5es80ujUQ8jiL2Z9UQ?=
 =?us-ascii?Q?eCB/E6KExUFNSIT3eC+NstxK3nuN0fe4G8R8vZJpb++COsQbIKTtZLsMRv6S?=
 =?us-ascii?Q?I+q7rFAt21TJ/zYg8awq6XDWgYWGbVI=3D?=
X-Exchange-RoutingPolicyChecked: OvHK2e0xB2/Mppr+wqCpI6IpsS9nC3f0To8tY4fJ3vACF4t9SlWJWOV1w8wkf1iUuZT11aRUuSCSoB5DU3Pv+W6CXW71Uvng93n3UVuBjaCyNjgoA7nEyuk9zoxLGRN7IJdLRVh/qbwES3XRn1aBXrbj9VRYwNPl6gXhIxKqAGPwJ9l1KV7OaeRSfkVQVXCWEQCUPXeuc9hlnpAyNCOHgBAbWt1pbQ9vHtPavGxqkCT0Zi/XLYh9lVRwwNKV7cSBau/7zeJvaX/rwhWt3CZ3qgk5K2tprA7OzqODircGMwFyno7fzzKXhOxUqpQWEhkDVoIWPXPShJndS1jgQlO1wA==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 06c580cc-b890-40c0-db45-08df56d74a18
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7910.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:04:37.3049
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Hxven0qMnHLYZd2z+q7YTOaCGcrfnYnxBNR6BNV0oOz0kNtNiVXRXMC6JWMCrig8GcIff7V69/qYAEHTO+9UYgzHwK9SrRjduxDwYVfHCbY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8793
X-Proofpoint-ORIG-GUID: HYbBkh209n1IR9UOx8y-3baTYUpZl7rA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX7KvkAbIq9ubT
 kDR0GySQdkij+ArwKOFTM14P4oB6s0tcayccb4Bqiz5XUs2xF2wpnuAywLjVArL9PZ/f2/vfgKZ
 cZ7mQmvUT7ObDLHbgmFsbcrRDNtTPxmG2hWuGYCztfuxDCk6S6Pr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX9YAwlDgxeSZ9
 OVL9nrTRY3FcNid2PhBgIqRAt6IcgpF1IWrEMZI6gVhPV2tkyIBpRMA+K0EhUexANwbspJxIOw3
 bkJ6EctOk44zIcW1W1TJQIASpp3Hmtl8Ms6OBK+ejyuvaUWBLr8apvHPQy/Q+vHv/A7Z8eWRM4K
 +S9Gm4dRYdnHmc2AUfEyQWvMnJGn/dYNNnGICbQgmSOehimXLA35Rr+xZqjwrHWLptePinTJjNM
 yKVA2Jul98rslJkk+5Wfd5GFquchUX7j+qzkxAmGQdigchj+LW2els997jx6SMPSLVUh0wHGBI0
 HkiF1D8Pko+DFUi82h36UijHEKSteqPdR64V4i92IbFJ3P58oQ0wwDy7o+wLwuF50JGQd87OEJl
 XbGSRdfHZqZsFLWu3Fn5V3MSxO9X0uaPDx2oeVs+eDkMyy8F+oyOLJf+9OkWk67N8e64sK1SSdw
 kuEHJTEmIT8/HcNUWdA==
X-Authority-Analysis: v=2.4 cv=XvZvqlF9 c=1 sm=1 tr=0 ts=6b1acd9d cx=c_pps
 a=OvjpmfG2phmKxcO1Hl3QmQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=NEAV23lmAAAA:8
 a=t7CeM3EgAAAA:8 a=CUOMXth7jiaOLhZEmekA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: HYbBkh209n1IR9UOx8y-3baTYUpZl7rA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 16:04:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252552
Content-Type: text/plain; charset="utf-8"

From: Sunil Dora <sunilkumar.dora@windriver.com>

This series is for the remaining rust part of [YOCTO #16376]. On the
reproducible-arm (121) and reproducible-arm-cross (119) builders the
rust-rustdoc and librust-lib-example packages come out different from
the x86_64 build. The reason is in cargo, not in rustc.

cargo builds the -C metadata of a crate from the -C metadata of all its
dependencies, including the build script and the proc-macros. Those are
resolved for the build host, so their dependency graph can change with
the host. For rustdoc the build script depends on sha2 -> cpufeatures,
and cpufeatures pulls in libc only on aarch64-linux. That one extra
crate changes the hash of the build script, then of librustdoc, and with
it every symbol name in rustdoc.

Patches:
1/3 cargo-c: the host-triple fix we already carry in rust/files/0003
    never reached cargo-c, because cargo-c links its own copy of the
    cargo crate. Carry the same patch for cargo-0.101.0. This one is
    about unit_id (file names, OUT_DIR); 3/3 is about -C metadata.
2/3 rust: carry the fix I sent upstream (rust-lang/cargo#17522). For a
    target unit, host-kind dependencies contribute only their package id
    to -C metadata. unit_id, -C extra-filename and fingerprints are not
    changed, so file names and rebuilds stay as they are.
3/3 cargo-c: same fix for the cargo crate in cargo-c.

Changes in v2:

- Rebased on master with rust 1.100.1 (cargo 0.101) and cargo-c
  0.10.28+cargo-0.101.0. The rust copy is now rust/files/0007, the
  host-triple patch it refers to is rust/files/0003 after the 1.100
  upgrade.

- Commit messages of 1/3 and 3/3: the last paragraph ("Drop this
  together with ...") read as if the rust copy was already gone 
  (Randy's comment on v1). Reworded to say the cargo-c copy stays 
  as long as the rust copy is carried and goes away with it.

Testing:
- librust-lib-example and rust-rustdoc are now identical between the
  x86_64 and aarch64 built packages.rust/rust-dbg still differ in the
  .rustc metadata of librustc_driver (rustc side, proc-macro host_hash,
  separate fix). librpm-sequoia still has the build script OUT_DIR hash
  in three strings and in the ptest binary names; that comes from
  unit_id, which cargo keeps host dependent on purpose.

Upstream: rust-lang/cargo#17522[1] is still a draft; the cargo team
wants to address this in a fingerprinting rework (rust-lang/cargo#17439)
[2], so we will carry these for a while. Drop them on the rust / cargo-c
upgrade that has the fix.

[1] https://github.com/rust-lang/cargo/pull/17522/
[2] https://github.com/rust-lang/cargo/issues/17439


Sunil Dora (3):
  cargo-c: keep the build host triple out of cargo unit metadata
  rust: keep host-kind dependency metadata out of target -C metadata
  cargo-c: keep host-kind dependency metadata out of target -C metadata

 ...-host-triple-from-unit-metadata-hash.patch |  66 +++++++++
 ...ps-out-of-the-target-C-metadata-hash.patch | 128 ++++++++++++++++++
 .../cargo-c/cargo-c_0.10.28+cargo-0.101.0.bb  |   2 +
 ...ps-out-of-the-target-C-metadata-hash.patch | 128 ++++++++++++++++++
 meta/recipes-devtools/rust/rust-source.inc    |   1 +
 5 files changed, 325 insertions(+)
 create mode 100644 meta/recipes-devtools/cargo-c/cargo-c/0002-cargo-omit-host-triple-from-unit-metadata-hash.patch
 create mode 100644 meta/recipes-devtools/cargo-c/cargo-c/0003-cargo-keep-host-deps-out-of-the-target-C-metadata-hash.patch
 create mode 100644 meta/recipes-devtools/rust/files/0007-cargo-keep-host-deps-out-of-the-target-C-metadata-hash.patch

-- 
2.49.0

