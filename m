Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.37602.1796059313324292079
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 09:21:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Y2M+htBQ;
 spf=pass (domain: konsulko.com, ip: 209.85.214.178, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0464dd6b6so65368095ad.1
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 09:21:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796059313; x=1796664113; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CPpzm42xaVpmlw5NjAsp6YyQKt74/POtajYwEPGzY5Q=;
        b=Y2M+htBQyJ/xpsGCxsNhdAu1HAqZ45rfFBXfxO9xI8TtvSSwwWs3UwCh4rQobt7Ocv
         T2v61NLsuwymO/ZHolnqR/RQESx+/2QkGzyWwFzxiKMKTymPI/7LxY8c2MYg0bqF4DZ1
         slnoZXsoFfzpd0LPATRWppgLdGpfODvx3+LY0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059313; x=1796664113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CPpzm42xaVpmlw5NjAsp6YyQKt74/POtajYwEPGzY5Q=;
        b=Yf+YXfoBV+MlClqPGM7/yMFZr9NkdDyIAosJsndxzIklZJMUp9yEmDzjpauh3ni+OB
         nGnztPemuByiuv/0+CRDArGwUd8l7NuBvTuOfmbR1uTe6s5IQhHLsz20JYSMB06YDjQ0
         qQDlTUuVcvfmcrwZ0endmHUD/08c/MtWBvlrHVcMWFKI5iYENaf6f1MSCDHKLbNZGMth
         12i7m3Qq2c0ZfmJ+UEQ00Q3ciB2qxwmQ4CT+EoBaxh+fSFNF/V6TyZK9SO4Q5/wyQ708
         wqVozPeknBFZz3ETIozEjylUZNjGx2M68mf1LfJMuTwuprp7/csb4W2HC2B090hoXY1C
         U4Pg==
X-Gm-Message-State: APuU4Z/qBDnC7mE8MWf+xPEUXM+WMDZzZY4/MOlCXCsXZVNZBrEcvIZv
	3aLwQAJsRaHy2Jmj82hS4nqLoHmXvXFNJxXS9SB9c1rtG8Na51gwveyuWmxdjC7GDq03S1SC+lP
	zLJrU
X-Gm-Gg: AZFdTZffj9nqeT6+pN+2RYxhWNfKXutvEQTp+0SB7AQPC1NwFXdNbGqdK9AwvGnXG4l
	ZNCONQX2gjLw5baTH6+qeWInOxrj1Cdmidb08/ndIok8MNZVu6sn/5NEq2xsf80fo+DgcuSRMf3
	BtBAmT0Kod1fhsZH/ET1dJV0QM/YlovI1dKn86/0KV0lkxV5BgqoVvQKyXoMKOmeZFJHP1cWYlC
	qMrVo2uR93kAjkKQ9eGg6B1LDYbgQ78wLlRdXgHqvdIbVVQx4TbxwcPbjbdfPdwc1/ylAODRpr1
	Ky98qQQg6H1xzDtdKAqlsTRXnvsUs9Qr0rofq34aJGk4tEJISuVOyMSxwwF8PMTYBrEX2WXU2CC
	aTyk/S7nXGKQEBBqTalulre3FlP6uveo3tHsH7wJa1Pl5R7MVlP94hkRpR8ynAL9rVlZC5mShHW
	vHAU6fhSs8WHng006FvE6gEtzi8UFOkY6OpTMycwHh0IaFq3DgQ6bxydxfYTSAN7S5g697fuo+R
	fenH0OVzOl0ofpA0MBJ6kpO6YaFmkzpwBG20VSjzXYnbr6yPML2v9eNIh/r0pWYVAXDxWSAVvMD
	SzgjvnCxE7479pzH7mDjPjHLdx6atSIiAn/4fQVRIIZIb8qOrixAqGDEme0GVjwQGrfxChX1Ak0
	cCSK0PlLotSD5IE0bqXXuAj/tMJn+deiZy8BKsU/ZW+bLHZGV
X-Received: by 2002:a17:903:19cb:b0:2ed:2afa:9221 with SMTP id d9443c01a7336-2f03f1707f5mr359575395ad.27.1796059312478;
        Mon, 30 Nov 2026 09:21:52 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1a74sm172155815ad.12.2026.11.30.09.21.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:21:52 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH v2 1/8] perl-generators-native: add recipe for 1.16
Date: Mon, 30 Nov 2026 09:18:42 -0800
Message-ID: <20261130172147.791861-2-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130172147.791861-1-tim.orling@konsulko.com>
References: <20261130011401.68860-1-tim.orling@konsulko.com>
 <20261130172147.791861-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 17:21:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251632
Content-Type: text/plain; charset="utf-8"

rpm 4.20 dropped its perl.prov/perl.req generators, so pkgdata lost the
perl(Module::Name) FILERPROVIDES mapping Perl modules to packages. Add
Fedora's generators, which now maintain those scripts, to restore them.

Only provides are enabled, as before rpm 4.20: generated requires
include optional dependencies which package_rpm would turn into hard
Requires. perl.req is still installed for later dependency checking,
patched to work without Fedora::VSP and to optionally report indented
"require" statements (PERL_REQ_INDENTED_REQUIRE), which in perl itself
are mostly lazy loads. The scripts run with the host perl.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta/conf/distro/include/maintainers.inc      |  1 +
 .../rpm/perl-generators-native_1.16.bb        | 38 +++++++++++++++++
 ...01-perl.req-make-Fedora-VSP-optional.patch | 42 +++++++++++++++++++
 ...q-optionally-report-indented-require.patch | 34 +++++++++++++++
 4 files changed, 115 insertions(+)
 create mode 100644 meta/recipes-devtools/rpm/perl-generators-native_1.16.bb
 create mode 100644 meta/recipes-devtools/rpm/perl-generators/0001-perl.req-make-Fedora-VSP-optional.patch
 create mode 100644 meta/recipes-devtools/rpm/perl-generators/0002-perl.req-optionally-report-indented-require.patch

diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro/include/maintainers.inc
index 62de04001e..446b48291c 100644
--- a/meta/conf/distro/include/maintainers.inc
+++ b/meta/conf/distro/include/maintainers.inc
@@ -598,6 +598,7 @@ RECIPE_MAINTAINER:pn-pciutils = "Ajay Mahajan <ajay.mahajan@windriver.com>"
 RECIPE_MAINTAINER:pn-pcmanfm = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-perf = "Bruce Ashfield <bruce.ashfield@gmail.com>"
 RECIPE_MAINTAINER:pn-perl = "Unassigned <unassigned@yoctoproject.org>"
+RECIPE_MAINTAINER:pn-perl-generators-native = "Tim Orling <tim.orling@konsulko.com>"
 RECIPE_MAINTAINER:pn-perlcross = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-picolibc = "Alejandro Hernandez <alejandro@enedino.org>"
 RECIPE_MAINTAINER:pn-picolibc-helloworld = "Alejandro Hernandez <alejandro@enedino.org>"
diff --git a/meta/recipes-devtools/rpm/perl-generators-native_1.16.bb b/meta/recipes-devtools/rpm/perl-generators-native_1.16.bb
new file mode 100644
index 0000000000..47029203aa
--- /dev/null
+++ b/meta/recipes-devtools/rpm/perl-generators-native_1.16.bb
@@ -0,0 +1,38 @@
+SUMMARY = "RPM Perl dependency generators"
+DESCRIPTION = "perl.prov and perl.req scripts, and rpm fileattrs, which \
+generate perl(Module::Name) Provides and Requires for Perl modules and \
+scripts. These were part of rpm until 4.20 and are now maintained \
+separately by Fedora."
+HOMEPAGE = "https://github.com/jplesnik/generators"
+SECTION = "devel"
+LICENSE = "GPL-1.0-or-later"
+LIC_FILES_CHKSUM = "file://template/bin/perl.req;beginline=3;endline=5;md5=7e481c192a18a8dbf8ed22f568489e1e"
+
+SRC_URI = "https://jplesnik.fedorapeople.org/generators/generators-${PV}.tar.gz \
+           file://0001-perl.req-make-Fedora-VSP-optional.patch \
+           file://0002-perl.req-optionally-report-indented-require.patch \
+           "
+SRC_URI[sha256sum] = "36cf8c16ec969826217ff7458535a29714cb471dadba1672a303034d029a6e64"
+
+S = "${UNPACKDIR}/generators-${PV}"
+
+inherit native
+
+# Scripts only, run with the host perl (HOSTTOOLS)
+do_configure[noexec] = "1"
+do_compile[noexec] = "1"
+
+do_install() {
+    install -d ${D}${libdir}/rpm/fileattrs
+    for f in perl.prov perl.req; do
+        sed -e 's/__PERL_NS__/perl/' -e 's/__PERL_SUFFIX__//' \
+            -e '1s|^#!/usr/bin/perl|#!/usr/bin/env perl|' \
+            ${S}/template/bin/$f > ${D}${libdir}/rpm/$f
+        chmod 0755 ${D}${libdir}/rpm/$f
+    done
+
+    # Provides only: generated Requires include optional dependencies, which
+    # would become hard rpm Requires via FILERDEPENDS
+    sed -e 's/__PERL_SUFFIX__//' -e '/__perllib_requires/d' \
+        ${S}/template/fileattrs/perllib.attr > ${D}${libdir}/rpm/fileattrs/perllib.attr
+}
diff --git a/meta/recipes-devtools/rpm/perl-generators/0001-perl.req-make-Fedora-VSP-optional.patch b/meta/recipes-devtools/rpm/perl-generators/0001-perl.req-make-Fedora-VSP-optional.patch
new file mode 100644
index 0000000000..ef259cd60e
--- /dev/null
+++ b/meta/recipes-devtools/rpm/perl-generators/0001-perl.req-make-Fedora-VSP-optional.patch
@@ -0,0 +1,42 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Tim Orling <tim.orling@konsulko.com>
+Date: Fri, 27 Nov 2026 00:00:00 -0800
+Subject: [PATCH] perl.req: make Fedora::VSP optional
+
+Fedora::VSP only normalizes "use 5.010" style perl version requirements,
+which OE strips anyway (filedeprunner in meta/lib/oe/package.py). Load
+it only if available and otherwise skip the perl version requirement, to
+avoid carrying a recipe for it.
+
+This patch was generated with the help of an AI tool (Claude Code).
+
+Upstream-Status: Inappropriate [OE-specific: avoids Fedora::VSP dependency]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+ template/bin/perl.req | 6 +++++-
+ 1 file changed, 5 insertions(+), 1 deletion(-)
+
+diff --git a/template/bin/perl.req b/template/bin/perl.req
+index 67a4f7a..eeed626 100755
+--- a/template/bin/perl.req
++++ b/template/bin/perl.req
+@@ -24,7 +24,8 @@ my $perl_ns = "__PERL_NS__";
+
+ $HAVE_VERSION = 0;
+ eval { require version; $HAVE_VERSION = 1; };
+-use Fedora::VSP ();
++$HAVE_VSP = 0;
++eval { require Fedora::VSP; $HAVE_VSP = 1; };
+
+ use File::Basename;
+ my $dir = dirname($0);
+@@ -335,6 +336,9 @@ sub process_file {
+         # if module is a number then both require and use interpret that
+         # to mean that a particular version of perl is specified
+
++        # Without Fedora::VSP the version cannot be normalized; drop the
++        # perl version requirement rather than treating it as a module.
++        $HAVE_VSP || next;
+         my $rpm_ver = Fedora::VSP::vsp($1);
+         if (defined $rpm_ver) {
+           add_perlreq("$rpm_ver");
diff --git a/meta/recipes-devtools/rpm/perl-generators/0002-perl.req-optionally-report-indented-require.patch b/meta/recipes-devtools/rpm/perl-generators/0002-perl.req-optionally-report-indented-require.patch
new file mode 100644
index 0000000000..e6836104d3
--- /dev/null
+++ b/meta/recipes-devtools/rpm/perl-generators/0002-perl.req-optionally-report-indented-require.patch
@@ -0,0 +1,34 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Tim Orling <tim.orling@konsulko.com>
+Date: Fri, 27 Nov 2026 00:00:00 -0800
+Subject: [PATCH] perl.req: optionally report indented require
+
+perl.req skips indented "require" statements as optional, but in perl's
+own modules they are mostly lazy loads needed at runtime (e.g. IO::File
+requiring Fcntl). Report them when PERL_REQ_INDENTED_REQUIRE is set.
+
+This patch was generated with the help of an AI tool (Claude Code).
+
+Upstream-Status: Inappropriate [OE-specific: used to generate perl-rdepends.txt]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+ template/bin/perl.req | 5 +++--
+ 1 file changed, 3 insertions(+), 2 deletions(-)
+
+diff --git a/template/bin/perl.req b/template/bin/perl.req
+index eeed626..20f8c19 100755
+--- a/template/bin/perl.req
++++ b/template/bin/perl.req
+@@ -280,9 +280,10 @@ sub process_file {
+       # we only consider require statements that are flushed against
+       # the left edge. any other require statements give too many
+       # false positives, as they are usually inside of an if statement
+-      # as a fallback module or a rarely used option
++      # as a fallback module or a rarely used option. Setting
++      # PERL_REQ_INDENTED_REQUIRE reports them anyway (for lazy loads).
+
+-      ($whitespace ne "" && $statement eq "require") && next;
++      ($whitespace ne "" && $statement eq "require" && !$ENV{PERL_REQ_INDENTED_REQUIRE}) && next;
+
+       # if there is some interpolation of variables just skip this
+       # dependency, we do not want
-- 
2.47.3

