Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13504.1796832765644252393
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 08:12:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm1 header.b=YDwmmY2W;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.228, mailfrom: fm-256628-2026120916124118c6cb805400020778-tpfuav@rts-flowmailer.siemens.com)
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 2026120916124118c6cb805400020778
        for <openembedded-core@lists.openembedded.org>;
        Wed, 09 Dec 2026 17:12:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=kxoK5sj8HtOqkb7H+GrOFwbm5axugTLNQZWLWrWOq6Q=;
 b=YDwmmY2W/ikMX9NcMNi2i3nDl/h9fvJ7h1SqEE35U/djhcjjKJtXisfNJoCoJhS8Ey5/9A
 74zCm1z+BcH5zyieaN8Yg3FM6kwOUmsoGyTWER0JKY6W0gyj+C/F/14DZuBwKeFMNL2uJysj
 obc4CzObNER1CUhaR76VwzAbB0mJxgD6pb73oNYnGIS1uHTOTupJVc5NQvQl9sW1hyOo/zAK
 ZPJDZGYm5MygVYYAh0FBGWaqzOhxvKfS7eqY27g24K76ypvb4qYL+pxIFXYkV9WRzd6Sy/dt
 LnwVgiCWC1k9XGUvGxlT2ePjh9tTzSKBA2kNerDhVksd7WOd1/RZ0AoQ==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [PATCH] python3: fix main-thread stack detection on musl
Date: Wed,  9 Dec 2026 17:12:29 +0100
Message-ID: <20261209161229.3560-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 16:12:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252392
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

CPython commit [1] added a runtime check for musl's under-reporting of
the main-thread stack size. The check defaults to no when
cross-compiling, disabling the RLIMIT_STACK workaround and causing
premature stack overflows and ptest failures.

Set ac_cv_unreliable_pthread_getattr_np=yes for musl builds to enable
the existing workaround. glibc builds are unchanged.

[1]  https://github.com/python/cpython/commit/c7c92f49e35de2e17709de91f415dcd63051cba0

AI-Generated: Uses GitHub Copilot

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 meta/recipes-devtools/python/python3_3.15.3.bb | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/meta/recipes-devtools/python/python3_3.15.3.bb b/meta/recipes-devtools/python/python3_3.15.3.bb
index 410756f545..4cbc19b34a 100644
--- a/meta/recipes-devtools/python/python3_3.15.3.bb
+++ b/meta/recipes-devtools/python/python3_3.15.3.bb
@@ -102,6 +102,10 @@ CACHED_CONFIGUREVARS:append:libc-musl = "\
     CFLAGS_NODIST='${CFLAGS} -DTHREAD_STACK_SIZE=0x200000' \
 "
 
+# musl reports only the mapped main-thread stack; the runtime configure test
+# defaults to no when cross-compiling, disabling Python's stack-limit workaround.
+CACHED_CONFIGUREVARS:append:libc-musl = " ac_cv_unreliable_pthread_getattr_np=yes"
+
 # PGO currently causes builds to not be reproducible so disable by default, see YOCTO #13407
 PACKAGECONFIG ??= "editline gdbm ${@bb.utils.filter('DISTRO_FEATURES', 'lto', d)}"
 
