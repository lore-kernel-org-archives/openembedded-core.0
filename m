Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28005.1798453638020107491
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 02:27:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xOWPNnYa;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so8136029eec.0
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 02:27:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453637; x=1799058437; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8wFs4Sa+CIqPkrck0MdoTCFYnU+8U8rJ4WooBPADJWQ=;
        b=xOWPNnYarydh5bOE0h8wGUZjcQZQgjkqYp8jIoWkyrZUef0Q5UMtAzyjal52bBm206
         xocyNzxD3NpDl4KI9ZeWNtPqLjn4jjJJ2K4bdkC3/78G+OUcMZLtwpVOTYxEQTFncKAk
         CabS/s3Gsp6W+6YkP05de3W3dn6DNQkFI76XdaSZNkGI9chSKskya+Ru9J0qGeTkblw8
         RzJAE5KMf9ya/2uF7tlyRTW8WdH8g7LNhZC7Pvs68Gvaf24nWmHHK34FmitwaOmGnH/R
         4iYzrQfudrbypwxj42SQ9bA/YfdMqIpb+ztq0LtzuDIfd2JakDqusYtN+3F1K8NSqzlD
         mvYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453637; x=1799058437;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8wFs4Sa+CIqPkrck0MdoTCFYnU+8U8rJ4WooBPADJWQ=;
        b=x4VIDpDZ6L7g0ULIWF1JNf9sSXaT2QNzWVNpnIusWh6EadqBTxAbN0+fuvW7WeZubs
         PEADB+1eGOnDP+YruDWnWTbT4nX2nhqFZ80Ha3PSQsPz0KAiW3PsUPz8QpGQZ/Up+sPu
         EmjXI0INQ/h54ZfLESvSwOb8BygvjjeXrH/OqfdCnhsSxZyT87akMyUjRRNcysk6LpGz
         FGgH0ZGhq7GWh67gxAlvrA0M0yNrn8m9hylQN+ePOIjs5JIiIm+T5prC9zBWyMgD+Stt
         +gXfkbavAx92qf2q1bzEXJvY3LNY/zBte1JYn3f0R9Ramd+cwOqqaQO4vooegkgYJb0z
         Dq7A==
X-Gm-Message-State: AB4q+uGghxHGGM+EzbTvyq3oiH9ZPyL8Doc6Laz7gfXAA9kTiNWqc5G0
	aVg8SrNrT/46ZvzQSdNRBcmCZSC6aOtwsR/2bcUWOorJQavHQQZ5BZiy8JbWrlfw
X-Gm-Gg: AZFdTZdMqLEgeFelkjKF/VtrW0XT2fojvE2JdFOFSNNoalULhM12R0k7EoUz56Q2t1n
	O0tABXfX06ubXXk53tY+EFlJQpF58jc6iDHbinWSjHDTrWPSQ3oSTwS5JenOD6W367m+V5IZplu
	9EKjOQnjMS/m37J+k0YdVKB4hyy8QgxaGH02hBG3Fo7F1qivcv5S4PcDCu/0ewmtic7M4bAZ4NJ
	J3z/cTiF+2dre25ypeyAS6xsfJTG/dAtCqr0+QdrtA7khLYn8hPjewY8zBWhL6XV1R0HfESN574
	gl+9NToQvvv1n5DAugSdmKkx7i+/Aybk3nKvhz1FTlP4WrW9KtCk3NhwzTmJpBJG3qbkqbJupfV
	dJlJHFWZ4DVPMMQQlvUeKZZ5EDb19EzBugkcAx/6PGbfLnDBz9M9mke1O4k2JgcAhPuqLr9V9k8
	KZrAUu9qEVU8tOZ+gbkZKlDarjidjjpKBLR0MPIZoXFxF8a/wjkzV0Dj/Msd8C5gDyRBgj/nVIW
	jK8xPxFILeDw5C7TgDD8vVxaW6EyE5zvjYwO70gRN9TTe8mGSvRRbb8Ub3PCDLKgKb/SY30I+Ui
	BSS1DrRZoySDg5rv0qe41zmOXDqMoVh0vR/8bqvlYXYSQWPq/ljxkHbEXHGhGfjPMIlkfepM
X-Received: by 2002:a05:693c:2281:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38b181ec751mr30127723eec.3.1798453637421;
        Mon, 28 Dec 2026 02:27:17 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm25811306eec.10.2026.12.28.02.27.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:27:17 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH 6/8] elfutils: disable stackprof for native
Date: Mon, 28 Dec 2026 19:26:58 +0900
Message-ID: <20261228102700.758394-7-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228102700.758394-1-yamane07ynct@gmail.com>
References: <20261228102700.758394-1-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 10:27:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253754
Content-Type: text/plain; charset="utf-8"

elfutils-native linked eu-stackprof, a profiler, with libpfm of the build
host when that was installed there.

Even without libpfm the result depended on the host: configure only builds
eu-stackprof when the compiler has the C++20 <format> header. GCC has it
since version 13, but supported hosts such as Debian 12 have an older one.

Nothing uses the native eu-stackprof, so do not build it.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
 meta/recipes-devtools/elfutils/elfutils_0.197.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta/recipes-devtools/elfutils/elfutils_0.197.bb b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
index 7514eb387e..f4a0b13f44 100644
--- a/meta/recipes-devtools/elfutils/elfutils_0.197.bb
+++ b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
@@ -27,6 +27,9 @@ SRC_URI[sha256sum] = "1fdf525f22dcf796d99a99ba3ea00a1f7b1ae5421bc62e8443a708920b
 inherit autotools gettext ptest ptest-skip-executable pkgconfig
 
 EXTRA_OECONF = "--program-prefix=eu-"
+# Nothing uses the native eu-stackprof. The build host would decide whether it is built
+# and whether it is linked with libpfm.
+EXTRA_OECONF:append:class-native = " --disable-stackprof"
 
 # Only used at runtime for make check but we want deterministic makefiles for ptest so hardcode
 CACHED_CONFIGUREVARS += "ac_cv_prog_HAVE_BUNZIP2=yes"
-- 
2.43.0

