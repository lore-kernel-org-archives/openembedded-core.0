Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21116.1795991835012134595
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 14:37:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=jhAafw5Z;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=WndB+Bbp;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATKLdeB333200
	for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 22:37:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=XPz1cJom09q
	iwwFTi00MI2b8HIg4zl4dG05l9EBZURA=; b=jhAafw5ZAUQzavMUQZkLAvoSFy6
	dl7tdJxFs1CjoNH37O8gAyX5Ywu2oMe6+rgQXral75yZucIPlibhkohng8oseVW5
	V9Ui/BOkrwrdAGR9NI9NSWTsa/vsbGvPp++63vfr3TbHav2BKspxgBpUVThT0/Vh
	GmpFkaL9TpmA3zohKUSNQ7ex1DC1kVFJQI+T5bWj7WU2B9hcLzaW2gjaGCKilBaK
	0FVEyjNJsOLtRrhS95iJpDo1DpEiEZ/7ItC928f8k196kvPRI70uuutrBanoerT6
	WJcJ41xaJprkbyTfb2pGZs3E3NIgh9xHVpslGuoWDesuKug/SkqVDw5/LtQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7p9gkyb5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 22:37:13 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso8332742a91.0
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 14:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795991833; x=1796596633; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XPz1cJom09qiwwFTi00MI2b8HIg4zl4dG05l9EBZURA=;
        b=WndB+BbpG7+zDmtEB8mYb6eArPoE4eA/TEL8KrkV8DkpKk9ISogNdzwegxyFhjMKJ+
         lmRd0fOhbawVYFMhQDlXqm55SAKAxUg3zgjjarTL16/dXC0IDrOKMD2ei0XHgy7qnt3B
         suJEOq6wEsfPzqNhxpE8+aViwjSY0uSx1h3Pm4Kgkk23CzB1FPVRcxkraM1dAOjBxFSR
         eu+NNpnAaoea5PBWz6BfghUkJufg/jZbKuMRjqkSMDjLFNdpeqnW/fnfkix3vzs4zebn
         o/SmvecxPswvVwr95oCq5I4g7gs8jBujZX0d0nX20yhQyWQFcIoLISZUJKD4lUf/fTuQ
         jgdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795991833; x=1796596633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XPz1cJom09qiwwFTi00MI2b8HIg4zl4dG05l9EBZURA=;
        b=YDsW3odJe5u6dZ15JWWgJ2gjjzcrNatPb0zmcVjds5ukiY5mBmOxgRz9w/cv6PWgiX
         8Q6yRY/FfC6Lk0CQMSja/XrkFphHjCQ/cZsav5iwfCr7O6WWnOdKuR4M5+qv2o4DYGQl
         7+oqV8ACHrUL44xLRil22LflQM/a6TPGEWDO7HXMuJao7qW8jaka1yvuXe5qdO+m/Yqr
         TTXZB41/ngRtXh54vDJKMOzzVNPdBO8Ej0FROTVrqKz0h0zJUChrC1Kluos2h3owFWci
         OxBce+KpnBGM7rCZsu2sBqHGQ4mYGdPvFyRPXX2E8Prn2DO7NaPOiOO8hCYjBXXn7YIk
         /X8g==
X-Gm-Message-State: APuU4Z+fty2+pXahrkEN00VaEvE+rePyJ/nc0py3Sw16RCtb8wX1MYop
	3ThhTNMwWgHOyqlljlOqA/lIghU8LL4zC8jTux63fwdQdOT7k7FgLuYTn0TpyEFh1WTYqNkPssV
	WojHL0K6w11HproJjylmNOf+Wn8LhL5RTDUgNlFYYkA0hHLgHxGIyh39phANqnp5wyO6HbSAlJ7
	kv+DujYR4GWeZGQCwWKA==
X-Gm-Gg: AZFdTZfFgcKy4r/SHsQdhwSFQQFVGn4slGevlPDcK9xdcN/9eHrf+cmDM784U9ednIr
	IxbfvHEzUGd4nxNhfg00T31OYS47ZNyz8F0Puo2EEpzv5tvsJ2r3SA4iWGhlT2GWsz7LqUhW12T
	vjf8EZONPlp7f4yrbjKhq1AyUYTMHFN/wd2/GL6DzzEJcsVDzVO1iZkeBqYNG50QYVZJOQBcBhP
	XDPXcO2M9HSUhidkej63CP9cJ5ft2j6N+qfb4qofYfzySybCcpaTCbOy50oDftZsyotp28mYCDh
	8QTzGc1pOQMLzw/75Amj8vFyir5RwC2tGc8me3S2k4sG3c3Sy0JStB3q7BsAIip8bXEMoacXde9
	rL4AS1oRtRNXEGev2FhbmOuHABpf5lCxG1cvqqT+/aBT6bcM7Jk8ROcnCqOnQFXGkP/vLqjyHk3
	FVOBK98hhtWerl42557tt1Vyj67DGkMe1uPIuM7rRjQxF1UvYtsn+3OHivT7z7FkMfg/3nWcKye
	K2bGfgaoo0gYJQ=
X-Received: by 2002:a17:90b:4ec4:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b41c8ff5b6mr29755431a91.35.1795991832647;
        Sun, 29 Nov 2026 14:37:12 -0800 (PST)
X-Received: by 2002:a17:90b:4ec4:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b41c8ff5b6mr29755423a91.35.1795991832103;
        Sun, 29 Nov 2026 14:37:12 -0800 (PST)
Received: from ip-172-31-25-255.us-west-2.compute.internal (ec2-35-83-207-173.us-west-2.compute.amazonaws.com. [35.83.207.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b53479b149sm15458700a91.6.2026.11.29.14.37.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:37:11 -0800 (PST)
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Mikko Rapeli <mikko.rapeli@linaro.org>,
        Viswanath Kraleti <viswanath.kraleti@oss.qualcomm.com>
Subject: [OE-core][PATCH 2/3] systemd-boot-native: install the hwids tables
Date: Sun, 29 Nov 2026 22:37:03 +0000
Message-ID: <20261129223704.2168814-2-ricardo.salveti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129223704.2168814-1-ricardo.salveti@oss.qualcomm.com>
References: <20261129223704.2168814-1-ricardo.salveti@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=BuYIUoX5 c=1 sm=1 tr=0 ts=6b0ca919 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=P2/bgbqRawb6I1+7fxbs5g==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=WfEjExV93QXIdWqpcksA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA5MCBTYWx0ZWRfX8GKLP4V6THhA
 AIkYghbYyy7cg5M75Dn6QL0cx5e/ZdqMRtoXy/j458QCqlyirdJhzpjJ6ntSNkkNMPnG2zE3wJE
 1onQRvGzQC4wuSpynCDjCujEc90nbZY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA5MCBTYWx0ZWRfX/JOxcR8ohyon
 +FAkw2KI6E91pSUygnlmPbNVai5/HeHeWMhldIN3C3pivU6P2ATjI/v+GGmAvX9OUjktNP7UIIq
 FHH5FOhPrX/A20a1its2qdI7TdAhzJyqqZjPzKtU2uPWn7pEZOXRSmWsgH8m/nxEg5D+0Y6C1vT
 abLQsIvhJKpU7wyLQmpywNSCeZLXv0S6jQzJXHplzh87XxYjaVnBTBHVKQqPlawK+CdmQJYLAmq
 6BwxFVjRXCHRsk2Ue+oUvFN4oTZKGDFmxw0s2adsJ3a2/QY+W0XmFGMdE2UuFmd2+0bp9sz4INu
 WxgWIfKp2sMBG7L59ncdOVvp8CmDDxXiccF3sxhYOqGXNugMSZXtLeUZIdljnkXFa/nHfoGNmwF
 nUUi8UiCT9/jCqGtoO8yxCpWSJtw405Z95QIjMTldpwBlaIy1w9he4FXEB8MZTg1c2BiKjxqJph
 Rnrypv8YdPra3gtqbYw==
X-Proofpoint-ORIG-GUID: 3pmQ5L9dQON3xThsUunaFsuebWtFn3jn
X-Proofpoint-GUID: 3pmQ5L9dQON3xThsUunaFsuebWtFn3jn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290090
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 22:37:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251557
Content-Type: text/plain; charset="utf-8"

Since systemd 260, ukify fills the .hwids section from
/usr/lib/systemd/boot/hwids/<efi-arch> when --hwids is not given, where
systemd installs the device tables from src/boot/hwids. The native
recipe only installs ukify, so the only tables ukify can find are the
build host's. Install them in the native sysroot, so that a UKI can use
the ones from the same systemd version as the stub (UKI_HWIDS, next
commit).

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
---
 meta/recipes-core/systemd/systemd-boot-native_262.2.bb | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-core/systemd/systemd-boot-native_262.2.bb b/meta/recipes-core/systemd/systemd-boot-native_262.2.bb
index 05ebe7b63e..fa74f8f3ef 100644
--- a/meta/recipes-core/systemd/systemd-boot-native_262.2.bb
+++ b/meta/recipes-core/systemd/systemd-boot-native_262.2.bb
@@ -8,11 +8,15 @@ deltask do_compile
 
 do_install () {
        install -Dm 0755 ${S}/src/ukify/ukify.py ${D}${bindir}/ukify
+       # hardware ID tables for "ukify --hwids", as installed by systemd
+       install -d ${D}${nonarch_libdir}/systemd/boot
+       cp -R --no-preserve=ownership ${S}/src/boot/hwids ${D}${nonarch_libdir}/systemd/boot/
+       rm -rf ${D}${nonarch_libdir}/systemd/boot/hwids/test
 }
 addtask install after do_patch
 
 PACKAGES = "${PN}"
 
-FILES:${PN} = "${bindir}/ukify"
+FILES:${PN} = "${bindir}/ukify ${nonarch_libdir}/systemd/boot/hwids"
 
 RDEPENDS:${PN} += "python3-pefile-native"
-- 
2.43.0

