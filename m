Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.64444.1797203826628333066
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 15:17:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm2 header.b=f5Tsj5Fn;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.227, mailfrom: fm-256628-20261213231703d346e5166f00020750-slxvpe@rts-flowmailer.siemens.com)
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 20261213231703d346e5166f00020750
        for <openembedded-core@lists.openembedded.org>;
        Mon, 14 Dec 2026 00:17:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=Iy84xitq3qgVsmqxaQyZCeukMuksbyqVXgtJzzZ+ozY=;
 b=f5Tsj5FnG5CCkvhK0weCxnc5jrmry7To9mOEVSJ7O5bLXFgFnSE5kfDYfghd9PTn4Rm9Ze
 9G+CgWj79sTAi8Wul42KQbzd+i815NPZgwPlx3C2bnSufRHQa2nmmSaDbi3tsTwhQ7Zam9RI
 qGACc+RZriaZ2AKJ6V9/VLFJkRVNcXn9398AjvsMLER/IJul09O17TZAdI5Ue7m3EOybbZwp
 JkQYd/jsAl8P0aFsppy3riXA5bKzdKMR339u/gh1SPuu3ZNoz20c1QannWI3LDHKa6LeKvuH
 e8dblBAcVUiJva9IO3ReINwhsLmBd6UWICNvxem76FU4YqiJTCaJeyvA==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [PATCH] perl: patch CVE-2026-148636
Date: Mon, 14 Dec 2026 00:16:25 +0100
Message-ID: <20261213231625.1570706-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 23:17:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252730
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
---
 .../perl/files/CVE-2026-148636.patch          | 34 +++++++++++++++++++
 meta/recipes-devtools/perl/perl_5.44.0.bb     |  1 +
 2 files changed, 35 insertions(+)
 create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-148636.patch

diff --git a/meta/recipes-devtools/perl/files/CVE-2026-148636.patch b/meta/recipes-devtools/perl/files/CVE-2026-148636.patch
new file mode 100644
index 0000000000..8e43e3d69d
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
index 5f2560cee8..8f8b50794a 100644
--- a/meta/recipes-devtools/perl/perl_5.44.0.bb
+++ b/meta/recipes-devtools/perl/perl_5.44.0.bb
@@ -19,6 +19,7 @@ SRC_URI = "https://www.cpan.org/src/5.0/perl-${PV}.tar.gz;name=perl \
            file://CVE-2026-15534_p2.patch \
            file://CVE-2026-82560_p1.patch \
            file://CVE-2026-82560_p2.patch \
+           file://CVE-2026-148636.patch \
            "
 SRC_URI:append:class-native = " \
            file://perl-configpm-switch.patch \
