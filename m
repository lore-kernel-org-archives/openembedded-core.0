Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77661.1797261968935328409
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:26:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=dfQOQ1oa;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=DaGwcdPl;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjuEe962910
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JIBP6xSJyru
	9yLEYE5zEQbw4y2B1KzVJw/c2+9KbRT8=; b=dfQOQ1oaqZFDJA+e+qopjYjRB/1
	yRLWoUm2Otz6+4nNVd/i6dy0W96QKPJFfMEmf8t7kXAicJg1QeS0a9agVOLeVgNr
	R0RHkHNuipWkZntA8RCN/nJtelJEizdW2UPMUYJaUqJco9hS/fjp6P3nVIpyATmH
	Q2mN48j7Hcpqrosjofnis4PumYBIXvxHGEilAJWDqe46bLFdjzLPTJEDXAHZHPoP
	mvouNP/v53qv/qgODfAAI89gY7u6r+y4DtuOhV7lSiVP/nh8QuHFHGzh+Z2Q8XdW
	Wn4IYny941Qqfi6QxBOve9KzFOlS+szoKBkGkNtSsbw9Z6onywfk0H1RhsA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjvks-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:26:07 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a129f08557so2632071241.0
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261967; x=1797866767; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIBP6xSJyru9yLEYE5zEQbw4y2B1KzVJw/c2+9KbRT8=;
        b=DaGwcdPlDSjh5mmCthPbJIfJZEdcGoR4MMXPkboI+mgVGcvA01VSTSYx1hlcSrtj8c
         GODr5S/XLppdY8R7nkoei8fnYFVAzJfqtDpNW8+nHWMqmvRhz6EZsZbCPQN0lNdu1Zsd
         DNT3whCGQb8AlbBvXsTuWqExtACkAaDWaW4F70P8O9yyw1MT0+Nau7It2dPj7fsj1tsp
         7D7g0yrn+yuv0VvYGznvJpcHFWZEh4eBKKPonliQm5mFsTMxOAhLDON/mZbG1TqGRmyA
         QsKOxDv8saX24piEmmgUWIVEe/tAEc9Mybc3A1B00rcx2a0oSU7miCFuqKtTRk090jtt
         ISJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261967; x=1797866767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JIBP6xSJyru9yLEYE5zEQbw4y2B1KzVJw/c2+9KbRT8=;
        b=t1XAdQBWldbt1Vxvd2hF/H1S43bGGNGs2PPx3c1/oW08u3hI/T9u8yXftar5Xuc7N7
         MlCqsLRJ335CBjsfUBnrpDqaG1niX8vxbiLtl4WCskWvS077DFBg0loduMzSZfrsoVa2
         q/a/g9zGYUrt5jZ0XJ7acEdynGTdn2NUfkfZYpBZz6YJDeXIWfYpYEVm7ah6QzvdpMzJ
         wmcai7vdU+RpSBX/qLubwYZShsFJTLXzByiQLCC47rInUWIBTVMSDXfQzVp6P/zrvxhk
         kgQ5Oqn/0XhvSdiT9voD162AsUtUoMdMwfzDlyYE0TpljuSW99OsPZpXfnK+597DJlLH
         cE4w==
X-Gm-Message-State: AB4q+uF8VYengWRlunQQX4SQ9JMldBX/2pA7dbZD0j+fRZhaiAOPPq10
	v9/RR/Ejh55+0txYL32mQRW68duZT6NxhDOj+PlLOf2fgakTx5YY+8Q53yZINq3lBWVmXywOxUy
	GKMi64hZUAXlmUxiM3LGPz1Ao0/bVTqa30jeBCyjU0jMqYI0RBHmyf9BubYqaZ0+/PIs1S8M9m5
	oYthbWxO9wLRAf7y/mc17f
X-Gm-Gg: AZFdTZfJZgip+oBVFivqQaN3VrG55VRuDL7lla7GJS+OJSkrl67nwvJX2MgPp/McAhU
	F1BfOZti729JDhbXr0xyMHwXxmP4McD2Thj0O5VnPFX8DU84f1yYP5/lfjJMtCjeb+byHweAlWa
	r1Ss0nZq2EQmw7dBKVMrxpL3EpL7s+wt47//u/i0b4t77bZK/U/VKJ44R6UizcxpvZZfIenUu+G
	hFNg1d9nWKdfOobaIh4LDgjiZBUWlE5ATKegnG8PqiBpVfCNIWpmZ9UWPuMn9I2X7Rv3Mox2JXF
	t5Y6lXTcUfWjV00mh/p0SNMroIuDVpbpf1LUWexBfQYw/pM6NsHbTeH2nYgTCq1BLLz/ABXtabC
	ZzFyVe40LR2hv68J8eqzsV9da6YqUxaEXyw+8IX8m3vu35t7+ERqiXebW/tGTX+0MA02Gi1hL
X-Received: by 2002:a05:6102:5129:b0:7db:56a:eb07 with SMTP id ada2fe7eead31-7db88dbbc72mr3337154137.36.1797261966968;
        Mon, 14 Dec 2026 07:26:06 -0800 (PST)
X-Received: by 2002:a05:6102:5129:b0:7db:56a:eb07 with SMTP id ada2fe7eead31-7db88dbbc72mr3337111137.36.1797261966101;
        Mon, 14 Dec 2026 07:26:06 -0800 (PST)
Received: from toster.lan ([185.228.162.89])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm10975627f8f.27.2026.12.14.07.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:26:05 -0800 (PST)
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
        Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
        Richard Purdie <richard.purdie@linuxfoundation.org>,
        Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Subject: [wrynose][PATCH 2/5] yocto-check-layer: don't skip entries when dropping invalid layers
Date: Mon, 14 Dec 2026 15:25:57 +0000
Message-ID: <20261214152600.2536-2-jose.quaresma@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214152600.2536-1-jose.quaresma@oss.qualcomm.com>
References: <20261214152600.2536-1-jose.quaresma@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfX2cULMx4AMnBD
 pEkGaXCs2papmKuJztM3Svu0PmoRi4j+6wUkwCkERECTIemG0EjPUgKE19MsCrFd0i2J981OhZm
 Vb+DLCSmnU5lcjSFamLq9Pnm4v7RtjM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfX1IfSIQDh5Vst
 akBAjVlZ4mQ87avW6PPEzEe44TLVurZOUutafjsT8+/HjeHSo3zZJ2VdE3Xy2GpQe0zpUp6dIDN
 ftW09vDq5HDcNSzHp3y+Ngp6x5+dStGp1J0hlsPNkWy2vP4Zx9abeTcahWL6Hh+5B66dl6EPqy4
 VdEooEnFEIXpalApM30WEibC7Lw764yEeTyTv2aQUVq5oI7+043Q4aD1vFyfbjodML3qX8dxFeT
 yKjUXzlbgjYMwUMjokIt30XLM4MI0m5WRfiaYqNEGZulMeLTHCGj+Hlg5ZRd6vbgVIB0f1uZQEk
 lOB4cdP472mTCahGQQzIG7/msAgC57bzPNCIWs3QWgFkkxFkZpELsg6aZQ9horOWWvzt+/fqWiW
 AIQ89DpLby/gxRYk044DUoYJ/XvtWi4AO0BNk4yawi0ZSZqFuQwZhZBdGcTKAY8l6SpRJ8LPYN5
 Y6FQDuv5d1hu7im/RVw==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b200a8f cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=lcQ8hDyUdvDxvO85RFQ6JQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=pGLkceISAAAA:8
 a=P-IC7800AAAA:8 a=ag1SF4gXAAAA:8 a=EUspDBNiAAAA:8 a=2V6DY6BgAAAA:8
 a=OreDpC4mTmnKIuOQwSkA:9 a=1WsBpfsz9X-RYQiigVTh:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=Yupwre4RP9_Eg_Bd0iYG:22 a=ldqKKs2zR4t-S6fqr-1n:22
X-Proofpoint-ORIG-GUID: pPop7yQecSM6KQThhN3mQj4YuIbACF7e
X-Proofpoint-GUID: pPop7yQecSM6KQThhN3mQj4YuIbACF7e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140061
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:26:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252842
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

