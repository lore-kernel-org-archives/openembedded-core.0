Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.64443.1797906210925683445
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 18:23:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=kLMcJkfv;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=hmXtkPul;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jinwang.li@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0loDF1656032
	for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 02:23:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NzehByjmQtVPLwfpy3euZjB/jOb2AOuGmd5xZZ4EHbA=; b=kLMcJkfvncKUsQfv
	OtFI7AgC8TtlbxQaUqFaH63vOvT/YY8gZCMejVdpvLlDL2VHuXZ7ol4iRH6SxbS2
	0gzU5KqDwsOc/foS0seBbtv0AELcvgEBAjrRPumWG/kyeazf809W1OG44XkvH4on
	bB05pYd1CYcTF54fYY0OueiolgzgqQmJaTzVsvElEgykEzhjUxQc0JdtL2XqmWnK
	O4JeTfziupno8A/sOpBvw1cKzlBA3g5b44FrRUSAEbhMfYsUDDrzFOeUZy2pm6pC
	Xu+EEauk6KdmWcXEvXenIkGKdr7WSd0v7z+2RfdoaHoNi3VsTd9LWjliELYgSD+B
	pOG5rQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6gxqx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 02:23:29 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f71d93650aso4362765ad.0
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 18:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797906208; x=1798511008; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NzehByjmQtVPLwfpy3euZjB/jOb2AOuGmd5xZZ4EHbA=;
        b=hmXtkPul/bLRBgzsB8q/Z8fgqG5Eq5HMdCJ2lnElpJmpiRhwJlxcCLlUzU0p0wBaSS
         o39ssgJAd6vPx6EO1a1Pk0LsA+O1gyM5yVgEsB6mzLD7pBT9O1E6XQbkioCdIFC0QNoU
         0VYbfWW5YwJkuY3isnMXHQvmQ8JsMuzpg/cnUdxcB8Il1fM1RKRnfSjBBq85NRzVkenM
         1PLQ6iNvIITYfv4HvK9adsYJbZPYIagtBuVhc7colMV4IGMW9kyrgtNJyIUWusI7OAFC
         R8E8sldmDS1zD/BtSHQT/df/KkaP3Ho+HwJ2See0i8UnoVD5rwFXLLdpZn17NG7rRyub
         +3xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906208; x=1798511008;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NzehByjmQtVPLwfpy3euZjB/jOb2AOuGmd5xZZ4EHbA=;
        b=xs55id6Ril4hM09JpTViSUVLD/+9qepwIUfRRSmU+xJcrXc2xj2gMgzInN14rISUC2
         OkrTKu8LIKn14yAiViA6v8eH/vyFO/rOD5gmydiOpbhvTCq5dZnyPJp2p2eJLO5cf+Pu
         hOAoUs2O2yUq8edwaFc7sKAN8+BjYoEmz82deffdUwylST+4du+gL8qfjYj3dOQQaJNw
         VsEiuWsz+IY0WNLvfKHyo7i8aQggGH+tbUY1rGRbUXwqC2Mg13FOoaMBxLz7qEhIxVPy
         rHxsK9n7aNST7GdRkVZ1T7dT5MA5NG8DWZM7bJPYThWwxeKgJnm8EQ58lZ2zDIcpe9/L
         U95w==
X-Gm-Message-State: AB4q+uHH4BqvphUzG/E1+omnrU3cAtK52ZyFywV0BtP9gqerKtxohgUW
	/RgcVC0BdlBTbhfklZ7pCG+AGMbJVluYmwE56nIHUu34PNnSrU+yohd904CfE5+zLNaMGx7YUw9
	hNGPI5wDNhCWy8ywAVrny3Kmky0G3YguwaaHFVOzQpJoBBU425qC6DD++JKt0CPggYjPGnbLL1A
	8JtC12gF4+QWacV+M=
X-Gm-Gg: AZFdTZcW5E1IUrYqX/K/+uUG9CO5VjKoDiyyBSuxu2uUjTCS+6NLyHN7zzv0H2fdHH/
	hH438LIH0ckcp4rw8LA6Pb8DKrsoLPoA7VrB7+hAvf+hwwxIRQbTbasF2RAZeLJq5lTYwHA8GPw
	iei16PgAKZg8gIol1itHXxLGjOoFyPWpISnVGMO2VWutoPsWuBtJ++At5uVurmz2JqIlKmKkAtH
	Uii3sMvFPSVX8f3KBEPpdo/XMTMtoMQsBaeIxtm87eoxvCcv9l+K/1rsBaoox91k9X8O5tKXYeW
	GhjoRb5FXk66EZOvVHeJOKvAAeNJFiOSYkxJtVHJDbw5ZmkTzoA2P8V6mR72BTAfUgAjE/DXFyv
	FE92PxWcPrhb6DIlj5Y7lcIR2OIbBCVDtM2o9e7A5dRTQLAr3oNcUVGARmswWvREzXXHoX0gkq8
	iuuHstyB7ZwA==
X-Received: by 2002:a17:902:e891:b0:2e9:9a19:c43 with SMTP id d9443c01a7336-2f77237af49mr4327005ad.15.1797906208311;
        Mon, 21 Dec 2026 18:23:28 -0800 (PST)
X-Received: by 2002:a17:902:e891:b0:2e9:9a19:c43 with SMTP id d9443c01a7336-2f77237af49mr4326705ad.15.1797906207668;
        Mon, 21 Dec 2026 18:23:27 -0800 (PST)
Received: from [10.239.96.184] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0115sm56771585ad.9.2026.12.21.18.23.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 18:23:27 -0800 (PST)
Message-ID: <b2c1a5c3-5c8c-4623-a922-1b49172c78e2@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 10:23:23 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jinwang Li <jinwang.li@oss.qualcomm.com>
Subject: Re: [OE-core][blacksail][PATCH] bluez5: backport obexd
 phonebook-dummy and NewMissedCalls fixes
To: openembedded-core@lists.openembedded.org, yoann.congal@smile.fr,
        bastien.jauny@smile.fr
Cc: cheng.jiang@oss.qualcomm.com, wei.deng@oss.qualcomm.com,
        shuai.zhang@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com
References: <20261215025744.3578898-1-jinwang.li@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261215025744.3578898-1-jinwang.li@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b29df21 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=FaDO7IeCanvttW48EiYA:9
 a=WqOHho76dtmrba6V:21 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwNyBTYWx0ZWRfX/dOqIk2TJlTu
 reA0/A/QFp5D+xoXxQWDIgL4dkzz1vHhyOtEXowPxrZG5FJq9c9Bz7s4dkI5UoJAnahT8VZ3nTe
 isGH3KWTt09XG0lQYW2GF1or7ff7iVw=
X-Proofpoint-ORIG-GUID: StwQ_qp6y5gcTXfh-iw_9P7y2I93yPpe
X-Proofpoint-GUID: StwQ_qp6y5gcTXfh-iw_9P7y2I93yPpe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwNyBTYWx0ZWRfXytwwl65hIo59
 R9dz0BhOGwPuMa5gvgf2WnUSLTxOuGt4ZkJOh3B+zhN3OYAnowUObNf9qEJUFcYMeckF6jgZ2kl
 Do5amVOCeqD/YBWggFZ5RhlTAXeaUCj42nJ+kiSL1jFpYV99HTP2/kY6ovoMDDJj/xReXjDp6Bl
 m/vsIRvNEXeYxTxpn58k1eEWww6E2dcdVAdMQJlLy04ioh72fYt+rVmVF7g9pQ4rg8cAy4i6mr8
 qOBMibPUMgxfhQ4tkT5gDxOwuoUtyy4FAhv5/gp1anqNlCTKjmU/bMvrv6zeTFw9Iw6e2WFyr4b
 oDsUzwg+Lsd2v7zgI0S7OEP6kDvLLhmGPdu5RLkUHEv279m9R90ZESLyl3J4qeC43KBGeI/qVCw
 iz/SEEedOjclvJEw/rjP+ME7v9Fo/fjwKtnanpzGG8iBjiPUsU1L1x6k0b2PE4iJlwEiSyjUzF/
 Tt1ENKXbFnXfAmVY//w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220007
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 02:23:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253545

Hi maintainer,

On 12/15/2026 10:57 AM, Jinwang Li wrote:
> obexd sends the wrong size for the NewMissedCalls field of the
> Bluetooth phone book (PBAP) protocol, and always reports 0 for it in
> the dummy backend. This fails the Bluetooth qualification test (PTS)
> PBAP/PSE/PBD/BV-05-C. The dummy backend also leaks memory on every
> contact it reads.
>
> Backport the fixes:
>
> - obexd/pbap: Fix NewMissedCalls parameter size
> - obexd/pbap: Report NewMissedCalls for mch
> - obexd: Fix FILE* leak in phonebook-dummy
>
> Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>


just following up to see if there are any updates on this.

thanks,

Jinwang

> ---
>   meta/recipes-connectivity/bluez5/bluez5.inc   |   3 +
>   ...exd-Fix-FILE-leak-in-phonebook-dummy.patch |  47 ++++++++
>   ...ap-Fix-NewMissedCalls-parameter-size.patch | 110 ++++++++++++++++++
>   ...d-pbap-Report-NewMissedCalls-for-mch.patch |  74 ++++++++++++
>   4 files changed, 234 insertions(+)
>   create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-Fix-FILE-leak-in-phonebook-dummy.patch
>   create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Fix-NewMissedCalls-parameter-size.patch
>   create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Report-NewMissedCalls-for-mch.patch
>
> diff --git a/meta/recipes-connectivity/bluez5/bluez5.inc b/meta/recipes-connectivity/bluez5/bluez5.inc
> index 22d50bc23f..eff229567c 100644
> --- a/meta/recipes-connectivity/bluez5/bluez5.inc
> +++ b/meta/recipes-connectivity/bluez5/bluez5.inc
> @@ -69,6 +69,9 @@ SRC_URI = "${KERNELORG_MIRROR}/linux/bluetooth/bluez-${PV}.tar.xz \
>              file://0001-adapter-restrict-delta-0-RSSI-to-proximity-filters.patch \
>              file://0001-gobex-Fix-ABORT-response-being-discarded.patch \
>              file://0001-obexd-pbap-Fix-u128_to_string-skipping-data-4.patch \
> +           file://0001-obexd-Fix-FILE-leak-in-phonebook-dummy.patch \
> +           file://0001-obexd-pbap-Fix-NewMissedCalls-parameter-size.patch \
> +           file://0001-obexd-pbap-Report-NewMissedCalls-for-mch.patch \
>              "
>   S = "${UNPACKDIR}/bluez-${PV}"
>   
> diff --git a/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-Fix-FILE-leak-in-phonebook-dummy.patch b/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-Fix-FILE-leak-in-phonebook-dummy.patch
> new file mode 100644
> index 0000000000..82c79416de
> --- /dev/null
> +++ b/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-Fix-FILE-leak-in-phonebook-dummy.patch
> @@ -0,0 +1,47 @@
> +From 5d2e13be192451f1cff18670c6c08ffd74097077 Mon Sep 17 00:00:00 2001
> +From: Jinwang Li <jinwang.li@oss.qualcomm.com>
> +Date: Wed, 30 Sep 2026 15:39:53 +0800
> +Subject: [PATCH] obexd: Fix FILE* leak in phonebook-dummy
> +
> +fdopen(fd, "r") transfers ownership of fd to the FILE stream, but the
> +loop was calling close(fd) directly instead of fclose(fp), leaking the
> +FILE structure and its stdio buffer on every vCard read. Also handle
> +fdopen() failure, which was previously unchecked.
> +
> +Upstream-Status: Backport [https://github.com/bluez/bluez/commit/549f3d50686bbf18f01b949a913ddd10cb6e8b5c]
> +Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
> +---
> + obexd/plugins/phonebook-dummy.c | 10 +++++++++-
> + 1 file changed, 9 insertions(+), 1 deletion(-)
> +
> +diff --git a/obexd/plugins/phonebook-dummy.c b/obexd/plugins/phonebook-dummy.c
> +index 0dce13f66..188429a21 100644
> +--- a/obexd/plugins/phonebook-dummy.c
> ++++ b/obexd/plugins/phonebook-dummy.c
> +@@ -164,6 +164,14 @@ static int foreach_vcard(DIR *dp, vcard_func_t func, uint16_t offset,
> + 		}
> +
> + 		fp = fdopen(fd, "r");
> ++		if (fp == NULL) {
> ++			err = errno;
> ++			error("fdopen(%s): %s(%d)", filename, strerror(err),
> ++									err);
> ++			close(fd);
> ++			continue;
> ++		}
> ++
> + 		v = Parse_MIME_FromFile(fp);
> + 		if (v != NULL) {
> + 			func(filename, v, user_data);
> +@@ -171,7 +179,7 @@ static int foreach_vcard(DIR *dp, vcard_func_t func, uint16_t offset,
> + 			n++;
> + 		}
> +
> +-		close(fd);
> ++		fclose(fp);
> + 	}
> +
> + 	g_slist_free_full(sorted, g_free);
> +--
> +2.34.1
> +
> diff --git a/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Fix-NewMissedCalls-parameter-size.patch b/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Fix-NewMissedCalls-parameter-size.patch
> new file mode 100644
> index 0000000000..7d89c6f72c
> --- /dev/null
> +++ b/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Fix-NewMissedCalls-parameter-size.patch
> @@ -0,0 +1,110 @@
> +From ccc007643284de6b67d1ac0f34fe3556a1f374d8 Mon Sep 17 00:00:00 2001
> +From: Jinwang Li <jinwang.li@oss.qualcomm.com>
> +Date: Tue, 27 Oct 2026 15:10:45 +0800
> +Subject: [PATCH] obexd/pbap: Fix NewMissedCalls parameter size
> +
> +NewMissedCalls is a one-byte apparam, but was encoded with
> +g_obex_apparam_set_uint16(). Use uint8 instead, and update the
> +phonebook callback type to match.
> +
> +Fixes: 398d3e23533a ("obexd: Make use of GObexApparam API")
> +Upstream-Status: Backport [https://github.com/bluez/bluez/commit/f1af76b9868ef8f7f403d572f07fc533b1908eda]
> +Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
> +---
> + obexd/plugins/irmc.c              | 4 ++--
> + obexd/plugins/pbap.c              | 8 ++++----
> + obexd/plugins/phonebook-tracker.c | 2 +-
> + obexd/plugins/phonebook.h         | 2 +-
> + 4 files changed, 8 insertions(+), 8 deletions(-)
> +
> +diff --git a/obexd/plugins/irmc.c b/obexd/plugins/irmc.c
> +index cfd8a45d4..b9888bbed 100644
> +--- a/obexd/plugins/irmc.c
> ++++ b/obexd/plugins/irmc.c
> +@@ -74,7 +74,7 @@ static const char *owner_vcard =
> + 		"END:VCARD\r\n";
> +
> + static void phonebook_size_result(const char *buffer, size_t bufsize,
> +-					int vcards, int missed,
> ++					int vcards, uint8_t missed,
> + 					gboolean lastpart, void *user_data)
> + {
> + 	struct irmc_session *irmc = user_data;
> +@@ -90,7 +90,7 @@ static void phonebook_size_result(const char *buffer, size_t bufsize,
> + }
> +
> + static void query_result(const char *buffer, size_t bufsize, int vcards,
> +-				int missed, gboolean lastpart, void *user_data)
> ++			uint8_t missed, gboolean lastpart, void *user_data)
> + {
> + 	struct irmc_session *irmc = user_data;
> + 	const char *s, *t;
> +diff --git a/obexd/plugins/pbap.c b/obexd/plugins/pbap.c
> +index 9f8684863..3ee54f1fe 100644
> +--- a/obexd/plugins/pbap.c
> ++++ b/obexd/plugins/pbap.c
> +@@ -159,7 +159,7 @@ static void cache_clear(struct cache *cache)
> + }
> +
> + static void phonebook_size_result(const char *buffer, size_t bufsize,
> +-					int vcards, int missed,
> ++					int vcards, uint8_t missed,
> + 					gboolean lastpart, void *user_data)
> + {
> + 	struct pbap_session *pbap = user_data;
> +@@ -186,7 +186,7 @@ static void phonebook_size_result(const char *buffer, size_t bufsize,
> + 		DBG("missed %d", missed);
> + 	}
> +
> +-	pbap->obj->apparam = g_obex_apparam_set_uint16(pbap->obj->apparam,
> ++	pbap->obj->apparam = g_obex_apparam_set_uint8(pbap->obj->apparam,
> + 							NEWMISSEDCALLS_TAG,
> + 							missed);
> +
> +@@ -194,7 +194,7 @@ static void phonebook_size_result(const char *buffer, size_t bufsize,
> + }
> +
> + static void query_result(const char *buffer, size_t bufsize, int vcards,
> +-				int missed, gboolean lastpart, void *user_data)
> ++			uint8_t missed, gboolean lastpart, void *user_data)
> + {
> + 	struct pbap_session *pbap = user_data;
> +
> +@@ -224,7 +224,7 @@ static void query_result(const char *buffer, size_t bufsize, int vcards,
> + 		pbap->obj->firstpacket = TRUE;
> + 	}
> +
> +-	pbap->obj->apparam = g_obex_apparam_set_uint16(pbap->obj->apparam,
> ++	pbap->obj->apparam = g_obex_apparam_set_uint8(pbap->obj->apparam,
> + 							NEWMISSEDCALLS_TAG,
> + 							missed);
> +
> +diff --git a/obexd/plugins/phonebook-tracker.c b/obexd/plugins/phonebook-tracker.c
> +index eb7a84f46..2f7411312 100644
> +--- a/obexd/plugins/phonebook-tracker.c
> ++++ b/obexd/plugins/phonebook-tracker.c
> +@@ -488,7 +488,7 @@ struct phonebook_data {
> + 	GSList *contacts;
> + 	phonebook_cache_ready_cb ready_cb;
> + 	phonebook_entry_cb entry_cb;
> +-	int newmissedcalls;
> ++	uint8_t newmissedcalls;
> + 	GCancellable *query_canc;
> + 	char *req_name;
> + 	int vcard_part_count;
> +diff --git a/obexd/plugins/phonebook.h b/obexd/plugins/phonebook.h
> +index c73ae73b8..f3150e1f6 100644
> +--- a/obexd/plugins/phonebook.h
> ++++ b/obexd/plugins/phonebook.h
> +@@ -61,7 +61,7 @@ struct apparam_field {
> +  * Contacts will be returned in the vcard format.
> +  */
> + typedef void (*phonebook_cb) (const char *buffer, size_t bufsize,
> +-		int vcards, int missed, gboolean lastpart, void *user_data);
> ++		int vcards, uint8_t missed, gboolean lastpart, void *user_data);
> +
> + /*
> +  * Interface between the PBAP core and backends to
> +--
> +2.34.1
> +
> diff --git a/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Report-NewMissedCalls-for-mch.patch b/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Report-NewMissedCalls-for-mch.patch
> new file mode 100644
> index 0000000000..0acee29814
> --- /dev/null
> +++ b/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Report-NewMissedCalls-for-mch.patch
> @@ -0,0 +1,74 @@
> +From 2c5e3db7a44eb4eab697021ad465950cb7f24deb Mon Sep 17 00:00:00 2001
> +From: Jinwang Li <jinwang.li@oss.qualcomm.com>
> +Date: Tue, 27 Oct 2026 15:10:46 +0800
> +Subject: [PATCH] obexd/pbap: Report NewMissedCalls for mch
> +
> +The dummy backend always reports zero NewMissedCalls. Count the
> +vCards in the folder instead, capped at UINT8_MAX.
> +
> +Fixes PTS test PBAP/PSE/PBD/BV-05-C
> +
> +Upstream-Status: Backport [https://github.com/bluez/bluez/commit/d987dbc0f0817fa7927be174920713dfe2aaff13]
> +Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
> +---
> + obexd/plugins/phonebook-dummy.c | 23 ++++++++++++++++++++++-
> + 1 file changed, 22 insertions(+), 1 deletion(-)
> +
> +diff --git a/obexd/plugins/phonebook-dummy.c b/obexd/plugins/phonebook-dummy.c
> +index 188429a21..d04cc98e0 100644
> +--- a/obexd/plugins/phonebook-dummy.c
> ++++ b/obexd/plugins/phonebook-dummy.c
> +@@ -41,6 +41,7 @@ struct dummy_data {
> + 	char *folder;
> + 	int fd;
> + 	guint id;
> ++	uint8_t newmissedcalls;
> + };
> +
> + struct cache_query {
> +@@ -244,7 +245,8 @@ static gboolean read_dir(void *user_data)
> + 	closedir(dp);
> + done:
> + 	/* FIXME: Missing vCards fields filtering */
> +-	dummy->cb(buffer->str, buffer->len, count, 0, TRUE, dummy->user_data);
> ++	dummy->cb(buffer->str, buffer->len, count, dummy->newmissedcalls,
> ++							TRUE, dummy->user_data);
> +
> + 	g_string_free(buffer, TRUE);
> +
> +@@ -360,6 +362,22 @@ static gboolean is_dir(const char *dir)
> + 	return S_ISDIR(st.st_mode);
> + }
> +
> ++static uint8_t count_vcards(const char *folder)
> ++{
> ++	DIR *dp;
> ++	uint16_t count = 0;
> ++
> ++	dp = opendir(folder);
> ++	if (dp == NULL)
> ++		return 0;
> ++
> ++	foreach_vcard(dp, NULL, 0, UINT8_MAX, NULL, &count);
> ++
> ++	closedir(dp);
> ++
> ++	return count;
> ++}
> ++
> + char *phonebook_set_folder(const char *current_folder,
> + 		const char *new_folder, uint8_t flags, int *err)
> + {
> +@@ -490,6 +508,9 @@ void *phonebook_pull(const char *name, const struct apparam_field *params,
> + 	dummy->folder = folder;
> + 	dummy->fd = -1;
> +
> ++	if (g_strcmp0(name, PB_CALLS_MISSED) == 0)
> ++		dummy->newmissedcalls = count_vcards(folder);
> ++
> + 	if (err)
> + 		*err = 0;
> +
> +--
> +2.34.1
> +
