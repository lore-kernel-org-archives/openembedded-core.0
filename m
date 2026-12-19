Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19126.1797702980839087280
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=C3kNZkRi;
 spf=pass (domain: smile.fr, ip: 209.85.128.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so11351285e9.1
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702979; x=1798307779; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wwmLZQYfy+8KZrPLR94ogpRNypD+7Ieg7qkzuFwuXHs=;
        b=C3kNZkRi4AiCN7/IZEC6p2UTyOz+vNyEd1tqUmPcWyv5HmSGx/jBabQdAXdqiv0+dJ
         c0UPRlRboGBrVDNy+dB0ZpfE7HBkFlUXfjlaOTzimHIkX+Uvm9L4arx0f5X59+5ncxqf
         Tw6qRZOsVx2T0TfIUd1/nNNDx5rI9sIiT3s5StfMpViXhQA2qNIyl5ODg53XxIeaM8ju
         beS+K5/R9QTwnabiT65MmKFuXm/Mjx+r5rRZPR+mMHd7oLo6wMJ8Brok0viq7R0fp1Ph
         lY7Cv9tgpOkOejKRJmKxsyz4czAWMHCYBSvvjfDaeC6Ov1n9cxjclsuWhKitr+noTYBd
         k4dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702979; x=1798307779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wwmLZQYfy+8KZrPLR94ogpRNypD+7Ieg7qkzuFwuXHs=;
        b=i8/2cnfuRy6Byhri3h/rA2QMO5v2dZAquGk9Hs7DX2hTaZBD+wiei26k2YvX2Mf+dw
         EZSoFGAnbMx3uPSaQVEfddLvve7nwIuUJZoptqwwnFCsSjA6MVUnzrP3S68o0ACE3W9Q
         o8TsfBW+AgEJHSsGUFXNFqed3GUd4fWZuNNomp3OAACNv8Uo9VIndEo+U7Vxd/6Rpn0J
         4YKCACQ2nHCxr2TkEWrBwZ2DXVusFlyFK/QMVYwNi4H4/34yOPG+LAgkn5hRc7ARlqHQ
         fhZVc+ENkN9b9FRQUDfib3zcoX8lC0JhJHYsUqcbbhLU8fvNpnFnZWAHgcwjldB21h5u
         FzWg==
X-Gm-Message-State: AB4q+uHXkwRCyqGotZiaF/NdFAMXvvDVvngNHrmj4ngGWjpb51MUBaTW
	fUtL7vWtHVYI8JI44vLMgOqEcDZlT5BraDVk/gST2I+3neIBHFAkqWeQz+c5u23lQYe2rS2Eexe
	/VFDDmpM=
X-Gm-Gg: AZFdTZfjQ2ISYGXuFLZI9PZR43B0ZWFzNNfR8bTBtYyxexZt/v1vDdq7TT6CgjM7Ed7
	wORisY2Dyf1O6RLZPFGz0qtcYl1ZnztDdxUukr2f+odbetiVXG4iojEjfQHWpN781ugeMLtM+qi
	7RKcpfRmnxynsSkDv2iMau6P8uvr0xeLkqCDvs/KxDfolIuGa8nPsnI1pGo+kKHNN7alDwsjkwL
	IqCHcFPZse9dK/Lmw1q3+0WMdOT0NTmlGun2uDeoZWGTCuBNXPs5qbi+wJ7i87+yzICQlrqUOUg
	8cUJZE2hazhS8M6PPhU1+c/UvADnQuT07P3x1Z70lzlOakyBLHvRnlUgmgaTPXVQg8BawR8s77q
	6OaOtX4u+1f5Ui91VLiGOPyE8C2qy5tXCEs3YuYZbwP67qbrJUBVvxTRNs5eQL00/7McAV4K4xF
	hAUCurpG58B7BZlez2GA7ybAqudxPxfrFUvTdVYLl2URFkbQFsPhGpUeM27O7NWqnFbokGr2C9K
	T5ZGA+gemse+Fs/RdOFxo5USYBa6pJsMartw7eOhP2UyQFdd940lcj/u90FPEmJixqzjXHatM3v
	IAGNb31rW1+NkCjjzh+780QckH9V4RyEv46ulEIquskg4vECHiVmjXf5kb44zrrQ6f2loQabI5Z
	bjRE+hTy2kCdAqBV6AU/hGHcBOohFMR10nFIGY6hzNEwPx3pq6A==
X-Received: by 2002:a05:600c:3509:b0:4bd:a2c5:1baa with SMTP id 5b1f17b1804b1-4bdb25860bemr40869065e9.14.1797702979214;
        Sat, 19 Dec 2026 09:56:19 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.18
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:18 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 23/25] curl: fix CVE-2026-87865
Date: Sat, 19 Dec 2026 18:54:26 +0100
Message-ID: <7b65a9335d59360d8f01833e351b01b9f5cde11f.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253405
Content-Type: text/plain; charset="utf-8"

From: Darsh Kelaiya <dkelaiya@cisco.com>

This patch applies the upstream fix as referenced in [2],
using the commit shown in [1].

Match hashed known_hosts entries against the requested host before
selecting the host-key algorithm. Adapt the connection fields and
SSH test fixture to curl 8.19.0.

Retain test3500 and install test3500.pl into ptest so the hashed-host
regression can run from the target package.

[1] https://github.com/curl/curl/commit/323c184b6bdf5b1988a10c0a61560666e1588149
[2] https://curl.se/docs/CVE-2026-87865.html

Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../curl/curl/CVE-2026-87865.patch            | 224 ++++++++++++++++++
 meta/recipes-support/curl/curl_8.19.0.bb      |   3 +
 2 files changed, 227 insertions(+)
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-87865.patch

diff --git a/meta/recipes-support/curl/curl/CVE-2026-87865.patch b/meta/recipes-support/curl/curl/CVE-2026-87865.patch
new file mode 100644
index 00000000000..c0135c8a314
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-87865.patch
@@ -0,0 +1,224 @@
+From 323c184b6bdf5b1988a10c0a61560666e1588149 Mon Sep 17 00:00:00 2001
+From: Bobbeh Rhino <bobbeh@rhino.Rhino>
+Date: Tue, 8 Sep 2026 06:33:27 -0400
+Subject: [PATCH] libssh2: match hashed known_hosts entries by host
+
+libssh2 does not expose the plaintext name for hashed entries. Check
+each entry key against the requested hostname before using its key type.
+Otherwise an unrelated hashed entry can select the wrong algorithm.
+
+Add an SFTP regression test 3500 with an unrelated hashed entry before
+the requested host.
+
+Closes #22874
+
+CVE: CVE-2026-87865
+Upstream-Status: Backport [https://github.com/curl/curl/commit/323c184b6bdf5b1988a10c0a61560666e1588149]
+
+Backport Changes:
+- Use curl 8.19.0's conn->host.name and conn->remote_port instead of
+  conn->origin->hostname and conn->origin->port. The older connection
+  has no origin pointer; preserve the -1 lookup port for port 22.
+- Register test3500 and test3500.pl in the older grouped TESTCASES
+  and EXTRA_DIST lists.
+- Use curl_host_rsa_key.pub in test3500's precheck; curl 8.19.0
+  generates that filename rather than the newer curl_host_key.pub.
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ lib/vssh/libssh2.c        | 16 +++++++--
+ tests/data/Makefile.am    |  2 ++
+ tests/data/test3500       | 47 +++++++++++++++++++++++++
+ tests/libtest/Makefile.am |  3 +-
+ tests/libtest/test3500.pl | 72 +++++++++++++++++++++++++++++++++++++++
+ 5 files changed, 136 insertions(+), 4 deletions(-)
+ create mode 100644 tests/data/test3500
+ create mode 100755 tests/libtest/test3500.pl
+
+diff --git a/lib/vssh/libssh2.c b/lib/vssh/libssh2.c
+index 3c25fe7..7c18ff4 100644
+--- a/lib/vssh/libssh2.c
++++ b/lib/vssh/libssh2.c
+@@ -654,9 +654,19 @@ static CURLcode ssh_force_knownhost_key_type(struct Curl_easy *data,
+             break;
+           }
+         }
+-        else {
+-          found = TRUE;
+-          break;
++        else if(store->key) {
++          int keycheck = libssh2_knownhost_checkp(
++            sshc->kh, conn->host.name,
++            (conn->remote_port != PORT_SSH) ? conn->remote_port : -1,
++            store->key, strlen(store->key),
++            LIBSSH2_KNOWNHOST_TYPE_PLAIN |
++              LIBSSH2_KNOWNHOST_KEYENC_BASE64 |
++              (store->typemask & LIBSSH2_KNOWNHOST_KEY_MASK),
++            NULL);
++          if(keycheck == LIBSSH2_KNOWNHOST_CHECK_MATCH) {
++            found = TRUE;
++            break;
++          }
+         }
+       }
+     }
+diff --git a/tests/data/Makefile.am b/tests/data/Makefile.am
+index 9fd7ee7..7a9b8d0 100644
+--- a/tests/data/Makefile.am
++++ b/tests/data/Makefile.am
+@@ -287,6 +287,8 @@ test3209 test3210 test3211 test3212 test3213 test3214 test3215 test3216 \
+ \
+ test3303 test3304 \
+ \
++test3500 \
++\
+ test4000 test4001
+ 
+ EXTRA_DIST = $(TESTCASES) DISABLED data-xml1 data320.html \
+diff --git a/tests/data/test3500 b/tests/data/test3500
+new file mode 100644
+index 0000000..86f0c43
+--- /dev/null
++++ b/tests/data/test3500
+@@ -0,0 +1,47 @@
++<?xml version="1.0" encoding="US-ASCII"?>
++<testcase>
++<info>
++<keywords>
++SFTP
++known_hosts
++libssh2
++</keywords>
++</info>
++
++# Server-side
++<reply>
++<data>
++Test data
++for hashed known hosts
++</data>
++</reply>
++
++# Client-side
++<client>
++<server>
++sftp
++</server>
++<features>
++sftp
++libssh2
++!badlibssh
++</features>
++<precheck>
++%PERL %SRCDIR/libtest/test3500.pl %LOGDIR/server/curl_host_rsa_key.pub %LOGDIR/known%TESTNUMBER "[%HOSTIP]:%SSHPORT"
++</precheck>
++<name>
++SFTP matches requested hashed known_hosts entry
++</name>
++<command>
++--knownhosts %LOGDIR/known%TESTNUMBER --key %LOGDIR/server/curl_client_key --pubkey %LOGDIR/server/curl_client_key.pub -u %USER: sftp://%HOSTIP:%SSHPORT%SFTP_PWD/%LOGDIR/file%TESTNUMBER.txt
++</command>
++<file name="%LOGDIR/file%TESTNUMBER.txt">
++Test data
++for hashed known hosts
++</file>
++</client>
++
++# Verify data after the test has been "shot"
++<verify>
++</verify>
++</testcase>
+diff --git a/tests/libtest/Makefile.am b/tests/libtest/Makefile.am
+index e174698..82dbc62 100644
+--- a/tests/libtest/Makefile.am
++++ b/tests/libtest/Makefile.am
+@@ -44,7 +44,8 @@ AM_CPPFLAGS = -I$(top_srcdir)/include        \
+ include Makefile.inc
+ 
+ EXTRA_DIST = CMakeLists.txt $(FIRST_C) $(FIRST_H) $(UTILS_C) $(UTILS_H) $(TESTS_C) \
+-  test307.pl test610.pl test613.pl test1013.pl test1022.pl mk-lib1521.pl
++  test307.pl test610.pl test613.pl test1013.pl test1022.pl mk-lib1521.pl \
++  test3500.pl
+ 
+ CFLAGS += @CURL_CFLAG_EXTRAS@
+ 
+diff --git a/tests/libtest/test3500.pl b/tests/libtest/test3500.pl
+new file mode 100755
+index 0000000..d95f54c
+--- /dev/null
++++ b/tests/libtest/test3500.pl
+@@ -0,0 +1,72 @@
++#!/usr/bin/env perl
++#***************************************************************************
++#                                  _   _ ____  _
++#  Project                     ___| | | |  _ \| |
++#                             / __| | | | |_) | |
++#                            | (__| |_| |  _ <| |___
++#                             \___|\___/|_| \_\_____|
++#
++# Copyright (C) Daniel Stenberg, <daniel@haxx.se>, et al.
++#
++# This software is licensed as described in the file COPYING, which
++# you should have received as part of this distribution. The terms
++# are also available at https://curl.se/docs/copyright.html.
++#
++# You may opt to use, copy, modify, merge, publish, distribute and/or sell
++# copies of the Software, and permit persons to whom the Software is
++# furnished to do so, under the terms of the COPYING file.
++#
++# This software is distributed on an "AS IS" basis, WITHOUT WARRANTY OF ANY
++# KIND, either express or implied.
++#
++# SPDX-License-Identifier: curl
++#
++###########################################################################
++use strict;
++use warnings;
++
++use Digest::SHA qw(hmac_sha1);
++use MIME::Base64 qw(encode_base64);
++
++sub errout {
++    print $_[0] . "\n";
++    exit 1;
++}
++
++if(@ARGV != 3) {
++    errout "Usage: $0 host-public-key known-hosts-file target";
++}
++
++my ($hostkey_file, $knownhosts_file, $target) = @ARGV;
++open(my $hostkey, "<", $hostkey_file) or errout "$!";
++my $hostkey_line = <$hostkey>;
++close($hostkey) or errout "$!";
++
++my ($hostkey_algo, $hostkey_data) = split(/\s+/, $hostkey_line);
++if(!$hostkey_algo || !$hostkey_data) {
++    errout "Failed parsing SSH host public key";
++}
++
++my $rsa_key =
++    "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCgSyqrUP2xhqLqkyopVapoKeucYIp" .
++    "ZXeUqj+Q9WLWyXka5re62Y3R/lxZUXtkJjlpdD2LNMFenNlDQvPaXH5Utllt+c3z" .
++    "wOkOLy7RXX5S37SfQFm/0fPkZqoZfMDB6XDcwA4cakjCRn4oZyKs8dWAxoNaTtYc" .
++    "nKKMJ6rmc8PttykJw9fwiKAjPyYf21/BMvWIzu9req+TrDA/Jcd2UAug94CikJIX" .
++    "uwKmSYleAOo4eJWx8GyujgEgZn05eq+K1LSg9RqRVIxOdqjoE5K3abBfs0rmUuLd" .
++    "MFh7nHseTFXYbKzpz46V7iZMfFuoyURrzVsqGUm+/m7dxBM98In12kOm3";
++my $ed25519_key =
++    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAqmXRY8k+W9GtpWxYru6ELAXYHdXq" .
++    "jf33ziITGTiJUN";
++my $other_key = $hostkey_algo eq "ssh-ed25519" ? $rsa_key : $ed25519_key;
++
++my $salt = "curl-knownhosts-test";
++my $salt64 = encode_base64($salt, "");
++my $hash64 = encode_base64(hmac_sha1("unrelated.invalid", $salt), "");
++my $target_hash64 = encode_base64(hmac_sha1($target, $salt), "");
++
++open(my $knownhosts, ">", $knownhosts_file) or errout "$!";
++print $knownhosts "|1|$salt64|$hash64 $other_key\n";
++print $knownhosts "|1|$salt64|$target_hash64 $hostkey_algo $hostkey_data\n";
++close($knownhosts) or errout "$!";
++
++exit 0;
+-- 
+2.35.6
diff --git a/meta/recipes-support/curl/curl_8.19.0.bb b/meta/recipes-support/curl/curl_8.19.0.bb
index 734f9c37b69..d63d0afbb11 100644
--- a/meta/recipes-support/curl/curl_8.19.0.bb
+++ b/meta/recipes-support/curl/curl_8.19.0.bb
@@ -46,6 +46,7 @@ SRC_URI = "https://curl.se/download/${BP}.tar.xz \
            file://CVE-2026-92388-2.patch \
            file://CVE-2026-92389.patch \
            file://CVE-2026-86409.patch \
+           file://CVE-2026-87865.patch \
            "
 
 SRC_URI:append:class-nativesdk = " \
@@ -161,6 +162,8 @@ do_install_ptest() {
 	cp ${S}/tests/*.p[lmy] ${D}${PTEST_PATH}/tests/
 
 	install -d ${D}${PTEST_PATH}/tests/libtest
+	install -m 0755 ${S}/tests/libtest/test3500.pl \
+		${D}${PTEST_PATH}/tests/libtest/
 	for name in $(makefile-getvar ${B}/tests/libtest/Makefile noinst_PROGRAMS noinst_LTLIBRARIES); do
 		${B}/libtool --mode=install install ${B}/tests/libtest/$name ${D}${PTEST_PATH}/tests/libtest
 	done
