Received: from aer-iport-4.cisco.com (aer-iport-4.cisco.com [173.38.203.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30785.1796194754402378589
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:59:14 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=QgxCJ4ZT;
 spf=pass (domain: cisco.com, ip: 173.38.203.54, mailfrom: dkelaiya@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=18527; q=dns/txt;
  s=iport01; t=1796194754; x=1797404354;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=LiLqjsK4C2o1bVZFcTZT+mrm5OgQtujZHjcaZ3GjNfo=;
  b=QgxCJ4ZTI+SRNIsDLubF/xZMFuSaPperk+H2qOZP00pphnlt0Gc7mZsd
   Hzj1m9iF7BA6UpXeCZxj1/yn33ogcaTzuQs0u54R+ga6KDkWZQcadzOG/
   JvYVWkP0REHBSQdrZIcqbUqHwPSD06HRBn+DxHFjt/ipvEXYzrIEofEUd
   19Fe5CUjh4D+Q/SiOfLDylrOhxjV11q8GXItTu1SS0bnhiKtjpDRULvAO
   Lz/o527yXo0WJPjKWyVsZ217yPVuUPP0DZvk8mN4xLazy8EctDv8+zAQ+
   Cdv2wLsqBAV8M2E6DaqAOpDZdto+xVuN/1lUi47E5NhUDaXrJGct47rBt
   Q==;
X-CSE-ConnectionGUID: zgcqxE3mQband7Wdok3VBA==
X-CSE-MsgGUID: Bep0u8ixTxiQ49IPs6QWsA==
X-IPAS-Result: =?us-ascii?q?A0BLAgChwA9r/8xK/pBaglmCV3VgQ0kDlkoDnioUgWoPA?=
 =?us-ascii?q?QEBDy4WDQQBAYISgi1GAo4jAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKAQEFA?=
 =?us-ascii?q?QEBAgEHBYEOE4ZPDZASAQIBAwEmCwEYAS0QHAMBAi8nBCMIGYMCAYJ0AxG3V?=
 =?us-ascii?q?oF5M4EBgykBgVTbMwELFAGBOIVCiCVdGAFEhDonGxuBcoR/gQWBXAEBgRcMJ?=
 =?us-ascii?q?IZfBIINFYEMgVQeMTOMDwKBSIkOSIEeA1ksAVUTDQoLBwWBaAM1EioVbjIdg?=
 =?us-ascii?q?SM7F4EHGwYFgRyBHoESgQNbgSsmXQEhgQaBdgKCUYIAAgFGQQ4HRVMJJUMSR?=
 =?us-ascii?q?yQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCDQxyORAwHCQvBRcmPBsHgQwnH?=
 =?us-ascii?q?RsXDgIoBhUhC4EKGA1IESw3FRkEPm4HlEiDFwcxLwMYEwEHDBgXOTVMAwwdB?=
 =?us-ascii?q?ygckxmQH4IhoREKKIN6jCWNP3aHBhozhARNgQqlGAuYfYJZizIWlWQLT4Rrg?=
 =?us-ascii?q?Wg8gVlwFTuCZwlKGQ+OOYNrhRM0yRQnMgIJAy8BAQcCBw4DC4FokgABAQ?=
IronPort-Data: A9a23:s866kaIifsO/EJxbFE+RhZQlxSXFcZb7ZxGr2PjKsXjdYENS1mAOz
 GMfXm7Sa/jYNjGgKI8lat7ipBgHvZbRndNqSwYd+CA2RRqmiyZq6fd1j6vUF3nPRiEWZBs/t
 63yUvGZcoZpCCea9k3wWlTYhSEU/bmSQbbhA/LzNCl0RAt1IA8skhsLd9QR2uaEuvDnRVnS0
 T/Oi5eHYgH8gWYuajt8B5+r8XuDgtyj4Fv0gXRmDRx7lAe2v2UYCpsZOZawIxPQKqFIHvS3T
 vr017qw+GXU5X8FUrtJRZ6iLyXm6paLVeS/oiI+t5qK23CulQRuukoPD8fwXG8M49m/c3+d/
 /0W3XC4YV9B0qQhA43xWTEAe811FfUuFLMqvRFTvOTLp3AqfUcAzN18A0ovLaBD/999CGdCq
 sMULzNWUDqq0rfeLLKTEoGAh+wqIdOuOMYUvWttiGmCS/0nWpvEBa7N4Le03h9p2pwIR6uCI
 ZVFL2A3MHwsYDUXUrsTIJ49keOhh2j2WzZZs1mS46Ew5gA/ySQvjOC2bYOPILRmQ+1/k17Au
 zLH71jpAyhGZf2n0mS8zWmF07qncSTTHdh6+KeD3vlyjVuew2YeBBEbWR6wpuO0okq/QM5Eb
 UsM9ywjqKI/+ECmQp/6RRLQnZKflhcRQZ9UVuY98gzIkvGS6AeCDW9CRTlEADA7iPILqfUR/
 gfht7vU6fZH69V5lVr1Gm+okA6P
IronPort-HdrOrdr: A9a23:6An05K4I4+HOdOpEFgPXwOrXdLJyesId70hD6qm+c3Nom6uj5q
 eTdZsgtCMc5Ax9ZJhko6HjBEDiewK5yXcK2+ks1N6ZNWGM0ldAbrsSiLcKqAePJ8SRzIJgPN
 9bAstDIey1K0RmhsDn5wT9OdMhzN6btJ2Mv47lvhFQpcUAUdAZ0++/YTzra3FLeA==
X-Talos-CUID: =?us-ascii?q?9a23=3Adch1HGhgstaVVrTsFUdyWigwCjJuYHLW1Wf9eEq?=
 =?us-ascii?q?BA29vROKqRViTo51Oup87?=
X-Talos-MUID: 9a23:Hv/1vwgsLGEtjusCXQXpGcMpHspwu7n+CVAxgZQ/55ilDTcuAgiGpWHi
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,246,1787011200"; 
   d="scan'208";a="64035122"
Received: from aer-l-core-03.cisco.com ([144.254.74.204])
  by aer-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 02 Dec 2026 06:59:10 +0000
Received: from sjc-ads-5675.cisco.com (sjc-ads-5675.cisco.com [10.28.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-03.cisco.com (Postfix) with ESMTPS id CD95A180006D7;
	Wed,  2 Dec 2026 06:59:09 +0000 (GMT)
Received: by sjc-ads-5675.cisco.com (Postfix, from userid 1887444)
	id 72190CBF201; Tue,  1 Dec 2026 22:59:08 -0800 (PST)
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
To: openembedded-core@lists.openembedded.org
Cc: Darsh Kelaiya <dkelaiya@cisco.com>
Subject: [OE-core][wrynose][PATCH 2/2] perl: fix CVE-2026-82560
Date: Tue,  1 Dec 2026 22:59:01 -0800
Message-Id: <20261202065901.211525-2-dkelaiya@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261202065901.211525-1-dkelaiya@cisco.com>
References: <20261202065901.211525-1-dkelaiya@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5675.cisco.com [10.28.88.189];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.88.189, sjc-ads-5675.cisco.com
X-Outbound-Node: aer-l-core-03.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 06:59:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251786
Content-Type: text/plain; charset="utf-8"

From: Darsh Kelaiya <dkelaiya@cisco.com>

Backport the Pod::Text margin fix [1] for the bundled podlators 6.0.2
modules so malformed POD cannot loop indefinitely when indentation
leaves no usable output width. Include the required follow-up [2],
which fixes Overstrike wrapping exposed by the new regression tests,
and carry its four renderer fixtures and test registrations.

[1] https://github.com/rra/podlators/commit/70510174f69eb54aa6d617bde4e1402cd9b7c61f
[2] https://github.com/rra/podlators/commit/092070954c04cffeb6ffd57a78d796eed2f66e9c
[3] https://www.openwall.com/lists/oss-security/2026/09/19/6

Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
---
 .../perl/files/CVE-2026-82560_p1.patch        | 147 +++++++++
 .../perl/files/CVE-2026-82560_p2.patch        | 298 ++++++++++++++++++
 meta/recipes-devtools/perl/perl_5.42.3.bb     |   2 +
 3 files changed, 447 insertions(+)
 create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-82560_p1.patch
 create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-82560_p2.patch

diff --git a/meta/recipes-devtools/perl/files/CVE-2026-82560_p1.patch b/meta/recipes-devtools/perl/files/CVE-2026-82560_p1.patch
new file mode 100644
index 0000000..301e2c9
--- /dev/null
+++ b/meta/recipes-devtools/perl/files/CVE-2026-82560_p1.patch
@@ -0,0 +1,147 @@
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
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ cpan/podlators/lib/Pod/Text.pm            | 18 ++++++++++++++++++
+ cpan/podlators/lib/Pod/Text/Color.pm      | 11 ++++++++++-
+ cpan/podlators/lib/Pod/Text/Overstrike.pm | 12 +++++++++++-
+ cpan/podlators/lib/Pod/Text/Termcap.pm    | 11 ++++++++++-
+ 4 files changed, 49 insertions(+), 3 deletions(-)
+
+diff --git a/cpan/podlators/lib/Pod/Text.pm b/cpan/podlators/lib/Pod/Text.pm
+index e89b01d..1c95d26 100644
+--- a/cpan/podlators/lib/Pod/Text.pm
++++ b/cpan/podlators/lib/Pod/Text.pm
+@@ -248,6 +248,17 @@ sub wrap {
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
+@@ -1163,6 +1174,13 @@ and the input file it was given could not be opened.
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
+index 5212763..16e02ff 100644
+--- a/cpan/podlators/lib/Pod/Text/Color.pm
++++ b/cpan/podlators/lib/Pod/Text/Color.pm
+@@ -85,6 +85,15 @@ sub wrap {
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
+@@ -191,7 +200,7 @@ Russ Allbery <rra@cpan.org>.
+ 
+ =head1 COPYRIGHT AND LICENSE
+ 
+-Copyright 1999, 2001, 2004, 2006, 2008, 2009, 2018-2019, 2022, 2024 Russ
++Copyright 1999, 2001, 2004, 2006, 2008, 2009, 2018-2019, 2022, 2024, 2026 Russ
+ Allbery <rra@cpan.org>
+ 
+ This program is free software; you may redistribute it and/or modify it
+diff --git a/cpan/podlators/lib/Pod/Text/Overstrike.pm b/cpan/podlators/lib/Pod/Text/Overstrike.pm
+index 8982c42..f24a32c 100644
+--- a/cpan/podlators/lib/Pod/Text/Overstrike.pm
++++ b/cpan/podlators/lib/Pod/Text/Overstrike.pm
+@@ -103,6 +103,16 @@ sub wrap {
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
+ Copyright 2000 Joe Smith <Joe.Smith@inwap.com>
+ 
+-Copyright 2001, 2004, 2008, 2014, 2018-2019, 2022, 2024 Russ Allbery
++Copyright 2001, 2004, 2008, 2014, 2018-2019, 2022, 2024, 2026 Russ Allbery
+ <rra@cpan.org>
+ 
+ This program is free software; you may redistribute it and/or modify it
+diff --git a/cpan/podlators/lib/Pod/Text/Termcap.pm b/cpan/podlators/lib/Pod/Text/Termcap.pm
+index b628d7a..902edd4 100644
+--- a/cpan/podlators/lib/Pod/Text/Termcap.pm
++++ b/cpan/podlators/lib/Pod/Text/Termcap.pm
+@@ -147,6 +147,15 @@ sub wrap {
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
+@@ -263,7 +272,7 @@ Russ Allbery <rra@cpan.org>
+ =head1 COPYRIGHT AND LICENSE
+ 
+ Copyright 1999, 2001-2002, 2004, 2006, 2008-2009, 2014-2015, 2018-2019, 2022,
+-2024 Russ Allbery <rra@cpan.org>
++2024, 2026 Russ Allbery <rra@cpan.org>
+ 
+ This program is free software; you may redistribute it and/or modify it
+ under the same terms as Perl itself.
+-- 
+2.35.6
diff --git a/meta/recipes-devtools/perl/files/CVE-2026-82560_p2.patch b/meta/recipes-devtools/perl/files/CVE-2026-82560_p2.patch
new file mode 100644
index 0000000..7a872af
--- /dev/null
+++ b/meta/recipes-devtools/perl/files/CVE-2026-82560_p2.patch
@@ -0,0 +1,298 @@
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
+  bundled copy retains its 6.0.2 distribution version and changelog.
+- Use a 71-test plan for the plain-text suite, which lacks upstream's
+  unrelated c-with-newline snippet and its two checks.
+- Apply that suite's copyright update to its existing 2024 notice.
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ cpan/podlators/lib/Pod/Text/Overstrike.pm           | 15 ++++++++++-----
+ cpan/podlators/t/data/snippets/color/wrap-width     | 21 +++++++++++++++++++++
+ .../podlators/t/data/snippets/overstrike/wrap-width | 21 +++++++++++++++++++++
+ cpan/podlators/t/data/snippets/termcap/wrap-width   | 20 ++++++++++++++++++++
+ cpan/podlators/t/data/snippets/text/wrap-width      | 21 +++++++++++++++++++++
+ cpan/podlators/t/text/color.t                       |  7 ++++---
+ cpan/podlators/t/text/overstrike.t                  |  6 +++---
+ cpan/podlators/t/text/snippets.t                    |  6 +++---
+ cpan/podlators/t/text/termcap.t                     |  7 ++++---
+ 9 files changed, 107 insertions(+), 17 deletions(-)
+
+diff --git a/cpan/podlators/lib/Pod/Text/Overstrike.pm b/cpan/podlators/lib/Pod/Text/Overstrike.pm
+index f24a32c..b91f116 100644
+--- a/cpan/podlators/lib/Pod/Text/Overstrike.pm
++++ b/cpan/podlators/lib/Pod/Text/Overstrike.pm
+@@ -113,14 +113,19 @@ sub wrap {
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
+         if (s/^((?>$char){0,$width})(?:\Z|[ \t\n]+)//) {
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
+index e0edb79..2679c03
+--- a/cpan/podlators/t/text/color.t
++++ b/cpan/podlators/t/text/color.t
+@@ -2,7 +2,7 @@
+ #
+ # Test Pod::Text::Color behavior with various snippets.
+ #
+-# Copyright 2002, 2004, 2006, 2009, 2012-2013, 2018-2019, 2023-2024
++# Copyright 2002, 2004, 2006, 2009, 2012-2013, 2018-2019, 2023-2024, 2026
+ #     Russ Allbery <rra@cpan.org>
+ #
+ # This program is free software; you may redistribute it and/or modify it
+@@ -13,7 +13,7 @@ use warnings;
+ 
+ use lib 't/lib';
+ 
+-use Test::More tests => 13;
++use Test::More tests => 15;
+ use Test::Podlators qw(test_snippet);
+ 
+ # Load the module.
+@@ -26,7 +26,8 @@ delete $ENV{NO_COLOR};
+ 
+ # List of snippets run by this test.
+ my @snippets = qw(
+-    escape-wrapping nonbreaking-wrap tag-width tag-wrapping width wrapping
++    escape-wrapping nonbreaking-wrap tag-width tag-wrapping width wrap-width
++    wrapping
+ );
+ 
+ # Run all the tests.
+diff --git a/cpan/podlators/t/text/overstrike.t b/cpan/podlators/t/text/overstrike.t
+index 16bd29d..ebb3ae5
+--- a/cpan/podlators/t/text/overstrike.t
++++ b/cpan/podlators/t/text/overstrike.t
+@@ -2,7 +2,7 @@
+ #
+ # Test Pod::Text::Overstrike with various snippets.
+ #
+-# Copyright 2002, 2004, 2006, 2009, 2012-2013, 2018-2019, 2024
++# Copyright 2002, 2004, 2006, 2009, 2012-2013, 2018-2019, 2024, 2026
+ #     Russ Allbery <rra@cpan.org>
+ #
+ # This program is free software; you may redistribute it and/or modify it
+@@ -15,7 +15,7 @@ use warnings;
+ 
+ use lib 't/lib';
+ 
+-use Test::More tests => 7;
++use Test::More tests => 9;
+ use Test::Podlators qw(test_snippet);
+ 
+ BEGIN {
+@@ -23,7 +23,7 @@ BEGIN {
+ }
+ 
+ # List of snippets run by this test.
+-my @snippets = qw(nonbreaking-wrap tag-width wrapping);
++my @snippets = qw(nonbreaking-wrap tag-width wrap-width wrapping);
+ 
+ # Run all the tests.
+ for my $snippet (@snippets) {
+diff --git a/cpan/podlators/t/text/snippets.t b/cpan/podlators/t/text/snippets.t
+index 83e8ad0..f0532e3 100644
+--- a/cpan/podlators/t/text/snippets.t
++++ b/cpan/podlators/t/text/snippets.t
+@@ -2,7 +2,7 @@
+ #
+ # Test Pod::Text behavior with various snippets.
+ #
+-# Copyright 2002, 2004, 2006-2009, 2012, 2018-2020, 2022, 2024
++# Copyright 2002, 2004, 2006-2009, 2012, 2018-2020, 2022, 2024-2026
+ #     Russ Allbery <rra@cpan.org>
+ #
+ # This program is free software; you may redistribute it and/or modify it
+@@ -15,7 +15,7 @@ use warnings;
+ 
+ use lib 't/lib';
+ 
+-use Test::More tests => 69;
++use Test::More tests => 71;
+ use Test::Podlators qw(test_snippet);
+ 
+ # Load the module.
+@@ -30,7 +30,7 @@ my @snippets = qw(
+     guesswork-no-quoting late-encoding link-rt link-url margin naive
+     name-quotes name-quotes-none non-latin nonbreaking-space
+     nonbreaking-space-l nonbreaking-wrap nourls periods quotes-opt
+-    s-whitespace sentence-spacing utf8 verbatim
++    s-whitespace sentence-spacing utf8 verbatim wrap-width
+ );
+ 
+ # Run all the tests.
+diff --git a/cpan/podlators/t/text/termcap.t b/cpan/podlators/t/text/termcap.t
+index 57688ed..1914dd0
+--- a/cpan/podlators/t/text/termcap.t
++++ b/cpan/podlators/t/text/termcap.t
+@@ -2,7 +2,7 @@
+ #
+ # Test Pod::Text::Termcap behavior with various snippets.
+ #
+-# Copyright 2002, 2004, 2006, 2009, 2012-2014, 2018-2019, 2022, 2024
++# Copyright 2002, 2004, 2006, 2009, 2012-2014, 2018-2019, 2022, 2024, 2026
+ #     Russ Allbery <rra@cpan.org>
+ #
+ # This program is free software; you may redistribute it and/or modify it
+@@ -15,7 +15,7 @@ use warnings;
+ 
+ use lib 't/lib';
+ 
+-use Test::More tests => 17;
++use Test::More tests => 19;
+ use Test::Podlators qw(test_snippet);
+ 
+ # Load the module.
+@@ -35,7 +35,8 @@ is($parser->format_regex(), "\\\e\\[1m|\\\e\\[4m|\\\e\\[m", 'Character regex');
+ 
+ # List of snippets run by this test.
+ my @snippets = qw(
+-    escape-wrapping nonbreaking-wrap tag-width tag-wrapping width wrapping
++    escape-wrapping nonbreaking-wrap tag-width tag-wrapping width wrap-width
++    wrapping
+ );
+ 
+ # Run all the tests.
+-- 
+2.35.6
diff --git a/meta/recipes-devtools/perl/perl_5.42.3.bb b/meta/recipes-devtools/perl/perl_5.42.3.bb
index d118e4d..08491e6 100644
--- a/meta/recipes-devtools/perl/perl_5.42.3.bb
+++ b/meta/recipes-devtools/perl/perl_5.42.3.bb
@@ -18,6 +18,8 @@ SRC_URI = "https://www.cpan.org/src/5.0/perl-${PV}.tar.gz;name=perl \
            file://0001-cpan-Sys-Syslog-Makefile.PL-Fix-_PATH_LOG-for-determ.patch \
            file://CVE-2026-15534_p1.patch \
            file://CVE-2026-15534_p2.patch \
+           file://CVE-2026-82560_p1.patch \
+           file://CVE-2026-82560_p2.patch \
            "
 SRC_URI:append:class-native = " \
            file://perl-configpm-switch.patch \
-- 
2.35.6
