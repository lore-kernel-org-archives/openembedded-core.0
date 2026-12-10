Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12691.1796870192299482013
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 18:36:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=L6ilXZoN;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=Xka0XaSE;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B9LH1FV1401401;
	Wed, 9 Dec 2026 20:36:28 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=tLbZwh6jsaE9ZDlqf1oKJtQyaTeL5YHUcmmDIgy1D
	Hc=; b=L6ilXZoNCmZWO4FSUev8GZctzsS7UAWJgIwoNfc/QViA6oPSFgKSgSEbV
	f6ExSyel7fkV/Fcc5LqsGN5VGF3c1Kii/Rvus6eXp7i/wYMA6ITF+J/axsREDb6C
	O7yXopR7fg2PlmvWgaVU+Tt/wgEN+Y0QIPQ35OBoVnsllnO0kkd3umdVsaOKUvtC
	WQxJ4jdgftDkoYsOUq4dNgtYkD8XJhET6f6vLqghVjwtyjrMU2VjdJ7Ka5+o4/O5
	Lisnm3h0eQbhNLllBcjLKMrvkLd0eleO/6PZMnRqoQ7EvbxKQoJn0pPeF9Qk9Gjb
	nRRfNa1bcf9HeiZpzEpj3EYvSMYpA==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012061.outbound.protection.outlook.com [40.93.195.61])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jfagmk6yp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 20:36:28 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Da+rYouIeAw9beJi+Ix4Iw2fcC1IjRXY81tPcDHIxpmDJ/iD1cYl6l4jYcrlPtvnChSHaRbVNYUZkzXENX+6zV3XkjP39VP1PC7tz/yzLzXdQ48Jo8JI6/kmLbfyh9eUQGR2XkFY0xbhQEPAv0ETKomCgpDGazcssWYdeeVd2tphKqkfGK0GtwttS0fYvgC8zLtwjkSC86c4v6ynIPIQXt/fO4A11zK6wWCam81pCfAWNHbItCgRo6MNlD8SIY/6gj6ClrjyIzY43TzoTmInQuxbzFHBnSRRQIBD+rapzph2RoRR2fdM+QYsCekOZ1DJVQ5F7Gj1UB9D6ZbPh2QGrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tLbZwh6jsaE9ZDlqf1oKJtQyaTeL5YHUcmmDIgy1DHc=;
 b=KS0TkIOsAUM3O9AGRTtnmNrxMuBjdX0et39NJrp4aox5eUBOlUTPlvXD8t4TrySml87QJwINjk2ctrw66Xn9a2k3en1TXgtfoKb8YQUOcOanyi+E1RK9PCpedadgYJs+7hKiPyqVSYDBOzk0ctkGvLBpn4xwXsz1BW6eGDHPBA8C8SGq1KbEQNXaCno+jOrMSDmZ25eyStVdClBrqS87Q8wb3LssIhGmxCjfkhDKTSvptHpjYGkxQ824040CED6tQ0krJA3wSdKev6rAQiVx2T4BqJWxAAvwdgAWgiZ2p1IA8JZ+psS/o3Qcs5sUfQLuLFnbpkQxNg3gk0nhKEHiUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.openembedded.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tLbZwh6jsaE9ZDlqf1oKJtQyaTeL5YHUcmmDIgy1DHc=;
 b=Xka0XaSEY0fz/g1guv38S3jdacn6kb1XGjB07to2SFy6lwvYIxGYFMgy59PgHxJMWb1/EEU/nZ/EDyfyswFQsNvar4dgWxQWQGoGM9TTWHrBnr39aOn/hahP+Wv5cs4PP4aWRSEMt3xf8+qGSOQXSsu+7Vcee2KSzwzA7KvKqAE=
Received: from MN2PR22CA0020.namprd22.prod.outlook.com (2603:10b6:208:238::25)
 by IA1PR10MB7419.namprd10.prod.outlook.com (2603:10b6:208:449::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 02:36:25 +0000
Received: from BN2PEPF0000A994.namprd04.prod.outlook.com
 (2603:10b6:208:238:cafe::13) by MN2PR22CA0020.outlook.office365.com
 (2603:10b6:208:238::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 02:36:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN2PEPF0000A994.mail.protection.outlook.com (10.167.248.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 02:36:24 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 20:36:07 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 20:36:07 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 9 Dec 2026 20:36:07 -0600
Received: from [10.249.67.23] ([10.249.67.23])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BA2a7iN3503655;
	Wed, 9 Dec 2026 20:36:07 -0600
Message-ID: <115d8fef-4b9b-4ffb-8958-8bc81f04d6a4@ti.com>
Date: Wed, 9 Dec 2026 20:36:06 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [PATCH v3 3/4] pipewire: rewrite dynamic packaging
To: <ross.burton@arm.com>, <openembedded-core@lists.openembedded.org>
References: <20261204153201.710211-1-ross.burton@arm.com>
 <20261204153201.710211-3-ross.burton@arm.com>
Content-Language: en-US
From: Ryan Eatmon <reatmon@ti.com>
In-Reply-To: <20261204153201.710211-3-ross.burton@arm.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A994:EE_|IA1PR10MB7419:EE_
X-MS-Office365-Filtering-Correlation-Id: 36a7b3c5-7c41-4e71-1f3a-08df56666289
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|4022899009|36860700016|23010399003|1800799024|4143699003|5023799004|6133799003|261009223027099003|3023799007|13003099007|22082099003|18002099003|56012099006|261021123027099003|261022075727099003|261026140227099003|261021121427099003|261102123227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6QXiA28TXiFA0SbOyT6F3wtxwedv+FagG6yKr/om7gYIXApqQz5vGaPWtvd2EsioVQo6GC0046Jm04zxHo7XAJVNd38sXmoJFLGhCTyVsDjIfziSSnQZx2D2xugesk8rZrobmAJqK2C82t3TBW2RPTW0LORopx70logxSMZyTxwNLzNa7a7riy1NRNTuwk3Q6eWvBA+YWTK6Tw69OBkwi8lm62ZE86Yti+E2pEUNCp6V3I7zlvzyg4H8QVZrYBA33SdokccTo1TR0dPcmT4Oi8K5lV3y144EDMuVP2Cn1rEdaLWVAKDh+ROgm/qLXzXETrAV+dv69Oiw3ANK4ffpzaBOnlwtqeiSkYypRTC71w2EXXghR4c1iMzAuEGYnuotIbeO5eYGTMHZfYnhJwbBj0vCufcuSHZknDe4xr66E+iyGQeCm15vvzg2f7cfAd93VnxMEaL5YfSxlw84kR9WOwnWJb4pj/vNZttk9YC8RuTWWOhiFJYvHgfLElPqQVW5TbIQS9drtm5WgoO0hM8Ks8NG7Y3nVyicb3llVumn2msoTZ+sd4urZ8MJ6yNe6EsrrNcmtPFeYh51oLZt/B2CY5WnZZs6691q0i580lEiN8eBqPglfLjSOaZ619QrNeN/2ghPaVWeMlDpkzycHWecfhub9sm/AVWok+An21iUv7U=
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(4022899009)(36860700016)(23010399003)(1800799024)(4143699003)(5023799004)(6133799003)(261009223027099003)(3023799007)(13003099007)(22082099003)(18002099003)(56012099006)(261021123027099003)(261022075727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lILFWBIZZ7eF3vetmTzRDyd4PbjnkruZD0m7Czw3e080vr8zQSD27KlaZ63tUX3eSlCNvY6IOZuVAjqxmH6yjjdVD6yzZfx8ayk8N7GXByKEvH1Z4MMwIhanRWPOA0uqgOpaX+oZBLJAk0ldruaa9Ayx2qiMp4pFpJBt1/qwVZSbYGrJF67lrTtY97diG7D7pi1S2AFzGcR5atu0zEnhjOjYbV8cJoyPnGSHtmftoAL/xg0WDhAChyzSLk/XdHKtk4dZzTGd56Vs1qBqDpyC4oU/nYKw0vYu4SzOFQcShedNmS/49+7GAY2DlJVis4Bied8fPbPTBX1vIv57tGpDODaIxKPLhn4y31TsrvPjmDff18Lx16XN/ggtVKUAnvU+H5cmBb4lzXVUv37lF1LAHV4wtY0ObJEIDND519acLFzdR3NjQHtprQZMvl8XU+N1
X-Exchange-RoutingPolicyChecked: BE2mu1NJzi9/PvMs32aDc0X871whbAdC5KXjdE0UV32UHowSvvjYyojsitA1tWxyWkjkDADwBucFzDhGENT9QbiUqLIres5816G5c2xjS1d7eKqQXOQ6VTJ5BdDvkH/YPGwjdojwE/uU4OA7gCD4H7YsztIyhJg2qTnKywhxyBfWp6pyWNQT0cTxp0prk4JNIhfQgeBh8n4eyxttQADcEfJCOVwdfRvU4M4P0JaRQjFEAOsX4DGA0xshj71sRPfXNy8LSTZkZ3y7W0uzCUiudLa/734X46o3DydJMog55CwtK80viUYU9is++HQ2zHi1YCzQF7Q9QMlIlPkPJfkr6A==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 02:36:24.8543
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 36a7b3c5-7c41-4e71-1f3a-08df56666289
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A994.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB7419
X-Authority-Analysis: v=2.4 cv=fYg4WEQF c=1 sm=1 tr=0 ts=6b1a102c cx=c_pps
 a=N7UEZcGu6nKKiVkixTDHSg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=Q4-j1AaZAAAA:8
 a=7CQSdrXTAAAA:8 a=sozttTNsAAAA:8 a=QkQAxMekTbagoeF6VKsA:9 a=QEXdDO2ut3YA:10
 a=9H3Qd4_ONW2Ztcrla5EB:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxMCBTYWx0ZWRfX77HWHdoDCdcw
 thCU6M2tn/E9w/eV6OY5+uR8M4HzoPLDC6KYLWt+sfyYZyC/LPn+3RUjnATiEu0Ceg9Mi6B/UDm
 Qu24ZtENOpW6tdACptRoR0HSB3JEYdY=
X-Proofpoint-ORIG-GUID: 3ee7EABH3In6EIjz3dqDcQ_PH113uy97
X-Proofpoint-GUID: 3ee7EABH3In6EIjz3dqDcQ_PH113uy97
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxMCBTYWx0ZWRfX4Wnac5HVyeKK
 ar90ZcCf5++rL6zwBxqLYG58AKAYpxtWu6rauVLG25qwBJxQ+pstJ9njKWxEkJ+W28aQbF/1QRS
 a7ZfDyvPe3v5IAJXNLbNPXSFqcmqHQLGnOgwCfVnkqdwX9IfCZ8OqTzGYL/UQ3BLYl7sbhRKIsb
 tDVAbDRd0WxfNTNCJA3O/hKuU4sn+LPXtrI/aor5y4xPL6wsog7me0p2r0GB1GcnM09UQGcdLQL
 sHGH89k3aR2d5NtiT+b8Vk9PSzEUBF3JCyzArISh1AJHR+A9oi2vuyRxJQZTVQZrFSA2kqo7kE1
 ewbUUKNtV9BHH/tvBXhU1I2NijwiMBL/FkLCwfXmv6EZkxCsB17PBaprIoShRVBXTncSYTyUw5c
 cjBwKP4KHfjjekjqnVl11jRX8Nga0VHlUk1d0dQokwD/VKSpVZfSWnqlbB5gZtzA8C3CLRla5b4
 0Bh5ZKV1XY4260k6x1w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 bulkscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1011 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100010
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 02:36:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252485



On 12/4/2026 9:32 AM, Ross Burton via openembedded-core wrote:
> This recipe split the packaging dynamically using do_split_packages() as
> is idiomatic, but the author was unaware that the function returns the
> list of packages it creates.
> 
> Thus, we can delete the manual iteration of the packages that have been
> created and set the RDEPENDS directly.
> 
> Also remove the redundant -meta packages, and set the dynamic recommends
> directly on pipewire-modules and pipewire-spa-plugins. There is no need
> for those packages to contain nothing but a dependency on the -meta
> packages.
> 
> Signed-off-by: Ross Burton <ross.burton@arm.com>
> ---
>   .../pipewire/pipewire_1.6.11.bb               | 98 ++++---------------
>   1 file changed, 17 insertions(+), 81 deletions(-)
> 
> diff --git a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb b/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
> index 18a586282c3..8c06c451df5 100644
> --- a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
> +++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
> @@ -149,9 +149,6 @@ PACKAGECONFIG[vulkan] = "-Dvulkan=enabled,-Dvulkan=disabled,vulkan-headers vulka
>   PACKAGECONFIG[webrtc-echo-cancelling] = "-Decho-cancel-webrtc=enabled,-Decho-cancel-webrtc=disabled,webrtc-audio-processing-2"
>   PACKAGECONFIG[wireplumber] = ",,,wireplumber,,media-session"
>   
> -PACKAGESPLITFUNCS:prepend = " split_dynamic_packages "
> -PACKAGESPLITFUNCS:append = " set_dynamic_metapkg_rdepends "
> -
>   SPA_SUBDIR = "spa-0.2"
>   PW_MODULE_SUBDIR = "pipewire-0.3"
>   
> @@ -179,80 +176,20 @@ do_install:append() {
>   }
>   
>   python split_dynamic_packages () {
> +    pn = d.getVar('PN')
> +
>       # Create packages for each SPA plugin. These plugins are located
>       # in individual subdirectories, so a recursive search is needed.
>       spa_libdir = d.expand('${libdir}/${SPA_SUBDIR}')
> -    do_split_packages(d, spa_libdir, r'^libspa-(.*)\.so$', d.expand('${PN}-spa-plugins-%s'), 'PipeWire SPA plugin for %s', extra_depends='', recursive=True)
> +    packages = do_split_packages(d, spa_libdir, r'^libspa-(.*)\.so$', d.expand('${PN}-spa-plugins-%s'), 'PipeWire SPA plugin for %s', extra_depends='', recursive=True)
> +    d.setVar(f'RRECOMMENDS:{pn}-spa-plugins', ' '.join(packages))
>   
>       # Create packages for each PipeWire module.
>       pw_module_libdir = d.expand('${libdir}/${PW_MODULE_SUBDIR}')
> -    do_split_packages(d, pw_module_libdir, r'^libpipewire-module-(.*)\.so$', d.expand('${PN}-modules-%s'), 'PipeWire %s module', extra_depends='', recursive=False)
> -}
> -
> -python set_dynamic_metapkg_rdepends () {
> -    import os
> -    import oe.utils
> -
> -    if bb.data.inherits_class('nativesdk', d) or bb.data.inherits_class('native', d):
> -        return

There is a problem with this patch.  We are turning on the pipeware-jack 
config option and with the above line no longer gating the dynamic 
packages to not apply to native/nativesdk  we are getting build errors 
where the tool cannot find a jack-native package to depend on. 
Previously we were depending on the the -meta packages and everything 
built fine, with this patch I am having to force several packages to 
build native versions.

Not sure what the best solution is...


> -    # Go through all generated SPA plugin and PipeWire module packages
> -    # (excluding the main package and the -meta package itself) and
> -    # add them to the -meta package as RDEPENDS.
> -
> -    base_pn = d.getVar('PN')
> -
> -    spa_pn = base_pn + '-spa-plugins'
> -    spa_metapkg =  spa_pn + '-meta'
> -
> -    pw_module_pn = base_pn + '-modules'
> -    pw_module_metapkg =  pw_module_pn + '-meta'
> -
> -    d.setVar('ALLOW_EMPTY:' + spa_metapkg, "1")
> -    d.setVar('FILES:' + spa_metapkg, "")
> -
> -    d.setVar('ALLOW_EMPTY:' + pw_module_metapkg, "1")
> -    d.setVar('FILES:' + pw_module_metapkg, "")
> -
> -    blacklist = [ spa_pn, spa_metapkg, pw_module_pn, pw_module_metapkg ]
> -    spa_metapkg_rdepends = []
> -    pw_module_metapkg_rdepends = []
> -    pkgdest = d.getVar('PKGDEST')
> -
> -    for pkg in oe.utils.packages_filter_out_system(d):
> -        if pkg in blacklist:
> -            continue
> -
> -        is_spa_pkg = pkg.startswith(spa_pn)
> -        is_pw_module_pkg = pkg.startswith(pw_module_pn)
> -        if not is_spa_pkg and not is_pw_module_pkg:
> -            continue
> -
> -        if pkg in spa_metapkg_rdepends or pkg in pw_module_metapkg_rdepends:
> -            continue
> -
> -        # See if the package is empty by looking at the contents of its
> -        # PKGDEST subdirectory. If this subdirectory is empty, then then
> -        # package is empty as well. Empty packages do not get added to
> -        # the meta package's RDEPENDS.
> -        pkgdir = os.path.join(pkgdest, pkg)
> -        if os.path.exists(pkgdir):
> -            dir_contents = os.listdir(pkgdir) or []
> -        else:
> -            dir_contents = []
> -        is_empty = len(dir_contents) == 0
> -        if not is_empty:
> -            if is_spa_pkg:
> -                spa_metapkg_rdepends.append(pkg)
> -            if is_pw_module_pkg:
> -                pw_module_metapkg_rdepends.append(pkg)
> -
> -    d.setVar('RDEPENDS:' + spa_metapkg, ' '.join(spa_metapkg_rdepends))
> -    d.setVar('DESCRIPTION:' + spa_metapkg, spa_pn + ' meta package')
> -
> -    d.setVar('RDEPENDS:' + pw_module_metapkg, ' '.join(pw_module_metapkg_rdepends))
> -    d.setVar('DESCRIPTION:' + pw_module_metapkg, pw_module_pn + ' meta package')
> +    packages = do_split_packages(d, pw_module_libdir, r'^libpipewire-module-(.*)\.so$', d.expand('${PN}-modules-%s'), 'PipeWire %s module', extra_depends='', recursive=False)
> +    d.setVar(f'RRECOMMENDS:{pn}-modules', ' '.join(packages))
>   }
> +PACKAGESPLITFUNCS:prepend = " split_dynamic_packages "
>   
>   PACKAGES =+ "\
>       libpipewire \
> @@ -261,18 +198,15 @@ PACKAGES =+ "\
>       ${PN}-alsa \
>       ${PN}-jack \
>       ${PN}-spa-plugins \
> -    ${PN}-spa-plugins-meta \
>       ${PN}-spa-tools \
>       ${PN}-modules \
> -    ${PN}-modules-meta \
>       ${PN}-alsa-card-profile \
>       ${PN}-v4l2 \
>       ${PN}-aes67 \
>       gstreamer1.0-pipewire \
>   "
>   
> -PACKAGES_DYNAMIC = "^${PN}-spa-plugins.* ^${PN}-modules.*"
> -PACKAGES_DYNAMIC:class-native = ""
> +PACKAGES_DYNAMIC = "^${PN}-spa-plugins-.* ^${PN}-modules-.*"
>   
>   SYSTEMD_SERVICE:${PN} = "${@bb.utils.contains('PACKAGECONFIG', 'systemd-system-service', 'pipewire.service', '', d)}"
>   CONFFILES:${PN} += "${datadir}/pipewire/pipewire.conf"
> @@ -285,9 +219,9 @@ FILES:${PN} = " \
>       ${bindir}/pipewire-vulkan \
>   "
>   
> -RRECOMMENDS:${PN}:append:class-target = " \
> -	pipewire-modules-meta \
> -	pipewire-spa-plugins-meta \
> +RRECOMMENDS:${PN} += " \
> +	pipewire-modules \
> +	pipewire-spa-plugins \
>   "
>   
>   FILES:${PN}-dev += " \
> @@ -366,9 +300,10 @@ FILES:${PN}-jack = "\
>       ${libdir}/${PW_MODULE_SUBDIR}/jack/libjack*.so.* \
>   "
>   
> -# Dynamic SPA plugin packages (see set_dynamic_metapkg_rdepends).
> +# Dynamic SPA plugin meta-package
> +DESCRIPTION:${PN}-spa-plugins = "Pipewire SPA plugin meta-package"
>   FILES:${PN}-spa-plugins = ""
> -RRECOMMENDS:${PN}-spa-plugins += "${PN}-spa-plugins-meta"
> +ALLOW_EMPTY:${PN}-spa-plugins = "1"
>   
>   FILES:${PN}-spa-plugins-bluez5 += " \
>       ${datadir}/${SPA_SUBDIR}/bluez5/* \
> @@ -378,9 +313,10 @@ FILES:${PN}-spa-tools = " \
>       ${bindir}/spa-* \
>   "
>   
> -# Dynamic PipeWire module packages (see set_dynamic_metapkg_rdepends).
> +# Dynamic PipeWire module meta-package
> +DESCRIPTION:${PN}-modules = "Pipewire modules meta-package"
>   FILES:${PN}-modules = ""
> -RRECOMMENDS:${PN}-modules += "${PN}-modules-meta"
> +ALLOW_EMPTY:${PN}-modules = "1"
>   
>   CONFFILES:${PN}-modules-rt = "${datadir}/pipewire/client-rt.conf"
>   FILES:${PN}-modules-rt += " \
> 
> 
> 
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#252002): https://lists.openembedded.org/g/openembedded-core/message/252002
> Mute This Topic: https://lists.openembedded.org/mt/122592844/6551054
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [reatmon@ti.com]
> -=-=-=-=-=-=-=-=-=-=-=-
> 

-- 
Ryan Eatmon                reatmon@ti.com
-----------------------------------------
Texas Instruments, Inc.  -  LCPD  -  MGTS

