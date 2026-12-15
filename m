Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.103363.1797350477302341264
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:01:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=O6H9Fa8w;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.49, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so93168f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797350476; x=1797955276; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=khVxMQkFWpil8t6ouPpMIzTQxcyU5luWKEsurxDl7M8=;
        b=O6H9Fa8wJlx9TqOJu8k87/nQqYGoKpuv1N476/TqQ3Cf0Erp43vMzzCuQcw3CY746o
         DxC0GhGBcnFibtZZXhlWHY3Uj3KGNsa0RVvB+9eOk5a7T0LNocV1iaQXMOOBrRUM+A6F
         o3YjqrNjwihKwHkweREYL/DlvYPI+OTmF3Gkw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350476; x=1797955276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=khVxMQkFWpil8t6ouPpMIzTQxcyU5luWKEsurxDl7M8=;
        b=AogT8jxMXh/RsjIYqDDpsgO8YavRDZRHMjhq8+qgufoLwjHOzFoe69OQvkX/9luZwB
         cva0ov1P4Jsm7ZongprxrZzvZzmAtKV9z65lLYwqb6gbwbDVyga7X+jpblcs/94FDXO8
         +2jr9qq926UBhqmaRfrGUpXnr8cSpkva/vWogf7YK4YEyzq3A+9vAHSXQoX64B5bKnGW
         j7brn4D9Vipr1kQ35GbCh19OTMPcznCCiF6z7ulrpHR/3ZO65+kxo3BfXazQkkNlRRCe
         0hjR/r+0n+/ZyE4zRIrg7HQXM9MY067dcou7ljVuIvHJoHeli6gd109bGXg3KkgytAEn
         Cc3g==
X-Gm-Message-State: AB4q+uFGiAytKDF6JumoQ1feaiWSvS8aLcU4ObhCVlrQPWlaXLvO73Yt
	XWrE2QmdUwzsi+KdIcTRiXvwu7zmexgWGv9/rfVzHGjAAcKCOFJY1IQ8AP1CzHASyK4zXiKlVj8
	UcM7tqO8=
X-Gm-Gg: AZFdTZeFnfdYWrYmfxh0PVVrYbS3iGXN9c7UKTxnfGOmqZLBGhC8fxDpgDXtxzxyrtk
	aeTBWIpL0Z+fMN1wctQ1Y9zI2+mXrOiNF8dz1+7ZvLnj9Y2CwuutxT1MoqhcOB5r9zqpdy+QU0/
	Pgl3SYbpzZADI/g4K1xgoxFuOXEqG9hYtpZp457s//V9dg8V4BdfZFMMN+BXhg/3ywN7G11nc3h
	WuvM0Weaa4Mk8oEawPr09PBy/0EK6OFbrcPCOyfLOR71wjHA60WUFxJy72q5IpfxIA34O0H80bf
	754TfgObTdj+aj1O6Zdb463+KhjegbRj+lU3TwlNkHAdTsUBSww0b/0GGP2CuxuUZQcRhpnjcdD
	5o7LEtRsCsu0W97xWqjNxea4R+XLphjuTioIMRCngqpNBJOBzwZo0R4s1VgyF/tRw+Z8ZUtFBcf
	1WWhEm4ngz1+/5+be1/nrQQVBrLvC1NYif3V27igeYKY2pVDt075asE3mHDHWowlsVXqEz+l63k
	LNTsIUMfPecEHXRNSPlMfic5ELMy1eVWe5g7zFB/omdloaPt9KyNwhWF3bfslWJKgfU6UzDmWbj
	U0Qny2iE+c3j9atf75l3InO2JeDQOTygWzIlV1346NKO9zKPpK63SlvV
X-Received: by 2002:a05:6000:25c3:b0:4e1:3add:2d60 with SMTP id ffacd0b85a97d-4e5590ce7efmr16638706f8f.56.1797350474728;
        Tue, 15 Dec 2026 08:01:14 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e42947bsm4419846f8f.16.2026.12.15.08.01.13
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:01:13 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/6] classes/lib: Use bb.utils.to_boolean() for ALLOW_EMPTY
Date: Tue, 15 Dec 2026 16:01:07 +0000
Message-ID: <20261215160111.477877-2-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215160111.477877-1-richard.purdie@linuxfoundation.org>
References: <20261215160111.477877-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:01:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252914
Content-Type: text/plain; charset="utf-8"

Update ALLOW_EMPTY accesses to use to_boolean() allowing the variable
to use boolean types rather than magic values. In due course, we can
change this to d.getBool() directly.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-global/package_deb.bbclass | 2 +-
 meta/classes-global/package_ipk.bbclass | 2 +-
 meta/classes-global/package_rpm.bbclass | 4 ++--
 meta/lib/oe/packagedata.py              | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/meta/classes-global/package_deb.bbclass b/meta/classes-global/package_deb.bbclass
index 74cc33189d0..09b3f914ba5 100644
--- a/meta/classes-global/package_deb.bbclass
+++ b/meta/classes-global/package_deb.bbclass
@@ -98,7 +98,7 @@ def deb_write_pkg(pkg, d):
         cleanupcontrol(root)
         from glob import glob
         g = glob('*')
-        if not g and localdata.getVar('ALLOW_EMPTY', False) != "1":
+        if not g and not bb.utils.to_boolean(localdata.getVar('ALLOW_EMPTY', False)):
             bb.note("Not creating empty archive for %s-%s-%s" % (pkg, localdata.getVar('PKGV'), localdata.getVar('PKGR')))
             return
 
diff --git a/meta/classes-global/package_ipk.bbclass b/meta/classes-global/package_ipk.bbclass
index 0fc678b17d1..42fe8200138 100644
--- a/meta/classes-global/package_ipk.bbclass
+++ b/meta/classes-global/package_ipk.bbclass
@@ -114,7 +114,7 @@ def ipk_write_pkg(pkg, d):
         os.chdir(root)
         cleanupcontrol(root)
         g = glob.glob('*')
-        if not g and localdata.getVar('ALLOW_EMPTY', False) != "1":
+        if not g and not bb.utils.to_boolean(localdata.getVar('ALLOW_EMPTY', False)):
             bb.note("Not creating empty archive for %s-%s-%s" % (pkg, localdata.getVar('PKGV'), localdata.getVar('PKGR')))
             return
 
diff --git a/meta/classes-global/package_rpm.bbclass b/meta/classes-global/package_rpm.bbclass
index 58540387b10..fbb628a0cc8 100644
--- a/meta/classes-global/package_rpm.bbclass
+++ b/meta/classes-global/package_rpm.bbclass
@@ -322,7 +322,7 @@ python write_specfile () {
 
             file_list = []
             walk_files(root, file_list, conffiles)
-            if not file_list and localdata.getVar('ALLOW_EMPTY', False) != "1":
+            if not file_list and not bb.utils.to_boolean(localdata.getVar('ALLOW_EMPTY', False)):
                 bb.note("Not creating empty RPM package for %s" % splitname)
             else:
                 spec_files_top.append('%files')
@@ -414,7 +414,7 @@ python write_specfile () {
         # Now process files
         file_list = []
         walk_files(root, file_list, conffiles)
-        if not file_list and localdata.getVar('ALLOW_EMPTY', False) != "1":
+        if not file_list and not bb.utils.to_boolean(localdata.getVar('ALLOW_EMPTY', False)):
             bb.note("Not creating empty RPM package for %s" % splitname)
         else:
             spec_files_bottom.append('%%files -n %s' % splitname)
diff --git a/meta/lib/oe/packagedata.py b/meta/lib/oe/packagedata.py
index 65092261f63..53a7d81f7ff 100644
--- a/meta/lib/oe/packagedata.py
+++ b/meta/lib/oe/packagedata.py
@@ -342,7 +342,7 @@ fi
             allow_empty = d.getVar('ALLOW_EMPTY')
         os.chdir(pkgdestpkg)
         g = glob('*')
-        if g or allow_empty == "1":
+        if g or bb.utils.to_boolean(allow_empty):
             # Symlinks needed for reverse lookups (from the final package name)
             subdata_sym = pkgdatadir + "/runtime-reverse/%s" % pkgval
             oe.path.relsymlink(subdata_file, subdata_sym, True)
