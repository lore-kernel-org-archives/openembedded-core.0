Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7053.1796605490329354440
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 17:04:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=VaZgmBdh;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=C3BC611u;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B706ddl1441416
	for <openembedded-core@lists.openembedded.org>; Mon, 7 Dec 2026 01:04:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=qjx1Auetn71b7SGrXC79AzcDY8eA5aUJrLA
	nktSmP9A=; b=VaZgmBdhtZAuppM/W5U+7HKICOwKJqyM0uLfSokOC7FQXxQfPGZ
	umRnXh3Xaqn2dQlGxfP/sIBoDZq5ExQhofH/e0lswQkH568YabOmXdfvb7YyPfDA
	M9A3zae/GzMoxsuRo7QR5FdIKBUGfs9S50hZeB6NjRXAKtpsRhaef/M+8SEO9RK1
	I4ScBC3lrTBoqbSvLUVTNm9beNceltYV2EyB8WLBdXDAyyVVVLS9u6UJcIdl8olv
	QHbk9R1lLAGaVUubnNoNtlKgeiTBbKcua2lv8EiZmQizdLCU8GX5lTzhM+7qp6Fm
	8HKOgHnfpJr3i1QnLEdqqCHVyfg4HMH7piQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs4xa3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 01:04:49 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0291cc0f2so39931345ad.2
        for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 17:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796605489; x=1797210289; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qjx1Auetn71b7SGrXC79AzcDY8eA5aUJrLAnktSmP9A=;
        b=C3BC611uF4jdBEcu+msfC2g2loQLXg2PjdJUqDCBLN6M0ox1JBY6VGMhB6QxPHZdEK
         2KxfB76rj7GS99XAO4O/dcSQORuKMCCU9mSwm4fI/6D8MwYmCwJYmKyOq+dTF52JTLYq
         9CQtvk6fBPHHcIQYry+kmyWHsBgtKT6UZbJvP4hE/5BUpVAzY29i38PdqlT++osaSnzN
         hXuboNpJojAYxxLIZUJwWyumwKGOO+kmPbVzRg3k067aTRRIdBjx2K5/jc+Qz9zWQ4j1
         pmOGYIO248HC3TPjCSJ6VV/GDg77jUMeSQx+MeKtTqtwQc8cgDlKSDC54Zavo9GtZRBL
         dRhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605489; x=1797210289;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qjx1Auetn71b7SGrXC79AzcDY8eA5aUJrLAnktSmP9A=;
        b=frRlgHH6QwBF6ntcNxLkA0k9lnPu8BJKKYDTjBWSHxKD4v5liy7VKmFb7IfZU0Qp0M
         xv180uWUAHXu5iGM0SBGiN0ib9NLCywKOM6ubNbfdwj65ursxHxqfBRZw3f3C6W4M5G9
         w49Z2vpg0f9TbPMZV0tQH2pWq11zbW20r4AZU73ybObd3IIZzlnUw/AmUZKw4FOE8nuj
         Ox87cQsd9wq3SpKYBuXdzGv3CvMdxx7ucUUEqzNCyueixZ55fettFj5+s0ebahB9RSiv
         PCI8U3GYbrxVG+FQe2aqHDqsBE2NiM1vc3x7WzhcrmYrh3DnxtKJoVZ7C/EH2vzzOwjx
         W4iA==
X-Gm-Message-State: AB4q+uFET0Ck3dT5V/lmxm7K09dyKhXlt89mRIAMSglSW4ypvOl4331y
	XwWBK8YCZwFibvsXl9rU+B1N3Rmqh+lmjSOOIkh1+fSfux6t0A7i7jShW+EyrtIxazvrnJ2HICI
	azwQlYtLo/Gvkje6cQjD53zw9HyJiiUfuYzV7fMq5jFnMDzYG+zuuhUmwRwIp4cwZoiWuH9xhJm
	8gNzH/sBB3ewC9OukUzA==
X-Gm-Gg: AZFdTZfX2qeJu80WeIWDx7BqxUsuiR95tq2l6M0dag0HPXX60Y1JuDeKHInjpPVBgXY
	pZJWUfouam3UJs5pCbl1TJuOGazeRIRrCDeM0ZKZ7nwDe+aT3v3xeUMKAv0ltpzfmqp/7Eaxz6H
	VLGRZIEwB6neaSV0044QTwnID+8SNmdZl42JUzH8LGz3L7tEVfhG5VgcsXcVvx0cmS4jsHVIlUg
	ybmg7+aAxhu/eB09D+YFYxV/O/YvShBmfNkY6y/O5QHXx7lkIc1Yja0YwiNSfNA03kyZvndPsh9
	W3FEftFoINVOYZIFumDc1GJdtDM/jsbhHbNxOxtLT62aW3HgucCUbm5ZWhye9UfDSKOGOs2BN+K
	DPNTptKLrDs6HU/0K2jzWF0C25hiMoF3zlcAdOAC6YAGeW53q2Q8ZyF4jvdCfjbzS5pBuCmDSPy
	pNKyLaAIi0Qdw/OZGZCufxpWmob9d8Xk0kXNNs++2Puj/j3nScND0Fkt2LDjO1mh/o4Mj7gF8oT
	IEwuDL6rmkzXwQ=
X-Received: by 2002:a17:903:32d0:b0:2ed:379:1596 with SMTP id d9443c01a7336-2f1ba131cafmr99021625ad.19.1796605488540;
        Sun, 06 Dec 2026 17:04:48 -0800 (PST)
X-Received: by 2002:a17:903:32d0:b0:2ed:379:1596 with SMTP id d9443c01a7336-2f1ba131cafmr99021275ad.19.1796605487882;
        Sun, 06 Dec 2026 17:04:47 -0800 (PST)
Received: from ip-172-31-25-255.us-west-2.compute.internal (ec2-35-83-207-173.us-west-2.compute.amazonaws.com. [35.83.207.173])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b796469dsm40498785ad.66.2026.12.06.17.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:04:47 -0800 (PST)
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>, Ross Burton <ross.burton@arm.com>
Subject: [PATCH] pipewire: add libdrm to the vulkan PACKAGECONFIG dependencies
Date: Mon,  7 Dec 2026 01:04:27 +0000
Message-ID: <20261207010427.1173194-1-ricardo.salveti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwMCBTYWx0ZWRfX8OZp9wWdl4EY
 vHtPLkZFAT2KNFrdK7mm1t9tz5VXN4ojsPmhabH10HC5HX8jVDPQZhrS1ct0vo8Yxu5VhZHlNA7
 2y/ieX1v8R0IqrpEzfavMqYrGYnNkIeVGu346KdFGOqlcOwnKUCoXiyoSJcadHiHm2qHZ3B2k71
 YUIdYMGDw/pncNrc0kCTeQS68IKS3sH9Pp+Z1ndh8eiJ/bq0al8jj17W4MMPyWWXRnVmZYwF5zG
 q0NjIBh8tL3t5qQ+kfF/q1o30tm4nmXphbF7uSFMhKIDwNdEMhVNpOMFy6+WxgeVVhULk1IoQQw
 75foPTf3OynUklz18nS6v/KRkg9PKcBZQgCFO6NNde+3nNDOWnq3rRjDweNjFhBm5D1uGwvUrmL
 czSAuREX2Sws8Q822aC9OZ438bWt1bavfLbG8LFx1Ohgcv84cJyi9WFYt3eMfZfHcCKwI+bDe/r
 O21l9dDIN8mRXSOvCQA==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b160631 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=P2/bgbqRawb6I1+7fxbs5g==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=1K1G5jlFfzsKbPfHCx8A:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwMCBTYWx0ZWRfX/KBg68efLkDX
 R8lz/eDp1NfYBaTAnea+B/Ns97+HzsetYsiUQxHxZEe9lUZQ3kM0RZWleO8+a1hFb6wMLferSdZ
 UEbyeDcYYe6dd/CBLLIZlR/Kbm9QpZg=
X-Proofpoint-ORIG-GUID: ppSxRBu6Yh6HoNrPEv-VnII6lt7g5EET
X-Proofpoint-GUID: ppSxRBu6Yh6HoNrPEv-VnII6lt7g5EET
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070000
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 01:04:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252159
Content-Type: text/plain; charset="utf-8"

The vulkan SPA plugin requires libdrm, but the vulkan PACKAGECONFIG
does not depend on it. Builds with opengl in DISTRO_FEATURES get libdrm
into the sysroot through other dependencies; with vulkan and without
opengl, do_configure fails:

  spa/plugins/vulkan/meson.build:14:6: ERROR: Dependency "libdrm" not found (tried pkg-config)

Add libdrm to the vulkan dependencies.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
---
 meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb b/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
index 5fe4f3cb90..186b846c45 100644
--- a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
+++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
@@ -149,7 +149,7 @@ PACKAGECONFIG[systemd-user-service] = "-Dsystemd-user-service=enabled,-Dsystemd-
 PACKAGECONFIG[udev] = "-Dudev=enabled,-Dudev=disabled,udev"
 PACKAGECONFIG[v4l2] = "-Dv4l2=enabled,-Dv4l2=disabled,udev"
 PACKAGECONFIG[volume] = "-Dvolume=enabled,-Dvolume=disabled"
-PACKAGECONFIG[vulkan] = "-Dvulkan=enabled,-Dvulkan=disabled,vulkan-headers vulkan-loader"
+PACKAGECONFIG[vulkan] = "-Dvulkan=enabled,-Dvulkan=disabled,vulkan-headers vulkan-loader libdrm"
 PACKAGECONFIG[webrtc-echo-cancelling] = "-Decho-cancel-webrtc=enabled,-Decho-cancel-webrtc=disabled,webrtc-audio-processing-2"
 PACKAGECONFIG[wireplumber] = ",,,wireplumber,,media-session"
 
-- 
2.43.0

