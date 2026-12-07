Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18335.1796656350916294352
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 07:12:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=MH/fZhW4;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=hq6TueyR;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AjLYT3090456
	for <openembedded-core@lists.openembedded.org>; Mon, 7 Dec 2026 15:12:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=JIBP6xSJyru9yLEYE5zEQbw4y2B1KzVJw/c
	2+9KbRT8=; b=MH/fZhW4L7PvMhMBt4L4YUSKCcET5H8rZZhkvDYPq/YPTaeGecm
	WTUO3RL3Fd56fjztwx5ZvMTjWr868bXZcfVZz5YAlu1m/99tItGCzgamNGl1UEIJ
	6sB44Ppqk6WwtqaoRF/iebrPiGyq3IY3XB2mQmekxckqxOxE9mVc8W5fPEnUvVOR
	9f8E5ffYwUed25q1Zqp/Vm0XBXnEb4RHLFEN1lafscFYAQG0Kcyo/M1jOEW4vDR8
	8Ms85K0ZKiL+NO4W1RfYQm2sCngd5ucBgp+7dUz08O5t0UCmUSQ8rVCh6z4urX7z
	rr5q/shyLNx3RMa5egJo0LSlaElffLk+4Ag==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayh324-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 15:12:29 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a0f249286fso73689241.1
        for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 07:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796656349; x=1797261149; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JIBP6xSJyru9yLEYE5zEQbw4y2B1KzVJw/c2+9KbRT8=;
        b=hq6TueyRDlvJCQSOiTRa6p5kqpaq5iz32L7FyweaaoL3cZitWe5iVGYXox83Sp9vDd
         lM8TiJxmgY4ZhSDBVKUlegefLGt976H1zj01gtT3YMXwAFyy+7Xa26v2ecVe6oF55Gme
         kGbmPYKv4mK8Kkxu7VexBOSQ2UkSQG0yULrAtq0sVNFrR0dX+tvDn6hK3SFbcQJVvatH
         NAT4j87HOk0T9vMm4S8m2tqASV3sutesDUWWiGhw/DYZh/Sqv/pbCHv3n4Muv2h06/4R
         yfX6QdE3keAwRRyv0VokVxadEV9I6IfSvgKOYIQs2XEEs/0TNncWPQgjsWtxphpDkRSA
         PmBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656349; x=1797261149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIBP6xSJyru9yLEYE5zEQbw4y2B1KzVJw/c2+9KbRT8=;
        b=CgzpwE/99hYqFjV+uKqViy2GJPA7qalxBOrmEA1H7pA8SfGmZPCmemSSdXVB9nrnxF
         6dc+q9RbAk/W3kSYB5gTUXdkEmwVJxdHLYJqz1KMCaKqbZR6XOaYghoKs+1So75Q60yH
         lLZx+PBXXSXPYo1GhWM9OhdNvY92bSqiJXPmY+E3T7BtkDFf+sQlqL9myzh1WjYnv3DV
         1E7WcHdybwJJno/x7QaUY5HsVxAZqcIFdMX7JlzkKotDe9dylBcFreJPBPMP1uDSGikD
         9GJHF8AxZd5MXEgjtPzpVxgXKaoBWbH00aK3yNPouMLq9+LZud3aPwPcXQLEskG1Rz7z
         s/WA==
X-Gm-Message-State: AB4q+uGtv98uMaD2rfwNMPrePDOzPZcD2MvQoKfynHNzP1oJoiM1Bgqd
	nUsWAKXeZNs+/nl2Gb13px0fK1WmbFJmHGrxLrPyVXJlknzNARKI3HIeCIierXeN3pBpG6WtDjh
	6XrrNWyzebFpAWMWHcRyJRoyMQqqI1ibFjMzwx2fQXKlGsYeAKToV88FxoUfVIDA8BGIj/mGCL4
	hfiAsg/+Tyjua40CfrGA==
X-Gm-Gg: AZFdTZdA+IdrniguZrG9hnOl3ntj3hX/v/eOAN7W7V++TsduEmDuaIe3fsEGzBCnyTg
	+F8UJrZRtHHlQsFMLSFgp8KpIniERAoo11r2eIMvyMO6qZ29fqOMY6KDJL/crk+r1yk1motRi3U
	Tv/7/qBiNzbdhU5l5A1V1Gv218a1MaZBTD9AXbfsNVqGsHcKNTVXz7erluH71JjlL2vU3iHOtzC
	ZgB7sHbPOVBnIkxMIlTAx0dZA/vojpNMs8YVrGWwVzBWiVH5jHfHk3TlNCrshcscy2bPKMECNAt
	UlAghm/hiXTt3j6/PohBmDUkFEbhrasxqyE/gg6Twt3P8tXSSFJ6v5CTxvl2gSYgMPZ/KTlUXKQ
	BMLT3PmasGId0cK4JddMQ9al8U0AZP4WpDWa2Q2zBboU=
X-Received: by 2002:a05:6102:26d1:b0:7da:d470:700c with SMTP id ada2fe7eead31-7daec771e16mr9367752137.6.1796656348904;
        Mon, 07 Dec 2026 07:12:28 -0800 (PST)
X-Received: by 2002:a05:6102:26d1:b0:7da:d470:700c with SMTP id ada2fe7eead31-7daec771e16mr9367721137.6.1796656348369;
        Mon, 07 Dec 2026 07:12:28 -0800 (PST)
Received: from toster ([185.228.163.109])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm25590271f8f.59.2026.12.07.07.12.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:12:27 -0800 (PST)
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
        Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
        Richard Purdie <richard.purdie@linuxfoundation.org>,
        Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Subject: [blacksail][PATCH 1/4] yocto-check-layer: don't skip entries when dropping invalid layers
Date: Mon,  7 Dec 2026 15:11:55 +0000
Message-ID: <20261207151158.1782-1-jose.quaresma@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX7hqLUV4LwsIg
 xDNoFmEsxDQ3Ap/NDHNerHBr4tyQzxwL3DzO/VWnUxjlXrv3yGMIZxfzuG+n6PCylSXmehDrwfi
 8jBGx6BnJMetK6Rx4ozjCiXfZxO6qDeF07LFLR/M1X5jojI5RzELU97SoTNRkpfNusxBpXX9hrC
 qDxSfDEb41pIMParhcJSQAwq3kJhQ9iHI61s3nLJe5905W1gUiaRau58hbo63m+rCyx9dqE/zYd
 YKQTqVEg7PnEfa7Ww6AetLYb1V9SNpXsG7lNOwo2S52cFR0pCkxHaE4LkHGWGkmXM9Ir/zjaisn
 wp9v02GARAiDK7TBParlj+8PkMhAUALWwUJgSdCB24ndPpRqzVJxDKda7v4s6kDNRDVxJAzhrns
 R0SmhQ6Onz4cJDyviUaPytrbgeL9ycdCWOtjuuHLN9tHOuDGiSPmw4ij3gR+tn1hTxASQH3Wf02
 5o1thkVkPE9Rv5Phrkw==
X-Proofpoint-GUID: BkO6ZbAIMULsHJRBykG00RE2MCF3uXvN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX9JifcrbtFKxO
 L6D6Dp/hmVUiRE3b8+tmoVtZWwcrWat0T39UPikuWr9GrXnCwEh0urKbLhG58bZOz6zBofOjXOv
 8cGIK4xrQIeO9lnPlBNahqynrIU2VMA=
X-Proofpoint-ORIG-GUID: BkO6ZbAIMULsHJRBykG00RE2MCF3uXvN
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16ccdd cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=lO8KYtsoqCWSPU7+mq+7nA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=pGLkceISAAAA:8
 a=P-IC7800AAAA:8 a=ag1SF4gXAAAA:8 a=EUspDBNiAAAA:8 a=2V6DY6BgAAAA:8
 a=OreDpC4mTmnKIuOQwSkA:9 a=TD8TdBvy0hsOASGTdmB-:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=Yupwre4RP9_Eg_Bd0iYG:22 a=ldqKKs2zR4t-S6fqr-1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070050
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 15:12:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252208
Content-Type: text/plain; charset="utf-8"

From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>

The "Detected layers" loop removes invalid entries from the list it's
iterating over. When two invalid layers are adjacent, removing the
first skips the second, leaving it in the list.

A skipped entry without conf/layer.conf makes the dependency pass fail
with KeyError: 'collections'. A skipped BSP+DISTRO entry isn't
reported. If no other layer is left to test, the script exits 0.

Move the filtering into validate_layers(), which builds a new list
containing only valid layers. Keep validation at its original position
and update dep_layers when it previously shared the same list, without
changing the existing dependency handling.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 6050ce9f129ad20ad395c35380855bafb79c530f)
Signed-off-by: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
---
 scripts/yocto-check-layer | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/scripts/yocto-check-layer b/scripts/yocto-check-layer
index 8c8b4dbcad..ca4ada0f35 100755
--- a/scripts/yocto-check-layer
+++ b/scripts/yocto-check-layer
@@ -48,6 +48,22 @@ def dump_layer_debug(layer):
     if collections:
         logger.debug("%s collections: %s" % (layer["name"], ", ".join(collections)))
 
+def validate_layers(layers):
+    valid_layers = []
+    for layer in layers:
+        if layer['type'] == LayerType.ERROR_BSP_DISTRO:
+            logger.error("%s: Can't be DISTRO and BSP type at the same time."\
+                     " Both conf/distro and conf/machine folders were found."\
+                     % layer['name'])
+        elif layer['type'] == LayerType.ERROR_NO_LAYER_CONF:
+            logger.info("%s: Doesn't have conf/layer.conf file, so ignoring"\
+                     % layer['name'])
+        else:
+            logger.info("%s: %s, %s" % (layer['name'], layer['type'],
+                layer['path']))
+            valid_layers.append(layer)
+    return valid_layers
+
 def main():
     parser = argparse.ArgumentParser(
             description="Yocto Project layer checking tool",
@@ -125,19 +141,10 @@ def main():
         return 1
 
     logger.info("Detected layers:")
-    for layer in layers:
-        if layer['type'] == LayerType.ERROR_BSP_DISTRO:
-            logger.error("%s: Can't be DISTRO and BSP type at the same time."\
-                     " Both conf/distro and conf/machine folders were found."\
-                     % layer['name'])
-            layers.remove(layer)
-        elif layer['type'] == LayerType.ERROR_NO_LAYER_CONF:
-            logger.info("%s: Doesn't have conf/layer.conf file, so ignoring"\
-                     % layer['name'])
-            layers.remove(layer)
-        else:
-            logger.info("%s: %s, %s" % (layer['name'], layer['type'],
-                layer['path']))
+    layers = validate_layers(layers)
+    # Keep dep_layers in sync when it previously shared the layers list.
+    if not args.dependency:
+        dep_layers = layers
     if not layers:
         return 1
 
-- 
2.56.1

