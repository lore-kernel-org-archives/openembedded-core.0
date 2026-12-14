Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77676.1797261974566133353
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:26:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=ArmdeHk9;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=YcZS3jmL;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk6Xe3114098
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:26:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qQadHb1//+v
	teUFI0ZjqgPSqT+5fBq/4PEdKDUDvQwY=; b=ArmdeHk9Xr9CEhwOhON/tSzqsp6
	/hNnml8b1P00cujkvYEpjMv4xys1Jey62X/enQvUFnQPhXras//OTSn3zwUm5swb
	EjQKTTUE41Ftv6WypSwKFXvDGS2+zYf1SuBBNQMhlZ57twRT4AzB8TfowkSkH4ZC
	Xoo7v2FirXoN//mNqpK5gt7qj2N/H9ghQ0OY55Ijvj3GJMTulG4zrG1BZObTKU1k
	k3FjGQWWVXqfqmPXFRdioqWg8Bw+Izu6VxNFMje7FUICN2f8Dl8fAMxKycVlXlOf
	0uNVxmm/meVrHmo4NcgpOCG5Zn+jI6iGc0c4RmKCsKPu88RevrncVFtXuXQ==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfgkrb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:26:13 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f039529bc2so1636663e0c.3
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261972; x=1797866772; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQadHb1//+vteUFI0ZjqgPSqT+5fBq/4PEdKDUDvQwY=;
        b=YcZS3jmLP13ynnRA2ahlL6NVC6QOYoJK37HRTmN/5zNP2GcOjQuzeFBxFKlboA/B2b
         UDyfXmzYBkVI4v2QNTmoLdSAcmYsBtvdwRDYStJflpHfFK5WE5oPe7CI8VOCMV0fpvmj
         jxBkqQ1d4CKiMT9GB7sVrsCOfLQxCky8UTEC93fzOQI5heKOOE/qOM4WLpfrmBhoHknd
         yD8r/5VeFLDg6tYVICjSWURJki4wNhifo2TmiXUg11Wjf8X+yizPSOB1yhOfeICWZC2j
         22yWzKKF0wdvKEq+CodGlx8M2N01oqQ6XRs2SiUmUrdA7+GjlYTa50X5fMOx9FlEhUJM
         32yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261972; x=1797866772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qQadHb1//+vteUFI0ZjqgPSqT+5fBq/4PEdKDUDvQwY=;
        b=KOHYn/F9RGHpWImA6EpdhmEurAXjDSjjhUZV+ZvyJDYAbY3G6USTDsZOWVUhiNPyuK
         8/6w06X/xWT7Kalg2dEgqRrRQqYH+Itj+vVPdK/3QJAxKgQTtsEeq4o+9HM4SouCFIOC
         INl/4J0Ze3rqfgPwnV8Cy0+9PukdJayFcomUtKcxcM9ahjxWhqXfpqUM19jODuccZ0mD
         BsT5Es2wqPUgXGLaK8ZF2dHq5fWvPMoXiIz+b+0sCjxb7k3Fxm3SB8ox1RFLYHVuy6d5
         is3V5p2vvCmY5Qm8fziczyIJK/eWocYA3zjoCL0cfd9A3iavE49YiBeR1oMLwOskMwe5
         TEQw==
X-Gm-Message-State: AB4q+uEAM5QkeHsJntRHgxiPzethBRAqXaoaZ6FcfDCg3o0cBEhM4JSG
	GAU9jD8Ma/h1aGATmARh/g+EldkNh8+KDKhumuDNwQBm7u8zri5IA+pgdwk7j33pJjHIiLNgtCS
	P+xw3qpNVwsEm2+3enjKT6t3PxUKvSIhlZeZyXE1St+vpQOseUa08HDLFsA/nklUrKu/nV8jGIT
	7L9CmN6QAM5he97gRvB5IH
X-Gm-Gg: AZFdTZcHemE7mrrT9b3Zr1moTGkAAuLjWPDAkMTY5VRP6pP9Mi1OETzkZwYfilqOFif
	+SNePiHaWoSJSOLsLCPv2oQoDKDovae3kPycVPm8/A5cEKAhm9Z6CdAsjNwdNMM37kDYHFS5FaU
	PP/IxfplHA0/PlneFkv33AzqeIDxXTPhgGvh6boScDzsYThpA0UbXpPQM+wnGhv+b658xDqS7qX
	g3OEMcT6wf4FxHM6FmIMqaxmevUwoMGdeSxuWJbrGYHLpkQCXRLc2QHfwVNRw5VFqIVVKNk9jkS
	fNywxoKjS3zAnhfaI/C2mdfFdvHM4yEYaDEO81Io6qJS9dgCLT8+sdqATGi6L+JDVD8pP343PZK
	H8uyA3veKRKqCZjskXi4Yu1QSdPLDeY57xljMyvQGBnlyObsNqGcujfkOM9oomDftD6zhFYK2
X-Received: by 2002:a05:6122:8c8a:b0:5f0:4697:f503 with SMTP id 71dfb90a1353d-5f17eac30bfmr4136105e0c.19.1797261971136;
        Mon, 14 Dec 2026 07:26:11 -0800 (PST)
X-Received: by 2002:a05:6122:8c8a:b0:5f0:4697:f503 with SMTP id 71dfb90a1353d-5f17eac30bfmr4135991e0c.19.1797261969192;
        Mon, 14 Dec 2026 07:26:09 -0800 (PST)
Received: from toster.lan ([185.228.162.89])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm10975627f8f.27.2026.12.14.07.26.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:26:08 -0800 (PST)
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Otavio Salvador <otavio@ossystems.com.br>,
        Luciano Dittgen <luciano.dittgen@ossystems.com.br>,
        Richard Purdie <richard.purdie@linuxfoundation.org>,
        Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Subject: [wrynose][PATCH 4/5] yocto-check-layer: Skip initial signatures unless test_signatures runs
Date: Mon, 14 Dec 2026 15:25:59 +0000
Message-ID: <20261214152600.2536-4-jose.quaresma@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214152600.2536-1-jose.quaresma@oss.qualcomm.com>
References: <20261214152600.2536-1-jose.quaresma@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: TDYsK33jhCteZOjLLrOZRZyWUhaqLnm3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfX3v3GxBIuDtAu
 kiBaB9DMVYYrtUqYWnaCjXI1DyyrXiE0rDYGo8r7QRqzYjqpHn6jiYaWPV532B32QFuVQQjMuS2
 e2td8lrz8yxqePibV4A7fGzN8rHK5RcHph7KKLUOd6kFSApdWKK0FZcGgnU0JBz+Lmn1FjWn29L
 oK67I7MVaCKhk5tnLuCKorMqxNkTmtEHq4XNvSfksAuHzNpekyo4pEkEGoSi1YsPkrIbOuIMRJu
 psM41l/SkIged+9oGiJs8W2+6JfFYsxHqwvpq0ApQBl0K2Pc9e9Atf1FUo9JH1RDWXMe5IkdGPs
 kfcEotKY48dbxL+fsJ0t1ButybM0ME32RUFBU7E1ZzedLWOEQKBdXguPLx6bB7kArHYHFxso3NL
 brrzPeJJ9g8a3PFrxANHE7HdlpKsu6UmRKCgRnl13LGvku/85ugX0uYL6megAA1wEtpH4UuWtoM
 tjt3mesHGRI+V/1+X0w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfX+HLEKMnwOzZi
 RMNPq6MQ7skfjpzw3Ll01zfCIgTV1U4xF4RWtWVW9w0swGpSJZglcDPD6bD0pDRMZlFi1jihpGd
 KEMgl6SgAkst92gtSzlmkbEbK7GDoXo=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b200a95 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=lcQ8hDyUdvDxvO85RFQ6JQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=alK4_DS-AAAA:8
 a=ag1SF4gXAAAA:8 a=EUspDBNiAAAA:8 a=2V6DY6BgAAAA:8 a=T52UmR4tAmSjifIU3wUA:9
 a=XD7yVLdPMpWraOa8Un9W:22 a=rOCknGvZllDBBwZ8Yz5I:22 a=Yupwre4RP9_Eg_Bd0iYG:22
 a=ldqKKs2zR4t-S6fqr-1n:22
X-Proofpoint-ORIG-GUID: TDYsK33jhCteZOjLLrOZRZyWUhaqLnm3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140061
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:26:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252844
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

