Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1527.1797377994822038970
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=KK6csWGh;
 spf=pass (domain: smile.fr, ip: 209.85.221.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1044134f8f.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377993; x=1797982793; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Cjik48TpqwkW9cKD+RLimOcy0+lDp7T7Gg68SSoaQHg=;
        b=KK6csWGh/7CKfMfx4HLo6jCYcRZdOBnJlamc7p3iT1KnnpVv1gBsHqUSj2TF9Rz+6u
         W0P1TpIeQ0MxnwX2d9QBXroWeB16ZEIjzelw70FVfoCrFlJzx0eTEYksAXeSbe9zcYcM
         sSHfsfzMnusyjbkVn1bHDWaS/mqvEZJwJQOmdQt0Vbbd6Svezc0stn2lHN/NQ9fCxZx0
         UrjZsv8QfLCXTR3EEolKihoVvJBTSi4HpHT+yjQqbUt2/5K4+qb3BUxxo6210hn2DrTr
         Px4tGq6RWOcLFLIVZ2n1schij9TiLZ2kZ2EkSjjhLBfjLiE9BUtlPdB+d50IrIxAsXEg
         UZpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377993; x=1797982793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Cjik48TpqwkW9cKD+RLimOcy0+lDp7T7Gg68SSoaQHg=;
        b=Et6feMp5ccgfBPvy56pKiTlTO5YfBi8RlqRhEouMn8M/XglvHhSlwB3s9bxO613HhZ
         QiedPdka4y2/G+JIhjlo1EXTI9cDEJ06lY2TyzkZyh9Uq6oXIImnk1+t1yaWVsfVPjuU
         zZfMTmifV/ygIQmGj9xkI/r4dBkkLbX7q7WA7r8SYUIOgVAUr1MaQtY42BpUvM8U0oD6
         csLeaulDSLq5DNwVdB+xImc2UXmaf8grzZjUPMab9qVbau76z4r5Rj/soCDrUPsYm/o/
         RXRRsD/j7nyg+Fdvco+LY7yKhMClEgbBllTpa+2vwu5E2y4z5nf3oJOzlggq4TpfS3GN
         7vHg==
X-Gm-Message-State: AB4q+uH9qyEe85mJJek6zNxbBsM1w02G1WqOB7NXX+pcCZKaU2fE6ZTP
	D3+L50WEkJan+RyhFqHcslcEFzuVyekpJSJOCYadlvqQZcYLH98ZyYhkpSGAu0SabQoKc3Yl5Gn
	XHkOWDqI=
X-Gm-Gg: AZFdTZc2ocyLBcxn5rPwOqCPFD4/ncSCkHRD65H/dvGG+iYOEAW7wNklT9QoLYM7Bec
	JnH6sHYYldaeJ7vMIkrjgdhEn8y1MVkmVsSe1mX4QDkqbJBh6W2SZodTibjGtqrR0srN5/4USMQ
	OOKyGJIi8VctAZ8vvfUJJGl38sTAd7NV5rzjRD/z5Fx6LLgcAiKqVQ8trCjjDvZOGqBvrnr7wbI
	rb+eNlGTukRYnW1L1e3dimUSjPO0ksaNS6+cA+BxGv+Cd2b23ms7cmWhrZRdCT2LvQ5AwyJkDcG
	40uhdi5WUcEEE/r6UidFpNIukS5Csh0DbgBp56YNdqhqX2lz7517BWsfdjG/87AOX7dH8R/3tcm
	f36GLKe4B/FGl9u2qD+k+rJ8lRPlo5YL7T9aWeiVRTSPu7SDbDmDHXFQMaCpDR9rvf4xc7IrGNO
	QM1HLIuS85987agA3XzV3Wpt6GuSvpqp8dZp7TDX/g3uRv+eWjbLJf7cAHOXv+6vjNVYJW43uRC
	24FBgE+RtlEP8idQL2X+HLIKIBM1vGn7r3wVu90B1brdveMUDaZ5P3nEWyrnnePkdg8OpNIpq+n
	1Dag2U4dDUdkrg9RLC+1GQzKD9ILEmoe80XPD2dx9GwPfsBFAoLKoj+q+CrHA3jt1D4dDe3dVNE
	fjmpPRgVDBeUpXO7KO5tOA9eesbPl5++MXPqDwlmFlTODzJbi4w==
X-Received: by 2002:a05:6000:991:b0:4a9:32c9:a6c with SMTP id ffacd0b85a97d-4ea7fc2cd0emr758555f8f.50.1797377993241;
        Tue, 15 Dec 2026 15:39:53 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.52
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:52 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 33/78] zip: patch CVE-2026-130335
Date: Wed, 16 Dec 2026 00:38:28 +0100
Message-ID: <657af08a6cd60f3d08e238f44bd8fd4e3cc41292.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252990
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch from [1].
It references Debian bug 1143866 which is referenced in NVD CVE links.
Zip is not maintained anymore, so there is no upstream

[1] https://salsa.debian.org/lts-team/packages/zip/-/blob/debian/3.0-12+deb11u1/debian/patches/fix-command-injection.patch

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit f6c97c81fd7493ace08d0afe46197e16ebead541)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../zip/zip-3.0/CVE-2026-130335.patch         | 235 ++++++++++++++++++
 meta/recipes-extended/zip/zip_3.0.bb          |   1 +
 2 files changed, 236 insertions(+)
 create mode 100644 meta/recipes-extended/zip/zip-3.0/CVE-2026-130335.patch

diff --git a/meta/recipes-extended/zip/zip-3.0/CVE-2026-130335.patch b/meta/recipes-extended/zip/zip-3.0/CVE-2026-130335.patch
new file mode 100644
index 00000000000..dc33f3c2b05
--- /dev/null
+++ b/meta/recipes-extended/zip/zip-3.0/CVE-2026-130335.patch
@@ -0,0 +1,235 @@
+From: Paul Marquess <pmqs@outlook.com>
+Subject: Fix command injection issue
+Bug-Debian: https://bugs.debian.org/1143866
+X-Debian-version: 3.0-16
+
+CVE: CVE-2026-130335
+Upstream-Status: Inactive-Upstream [lastrelease: 2008]
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+
+--- a/zip.c
++++ b/zip.c
+@@ -122,6 +122,7 @@
+ 
+ local void freeup  OF((void));
+ local int  finish  OF((int));
++local char *quote_arg(char *instring);
+ #if (!defined(MACOS) && !defined(WINDLL))
+ local void handler OF((int));
+ local void license OF((void));
+@@ -1323,6 +1324,134 @@
+   return 1;
+ }
+ 
++
++/* quote_arg()
++ *
++ * Add quotation and/or escapes to a shell (VMS: DCL) argument string
++ * appropriate to the local operating system or shell  (Unix, Windows,
++ * etc.).  This is mainly used to build the command line to pass to
++ * UnZip (or other application when -TT used) to test an archive.
++ * Return malloc()'d result.
++ *
++ *    All:     Add " at beginning and end.
++ *    MSDOS:   % -> "^%"
++ *             " -> \""
++ *    Unix:    ! -> "'!'"
++ *             $ -> \$
++ *             \ -> \\
++ *             ` -> \`
++ *    Non-VMS: " -> \"
++ *    VMS:     " -> """
++ *
++ * On VMS, quoted double apostrophes are also special.  Currently not
++ * handled.  (How?  Quotation marks are needed for (upper-)case
++ * preservation.  Double apostrophes in quotation marks are interpreted
++ * (symbol evaluation).  SMS sees no way to handle "fr''ed".  "fr'""'ed"
++ * becomes >fr'"'ed<, for example.)  Not a problem for file specs, but
++ * imposes a restriction on passwords.
++ */
++#ifndef NO_PROTO
++local char *quote_arg(char *instring)
++#else
++local char *quote_arg(instring)
++  char *instring;
++#endif
++{
++  int i;
++  int j;
++  char *tempstring;
++  char *outstring;
++  char c;
++
++  if (instring == NULL)
++    return NULL;
++
++# ifdef MSDOS
++#  define QA_FACTOR 4            /* Worst case (MSDOS): % -> "^%"  */
++
++# else /* not MSDOS */
++#  ifdef VMS
++#   define QA_FACTOR 3           /* Worst case (VMS): " -> """  */
++
++#  else /* not MSDOS or VMS */
++#   define QA_FACTOR 5           /* Worst case (Unix): ! -> "'!'"  */
++#  endif /* VMS [else] */
++# endif /* MSDOS [else] */
++
++# define QA_INCR 2               /* Surrounding quotation marks. */
++
++  i = QA_FACTOR * (int)strlen(instring) + QA_INCR + 1;
++  if ((tempstring = (char *)malloc(i)) == NULL) {
++    ZIPERR(ZE_MEM, "quote_arg");
++  }
++
++  j = 0;
++
++  tempstring[j++] = '\"';       /* Surrounding quotation mark (start). */
++
++  for (i = 0; instring[i]; i++) {
++    c = instring[i];
++
++# ifdef MSDOS /* or Windows */
++    if (c == '%')               /* Percent. */
++    {
++      tempstring[j++] = '"';    /* Add (closing) quotation mark. */
++      tempstring[j++] = '^';    /* Add caret escape. */
++      tempstring[j++] = '%';    /* Original character (%). */
++      c = '"';                  /* Prepare (re-opening) quotation mark. */
++    }
++    else if (c == '"')          /* Quotation mark. */
++    {
++      tempstring[j++] = '\\';   /* Add backslash (escape). */
++      tempstring[j++] = '"';    /* Add quote (acts as closing and literal). */
++    }
++# else /* not def MSDOS */
++
++#  ifdef VMS
++    if (c == '"')               /* Quotation mark. */
++    {
++      tempstring[j++] = '"';    /* Add two quotation marks. */
++      tempstring[j++] = '"';
++    }
++#  else /* not def VMS */
++
++    /* UNIX is default for others */
++
++    if (c == '"')               /* Quotation mark. */
++    {
++      tempstring[j++] = '\\';   /* Add backslash (escape). */
++    }
++    else if (c == '!')          /* Exclamation.  (Inefficient.) */
++    {
++      tempstring[j++] = '"';    /* Add (closing) quotation mark. */
++      tempstring[j++] = '\'';   /* Add (opening) apostrophe. */
++      tempstring[j++] = '!';    /* Original character (!). */
++      tempstring[j++] = '\'';   /* Add (closing) apostrophe. */
++      c = '"';                  /* Prepare (re-opening) quotation mark. */
++    }
++    else if ((c == '$') ||      /* Dollar sign. */
++             (c == '`') ||      /* Grave accent (backtick). */
++             (c == '\\'))       /* Backslash. */
++    {
++      tempstring[j++] = '\\';   /* Add backslash (escape). */
++    }
++
++#  endif /* def VMS [else] */
++# endif /* def MSDOS [else] */
++
++    tempstring[j++] = c;        /* Original (or other last) character. */
++  }
++
++  tempstring[j++] = '\"';       /* Surrounding quotation mark (end). */
++
++  tempstring[j] = '\0';
++  /* outstring = string_dup(tempstring, "quote_arg", NO_FLUFF); */
++  outstring = strdup(tempstring);
++  free(tempstring);
++
++  return outstring;
++}
++
+ local void check_zipfile(zipname, zippath)
+   char *zipname;
+   char *zippath;
+@@ -1424,11 +1553,15 @@
+ 
+ #else /* (MSDOS && !__GO32__) || __human68k__ */
+   char *cmd;
++  char *qzipname;
+   int result;
+ 
+   /* Tell picky compilers to shut up about unused variables */
+   zippath = zippath;
+ 
++  /* Quote each arg (and add appropriate escapes). */
++  qzipname = quote_arg(zipname);
++
+   if (unzip_path) {
+     /* user gave us a path to some unzip (may not be UnZip) */
+     char *here;
+@@ -1437,7 +1570,7 @@
+     /* Replace first {} with archive name.  If no {} append name to string. */
+     here = strstr(unzip_path, "{}");
+ 
+-    if ((cmd = malloc(strlen(unzip_path) + strlen(zipname) + 4)) == NULL) {
++    if ((cmd = malloc(strlen(unzip_path) + strlen(qzipname) + 4)) == NULL) {
+       ziperr(ZE_MEM, "building command string for testing archive");
+     }
+ 
+@@ -1447,32 +1580,20 @@
+       strcpy(cmd, unzip_path);
+       cmd[len] = '\0';
+       strcat(cmd, " ");
+-# ifdef UNIX
+-      strcat(cmd, "'");    /* accept space or $ in name */
+-      strcat(cmd, zipname);
+-      strcat(cmd, "'");
+-# else
+-      strcat(cmd, zipname);
+-# endif
++      strcat(cmd, qzipname);
+       strcat(cmd, " ");
+       strcat(cmd, here + 2);
+     } else {
+       /* No {} so append temp name to end */
+       strcpy(cmd, unzip_path);
+       strcat(cmd, " ");
+-# ifdef UNIX
+-      strcat(cmd, "'");    /* accept space or $ in name */
+-      strcat(cmd, zipname);
+-      strcat(cmd, "'");
+-# else
+-      strcat(cmd, zipname);
+-# endif
++      strcat(cmd, qzipname);
+     }
+     free(unzip_path);
+     unzip_path = NULL;
+ 
+   } else {
+-    if ((cmd = malloc(20 + strlen(zipname))) == NULL) {
++    if ((cmd = malloc(20 + strlen(qzipname))) == NULL) {
+       ziperr(ZE_MEM, "building command string for testing archive");
+     }
+ 
+@@ -1484,15 +1605,12 @@
+     if (check_unzip_version("unzip") == 0)
+       ZIPERR(ZE_TEST, zipfile);
+ 
+-# ifdef UNIX
+-    strcat(cmd, "'");    /* accept space or $ in name */
+-    strcat(cmd, zipname);
+-    strcat(cmd, "'");
+-# else
+-    strcat(cmd, zipname);
+-# endif
++    strcat(cmd, qzipname);
+   }
+ 
++  if (qzipname)
++    free(qzipname);
++
+   result = system(cmd);
+ # ifdef VMS
+   /* Convert success severity to 0, others to non-zero. */
diff --git a/meta/recipes-extended/zip/zip_3.0.bb b/meta/recipes-extended/zip/zip_3.0.bb
index 30d33654a77..fa85ed9699a 100644
--- a/meta/recipes-extended/zip/zip_3.0.bb
+++ b/meta/recipes-extended/zip/zip_3.0.bb
@@ -20,6 +20,7 @@ SRC_URI = "${SOURCEFORGE_MIRROR}/infozip/Zip%203.x%20%28latest%29/3.0/zip30.tar.
            file://0001-configure-Include-dirent.h-for-closedir-opendir-APIs.patch \
            file://0001-fileio.c-fix-a-buffer-overflow-detected-issue.patch \
            file://CVE-2018-13410.patch \
+           file://CVE-2026-130335.patch \
            "
 UPSTREAM_VERSION_UNKNOWN = "1"
 
