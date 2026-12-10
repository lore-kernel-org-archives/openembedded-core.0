Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4398.1796933728695183568
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xnpxWzQK;
 spf=pass (domain: gmail.com, ip: 209.85.128.45, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so1558965e9.2
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933727; x=1797538527; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MyB4a9B0qRk/k8TOhVmu+5G4FIbXon7TgFJvqczvu4c=;
        b=xnpxWzQKarWrI1mvjML0sZwsocTZdlDhqnF64nt7PuRCU/rdcJ3whbexMnQuQ1yO4M
         UFWLEMjpOIPWZ7I0UW6ip2KzfVj3l5QwRcHcy9ytwZsvY/R3DJF6b4kwYVrel9CeS5zq
         I29z0ArduZbLSusZGPc7sNWGQsdeGEA4+Y02AYx52p7NYFDgkW7Pgj8dv4Im4aP8z/UV
         eeRm9WP7WAGdKYDGGTv4MgGMjlbxkslNBjwzhnPIYLRKpu82SZCxI6C2F1qP+rScgkue
         6ZbsjU68NAf4qHYNt3tWWhlu5hsmFwLJOJHruGS2f8YeQsjUZ8z/Vdd0HM+hJiR+2CET
         g/bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933727; x=1797538527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MyB4a9B0qRk/k8TOhVmu+5G4FIbXon7TgFJvqczvu4c=;
        b=2FNdk774d3tmVKQ+4W/KkXDv/G6yBCJX/YNn5xdJ/0dK1G6gh9yMJBKHLfVHpSO750
         MjHE6o5fd7jNCvzmCNnMwtAaXr9o0InrNCW2UJ1AX3CxCGocanVFKPQwlgGUdnFAnOF4
         EcOdXm9k3nh1xqkswq7KaXamIzKGT31aOgitfhOSbPwzzYn4Cy3FCTmf97Rz+RdAckcW
         eyTjSF0BTGY3NOUdG4UAHnM1CZ43HSuUV10+JZbbvVcoAokW4W7hbxIxkB8bLrCeGvu7
         ipASEZM7Ifrn7YMdZDJ3HqpTNHm4HA9ItTkp4QGEXt/baACRyRppGNh5RZANKj176XqM
         XlUQ==
X-Gm-Message-State: APuU4Z+pqVcKNSuBKkqdIfdKOFhoLpL4/6dMktLdJm+xKTlLj+vWvHcb
	VR6ffIjg1hFBrl9Ikl29iq/+20Zwj8XYQ0buPkesYJBcosQXkmlaiA//9zP6kg==
X-Gm-Gg: AZFdTZf/92gRA8MTlgAFGqFOvD38PFoDo7Bd380OvMuiq+R8glK+7jPOQnjW/EK3UGq
	Lj9CE/kD06fHBQpuXVkNOp2HuP5BPhbUPJH5jUHjtboUg4hQJHWaAFJLWZYu06TSmCjdgtxDeQW
	SKOzKbug+J79bJMi1tkT+BVWAajaU7KEjcRqzLHyhQPCSYijwjtEHrYpi31ooPZDKL0sN6ofBHX
	jX7j1wKADPg5jH2Uo7Ukcfnltl8HIVLHkXr1YlxI3yLvb8ugPDhoCQYw34RA7DbcDAiXGRoO6OH
	9dDjE57hWUMWwD54HNBKgb4MTKAtGhJAuxYS1QyP8j22tOdDuUKFB52Vk1/KDB4EzvGWr14WXaQ
	gxf7EFBHTbV7WEHYhANWMcrIFTIA72zyhWodHr1TfB144B/HVo5jJYTgJO54kaWQ+iItwSQP0h7
	2gRY+wNb/uPtlWDVFXKuCWUMRG/d460D/6NsQdM9J15hN3Vf3mSzTwdJNwm4pEACNSUN1wMdntd
	sArOwC1A5vNfSU7czJIYAscyzA02vmmZHHULVtcyc2LmyPAv9hK9uJ+FNq6jMdu8rE7wQzTGOsz
	COW9QFDtB7uvv8xK8W1hsog2vNIW/IQoVCk8/MM3iqw/2OfnzhLrZwZRA/2JijVb5w==
X-Received: by 2002:a05:600c:8693:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bc27bbd18amr5615855e9.23.1796933727177;
        Thu, 10 Dec 2026 12:15:27 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:26 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 10/25] python3-idna: upgrade 3.20 -> 3.21
Date: Thu, 10 Dec 2026 21:15:00 +0100
Message-ID: <20261210201515.809939-10-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252568
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

- Raise the minimum supported Python version to 3.10
- Improve codec handling of overlong input
- Faster validation of plain ASCII letter-digit-hyphen labels.
- Clearer error messages when encode() or decode() is given an
  input that is not a string or bytes.
- Various documentation and tooling fixes.

Thanks to Jon Bailey, zydo, and tony1233200 for contributions to this
release.

- Restore the std3_rules option, which had no effect since changes
  to UTS #46 processing in Unicode 16. Note that uts46_remap()
  idna.unicode_version, and show it in idna --version.
- Add code, text, codepoint and position attributes to
  IDNAError so that the failed rule and the offending character can
- The deprecated transitional argument to encode() and
  uts46_remap() is now completely ignored, and gives a deprecation warning
- Fix CONTEXTJ violations raising IDNAError instead of
  InvalidCodepointContext.
- Consistently raise IDNAError for empty labels and non-ASCII bytes
- When decoding a domain, add a display argument that will pass
- Add a command-line interface (python -m idna, also available as
  the idna script). Encodes or decodes one or more domains supplied
- Enforce DNS-length cap on individual labels early in check_label,
  length checks, and reuse the shared _unicode_dots_re from
  idna.core in the codec module.
- Use raise ... from err for proper exception chaining and
- Allow flit_core 4.x in the build backend.

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 .../python/{python3-idna_3.20.bb => python3-idna_3.21.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-idna_3.20.bb => python3-idna_3.21.bb} (84%)

diff --git a/meta/recipes-devtools/python/python3-idna_3.20.bb b/meta/recipes-devtools/python/python3-idna_3.21.bb
similarity index 84%
rename from meta/recipes-devtools/python/python3-idna_3.20.bb
rename to meta/recipes-devtools/python/python3-idna_3.21.bb
index 1baa2f1c264..4cc48b60977 100644
--- a/meta/recipes-devtools/python/python3-idna_3.20.bb
+++ b/meta/recipes-devtools/python/python3-idna_3.21.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/kjd/idna"
 LICENSE = "BSD-3-Clause AND Python-2.0 AND Unicode-TOU"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=9a6c29079fc90c29d80332f44d2625f2"
 
-SRC_URI[sha256sum] = "a7db850025b95ded1eae8a46181a1a6c56c92c96f0e2b005d9ff8dc0210cab44"
+SRC_URI[sha256sum] = "13c8b14853c5c336eaab526f3390817e9c8fcd8fa175abdd1a7480a5c94f99cb"
 
 inherit pypi python_flit_core ptest-python-pytest
 
-- 
2.47.3

