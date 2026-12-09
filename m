Received: from aer-iport-5.cisco.com (aer-iport-5.cisco.com [173.38.203.67])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3926.1796794990409886493
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:43:10 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=FGqamnIR;
 spf=pass (domain: cisco.com, ip: 173.38.203.67, mailfrom: dkelaiya@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=19241; q=dns/txt;
  s=iport01; t=1796794990; x=1798004590;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=aO7E5IPovXXdM93eTV9pQXgYscp3lJqm4hSGP6GH/Ks=;
  b=FGqamnIR7e1zTXVOoUL4R/MBA0Uoq5mFCfy9YOlr3BAX12HFvTtEypRA
   tpmZPSSwPARDNOli5WYEzqADbZv6QFtzlwiwfFN1lI8VBwCtT7ZO3snAj
   m+kLZXHoc+1oiwwxkNBfda/h7CyMjeQbGFuNvlscr90uTlA3DyGPaOklD
   SgNry29Dg47hsLbHzoNrrGxmsMTDjAmMe4h01FW/N/yeubpcYCiiMS12m
   VP3G8m8K4rCd/251AQ9r16UwqN0nIp9wK5Y9iXwq10WdN8inici6E7JBk
   /H4xn0QGCCFoidoOPqnLLysCySLfaOVjSx1qBC7FWJUaBdJ4ys1xnL0x5
   g==;
X-CSE-ConnectionGUID: 5AMh6CBVTB2T9IbyUDb//Q==
X-CSE-MsgGUID: 2lLzWQG+See23WjJiZb4SQ==
X-IPAS-Result: =?us-ascii?q?A0BLAgDm6Bhr/9BK/pBaglmCV3VgQ0kDlkoDnikUgWoPA?=
 =?us-ascii?q?QEBDy4WDQQBAYISgi1GAo4kAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKAQEFA?=
 =?us-ascii?q?QEBAgEHBYEOE4ZPDZASAQIBAwEmCwEYAS0QHAMBAi8nBCMIGYMCAYJ0AxG7R?=
 =?us-ascii?q?oF5M4EBgykBgVTbMwELFAGBOIVCiCddGAFEhDonGxuBcoR/gQWBXAEBgRcMJ?=
 =?us-ascii?q?IZfBIINFYEMgVQeMTOMDAKBSIoDSIEeA1ksAVUTDQoLBwWBaAM1EioVbjIdg?=
 =?us-ascii?q?SM7F4EHGwYFgRyBHoESgQNbgSsmXQEhgQaBdgKCUIIAAgFGQQ4HRVMJJUMSR?=
 =?us-ascii?q?yQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCDQxyORAwHCQvBRcmPBsHgQwnH?=
 =?us-ascii?q?RsXDgIoBhUhC4ELGgUHbQcTGA1IESw3FRkEPm4HlSyDGQcxLwMYBA8BBwwYF?=
 =?us-ascii?q?zk1TAMMHQcoHJMZkB+CIaERCiiDe4wljT+HfBozhVulGAuYfY4LFpVvT4Rrg?=
 =?us-ascii?q?Wg8gVlwFTuCZwlKGQ+OOYNrhRM0yRQnMgIJAy8BAQcCBw4DC4FokgABAQ?=
IronPort-Data: A9a23:D60EX69DOAhWuGVq0TZEDrUD1H+TJUtcMsCJ2f8bNWPcYEJGY0x3m
 modWmmDOKmNNmf8KIh2PYnnpx5QvcDRzd4yHlc9qy1EQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDpFs/vrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2lrFKgYpM1dP11kr
 8BJCTocUzyJwKWPlefTpulE3qzPLeHiMZlavjRryivUSK55B5vCWK7No9Rf2V/chOgXQaqYP
 ZdFL2UzKk6YM3WjOX9PYH46tOuri332cixRgFmUvqEwpWPUyWSd1ZCzaoqJJYzQGK25mG7Co
 kbUwF3WQSoXOYbE9jin80Cm2tT2yHaTtIU6UefQGuRRqFqLy2oeDRcbWVe2rbyyjVSzc9ZeM
 FAPvC02oK4/8UamQtXwU1u/unHsg/IHc9NdCag+rQqK0KeRu1nfDWkfRTkHY9sj3CMreQEXO
 payt4uBLVRSXHe9EBpxKp/8QeuOBBUo
IronPort-HdrOrdr: A9a23:jiS5WKt7M98MO8+MjgjFZrW+7skDVNV00zEX/kB9WHVpmwKj+P
 xG+85rsiMc5wxxZJhNo7290ey7MBHhHP1OkO0s1MmZPDUO0VHAROoJ0WKh+UyEJ8SUzIBgPM
 lbH5SWcOeAbmRSvILd/BSyFcomzZ2s9aClgvqb8lJWJDsaDZ2JK2xCe36m+oocfng+OaYE
X-Talos-CUID: 9a23:Sb4Lx2+iyBUDmy3WH+uVvxM9P8B7WVfj8F2KHx6ZA3dUZLfSDmbFrQ==
X-Talos-MUID: 9a23:YyPqWAbsAlLD0uBT7TvIlg5bG4RT7qn0U38Ps5Q0sZW/DHkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="62847825"
Received: from aer-l-core-07.cisco.com ([144.254.74.208])
  by aer-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 09 Dec 2026 05:43:08 +0000
Received: from sjc-ads-5675.cisco.com (sjc-ads-5675.cisco.com [10.28.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-07.cisco.com (Postfix) with ESMTPS id D0CC518000449;
	Wed,  9 Dec 2026 05:43:07 +0000 (GMT)
Received: by sjc-ads-5675.cisco.com (Postfix, from userid 1887444)
	id 845E5CBF201; Tue,  8 Dec 2026 21:43:06 -0800 (PST)
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
To: openembedded-core@lists.openembedded.org
Cc: Darsh Kelaiya <dkelaiya@cisco.com>
Subject: [OE-core][scarthgap][PATCH 2/2] perl: fix CVE-2026-82560
Date: Tue,  8 Dec 2026 21:43:03 -0800
Message-Id: <20261209054303.2630653-2-dkelaiya@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261209054303.2630653-1-dkelaiya@cisco.com>
References: <20261209054303.2630653-1-dkelaiya@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5675.cisco.com [10.28.88.189];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.88.189, sjc-ads-5675.cisco.com
X-Outbound-Node: aer-l-core-07.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:43:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252325
Content-Type: text/plain; charset="utf-8"

From: Darsh Kelaiya <dkelaiya@cisco.com>

Backport the Pod::Text margin fix [1] for the bundled podlators 5.01
modules so malformed POD cannot loop indefinitely when indentation
leaves no usable output width. Include the required follow-up [2],
which fixes Overstrike wrapping exposed by the new regression tests,
and carry its four renderer fixtures and test registrations.

Adapt the copyright updates and test registrations to podlators 5.01,
retaining its existing fixture lists and wrapping context.

[1] https://github.com/rra/podlators/commit/70510174f69eb54aa6d617bde4e1402cd9b7c61f
[2] https://github.com/rra/podlators/commit/092070954c04cffeb6ffd57a78d796eed2f66e9c
[3] https://www.openwall.com/lists/oss-security/2026/09/19/6

Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
---
 .../perl/files/CVE-2026-82560_p1.patch        | 151 +++++++++
 .../perl/files/CVE-2026-82560_p2.patch        | 307 ++++++++++++++++++
 meta/recipes-devtools/perl/perl_5.38.4.bb     |   2 +
 3 files changed, 460 insertions(+)
 create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-82560_p1.patch
 create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-82560_p2.patch

diff --git a/meta/recipes-devtools/perl/files/CVE-2026-82560_p1.patch b/meta/recipes-devtools/perl/files/CVE-2026-82560_p1.patch
new file mode 100644
index 0000000..dc17538
--- /dev/null
+++ b/meta/recipes-devtools/perl/files/CVE-2026-82560_p1.patch
@@ -0,0 +1,151 @@
+From 70510174f69eb54aa6d617bde4e1402cd9b7c61f Mon Sep 17 00:00:00 2001
+From: Russ Allbery <rra@cpan.org>
+Date: Sat, 29 Aug 2026 10:29:37 -0700
+Subject: [PATCH] Handle pathological margins in Pod::Text
+
+If the margin equals or exceeds the output width, Pod::Text and its
+subclasses could hang forever in the wrapping regular expression,
+since it would successfully match zero characters. Catch this case,
+report an error, and force the margin to zero.
+
+CVE: CVE-2026-82560
+Upstream-Status: Backport [https://github.com/rra/podlators/commit/70510174f69eb54aa6d617bde4e1402cd9b7c61f]
+
+Backport Changes:
+- Apply the three renderer copyright updates to podlators 5.01's
+  existing year lists, attribution wording and line layout.
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ cpan/podlators/lib/Pod/Text.pm            | 18 ++++++++++++++++++
+ cpan/podlators/lib/Pod/Text/Color.pm      | 11 ++++++++++-
+ cpan/podlators/lib/Pod/Text/Overstrike.pm | 12 +++++++++++-
+ cpan/podlators/lib/Pod/Text/Termcap.pm    | 11 ++++++++++-
+ 4 files changed, 49 insertions(+), 3 deletions(-)
+
+diff --git a/cpan/podlators/lib/Pod/Text.pm b/cpan/podlators/lib/Pod/Text.pm
+index 83a7ce2..58dee46 100644
+--- a/cpan/podlators/lib/Pod/Text.pm
++++ b/cpan/podlators/lib/Pod/Text.pm
+@@ -252,6 +252,17 @@ sub wrap {
+     my $output = '';
+     my $spaces = ' ' x $$self{MARGIN};
+     my $width = $$self{opt_width} - $$self{MARGIN};
++
++    # Pathological margins make wrapping impossible.  In this case, complain
++    # to the user and reset the margin to 0.
++    if ($width <= 0) {
++        my $error = 'Margin is wider than the output width';
++        $self->whine($self->line_count(), $error);
++        $spaces = q{};
++        $width = $self->{opt_width};
++    }
++
++    # Perform the wrapping.
+     while (length > $width) {
+         if (s/^([^\n]{0,$width})[ \t\n]+// || s/^([^\n]{$width})//) {
+             $output .= $spaces . $1 . "\n";
+@@ -1166,6 +1177,13 @@ and the input file it was given could not be opened.
+ constructor) was invalid.  A quote specification must be either one
+ character long or an even number (greater than one) characters long.
+ 
++=item Margin is wider than the output width
++
++(W) The requested margin width, determined from the sum of indentations
++requested by C<=over> and the baseline indentation for text, is equal to or
++wider than the desired output width specified with C<width>.  The text will
++be formatted as if the margin was set to zero.
++
+ =item POD document had syntax errors
+ 
+ (F) The POD document being formatted had syntax errors and the C<errors>
+diff --git a/cpan/podlators/lib/Pod/Text/Color.pm b/cpan/podlators/lib/Pod/Text/Color.pm
+index 2d656d6..e285d1d 100644
+--- a/cpan/podlators/lib/Pod/Text/Color.pm
++++ b/cpan/podlators/lib/Pod/Text/Color.pm
+@@ -89,6 +89,15 @@ sub wrap {
+     my $spaces = ' ' x $$self{MARGIN};
+     my $width = $$self{opt_width} - $$self{MARGIN};
+ 
++    # Pathological margins make wrapping impossible. In this case, complain to
++    # the user and reset the margin to 0.
++    if ($width <= 0) {
++        my $error = 'Margin is wider than the output width';
++        $self->whine($self->line_count(), $error);
++        $spaces = q{};
++        $width = $self->{opt_width};
++    }
++
+     # $codes matches a single special sequence.  $char matches any number of
+     # special sequences preceding a single character other than a newline.
+     # $shortchar matches some sequence of $char ending in codes followed by
+@@ -190,7 +199,7 @@ Russ Allbery <rra@cpan.org>.
+ 
+ =head1 COPYRIGHT AND LICENSE
+ 
+-Copyright 1999, 2001, 2004, 2006, 2008, 2009, 2018-2019, 2022 Russ Allbery
++Copyright 1999, 2001, 2004, 2006, 2008, 2009, 2018-2019, 2022, 2026 Russ Allbery
+ <rra@cpan.org>
+ 
+ This program is free software; you may redistribute it and/or modify it
+diff --git a/cpan/podlators/lib/Pod/Text/Overstrike.pm b/cpan/podlators/lib/Pod/Text/Overstrike.pm
+index 3135c88..12e703e 100644
+--- a/cpan/podlators/lib/Pod/Text/Overstrike.pm
++++ b/cpan/podlators/lib/Pod/Text/Overstrike.pm
+@@ -108,6 +108,16 @@ sub wrap {
+     my $output = '';
+     my $spaces = ' ' x $$self{MARGIN};
+     my $width = $$self{opt_width} - $$self{MARGIN};
++
++    # Pathological margins make wrapping impossible. In this case, complain to
++    # the user and reset the margin to 0.
++    if ($width <= 0) {
++        my $error = 'Margin is wider than the output width';
++        $self->whine($self->line_count(), $error);
++        $spaces = q{};
++        $width = $self->{opt_width};
++    }
++
+     while (length > $width) {
+         # This regex represents a single character, that's possibly underlined
+         # or in bold (in which case, it's three characters; the character, a
+@@ -198,7 +208,7 @@ created by Russ Allbery <rra@cpan.org>.  Subsequently updated by Russ Allbery.
+ 
+ Copyright 2000 by Joe Smith <Joe.Smith@inwap.com>
+ 
+-Copyright 2001, 2004, 2008, 2014, 2018-2019, 2022 by Russ Allbery <rra@cpan.org>
++Copyright 2001, 2004, 2008, 2014, 2018-2019, 2022, 2026 by Russ Allbery <rra@cpan.org>
+ 
+ This program is free software; you may redistribute it and/or modify it
+ under the same terms as Perl itself.
+diff --git a/cpan/podlators/lib/Pod/Text/Termcap.pm b/cpan/podlators/lib/Pod/Text/Termcap.pm
+index d4b7487..9286946 100644
+--- a/cpan/podlators/lib/Pod/Text/Termcap.pm
++++ b/cpan/podlators/lib/Pod/Text/Termcap.pm
+@@ -151,6 +151,15 @@ sub wrap {
+         return $self->SUPER::wrap($_);
+     }
+ 
++    # Pathological margins make wrapping impossible. In this case, complain to
++    # the user and reset the margin to 0.
++    if ($width <= 0) {
++        my $error = 'Margin is wider than the output width';
++        $self->whine($self->line_count(), $error);
++        $spaces = q{};
++        $width = $self->{opt_width};
++    }
++
+     # $code matches a single special sequence.  $char matches any number of
+     # special sequences preceding a single character other than a newline.
+     # $shortchar matches some sequence of $char ending in codes followed by
+@@ -261,7 +270,7 @@ Russ Allbery <rra@cpan.org>
+ 
+ =head1 COPYRIGHT AND LICENSE
+ 
+-Copyright 1999, 2001-2002, 2004, 2006, 2008-2009, 2014-2015, 2018-2019, 2022
++Copyright 1999, 2001-2002, 2004, 2006, 2008-2009, 2014-2015, 2018-2019, 2022, 2026
+ Russ Allbery <rra@cpan.org>
+ 
+ This program is free software; you may redistribute it and/or modify it
+-- 
+2.35.6
diff --git a/meta/recipes-devtools/perl/files/CVE-2026-82560_p2.patch b/meta/recipes-devtools/perl/files/CVE-2026-82560_p2.patch
new file mode 100644
index 0000000..de902f2
--- /dev/null
+++ b/meta/recipes-devtools/perl/files/CVE-2026-82560_p2.patch
@@ -0,0 +1,307 @@
+From 092070954c04cffeb6ffd57a78d796eed2f66e9c Mon Sep 17 00:00:00 2001
+From: Russ Allbery <rra@cpan.org>
+Date: Sat, 29 Aug 2026 10:38:02 -0700
+Subject: [PATCH] Test wrapping and fix Pod::Text::Overstrike
+
+Add tests for wrapping in Pod::Text and subclasses when the margin
+equals or exceeds the output width, and fix another bug discovered
+via that test in Pod::Text::Overstrike wrapping at a formatted space.
+Remove any partial space formatting or bold or underlined spaces from
+the start of the subsequent line.
+
+CVE: CVE-2026-82560
+Upstream-Status: Backport [https://github.com/rra/podlators/commit/092070954c04cffeb6ffd57a78d796eed2f66e9c]
+
+Backport Changes:
+- Omit the podlators 6.1.1 release-note hunk from Changes; Perl's
+  bundled copy retains its 5.01 distribution version and changelog.
+- Register wrap-width in the older snippet lists without importing
+  the absent nonbreaking-wrap or c-with-newline fixtures. Use test
+  plans 13, 7, 69 and 17 for Color, Overstrike, Text and Termcap.
+- Expand the older one-line Color and Termcap snippet lists across
+  three lines when adding wrap-width.
+- Apply the test copyright updates to the existing 5.01 year lists.
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ cpan/podlators/lib/Pod/Text/Overstrike.pm           | 15 ++++++++++-----
+ cpan/podlators/t/data/snippets/color/wrap-width     | 21 +++++++++++++++++++++
+ .../podlators/t/data/snippets/overstrike/wrap-width | 21 +++++++++++++++++++++
+ cpan/podlators/t/data/snippets/termcap/wrap-width   | 20 ++++++++++++++++++++
+ cpan/podlators/t/data/snippets/text/wrap-width      | 21 +++++++++++++++++++++
+ cpan/podlators/t/text/color.t                       |  8 +++++---
+ cpan/podlators/t/text/overstrike.t                  |  6 +++---
+ cpan/podlators/t/text/snippets.t                    |  6 +++---
+ cpan/podlators/t/text/termcap.t                     |  8 +++++---
+ 9 files changed, 109 insertions(+), 17 deletions(-)
+ create mode 100644 cpan/podlators/t/data/snippets/color/wrap-width
+ create mode 100644 cpan/podlators/t/data/snippets/overstrike/wrap-width
+ create mode 100644 cpan/podlators/t/data/snippets/termcap/wrap-width
+ create mode 100644 cpan/podlators/t/data/snippets/text/wrap-width
+
+diff --git a/cpan/podlators/lib/Pod/Text/Overstrike.pm b/cpan/podlators/lib/Pod/Text/Overstrike.pm
+index 12e703e..ef41684 100644
+--- a/cpan/podlators/lib/Pod/Text/Overstrike.pm
++++ b/cpan/podlators/lib/Pod/Text/Overstrike.pm
+@@ -118,14 +118,19 @@ sub wrap {
+         $width = $self->{opt_width};
+     }
+ 
++    # This regex represents a single character, that's possibly underlined or
++    # in bold (in which case, it's three characters; the character, a
++    # backspace, and a character).  Use [^\n] rather than . to protect against
++    # odd settings of $*.
++    my $char = '(?:[^\n][\b])?[^\n]';
++
++    # Perform the wrapping.  After we find a break point, remove any
++    # underlined or bold spaces left over in the input text after the break
++    # point.
+     while (length > $width) {
+-        # This regex represents a single character, that's possibly underlined
+-        # or in bold (in which case, it's three characters; the character, a
+-        # backspace, and a character).  Use [^\n] rather than . to protect
+-        # against odd settings of $*.
+-        my $char = '(?:[^\n][\b])?[^\n]';
+         if (s/^((?>$char){0,$width})(?:\Z|\s+)//) {
+             $output .= $spaces . $1 . "\n";
++            s/^(?:[\b][ _])?(?:[ ][\b][ ])*//;
+         } else {
+             last;
+         }
+diff --git a/cpan/podlators/t/data/snippets/color/wrap-width b/cpan/podlators/t/data/snippets/color/wrap-width
+new file mode 100644
+index 0000000..0ca0e66
+--- /dev/null
++++ b/cpan/podlators/t/data/snippets/color/wrap-width
+@@ -0,0 +1,21 @@
++[name]
++Wrap with too-long indent
++
++[input]
++=over 72
++
++This paragraph cannot be wrapped because the total margin is equal to the
++maximum width.
++
++=back
++
++[output]
++This paragraph cannot be wrapped because the total margin is equal to the
++maximum width.
++
++[1mPOD ERRORS[0m
++    Hey! [1mThe above document had some coding errors, which are explained[0m
++    [1mbelow:[0m
++
++    Around line 6:
++        Margin is wider than the output width
+diff --git a/cpan/podlators/t/data/snippets/overstrike/wrap-width b/cpan/podlators/t/data/snippets/overstrike/wrap-width
+new file mode 100644
+index 0000000..4643b86
+--- /dev/null
++++ b/cpan/podlators/t/data/snippets/overstrike/wrap-width
+@@ -0,0 +1,21 @@
++[name]
++Wrap with too-long indent
++
++[input]
++=over 72
++
++This paragraph cannot be wrapped because the total margin is equal to the
++maximum width.
++
++=back
++
++[output]
++This paragraph cannot be wrapped because the total margin is equal to the
++maximum width.
++
++PPOODD  EERRRROORRSS
++    Hey! TThhee  aabboovvee  ddooccuummeenntt  hhaadd  ssoommee  ccooddiinngg  eerrrroorrss,,  wwhhiicchh  aarree  eexxppllaaiinneedd
++    bbeellooww::
++
++    Around line 6:
++        Margin is wider than the output width
+diff --git a/cpan/podlators/t/data/snippets/termcap/wrap-width b/cpan/podlators/t/data/snippets/termcap/wrap-width
+new file mode 100644
+index 0000000..251dce5
+--- /dev/null
++++ b/cpan/podlators/t/data/snippets/termcap/wrap-width
+@@ -0,0 +1,20 @@
++[name]
++Wrap with too-long indent
++
++[input]
++=over 76
++
++This paragraph cannot be wrapped because the total margin is equal to the
++maximum width.
++
++=back
++
++[output]
++This paragraph cannot be wrapped because the total margin is equal to the
++maximum width.
++
++[1mPOD ERRORS[m
++    Hey! [1mThe above document had some coding errors, which are explained below:[m
++
++    Around line 6:
++        Margin is wider than the output width
+diff --git a/cpan/podlators/t/data/snippets/text/wrap-width b/cpan/podlators/t/data/snippets/text/wrap-width
+new file mode 100644
+index 0000000..2e3e45f
+--- /dev/null
++++ b/cpan/podlators/t/data/snippets/text/wrap-width
+@@ -0,0 +1,21 @@
++[name]
++Wrap with too-long indent
++
++[input]
++=over 72
++
++This paragraph cannot be wrapped because the total margin is equal to the
++maximum width.
++
++=back
++
++[output]
++This paragraph cannot be wrapped because the total margin is equal to the
++maximum width.
++
++POD ERRORS
++    Hey! The above document had some coding errors, which are explained
++    below:
++
++    Around line 6:
++        Margin is wider than the output width
+diff --git a/cpan/podlators/t/text/color.t b/cpan/podlators/t/text/color.t
+index aa75bee..5c98e1f 100644
+--- a/cpan/podlators/t/text/color.t
++++ b/cpan/podlators/t/text/color.t
+@@ -2,7 +2,7 @@
+ #
+ # Test Pod::Text::Color behavior with various snippets.
+ #
+-# Copyright 2002, 2004, 2006, 2009, 2012-2013, 2018-2019
++# Copyright 2002, 2004, 2006, 2009, 2012-2013, 2018-2019, 2026
+ #     Russ Allbery <rra@cpan.org>
+ #
+ # This program is free software; you may redistribute it and/or modify it
+@@ -14,7 +14,7 @@ use warnings;
+ 
+ use lib 't/lib';
+ 
+-use Test::More tests => 11;
++use Test::More tests => 13;
+ use Test::Podlators qw(test_snippet);
+ 
+ # Load the module.
+@@ -23,7 +23,9 @@ BEGIN {
+ }
+ 
+ # List of snippets run by this test.
+-my @snippets = qw(escape-wrapping tag-width tag-wrapping width wrapping);
++my @snippets = qw(
++    escape-wrapping tag-width tag-wrapping width wrap-width wrapping
++);
+ 
+ # Run all the tests.
+ for my $snippet (@snippets) {
+diff --git a/cpan/podlators/t/text/overstrike.t b/cpan/podlators/t/text/overstrike.t
+index 7cdaa53..94372eb 100644
+--- a/cpan/podlators/t/text/overstrike.t
++++ b/cpan/podlators/t/text/overstrike.t
+@@ -2,7 +2,7 @@
+ #
+ # Test Pod::Text::Overstrike with various snippets.
+ #
+-# Copyright 2002, 2004, 2006, 2009, 2012-2013, 2018-2019
++# Copyright 2002, 2004, 2006, 2009, 2012-2013, 2018-2019, 2026
+ #     Russ Allbery <rra@cpan.org>
+ #
+ # This program is free software; you may redistribute it and/or modify it
+@@ -16,7 +16,7 @@ use warnings;
+ 
+ use lib 't/lib';
+ 
+-use Test::More tests => 5;
++use Test::More tests => 7;
+ use Test::Podlators qw(test_snippet);
+ 
+ BEGIN {
+@@ -24,7 +24,7 @@ BEGIN {
+ }
+ 
+ # List of snippets run by this test.
+-my @snippets = qw(tag-width wrapping);
++my @snippets = qw(tag-width wrap-width wrapping);
+ 
+ # Run all the tests.
+ for my $snippet (@snippets) {
+diff --git a/cpan/podlators/t/text/snippets.t b/cpan/podlators/t/text/snippets.t
+index d8eb46a..d766b71 100644
+--- a/cpan/podlators/t/text/snippets.t
++++ b/cpan/podlators/t/text/snippets.t
+@@ -2,7 +2,7 @@
+ #
+ # Test Pod::Text behavior with various snippets.
+ #
+-# Copyright 2002, 2004, 2006-2009, 2012, 2018-2020, 2022
++# Copyright 2002, 2004, 2006-2009, 2012, 2018-2020, 2022, 2026
+ #     Russ Allbery <rra@cpan.org>
+ #
+ # This program is free software; you may redistribute it and/or modify it
+@@ -16,7 +16,7 @@ use warnings;
+ 
+ use lib 't/lib';
+ 
+-use Test::More tests => 67;
++use Test::More tests => 69;
+ use Test::Podlators qw(test_snippet);
+ 
+ # Load the module.
+@@ -31,7 +31,7 @@ my @snippets = qw(
+     guesswork-no-quoting late-encoding link-rt link-url margin naive
+     name-quotes name-quotes-none non-latin nonbreaking-space
+     nonbreaking-space-l nourls periods quotes-opt s-whitespace
+-    sentence-spacing utf8 verbatim
++    sentence-spacing utf8 verbatim wrap-width
+ );
+ 
+ # Run all the tests.
+diff --git a/cpan/podlators/t/text/termcap.t b/cpan/podlators/t/text/termcap.t
+index 33ce757..9840cce 100644
+--- a/cpan/podlators/t/text/termcap.t
++++ b/cpan/podlators/t/text/termcap.t
+@@ -2,7 +2,7 @@
+ #
+ # Test Pod::Text::Termcap behavior with various snippets.
+ #
+-# Copyright 2002, 2004, 2006, 2009, 2012-2014, 2018-2019, 2022
++# Copyright 2002, 2004, 2006, 2009, 2012-2014, 2018-2019, 2022, 2026
+ #     Russ Allbery <rra@cpan.org>
+ #
+ # This program is free software; you may redistribute it and/or modify it
+@@ -16,7 +16,7 @@ use warnings;
+ 
+ use lib 't/lib';
+ 
+-use Test::More tests => 15;
++use Test::More tests => 17;
+ use Test::Podlators qw(test_snippet);
+ 
+ # Load the module.
+@@ -35,7 +35,9 @@ my $parser = Pod::Text::Termcap->new();
+ is($parser->format_regex(), "\\\e\\[1m|\\\e\\[4m|\\\e\\[m", 'Character regex');
+ 
+ # List of snippets run by this test.
+-my @snippets = qw(escape-wrapping tag-width tag-wrapping width wrapping);
++my @snippets = qw(
++    escape-wrapping tag-width tag-wrapping width wrap-width wrapping
++);
+ 
+ # Run all the tests.
+ for my $snippet (@snippets) {
+-- 
+2.35.6
diff --git a/meta/recipes-devtools/perl/perl_5.38.4.bb b/meta/recipes-devtools/perl/perl_5.38.4.bb
index 42c8be0..59df6f7 100644
--- a/meta/recipes-devtools/perl/perl_5.38.4.bb
+++ b/meta/recipes-devtools/perl/perl_5.38.4.bb
@@ -27,6 +27,8 @@ SRC_URI = "https://www.cpan.org/src/5.0/perl-${PV}.tar.gz;name=perl \
            file://CVE-2026-19487.patch \
            file://CVE-2026-15534_p1.patch \
            file://CVE-2026-15534_p2.patch \
+           file://CVE-2026-82560_p1.patch \
+           file://CVE-2026-82560_p2.patch \
            "
 SRC_URI:append:class-native = " \
            file://perl-configpm-switch.patch \
-- 
2.35.6
