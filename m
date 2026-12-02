Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33831.1796211887934337585
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 03:44:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=WFy5pA4i;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=6796927703=mandarmahesh.kamble@windriver.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26putP049662
	for <openembedded-core@lists.openembedded.org>; Wed, 2 Dec 2026 03:44:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PPS06212021; bh=1pVTYG4aMTjVKH4rIZDH
	wJTi1oITtJyYxDYh+gu0M8k=; b=WFy5pA4iPxGExz1gtnQ2Va72tmud31ldf3UW
	0o4zKwRMPV0mGvZD3bLuX6bn0GldH2UJlV/4RVoo2/eaWCOQWHK9B98XT5nvMjKY
	eursI76uYc/h5gp0wWlTxTRF89nPD4cl2djfVYXhUybYZKxZtAu7U39ynYbM4RTX
	nHKCf2/a2OO+pb+jJFWHIJ4ZoTLszLC9xnJ1Q0WvKcIJ2GRMmEagy4lRquP29si8
	HjJoQnAJLHiC93i2MUBo2iYqLOP7Z74gZyUnOc/su5SrbFuQLuwVAkMlFDIjMigG
	6oQrEy0xykzYb1LlVHsPGlMcqZAk/lcerm2mQXKAUH+CaOmESA==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11022077.outbound.protection.outlook.com [52.101.48.77])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7u456ps1-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 03:44:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aY5VnaCBQNhqOUDea8p1su/RQk1FImRapoinBX5Q/CzN8gXSgY1SJ/jqwQ9j2puIQx8Tv+y6WhVViRo/KTWngSJmE1ywwgeWyQdzqxwMA3WbGO/pZmdGB1X+a+6P+QE/6/TUmyq4gdAY5SRwsYzEWhBe6PHIwSRY83sGg4O3zq0KIlshvtyfsRFyjfsVhXWR3cG4WnxXBxAl20XmZ+NptJQ6Kj48qNXI0XE/Sp7y4nmYpSo9O44FTSzeD2pqBtfsuxqttm31R2dIyYU1ki0EhfdNCwsBMgdMrlO1OAWe7wJrmDA19FQiKQpP5i/6S+HN8qqG8UHYtQyM2B/QlmZThw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1pVTYG4aMTjVKH4rIZDHwJTi1oITtJyYxDYh+gu0M8k=;
 b=u+YVujTrjTm3rqKlx2dOmRPydsnwa036DJMmLYOlwlhC2XOKgWsmlelUvrcC9OzRXE5Ijf9HbSNe8VSEGvoptwQulYl771DRmQZfTpUMK0ifo1pJhoAV8lEg9mNlyjlcj7baiuP2+lsvUD07PTAOt4uDzRg9LNQqm/b/qYCs6maim+mvixPyIArV5J1S06hH6BMKm1O7IJVud216oHnzBp17GVcfXumMPb6bLsqBfcj9qwLf3hYTVU8NiFR+UPXhXqNnkryPKlekbOPaBiT9Q6XrSclZbLCBT2BZNN36kQLRdKwbV8RL60tRfGDThtmObNQz0rjx4yKNz6zPuh+N6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from BL0PR11MB3124.namprd11.prod.outlook.com (2603:10b6:208:30::10)
 by DM4PR11MB6041.namprd11.prod.outlook.com (2603:10b6:8:60::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:44:43 +0000
Received: from BL0PR11MB3124.namprd11.prod.outlook.com
 ([fe80::7bc9:aa5d:a164:da5b]) by BL0PR11MB3124.namprd11.prod.outlook.com
 ([fe80::7bc9:aa5d:a164:da5b%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:44:43 +0000
From: Mandar Kamble <MandarMahesh.Kamble@windriver.com>
To: openembedded-core@lists.openembedded.org, sumanth.gavini@windriver.com
Subject: [wrynose][PATCH 0/3] u-boot: Fix CVE-2025-70290 CVE-2025-70293
Date: Wed,  2 Dec 2026 17:14:13 +0530
Message-Id: <20261202114416.2749848-1-MandarMahesh.Kamble@windriver.com>
X-Mailer: git-send-email 2.35.5
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI1PR02CA0019.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::15) To BL0PR11MB3124.namprd11.prod.outlook.com
 (2603:10b6:208:30::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL0PR11MB3124:EE_|DM4PR11MB6041:EE_
X-MS-Office365-Filtering-Correlation-Id: f01a4d42-4b64-4f1d-5c55-08df5069a7ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|52116014|376014|366016|23010399003|11063799006|6133799003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261009223027099003|38350700014;
X-Microsoft-Antispam-Message-Info: KHXCxfvuCUU0ZVcQgRC2nG9SLT9WrfTOwB8uCc0F9inqhu3QZODyzFzIZ8F7YECKELzg53xkPuzCQLIb3ZJ1ZLZ3bc8Wke6bBxshfqel6PoWvcVY9bBkrA3Kny7ASyXdVMFiA3VyVY3Bk2b59PK8uNKvBUFhGnflmxbHpxOCT8MtGClkFfdpWFOB0/fRty8xH8tLA562PPOtsbWurMMoaBBX0pd/ZXZKd6szsol+jfPv00IbbZMNSKRxh5mAnvGOczkGZsnTASaq7Hl8jJEaHfY/EmicmEgGk7p+p+7T55iKg3dl7bPLiraODDrNo99qfFvEC79WxcXUaLBWIT5m74QcThh7XJ9lJagLNFtxEAEn0ObWaapbjhsZ+QPSYLtRyi9VYF/Dv6HWEB9rAfnQwxac4rFKeF0DGTQHyviiKm3/o+heFih6Tzf4VJzSBouch2kmnsvTM6rW5zj0VI3cKRskiCHOw9sNhEabUljPLzYt2D64Pwzg4ZfEeENEGmalf2rnxEmcXQ517P4lJ/2Fp0jGybFTa/hyWqunGELInylKNdBXa4loY1avxRoEby/L/FQObc8ozkgQObP1/pDsFMzSctGMvzizc0f75liCPJh9+ebEBpQlhSIkuS79/g37qqtb1f0eS/ZHvgE/82YdtGz/PrbbQ24RkJIguTndSBJmiXakDQfQt6vbWftfc8jOMP64pAYT3oSRLdXEd2AHV9PBDg2d/3RtTLMipJcGhYQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR11MB3124.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(52116014)(376014)(366016)(23010399003)(11063799006)(6133799003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261009223027099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Hcu0CT6HC+72z11JeC0gYTTEa9NQ4I35s4vbSkyex0UUUoTornWrdeoXZc2x?=
 =?us-ascii?Q?f3QZ9RGPWMCDZLuq+x515ArrtWTgu2vqw8A2uRvP0OrLTBJiGw5hsqKNYa3m?=
 =?us-ascii?Q?cGDVmpqvnVaS+J9aNaTs3wZu8n2DpXfc2yuku9Ct6XLr/WOzJTCbFUKzA170?=
 =?us-ascii?Q?SpB3uWukxXzmDcLHj7W4p+Ejm9bRbMsa2Spne1B3SWyZ2Nog9GYlWcDN04B5?=
 =?us-ascii?Q?MHAfNmonXix/eFKFz+CMYUjvk5x3tSPl/umK0Twq36/DshRfdvXJQV4AFYOS?=
 =?us-ascii?Q?nV8m5s/0JsRnu6kbEVhExAaujoi+G0ST4sD4N4eMFKEOXV/Fr2Hr4OdRsZzg?=
 =?us-ascii?Q?TJ2H74NF7fc6zrbzIpWuY/yafBwg4peuol2ZxHqPAOFlA3Wbl0j4HNq0Ws+k?=
 =?us-ascii?Q?pslon3UvWXHKrCZ3WMz42+cqe3vwpp6jEFuyPW1zTxEmSquYHmhFk/8iUOth?=
 =?us-ascii?Q?QyCfhDMVQDE+q9wJjNSKO5o3h2Gpm5z6SQesUysaKgNIVcNPMlyhSBOCwVws?=
 =?us-ascii?Q?+xgthXCWTY/a6X04Ghu0Km+A79didRyk6LwXb8Mw4agyW46i2HthwzcaQKHH?=
 =?us-ascii?Q?MiiV0rDbH//4heWQXURW4I8rMbBUemKb4mYii/83bIgGftonb+rgJxTsHVZ8?=
 =?us-ascii?Q?JE/lqC4I8b+9a7Rpo/aswuw+GmE4txEoRelWpijwj3BDIc9A57RSz/wHTg1U?=
 =?us-ascii?Q?gKiy3W3sNhGyTkgGdwSSlsm6slbNjRXJwwZ0Na7ruiLTYOAscoISWQKKyOhi?=
 =?us-ascii?Q?/FuN5LBs8bN+ST4yWgD2+XOEMRN71Li08ulwL8bDXs6SSDi9/yDVMUiaRcet?=
 =?us-ascii?Q?aoExjKviaghTcBIyCVDcriVu4/5Y92bluPsfExl9CVc51RhjgS0UVsTjxWHq?=
 =?us-ascii?Q?mmm9hhAGdjQnKAgm55pFfDqXJGlrAww9AOHjTA7f/zMfrd+NDJtKgxzdn9A/?=
 =?us-ascii?Q?62rejuYkmHKIJXeQrwUO5FLBsjB11y8t0+dYrDoMp9+iK/YmT6+vHSNTpCMw?=
 =?us-ascii?Q?qT44kX7LkDpGtPV30ET8YknE1kCRCvYAl7ntHZuOGdFVYzf/yjHfhRF2wMni?=
 =?us-ascii?Q?syzAnBkvqM4TYjRa8xr9nUuK4KGYmGepapWPIAT3xXgKNAbx1mMQUZGlam4W?=
 =?us-ascii?Q?x4TQPNh6Aku98PN3QOGPbqYEbHimoTzg8nDzaBqobqUhNKi/n8wdSX3Wd5ED?=
 =?us-ascii?Q?dUT6eBlbIBt+3/6/P73vJQQXHvIzw57mdm2ciGzI9TmUegTWHENcT62lJmiK?=
 =?us-ascii?Q?3gzrdQA6NiRgzUNis1GAh1u1QjWtGsAmoSsKQd43M39P6XaU2BJNGz8Z89Tu?=
 =?us-ascii?Q?m4vHwa9iE8DZ64LbeqqAsihRa/VRSu5qZSSi4DvhIqGCkX+w6cnfYA43eEPd?=
 =?us-ascii?Q?xdfVutwUDh08InqGyRYC0ta+Bt5Gs8cQ+KCLwaWjcZ66NtJVx9++aXdkbbyj?=
 =?us-ascii?Q?4KJipGSEa60SjhTXv7TOavv+IIbamw7A6W9KvQkIqzVwVjEnzSOynQb4bcYR?=
 =?us-ascii?Q?5s3xA/Fc8IVB9WCN6vjfyY8C1Ni9BuygZStxbXqlilJHD200nRI9qpJOAT0e?=
 =?us-ascii?Q?UwQVodHq0xNofmxIQYwfWdQ2Jxy3d6t6ZRq9Hrx3k7AnpD23zYpxSnhkHzON?=
 =?us-ascii?Q?b84wvWlEHMnM2V7HBa7T5CHUECwIzc9eyBj+HC5/3w7sWxQZUb4c3ScO1qgw?=
 =?us-ascii?Q?/8sHNeS0uum/18FuboRDEVd1RGF0RIvZ6fOIR9c23D9kXoBTTPD7lVQMnt5O?=
 =?us-ascii?Q?54QR34QLvy6zCW71bsqiqgg6CY/UGxyYcu4zYBsg/HnPqEXBG+Ob?=
X-Exchange-RoutingPolicyChecked: cjs7a9Qhuf4LSGh9occumIKr+lmo9EDRICbdH6c1OG1ths73kARr+ISuyJ3BCqA5Xz4GrpLIeIzh39YF6OQrujbFANYxRt5NDCWPYDnZ2zKnpZ4XzZnrPkVNK/lZfrFysIQoBQIX7lKi1OOb2nbnyKL1p0YtdWtiXqA2+xhRkFZftiwgFC4kquUbApRJGodRCXqJmj2M2lJz8AbOa4gA0UbSeoOmpqtHnLaIKUJav4FvvNcGHhhqzxPtjLPz+3G2yJ3n/frJwmFHjwEOKR/in+gs6LaYX+wNv4kgl3Em7UfMNIo5Tyf5xxonYqlqVP978mDVfOhJtyszIrH1couQbg==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f01a4d42-4b64-4f1d-5c55-08df5069a7ca
X-MS-Exchange-CrossTenant-AuthSource: BL0PR11MB3124.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:44:42.8799
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rDVnDhmi1CL5zavcfA4PTwqzcGLDrec/TJf/no7FPl3L62SZqSgc9qQIjRH9oqIp+4f1lFdJNk/y1qXB/h9Z9BShfWziGZ27EBVRq0yvlhbmxQxQEIJKIhgO9ubT5OHI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6041
X-Proofpoint-GUID: T-41pVKN1sx8cIrgAaFL2WxY7_J924i1
X-Proofpoint-ORIG-GUID: T-41pVKN1sx8cIrgAaFL2WxY7_J924i1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX9GTzRpf5hzYB
 /fp2dc+D6PPKnoc90zG+7XuwhCr/JXqGNnHa7+jiq2Ny/EixmPaCXg8iQ5K000YCiYb63BzGdxX
 YuTfGyej/xf268QlvSPUzy3NaN68xAbz5aYOTgPqWjxuo14RpxPC
X-Authority-Analysis: v=2.4 cv=NqBE4MdJ c=1 sm=1 tr=0 ts=6b1004af cx=c_pps
 a=PNgX5FSHJLFuI9i88Gvv6w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=YWMfr5ldRxZJ5stlOMEA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfXzXqNefUbIPvM
 T/d0UlqZM19ZbRXaarSKt+y71diQOAYX8wL8k2ILdlvE2TZeyG/+iu7J5yM4xZmNuxLN4kDvVIf
 9YMAPVejeenOA5zlz0uvVbocfUKqdxYrks5Dqcxi0CmjZbZUkLBde4R5nlkFaJUmxX9S+d5lcS2
 +d3ALMy8SpWrmCW+qM3TyzMKNyNw5Yeag0u1xIB1EelANQwMKeYSMvPoqVrDcV4p2OIN4u4YlBA
 AZ43dtRGWC4xRCh/+nRwOwvBx/xNA13rBABtmSxQ5ULPc7BzDm78eDGlVqf6eGTtT6fZ0mmIVxT
 Q62yVJFRgrdIMWZByCSSA7ZnpV5NlEKGCE9bkIofz3ExeTI2ewuL4UAZ6dJ7dXjg0Cob6BszvPc
 JdXqWR8RkqGpCQHuzzdgO4TRvohGP8AMt1rLuvjSUvw/c1beQYGG5JAbTAcYRfWl8R5nFyttVeW
 HkeRWCxdn53jxrwKkEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1011 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020046
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 11:44:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251819
Content-Type: text/plain; charset="utf-8"

CVE-2025-70290:
	An integer overflow in U-Boot's ZFS filesystem support can be
	triggered by malformed on-disk metadata. It can cause an incorrect
	memory allocation followed by an out-of-bounds access, which may
	crash U-Boot or allow code execution during boot.
	Affected: U-Boot before 2026.04.

CVE-2025-70293:
	An integer overflow in ext4fs_get_bgdtable() can lead to an
	under-allocated buffer, which memcpy() then overflows. It may allow
	code execution or a denial of service. Affected: U-Boot before 2026.04.

CVE-2026-15390:
	With CONFIG_IP_DEFRAG=y, __net_defragment() in net/net.c does not
	clear the IP reassembly state after delivering a complete datagram.
	An attacker on the network who can send fragmented IP traffic can
	run code by sending duplicate last-fragment packets.

Each patch is a backport of the upstream U-Boot fix and has CVE and
Upstream-Status tags. Tested with: bitbake u-boot

These CVEs do not affect master, which has U-Boot 2026.10. That release
already contains the upstream fixes (CVE-2025-70290 and CVE-2025-70293
are fixed in 2026.04, CVE-2026-15390 in 2026.07), so this series is
for wrynose only.

Mandar Kamble (3):
  u-boot: Fix CVE-2025-70290
  u-boot: Fix CVE-2025-70293
  u-boot: Fix CVE-2026-15390

 .../u-boot/files/CVE-2025-70290.patch         | 48 ++++++++++++++
 .../u-boot/files/CVE-2025-70293.patch         | 46 ++++++++++++++
 .../u-boot/files/CVE-2026-15390.patch         | 63 +++++++++++++++++++
 meta/recipes-bsp/u-boot/u-boot_2026.01.bb     |  3 +
 4 files changed, 160 insertions(+)
 create mode 100644 meta/recipes-bsp/u-boot/files/CVE-2025-70290.patch
 create mode 100644 meta/recipes-bsp/u-boot/files/CVE-2025-70293.patch
 create mode 100644 meta/recipes-bsp/u-boot/files/CVE-2026-15390.patch

-- 
2.35.5

