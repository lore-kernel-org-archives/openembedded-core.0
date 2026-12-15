Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1525.1797378000867205440
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=j4qWfgZm;
 spf=pass (domain: smile.fr, ip: 209.85.221.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492690dd5daso1073406f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377999; x=1797982799; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g04spdsRvPerP9MRhbxcQsy8LrB4yk53RURSl6UY+2I=;
        b=j4qWfgZmPdyCFDma8w4je5JdVCXegURf6JoBy+g5VXWwCMwts1lC3OUsfX8I1e8j//
         r6s1XQ+F19eVdoWqB7Fkulb83dlwHrKs/sq7QpL1bEKf/So3Drh042X1IIflShjnvaoR
         HdEGgeiyW4ED2Y/Gu2ElhxGmEpYeFukLvqr6TS0aO+pxSyI8R0OXlpcQAp1cYd2Hkyxb
         HHoKScj0XAaYLpkr6mgZXp05ut1wbzAHOTgwI7WX3tY5LGD0iUZil/XTOas5gezFOTTM
         AyJbUDG1BSBjcqiIjGk65x9e6HTPAF6wGZi/wuHyB/2o4hewQowxMKR4NuVmAu78lsJl
         0+aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377999; x=1797982799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=g04spdsRvPerP9MRhbxcQsy8LrB4yk53RURSl6UY+2I=;
        b=0DgXoZeJ8qgOrze1u+V9e8QKNIAMO6iE7DCoLdd5m1/EzN+mJme2wXibbbcqFUltlm
         tIneliTvszTfVJeRCy/dOniYwtsH4/y1z9lIL+ybSrYNaMWi06y1gIVBEmjTF020S4Zy
         hbFgX7bgZMdvfZMnH2xdfzA7gOGZ0JVw06eqgw+2hx4fKp3OAiepCeOu4P5cDMrlz3wn
         Flkt5i7mD4l0DpYarAGULnyfZYoehJDo6sG2Mb+Hr3uKdMVR/iMQNTrv9rvOe8ujskF2
         MyPwVW2xTp+qfMLuKhfqdywJNlkfcabrrvR9eLiiwaq1Fu4tgEV+5khS+MDceSnRsZPy
         KUMw==
X-Gm-Message-State: AB4q+uEb3qQhk3j01IxTYj0CDLYnmbLU/gjr45fCJb0KJlSLtXpOyDgj
	biriTfqQWADNpKCurUrqlvwrh4u7KTkXzXKHVxAzqqBJzgpRMU2nkKbJ3fWURpYCf9YFkIQWHhH
	7xoPtAcA=
X-Gm-Gg: AZFdTZd3SZE8Y59q/ih90SX5qIR4dd8m+umAFTkQzV9jOtRsYHJr/lvJ0ZTVn+xMv9u
	tn9m8T/NqfeN+lTCM21L7ComjGvb4QIaX1le+LVYb6tKAUrGwrIqSDo+lA1ExoN9G7mnIyFrDyF
	o9pJdgeikLD5wisMSlxiyuEG4us4S49dQXC0e4bhjB+h4kYijYc9b/HuXJYiCKOorlDwLowLw7q
	q3KDU1Kbb7olxImQIXbL8uFduDLzsIl7Plu20v7wwhB+uDn8CCGZDQLDsXoFyDpvahFjK6dAzX6
	+xOSJoLUfKXyi/oAYza6HnCs4HKn2UHhiH+iaW9qzHo/L4FFUu09XKg8bSojvGxrYVcXIiextBC
	QqYFhuU9CzInP0ocJE57x6G2+QkVPzuIZeMnJ3GGJfDssQhE+AZj+oHuJfCeMJQxvLtgKpRTRBs
	60L0Gbu4TbZTXnexdaPLKlAl9dvXm5w42G205a1ZnNT3dKOPJ2I+Xess8Ky8/vXRp6LxqkdyrgB
	vzyvdziSnb16V5ZZoSEpUPmEojNj9scMmp09YeVT7L4dUu/SaAKUycgAwPCj9b7iTLYyeMha12y
	QvyiUGtXMOmrGpNflMHBZcclAloNrI0uf7DvFOlPwt7uodwfb843vydqiXOe7VVGoc/BJptIuAt
	6d+Eob3wbyhvEuN4wEOvh24KAlBZu9FzvhGDHNgFe7cnLvpCTYw==
X-Received: by 2002:a05:600c:468d:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bd936afb35mr9301815e9.10.1797377998974;
        Tue, 15 Dec 2026 15:39:58 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.58
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:58 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 43/78] perl: fix CVE-2026-82560
Date: Wed, 16 Dec 2026 00:38:38 +0100
Message-ID: <1e43a047fb10252159a6e14a4d260ecf1cc1e56f.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253001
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
 meta/recipes-devtools/perl/perl_5.42.3.bb     |   2 +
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
diff --git a/meta/recipes-devtools/perl/perl_5.42.3.bb b/meta/recipes-devtools/perl/perl_5.42.3.bb
index 1a8b0e11ee4..92c3ea42738 100644
--- a/meta/recipes-devtools/perl/perl_5.42.3.bb
+++ b/meta/recipes-devtools/perl/perl_5.42.3.bb
@@ -16,6 +16,8 @@ SRC_URI = "https://www.cpan.org/src/5.0/perl-${PV}.tar.gz;name=perl \
            file://0002-Constant-Fix-up-shebang.patch \
            file://determinism.patch \
            file://0001-cpan-Sys-Syslog-Makefile.PL-Fix-_PATH_LOG-for-determ.patch \
+           file://CVE-2026-82560_p1.patch \
+           file://CVE-2026-82560_p2.patch \
            "
 SRC_URI:append:class-native = " \
            file://perl-configpm-switch.patch \
