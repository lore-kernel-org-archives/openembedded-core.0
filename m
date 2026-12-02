Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.39682.1796228103670770789
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 08:15:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@baylibre.com header.s=google header.b=X4lg0Ne0;
 spf=pass (domain: baylibre.com, ip: 209.85.219.52, mailfrom: tgamblin@baylibre.com)
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92182125ec0so75608556d6.2
        for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 08:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796228103; x=1796832903; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/l1PUvmF0jWa3u19j/oJX9EPhtlWsSlyyKb0Cor93eU=;
        b=X4lg0Ne05VS22lT0N4HY1QaYy4AVqc5H9TAki5OcWR0hqscGzOHm3irZgxRGLayWQi
         qvP4mLWLFzWzl0IBUDeYKt/V4dxZkkQwtzd1E41/hMdTa4lgTfoDkykzZAt/ybd4OIfv
         p9sxcO44Wy8Yr288ta6azQCNNQePio4vaY2V5SmWjRWmcZbDGI0l1XgL3/etB2TtnNZn
         pwquqAlTgw3jNsp1KK4qY4UasuptXwQaVIfJIbX8j8I5uzuSlusNQm6e9O1kl/KrWL/O
         HGc8ocT6DF3sVMOnd2r7RSSzx9oo7a2TVAoDPeNa7c4ywlzbAVXJsXWZtA7PWNZQjf9+
         F39w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228103; x=1796832903;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/l1PUvmF0jWa3u19j/oJX9EPhtlWsSlyyKb0Cor93eU=;
        b=ovDJpZMu1myqlvjjG7jOEyBAf/uTbP7xnG6L1Sx0MEsPf0sSyxL5uLGqwLfUgQ/3GU
         8Avssi2BGJBnXSnccCQehk8SW7QuQs6LyYI2FgeUCjYwME6ks0khRMHRX/VJrajbwt+Z
         8aUHn1CM8MQ5JIQDMNuGaFlzYLm6CJRNqP34y094rFf7JYyDPByZnwQ+hiGcpZFLcNuW
         tTwLwGPMjjdMwQZa+Tgs/lah/YFWD4oPjuLcCmG9gmJV0coqt0RD2NS4jpar1lK/yLM7
         jVamWDb6mX3b9TbkjsxF3aOaRat9HVWvMANYBF3IhcKDmUg/R27twV0AePIrBiDCsTt+
         smRQ==
X-Gm-Message-State: APuU4Z9wufvaJyCRVSt6uvS8F/FAo5T+Aq/VLIL7nbr6CvHws2k7Ox4R
	gRT86azZMYZV8Fv7gKQtf+eyfcbC4Jm/yRQ0lTfZH4O5D7aUOeapSY0CZ19CpWltAd8s/rp7slY
	zgE9O
X-Gm-Gg: AZFdTZcsQlc2ZdvmFcFp4MIg+5m4llS1XEYBQklzh/tWadPlfmYpTGHidWbVONiH/F0
	ZGoifWpy9YfIuL9T/wPQC+9AT8E/YkyhY+idDUimvAQ7NvhfPGeAcpzRzlNdVEyz3A3xdygz2D9
	/gSqiQUJK3uMwpxD6R6yhGBRJIf1k7FltKRXW9BGH0Tz4TDhzz4kBEel3vtjmsY3ixweepKV7S3
	g1+YJUKzBWiZFpZVC5MX6cuZ9EbxaTV7jw0OBo28QVlpRVdU3ExBBxop1N8jqICnVwn7NsZgtIe
	dOF8fF9Xl3xFRGGUT4mvGmUiH6OqPNkEBHEboXawqeqSbmiC0ABOOpKQxdJ5CfLSqjKdrm1HCR6
	mtZzcCPkiIZAXlmre4sqhWsX8KASCBK/sui4/iLgr72sF2V3tpiSrTSEDJIkOAw/bH26b3bVlC1
	n7jfamSxJTIOybj9zfdAzZVuFGSBgRslT5GukkTQQ/KuXdJWNAQlRq6fL/L+iKJLVW82P2x7ynF
	dI7p8JPoXyfHUS7gHOpZMV4OjBnnAwgJvIIyw9Po3IuDXnrREpGR+3Bcqn0ezTyRy/dKOFK5JWr
	O2xi+rnkFY+XSoiTavyBqiTlwkBJp83M+rrwP2DKUSZkb38kNtNQ6BHRtrV8CZL1oOoOUcW/BR8
	WHB93Qfxv0w==
X-Received: by 2002:ad4:5ec5:0:b0:921:3e26:9994 with SMTP id 6a1803df08f44-9213e2699camr772366706d6.38.1796228102485;
        Wed, 02 Dec 2026 08:15:02 -0800 (PST)
Return-Path: <tgamblin@baylibre.com>
Received: from megalith.oryx-coho.ts.net ([2001:1970:3847:e000:e8bd:ca0f:c232:9f10])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a08552sm351123076d6.34.2026.12.02.08.15.01
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:15:01 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][PATCH 1/2] gnutls: improve disallowed test matching
Date: Wed,  2 Dec 2026 11:14:59 -0500
Message-ID: <20261202161500.713127-1-tgamblin@baylibre.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 16:15:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251845
Content-Type: text/plain; charset="utf-8"

run-ptest is using 'grep -w' to determine disabled tests in
is_disallowed(). If a disabled test's name is a subset of another, e.g.
'mini-dtls-hello-verify' is intended to be skipped but we also have
'mini-dtls-hello-verify-48', then both are disabled. This old matching
mechanism was actually disabling six extra tests, which are re-enabled
now.

Results before change (qemuriscv64):

|gnutls test summary:
|--------------------
|total: 382
|pass : 367
|fail : 0
|skip : 15
|
|DURATION: 227
|END: /usr/lib/gnutls/ptest
|2026-12-02T15:17
|STOP: ptest-runner
|TOTAL: 1 FAIL: 0

Results after change (qemuriscv64):

|gnutls test summary:
|--------------------
|total: 388
|pass : 372
|fail : 0
|skip : 16
|
|DURATION: 224
|END: /usr/lib/gnutls/ptest
|2026-12-02T14:58
|STOP: ptest-runner
|TOTAL: 1 FAIL: 0
|root@qemuriscv64:~#

Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
 meta/recipes-support/gnutls/gnutls/run-ptest | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/meta/recipes-support/gnutls/gnutls/run-ptest b/meta/recipes-support/gnutls/gnutls/run-ptest
index 1d6999669a..34cb6cc12c 100644
--- a/meta/recipes-support/gnutls/gnutls/run-ptest
+++ b/meta/recipes-support/gnutls/gnutls/run-ptest
@@ -25,9 +25,16 @@ rjob() {
 }
 
 is_disallowed() {
-    local key=$1
-    $(echo ${test_disallowlist} | grep -w -q ${key})
-    return $?
+    # grep -w treats '-' as a word boundary, so tests whose names also appear in
+    # others e.g. "mini-dtls-hello-verify" in "mini-dtls-hello-verify-48" are
+    # unintentionally skipped as well. Make it more precise by checking if
+    # test_disallowlist is in '<anything> <test_case> <anything>' for each test
+    # case, which should also be faster than running grep or another process
+    # each time.
+    case " ${test_disallowlist} " in
+    *" $1 "*) return 0 ;;
+    esac
+    return 1
 }
 
 # TODO
-- 
2.56.1

