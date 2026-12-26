Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.43807.1798300293848735970
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 07:51:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Jim7U8Nr;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38d03109f4cso3024488eec.0
        for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 07:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798300293; x=1798905093; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5nYvhqJndmWVecmIcU1dzFea5z03WGgZRzwulADYTjo=;
        b=Jim7U8NrV69DTla9nwfXyRTcnr5utAD6Kgc0g3tzD3fYkbh1FLQCzJO/7koAD2091F
         fcbbw/Kzbe2Vo/xWg+5NIoO8h1frDT31tyoT7vID+1NxNTVidS2Jno3/GGTbFO94IEGg
         kusTsU/emuuFoM5tYADxZnxkp871h9w7rcoNAkjaufaig+AeRChjrxrtGkDwqls5HGAU
         OkwSJSVj+toMS6zd5VIHOKyqsnYFggmeNSbtTxXU5GdaNtinGTLeOESlx3s2S8go9cij
         s1LK4RIvKIybRR101kgWScm6BAw6oCqI+IKGSYM92o79b+4gMRhCkPjCKai96Ll/BNL4
         wDzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798300293; x=1798905093;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5nYvhqJndmWVecmIcU1dzFea5z03WGgZRzwulADYTjo=;
        b=jf3gNO6VbBoMkIc1ps/kftGhMFUDVFDLW3grTkcdiYtBDDMAWb/MnGRdjh+2gZGyH+
         r2m0cQyD9oeUCOak7HFnNo6QpdedT+p8GLVO4tZ7M1yWtWUIDQW1ydcWFkXaXihrpYai
         XcqqaxDFhkND5XoBQYReff20gw5ZBmtyIXpUW5NhtnWxZxNyJqywyXUir8BWJpQMD50j
         Qe+0mImPyxz2Ih+3CzBQVmf0M0DM12CjAXTL8oAMCh9lFN7oJ9VxsoNRDbAhlIhV4s3e
         gvasWC3ONLGKklr6GAW06PMdGErDoUbxzteFAsa3qXrz9aXgHeTp8gZvLMKrlOiam+Ff
         01cw==
X-Gm-Message-State: AB4q+uE/WNVNDJWuHzViYZ5wCHj6maBqMTD0hUT5YmLLPw7T1/8q2IBW
	+3BWgcyZPwFQ3IEGz51q2uqvNJSpr2SonextyOehYU9+qRMyLzBbC1MSNyQsaOrBpTI=
X-Gm-Gg: AZFdTZf3UwVTubySyVf/HTdn/vnQEn/LFxxJv9IeaxDMDN0UkfpNuvU+gJPa6D9yc6z
	ustPsJGQmp1EvhwF52k7SyqNYGWyzAJ4PvAfEJ4oMbY5181nbMWGs00yQ/MVEykdPjB/vnJ5cmB
	iCaeGP0GnkNceckcxFEgR0gDCR2hfOocqKlWTR/LG3bNahA/BFsKwkNzAfPQSdp9DxBmxSakHXv
	v9QWHMgo28kQ37HevfFfXlZs+vLV6gSrm6xXFfLZtg3F2ZGurneeo29blAuhSb+1hzSoy/dl8Qf
	miuFqMsTBUiaAz+hpcXmVNU+ctPOVbqVmgCQWgdR3AbUxDlVZISWam874Ir236DWjApFUNmmmL8
	D8qm82qyIlGK9NOXObpy1SJnQ8OeUyJjtRdKGdJJ2LR04/QoEXaDQ0kkO+k2LVxb9Nnrtx9Np+m
	TR4F2Bi9nYhU+8tUF0CxCXnNDD9+4HzU8IKeH2Otb2muCoaIdckc1HD0KBJHEQg+lm3gAV84+mc
	GK4dt67zN4JNyvYpLvxBhmHiNk1CvDThJNDlpXTI/iB2ARa4508BZI0lHcWQTWmIFeMolhtVseq
	I+K30uTnsd4uQYzLHg1beT77BpB4S/xXBO4iBo9DjqsXnwA735196K6VDjuMAOdaSM9Mo1BvnmG
	zQg7ZoUMlWuyuQX79H+msaTVwm/gLYWVIJBkv1aE2ufsr69h+6HhRyLCVPCMZZpof1UV1ywVD2d
	h+yl+iBLGrI03WmS9QY5Ju7s2OtBUVhJg/PXQWw1TEpppeeb09/qxsIwk87sAY5EmFP1msvc6a9
	6er8Ivslfa0ROeKpB0xipwsPTbxaDrKwffOUDxK4cHjMjxkZZkRAPLfQIMezxxlgi08vqAUHTOu
	A9w+qOmpUKsgZiPKKZKNhy1Cpg==
X-Received: by 2002:a05:7300:dc05:b0:38a:37a4:c403 with SMTP id 5a478bee46e88-38b18206227mr21973361eec.8.1798300293056;
        Sat, 26 Dec 2026 07:51:33 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm69377028eec.4.2026.12.26.07.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:51:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [PATCH] sstate-cache-management: keep glibc and musl objects apart
Date: Sat, 26 Dec 2026 07:51:22 -0800
Message-ID: <20261226155122.2254697-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 15:51:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253683
Content-Type: text/plain; charset="utf-8"

--remove-duplicated keeps the newest object per recipe, package
architecture and task. The target OS is not part of that key, so in a
cache used by a glibc and a musl build the objects of one count as
duplicates of the other and are removed. On a shared CI cache one run
removed 605568 of 689782 files, and the glibc build had to start over.

Add the package_target field of the file name to the key. It holds the
package architecture, vendor and target OS. Objects of distros with a
different TARGET_VENDOR are now kept as well.

Add a selftest which builds m4 with both C libraries.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta/lib/oeqa/selftest/cases/sstatetests.py | 9 +++++++++
 scripts/sstate-cache-management.py          | 4 +++-
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/meta/lib/oeqa/selftest/cases/sstatetests.py b/meta/lib/oeqa/selftest/cases/sstatetests.py
index f6082887d0..e84d00885c 100644
--- a/meta/lib/oeqa/selftest/cases/sstatetests.py
+++ b/meta/lib/oeqa/selftest/cases/sstatetests.py
@@ -354,6 +354,15 @@ class SStateCacheManagement(SStateBase):
         target_config.append('')
         self.run_test_sstate_cache_management_script('m4', global_config,  target_config, ignore_patterns=['populate_lic'])
 
+    def test_sstate_cache_management_script_using_tclibc(self):
+        global_config = []
+        target_config = []
+        global_config.append('TCLIBC = "glibc"')
+        target_config.append('')
+        global_config.append('TCLIBC = "musl"')
+        target_config.append('')
+        self.run_test_sstate_cache_management_script('m4', global_config,  target_config, ignore_patterns=['populate_lic'])
+
 class SStateHashSameSigs(SStateBase):
     @skipIfNotFeature('wayland', 'Test requires wayland to be in DISTRO_FEATURES')
     def sstate_hashtest(self, sdkmachine):
diff --git a/scripts/sstate-cache-management.py b/scripts/sstate-cache-management.py
index e77f0b0efb..927a8a4d9c 100755
--- a/scripts/sstate-cache-management.py
+++ b/scripts/sstate-cache-management.py
@@ -143,7 +143,9 @@ def remove_duplicated(args, paths):
     keep = dict()
     remove = list()
     for p in valid_paths:
-        sstate_sig = ":".join([p.pn, p.sstate_pkgarch, p.bb_task, p.ext])
+        # package_target has the target OS, e.g. linux or linux-musl. Without it
+        # the objects of a glibc and a musl build count as duplicates.
+        sstate_sig = ":".join([p.pn, p.package_target, p.sstate_pkgarch, p.bb_task, p.ext])
         if sstate_sig not in keep:
             keep[sstate_sig] = p
         elif p.stat_result.st_mtime > keep[sstate_sig].stat_result.st_mtime:
