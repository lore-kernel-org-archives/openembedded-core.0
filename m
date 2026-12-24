Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17660.1798151213681703754
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 14:26:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oi6Fniqo;
 spf=pass (domain: gmail.com, ip: 209.85.208.46, mailfrom: t.f.g.geelen@gmail.com)
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so4087683a12.1
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 14:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798151212; x=1798756012; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TDA2HaqN11whbaEpWosicB71AHWyDyT6UhTCJqk1/PQ=;
        b=oi6FniqosK8xAvJcGpt0y6w5DB6/uRcDw1gLLzIcBzHBRL+gm1rzTeuwTq+i+3vyP0
         lTUtuH8QWE+w4ydL3IuUYuMeuRbGXL3Cvl0qA6QtB2CCg7EuH+l0J8cmYcnIevr+iHUb
         RoWekCEO5n9RuS4T71PpgiLo7iBR4+MWFzt9R794jBDnUmiW/5N+PQELGlzJLIySonoi
         WuHJI2/1cvGJo4vByAec4+iNdNAQ5fKx7adqNrzRy8rBTmEbj4hgT43w4ro9tcJTQDQS
         UqtxdLoowz7NIZddmDc2S2VRVYadZxbwiIw+rVz75J7aYM8A50RMycW/3JSg89oLHo43
         ZJIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798151212; x=1798756012;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TDA2HaqN11whbaEpWosicB71AHWyDyT6UhTCJqk1/PQ=;
        b=v/tMXqlyOHR+eBJC1mHSaeTkjfKKbtSORfvMBuWOF4hIaUUgeAZ1+0NksUsw/KeTlQ
         ckN71v5HtpKEvOz9Wvf7LTkO8AbD87WBWSHDDtnp6lM9PqJBB92l6PYueU9V7+uerdcu
         nBpcQM8qSKmpC/OmpCjhEr3JvEW4YUpapuxcKkeYPXFJDcr4OMIifNF3vQp0aqSVtCQN
         wWtA5QGGhuZVfyomIL4vf4Nk4/fnxtHH4VjAnCjmeAC9ry3poE88kmI7jYWiqhaiOyGm
         sPve5qgDYbeGkdwLi9QZi1Mmfd+yl6fsrlBXr5C4U6GwjD5GcqsdfTSv0vLRb9/FVTsc
         rVcw==
X-Gm-Message-State: AB4q+uEiOvX8RuzXDqeoTiriTsx6QSgrIsaWYghziup3jBvxRG8+Wygy
	zwTv9cE+ty01qBzGK8+iQ8gOjCr7Swv6e3S17JUJSA8n7wiMX7QsGJDkLNCdqw==
X-Gm-Gg: AZFdTZcn4na4Kwx7Uy2yL9BuBsVEj4Vae/JL9qY9q6b5ndg70uldLOZ+sVOMgXYeYrN
	U3zh5M2X/fGL/mjGcaxadp5lQYrby7H5IHlL7Cv/twImIQCiV3BSs5V7yp7AtDsBzsN/mbptvjI
	JRVyf9fWkhg00h5au+JR/BHE1BuMMWnwEfvKZtzPNA/B10Wk/GRLsqPDHfh59kFh5vZIFt7fY7J
	08RRNRyPtztuwzLGeJvPKWorqQbu1I8HhfGGlzGRk9MbnwYxnjBDlIhMNXZWRJT7eT76WjNsTqA
	L40opTQ8mIlIfup2VA7MbZGPoF7wFOQpfzMmTgnWacmNMVMqOpspj5DSAific30XwuBAyjdxJLp
	jPS6MiE7TklExOxpxrp3M/eGTeWWCAZjwiAfK6z030HyJDOd8g7Jv1VuNzEciCh8Z6OglM+54tq
	F0YGFbTfr/4eQ+PTGG3cklqm6sD6TK6TozItvrNxauPvI3oTeO8BHY3wF36q9Pbab3Gc4nm4fTe
	azonpCJb0esHYIslSEo3g0DLXXHsdy8pRB+49s65+gdANty2p/TwJ6hX9cBpYDPtydBTqd1ozZL
	wx7Uu86VhqbRkTBmKyueDxSTzXKrmvM7uvCiNz9DNNEKbcS0A3bOUy2xM+yWCyve1EuAEcMBuxl
	XlAFiF+YWLug7zMS36rmuVJ1sZCc5KPfHQvtxv09ADtniwgmz
X-Received: by 2002:a05:6402:46c9:b0:6c3:614c:fa8e with SMTP id 4fb4d7f45d1cf-6d26460f688mr5569932a12.7.1798151211910;
        Thu, 24 Dec 2026 14:26:51 -0800 (PST)
Return-Path: <t.f.g.geelen@gmail.com>
Received: from control-center (21-174-98-95.ftth.glasoperator.nl. [95.98.174.21])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm3908860a12.16.2026.12.24.14.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 14:26:51 -0800 (PST)
From: Tom Geelen <t.f.g.geelen@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Tom Geelen <t.f.g.geelen@gmail.com>
Subject: [PATCH V2] recipetool: add python3-hatchling-native to known packages
Date: Thu, 24 Dec 2026 23:26:04 +0100
Message-ID: <20261224222603.3010812-2-t.f.g.geelen@gmail.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 22:26:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253661
Content-Type: text/plain; charset="utf-8"

python3-hatchling-native is already included via the python_hatchling.bbclass so it is not necessary to add it to every individual recipe as well created via devtool.

Signed-off-by: Tom Geelen <t.f.g.geelen@gmail.com>
---
 scripts/lib/recipetool/create_buildsys_python.py | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/scripts/lib/recipetool/create_buildsys_python.py b/scripts/lib/recipetool/create_buildsys_python.py
index 0fc9b2b58c..54f5ecbe6d 100644
--- a/scripts/lib/recipetool/create_buildsys_python.py
+++ b/scripts/lib/recipetool/create_buildsys_python.py
@@ -829,6 +829,8 @@ class PythonPyprojectTomlRecipeHandler(PythonRecipeHandler):
         "python3-flit-core-native",
         # already provided by python_mesonpy
         "python3-meson-python-native",
+        # already provided by python_hatchling
+        "python3-hatchling-native"
     ]
 
     # add here a list of known and often used packages and the corresponding bitbake package
-- 
2.53.0

