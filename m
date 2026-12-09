Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8343.1796855599168026412
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=aMDxBB4c;
 spf=pass (domain: smile.fr, ip: 209.85.128.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so9408945e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855598; x=1797460398; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TJ4Gi3SRzqh/rZM93x7lqvdFV3+Gq2Wv2j1atw7JCFw=;
        b=aMDxBB4cbQKLWKESg1vbYgk/4oXNp/A8UR8/gLfdh/N3loRNroezlTWSXLu75erlDl
         gmaOAq+0EZ/shaa0ZVTMYkcfY84d2Ofmiy0ObVaatSpJ3klnVdBeN7sxZNHwG/9nWNY0
         TIoVJW3iMADsYfNdTe7XElJYnJ/cMgF+4oualvCNZFEFOWd0aP+LGj+PAnhsV3D1o7E6
         WDr/lbHeGY1osJ/nE/JrKgEtdQNXYhDW9P/eT/1gI3N0oOeb+VfONRlidRm/twI/wPYj
         qf0lj+LpPyGNP3rgiahnpPYH5vLPEB9oP/xkS84+GAE1D1lDMEfPwfKEIfzXAmTzfjVa
         ZWPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855598; x=1797460398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TJ4Gi3SRzqh/rZM93x7lqvdFV3+Gq2Wv2j1atw7JCFw=;
        b=OUuI5ICxl5feh3OBtr+wCYHgNOfzxMtoJlrp3lONyiTg+qBPsVidrLXYgJYreVtoNo
         7l90O/s100er9C05yN4ZhyHIOPZHkWZriLy+qx59HTf7T7cLkQDzrMgsOy2VwnuQAhcj
         6eIy4xIDvMjZuHwOcOw9iok1SsV834EJ/RsKwIeBmXXEd+2agQUACZdfu2B1uPA5upg4
         HTBsrRecG84ZSg1RklGCdnAsGcmgXiMYnnHAEAO1a5gux7bRYgpXm2JfFaZdt6x8AHWL
         55X3yDW10kzQJKSuFTdih8i15US3basvVQ15+uw9hgduP1HONljOfslw/Um3fDQAxGPH
         1j3w==
X-Gm-Message-State: APuU4Z9N7sXczHm81PGm/ZSCESWmHt9OJxbGds2C20rRBnlVE1crkRvB
	QKdPIFAOQe5Lyvxmjmp/7TfCPp9u5+Pw54w964bFtJCG6jalHrO0Fj2ch0Hcx/V6nmuEdeuIz1e
	wk+O9piE=
X-Gm-Gg: AZFdTZf9j9SrqbdMmXbfayOW58Lfh6IPbGHBBXb4Wqp1bdR1oqdjn1CC/hFL2yka5Rq
	WAKQlqgFbXTREFCIKBi6685z8nTOmfRcBQpdVOYVlC6ifnzBQ2NjJu61sQkvsbq0iyZ4zGihCfi
	hsBDJjUcZpWqN8hdtxD4D7+u8xyhRHmRywRdQ/s7XLELYEcZjdXcQ2VrlzeuWNY9T6ZOg8qOqNq
	RPqqlwCELzLrWRjxvZQ9zpYt9gqkKac8esH0LecYeCulTBdk2j6eHNeZvfp9wxYdK8k4cHwWad+
	AaPbhE2Fy9dupsmUY2Y6m3rAB62z3A+V4iua59gV49HUbRmlQsBvTgkJhilh9XDMt7UBu8kCe9T
	DI5FQX8rq5ZLkfnO7h4yRjIyBbOV2ttb/0S3u+uyrKvbgbuCt36oLAQXvE8ps/V9+r6DbSfPwSE
	lnO6QWgLmPMD1bMjjVkxJimsW5zeSce8V2FWPzKvpW7I5ZCMPAqKieUBpjZCkQRQIj+/5X4zjab
	tHmI9sgO66Qrp/nQTUv0Jq74cXeTWDt+9wC6sW5s/NDRJ30FLcVxMji0l6TwyeqZVt3D4zSEZ7S
	pNBj9XQJMgvVTHmpxk6S2iNDvOCYrQiGYaHo7275mr6Q/RIq+ETPVhSSAVRhHSdi1vaBtnS5Qrp
	69nJhNGZTZmL9xWqOk9oX7NlaGELl
X-Received: by 2002:a05:600c:8b67:b0:4ab:e27d:e241 with SMTP id 5b1f17b1804b1-4bc0ed1e1a8mr91573965e9.15.1796855597706;
        Wed, 09 Dec 2026 14:33:17 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.17
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:17 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 74/76] toolchain-scripts: source target-specific environment setup scripts
Date: Wed,  9 Dec 2026 23:32:15 +0100
Message-ID: <70c043679a91966bba04afc3b6c8b3754b5528f6.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252480
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

Fixes [YOCTO #15061]

Source any *.sh files from environment-setup.d/${TARGET_ARCH} in
addition to the existing environment-setup.d directory in the generated
SDK and tree environment setup scripts.

This complements the rust-cross-canadian changes, where Rust
environment setup scripts are installed under a target-specific
directory. By sourcing only the scripts that match the active target,
the SDK avoids loading environment settings for other target variants,
such as mixing 32-bit and 64-bit configurations in multilib SDKs.

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit d4d39fede00aba9210f38fd780b7fdaee99fa33c)
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/classes-recipe/toolchain-scripts.bbclass | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/meta/classes-recipe/toolchain-scripts.bbclass b/meta/classes-recipe/toolchain-scripts.bbclass
index e971b9a2706..2e608021152 100644
--- a/meta/classes-recipe/toolchain-scripts.bbclass
+++ b/meta/classes-recipe/toolchain-scripts.bbclass
@@ -174,6 +174,11 @@ if [ -d "\$OECORE_NATIVE_SYSROOT/environment-setup.d" ]; then
 	    . \$envfile
     done
 fi
+if [ -d "\$OECORE_NATIVE_SYSROOT/environment-setup.d/\$OECORE_TARGET_ARCH" ]; then
+    for envfile in \$OECORE_NATIVE_SYSROOT/environment-setup.d/\$OECORE_TARGET_ARCH/*.sh; do
+            . \$envfile
+    done
+fi
 EOF
 }
 
