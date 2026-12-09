Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8388.1796855579252716854
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=hbX6djsz;
 spf=pass (domain: smile.fr, ip: 209.85.128.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so10141785e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855578; x=1797460378; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m+ImvrdCDrPRpjhy6duIV1NXIX9xHc7zGhIt3uRF70U=;
        b=hbX6djszxI+3zuXAoMV2aZ49m6Vh8a5zQu+eAfz8Lz0BcsqX/DEn5Ws5M7FtNsyTbj
         +wNlQQHi9Li1yk+2c5xmmeHhDdIAwGbnA7NgV950DTwKujho5amEeQMD0TKdl4M9a2Vf
         QlnvZ/GEdssg+ZjUuTT1uSpu9vaQLR2NACLhKYf0Qt3nGMONDiy/dwQu99ANJjJFJAwb
         LG8/EAcJpOarqQSAnSa6QVOLWF8u9I/PhB5VZAMAghpnvX3XOkEveCGbCd/bsYMKvDcL
         yl45moQKH1dWDUZOI+RfhaBNgGbsiDhvd+vzCuZpTEphJJFqx77MxYjTUAly7kYUyuzu
         OCZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855578; x=1797460378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=m+ImvrdCDrPRpjhy6duIV1NXIX9xHc7zGhIt3uRF70U=;
        b=WZNcLVNaPsxRSIWWhEQeqN/OTLDGJoQQ+Gew1FBD/MSurvpllyYUw39miVbd7wAJFd
         /sfiyz/fuwDqHXX6RBEuE0NaW5vTZ71OtK5RYmwG4tszzc98OZmFPtUUFtabtFu9zwti
         2WA104gMNtZ8DfnrtwOP9wOAYrSPvOrTAuuq1MHh+9rrxcEcaJjgUqIyvrsIR/MqQBlq
         zXVyCjiHM4cTqM6sG0AzvRxplNnchaQPD+FvITOI7CBeHnnbbWribCSTkjgHXScNcXUj
         I770nnta2ERWnLBRyuYtncfLcSepvafpm2GXU+MBOAYtYRMzJCMRYctqxbrX/ECeeblA
         nN5w==
X-Gm-Message-State: APuU4Z+G8PwKERrKLFaHMrLZJbp4TbzYCt8cOcw5y7vHS0/+5zD3kiKu
	aWUI2N1531KKNTirllcocaGPmjxGCinSRtpHvc/WX+hPRqLgaHl4F5Nzakn/kpizU34TOMFTfyY
	vc1R5kTw=
X-Gm-Gg: AZFdTZdZXnasHPQt2cHTmO4lAFHla6wN6CXyiMTdObuCYig39S56DtXbnteCyyBikEV
	hNt+Lo3cixr/esMGqZ/oC4oGIwuMyD8S9O/vbl7Vt3fgInOZ5LTCw+3noUVu1WNmjJsRwo8cFD7
	DyMESfYhfKdDunlhGzYS9WO3k2zMNm3xKeEo1aedkJ70fXT98x8HttIC6kR88mtWxuoJi3zMzeB
	ncnnc+U3MmKvRxWZCpqwj4SCdPJcaX9tmJZoE0mOwtXr608b2PqRHcKBy5uZ3uwa6j81SRvnbye
	EzApzRrU46ehus8J+O4eLExInNgGFEQA4JRsjK0PEyGkwxb88X59aaZItO525n3u5EbTU/y/ie8
	h6VOgM85Wa6G9qEhU8KauWFzQwglx0ljM9ghsf56m74nx4P5o6JrBm5wjn1ZpcWt8wJ/gUWtBCz
	DawT/kp8c+rvwmG3wEpQ5fMZrSUfZqNrgBI4e4ogmzY5Q/rjvZh7gI/yE90xlc9Ui4X2UVZ/Ftg
	UC7pAWkvTBcN04vgGe7+Z0HXW12B2tMINx5zPEiKHRht/gtxMMMXKKqJk6OW9aThocA9VB537kw
	l0FGs/DwwQwgmjmRr4LJ81i2inMRrd3Nb90L2TZia1kvQFXuSjeDvQiTfwqxbnWOYBC25Z/23gY
	ooZzeqgn4kL419cYU2usFCv7cocQj
X-Received: by 2002:a05:600c:1991:b0:4bc:3ef:fddc with SMTP id 5b1f17b1804b1-4bc0ed0536dmr71591715e9.11.1796855577406;
        Wed, 09 Dec 2026 14:32:57 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.56
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:56 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 37/76] perl: fix CVE-2026-82560
Date: Wed,  9 Dec 2026 23:31:38 +0100
Message-ID: <013dc3454dd7f039cbd4379987f8e7f7e5326ee6.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252443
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
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit bcaeba4184bf7be035ebc9fad2c4a90285e087e6)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../perl/files/CVE-2026-82560_p1.patch        | 147 +++++++++
 .../perl/files/CVE-2026-82560_p2.patch        | 298 ++++++++++++++++++
 meta/recipes-devtools/perl/perl_5.44.0.bb     |   2 +
 3 files changed, 447 insertions(+)
 create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-82560_p1.patch
 create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-82560_p2.patch

diff --git a/meta/recipes-devtools/perl/files/CVE-2026-82560_p1.patch b/meta/recipes-devtools/perl/files/CVE-2026-82560_p1.patch
new file mode 100644
index 00000000000..301e2c9444e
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
index 00000000000..7a872af2a63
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
diff --git a/meta/recipes-devtools/perl/perl_5.44.0.bb b/meta/recipes-devtools/perl/perl_5.44.0.bb
index 2c2e0755788..24381ee5558 100644
--- a/meta/recipes-devtools/perl/perl_5.44.0.bb
+++ b/meta/recipes-devtools/perl/perl_5.44.0.bb
@@ -15,6 +15,8 @@ SRC_URI = "https://www.cpan.org/src/5.0/perl-${PV}.tar.gz;name=perl \
            file://perl-dynloader.patch \
            file://0002-Constant-Fix-up-shebang.patch \
            file://0001-cpan-Sys-Syslog-Makefile.PL-Fix-_PATH_LOG-for-determ.patch \
+           file://CVE-2026-82560_p1.patch \
+           file://CVE-2026-82560_p2.patch \
            "
 SRC_URI:append:class-native = " \
            file://perl-configpm-switch.patch \
