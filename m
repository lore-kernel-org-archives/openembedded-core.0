Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18474.1796656352145413410
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 07:12:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=hivjOT7n;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=fgpvX9pY;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ2Yg2876423
	for <openembedded-core@lists.openembedded.org>; Mon, 7 Dec 2026 15:12:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=t4MnyV/+aKV
	JAZHWuV/WpArtbfRp4Qy0TvmVpnCrqWM=; b=hivjOT7n+M6nMiM+9N8qAdBvJFs
	7XKjpmfs0pBbwBK8n2/Gqj8hdded8AtZIHhr3KVyVmy6tgPQKcWvnbNqRrTFYaSa
	zy7fa2aRAo4bWpa7/A0jmelxkknhPcrJ2CA4OIiQnq6QDfrh6Lbv/DLoZbzecn3C
	ZIlm3Gvi2eDYTgYjWJRHhGrcbpCOK6SNiJXYGPR8VqUU6tS2WuJYp/NOYpa1pMSh
	UtO0F9PfNRMpZTG9hRslQf2mlBPx8d3PNpvGx5881vuZeZT9QstRX4tFDO7E7wyT
	7C75KH96d6wqJVUWNb17zYzI7qEXfY69IhfJThOPIsjlHrUujrjt0fKRh9w==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau9b8k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 15:12:31 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0e774882so2283218241.3
        for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 07:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796656350; x=1797261150; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t4MnyV/+aKVJAZHWuV/WpArtbfRp4Qy0TvmVpnCrqWM=;
        b=fgpvX9pYhGUZOMjsiZRGInSfywIXLBXoVicFj3yMBqpZ4qAaEN8WzWjEeWlLKSVKrE
         icIrIFV6zNwvp2Hkd30aVD9T2ymVdmpp8fMTqDqPKnDfDCPV16H0mos2nSJOnRX3+dY7
         xtnWRVzyXsnLfmCp1dlsd5CZ6xn6VFNMz9VmeUcJ2zkGsJEHbqHKgduQ8lA9hDuMZkiy
         798SEoUP7D8U+tpKIccECUWsChMuANh3n5USI7CcT0SmD2OBoyQ+OBdodHBjijrPUIO+
         rWLOJtMv+5YNVuSCceUJCfdjZFD1EvzXK3DQ9Pf7BSxzDpcHQ0k9My6gwwwQvQfgGP/Q
         RCSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656350; x=1797261150;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t4MnyV/+aKVJAZHWuV/WpArtbfRp4Qy0TvmVpnCrqWM=;
        b=HZCzEqp04W5BBYBHv2ryu4LLRPSsCkELs7hk4GfMxKVIEu8PFDHSdhl+Frx6xF0/X3
         qfIbWjdHl7w6l/NljBlzmr3WTawqEpccZPx8opfsMq1FFDHBmJoS+civEqicHK3XZ9zx
         y9wGM7fPLSmD74Qrh/9CLk16s8bkwg3lsX8iFV7wujRxGLP+L5+L8uUGH2/7Wp4ljwbt
         e/19A5KbEuTvPbc/lCQ5MfwD+7ZRGNL6A8ZbXPNbxUPIAm4lGTvAMzucK+Af8dTM4flL
         tJ2LEgUnLar0btE0i9Xy1UfFvrZWPt01CFVADs7dc2Op0lkYkT3U9uiQyrXinsxYe+nj
         CbDQ==
X-Gm-Message-State: AB4q+uGXs7b5+VyRs9u3TY1RUlMCBDeXMoEjdPZJuGrBqCME0z7hKg9v
	JGEgU0BgERvu8zBk2Y4Rts6fKEOvNkfjAgw9T4vaf7mDXMu3z6MOv0kIvLDvji9bFzqTWpZz60V
	r2c0+sU9B8rS78JlF+/X3n5ofe/jfOmOBiyH2yLANsHFQ9x/xRDELfJsCTW5862LrdiTTIEOhSU
	HUbsRex93mqOYq32RbPA==
X-Gm-Gg: AZFdTZezG2yNZP1A4kUZ0uyQ+n4kwCTA1/kZhqARGz8cBGbv3bI20HjWClM5nDcQf0F
	eGjFub/uqmRAm5YbqaC/4Y4gnCH5x4I1e+Ho9/MAha9TP5+yIk9FpPynCH1SZSeihw3AVkkptl7
	IPXn2hKxMewfcVloOcHI9zzEq08ySq6WbES4Y5r8dTRYtibCNiVnxy8MefUbmYgRJKntbR4cNbo
	zmVntkp/zoucXQYZMARSR03EkFpbDP5xw4Waa5vtKesmznW9HAgupV/suD9W3jKZDY8dFnfbbSw
	2QCyiQMB//51ctqz9BGAZZ56QGvwKjalVARm9ljsEGcedzXxt6+bf1//swje5gew+ukMjzETaLB
	chS1DCU96Yzvo7sBT/obm8NksExWrlu+gyrQFb+vWrB6IT3iAB7Pl2yzETw==
X-Received: by 2002:a05:6102:442b:b0:7bc:1de3:39b0 with SMTP id ada2fe7eead31-7daec870a6cmr8901779137.32.1796656350266;
        Mon, 07 Dec 2026 07:12:30 -0800 (PST)
X-Received: by 2002:a05:6102:442b:b0:7bc:1de3:39b0 with SMTP id ada2fe7eead31-7daec870a6cmr8901758137.32.1796656349822;
        Mon, 07 Dec 2026 07:12:29 -0800 (PST)
Received: from toster ([185.228.163.109])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm25590271f8f.59.2026.12.07.07.12.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:12:29 -0800 (PST)
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Otavio Salvador <otavio@ossystems.com.br>,
        Luciano Dittgen <luciano.dittgen@ossystems.com.br>,
        Richard Purdie <richard.purdie@linuxfoundation.org>,
        Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Subject: [blacksail][PATCH 2/4] yocto-check-layer: Add --run-tests to select the tests to run
Date: Mon,  7 Dec 2026 15:11:56 +0000
Message-ID: <20261207151158.1782-2-jose.quaresma@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207151158.1782-1-jose.quaresma@oss.qualcomm.com>
References: <20261207151158.1782-1-jose.quaresma@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX0mszgtAKHDph
 El/uEg4y8gBj+xVqPJVFJ3qExo9WPU8h/u0gtJs/nS1UEhgvkdLA24nBWPB9zDbVGBbnw06KQp9
 f96WUrf+/ChJgzbK76I8rNrhYykQCgA=
X-Proofpoint-ORIG-GUID: Tnu5FMlpfRVEccL12NHTwRv87cyeedmI
X-Proofpoint-GUID: Tnu5FMlpfRVEccL12NHTwRv87cyeedmI
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16ccdf cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=lO8KYtsoqCWSPU7+mq+7nA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=alK4_DS-AAAA:8
 a=ag1SF4gXAAAA:8 a=EUspDBNiAAAA:8 a=2V6DY6BgAAAA:8 a=sIxgEDDCWNsi49mcXwoA:9
 a=TD8TdBvy0hsOASGTdmB-:22 a=rOCknGvZllDBBwZ8Yz5I:22 a=Yupwre4RP9_Eg_Bd0iYG:22
 a=ldqKKs2zR4t-S6fqr-1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX8mDsTfaC+EQK
 uBEv190DodHIPbQtK3Wcp/UPLcpKFHVFs+jLXZ48gThK6SlF/JrZVAUU61BuDNx4ejwXeePHFxJ
 LPopsTxiS4ejkiTvq1d5RO/TTmSon5WP0gn+kKuYLczlz/bzupgERUj3VHL/CpToJulw6qZjH/v
 SqBZArHn8sxeymerNaXm/ZHO97UFXB8b6wLumnwLe+dnIpTaxwRm5I/lf5pvu2TKRTJCVBIiDhZ
 VdoZuXoIBSZ0cP97qjh0NWLows7v7hRzLlRsC3CGXo1HxgpRu1+06i24u2Dn5Et91tTEw7EZhdv
 v5m2JLIbGgqJLGX3J5ohbJU6yHYcwIyeCU9fie01mI2vN0+T5M3+ueVbx2LJYfgc6DkP63XXIqn
 /7UKQnIdf79M3qMJwQ7u9KT6EnZpbxkbi5PK21SZiwjaBdpvWyYggcfpnP1Nt1LgpNvQPhaD1vs
 PN+P2wmTHzLGRz+Ys5A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070050
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 15:12:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252209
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

