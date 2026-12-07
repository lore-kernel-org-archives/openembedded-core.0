Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18336.1796656353619136508
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 07:12:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Wl1IKZg5;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=Ls4vsgp1;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7ARAtj840517
	for <openembedded-core@lists.openembedded.org>; Mon, 7 Dec 2026 15:12:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qQadHb1//+v
	teUFI0ZjqgPSqT+5fBq/4PEdKDUDvQwY=; b=Wl1IKZg5rNcl3KzQ+IDFWRm3qto
	RSy/3yQzjAlESHZIc9gNE7GDGQZHa1+vnACuFX3tx5uwnh6w3qMj4L7Fzg+AxQpA
	lZEVBM03HjdBApYHCtyPIKfma/fcXiEnLpp382cQyDvrH8k0jkbGZVnnglvHIVcc
	fItrUM2Yk9YONm1aQgHt7ukg8LK3p2CXobkiB5UhypAaQeqOgH4dP0Tvv9Hawb6K
	cVYntUeiKQ06RlWL1T2cZn+ljP4S61t7+TgSsfabxV4GXatY1zmLm9DNCNayoQFz
	Rn5GS6lQTrjgv+Qjez9pUWWC7dmoyIobwPOidSXDuKUQcYSifrCvIGsvjHw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9j7gw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 15:12:32 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0ee0db35so2874849241.2
        for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 07:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796656352; x=1797261152; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQadHb1//+vteUFI0ZjqgPSqT+5fBq/4PEdKDUDvQwY=;
        b=Ls4vsgp1IHyTC7LxNAW4TEQy3lW3CucIF2Q2/RA2VlMpMXlzFM2qAs95i8TftxZ2WD
         ZRxSlkrtMRhebugSRgNUnW+KUMZwbMnYcUOpsLyoWy2fGW0UwsKY5XwgFoRlrQXJ9caQ
         ucSDWwNBjkP5JS+/U4RhRit6N4eba1V4O0UsFxyGRe/lniDmLV5yUxiGa4tFkiR70mrq
         Is+DMsFL7VJiUgAzkDAu7zQ9UV0RnQIu9c4VzCjvOkmo+VEUms9uPBKoLVLCIW+wSDM4
         0h3LCIdkTLLc8MqvhkOhwCOqt0QaDGI2/DHg4vLusKsFu9NV8h9y3dbgFg5/SngEBFY7
         167A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656352; x=1797261152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qQadHb1//+vteUFI0ZjqgPSqT+5fBq/4PEdKDUDvQwY=;
        b=sZ3ziyeA9V0w6AeARCo2/odBwP1x5e60y56Jl9I6UTrNu1tdMtqj3vKlabvYYMt7V3
         6xqIEwWlGoWSnQDCYJlAHMSU+o9QLb2L7tqVV354H52bml6Obpc1lUXmr4ddFlwRScWY
         B4uAgqT5YRELg59Gv/WCNj9cWiFx/ya3mPT+qvItP0BSvdk3Ob5oNlvolmwqq6sQ2gr6
         dR9rWzwAvtZZt1dHP6CUKnTSSgwjwOfAFZciV8WmM1ujD7Hoit4M6tLTFl7ZrEtLE5w+
         MQYLOWblxvjzr2uHPux4OUkdfSebBbp2ZrY9E4nPrL0H76L7NQQjgNz9yggLZ+xvnFzx
         tLdg==
X-Gm-Message-State: AB4q+uFGp1Lj2uiKuwYuvbaaJ4UbCsPwdevnAnZthyoQFXNPHWw8mEND
	nt4P2oiZDtsBOQAAvrfBb5ba1G2trsLiP7s3U9+3Sbn5ucfGRUNdSKE74ZGu5fbjxQNKqK0hUjB
	pdr+GLWIeYn18bqVK1kmjzKwisNqce0O4Fj1j0aFAf1ocgqAz+biYNQ8m74CXHrR95ZS+OcywOt
	+dOtMzd8ioOnbTe6DuAw==
X-Gm-Gg: AZFdTZflv8VhXuzViWfA+pkEgAM1410bUTwwy5dL+Z/rbHP6fna4XN4r65GvWPndrsT
	aYlHY0uONf7TxXD56mjkoJyWfdpthoHWoCS7BK+PVv9nVjMekiSB8vcW7Nyn33alOBS3H80dl9O
	Ua97rk5r2JdmBetnpLWp6C3kZLDGwaUnn8XzktToBsyXJYH15bDOYHGtOgejBwN1ju3vS6MUMD5
	xyjoHJT9mdt3hCJSh5Df227fGbNri776AgA+na7TkrR7EgXGNn9QrFne4dNMgru+00KSLQKQecv
	jwsYUzLd3gtMFmsP0cx9YNG2ZiqTNFnUt2SirnPK0rYiN4KLabwUZATMzDJzU0vJQ+aWiaBrY2f
	E6tun3gb59DlGNrxBrJuooY/hekP/zuigPtVA996ElvmnhBlzlZO+fwzJsg==
X-Received: by 2002:a05:6102:3f16:b0:7ce:62a0:6a14 with SMTP id ada2fe7eead31-7daec734d79mr10555054137.9.1796656351742;
        Mon, 07 Dec 2026 07:12:31 -0800 (PST)
X-Received: by 2002:a05:6102:3f16:b0:7ce:62a0:6a14 with SMTP id ada2fe7eead31-7daec734d79mr10555026137.9.1796656351308;
        Mon, 07 Dec 2026 07:12:31 -0800 (PST)
Received: from toster ([185.228.163.109])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm25590271f8f.59.2026.12.07.07.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:12:30 -0800 (PST)
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Otavio Salvador <otavio@ossystems.com.br>,
        Luciano Dittgen <luciano.dittgen@ossystems.com.br>,
        Richard Purdie <richard.purdie@linuxfoundation.org>,
        Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Subject: [blacksail][PATCH 3/4] yocto-check-layer: Skip initial signatures unless test_signatures runs
Date: Mon,  7 Dec 2026 15:11:57 +0000
Message-ID: <20261207151158.1782-3-jose.quaresma@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207151158.1782-1-jose.quaresma@oss.qualcomm.com>
References: <20261207151158.1782-1-jose.quaresma@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfXy2jYTHPXiH91
 4xvaOhyIHUT8WP0Yz5BpWS+rKg0Rdzk4/vZLqdTv5yW50TkWXnZ5a7OWLsTznxvqbroxZlALJs8
 vaUnpJy1aLfGen08CvYpShVeRmCyU830BhoC9SiQ5GjvvSiLew7Y2NW/73gjNz/VJ4OdWpHBG30
 kvvRLiWDrZwx/UHoF2m5B7GKdI50E258DGx9oUhNu5A6pHz+tcHa4ETaT+h9iVVm34NZeZ35ury
 eOBOouTurofro+hv0qU/YilM+6aTwjKWoVtRbVcULIMMc8uC7fHIAYyIL9SLZLBGmtlyCNU8nU2
 WQt01Sjy5OsP3tup21ULm4mt/s7hYsKGZQKLIuU1mauVMne8ooH07rwU7j/bL/1mXB0dHJRRZ/0
 OnP3ex077iQpARHzFTBLdjOS1GAM6hLZixt/TGoPjhnFBNNPdJ7wTMj3IGJCLYtfIvI3m5BjcCi
 l4Mvcq6CAgpDZrWWEfg==
X-Proofpoint-ORIG-GUID: g_gxzOeNE61-kDvO8x5wHuQkGIvWkh2g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfXwt0gVevv+Moz
 y9fbQDqVZJ0inipPfP6Iz+fRMUo/yol1o6/0wWBT2JGv24pd0garAn0IApAoq26nh01n7yW8i/2
 gWwYTglLVt54mmF2sOSLRgNwlSqoQi8=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16cce0 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=lO8KYtsoqCWSPU7+mq+7nA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=alK4_DS-AAAA:8
 a=ag1SF4gXAAAA:8 a=EUspDBNiAAAA:8 a=2V6DY6BgAAAA:8 a=T52UmR4tAmSjifIU3wUA:9
 a=TD8TdBvy0hsOASGTdmB-:22 a=rOCknGvZllDBBwZ8Yz5I:22 a=Yupwre4RP9_Eg_Bd0iYG:22
 a=ldqKKs2zR4t-S6fqr-1n:22
X-Proofpoint-GUID: g_gxzOeNE61-kDvO8x5wHuQkGIvWkh2g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070050
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 15:12:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252210
Content-Type: text/plain; charset="utf-8"

From: Otavio Salvador <otavio@ossystems.com.br>

Only test_signatures compares against the world signatures dumped before
the layer is added, so a run without it, such as "--run-tests bsp", spent
a world parse on a dump it never used. Dump them only when --run-tests
selects common tests, as it does by default.

Tested on meta-freescale with "--run-tests bsp": no initial dump, same
results.

Suggested-by: Luciano Dittgen <luciano.dittgen@ossystems.com.br>
AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 34c0e63b2d14ca1eeb30cf6cd087d5cb5327e19f)
Signed-off-by: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
---
 scripts/yocto-check-layer | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/scripts/yocto-check-layer b/scripts/yocto-check-layer
index 4634672162..4017b3a251 100755
--- a/scripts/yocto-check-layer
+++ b/scripts/yocto-check-layer
@@ -221,7 +221,9 @@ def main():
         logger.info('Getting initial signatures ...')
         td['builddir'] = builddir
         try:
-            td['sigs'], td['tunetasks'] = get_signatures(td['builddir'])
+            # Only test_signatures, a common test, compares against them
+            if not args.run_tests or 'common' in [t.split('.')[0] for t in args.run_tests]:
+                td['sigs'], td['tunetasks'] = get_signatures(td['builddir'])
         except RuntimeError as e:
             logger.info(str(e))
             results[layer['name']] = None
-- 
2.56.1

