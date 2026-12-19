Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.23326.1797720118173739249
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 14:41:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=iBrbuAWf;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=RR4wEcTO;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJJaZ88132782
	for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 22:41:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=1HbHP/LksXGcNZ+e6NBR4YZ97jYguVNrJpy
	OKzrhM2Q=; b=iBrbuAWffKsPUzWKf2ccykSppMZL2si47rYl69ezlitstjPYeWX
	hlpYf0z9Hm1dnXk64k319Q2fh1/ePeLlm/B0X9NDtK+rs4Q0cp3wbcPEV58Domfu
	lMhrmQlHb/CNmKjOz5VzhrgjnmFYpphdkG3IGAp3VrfdRhooIzLysR08IShrtmF8
	dy3yrzahZRhFuWEi3BDwKhcQtpeeVplO2UfWLdaMkZ0vJCImN9vkUgXj0ytfkHid
	3z2CMrAklfuOrU8EaeIzM/hIOX42UiJ2ZCKhD5HOD3uv4eTJ4We3kv36n0Uq90TH
	160x3m5YxG+ssL7VuRDfVa/hPjWaJgyhAmw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf9ut4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 22:41:57 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1a8390db8so1411811a12.0
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 14:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797720117; x=1798324917; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1HbHP/LksXGcNZ+e6NBR4YZ97jYguVNrJpyOKzrhM2Q=;
        b=RR4wEcTOgeDWnpIyVCT+vziY/SOmqwBIOk8rkjVhpPR1l1Ghqbl8EeiMzrGkrgCyzm
         8BwQl/1+EOuG3H0viLP4kQviJdD7N+/d4ej+20IL/ZD+Xi+dFnd3rkjD92Ia9R7ORzl+
         MlF7n7Q/ktt0t3M39MxnHi6OmG6ZhD36CpG9NnntX1wI8mx1+nVk5c6fsp3mEy9hhUgK
         QFg4AU59//iFZ6WyVy9XejaS8DbFlCJTGegVZgb6h77OuQPzzVxF4JWa2Qr1hkHIaalo
         oRIYy/OCxSGTbYdk4gV95yUOzWDyLsWtiXtp7uD1udIfRiiAcmReQELIUs82d8FswPYI
         YWlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720117; x=1798324917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1HbHP/LksXGcNZ+e6NBR4YZ97jYguVNrJpyOKzrhM2Q=;
        b=yaaMtSHpsrii/TIfZpizMgZGYBMGqW9GgrejwlXB1uJLh+EcAVNg/QZ0qifjo0Ekqo
         rnzokcftGzwf1ecEpwKs4rQmu5crvsji8Nu4petH3370UJxNiPGTREqQAdNLAuNGltF2
         jKpvrGEOHDj+42yjxQ3VT3h/ruNsSZmltJSMGnXmxxXJIMUCAAL7qBXsYHGSJotLoJeG
         NBX49b3ve5TfEb2942wzmN+J8zM4F8JH7sCsIP86+fR0vT/JssaROPfe2gHED30wRk3D
         hf9IWsgZfHBCG0giDjSsSCunhthA6Vpw988qcCWoBREX/UoNhVHWS7WVKAWJYoDxeCDF
         PLcQ==
X-Gm-Message-State: AB4q+uEIl34AgYFpy6n0Nz8O9rSgf2YiWLhSJAKiHyMbcTPzgkrmjzbI
	u2ZDWO1MCw7NyCUc4IXzfOVDDpTNNUjAHSxeJzcA8R5bG90UCuiDYR2graTaHg7IJFLVDSxrELD
	rpc0k3r2D2uEzlRbQlFPsagkuF44Ul+qVn5bFC/WL1Q3PI9ajz9UqGClsPdo6bYYw/b+k2UXTj5
	BYnNtAJ3bIb/kkVW8=
X-Gm-Gg: AZFdTZfBgVwT2DnzGlFbD7iNnPnjQihPXdAH8GNZuzILxVeP2N1hWsyYvZ7aWtSqY+b
	ltTx8X3+Zga4NNUofIlCjL1YsxCILK3c2MjW3BgXzwwr7Ak20A4HLoYZQdPxnnhAo7z8XF1WUHF
	Z+2ue15UxQ2J6x+sMFbi1gBdtQJ006zPB39Hd2gILILET/pE5FFTdwDKADzwxCDws4jb0ASUtiY
	lCDIj/RnyQClbnKpqDgcr+GsV2qMjGueZfdoQXNiykorwRsPkLIT7435jOkJIow6YHMchTzVge4
	NlxcTDUMAN5hJ3wCg4oxRa7PMrx5Eht9bjpC2qnLMVoMlpMFzL5JweT63koR/u1sR0fd/GI05mk
	JVIF4cdCVu27u1F4BRWlcGtGOJ8AaNtKw0ZJwc2tjb/dYwmd7FuwQBqpYFGQIwxlI9Sv9wWmWsH
	wGnDN6h2tyDJjbib2xKutN901hliKGYwd05cq9wMBPRnHwucsYyCd8/M39WJEptjVXWi/FAc1yU
	GOwOO6Tb/tvnZO2atWsM0lhcw==
X-Received: by 2002:a05:6a20:c914:b0:3e2:3392:53f4 with SMTP id adf61e73a8af0-42cb679f0f4mr2129496637.18.1797720116558;
        Sat, 19 Dec 2026 14:41:56 -0800 (PST)
X-Received: by 2002:a05:6a20:c914:b0:3e2:3392:53f4 with SMTP id adf61e73a8af0-42cb679f0f4mr2129484637.18.1797720115903;
        Sat, 19 Dec 2026 14:41:55 -0800 (PST)
Received: from ip-172-31-25-255.us-west-2.compute.internal (ec2-35-83-207-173.us-west-2.compute.amazonaws.com. [35.83.207.173])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a24bsm2186359a12.5.2026.12.19.14.41.55
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:55 -0800 (PST)
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] mesa: skip the 32-bit time QA check when building Rusticl
Date: Sat, 19 Dec 2026 22:41:47 +0000
Message-ID: <20261219224147.27552-1-ricardo.salveti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: gBuf5VraV4o5E2yHW0Bb29VicrhFIkOW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA5MCBTYWx0ZWRfXyINp2TFj79kO
 hb0hlVCVgdPZzup84CimKORjSC60RyswqZnpbs1ylRf1uyBlTPTVT66922gGq7AEKelr1WJDGfM
 iFGAyv261/zYA5HGxt8JA89Ad3scwUA=
X-Proofpoint-GUID: gBuf5VraV4o5E2yHW0Bb29VicrhFIkOW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA5MCBTYWx0ZWRfX8Y6kTgL5d46f
 Vt/PKIl5KUMqtuawmjkuMiJ7bP1ExBo89miNDoexmsGur0AzBmOB5G1CbmMLkaUuBnFUX4H8ams
 ILLghORSnPv6hQ67Jlp3XdKE1wwLjIe6X3+kP7EKLjQqoaupQ8oJAHE4DWkw0L8RIuyK3SAlz8M
 LHNw5HUDETSFzL5og2iiqSw/tkPPExH13kfB2m3WwvMMDYBR8vGQA8U8Gf51jbLW0f+wfwQoLwG
 cL7bin4YF956adD7BWnB9zSdld2iwMFQ7qvsnZngFkJGg3ZjbmVwf+WWewbNRlRqBcvkaO4hoyz
 GIYsMMS/TJbMs+OaJkCPM8kmO6N6a8E8xBWId4TBCK6pR7/vMHrp2QdfW3b3RLfLJA2budGYjt6
 Kzf36dgWxoOxuLJso7syDvG+S317L9Fl/UP9C6cTI1WvpABuAkdybdFRvROZl27VwVVbnBr2AvG
 tGIWLPn6NYZ7JgyFhZg==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b270835 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=P2/bgbqRawb6I1+7fxbs5g==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=IR8FS7K6nYyMWW2Hx-YA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190090
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 22:42:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253409
Content-Type: text/plain; charset="utf-8"

Rusticl, the OpenCL driver the opencl PACKAGECONFIG builds, is written
in Rust, and the Rust libc crate does not use the 64-bit time API on
32-bit glibc targets yet, so do_package_qa warns on 32-bit Arm:

  QA Issue: /usr/lib/libRusticlOpenCL.so.1.0.0 uses 32-bit api
  'clock_gettime' [32bit-time]

cargo_common.bbclass skips the check for that reason, but mesa builds
Rusticl with meson and does not inherit it, so skip the check here when
opencl is enabled. The check only finds these symbols in the -dbg
package, so the skip cannot be limited to Rusticl's package.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
---
 meta/recipes-graphics/mesa/mesa.inc | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta/recipes-graphics/mesa/mesa.inc b/meta/recipes-graphics/mesa/mesa.inc
index ebdfd0470d..e99631acd0 100644
--- a/meta/recipes-graphics/mesa/mesa.inc
+++ b/meta/recipes-graphics/mesa/mesa.inc
@@ -369,6 +369,9 @@ INSANE_SKIP:${MLPREFIX}mesa-megadriver += "dev-so"
 # OpenCL ICDs package also ship correspondig .so files, there is no -dev package
 INSANE_SKIP:libopencl-mesa += "dev-so"
 
+# Rusticl is written in Rust, see cargo_common.bbclass about the 32-bit time API
+INSANE_SKIP:append = "${@bb.utils.contains('PACKAGECONFIG', 'opencl', ' 32bit-time', '', d)}"
+
 # Fix upgrade path from mesa to mesa-megadriver
 RREPLACES:mesa-megadriver = "mesa"
 RCONFLICTS:mesa-megadriver = "mesa"
-- 
2.43.0

