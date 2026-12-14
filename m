Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77662.1797261969838147181
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:26:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=BNB9x4yj;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=I1i2UAZY;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk9Qk367861
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:26:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=t4MnyV/+aKV
	JAZHWuV/WpArtbfRp4Qy0TvmVpnCrqWM=; b=BNB9x4yj6lmSJRGmIr3OSQP+h4i
	uc2GyT+RRem7ehpmPvJmVKp9bEeYmm1sTbO/4oF1QdRBtBMMDd7ZIz1FsI0AWrgF
	652o9paJ8s54rXSakSUthtP07L5Y0UiQboBnLlpn5SiWqxQ1I8pqFF8BLgldcLP0
	/058UlOp9mrCyePOdHg7p6+CzFwqn2yf7YW1wA+7MCpNcHLm+Xq8GnEQEbqCz4FV
	Op4v+ZI3Xj8OWx8mRtjcH9hCPlpRELOwvLYnBJHMGJR3HmJC5UhtRtTLPj8+ZyD4
	LTnFLhyiveNbVRMuuHZz1p7GdYuuGzGcDEfUkA2O1MGH/J60LEcOrC3Lz3Q==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2hftu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:26:09 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc37ee6562so543576137.1
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261968; x=1797866768; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t4MnyV/+aKVJAZHWuV/WpArtbfRp4Qy0TvmVpnCrqWM=;
        b=I1i2UAZYuh4U4n1rB6yrFKrftbwb+17QhHfFMUhYO3B+cHMKNt2bUs2FDJIvQ06Kjx
         E5JPuRs2WAibTDFEiZ8bL5xop5wrNi1aFVj3nOaigScwgSjjNbV+yjSNuruRJaL6xtnx
         UVnxaiMl+1mG1hRr123rx4uxTF7dkcvd5u3tNPxs6zYQqbD/LVZs8199k7yV1GcFtfOO
         uuF6s4g883Phlu2hfe4CkY0tlRCOgEfhSexub+CnCYUm2CyHkYMDErJRYaYiPep1jacs
         dVRanP6p1vykbenxyca3K2NiPEi5xHuA3ZOJBA9ZPjb5tsunjckg5TYKMLUNSLgQUfV1
         cBBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261968; x=1797866768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t4MnyV/+aKVJAZHWuV/WpArtbfRp4Qy0TvmVpnCrqWM=;
        b=WDx1BhBYQkKZpuHCKF+ix7yx33r8y2KjMrJxS0SHfLOrWrivP551xqSA8eaBQxoatC
         9crrgEiRWBKRhWZpNZdiyiUv/FCXyAcClHm43q+6BxVi+Jx2Ls+eaUWuqFO2vmD66pLp
         ySEDo97e6I3AJijje4ubEmOTFIRMKUkbjntFLEnHF6H3DfSgVIiet8B80GB0kNlQo/5k
         G0uYFSU/aeBkgwvEcbpsxTLPwWRnuiZvknlPA6auryN5nBbpQt5b70gH7yVf5icRVjBL
         T1sN5xXpYCj8Dz+KlC7kfRV3vtlAJ+qRjxewBZKBNNgDxKd9hadtkuUTUvY8723qvX/T
         BjSQ==
X-Gm-Message-State: AB4q+uGBmL55UAFMAiyQEREux3/mwT4yZOKzIN31wE900Iwmx8wOKYom
	KwxS244k04FWxxDteZme2dmYQTI4t591ujAhhS+9FoHgQg7HBSKKdqk2U4pj7g2FszV7LRRBuc1
	jg6nwDHeynZ9wmVHrLWHO9u3w4Nvqdu/f4kHYQVu5HBWKR49ai+Y/NmsGkLnxuhJAhgPMyztJZj
	NE58Hnb4oTzSrq3IsC7VSk
X-Gm-Gg: AZFdTZc4fsmWGnUaCXMv2X49ce9pYwJCV1yIlxQHSR1WffFn85BkT8k78iHCtdE2LsA
	w/MhSPP9z0E3ih3XDcbDsPeGWoA5lGF7eQn+XF+VLZDyFMYeqDRmlmt1WRhtRKZUUJG2sThARSJ
	G8b182RsSM4D8doSCiEX67L1aDchKqAHDBTnsDMei9CO29bCu1KMKo/40PwjJdu4S5t5Pc27DlN
	sxrgWsNxcpb9n7KBDhGpbcYPU9LaOvbhEJZ3Gt3gcicVukXMLUL6BEIt5sV/aaFPAbGRAU3OoJf
	P4r0phUHZzRdIceMHdKn7nCdMFT8G4h1jShgXziM/e6HEruilLqCPBL6wGFCBkLSHYaRJ7O2tLG
	Li4OKTl786YqEJCj+VvqluY4eVXf1BkKHCKpOZyIYVh76wWDP7OPfJcTzQ9aiTHLrybH9C5+O
X-Received: by 2002:a05:6102:26c7:b0:7c4:a0e4:1a79 with SMTP id ada2fe7eead31-7db8df41329mr2872803137.19.1797261967947;
        Mon, 14 Dec 2026 07:26:07 -0800 (PST)
X-Received: by 2002:a05:6102:26c7:b0:7c4:a0e4:1a79 with SMTP id ada2fe7eead31-7db8df41329mr2872795137.19.1797261967452;
        Mon, 14 Dec 2026 07:26:07 -0800 (PST)
Received: from toster.lan ([185.228.162.89])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm10975627f8f.27.2026.12.14.07.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:26:06 -0800 (PST)
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Otavio Salvador <otavio@ossystems.com.br>,
        Luciano Dittgen <luciano.dittgen@ossystems.com.br>,
        Richard Purdie <richard.purdie@linuxfoundation.org>,
        Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Subject: [wrynose][PATCH 3/5] yocto-check-layer: Add --run-tests to select the tests to run
Date: Mon, 14 Dec 2026 15:25:58 +0000
Message-ID: <20261214152600.2536-3-jose.quaresma@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214152600.2536-1-jose.quaresma@oss.qualcomm.com>
References: <20261214152600.2536-1-jose.quaresma@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b200a91 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=lcQ8hDyUdvDxvO85RFQ6JQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=alK4_DS-AAAA:8
 a=ag1SF4gXAAAA:8 a=EUspDBNiAAAA:8 a=2V6DY6BgAAAA:8 a=sIxgEDDCWNsi49mcXwoA:9
 a=crWF4MFLhNY0qMRaF8an:22 a=rOCknGvZllDBBwZ8Yz5I:22 a=Yupwre4RP9_Eg_Bd0iYG:22
 a=ldqKKs2zR4t-S6fqr-1n:22
X-Proofpoint-ORIG-GUID: MTX5TqKT0xNDLvWndzZv4J-1cbUTTcEZ
X-Proofpoint-GUID: MTX5TqKT0xNDLvWndzZv4J-1cbUTTcEZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfX/RgAa+QTSlc2
 vMM1/9I2jag19iOppqL0YcythQnl3jFUBZQ1lyiDEJSDcVO2UBHX2tdy0FnZ38iPzvjvR2r2Olu
 JBKTBm/NAiDZxk6hEoaAdnO03Uu+AFhn0FJbDKEfIasbtEU4LtC2shlSfWKaY3QKpBJqZNCpVsI
 G+Nfp2aCVWCKzUk+Djw3Ww0ECWgaYfWA+vJFM/T/sYCh+wLxj/1lTPsR76LoMXBbodQni/v++d7
 s5vth6FzVx9m/LEFRBJUzQV/NnAPKng/m6UkCde8U8DYjMKFOPbAI5AFaZkYOSqMluijptCBdPZ
 PLLv39epZtdLZ2+rpakryZAvJu5Q7cP9q3dmj8xGRqHVCsuB3rQ22Fuk5EcWq2Bu/zTSRrwqLGi
 fI/8PXajT8i6ER5Ux0skeyWwReKlxrSV2kc65wqaRiCIFA50lH6v26V883IBGbN7j0kipqUnESq
 1ywyv4jLDYNuAaMWZwg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfX9q8qCKwNIyVL
 vDN+LfLdi+yxgnxAyDMlN6/mVxIYR0vvEzjvO88hWBcNq470pepNYRzUOEPD8TqJa/GPx9iMJ6t
 Kdf6XRv5VePZ/t0ocaVb/UTgXJhSDH8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1011 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140061
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:26:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252843
Content-Type: text/plain; charset="utf-8"

From: Otavio Salvador <otavio@ossystems.com.br>

The common and distro tests ignore --machines, so a BSP layer checked in
several runs, one per group of machines, repeats them in each. Add
--run-tests, taking <module>[.<class>[.<name>]] as oe-test does, so the
common tests can run once and only the BSP ones in the others. A name
matching no test is an error rather than a run that checked nothing.

Tested on meta-freescale with "--run-tests common distro" and
"--run-tests bsp --machines imx8mm-ddr4-evk imx8mn-ddr4-evk".

Suggested-by: Luciano Dittgen <luciano.dittgen@ossystems.com.br>
AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit a72b58e99fcb3d873cabf0c29f07585fbd2de2e4)
Signed-off-by: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
---
 scripts/yocto-check-layer | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/scripts/yocto-check-layer b/scripts/yocto-check-layer
index ca4ada0f35..4634672162 100755
--- a/scripts/yocto-check-layer
+++ b/scripts/yocto-check-layer
@@ -32,14 +32,14 @@ CASES_PATHS = [os.path.join(os.path.abspath(os.path.dirname(__file__)),
                 'lib', 'checklayer', 'cases')]
 logger = scriptutils.logger_create(PROGNAME, stream=sys.stdout)
 
-def test_layer(td, layer, test_software_layer_signatures):
+def test_layer(td, layer, test_software_layer_signatures, run_tests):
     from checklayer.context import CheckLayerTestContext
     logger.info("Starting to analyze: %s" % layer['name'])
     logger.info('Distro: %s' % td['bbvars']["DISTRO"])
     logger.info("----------------------------------------------------------------------")
 
     tc = CheckLayerTestContext(td=td, logger=logger, layer=layer, test_software_layer_signatures=test_software_layer_signatures)
-    tc.loadTests(CASES_PATHS)
+    tc.loadTests(CASES_PATHS, modules=run_tests, modules_required=run_tests)
     return tc.runTests()
 
 def dump_layer_debug(layer):
@@ -86,6 +86,8 @@ def main():
                        help='check that software layers do not change signatures (on by default)')
     group.add_argument('--without-software-layer-signature-check', action='store_false', dest='test_software_layer_signatures',
                        help='disable signature checking for software layers')
+    parser.add_argument('--run-tests', nargs='+', metavar='TEST', default=[],
+            help='Tests to run, as <module>[.<class>[.<name>]] (default: all)')
     parser.add_argument('-n', '--no-auto', help='Disable auto layer discovery',
             action='store_true')
     parser.add_argument('-d', '--debug', help='Enable debug output',
@@ -235,7 +237,7 @@ def main():
             layers_tested = layers_tested + 1
             continue
 
-        result = test_layer(td, layer, args.test_software_layer_signatures)
+        result = test_layer(td, layer, args.test_software_layer_signatures, args.run_tests)
         results[layer['name']] = result
         results_status[layer['name']] = 'PASS' if results[layer['name']].wasSuccessful() else 'FAIL'
         layers_tested = layers_tested + 1
-- 
2.56.1

