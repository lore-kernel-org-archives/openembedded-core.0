Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8575.1798348654968486279
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 21:17:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Y+yL6WHd;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=S2ILj+YY;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a2b5eec618-c83077db-c9a5-47ae-85c9-3afa7f28f4de-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798348654;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=p9oP7TPVBCQzwV06rBdGnVg8hRAlhosEtxoy1Ra+u8A=;
	b=Y+yL6WHdqR3V/SrVAnAZEDhAc17apJqvsiP6Eaxnc3uEC9+G+e1bTZNLd677ZulE
	FlNUHS+d88c2Ox/3h2PpoE/puZR/MtDLzV4CPt0eKGnTZplCs9TK2+YEQ8EMmIkBZ9V
	5yT7DgcsYYsCgE/roMfMVvnGpaHywzE76q+ummO0=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798348654;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=p9oP7TPVBCQzwV06rBdGnVg8hRAlhosEtxoy1Ra+u8A=;
	b=S2ILj+YYMOv/SbxikzBIZKopmTVbKx6gw9XawMMR8Hfnm2dk0hDQ9QKFdB8sXh5M
	b+ZOZPaQnM1DOgDADj0j6Lv+WQZtXplFlMH8jmVWH8Dg8RbHE3iCzpHVURc3uO7zZL6
	3TAT6BQN+N0KQuk4Vsevop3lQl6tUki/fo6orRZk=
Content-Type: multipart/mixed; boundary="===============2775921703595818080=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Aravind Bandari <Aravind.Bandari@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] autoconf-archive: upgrading to 2026.12.26 SUCCEEDED
Message-ID: <010101a2b5eec618-c83077db-c9a5-47ae-85c9-3afa7f28f4de-000000@us-west-2.amazonses.com>
Date: Sun, 27 Dec 2026 05:17:34 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.27-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 05:17:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253696

--===============2775921703595818080==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *autoconf-archive* to *2026.12.26* has Succeeded.

Next steps:
    - apply the patch: git am 0001-autoconf-archive-upgrade-2026.11.11-2026.12.26.patch
    - check the changes to upstream patches and summarize them in the commit message,
    - compile an image that contains the package
    - perform some basic sanity tests
    - amend the patch and sign it off: git commit -s --reset-author --amend
    - send it to the appropriate mailing list

Alternatively, if you believe the recipe should not be upgraded at this time,
you can fill RECIPE_NO_UPDATE_REASON in respective recipe file so that
automatic upgrades would no longer be attempted.

Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper

-- >8 --
From 401b1214467d1e366f460a3f28858ca07d7e6ac5 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sun, 27 Dec 2026 05:11:05 +0000
Subject: [PATCH] autoconf-archive: upgrade 2026.11.11 -> 2026.12.26

ax_boost_system.m4: Fix for new versions of boost.
Since Boost 1.69 System is header-only library.
Until Boost 1.89 a stub shared object were supplied.

ax_ac_print_to_file.m4: define the file escapes in every call
AX_AC_PRINT_TO_FILE called AC_REQUIRE([AX_FILE_ESCAPES]) inside the
argument of m4_esyscmd. AC_REQUIRE expands a macro only once, but each
m4_esyscmd runs a new shell. Thus, only the first call of the macro
could use AX_DOLLAR, AX_DQ and the other escapes. In later calls, and
after a call of AX_AC_APPEND_TO_FILE, they were empty, and the file
got "x q" instead of "$x "q"".

Expand AX_FILE_ESCAPES directly in the command, as
AX_AC_APPEND_TO_FILE does.

ax_ac_{append,print}_to_file.m4: fix the description
The description of AX_AC_APPEND_TO_FILE was missing the words "file
when", so the first sentence did not make sense. Also add a missing
comma to the second sentence of both macros.

ax_lib_postgresql.m4: update the documentation
Describe the current behavior: pkg-config is tried first and pg_config
second, an explicit --with-postgresql=PATH skips pkg-config, and the
POSTGRESQL_* variables override the detected flags. Fix the claim that
the macro takes only one argument, name AC_DEFINE(HAVE_POSTGRESQL)
correctly, and say that the default ACTION-IF-NOT-FOUND stops with an
error unless --without-postgresql was given.

Add a BUGS section for three remaining problems: PG_CONFIG does not
skip pkg-config the way --with-postgresql=PATH does, the override
variables have no effect when neither pkg-config nor pg_config is
found, and pkg-config is searched for even with --without-postgresql.

Merge pull request #352 from okbob/master
cleaning ax_lib_postgresql

ax_lib_hdf5.m4: recommend pkg-config for HDF5 2.0 and later
HDF5 2.0 and later can only be built with CMake, and CMake builds
install pkg-config files. Document that PKG_CHECK_MODULES is the
preferred way to find HDF5 when these files are available, as
promised in #343.

Merge pull request #347 from ngie-eign/add-stdc-check-macros
Add a simple stub for checking -std=<foo> with C compilers

Merge pull request #356 from MisterDA/ax_pthread-fixes
`ax_pthread`: fix four bugs

Merge pull request #355 from MisterDA/ax_check_xxx_flags-fixes
`ax_check_{compile,preproc,link}_flag`: fix four bugs

Merge pull request #353 from MisterDA/ax_cxx_compile_stdcxx-fixes
`ax_cxx_compile_stdcxx:` fix three bugs, follow Autoconf on `-std`

Add a simple stub for checking -std=<foo> with C compilers
Adding the ability for consumers to specify required C standard versions
as C standards expand is helpful, much like `ax_cxx_compile_stdcxx.m4`
provides for C++.

The general interface is the same as the C++ macros: the only real
difference (currently) is in terms of variable naming.

Admittedly, C standard support is a bit tricky to determine: checking if
a `-std` flag supports a particular value only tells part of the story
as to whether or not a C standard is technically supported by the
compiler. Some basic conformance tests were added for C99, C11, and C23.

More effort will need to go into adding conformance tests to confirm
language extensions and/or features are or aren't present in a C
compiler.

This is based off of `ax_cxx_compile_stdcxx.m4`, serial 26.
pkg_config branch is called again
ax_pthread: bump serial

ax_pthread: do not add the Clang flag two times
With Clang, AX_PTHREAD can add a flag to PTHREAD_CFLAGS, to stop the
"argument unused" warning. When the macro is called two times, the
second call starts with the PTHREAD_CFLAGS of the first call. Then
the second call added the flag again. Thus, PTHREAD_CFLAGS had the
flag two times. The macro already prevents this problem for the
other values that it adds two times.

Add the flag only if PTHREAD_CFLAGS does not contain it.

Modern Clang does not need the flag. To reproduce, set the cache
variable to a flag:

    mkdir -p t/m4 && cd t
    cp /path/to/ax_pthread.m4 m4/
    cat > configure.ac <<'EOF'
    AC_INIT([t], [1])
    AC_CONFIG_MACRO_DIRS([m4])
    AC_PROG_CC
    AX_PTHREAD
    AC_MSG_NOTICE([1: PTHREAD_CFLAGS=$PTHREAD_CFLAGS])
    AX_PTHREAD
    AC_MSG_NOTICE([2: PTHREAD_CFLAGS=$PTHREAD_CFLAGS])
    AC_OUTPUT
    EOF
    autoreconf -fi
    ./configure CC=clang \
      ax_cv_PTHREAD_CLANG_NO_WARN_FLAG=-Qunused-arguments |
      grep PTHREAD_CFLAGS

Before this change:

    configure: 1: PTHREAD_CFLAGS=-Qunused-arguments -pthread
    configure: 2: PTHREAD_CFLAGS=-Qunused-arguments -Qunused-arguments -pthread

After this change:

    configure: 1: PTHREAD_CFLAGS=-Qunused-arguments -pthread
    configure: 2: PTHREAD_CFLAGS=-Qunused-arguments -pthread

ax_pthread: do not add a Clang flag when pthreads do not work
With Clang, AX_PTHREAD looks for a flag that stops the "argument
unused" warning when the linker gets -pthread. The macro added this
flag to PTHREAD_CFLAGS also when no thread flags worked. Thus,
PTHREAD_CFLAGS was not empty when the macro did not find pthreads.
Also, the macro did an unnecessary test i

[Changelog truncated as it exceeds 5000 characters;
the full changelog can be found in an attachment to the AUH email]
---
 ...onf-archive_2026.11.11.bb => autoconf-archive_2026.12.26.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/autoconf-archive/{autoconf-archive_2026.11.11.bb => autoconf-archive_2026.12.26.bb} (85%)

diff --git a/meta/recipes-devtools/autoconf-archive/autoconf-archive_2026.11.11.bb b/meta/recipes-devtools/autoconf-archive/autoconf-archive_2026.12.26.bb
similarity index 85%
rename from meta/recipes-devtools/autoconf-archive/autoconf-archive_2026.11.11.bb
rename to meta/recipes-devtools/autoconf-archive/autoconf-archive_2026.12.26.bb
index abecffba0c..cd4a8b6446 100644
--- a/meta/recipes-devtools/autoconf-archive/autoconf-archive_2026.11.11.bb
+++ b/meta/recipes-devtools/autoconf-archive/autoconf-archive_2026.12.26.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=11cc2d3ee574f9d6b7ee797bdce4d423 \
     file://COPYING.EXCEPTION;md5=fdef168ebff3bc2f13664c365a5fb515"
 
 SRC_URI = "${GNU_MIRROR}/${BPN}/${BPN}-${PV}.tar.xz"
-SRC_URI[sha256sum] = "2c18f15e2b3bb79e09622b27391df07d8608ce9f07fbfc7c1143fa683891ab26"
+SRC_URI[sha256sum] = "82195c897bde411400d15addbf7c6df8c39237e3ae324b336f1beaf3b47349a9"
 
 inherit autotools allarch texinfo
 
-- 
2.47.1


--===============2775921703595818080==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-autoconf-archive-upgrade-2026.11.11-2026.12.26.patch"

RnJvbSA0MDFiMTIxNDQ2N2QxZTM2NmY0NjBhM2YyODg1OGNhMDdkN2U2YWM1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFN1biwgMjcgRGVjIDIwMjYgMDU6MTE6MDUgKzAwMDAKU3ViamVjdDogW1BBVENIXSBh
dXRvY29uZi1hcmNoaXZlOiB1cGdyYWRlIDIwMjYuMTEuMTEgLT4gMjAyNi4xMi4yNgoKYXhfYm9v
c3Rfc3lzdGVtLm00OiBGaXggZm9yIG5ldyB2ZXJzaW9ucyBvZiBib29zdC4KU2luY2UgQm9vc3Qg
MS42OSBTeXN0ZW0gaXMgaGVhZGVyLW9ubHkgbGlicmFyeS4KVW50aWwgQm9vc3QgMS44OSBhIHN0
dWIgc2hhcmVkIG9iamVjdCB3ZXJlIHN1cHBsaWVkLgoKYXhfYWNfcHJpbnRfdG9fZmlsZS5tNDog
ZGVmaW5lIHRoZSBmaWxlIGVzY2FwZXMgaW4gZXZlcnkgY2FsbApBWF9BQ19QUklOVF9UT19GSUxF
IGNhbGxlZCBBQ19SRVFVSVJFKFtBWF9GSUxFX0VTQ0FQRVNdKSBpbnNpZGUgdGhlCmFyZ3VtZW50
IG9mIG00X2VzeXNjbWQuIEFDX1JFUVVJUkUgZXhwYW5kcyBhIG1hY3JvIG9ubHkgb25jZSwgYnV0
IGVhY2gKbTRfZXN5c2NtZCBydW5zIGEgbmV3IHNoZWxsLiBUaHVzLCBvbmx5IHRoZSBmaXJzdCBj
YWxsIG9mIHRoZSBtYWNybwpjb3VsZCB1c2UgQVhfRE9MTEFSLCBBWF9EUSBhbmQgdGhlIG90aGVy
IGVzY2FwZXMuIEluIGxhdGVyIGNhbGxzLCBhbmQKYWZ0ZXIgYSBjYWxsIG9mIEFYX0FDX0FQUEVO
RF9UT19GSUxFLCB0aGV5IHdlcmUgZW1wdHksIGFuZCB0aGUgZmlsZQpnb3QgInggcSIgaW5zdGVh
ZCBvZiAiJHggInEiIi4KCkV4cGFuZCBBWF9GSUxFX0VTQ0FQRVMgZGlyZWN0bHkgaW4gdGhlIGNv
bW1hbmQsIGFzCkFYX0FDX0FQUEVORF9UT19GSUxFIGRvZXMuCgpheF9hY197YXBwZW5kLHByaW50
fV90b19maWxlLm00OiBmaXggdGhlIGRlc2NyaXB0aW9uClRoZSBkZXNjcmlwdGlvbiBvZiBBWF9B
Q19BUFBFTkRfVE9fRklMRSB3YXMgbWlzc2luZyB0aGUgd29yZHMgImZpbGUKd2hlbiIsIHNvIHRo
ZSBmaXJzdCBzZW50ZW5jZSBkaWQgbm90IG1ha2Ugc2Vuc2UuIEFsc28gYWRkIGEgbWlzc2luZwpj
b21tYSB0byB0aGUgc2Vjb25kIHNlbnRlbmNlIG9mIGJvdGggbWFjcm9zLgoKYXhfbGliX3Bvc3Rn
cmVzcWwubTQ6IHVwZGF0ZSB0aGUgZG9jdW1lbnRhdGlvbgpEZXNjcmliZSB0aGUgY3VycmVudCBi
ZWhhdmlvcjogcGtnLWNvbmZpZyBpcyB0cmllZCBmaXJzdCBhbmQgcGdfY29uZmlnCnNlY29uZCwg
YW4gZXhwbGljaXQgLS13aXRoLXBvc3RncmVzcWw9UEFUSCBza2lwcyBwa2ctY29uZmlnLCBhbmQg
dGhlClBPU1RHUkVTUUxfKiB2YXJpYWJsZXMgb3ZlcnJpZGUgdGhlIGRldGVjdGVkIGZsYWdzLiBG
aXggdGhlIGNsYWltIHRoYXQKdGhlIG1hY3JvIHRha2VzIG9ubHkgb25lIGFyZ3VtZW50LCBuYW1l
IEFDX0RFRklORShIQVZFX1BPU1RHUkVTUUwpCmNvcnJlY3RseSwgYW5kIHNheSB0aGF0IHRoZSBk
ZWZhdWx0IEFDVElPTi1JRi1OT1QtRk9VTkQgc3RvcHMgd2l0aCBhbgplcnJvciB1bmxlc3MgLS13
aXRob3V0LXBvc3RncmVzcWwgd2FzIGdpdmVuLgoKQWRkIGEgQlVHUyBzZWN0aW9uIGZvciB0aHJl
ZSByZW1haW5pbmcgcHJvYmxlbXM6IFBHX0NPTkZJRyBkb2VzIG5vdApza2lwIHBrZy1jb25maWcg
dGhlIHdheSAtLXdpdGgtcG9zdGdyZXNxbD1QQVRIIGRvZXMsIHRoZSBvdmVycmlkZQp2YXJpYWJs
ZXMgaGF2ZSBubyBlZmZlY3Qgd2hlbiBuZWl0aGVyIHBrZy1jb25maWcgbm9yIHBnX2NvbmZpZyBp
cwpmb3VuZCwgYW5kIHBrZy1jb25maWcgaXMgc2VhcmNoZWQgZm9yIGV2ZW4gd2l0aCAtLXdpdGhv
dXQtcG9zdGdyZXNxbC4KCk1lcmdlIHB1bGwgcmVxdWVzdCAjMzUyIGZyb20gb2tib2IvbWFzdGVy
CmNsZWFuaW5nIGF4X2xpYl9wb3N0Z3Jlc3FsCgpheF9saWJfaGRmNS5tNDogcmVjb21tZW5kIHBr
Zy1jb25maWcgZm9yIEhERjUgMi4wIGFuZCBsYXRlcgpIREY1IDIuMCBhbmQgbGF0ZXIgY2FuIG9u
bHkgYmUgYnVpbHQgd2l0aCBDTWFrZSwgYW5kIENNYWtlIGJ1aWxkcwppbnN0YWxsIHBrZy1jb25m
aWcgZmlsZXMuIERvY3VtZW50IHRoYXQgUEtHX0NIRUNLX01PRFVMRVMgaXMgdGhlCnByZWZlcnJl
ZCB3YXkgdG8gZmluZCBIREY1IHdoZW4gdGhlc2UgZmlsZXMgYXJlIGF2YWlsYWJsZSwgYXMKcHJv
bWlzZWQgaW4gIzM0My4KCk1lcmdlIHB1bGwgcmVxdWVzdCAjMzQ3IGZyb20gbmdpZS1laWduL2Fk
ZC1zdGRjLWNoZWNrLW1hY3JvcwpBZGQgYSBzaW1wbGUgc3R1YiBmb3IgY2hlY2tpbmcgLXN0ZD08
Zm9vPiB3aXRoIEMgY29tcGlsZXJzCgpNZXJnZSBwdWxsIHJlcXVlc3QgIzM1NiBmcm9tIE1pc3Rl
ckRBL2F4X3B0aHJlYWQtZml4ZXMKYGF4X3B0aHJlYWRgOiBmaXggZm91ciBidWdzCgpNZXJnZSBw
dWxsIHJlcXVlc3QgIzM1NSBmcm9tIE1pc3RlckRBL2F4X2NoZWNrX3h4eF9mbGFncy1maXhlcwpg
YXhfY2hlY2tfe2NvbXBpbGUscHJlcHJvYyxsaW5rfV9mbGFnYDogZml4IGZvdXIgYnVncwoKTWVy
Z2UgcHVsbCByZXF1ZXN0ICMzNTMgZnJvbSBNaXN0ZXJEQS9heF9jeHhfY29tcGlsZV9zdGRjeHgt
Zml4ZXMKYGF4X2N4eF9jb21waWxlX3N0ZGN4eDpgIGZpeCB0aHJlZSBidWdzLCBmb2xsb3cgQXV0
b2NvbmYgb24gYC1zdGRgCgpBZGQgYSBzaW1wbGUgc3R1YiBmb3IgY2hlY2tpbmcgLXN0ZD08Zm9v
PiB3aXRoIEMgY29tcGlsZXJzCkFkZGluZyB0aGUgYWJpbGl0eSBmb3IgY29uc3VtZXJzIHRvIHNw
ZWNpZnkgcmVxdWlyZWQgQyBzdGFuZGFyZCB2ZXJzaW9ucwphcyBDIHN0YW5kYXJkcyBleHBhbmQg
aXMgaGVscGZ1bCwgbXVjaCBsaWtlIGBheF9jeHhfY29tcGlsZV9zdGRjeHgubTRgCnByb3ZpZGVz
IGZvciBDKysuCgpUaGUgZ2VuZXJhbCBpbnRlcmZhY2UgaXMgdGhlIHNhbWUgYXMgdGhlIEMrKyBt
YWNyb3M6IHRoZSBvbmx5IHJlYWwKZGlmZmVyZW5jZSAoY3VycmVudGx5KSBpcyBpbiB0ZXJtcyBv
ZiB2YXJpYWJsZSBuYW1pbmcuCgpBZG1pdHRlZGx5LCBDIHN0YW5kYXJkIHN1cHBvcnQgaXMgYSBi
aXQgdHJpY2t5IHRvIGRldGVybWluZTogY2hlY2tpbmcgaWYKYSBgLXN0ZGAgZmxhZyBzdXBwb3J0
cyBhIHBhcnRpY3VsYXIgdmFsdWUgb25seSB0ZWxscyBwYXJ0IG9mIHRoZSBzdG9yeQphcyB0byB3
aGV0aGVyIG9yIG5vdCBhIEMgc3RhbmRhcmQgaXMgdGVjaG5pY2FsbHkgc3VwcG9ydGVkIGJ5IHRo
ZQpjb21waWxlci4gU29tZSBiYXNpYyBjb25mb3JtYW5jZSB0ZXN0cyB3ZXJlIGFkZGVkIGZvciBD
OTksIEMxMSwgYW5kIEMyMy4KCk1vcmUgZWZmb3J0IHdpbGwgbmVlZCB0byBnbyBpbnRvIGFkZGlu
ZyBjb25mb3JtYW5jZSB0ZXN0cyB0byBjb25maXJtCmxhbmd1YWdlIGV4dGVuc2lvbnMgYW5kL29y
IGZlYXR1cmVzIGFyZSBvciBhcmVuJ3QgcHJlc2VudCBpbiBhIEMKY29tcGlsZXIuCgpUaGlzIGlz
IGJhc2VkIG9mZiBvZiBgYXhfY3h4X2NvbXBpbGVfc3RkY3h4Lm00YCwgc2VyaWFsIDI2Lgpwa2df
Y29uZmlnIGJyYW5jaCBpcyBjYWxsZWQgYWdhaW4KYXhfcHRocmVhZDogYnVtcCBzZXJpYWwKCmF4
X3B0aHJlYWQ6IGRvIG5vdCBhZGQgdGhlIENsYW5nIGZsYWcgdHdvIHRpbWVzCldpdGggQ2xhbmcs
IEFYX1BUSFJFQUQgY2FuIGFkZCBhIGZsYWcgdG8gUFRIUkVBRF9DRkxBR1MsIHRvIHN0b3AgdGhl
CiJhcmd1bWVudCB1bnVzZWQiIHdhcm5pbmcuIFdoZW4gdGhlIG1hY3JvIGlzIGNhbGxlZCB0d28g
dGltZXMsIHRoZQpzZWNvbmQgY2FsbCBzdGFydHMgd2l0aCB0aGUgUFRIUkVBRF9DRkxBR1Mgb2Yg
dGhlIGZpcnN0IGNhbGwuIFRoZW4KdGhlIHNlY29uZCBjYWxsIGFkZGVkIHRoZSBmbGFnIGFnYWlu
LiBUaHVzLCBQVEhSRUFEX0NGTEFHUyBoYWQgdGhlCmZsYWcgdHdvIHRpbWVzLiBUaGUgbWFjcm8g
YWxyZWFkeSBwcmV2ZW50cyB0aGlzIHByb2JsZW0gZm9yIHRoZQpvdGhlciB2YWx1ZXMgdGhhdCBp
dCBhZGRzIHR3byB0aW1lcy4KCkFkZCB0aGUgZmxhZyBvbmx5IGlmIFBUSFJFQURfQ0ZMQUdTIGRv
ZXMgbm90IGNvbnRhaW4gaXQuCgpNb2Rlcm4gQ2xhbmcgZG9lcyBub3QgbmVlZCB0aGUgZmxhZy4g
VG8gcmVwcm9kdWNlLCBzZXQgdGhlIGNhY2hlCnZhcmlhYmxlIHRvIGEgZmxhZzoKCiAgICBta2Rp
ciAtcCB0L200ICYmIGNkIHQKICAgIGNwIC9wYXRoL3RvL2F4X3B0aHJlYWQubTQgbTQvCiAgICBj
YXQgPiBjb25maWd1cmUuYWMgPDwnRU9GJwogICAgQUNfSU5JVChbdF0sIFsxXSkKICAgIEFDX0NP
TkZJR19NQUNST19ESVJTKFttNF0pCiAgICBBQ19QUk9HX0NDCiAgICBBWF9QVEhSRUFECiAgICBB
Q19NU0dfTk9USUNFKFsxOiBQVEhSRUFEX0NGTEFHUz0kUFRIUkVBRF9DRkxBR1NdKQogICAgQVhf
UFRIUkVBRAogICAgQUNfTVNHX05PVElDRShbMjogUFRIUkVBRF9DRkxBR1M9JFBUSFJFQURfQ0ZM
QUdTXSkKICAgIEFDX09VVFBVVAogICAgRU9GCiAgICBhdXRvcmVjb25mIC1maQogICAgLi9jb25m
aWd1cmUgQ0M9Y2xhbmcgXAogICAgICBheF9jdl9QVEhSRUFEX0NMQU5HX05PX1dBUk5fRkxBRz0t
UXVudXNlZC1hcmd1bWVudHMgfAogICAgICBncmVwIFBUSFJFQURfQ0ZMQUdTCgpCZWZvcmUgdGhp
cyBjaGFuZ2U6CgogICAgY29uZmlndXJlOiAxOiBQVEhSRUFEX0NGTEFHUz0tUXVudXNlZC1hcmd1
bWVudHMgLXB0aHJlYWQKICAgIGNvbmZpZ3VyZTogMjogUFRIUkVBRF9DRkxBR1M9LVF1bnVzZWQt
YXJndW1lbnRzIC1RdW51c2VkLWFyZ3VtZW50cyAtcHRocmVhZAoKQWZ0ZXIgdGhpcyBjaGFuZ2U6
CgogICAgY29uZmlndXJlOiAxOiBQVEhSRUFEX0NGTEFHUz0tUXVudXNlZC1hcmd1bWVudHMgLXB0
aHJlYWQKICAgIGNvbmZpZ3VyZTogMjogUFRIUkVBRF9DRkxBR1M9LVF1bnVzZWQtYXJndW1lbnRz
IC1wdGhyZWFkCgpheF9wdGhyZWFkOiBkbyBub3QgYWRkIGEgQ2xhbmcgZmxhZyB3aGVuIHB0aHJl
YWRzIGRvIG5vdCB3b3JrCldpdGggQ2xhbmcsIEFYX1BUSFJFQUQgbG9va3MgZm9yIGEgZmxhZyB0
aGF0IHN0b3BzIHRoZSAiYXJndW1lbnQKdW51c2VkIiB3YXJuaW5nIHdoZW4gdGhlIGxpbmtlciBn
ZXRzIC1wdGhyZWFkLiBUaGUgbWFjcm8gYWRkZWQgdGhpcwpmbGFnIHRvIFBUSFJFQURfQ0ZMQUdT
IGFsc28gd2hlbiBubyB0aHJlYWQgZmxhZ3Mgd29ya2VkLiBUaHVzLApQVEhSRUFEX0NGTEFHUyB3
YXMgbm90IGVtcHR5IHdoZW4gdGhlIG1hY3JvIGRpZCBub3QgZmluZCBwdGhyZWFkcy4KQWxzbywg
dGhlIG1hY3JvIGRpZCBhbiB1bm5lY2Vzc2FyeSB0ZXN0IGkKCltDaGFuZ2Vsb2cgdHJ1bmNhdGVk
IGFzIGl0IGV4Y2VlZHMgNTAwMCBjaGFyYWN0ZXJzOwp0aGUgZnVsbCBjaGFuZ2Vsb2cgY2FuIGJl
IGZvdW5kIGluIGFuIGF0dGFjaG1lbnQgdG8gdGhlIEFVSCBlbWFpbF0KLS0tCiAuLi5vbmYtYXJj
aGl2ZV8yMDI2LjExLjExLmJiID0+IGF1dG9jb25mLWFyY2hpdmVfMjAyNi4xMi4yNi5iYn0gfCAy
ICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFt
ZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvYXV0b2NvbmYtYXJjaGl2ZS97YXV0b2NvbmYtYXJjaGl2
ZV8yMDI2LjExLjExLmJiID0+IGF1dG9jb25mLWFyY2hpdmVfMjAyNi4xMi4yNi5iYn0gKDg1JSkK
CmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvYXV0b2NvbmYtYXJjaGl2ZS9hdXRv
Y29uZi1hcmNoaXZlXzIwMjYuMTEuMTEuYmIgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvYXV0b2Nv
bmYtYXJjaGl2ZS9hdXRvY29uZi1hcmNoaXZlXzIwMjYuMTIuMjYuYmIKc2ltaWxhcml0eSBpbmRl
eCA4NSUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL2F1dG9jb25mLWFyY2hpdmUv
YXV0b2NvbmYtYXJjaGl2ZV8yMDI2LjExLjExLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2
dG9vbHMvYXV0b2NvbmYtYXJjaGl2ZS9hdXRvY29uZi1hcmNoaXZlXzIwMjYuMTIuMjYuYmIKaW5k
ZXggYWJlY2ZmYmEwYy4uY2Q0YThiNjQ0NiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRv
b2xzL2F1dG9jb25mLWFyY2hpdmUvYXV0b2NvbmYtYXJjaGl2ZV8yMDI2LjExLjExLmJiCisrKyBi
L21ldGEvcmVjaXBlcy1kZXZ0b29scy9hdXRvY29uZi1hcmNoaXZlL2F1dG9jb25mLWFyY2hpdmVf
MjAyNi4xMi4yNi5iYgpAQCAtNiw3ICs2LDcgQEAgTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8v
Q09QWUlORzttZDU9MTFjYzJkM2VlNTc0ZjlkNmI3ZWU3OTdiZGNlNGQ0MjMgXAogICAgIGZpbGU6
Ly9DT1BZSU5HLkVYQ0VQVElPTjttZDU9ZmRlZjE2OGViZmYzYmMyZjEzNjY0YzM2NWE1ZmI1MTUi
CiAKIFNSQ19VUkkgPSAiJHtHTlVfTUlSUk9SfS8ke0JQTn0vJHtCUE59LSR7UFZ9LnRhci54eiIK
LVNSQ19VUklbc2hhMjU2c3VtXSA9ICIyYzE4ZjE1ZTJiM2JiNzllMDk2MjJiMjczOTFkZjA3ZDg2
MDhjZTlmMDdmYmZjN2MxMTQzZmE2ODM4OTFhYjI2IgorU1JDX1VSSVtzaGEyNTZzdW1dID0gIjgy
MTk1Yzg5N2JkZTQxMTQwMGQxNWFkZGJmN2M2ZGY4YzM5MjM3ZTNhZTMyNGIzMzZmMWJlYWYzYjQ3
MzQ5YTkiCiAKIGluaGVyaXQgYXV0b3Rvb2xzIGFsbGFyY2ggdGV4aW5mbwogCi0tIAoyLjQ3LjEK
Cg==

--===============2775921703595818080==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/all-poky-linux/autoconf-archive/autoconf-archive-doc: FILELIST: removed "/usr/share/info/autoconf-archive.info-4 /usr/share/info/autoconf-archive.info-1 /usr/share/info/autoconf-archive.info-3 /usr/share/info/autoconf-archive.info-2"
packages/all-poky-linux/autoconf-archive/autoconf-archive-doc: PKGSIZE changed from 1187640 to 47444 (-96%)
packages/all-poky-linux/autoconf-archive/autoconf-archive: FILELIST: added "/usr/share/aclocal/ax_c_compile_stdc.m4"
Changes to packages/all-poky-linux/autoconf-archive (sysroot):
  /usr/share/aclocal/ax_c_compile_stdc.m4 was added

--===============2775921703595818080==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="autoconf-archive-changelog.txt"

ax_boost_system.m4: Fix for new versions of boost.
Since Boost 1.69 System is header-only library.
Until Boost 1.89 a stub shared object were supplied.

ax_ac_print_to_file.m4: define the file escapes in every call
AX_AC_PRINT_TO_FILE called AC_REQUIRE([AX_FILE_ESCAPES]) inside the
argument of m4_esyscmd. AC_REQUIRE expands a macro only once, but each
m4_esyscmd runs a new shell. Thus, only the first call of the macro
could use AX_DOLLAR, AX_DQ and the other escapes. In later calls, and
after a call of AX_AC_APPEND_TO_FILE, they were empty, and the file
got "x q" instead of "$x "q"".

Expand AX_FILE_ESCAPES directly in the command, as
AX_AC_APPEND_TO_FILE does.

ax_ac_{append,print}_to_file.m4: fix the description
The description of AX_AC_APPEND_TO_FILE was missing the words "file
when", so the first sentence did not make sense. Also add a missing
comma to the second sentence of both macros.

ax_lib_postgresql.m4: update the documentation
Describe the current behavior: pkg-config is tried first and pg_config
second, an explicit --with-postgresql=PATH skips pkg-config, and the
POSTGRESQL_* variables override the detected flags. Fix the claim that
the macro takes only one argument, name AC_DEFINE(HAVE_POSTGRESQL)
correctly, and say that the default ACTION-IF-NOT-FOUND stops with an
error unless --without-postgresql was given.

Add a BUGS section for three remaining problems: PG_CONFIG does not
skip pkg-config the way --with-postgresql=PATH does, the override
variables have no effect when neither pkg-config nor pg_config is
found, and pkg-config is searched for even with --without-postgresql.

Merge pull request #352 from okbob/master
cleaning ax_lib_postgresql

ax_lib_hdf5.m4: recommend pkg-config for HDF5 2.0 and later
HDF5 2.0 and later can only be built with CMake, and CMake builds
install pkg-config files. Document that PKG_CHECK_MODULES is the
preferred way to find HDF5 when these files are available, as
promised in #343.

Merge pull request #347 from ngie-eign/add-stdc-check-macros
Add a simple stub for checking -std=<foo> with C compilers

Merge pull request #356 from MisterDA/ax_pthread-fixes
`ax_pthread`: fix four bugs

Merge pull request #355 from MisterDA/ax_check_xxx_flags-fixes
`ax_check_{compile,preproc,link}_flag`: fix four bugs

Merge pull request #353 from MisterDA/ax_cxx_compile_stdcxx-fixes
`ax_cxx_compile_stdcxx:` fix three bugs, follow Autoconf on `-std`

Add a simple stub for checking -std=<foo> with C compilers
Adding the ability for consumers to specify required C standard versions
as C standards expand is helpful, much like `ax_cxx_compile_stdcxx.m4`
provides for C++.

The general interface is the same as the C++ macros: the only real
difference (currently) is in terms of variable naming.

Admittedly, C standard support is a bit tricky to determine: checking if
a `-std` flag supports a particular value only tells part of the story
as to whether or not a C standard is technically supported by the
compiler. Some basic conformance tests were added for C99, C11, and C23.

More effort will need to go into adding conformance tests to confirm
language extensions and/or features are or aren't present in a C
compiler.

This is based off of `ax_cxx_compile_stdcxx.m4`, serial 26.
pkg_config branch is called again
ax_pthread: bump serial

ax_pthread: do not add the Clang flag two times
With Clang, AX_PTHREAD can add a flag to PTHREAD_CFLAGS, to stop the
"argument unused" warning. When the macro is called two times, the
second call starts with the PTHREAD_CFLAGS of the first call. Then
the second call added the flag again. Thus, PTHREAD_CFLAGS had the
flag two times. The macro already prevents this problem for the
other values that it adds two times.

Add the flag only if PTHREAD_CFLAGS does not contain it.

Modern Clang does not need the flag. To reproduce, set the cache
variable to a flag:

    mkdir -p t/m4 && cd t
    cp /path/to/ax_pthread.m4 m4/
    cat > configure.ac <<'EOF'
    AC_INIT([t], [1])
    AC_CONFIG_MACRO_DIRS([m4])
    AC_PROG_CC
    AX_PTHREAD
    AC_MSG_NOTICE([1: PTHREAD_CFLAGS=$PTHREAD_CFLAGS])
    AX_PTHREAD
    AC_MSG_NOTICE([2: PTHREAD_CFLAGS=$PTHREAD_CFLAGS])
    AC_OUTPUT
    EOF
    autoreconf -fi
    ./configure CC=clang \
      ax_cv_PTHREAD_CLANG_NO_WARN_FLAG=-Qunused-arguments |
      grep PTHREAD_CFLAGS

Before this change:

    configure: 1: PTHREAD_CFLAGS=-Qunused-arguments -pthread
    configure: 2: PTHREAD_CFLAGS=-Qunused-arguments -Qunused-arguments -pthread

After this change:

    configure: 1: PTHREAD_CFLAGS=-Qunused-arguments -pthread
    configure: 2: PTHREAD_CFLAGS=-Qunused-arguments -pthread

ax_pthread: do not add a Clang flag when pthreads do not work
With Clang, AX_PTHREAD looks for a flag that stops the "argument
unused" warning when the linker gets -pthread. The macro added this
flag to PTHREAD_CFLAGS also when no thread flags worked. Thus,
PTHREAD_CFLAGS was not empty when the macro did not find pthreads.
Also, the macro did an unnecessary test in this case.

Do the Clang test, and add the flag, only if pthreads work.

Modern Clang does not need the flag. To reproduce, set the cache
variable to a flag, and make all the thread flags fail. The test
defines pthread_join to a function that does not exist:

    mkdir -p t/m4 && cd t
    cp /path/to/ax_pthread.m4 m4/
    cat > configure.ac <<'EOF'
    AC_INIT([t], [1])
    AC_CONFIG_MACRO_DIRS([m4])
    AC_PROG_CC
    AX_PTHREAD([AC_MSG_NOTICE([found])], [AC_MSG_NOTICE([not found])])
    AC_MSG_NOTICE([PTHREAD_CFLAGS=$PTHREAD_CFLAGS])
    AC_OUTPUT
    EOF
    autoreconf -fi
    ./configure CC=clang CPPFLAGS=-Dpthread_join=no_such_function \
      ax_cv_PTHREAD_CLANG_NO_WARN_FLAG=-Qunused-arguments |
      grep -e found -e PTHREAD_CFLAGS

Before this change:

    configure: not found
    configure: PTHREAD_CFLAGS=-Qunused-arguments

After this change:

    configure: not found
    configure: PTHREAD_CFLAGS=

ax_pthread: show a message before the pthread-config test
For each item in the list of thread flags, AX_PTHREAD shows a
"checking ..." message, then the result of the test. For the
pthread-config item, the macro did not show a "checking ..."
message. Thus, the result of the test was on a line of its own,
after the result of the search for the pthread-config program.

Add a "checking ..." message for the pthread-config item.

To reproduce, make a fake pthread-config program, and make all the
other items fail. The test defines pthread_join to a function that
does not exist. The flags from the fake pthread-config undo this
definition. With clang, set ax_cv_PTHREAD_CLANG=no, because the macro
does not try pthread-config with clang:

    mkdir -p t/m4 t/bin && cd t
    cp /path/to/ax_pthread.m4 m4/
    cat > bin/pthread-config <<'EOF'
    #!/bin/sh
    case $1 in
      --cflags) echo -D_REENTRANT -Dno_such_function=pthread_join;;
    esac
    EOF
    chmod +x bin/pthread-config
    cat > configure.ac <<'EOF'
    AC_INIT([t], [1])
    AC_CONFIG_MACRO_DIRS([m4])
    AC_PROG_CC
    AX_PTHREAD
    AC_OUTPUT
    EOF
    autoreconf -fi
    PATH=$PWD/bin:$PATH ./configure \
      CPPFLAGS=-Dpthread_join=no_such_function \
      ax_cv_PTHREAD_CLANG=no | grep -A1 pthread-config

Before this change:

    checking for pthread-config... yes
    yes

After this change:

    checking for pthread-config... yes
    checking whether pthreads work with pthread-config... yes

ax_pthread: restore CXX after the test of user flags
When the user sets PTHREAD_CFLAGS or PTHREAD_LIBS, AX_PTHREAD tests
these flags. If PTHREAD_CXX is set, the macro sets CXX to
PTHREAD_CXX for the test. But the macro did not save and restore
CXX. Thus, after the macro, CXX had the value of PTHREAD_CXX. This
occurred also when the test failed.

Save CXX before the test, and restore it after the test, as the
macro does for CC, CFLAGS and LIBS. This change also removes the
BUGS entry about this problem.

To reproduce:

    mkdir -p t/m4 && cd t
    cp /path/to/ax_pthread.m4 m4/
    cat > configure.ac <<'EOF'
    AC_INIT([t], [1])
    AC_CONFIG_MACRO_DIRS([m4])
    AC_PROG_CC
    AC_PROG_CXX
    AX_PTHREAD
    AC_MSG_NOTICE([CXX=$CXX])
    AC_OUTPUT
    EOF
    autoreconf -fi
    ./configure CXX=c++ PTHREAD_LIBS=-lpthread PTHREAD_CXX=bogus++ |
      grep CXX=

Before this change:
    configure: CXX=bogus++
After this change:
    configure: CXX=c++
ax_check_{compile,preproc,link}_flag: bump serials

ax_check_link_flag: use a cache variable for each language
The name of the cache variable did not contain the language. But the
link check uses the compiler of the current language, and compilers
of different languages accept different flags. Thus, a check in C++
used the result of the same check in C. AX_CHECK_COMPILE_FLAG and
AX_CHECK_PREPROC_FLAG already put the language in the name.

Put the language in the name, as in the other two macros: for
example ax_cv_check_cxxldflags_* for C++. For C, keep the old name
ax_cv_check_ldflags_*, thus the values that users give for the old
name still work. Also show the language in the message.

To reproduce:

    mkdir -p t/m4 && cd t
    cp /path/to/ax_check_link_flag.m4 m4/
    cat > configure.ac <<'END'
    AC_INIT([t], [1])
    AC_CONFIG_MACRO_DIRS([m4])
    AC_PROG_CC
    AC_PROG_CXX
    AX_CHECK_LINK_FLAG([-stdlib=libc++])
    AC_LANG_PUSH([C++])
    AX_CHECK_LINK_FLAG([-stdlib=libc++])
    AC_LANG_POP
    AC_OUTPUT
    END
    autoreconf -fi
    ./configure CC=clang CXX=clang++ | grep accepts

The flag is only for C++. clang gives "argument unused during
compilation: '-stdlib=libc++'" in C. Before this change, the C++
check uses the result of the C check:

    checking whether the linker accepts -stdlib=libc++... no
    checking whether the linker accepts -stdlib=libc++... (cached) no

After this change:

    checking whether the C linker accepts -stdlib=libc++... no
    checking whether the C++ linker accepts -stdlib=libc++... yes

ax_check_{compile,preproc,link}_flag: different cache names for / and :
AS_VAR_PUSHDEF changes all special characters in the name of the
cache variable to "_". Thus, "-std=c11", "-std:c11" and "/std:c11"
used the same cache variable, for example
ax_cv_check_cflags___std_c11. The second check used the result of the
first check, and the result can be wrong. MSVC and clang-cl accept
"/std:c11" and "-std:c11", but clang-cl does not accept "-std=c11".
A portable configure.ac can try the GNU flag first and the MSVC flag
after it. Also, "-DFOO=1" and "/DFOO=1" used the same cache variable.

Change "/" to "_2f_" and ":" to "_3a_" before AS_VAR_PUSHDEF. Make
the same change in the three macros. The names of the other cache
variables do not change.

To reproduce:

    mkdir -p t/m4 && cd t
    cp /path/to/ax_check_{compile,preproc,link}_flag.m4 m4/
    cat > configure.ac <<'END'
    AC_INIT([t], [1])
    AC_CONFIG_MACRO_DIRS([m4])
    AC_PROG_CC
    AC_PROG_CPP
    AX_CHECK_COMPILE_FLAG([-std=c11])
    AX_CHECK_COMPILE_FLAG([/std:c11])
    AX_CHECK_PREPROC_FLAG([-DFOO=1])
    AX_CHECK_PREPROC_FLAG([/DFOO=1])
    AX_CHECK_LINK_FLAG([-std=c11])
    AX_CHECK_LINK_FLAG([/std:c11])
    AC_OUTPUT
    END
    autoreconf -fi
    ./configure CC=gcc | grep accepts

Before this change, gcc accepts the MSVC flags:

    checking whether the C compiler accepts -std=c11... yes
    checking whether the C compiler accepts /std:c11... (cached) yes
    checking whether the C preprocessor accepts -DFOO=1... yes
    checking whether the C preprocessor accepts /DFOO=1... (cached) yes
    checking whether the linker accepts -std=c11... yes
    checking whether the linker accepts /std:c11... (cached) yes

After this change:

    checking whether the C compiler accepts -std=c11... yes
    checking whether the C compiler accepts /std:c11... no
    checking whether the C preprocessor accepts -DFOO=1... yes
    checking whether the C preprocessor accepts /DFOO=1... no
    checking whether the linker accepts -std=c11... yes
    checking whether the linker accepts /std:c11... no

With clang-cl (see the LDFLAGS and LIBS values in the commit
"ax_check_{compile,preproc,link}_flag: reject unknown flags with
MSVC"), before this change:

    checking whether the C compiler accepts -std=c11... no
    checking whether the C compiler accepts /std:c11... (cached) no

After this change:

    checking whether the C compiler accepts -std=c11... no
    checking whether the C compiler accepts /std:c11... yes

ax_check_{compile,preproc,link}_flag: reject unknown flags with MSVC
The macros looked at the diagnostics only for GNU compilers. MSVC and
clang-cl are not GNU compilers, and they ignore an unknown flag with
only a warning. Thus, the checks accepted all unknown flags with
these compilers. For example, clang-cl gives:

    clang-cl: warning: unknown argument ignored in clang-cl:
      '-std=c11' [-Wunknown-argument]

MSVC gives:
    cl : Command line warning D9002 : ignoring unknown option '/foo'

Look at the diagnostics for all compilers. These diagnostics also
name the flag in quotes.

To reproduce, use clang-cl and lld-link. The LIBS value lets the
link work without the Windows SDK. On Windows, do not set LDFLAGS
and LIBS.

    mkdir -p t/m4 && cd t
    cp /path/to/ax_check_{compile,preproc,link}_flag.m4 m4/
    cat > configure.ac <<'END'
    AC_INIT([t], [1])
    AC_CONFIG_MACRO_DIRS([m4])
    AC_PROG_CC
    AC_PROG_CPP
    AX_CHECK_COMPILE_FLAG([-Wbogus-flag])
    AX_CHECK_COMPILE_FLAG([-fbogus-flag])
    AX_CHECK_COMPILE_FLAG([-std=c11])
    AX_CHECK_COMPILE_FLAG([/W4])
    AX_CHECK_PREPROC_FLAG([-std=c11])
    AX_CHECK_PREPROC_FLAG([/DFOO=1])
    AX_CHECK_LINK_FLAG([-fbogus-flag])
    AX_CHECK_LINK_FLAG([-Wl,--as-needed])
    AC_OUTPUT
    END
    autoreconf -fi
    PATH=/path/to/llvm/bin:/path/to/lld/bin:$PATH
    ./configure --host=x86_64-pc-windows-msvc CC=clang-cl \
      LDFLAGS=-fuse-ld=lld \
      LIBS='-link -nodefaultlib -entry:main -subsystem:console' |
      grep accepts

Before this change:

    checking whether the C compiler accepts -Wbogus-flag... yes
    checking whether the C compiler accepts -fbogus-flag... yes
    checking whether the C compiler accepts -std=c11... yes
    checking whether the C compiler accepts /W4... yes
    checking whether the C preprocessor accepts -std=c11... yes
    checking whether the C preprocessor accepts /DFOO=1... yes
    checking whether the linker accepts -fbogus-flag... yes
    checking whether the linker accepts -Wl,--as-needed... yes

After this change:

    checking whether the C compiler accepts -Wbogus-flag... no
    checking whether the C compiler accepts -fbogus-flag... no
    checking whether the C compiler accepts -std=c11... no
    checking whether the C compiler accepts /W4... yes
    checking whether the C preprocessor accepts -std=c11... no
    checking whether the C preprocessor accepts /DFOO=1... yes
    checking whether the linker accepts -fbogus-flag... no
    checking whether the linker accepts -Wl,--as-needed... no

ax_check_{compile,preproc,link}_flag: look at diagnostics, not -Werror
With a GNU compiler, AX_CHECK_COMPILE_FLAG added -Werror to the
check. Thus, all warnings were errors. A good flag failed the check
when the flag caused a warning about the test program. For example,
-Wunused-macros causes a warning about the macros in confdefs.h, and
-Weverything causes many warnings with clang.

AX_CHECK_PREPROC_FLAG and AX_CHECK_LINK_FLAG did not use -Werror.
Thus, they accepted flags that the compiler did not know, if the
compiler gave only a warning. For example, clang accepted
-Wbogus-flag.

Do not use -Werror. Use the result of the compiler, and look at the
diagnostics. If a diagnostic names the flag as 'FLAG' or "FLAG: ",
the check fails. GCC and clang use these forms when they do not know
a flag, or when a flag is not valid for the language. For example:

    warning: unknown warning option '-Wfoo' [-Wunknown-warning-option]
    warning: command-line option '-Wmissing-prototypes' is valid for
      C/ObjC but not for C++
    warning: -Wl,--as-needed: 'linker' input unused

Configure sets LC_ALL=C, thus the compilers use ASCII quotes. Make
the same change in the three macros, to keep them in sync.

This change also removes the add_gnu_werror shell variable, and the
BUGS entry about its name.

To reproduce:

    mkdir -p t/m4 && cd t
    cp /path/to/ax_check_{compile,preproc,link}_flag.m4 m4/
    cat > configure.ac <<'END'
    AC_INIT([t], [1])
    AC_CONFIG_MACRO_DIRS([m4])
    AC_PROG_CC
    AC_PROG_CXX
    AX_CHECK_COMPILE_FLAG([-Wunused-macros])
    AX_CHECK_COMPILE_FLAG([-Weverything])
    AX_CHECK_COMPILE_FLAG([-Wbogus-flag])
    AX_CHECK_PREPROC_FLAG([-Wbogus-flag])
    AX_CHECK_LINK_FLAG([-Wbogus-flag])
    AC_LANG_PUSH([C++])
    AX_CHECK_PREPROC_FLAG([-Wmissing-prototypes])
    AC_LANG_POP
    AC_OUTPUT
    END
    autoreconf -fi
    ./configure CC=clang CXX=clang++ | grep accepts
    ./configure CC=gcc CXX=g++ | grep accepts

Before this change, clang rejects two good flags, and accepts an
unknown flag:

    checking whether the C compiler accepts -Wunused-macros... no
    checking whether the C compiler accepts -Weverything... no
    checking whether the C compiler accepts -Wbogus-flag... no
    checking whether the C preprocessor accepts -Wbogus-flag... yes
    checking whether the linker accepts -Wbogus-flag... yes

After this change:

    checking whether the C compiler accepts -Wunused-macros... yes
    checking whether the C compiler accepts -Weverything... yes
    checking whether the C compiler accepts -Wbogus-flag... no
    checking whether the C preprocessor accepts -Wbogus-flag... no
    checking whether the linker accepts -Wbogus-flag... no

With GCC 16, before this change:

    checking whether the C compiler accepts -Wunused-macros... no
    checking whether the C++ preprocessor accepts
      -Wmissing-prototypes... yes

After this change:

    checking whether the C compiler accepts -Wunused-macros... yes
    checking whether the C++ preprocessor accepts
      -Wmissing-prototypes... no

ax_cxx_compile_stdcxx: do not override a -std option from the user
Autoconf commit f8111206 ("Don't override -std= in CC or CFLAGS",
sr#111400), which is not yet in a release, changed AC_PROG_CC: if the
user gives a -std option in CC or CFLAGS, then AC_PROG_CC does not add
a different -std option. It only checks the mode that the user
selected. AC_PROG_CC in Autoconf 2.73 still adds its own option.
AC_PROG_CXX in Autoconf 2.73 does not select a C++ version, so
AX_CXX_COMPILE_STDCXX is the equivalent for C++. Make it follow the
same rule.

Before this change, the macro had two problems:

  - If CXX has a -std option, then the macro adds a second -std option
    after it. This silently overrides the choice of the user.

  - If CXXFLAGS has a -std option, then the option in CXXFLAGS comes
    last on the command line, and it has priority during configure.
    But the macro can still add a switch to CXX. Then CXX and CXXFLAGS
    have different -std options. If the user later changes CXXFLAGS
    (for example "make CXXFLAGS=-O2"), the compiler uses the switch
    from CXX, which is not the mode that configure tested.

Now, if the user gives -std=, -std: or /std: in CXX or CXXFLAGS, the
macro only does the "by default" check. If the check fails and the
macro is mandatory, configure stops with an error.

The macro examines ac_env_CXX_value, which is the value of CXX when
configure started, and not the current CXX. The current CXX can have
a -std option from an earlier call of this macro (for example,
AX_CXX_COMPILE_STDCXX([11]) and then AX_CXX_COMPILE_STDCXX([14])), or
from AC_PROG_CXX in Autoconf 2.70 to 2.72. These calls must continue
to add switches. ac_env_CXX_value only holds CXX from the environment
or the command line, so a -std option in a CXX set by config.site is
not recognized.

Reproducers:

  $ cat configure.ac
  AC_INIT([t], [1])
  AC_PROG_CXX
  AX_CXX_COMPILE_STDCXX([17])
  AC_MSG_NOTICE([CXX=$CXX])
  AC_OUTPUT
  $ aclocal -I m4 && autoconf
  $ ./configure CXX='g++-16 -std=gnu++11' | grep -E 'C\+\+17|CXX='
  checking whether g++-16 -std=gnu++11 supports C++17 features by default... no
  checking whether g++-16 -std=gnu++11 supports C++17 features with
  -std=gnu++17... yes
  configure: CXX=g++-16 -std=gnu++11 -std=gnu++17

After this change:

  checking whether g++-16 -std=gnu++11 supports C++17 features by default... no
  configure: error: *** A compiler with support for C++17 language features is
  required.

With AX_CXX_COMPILE_STDCXX([11], [noext]) in configure.ac:

  $ ./configure CXX=g++-16 CXXFLAGS=-std=gnu++17 | grep -E 'C\+\+11|CXX='
  checking whether g++-16 supports C++11 features with -std=c++11... yes
  configure: CXX=g++-16 -std=c++11

After this change:

  checking whether g++-16 supports C++11 features by default... yes
  configure: CXX=g++-16

ax_cxx_compile_stdcxx: do not use a volatile parameter in the C++11 test
The C++11 test body has a function with a "volatile int" parameter.
C++20 deprecates volatile-qualified parameters. GCC and Clang warn
about it in C++20 and later modes, also without -Wall. Thus, with
-Werror, every check fails in C++20 and later modes:

  - The C++20 and C++23 checks fail.
  - The C++11, C++14 and C++17 checks fail for the default mode of a
    compiler that uses C++20 or later by default, e.g. GCC 16. The
    macro then adds -std=gnu++11 (or similar) to CXX. This changes
    the language version of the compiler to an older version.

Use a "volatile int &" parameter. This tests the same thing: decltype
keeps the volatile qualifier, and auto removes it.

Reproducer:

  $ cat configure.ac
  AC_INIT([t], [1])
  AC_PROG_CXX
  AX_CXX_COMPILE_STDCXX([11])
  AC_MSG_NOTICE([CXX=$CXX])
  AC_OUTPUT
  $ aclocal -I m4 && autoconf
  $ ./configure CXX=g++-16 CXXFLAGS=-Werror | grep -E 'C\+\+11|CXX='
  checking whether g++-16 supports C++11 features by default... no
  checking whether g++-16 supports C++11 features with -std=gnu++11... yes
  configure: CXX=g++-16 -std=gnu++11

After this change:

  checking whether g++-16 supports C++11 features by default... yes
  configure: CXX=g++-16

ax_cxx_compile_stdcxx: remove backticks from the C++17 test body
The C++17 test body has a comment with backticks around -Wunused.
Autoconf writes the test body to conftest.cpp with an unquoted
here-document. Thus the shell does command substitution on the
backticks. It runs "-Wunused" as a command, and it prints an error.
The C++20 and C++23 test bodies include the C++17 test body, so they
have the same problem.

Remove the backticks.
Reproducer:

  $ cat configure.ac
  AC_INIT([t], [1])
  AC_PROG_CXX
  AX_CXX_COMPILE_STDCXX([17])
  AC_OUTPUT
  $ aclocal -I m4 && autoconf && ./configure CXX=clang++ >/dev/null
  ./configure: line 4827: -Wunused: command not found

Merge pull request #354 from MisterDA/ax_prog_cc_for_build-fixes
ax_prog_cc_for_build fixes

fix #serial

skip pkg_config when option --with-postgresql=path_to_pg_config is used,
cleaning and white space unification

ax_prog_cc_for_build: bump serial

ax_prog_cc_for_build: save the build results in the cache
Before the build tests, the macro loads ac_cv_build_exeext,
ac_cv_build_objext and ac_cv_build_c_compiler_gnu, if they are set.
But the macro did not set these variables after the tests. Thus,
config.cache did not keep them, and configure -C did the tests for
the build compiler again on each run. Only a user could set these
variables.

Set these variables from the results of the build tests.
To reproduce:

    mkdir -p t/m4 && cd t
    cp /path/to/ax_prog_cc_for_build.m4 m4/
    cat > configure.ac <<'END'
    AC_INIT([t], [1])
    AC_CONFIG_MACRO_DIRS([m4])
    AC_PROG_CC
    AX_PROG_CC_FOR_BUILD
    AC_OUTPUT
    END
    autoreconf -fi
    ./configure -C
    ./configure -C | sed -n '/build system type/,$p'
    grep ac_cv_build_ config.cache

Before this change, the second run does the tests again, and
config.cache does not contain the variables:

    checking for suffix of object files... o
    checking whether the compiler supports GNU C... yes

After this change, the second run uses the cache:

    checking for suffix of object files... (cached) o
    checking whether the compiler supports GNU C... (cached) yes

ax_prog_cc_for_build: do not rename ac_exeext and ac_objext
The macro renamed ac_exeext to ac_build_exeext and ac_objext to
ac_build_objext. But Autoconf writes the shell functions for compile
and link tests (such as ac_fn_c_try_compile) only one time. It writes
them when the first host test uses them, before the macro renames the
variables. Thus, these functions used the host extensions in the tests
for the build compiler.

When the host compiler and the build compiler use different object
file extensions, all compile tests for the build compiler failed. The
tests for GNU C, for -g and for the C standard gave incorrect results.
The link tests have the same problem with executable extensions.

Do not rename ac_exeext and ac_objext. AC_PROG_CC sets them for the
build compiler. Restore the host values after the build tests, like
the macro does for EXEEXT and OBJEXT.

To reproduce, use a host compiler that writes ".obj" object files:

    mkdir -p t/m4 t/bin && cd t
    cp /path/to/ax_prog_cc_for_build.m4 m4/
    cat > configure.ac <<'END'
    AC_INIT([t], [1])
    AC_CONFIG_MACRO_DIRS([m4])
    AC_PROG_CC
    AX_PROG_CC_FOR_BUILD
    AC_OUTPUT
    END
    cat > bin/hostcc <<'END'
    #!/bin/sh
    cc "$@" || exit
    case " $* " in *" -o "*) ;; *" -c "*) mv conftest.o conftest.obj ;; esac
    END
    chmod +x bin/hostcc
    autoreconf -fi
    PATH=$PWD/bin:$PATH ./configure CC=hostcc

Before this change, the tests for the build compiler fail:

    checking whether the compiler supports GNU C... no
    checking whether gcc accepts -g... no
    checking for gcc option to enable C23 features... unsupported

After this change, the tests pass:

    checking whether the compiler supports GNU C... yes
    checking whether gcc accepts -g... yes
    checking for gcc option to enable C23 features... -std=gnu23

ax_prog_cc_for_build: find the file extensions before the other tests
AC_PROG_CC calls _AC_COMPILER_EXEEXT and _AC_COMPILER_OBJEXT with
m4_expand_once. The first AC_PROG_CC call, for the host compiler,
expands them. Thus, the second call, for the build compiler, does not
expand them. The macro called them after AC_PROG_CC to find the
extensions for the build compiler.

Thus, the tests in AC_PROG_CC ran before the macro found the
extensions. During these tests, $ac_build_objext and $ac_build_exeext
were empty. For example, the Automake test for "-c -o" used the
output file "conftest2." and not "conftest2.o". Also, configure did
not make sure that the build compiler works before it used it.

Remove the m4_expand_once marks for the two macros before AC_PROG_CC.
Then AC_PROG_CC expands them again, at the usual position. Remove the
calls after AC_PROG_CC. AC_PROG_CC adds the marks again, so later
calls of AC_PROG_CC and AC_PROG_CXX do not change.

To reproduce:

    mkdir -p t/m4 && cd t
    cp /path/to/ax_prog_cc_for_build.m4 m4/
    cat > configure.ac <<'END'
    AC_INIT([t], [1])
    AC_CONFIG_MACRO_DIRS([m4])
    AC_PROG_CC
    AX_PROG_CC_FOR_BUILD
    AC_OUTPUT
    END
    autoreconf -fi
    ./configure | sed -n '/build system type/,$p'

Before this change, the tests for the build compiler start with:

    checking for gcc... gcc
    checking whether the compiler supports GNU C... yes
    checking whether gcc accepts -g... yes
    checking for gcc option to enable C23 features... -std=gnu23
    checking whether the C compiler works... yes
    ...
    checking for suffix of object files... o

After this change, they start with:

    checking for gcc... gcc
    checking whether the C compiler works... yes
    ...
    checking for suffix of object files... o
    checking whether the compiler supports GNU C... yes
    checking whether gcc accepts -g... yes

With Automake, config.log also shows "-o conftest2." before this
change, and "-o conftest2.o" after this change.

ax_prog_cc_for_build: keep the Automake depmode of the host compiler
When Automake is used, AC_PROG_CC also sets CCDEPMODE and the
am__fastdepCC conditional. The macro calls AC_PROG_CC again for the
build compiler. The macro renames the cache variable for the
dependency style, but it does not rename CCDEPMODE or am__fastdepCC.
Thus, the second call replaced the host values with the build values.

The Makefile uses these values to compile the host sources. When the
two compilers have different dependency styles, the dependency
tracking for the host sources is incorrect.

Save CCDEPMODE, am__fastdepCC_TRUE and am__fastdepCC_FALSE before the
second AC_PROG_CC call, and restore them after it.

To reproduce, set a different dependency style for each compiler:

    mkdir -p t/m4 && cd t
    cp /path/to/ax_prog_cc_for_build.m4 m4/
    cat > configure.ac <<'END'
    AC_INIT([t], [1])
    AC_CONFIG_MACRO_DIRS([m4])
    AM_INIT_AUTOMAKE([foreign])
    AC_PROG_CC
    AX_PROG_CC_FOR_BUILD
    AC_CONFIG_FILES([Makefile])
    AC_OUTPUT
    END
    echo 'bin_PROGRAMS = p' > Makefile.am
    echo 'int main(void) { return 0; }' > p.c
    autoreconf -fi
    ./configure am_cv_CC_dependencies_compiler_type=gcc3 \
                am_cv_build_CC_dependencies_compiler_type=none
    grep '^CCDEPMODE' Makefile

Before this change, the Makefile uses the style of the build compiler:
    CCDEPMODE = depmode=none
After this change, the Makefile uses the style of the host compiler:
    CCDEPMODE = depmode=gcc3

ax_prog_cc_for_build: use LIBS_FOR_BUILD, not LIBS
The macro renames CFLAGS, CPPFLAGS and LDFLAGS for the build compiler.
It did not rename LIBS. Thus, the link tests for the build compiler
used the libraries for the host.

When you cross-compile, LIBS often contains libraries for the host
system only. The build compiler cannot link with them, and configure
stops with "C compiler cannot create executables".

Rename LIBS to LIBS_FOR_BUILD, and substitute LIBS_FOR_BUILD in the
Makefile. Document the *_FOR_BUILD flag variables.

To reproduce, use a host compiler that accepts -lhostonly. The build
compiler does not accept it:

    mkdir -p t/m4 t/bin && cd t
    cp /path/to/ax_prog_cc_for_build.m4 m4/
    cat > configure.ac <<'END'
    AC_INIT([t], [1])
    AC_CONFIG_MACRO_DIRS([m4])
    AC_PROG_CC
    AX_PROG_CC_FOR_BUILD
    AC_OUTPUT
    END
    cat > bin/hostcc <<'END'
    #!/bin/sh
    for a; do shift; [ "$a" = -lhostonly ] || set -- "$@" "$a"; done
    exec cc "$@"
    END
    chmod +x bin/hostcc
    autoreconf -fi
    PATH=$PWD/bin:$PATH ./configure CC=hostcc LIBS=-lhostonly

Before this change, the check for the build compiler fails:

    checking whether the C compiler works... no
    configure: error: C compiler cannot create executables

After this change, the check passes.

ax_prog_cc_for_build: use the build alias as the tool prefix
The macro set the tool prefix from $build. After AC_CANONICAL_BUILD,
$build is always set. Thus, the $build_alias branch never ran.

$build is the canonical triplet. It can be different from the name
that the user gave with --build. For example, config.sub changes
x86_64-linux-gnu to x86_64-pc-linux-gnu. Thus, the macro did not find
a compiler with the name x86_64-linux-gnu-gcc.

Also, the macro added a prefix when the user did not give --build.

Autoconf sets ac_tool_prefix from $host_alias, and only when the user
gives --host. Do the same thing for the build: use $build_alias, and
only when it is set.

To reproduce:

    mkdir -p t/m4 t/bin && cd t
    cp /path/to/ax_prog_cc_for_build.m4 m4/
    cat > configure.ac <<'END'
    AC_INIT([t], [1])
    AC_CONFIG_MACRO_DIRS([m4])
    AC_PROG_CC
    AX_PROG_CC_FOR_BUILD
    AC_OUTPUT
    END
    printf '#!/bin/sh\nexec cc "$@"\n' > bin/x86_64-linux-gnu-gcc
    chmod +x bin/x86_64-linux-gnu-gcc
    autoreconf -fi
    PATH=$PWD/bin:$PATH ./configure --build=x86_64-linux-gnu

Before this change, the output is:

    checking for x86_64-pc-linux-gnu-gcc... no
    checking for gcc... gcc

After this change, the output is:
    checking for x86_64-linux-gnu-gcc... x86_64-linux-gnu-gcc

ax_boost_process.m4: tidy up after the cache variable change
Use the AC_DEFUN layout of the other macros in this file for
_AX_BOOST_PROCESS_LINK_TEST_V2, and drop the redundant brackets
around the final v2 link check. No functional change.

Merge pull request #351 from netfab/cache_improvements
ax_boost_process: use a unique cache variable for each tested library

ax_lib_hdf5.m4: document more known bugs
Add BUGS entries for with_hdf5_fortran not being set with
--with-hdf5=no, for HDF5_CFLAGS never being assigned, and for the
non-portable ${arg#-L} expansion in the Fortran flag handling.

Also explain in a comment that ac_cv_hadf5_h and ac_cv_libhdf5 are
plain result flags rather than cache variables, even though their
names put them into config.cache.

ax_lib_hdf5.m4: run the HL Fortran library probe in C
The AC_CHECK_LIB probe for hdf5_hl_fortran ran in the caller's current
language. When that is Fortran, AC_CHECK_LIB generates "program main;
call main", which gfortran rejects, so the probe always failed and the
macro fell back to the autotools name hdf5hl_fortran, which CMake builds
don't install. Wrap the probe in AC_LANG_PUSH/POP([C]) like the other
library checks, and update the comment to describe what the code does.

AX_LIB_HDF5: support for HDF5 Debian packages
HDF5 Debian packages >= 2.1.0 use HDF5_INFIX to allow co-installation of serial
and MPI variants.

This change is backward compatible with HDF5 Debian packages <= 1.14.6.
ax_boost_process: use a unique cache variable for each tested library
force clean cache variables after change
update serialno
using dynamic name for cache variable ac_cv_postgresql_found
remove useless loc variable initialization

Review and correct the existing BUGS sections.
Assisted-by: Gemini 3.8 Flash

Merge pull request #349 from okbob/master
add prefix ax_ to local variables, add suffix _OLD to cache variables for used
for pg_config processing path

fix serialno
fix serial no
fix formatting
fix serial no

use suffix _PG_CONFIG instead _OLD, rename AC_ARG_VAR POSTGRESQL_LIBFLAGS to
POSTGRESQL_LIBS, force initialization *_PG_CONFIG caches from env vars

ax_compile_check_sizeof.m4: capitalize start of sentence
Update serial to 9.

update #serial number
add suffix _OLD to cache variables inside _AX_LIB_POSTGRESQL_OLD function

use prefix ax_ for local variables like ax_found_postgresql where this prefix
was not used

Merge pull request #332 from okbob/master
fix check based on pg_config

The pull request fixes the bugs documented as entries (1) to (3) in the
BUGS section of AX_LIB_POSTGRESQL. Remove those entries and the warning
about them.

Add m4_warn() calls to macros that have known BUGS rated as "major".
These calls will report the known issue to developers running Autoconf so that
they can make an informed choice about whether to use the macro (or, hopefully,
fix the issue and submit an update to the Archive).

Fix quoting errors so that two obsolete macros show their warning
AX_ARG_WITH_PATH_STYLE never closed the quote around its help string,
and AX_SUBDIR_FILES passed an unquoted $0 to AC_BEFORE, which made the
macro expand itself recursively. In both cases autoconf failed before
the obsolescence warning could be shown.

With the quoting fixed, autoconf runs through and prints the warning.
The macros remain obsolete because of their remaining bugs, which the
OBSOLETE MACRO sections now name: AX_ARG_WITH_PATH_STYLE ignores
--with-path-style=url, and AX_SUBDIR_FILES mishandles CASEPATTERN.

ax_boost_asio: fix detection with Boost 1.87 and later
Boost 1.87 removed io_service, and boost/asio.hpp no longer provides
deadline_timer in Boost 1.92, so the compile test failed and Asio was
reported as unavailable. Use io_context and steady_timer with Boost 1.66
and later, and keep the old test for earlier versions.

Boost.System is header-only since Boost 1.69 and is no longer shipped as
a library since 1.89. If no boost_system library is found, accept the
installation when the test program links without one, leaving
BOOST_ASIO_LIB empty, instead of failing.

Tested with Boost 1.83, 1.87, and 1.92. The macro is no longer obsolete.

Mark broken macros as obsolete.
This macros don't do what they advertise yet no bug reports have been files or
patches submitted for months and years. This suggests there's not much interest
in them and we probably shouldn't recommend their use implicitly.

Let multiple LLMs review all macros to document bugs and issues.
Assisted-by: GPT-6.1-Sol
Assisted-by: Claude-Opus-5.5

ax_boost_process: prefix internal shell variable and fix comment typo
Rename failure_non_fatal to ax_boost_process_failure_non_fatal so that it
cannot collide with variables in the calling configure.ac, and fix a typo
in a comment.

fix #serial check + fix typo

ax_boost_process: do not abort on compile failure in automatic mode
Linking tests will only be performed only if previous compile test was
successful.

ax_boost_process: always update the cached library name
fix test - leave block when pkg_libpq doesn't exists

ax_boost_process: reintroduce fallback library search after standard library
linking test

ax_boost_process: test cached compile variables independently
ax_boost_process: improve linking tests depending on API version
ax_boost_process: use one different cache variable per each compile/link test
ax_boost_process: rewrite library linking test procedure using AC_LINK_IFELSE

ax_boost_process: get boost version after BOOST_CPPFLAGS
To support custom installations.

Merge pull request #331 from netfab/boost_process_v2
ax_boost_process: migrate compile code to process::v2

ax_boost_process: implement --with-boost-process-api configure option
> $ ./configure --help
>
> [...]
>
>  --with-boost-process-api[=API]
>     select Boost.Process API (auto, v1 or v2)
>     [default=auto]

ax_boost_process: migrate compile code to process::v2
Since boost 1.88, ::process::v1 is deprecated and ::process::v2 is the
default. AX_BOOST_PROCESS macro is failing to detect the library because
of the following compile failure :

> configure:24504: checking whether the Boost::Process library is available
> configure:24530: g++ -c   -I/usr/include conftest.cpp >&5
> conftest.cpp: In function 'int main()':
> conftest.cpp:59:17: error: 'child' is not a member of 'boost::process'
>    59 | boost::process::child* child = new boost::process::child; delete
child;
>       |                 ^~~~~
> conftest.cpp:59:24: error: 'child' was not declared in this scope
>    59 | boost::process::child* child = new boost::process::child; delete
child;
>       |                        ^~~~~
> conftest.cpp:59:52: error: 'child' in namespace 'boost::process' does not name
a type
>    59 | boost::process::child* child = new boost::process::child; delete
child;
>       |                                                    ^~~~~
> conftest.cpp:59:59: error: type '<type error>' argument given to 'delete',
expected pointer
>    59 | boost::process::child* child = new boost::process::child; delete
child;
>       |                                                           ^~~~~~~~~~~~
> configure:24530: $? = 1

1. https://github.com/boostorg/process/commit/58586e420cf181ca865945837f6c33a46b
973fd8
2. https://github.com/boostorg/process/commit/2ccd97cd48c5468b0609a488b59253efaa
381711

ax_boost_process: convert all tabs to real tabs
Mixing tabs and spaces is insane.

Merge branch 'autoconf-archive:master' into master

Now, this macro doesn't work correctly for pg_config. This commit fix this bug.
When pg_config is specified, then check of libpq fails. It fails because
CPPFLAGS
is broken, and the CPPFLAGS is broken, because empty value is stored in cache
from
previous unsuccessfull checks against pkg_config.

The function _AX_LIB_POSTGRESQL_PKG_CONFIG is correctly stopped because
test ` AS_IF([test "X$found_postgresql" = "no"],[break])` is broken.

Should be ` AS_IF([test "X$found_postgresql" = "Xno"],[break])`

--===============2775921703595818080==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/all-poky-linux/autoconf-archive/autoconf-archive-doc: PKGSIZE changed from 1187640 to 47444 (-96%)
packages/all-poky-linux/autoconf-archive/autoconf-archive-doc: FILELIST: removed "/usr/share/info/autoconf-archive.info-1 /usr/share/info/autoconf-archive.info-2 /usr/share/info/autoconf-archive.info-3 /usr/share/info/autoconf-archive.info-4"
packages/all-poky-linux/autoconf-archive/autoconf-archive-doc: PKGV changed from 2026.11.11 [default] to 2026.12.26 [default]
packages/all-poky-linux/autoconf-archive/autoconf-archive-doc: PV changed from "2026.11.11" to "2026.12.26"
packages/all-poky-linux/autoconf-archive/autoconf-archive-src: PKGV changed from 2026.11.11 [default] to 2026.12.26 [default]
packages/all-poky-linux/autoconf-archive/autoconf-archive-src: PV changed from "2026.11.11" to "2026.12.26"
packages/all-poky-linux/autoconf-archive/autoconf-archive: PKGSIZE changed from 2157319 to 2325451 (+8%)
packages/all-poky-linux/autoconf-archive/autoconf-archive: FILELIST: added "/usr/share/aclocal/ax_c_compile_stdc.m4"
packages/all-poky-linux/autoconf-archive/autoconf-archive: PKGV changed from 2026.11.11 [default] to 2026.12.26 [default]
packages/all-poky-linux/autoconf-archive/autoconf-archive: PV changed from "2026.11.11" to "2026.12.26"
packages/all-poky-linux/autoconf-archive: PKGV changed from 2026.11.11 [default] to 2026.12.26 [default]
packages/all-poky-linux/autoconf-archive: SRC_URI changed from "https://ftpmirror.gnu.org//autoconf-archive/autoconf-archive-2026.11.11.tar.xz" to "https://ftpmirror.gnu.org//autoconf-archive/autoconf-archive-2026.12.26.tar.xz"
packages/all-poky-linux/autoconf-archive: PV changed from "2026.11.11" to "2026.12.26"
Changes to packages/all-poky-linux/autoconf-archive (sysroot):
  /usr/share/aclocal/ax_c_compile_stdc.m4 was added

--===============2775921703595818080==--
