Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4528.1796846280632474828
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 11:58:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=iYXQftUy;
 spf=pass (domain: konsulko.com, ip: 209.85.221.45, mailfrom: filipe.pires@konsulko.com)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so942198f8f.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 11:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796846279; x=1797451079; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AHkr5CNEeQzYPTAsFid4c0DfcxqQ4EizXd9Avomd3q8=;
        b=iYXQftUy6EDsXDGXHE5YkoLsmyOd5v9nub2O4d54HdkGNQejwIeqQZHL4zO9GWSRyx
         FXYrxgOp5ggnYog6PTfugpkrPylMNcxX9YNOnBm6LBKtakFcc2SyHlyovxRjjry40nHX
         6T1lLr5QaOWWWmAN0eSY+u38a8twCFlpDROOA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846279; x=1797451079;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHkr5CNEeQzYPTAsFid4c0DfcxqQ4EizXd9Avomd3q8=;
        b=rmvBlwr003Yyrx7TfVLSyETBqzLutQ8e1LTTsn2KmfBsHV3+SN52BU6qfn+X9m4ZvD
         pEgdefvdhzeu4JnB7+pntibxYiLURCAozJ7G+fghFz1W/f01QMVO5Z1vXOaeaaAkZa0x
         NYtJK1gtRBZv6nIRcUtJ3yQSciYs+y0TseHqlrFEFM5RVfaJJozub+eEWLqi6owbpbfR
         Sz0YAHc3igWajxW9xYopol3MMVqogLKlzdCNOv0Yp32GTuaSrV032GC4WqZurAJ/jSup
         GHcI601XBVDYv+b/MsjM3dXAt1BAzZ6d7/Rl5ij/JkqDpo0YcJmkLb+5v2yMeTi3GBDI
         O7gQ==
X-Gm-Message-State: AB4q+uEUoYUlWHrN31lsdpgbeiUlArl/jL31gAXSGC9LZwp36AoWngPj
	U0YhxjXOSxj+O/lZzAONbuYltctDLT68irMMvCJTcpG+yQC7GdeQOT3fM5BiRQAIsNKILm5PvLZ
	VUECRrJUYnQ==
X-Gm-Gg: AZFdTZdQMYUNvmeva73eKTp8gi8wu3vA8mMEglUzGcl07Uma6l8OujNFfSUD2vy+vXJ
	ZqqmyA5mDLEXkCnADgTFsk6kC8urMKuTSgNyfIUQlfBkmMGvvuzHBlp9XCp1yU/McXuv7qBlPqG
	PfFsEx3twKLv7JL9k7naahKI6Fayb0LaZXcaotWm+7ljqC1mhiBy4Fy4HQajGFoqUrdyUI1DkgG
	K+c2NC+z6JEqGOCTYi999SVSF6MJiGIXM+mNSGLpK9FAkh2b9sjuS/AeJQ4c7a/+yOSHQj2MQXE
	KXL9MBmiAFjG/4JO70gXTAv9MtyGN1K0gI38R50UaYicFxgUj/vF3ZNUIiXpvZT2FBMXK3ycPaQ
	nRJC0Suf/tQqLx2EBD8fSBIVsPbOGb/GADyZ02AQ+pO0wu8x32WbT+OcOTENbG7LN0ihmCWpd9b
	/G2RB31rDMNXuECnolF4GbjfHDWjHr5MsnXXPR/fohQ/jDffRJkxyPSnwObMfI3cYyXRIE6uaLn
	p712NO7jlRKZpml341VaERjJydwpQm1jrWK9bZkXrkv7kfVqkoXhJDR3sz1WRaxv587RfJyvKGB
	w/Jwg2L8LupLnJKnT6HrrGowetsD8CqgT1Mc4GuApbzjAA30oz4crMDmC0Dat33BM9JIxkgceJc
	ZfTnVRUMmsq503XY1/kXAnxjIDDb9
X-Received: by 2002:a05:6000:4383:b0:4a6:4f35:1bdb with SMTP id ffacd0b85a97d-4e04793b5d3mr8166602f8f.39.1796846278865;
        Wed, 09 Dec 2026 11:57:58 -0800 (PST)
Return-Path: <filipe.pires@konsulko.com>
Received: from thinkpad.lan (184.87.114.89.rev.vodafone.pt. [89.114.87.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e19604d2e6sm1657392f8f.23.2026.12.09.11.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:57:58 -0800 (PST)
From: Filipe Pires <filipe.pires@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: ross.burton@arm.com
Subject: [PATCH] python3: remove ccache from the target sysconfig data
Date: Wed,  9 Dec 2026 19:57:57 +0000
Message-ID: <20261209195757.221494-1-filipe.pires@konsulko.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 19:58:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252402
Content-Type: text/plain; charset="utf-8"

When ccache is enabled, CC, CXX, LDSHARED and related variables in
_sysconfigdata, the _sysconfig_vars json and the config Makefile start
with "ccache ". The target has no ccache, so building C extensions
fails, for example in the python3-cffi ptests:

  cffi.VerificationError: CompileError: [Errno 2] No such file or directory: 'ccache'

Remove ccache in py_package_preprocess along with the other build host
references. Match ${CCACHE}${HOST_PREFIX} so that this is a no-op
when ccache is disabled. The sysroot copy is left unchanged, so
recipes building extensions can still use ccache.

Tested on qemux86-64 with INHERIT += "ccache". No packaged files
refer to ccache and the python3-cffi ptests pass (1734 passed,
0 failed).

[YOCTO #16302]

Signed-off-by: Filipe Pires <filipe.pires@konsulko.com>
---
 meta/recipes-devtools/python/python3_3.15.2.bb | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-devtools/python/python3_3.15.2.bb b/meta/recipes-devtools/python/python3_3.15.2.bb
index 6eb74163..9815d54c 100644
--- a/meta/recipes-devtools/python/python3_3.15.2.bb
+++ b/meta/recipes-devtools/python/python3_3.15.2.bb
@@ -339,8 +339,9 @@ SSTATE_HASHEQUIV_FILEMAP = " \
 PACKAGE_PREPROCESS_FUNCS += "py_package_preprocess"
 
 py_package_preprocess () {
-        # Remove references to buildmachine paths in target Makefile and _sysconfigdata
+        # Remove references to buildmachine paths and ccache in target Makefile and _sysconfigdata
         sed -i -e 's:--sysroot=${STAGING_DIR_TARGET}::g' \
+                -e 's:${CCACHE}${HOST_PREFIX}:${HOST_PREFIX}:g' \
                 -e s:'--with-libtool-sysroot=${STAGING_DIR_TARGET}'::g \
                 -e 's|${DEBUG_PREFIX_MAP}||g' \
                 -e 's:${HOSTTOOLS_DIR}/::g' \
-- 
2.49.0

