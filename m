Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.61645.1797893666945256465
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 14:54:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=I4tz8osp;
 spf=pass (domain: gmail.com, ip: 209.85.219.51, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9249ee83464so1011546d6.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797893666; x=1798498466; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/BdIATtp6JhGhICwAAIL0nQQOXJsGOrO8Lqz59Vc8XE=;
        b=I4tz8ospgIXrl8pItYCpyJMRwRh6IeBy/I4QxHFYdlTrEg63RVuKvmvjiAMElGLPPv
         gVPQg9tA691nOomNRF+rSIguPi1YNwvS/MQUsnBwZ0mKTXKjsNl2Jk2eJynNHmEbjRZX
         UvDtL0OzbQgcvV3oTbA3Q/oAJPDlzPLPsD7NCjyRAytZV1/A0j5S0y/jxQmqbrzvlmyA
         d03cbFJxtNfb0EAFkYCjgR3WdCs5iMN4I3dM4ZW2KGCv8pP3LS4bTJ5sdj13jkMUmBfx
         c0JJhzPxGO8LVCUl8VnxIewn/ic/EKo/Wfab+vw9ve9lZCki5HemX43X6BqmyNb9gEGt
         BILw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893666; x=1798498466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/BdIATtp6JhGhICwAAIL0nQQOXJsGOrO8Lqz59Vc8XE=;
        b=Nk5LL0ZlqKm3BPVinahWI3G/W/hRKYnK5HtBTe+K6MU0eAHM6DtBOP7/oV+ot3DOB+
         dJim8LHHh+ZX+lWszuREircbuHpb5BL65vGTw6U311+45nRgZrjpWSGGohkrhNf6JpLO
         W6KOO80k65dw5/1P9QRxi3ShLRtgKg+XgP6Z05LRXNBBD6onUh3PDAVs/rcbTpCfo5iw
         15RPiJsXHQSS1f23jnwC6hxglhrcSZ6COY2AXjopLYX+VLShGmmOYwQ6Uta7nc1xQpds
         du/WKP1+muMy+C5Q86liMZP3JmvKirmZD9dshmruzugi7ABhZMgoSLqFJZbidTVNho3f
         RTyQ==
X-Gm-Message-State: AB4q+uEThhzNFoDT5g3oEVMqD6wTfumbSuq19UCG1i2ZZwNyFQkHvBq+
	sLcDpo2d5DXjUh3OJLBckaACkhvwj3kqcbMI/d6huaOW9wrKjxJZZIx5pM4Ixlg2
X-Gm-Gg: AZFdTZfETxikk3ljvhUVaVGbXaCr60J31kM6H0snbqnnSVQ0BTGvQdMg21okv7CE++G
	GPVvIK2LLjAY3mcYbxnoGCsDM0ef+FdSnhhD8uGa0AnQfANm/NnD8Ok96l5KRwDYsB0JkgqbEYp
	1N+hd3H3QI5SAJasKUQ4Dzf8z2tl+qFKQKyfsj3EX7VAHY5pegbzeyMRzt3iYqDqRC6uzib3sHI
	sLj/IsbUayNW07lPzK/bV6GZusgFVq34i97d2xR8mBhM5QDj0oQeRErXnXzGANuKTjfS3EehxC5
	+cCn8RAf0kC+GBpUhyrzIrNzwzO5JC9zgEBmgaT28ArDXGsNLmIu8Utso+w0WA1Ekrs6Us/VWIV
	8DXXd7x74Kc+jlwLdst6wM6T7Dv2uKRpNMirZPbcSAPtz1UUXuA84EGYokppBRcQDYO0uE4igK3
	uNTdh30w8eij3bjT5tKQd6laZUy0VHItaI1whPXpA8KQGYRX4d3TkJfrRuLTojViPWD5c+n76Sm
	eJ0j8MTSY2JeTVXOccMS84FeYocXw6B1UKrwV4wu5I85B6zV4Yl7caliS/0yG4RtrFZrxfxZbBp
	XyQTk9coZxu9TGCHuiYlbxI76O5Gv4vNU9+btyvR1eK8Pg6AO3bYI7z+Jpc4DO7eqUJzj2Z07Yc
	w42nTgaDQmyMRIJqI+8Epqcw8Gytx+kHMagAkGxyen67ZR52dnd/OS1n0f8UlFJ9aFVhQKPg3hd
	jxCJr+tYZGgIn87SpF93dQCnnPZ/A3qDMkFBnrfkBLSAhpCv+Xn+En1CFFeES6trfX
X-Received: by 2002:ad4:4ea3:0:b0:924:92a8:f75e with SMTP id 6a1803df08f44-9249fd055bdmr7298916d6.49.1797893665793;
        Mon, 21 Dec 2026 14:54:25 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247e60325dsm53632896d6.28.2026.12.21.14.54.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:54:25 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: mengcc@amazon.com,
	raj.khem@gmail.com,
	richard.purdie@linuxfoundation.org
Subject: [RFC PATCH v2 1/2] kern-tools: bump SRCREV for merge_config.sh AR, NM and OBJCOPY
Date: Mon, 21 Dec 2026 17:54:22 -0500
Message-ID: <20261221225423.3863921-2-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221225423.3863921-1-bruce.ashfield@gmail.com>
References: <20261221225423.3863921-1-bruce.ashfield@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 22:54:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253500
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

The kernel's top level Makefile assigns AR, NM and OBJCOPY itself and
ignores them from the environment, so merge_config.sh must pass them to
make, as it already does for CC and LD. Kconfig tests all three:
HAS_LTO_CLANG needs the LLVM ar and nm, and X86_X32_ABI needs a
non-LLVM objcopy. Without them, a clang kernel's do_kernel_configme
drops CONFIG_LTO_CLANG_* from the fragments.

The tools are only passed when set, so other merge_config.sh callers
keep the kernel defaults.

The update comprises the following commit:

    5acdef9a76ac merge_config.sh: pass AR and NM to make when they are set

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
---
 meta/recipes-kernel/kern-tools/kern-tools-native_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-kernel/kern-tools/kern-tools-native_git.bb b/meta/recipes-kernel/kern-tools/kern-tools-native_git.bb
index b5a697adbe..ce70825771 100644
--- a/meta/recipes-kernel/kern-tools/kern-tools-native_git.bb
+++ b/meta/recipes-kernel/kern-tools/kern-tools-native_git.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM = "\
 
 DEPENDS += "git-replacement-native"
 
-SRCREV = "f014472539e4f0499328de5143761414b80da1af"
+SRCREV = "5acdef9a76ac1a9502d59c8f0d0e06d5c5e1cb4e"
 PV = "0.3+git"
 
 inherit native
-- 
2.43.0

