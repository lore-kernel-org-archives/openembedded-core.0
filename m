Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.164.1798751579637488841
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 13:12:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=lXbBeK7T;
 spf=pass (domain: konsulko.com, ip: 209.85.215.173, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce48a9322f6so2501941a12.1
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 13:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798751579; x=1799356379; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Z8el15pJBvAB3n8F3Aee5x26VD6z696tjBZl3VdMY8=;
        b=lXbBeK7TU8mr7jNGiHtPuJwq9xIMgv4ydF/81ZxvzvBv79NeDQBoH28VuYyp2obVGk
         OBFFUh5FdmmJyDid9i+o+2WVa81oVogYUcf8L7PWY3EE9mJDvFdwrZpqLsLY4j8yyzFL
         acz0JveKwMr22PjLGV5x2Ptv7VlGz6dTMt5NM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798751579; x=1799356379;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Z8el15pJBvAB3n8F3Aee5x26VD6z696tjBZl3VdMY8=;
        b=2XtQvt+J+Y4NxpLOimpiBwGklidayZJNmPEWZpDN/4PDSRCRc/0lY+cUTEY5QT+saO
         zdtCS+W814TrcvO0cVcVKRX+8X5KH4VODU6q1A+K/vv4PvnEOvTCw7CB5TUeupO4921b
         phmkFRIuCJvFzJWyvbKBkH9bCg1s5cqR78NtfjlVQjTP+VCHnACIcYLMQkAh165oEatm
         QCZcFiLo8zoSf2WDmoCcxsZHaJ9YcOie7+fbNWfkRvZc+5w3GrMLQ9FA/5f4JwE1N66W
         ZpaEmDiXGn72Ry/HwEjB/x8TbqnoViw9FvXAx4frrVMv/kI7QyJ0+gTWHEWf0mNpCScF
         ewoA==
X-Gm-Message-State: AB4q+uGNJiNIuX3BXkoaipPm7j7bYPtIHIbelxT4GBgS/TfwFpasZ+8I
	+tb3SM6Hf3UkqGt3Ui3j5ORIgkDoH1hf12nCM66lK8Vw6iJo/U2tr32zqfTWJPLmEERNOF+Ir+G
	8I/vq
X-Gm-Gg: AZFdTZcxiETzzNQjNe1aY8RuyhdVXpq2LCInVNnWlro0r16T6fXxENX0Am+6BpII4R2
	i49O3TvbytzdHY46Y41QRsVKCZpk+HapZFLDJKEsBE5a8uMH+vHZtynzYJIiA75UQvt5hUfnMST
	xPszmWkpF2NEZf+FkSSGrl4IxcnwJoMx3d85hYEPJxTJV4viZRqxdZbpmCk4Eu6YBU5Zmk7J45s
	gTwddN9NK5HkDz7tx8TQBHEe+DZwjX/hQCZi788qzV8NmHscC6spZ63m/jweXTGb+NoP0ZH1cjM
	xBDe7HiV3awwSTyDBvkhVzr3crbDTQmpGZ+uO/fRShTso+ARFbVjtQOIemo/kY+NKGRpQ8Vmabh
	67LBecRwTNniTGO0sDiSiuym+DeJKgS5gcyuc+w2c3J8c8ytect/Z2pv++mjR72TrlcOk3fZ5jL
	YyDOEy+383UNHYgPIqDAMerbsrlbQvBI71bPS3ulZeo8SzrCvbR8IYKj/OIzu/vKS6zQUDsJZ7s
	NDwHjetIJRNP/ustw68wSugzLrv8EHJWWFOtRKLXpGaWyHjrpyczwxNerzsySOKXmBUh9MMccw1
	8/yLPoStgQgUfmZ5u0+uE4nUnpnT6BXqdhhmuszXcNJegi/GaY9oDT7GR3fisJmq79QuHO8WH7l
	KsclrHChsPCBv4srIBcOTFYX458ILfYIhlhWAFA==
X-Received: by 2002:a05:6a20:7f9e:b0:42f:43fe:5c8 with SMTP id adf61e73a8af0-430ddb16940mr26752132637.50.1798751579033;
        Thu, 31 Dec 2026 13:12:59 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:9003:d2ff:c175:bbb2])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4bff4bc34sm2934228a12.3.2026.12.31.13.12.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:12:58 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH] python3-wcwidth: upgrade 0.9.6 -> 0.9.7
Date: Thu, 31 Dec 2026 13:12:40 -0800
Message-ID: <20261231211239.3928794-2-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 21:13:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253896
Content-Type: text/plain; charset="utf-8"

Bug fixes for wrap() and clip() with terminal escape sequences, and
about 10% faster grapheme segmentation using generated DFA tables.

Upstream removed tests/test_check_release.py, so drop its removal from
do_install_ptest.

Changelog: https://github.com/jquast/wcwidth/blob/0.9.7/docs/history.rst

Tested with core-image-ptest-python3-wcwidth on qemux86-64.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../{python3-wcwidth_0.9.6.bb => python3-wcwidth_0.9.7.bb}   | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)
 rename meta/recipes-devtools/python/{python3-wcwidth_0.9.6.bb => python3-wcwidth_0.9.7.bb} (71%)

diff --git a/meta/recipes-devtools/python/python3-wcwidth_0.9.6.bb b/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb
similarity index 71%
rename from meta/recipes-devtools/python/python3-wcwidth_0.9.6.bb
rename to meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb
index a489b5923c..736331afe7 100644
--- a/meta/recipes-devtools/python/python3-wcwidth_0.9.6.bb
+++ b/meta/recipes-devtools/python/python3-wcwidth_0.9.7.bb
@@ -4,16 +4,13 @@ HOMEPAGE = "https://github.com/jquast/wcwidth"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=b15979c39a2543892fca8cd86b4b52cb"
 
-SRC_URI[sha256sum] = "17ed780897b9dcc95eb71324425b2bc0500a6f4d4f2461db6ac4fd212daa3f3c"
+SRC_URI[sha256sum] = "162be8bf3bde0e5400e0bac6de3ae27a2b817d9fe6c64f31586b1c6a3cf7d17a"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
 do_install_ptest:append() {
       cp ${S}/pyproject.toml ${S}/setup.py ${D}${PTEST_PATH}/
       cp -r ${S}/libwcwidth ${D}${PTEST_PATH}/libwcwidth
-
-      # Remove pre-release tests, require authentication with github
-      rm ${D}${PTEST_PATH}/tests/test_check_release.py
 }
 
 BBCLASSEXTEND = "native nativesdk"
-- 
2.47.3

