Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8283.1798117139263929352
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 04:58:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=sLxNJEoG;
 spf=pass (domain: gmail.com, ip: 209.85.218.42, mailfrom: t.f.g.geelen@gmail.com)
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55abbe80d3so419955366b.3
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 04:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798117138; x=1798721938; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TDA2HaqN11whbaEpWosicB71AHWyDyT6UhTCJqk1/PQ=;
        b=sLxNJEoGco5pdAG+l5Y8G/iCBU+gMGf+mKDnP0NgtUKTZpznnUwYVD8Z1kZReVn6Gl
         8uc5jPPpOe3exo57b9Y9OwaO8CUZOxY7eobylbviMwknr8QEpSz49NyK7gguWn1jcb4r
         eI6toE0uS/5SFzbc0NXP8jBw97a1CQaE+G5128sw32CpIBlnooXrFus2t0G0JzbvyevQ
         9Gv1um1Ys96iRDicGZsUXvJZjpS254V1t9k9i5kZZVUoU/jUKfhztrKtIjzn26giL27L
         +nVC02bFxh69g/pdMBtb8TMeJmMSfyGFZw89wa8NviUkt8khpDnwtybwDOZbuQhZ3KBI
         hqqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117138; x=1798721938;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TDA2HaqN11whbaEpWosicB71AHWyDyT6UhTCJqk1/PQ=;
        b=Mu5P2y31N3c7zQSct2aSjsGU/EHuUkOO57T39GwMESkHWDaM/d8TTzOwbcLlUDses7
         jIdf6ymUmYh9phf1QpxJbB9rvDncJEdZEcelCoOSzXU4+ukUxt25/uh5gWkYahQfCr+1
         JcENlkBh9RZCB+iC4bt+hxisruaVQR+rGuV0pRnEtdJskQnLNItCDC+o2uHKZsIAdrxn
         uk4YxCAmA5jIw0Kla97ZDi9lSgGdDfkgN05OhPgTnSCRYPxSIZ4xW85AvBFDPza34yHT
         tbFr1Do09T6Y7MBdH0ym1MSRbeBaN+j/7kM1FvewGK9tMFpsoj9eJslfk4tJoOVM5scQ
         goOw==
X-Gm-Message-State: AB4q+uFT83CZaQcgFEZpqyUKfbGQgZufMXzaOR3L+1hmtVBwaiFan9s2
	GWOf5CBSRvEKq3Y9DH9EluPyLTTyhbN2agGIo2L29jR0UkpDaawEWs1S4GFKqg==
X-Gm-Gg: AZFdTZd3p+ORUawPgFO1ogcUpuMjltoC6REjYXiMuM7qxs02kw2H+c3ZGfQjTnsEKgu
	TNvB+i4XqdnTmrAQonE3KfvL6TB1xRGbyOIYraujVeATpFiUbThlDuAsOmxIpQnIIvWRbocKlrr
	4/1RbMSYbROeD7T3RLYn3PU09zEm/VdD6m+H9wqslpNg1c/aF0aZR4oc+SAjOglTGTlTSuwIwd9
	Gp0teP6A2qa3k/ycTR/DNwrww3EQnHOkoNtLE5ZxA4R5FN/CNDvgFhIJlhKSp4GGCv/v1pw+h9u
	NRnWBhCMTvT01mNvDg7L9DTlFtcV9GYIPzmPwB6OoRF1zklMTOY9ZbP/sWEr14uTBRU92MoPwgu
	/ASDxvl2wnnSsOflHXQJInKD0zAnCfVl993l8pPLI7XbCrAVKFFnie+TkrkYYCM4neD+VLq/xxL
	79SfAou3SBndJeafbFM1cc65DjyJpvY0VGflCH5lTkP4SR6k+7KhGm7qMaGWNW5hs3+sW5afCMf
	cQr/5H/Ebdib7z7VQIkhrOvw46Nfdlv5iDwnM8eiU8t17nkMAk6luu7aIYYyQULGpCcPBLNBFRv
	cbgpqdFMpuDwYIZwypoSWqQH/fWvAnZlSv62dpcAcrmq2Y1qvFaU1dnZjxPGSXe2XiiOrrt/qw1
	oU0FFp68fCpXSsdsK8HJgFLDc2hmx2XpaAf6dYKenui2OYec=
X-Received: by 2002:a17:907:8690:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c59ea818b89mr616727666b.18.1798117137459;
        Thu, 24 Dec 2026 04:58:57 -0800 (PST)
Return-Path: <t.f.g.geelen@gmail.com>
Received: from control-center (21-174-98-95.ftth.glasoperator.nl. [95.98.174.21])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3389sm422506466b.41.2026.12.24.04.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:58:57 -0800 (PST)
From: Tom Geelen <t.f.g.geelen@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Tom Geelen <t.f.g.geelen@gmail.com>
Subject: [PATCH] recipetool: add python3-hatchling-native to known packages in PythonPyprojectTomlRecipeHandler
Date: Thu, 24 Dec 2026 13:58:44 +0100
Message-ID: <20261224125843.1608525-2-t.f.g.geelen@gmail.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 12:59:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253647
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

