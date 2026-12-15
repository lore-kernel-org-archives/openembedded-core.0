Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1537.1797378006515836262
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=c6ExZj7X;
 spf=pass (domain: smile.fr, ip: 209.85.221.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1099175f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378005; x=1797982805; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5qTmSdKkrMRvGF/Ste2lZrgSTnQxYGNaY8sgOfdyW2I=;
        b=c6ExZj7XvaxhXDwXFSRBqBNjFB+TkkXhZVqc0lYvfRW4uvJtSKQAxo+X8vXt+Dir/e
         qmFVIFk8C/C6WLT/cktQ1QAfxoszP2PM3omEWDzIBTC/qit3PvSyHpfBrkVEmMTB//BT
         irl6OZAATEVWVQb1eZ9tfyvBP5wYiJ+bY9PiVauAna1HGIK28FXKGkeCByinVZI7R48D
         4cs9O0ejoZdo7IRuCtQ/5WpxGZietwyUW1VODR4MNld3GWTiL2RRKUPA52WxSmB5/YnY
         AeGoNp9Ke89OcYKWcAHQu1qBeeIuyRbvPDzctR/Nnld/ZseSFzzO0WC7qapNo+cHcRWH
         1q9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378005; x=1797982805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5qTmSdKkrMRvGF/Ste2lZrgSTnQxYGNaY8sgOfdyW2I=;
        b=zPk5Li3tALeuet49/lqGIwrHsXTpDvW+2Gu8YBpTlgHY19aRz7qUdAaQ9FGTNq0GBv
         MVQX7Redaj6dxkFBIZN3niB6x0nX3fMYKVeShsOWNaGo2/Mn8+Kxz7RbEhtIXgyAazKz
         etVylGW3y9fa1ezNerq4ZMNTjujw4GeI2POApeeR5WRkA+5eh9m6l0KBVv2H10tWOUm0
         U0R/HztHvWv4TFSEDRAj8znAVZDuBd/jAD8YzOxHiZ0lproikgA0J4yN7uE+Eb9UIUFZ
         ZVAxBDentaMdnIR0e/+fmJHc33X8+21Gn0ItdTyjc5M84KRRRae7ZhSaWfHfg3JAtQfg
         nogA==
X-Gm-Message-State: AB4q+uEpFFIoCb7Sbur1q+9cp1EOoG6IxC59vZULCrsZQ5RjYZFlrV/w
	YEEOAP33436KCfDZHkMPWSArhP5xZ4thj7Oml41XEokQoDAuUwAXig/DedwId+Ewi9JezsgNklO
	FVsN6T+k=
X-Gm-Gg: AZFdTZfW0GyIX5uceXYCrXQwEj3jcsBvK6x5pytKwPkWko4ISkJN31xLOCVCrfyJwgT
	kQynI1yjARn28X/K/04PClK+9RoOcpRW9Y5H3a1eVtI65olYlAK60i07uzCxkqeqh32e/CP5bFR
	+o24pJ9Ug++UQSp9m7qfkcJukQuaAG98JjLZG2rpQ2c/vYMg91RadjPeQ/xJM377Ej3ck5WBZKG
	R+VaJ6opHTUOtYQiI74Fx0ZyOy/zkqtjxs7Q6F9R2S/D1C0d1KrqgLbeTsMeGpiLlLpGAecuZYm
	OksuPqN8dzMvkU26EAVFxxkVbYgX7eRnoqlpTKKJFk0oi1+z/GrgAILa5IMPIH8pJQCzTKgolbf
	9KYPBnSAvoE4e61+LdQyF+aEco0yVi4DuMHPRaujtZNvAGq602hl+lzgmEJT3Nfw3/xcHtusaSU
	5FVXQNzshGIkgVWN8KWsNenM2ovys+KYE2wr4EkNZQJPoNPEU0Ws0hM/kV8qlP/56Xjavd7iHA6
	I2aPuAwnccIH1o+nHEPp6zu8seGX9I2UMW7wmgrJsCLZblK7EbRiSK1on4qYVaoy87qEQj6FaGw
	u4njOp+QoKDxiwIMDYpkr5GI5zOvlP2qRKTtVFOMdm1V1bIqx5VMW1JEEsiURpyimF0Ix2+RYMz
	gJM3eSzH6/0XSY0No5X7m2OSi/CgooRRRPRLqzzBXVYvpUq+/4Z0=
X-Received: by 2002:a05:6000:22c2:b0:4a6:5a2a:f4c4 with SMTP id ffacd0b85a97d-4ea7ff10b7fmr651625f8f.37.1797378004988;
        Tue, 15 Dec 2026 15:40:04 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.04
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:04 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 55/78] toolchain-scripts: source target-specific environment setup scripts
Date: Wed, 16 Dec 2026 00:38:50 +0100
Message-ID: <3bac08b85c8de96858c191544f182a1adfcf008d.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253012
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
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/classes-recipe/toolchain-scripts.bbclass | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/meta/classes-recipe/toolchain-scripts.bbclass b/meta/classes-recipe/toolchain-scripts.bbclass
index 3c1ceb32bf7..809eb91f65f 100644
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
 
