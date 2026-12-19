Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19116.1797702972702752718
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=aJwrLiXN;
 spf=pass (domain: smile.fr, ip: 209.85.128.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so30089355e9.3
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702971; x=1798307771; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cCJ9HhbwKvRG88Uz9nLnZAj8KkKx4+8g72wdYdiBiKo=;
        b=aJwrLiXNWT+T5mrLj+IGJKbnCG50PosjoMjeqOCoNLfnbVcv83l0O7IIB0lOHuyNHu
         j29zC3NK/SpQk9BQsJkSB1Y3Lq14BzM3PXrR7Qqc9y1xGfoF98wHFNq76FyS8/q9Cn9L
         kfxlN5N9bYzZ/NLEp1WOy8Cf1S9zY7Mr50ijFRj70S6GK5E/GEEYnhJCgyS/0KmFQsgf
         keXOnWByKkvGFPrTTkufKseViYsvFyaDEr3TvGt4r42M7RskTVDVPqOfXebKDXMAtZTV
         2DxbpjPLELqnizF+zlGTV8IEa1CGdAiLMyWpaIhnQQYO536i9Vz4x5A0EYujqEhMh5da
         HZow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702971; x=1798307771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cCJ9HhbwKvRG88Uz9nLnZAj8KkKx4+8g72wdYdiBiKo=;
        b=rH8PydB5UPLng5LWtaZnMYygNwg3oayMlZc1O43cJxMFHTNjmOv5REE7jD4OnXkjxC
         mdvLt6LUEz0I081pFW8VJxGqXH4d7EmgBMopVziIykpWOrnIkZ9eFAmiqe6BqRZ7gdaY
         YQg6w/j648myS8z4lQ6rt7mgzaJGLz09b+prE3u0Gjynhs8vzzAGuk0KKC48O0nrvqSi
         mZjne3AhnvU7ks/l85Iya840lpg6XxfwBg3i0L671684inI2B5ESBTy+4wTRFx05WzCZ
         S/y3TtUyWiPnmYo0k1kgpPin83RF9Jbrmh1yRIz8zC48cPTPvaxXxKsspz0cyRNfTno1
         KgUg==
X-Gm-Message-State: AB4q+uHcH4hXH/e8iSQmC9xrUn+cxfvneNC9+znY1R3rMHDQBtMaRh9Q
	Y+VFA34xbGDlKkacgOpPi5ylWFeI2SYeRoLbIWkor3tv3T3Uyc6/uxSOmtxd9gQAlRIZJq3SRkL
	3i6fB+9Y=
X-Gm-Gg: AZFdTZeEzNX43+sUA88+9jaFfAzdWkXlZwkfMPlKaqTNhQI9u6ZLkFEVrpOKCiypBG8
	JtnR4xomiWdqWEqfjL+nekzOWmmrOaW0PhWTSsv2Kej+pMhjyggnlQ5ppjbgakN9NfriTnX4eS7
	EJpzHCxk7dA+rnFVl4As5SpRDzrmgEUzdlWLSIRnxy4gk2HEdYfdwL5UKgKHfvJnYY3JYLJfB7/
	RRGgR7w/BQ4oVX51lVUQmFbRP+aaGTXdlsa+bvqYFfKIY+h4uAleNVvGMt/gn9slEaRTFjx3ig+
	6dDMdZIcLy1V/V6H4D8Ny2QfnQkT7e2kiTriroBGN6Oa9ZqxHS+TWMtVTnxR2wOwmxV9VQBzVFM
	1zuSfHaGELxCk2Xj9UBbTZwcMjZsUFnH5tf2GoiwBcHeqbFSw4taXIiZ8o7y4tVnds8piJ0xM7J
	/4KpX8yNynG+2wF6Sw48T84+7eFkAgXGnOMCDVdG79prJNG7DkTzb2Jmdn6a6eEQFSxs1pvMZMy
	fY5hYhzdPVBFz15ZUf4kBZSoFftKt5RxQwrP6aED8vJqTr+Z1xQFkGlLSfl3oDJqJa7wXS4sp1a
	uM48lmQctZ2Fky6q+Ihd9U1sirivUFZ8xnXzs0ElhzVuRApLcxF/nE+tynnM/NOHpuiF0WYUmvu
	fIHbGPXZj9r6O1uQyU+SgSM8CNtFi8ERJ2194t7NJTOxoF6gwIQ==
X-Received: by 2002:a05:600c:4ec7:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bdb28c1f52mr39421715e9.17.1797702971192;
        Sat, 19 Dec 2026 09:56:11 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.10
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:10 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 08/25] ruby: upgrade 4.0.5 -> 4.0.6
Date: Sat, 19 Dec 2026 18:54:11 +0100
Message-ID: <04c2bbb78e27022d8703ba44171c37f77b33377a.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253390
Content-Type: text/plain; charset="utf-8"

From: Ross Burton <ross.burton@arm.com>

Bug fixes only, upstream release notes:

- Thread.each_caller_location(1, 1) segfaults when called from a cfunc
- heap-use-after-free in rb_vm_ci_lookup under parallel Ractors
- defined? returns nil for protected methods defined in a module even when callable
- [BUG] should have cvar cache entry
- YJIT misaligns locals when there are > 256 local variables
- GC compaction breaks compare-by-identity sets
- invokesuper from define_method in Ractor can call wrong super method or crash
- Array#sum takes slow path, does not perform compensated summation of Float elements when init argument is a Float
- Float#round(n) returns a wrong result when n is big
- Float#ceil gives incorrect result
- Freeing a mutex locked by a fiber inside fiber scheduler can crash
- Crash when modifying instance variables during inspect or Marshal dump
- ASAN heap-use-after-free in rb_data_free after TypedData dfree frees dynamic rb_data_type_t
- Constant-folded /o regexp crashes with dupstring of a Regexp
- $! stays as the first exception in Ruby Box
- Split the root box into the (newer) root box and the master of copied user boxes
- Segfault caused by ar_find_entry_hint() not checking for conversion to st_table
- error_highlight raises NotImplementedError for ArgumentErrors that get wrapped
- Inconsistencies in type coercion error messages for integers
- IO::Buffer#locked leaves the buffer locked when the block raises
- parse.y regexp crash on invalid encoding
- Stack underflow for partial DCE and loops
- void value missed in parse.y
- Segfault in PRISM while Bootsnap compiles aws-sdk client_api.rb
- Unnecessary context-switching, especially bad on multi-core machines.
- Keyword-only method silently accepts a positional argument
- parse.y interpolation inside lambda literal
- SEGV in branch peephole optimization due to label/insn struct aliasing
- Ruby's default SIGINT handling ignores Thread.handle_interrupt masking.
- Enumerator::Lazy#to_enum does not accept method names as strings
- Signal.trap(:EXIT) exception only shown if at_exit also raises

Signed-off-by: Ross Burton <ross.burton@arm.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(From OE-Core rev: 1a1d2e4179e3b36cec01e95911f7e695957f3551)
Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
[YC: Changelog: https://github.com/ruby/ruby/releases/tag/v4.0.6 ]
---
 meta/recipes-devtools/ruby/{ruby_4.0.5.bb => ruby_4.0.6.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/ruby/{ruby_4.0.5.bb => ruby_4.0.6.bb} (98%)

diff --git a/meta/recipes-devtools/ruby/ruby_4.0.5.bb b/meta/recipes-devtools/ruby/ruby_4.0.6.bb
similarity index 98%
rename from meta/recipes-devtools/ruby/ruby_4.0.5.bb
rename to meta/recipes-devtools/ruby/ruby_4.0.6.bb
index a0981bf622c..3e9381ba638 100644
--- a/meta/recipes-devtools/ruby/ruby_4.0.5.bb
+++ b/meta/recipes-devtools/ruby/ruby_4.0.6.bb
@@ -48,7 +48,7 @@ do_configure:prepend() {
 
 DEPENDS:append:libc-musl = " libucontext"
 
-SRC_URI[sha256sum] = "7d6149079a63f8ae1d326c9fa65c6019ba2dc3155eae7b39159817911c88958e"
+SRC_URI[sha256sum] = "837d299e8f7ddf2be31a229a7a7e019d354979825117989acb3b32b1a9be262a"
 
 PACKAGECONFIG ??= ""
 PACKAGECONFIG += "${@bb.utils.filter('DISTRO_FEATURES', 'ipv6', d)}"
