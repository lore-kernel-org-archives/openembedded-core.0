Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.63123.1797898954754908193
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=YOswAkmL;
 spf=pass (domain: smile.fr, ip: 209.85.128.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so2354295e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898953; x=1798503753; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2Q9WpIZxLXLCX4LeYczz/j1MglF67JxchvRDBSjcL54=;
        b=YOswAkmLZI+PFk395a5Ltuhh+1wMv45OARD7aBAEqd3QN5+Bh54fHMFBG0DPueLsNb
         WQeu7UBE0N6O323GHhLIj8/Ndu9o/Dh5cGxaIbmTjQZY0d7N2sZG92JX6M1tOSXlkZ1l
         sy/zvWInyyMMYLjMqoMq130rJoMAGNirKuuinNN2tnf1B1zL3kV9ZdsygspZVn5wNrQd
         yQdLnnyvfQy3vXNLMYnEvCnuuhmSe+WMFkYEtX2REqjvzD3XXqEAmc3WrH/iPNb3LHzR
         Zpy/C2XZPRvf+qE7YY6dyJ9CEbvZ/h0triR3M8Dn4njNLo47PpKXhF6rDNlk9hUd7w49
         f/Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898953; x=1798503753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2Q9WpIZxLXLCX4LeYczz/j1MglF67JxchvRDBSjcL54=;
        b=2OcevHuy7IbOgw1aRuf+uXeWsUJDAUhZwUQ3y4i8mKPk1RIsGKYDCb1O2WoBeMflw7
         BN7eWr5U2MNS/Wl6aiZSlx4RaSph0etCAtnK8YtbZq0hP/E2WKhgJW7vjSJlwBVY5lwt
         xHKiLtVevgeAOVZ6Foe5AmCxNO7JltDCIYBicnJtu0B7pdhTnjkYWDKWSzUQKxvbp8YA
         pQMVF9k/2ZsMBqtoVZDV1JUOlEojnQhVrYX7mCPOa6fea+Z9FOjBkszj2gTGxJBVCMk/
         ENdy6MHM56qk0ZEE6r/9KTppZCJoWDxwly36tpa6D9T8OqFyBufUxFwwb6DX/d7EVVZM
         lVqg==
X-Gm-Message-State: AB4q+uFt5/mafRI709h6OBVkMKmqFN2BuY9s8CmDpZgw6z7AFNHxbBg0
	tC6PYFsfojamCs2Pu74JuK4EFackYK6/UYdUvW73Ns8ElIpUFjFrnl9YJhht5XenF1qoXV+tCEQ
	L4CjHwyE=
X-Gm-Gg: AZFdTZdFHm4apQi83hnDp0i0s+Vju6lGqmNbq4dk2GkWLaQnGhHcowt8zH3nBbmCAgD
	EHqGIuQ+8bWUXAcxVIj4ppnJurMj7RQ+LfCritmWlAm4yIVCb9yxZEMBrhRIe19b4BaKf6FjhlE
	clVqlB6wtyZXDAauf9bSfJ3QuRcFKT5/fzhrtRl2CFoSS5TFT5PznANnxFdQA+lylaupfeJmpVq
	KD9Ft29HvvJ9jEP+Zh2PTlq8jvRD/w0a3SLfvlOYm9kPYtdWq5rmV/pXROETo1IP9e+yQ8ijvoi
	6TOHViscdpAAhXtnhcaMvp25LnYvMkHw4UhG3A7J0vGnVo+C0tQoA7a2Sttu1vL8ah6nII1vLIV
	1miKwTfl7nTcnqQEErmfI6CS/rDj7Al+rctT5Malg+m1Wos83JMVEK+Kquj+fQDS5lQmBqw8hU/
	dPjrix1gkhcGG8zZ7cZq4rRslVOcKOCssD8d1iolP/rNc5etvwXjK5GqboFeKewme2aspHzWA9D
	gSShUqcOzqxsFdbvt3eQSoELE/OKlp8coR8O0ksO8lN/qzTbnsYSgVTG5CAgh3hHNmQ+SUb7OD9
	CK5k1e4+nmt0/hld2e5VafpmTg1IImw4qkOsYe+gAU5y10Q5UEPkerXRUHHwsZpJn/fd2GPNNBh
	EFWmlUzeLM7rre6iiQND9Cr1z8eIIAiJsM2i4s3p+OPMSrKd0GeuwsXaD1stXHj0qR9mvxtkf
X-Received: by 2002:a05:600c:a46:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bdcf8bff3bmr5227055e9.33.1797898953260;
        Mon, 21 Dec 2026 16:22:33 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.32
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:32 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 14/34] perl: patch CVE-2026-148636
Date: Tue, 22 Dec 2026 01:21:46 +0100
Message-ID: <9e505176a2fcb98c08d12c83985fac99d97e0985.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253519
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch from YAML-Tiny, which got to perl in [1].
We don't want to pick the whole update, only CVE fix.

Bote that this CVE is tracked as CVE-2026-147192 in YAML-Tiny and as
CVE-2026-148636 in Perl.
Problem description is the same.
CVE-2026-148636 references also CPAN-Meta-YAML<0.021 as CVE, which
points to [2] which points to [3] with CVE-2026-147192.

[1] https://github.com/Perl/perl5/commit/98aa60e8324f81895d49f27dbddc626437aeeb36a
[2] https://metacpan.org/release/ETHER/CPAN-Meta-YAML-0.021/changes
[3] https://metacpan.org/release/ETHER/YAML-Tiny-1.77/changes

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 4e49b87cd360294532b1c7edc080f72c2d82fabd)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../perl/files/CVE-2026-148636.patch          | 34 +++++++++++++++++++
 meta/recipes-devtools/perl/perl_5.44.0.bb     |  1 +
 2 files changed, 35 insertions(+)
 create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-148636.patch

diff --git a/meta/recipes-devtools/perl/files/CVE-2026-148636.patch b/meta/recipes-devtools/perl/files/CVE-2026-148636.patch
new file mode 100644
index 00000000000..8e43e3d69d6
--- /dev/null
+++ b/meta/recipes-devtools/perl/files/CVE-2026-148636.patch
@@ -0,0 +1,34 @@
+From 625bd31b27159f9b56eaf4d106ec47f6ea76b128 Mon Sep 17 00:00:00 2001
+From: Karen Etheridge <ether@cpan.org>
+Date: Tue, 8 Dec 2026 11:52:48 -0700
+Subject: [PATCH] fix substitution regex for efficiency (CVE-2026-147192)
+
+loading a line with a long interior run of whitespace
+takes quadratic time
+
+A simple PoC:
+
+perl -MYAML::Tiny -MTime::HiRes=time -E 'for my $n (20000, 40000,
+100000) { my $t = time; YAML::Tiny->read_string("---\nk: x" . (" " x $n)
+. "y\n"); printf "%d spaces: %.2f s\n", $n, time - $t }'
+
+CVE: CVE-2026-148636
+Upstream-Status: Backport [https://github.com/Perl-Toolchain-Gang/YAML-Tiny/commit/625bd31b27159f9b56eaf4d106ec47f6ea76b128]
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+---
+ cpan/CPAN-Meta-YAML/lib/CPAN/Meta/YAML.pm | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/cpan/CPAN-Meta-YAML/lib/CPAN/Meta/YAML.pm b/cpan/CPAN-Meta-YAML/lib/CPAN/Meta/YAML.pm
+index 13d46efadb..a8228c9dc5 100644
+--- a/cpan/CPAN-Meta-YAML/lib/CPAN/Meta/YAML.pm
++++ b/cpan/CPAN-Meta-YAML/lib/CPAN/Meta/YAML.pm
+@@ -327,7 +327,7 @@ sub _load_scalar {
+     my ($self, $string, $indent, $lines) = @_;
+ 
+     # Trim trailing whitespace
+-    $string =~ s/\s*\z//;
++    $string =~ s/\s+\z//;
+ 
+     # Explitic null/undef
+     return undef if $string eq '~';
diff --git a/meta/recipes-devtools/perl/perl_5.44.0.bb b/meta/recipes-devtools/perl/perl_5.44.0.bb
index 24381ee5558..8e1ef8fd315 100644
--- a/meta/recipes-devtools/perl/perl_5.44.0.bb
+++ b/meta/recipes-devtools/perl/perl_5.44.0.bb
@@ -17,6 +17,7 @@ SRC_URI = "https://www.cpan.org/src/5.0/perl-${PV}.tar.gz;name=perl \
            file://0001-cpan-Sys-Syslog-Makefile.PL-Fix-_PATH_LOG-for-determ.patch \
            file://CVE-2026-82560_p1.patch \
            file://CVE-2026-82560_p2.patch \
+           file://CVE-2026-148636.patch \
            "
 SRC_URI:append:class-native = " \
            file://perl-configpm-switch.patch \
