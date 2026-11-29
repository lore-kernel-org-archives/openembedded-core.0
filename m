Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16094.1795971483328280676
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 08:58:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=bo/zSWSx;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=HrdsfLwt;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATANSeJ1050207
	for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 16:58:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=oCo9I3J4d6VzzgHt0FDS/Wp/mNVdiZpC40a
	Myj/3MRQ=; b=bo/zSWSxcn6J1qgJ9Ohv6/36IsAqCdbjvCRiC0jPh2ix4dCmiFq
	Lht1L6Kk1RYXQD1KVKaWiHKqOOmLvMIhk32BG9I445UfE60aVI/WjqsCc/nOTS8Z
	cVmUEICenClGR40MPBUsIJB90UY9BWGgJYft9JhZgl1HObS+5iXnO3xl8RVJi76Q
	yTq13tzIKm8lgHUaLLn2rkxnduEFn69YV1x/cuq0wXftGful2eo9PGHl24Hx5VmL
	tQm8kGVg3WDjb5zL+ghuDVvDNmAq8qhMcEE2zXH4R16awpeG8jPryRUxlJ6WLK+V
	37U+rLzeOJQIoxDMx2YNgbhGeg0blgg68Mg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7pj2uh2y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 16:58:01 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3f3e256e8so8756047a91.2
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 08:58:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795971481; x=1796576281; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oCo9I3J4d6VzzgHt0FDS/Wp/mNVdiZpC40aMyj/3MRQ=;
        b=HrdsfLwtWrRLQoTO8kUx9/EvHq/XaEST2cBkQa+s+NGRi5RRuA9uWL5Ck9OchMmUhE
         AkIhIFzOrhgJd4mxMZZmwEZS3UT5NG6O2svJyfcS12S2anDXDI1TV92OJwzNWkPmyhet
         bLKoMQdE2wARVUUeU06mqh80ltMhTSVcSTtenRXPIzIExfClbE09u5qc3UCwVY8o6SHY
         FAygCsFyA4MZmO1Zvpe2D7wHAxjJECMRyjED/l6cj1MVqe7CChsfFd5P1aunPwn8K67v
         fsOWigah8f1kRBf5nMv5NYNwYJcPhxX0vRO7qLAtC2GOqdxwaQTJ1BtAxCOowEeuEIKR
         IAcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795971481; x=1796576281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oCo9I3J4d6VzzgHt0FDS/Wp/mNVdiZpC40aMyj/3MRQ=;
        b=saKWB+oox2vIXHFBwgLzyCabZgomAuvvxXtFXGz8lev+AFXLGYQKq0CNd8s/eFKhaN
         K2dv1iO3/u5II0x1S2l/XbEuF4s+Di7crRyHQaXT4Rm+CC5dfpmyPfm6dhIVwssNWblW
         j7h4Cw4nhWX3o7hvnjpwQQVkdhxYV75lUJPOL5C2Wd4Xbh2pVgifyeWVCKT77H3lMXQZ
         ZO8QsOB037iaE+h6ZmqehYhbpwITeRVpBxt0FCtXAs7VQ45yKw7C6Sjd+d8XQIF6f1TY
         aEEy3uZ6+dA5zolH2buNCpyYlql0lAmL9U/cP5xNx64keXZjcAZ3ubipC4O02sqQFYZO
         3j4w==
X-Gm-Message-State: APuU4Z/1AI7eI6hZs5JHSIVjv0e8qw23Z61bj+oyZMSnvs/wIGZo5NK7
	gj4fWEnDLs2QqNn/SYntm8GZgMeKlcGo3dIp7Y9y0/5Ayj/y9JqwCFrZSLB1ATDPE1LryPhLUcN
	9cdWs9TMj0f5ck5bVCFByXlSA8swAHb0QCS/jWwJcDHhgqteTXPPJJwhNprmQh5GdgxQn9csiwp
	4U8AUEMkTR4wajRU4=
X-Gm-Gg: AZFdTZcl1GyMHCsqrxUX2HQfxtg4xamS4cH/xnB2oe7vsaXhbq/QwGkVbnirsahH+4i
	cM2G0H0rHjVpP7nK1HQ19ni5ImOL4RWSezsp9JSGUuhbIkSCXofwdTAGiL8y/Lva4QZojngINtI
	3EQlqSM3GE9CB5mkCzrM5qtPeI1IaooycoL6/VlqPwdI52GfyTCjiFkh9KviTSXPIKPjKJE8LAB
	ziAjt503WXh6PojrITYLtQ8odH0Ag4TApR1NhEs0Xt9k86wdRLKttIdtNKTj2wVPxqEMljKT6YQ
	Am4O/ONpn2jlwsBGruuCda/XL9MWvQOCZmgJCedoB1j6itvSE8k24igUYAZXLFGFZ0cdgYWazMU
	wkAG+dYBoBLmooz4U5XQUd8HWQdKc2HB2FnxSDuBJQcutXOs5TLEytHL06wNvJyAJVUR6el5Qfz
	j4ScD8h0nEbgR0A7q+gvDcV+9jUlG9UYloFovuiCyc0/tkBLRO1SZn3sG+36HdXPNCssGPq+l98
	MW/hfu01uVksXtS
X-Received: by 2002:a17:90b:35c3:b0:3b0:9782:8721 with SMTP id 98e67ed59e1d1-3b41c946374mr27630857a91.36.1795971480422;
        Sun, 29 Nov 2026 08:58:00 -0800 (PST)
X-Received: by 2002:a17:90b:35c3:b0:3b0:9782:8721 with SMTP id 98e67ed59e1d1-3b41c946374mr27630825a91.36.1795971479561;
        Sun, 29 Nov 2026 08:57:59 -0800 (PST)
Received: from ip-172-31-25-255.us-west-2.compute.internal (ec2-35-83-207-173.us-west-2.compute.amazonaws.com. [35.83.207.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b2c4sm48196413a91.4.2026.11.29.08.57.59
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:57:59 -0800 (PST)
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] uki.bbclass: allow overriding the embedded os-release
Date: Sun, 29 Nov 2026 16:57:51 +0000
Message-ID: <20261129165751.1606210-1-ricardo.salveti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: xH89BcviORvx3YDbTYDsdNvh764jTsGB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA2NyBTYWx0ZWRfX7HP7KihMHitT
 /J1uIy1XFQA3SuxYvda+urXzM6Oy5D2kA2dZIJrQf7e10VFiJn5fQ6CXdj/57/8l4xp3wN5/5oy
 /apdPI4P+MDef7T+s1arBwi+d8y0WSnt5ZtCupF99lRBRzb+ZIwLC/8KkSpLOy0aP8B0Wr1BkJO
 wXRiLyTejPHen8Lix0tzHpMEZutA8GcLe7A6nWC0HBzv4kbRQikG6+t/AnTWBuONK1CR6Fvo3fV
 cK1XQyZ5qyR0CcKx2iUW8fTxmzDiOAf4fLHM5XWNcBm1pM1gVs29o4KMVD21f+ny4sRX/Ieq7F9
 rTgtMUzeRJzwtFD0jJBEdB1zCDoaG20dCGDlgvv7M/bgh7HqfMEdemL7IfjTOnOy8qahEwqqz6I
 WiFlvJSLehSrPF9v4ConcvCqS3iTu/9Qup40s0HQHeExbaMlW4TPBRL6VP3LofwwlE5yhGr9HWC
 rC+9uB8CJHYWeT/lRiA==
X-Proofpoint-GUID: xH89BcviORvx3YDbTYDsdNvh764jTsGB
X-Authority-Analysis: v=2.4 cv=VI5IDNPX c=1 sm=1 tr=0 ts=6b0c5999 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=P2/bgbqRawb6I1+7fxbs5g==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=DxITHynxKi9H3DzlY-EA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA2NyBTYWx0ZWRfXzY8mkqVssVtR
 ScpcmL+ISwEPmpIqDADl5wtHz/FmNG2PiLlM9NrESG5ibcp064MPT2F+OvTN6x5xz5TmtdHyvx4
 q674C3fasFgoDo5SZKVbbKYWwLWtA2k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 phishscore=0 bulkscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290067
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 16:58:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251532
Content-Type: text/plain; charset="utf-8"

systemd-boot orders type #2 entries by the version fields of the
os-release in their .osrel section before their file names. A layer
that names the UKIs to set the boot order therefore needs an os-release
without those fields in the UKI, while the rootfs keeps the full one.
UKI_CONFIG_FILE cannot provide it, as the class always passes
--os-release and ukify prefers the command line over its configuration
file. Add UKI_OS_RELEASE, defaulting to the os-release from the recipe
sysroot.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
---
 meta/classes-recipe/uki.bbclass | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/meta/classes-recipe/uki.bbclass b/meta/classes-recipe/uki.bbclass
index bcccf824c7..faad496f1b 100644
--- a/meta/classes-recipe/uki.bbclass
+++ b/meta/classes-recipe/uki.bbclass
@@ -80,6 +80,7 @@ UKI_CONFIG_FILE ?= "${UNPACKDIR}/uki.conf"
 UKI_FILENAME ?= "uki.efi"
 UKI_KERNEL_FILENAME ?= "${KERNEL_IMAGETYPE}"
 UKI_CMDLINE ?= "rootwait root=LABEL=root"
+UKI_OS_RELEASE ?= "${RECIPE_SYSROOT}${prefix}/lib/os-release"
 KERNEL_DEVICETREE ??= ""
 UKI_DEVICETREE ?= "${KERNEL_DEVICETREE}"
 # secure boot keys and cert, needs sbsign-tools-native (meta-secure-core)
@@ -171,8 +172,10 @@ python do_uki() {
         (d.getVar("RECIPE_SYSROOT_NATIVE"), d.getVar("prefix"))
 
     # version
-    ukify_cmd += " --os-release=@%s%s/lib/os-release" % \
-        (d.getVar("RECIPE_SYSROOT"), d.getVar("prefix"))
+    os_release = d.getVar('UKI_OS_RELEASE')
+    if not os_release or not os.path.exists(os_release):
+        bb.fatal("ERROR: cannot find os-release %s" % (os_release))
+    ukify_cmd += " --os-release=@%s" % (os_release)
 
     # TODO: tpm2 measure for secure boot, depends on systemd-native and TPM tooling
     # needed in systemd > 254 to fulfill ConditionSecurity=measured-uki
-- 
2.43.0

