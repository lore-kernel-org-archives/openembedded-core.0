Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5492.1796105134124986627
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:05:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=uuZ0aIn/;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=YPCjfMuR;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a230355d66-86f08bd2-cbf1-4d08-8e28-85e574c4a648-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796105133;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=aYxlymSN+13cP/mgz/Jrq9DoMF20Bi0KvB6PR74m/aU=;
	b=uuZ0aIn/yK2nSBB75TI2a2LKST6WzRPuGVbgAL6uZiPNtcEYg4HvTUxsUjoHncAR
	uEyY1ZZ2foi6sAiAPSW1xVDbiWouah7hO/aAwCVIrcoK0hy+l/44kuqEY2sAV3G2wXm
	nq8eBGjH2zbi7CCJ36W9G958umTwd4R9V6xULi2M=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796105133;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=aYxlymSN+13cP/mgz/Jrq9DoMF20Bi0KvB6PR74m/aU=;
	b=YPCjfMuRZR/ta7bLuGrDDgNxcusCliOdqZWAB+6FhNKhNA6ANMxbEC0eZjy0rUwX
	ykbpChOYNlKQSOygdtbHICdQdG0nHkKIHh3jWuTXlq+MI7v56hnjrTb010Jq8mL/8uC
	xDpHuWZo3TAsyI6pPPD4A1C4/Sk1yGvuPYIMo/mo=
Content-Type: multipart/mixed; boundary="===============9153477795221194501=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Sumanth Gavini <sumanth.gavini@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] ccache: upgrading to 4.14.4 SUCCEEDED
Message-ID: <010101a230355d66-86f08bd2-cbf1-4d08-8e28-85e574c4a648-000000@us-west-2.amazonses.com>
Date: Tue, 1 Dec 2026 06:05:33 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.01-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 06:05:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251679

--===============9153477795221194501==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *ccache* to *4.14.4* has Succeeded.

Next steps:
    - apply the patch: git am 0001-ccache-upgrade-4.14.3-4.14.4.patch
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
From 09d9360cf6fda76abe9fd9f218bf4554bb979b78 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 1 Dec 2026 05:28:21 +0000
Subject: [PATCH] ccache: upgrade 4.14.3 -> 4.14.4

== Ccache 4.14.4
Release date: 2026-11-30
=== Bug fixes and improvements

- Fixed tracking of headers included by indented MSVC include directives,
  preventing stale direct mode hits if such headers change. +
  [small]#_[contributed by Andreas Ringlstetter]_#

- Fixed false cache hits when a macro definition changes in the source or a
  header used to create an MSVC precompiled header with `/Yc`. +
  [small]#_[contributed by Dirk Reinbach]_#
- Made ccache fall back to MSVC for options that explicitly produce or consume
  C++20 modules. Ccache also tracks IFC files in the working directory for
  implicit imports. +
  [small]#_[contributed by Chris Burr]_#

- Made ccache fall back to the compiler for too hard MSVC option
  `/dynamicdeopt`. +
  [small]#_[contributed by Dirk Reinbach]_#

- Fixed a bug where compiling with `-v` could report the include search paths
  from an earlier compilation. This could cause CMake to detect the wrong
  implicit include directories. +
  [small]#_[contributed by Dmitry Sergeevich]_#

- Ccache now preserves hyperlinks in GCC diagnostics. +
  [small]#_[contributed by GitHub user Peter0x44 and Joel Rosdahl]_#

- Fixed preprocessing with `prefix_command_cpp` and multiple `-arch` options. +
  [small]#_[contributed by Andreas Ringlstetter]_#

- Fixed compiler identification when ccache is used as a launcher and the
  compiler path is itself a symlink or hard link to ccache. +
  [small]#_[contributed by Andreas Winther and Joel Rosdahl]_#

- Fixed fallback to the compiler when `DEPENDENCIES_OUTPUT`,
  `SUNPRO_DEPENDENCIES` or the MSVC variables `CL` or `_CL_` are set. +
  [small]#_[contributed by Dirk Reinbach]_#

- Made ccache fall back to the compiler when converting an argument path
  fails. Invalid character sequences count as bad compiler arguments and
  other system errors during argument processing count as internal errors. +
  [small]#_[contributed by GitHub user steve_cooks and Joel Rosdahl]_#

- Fixed cache hits with `-o /dev/null` and `file_clone` or `hard_link` so they
  leave the null device intact. +
  [small]#_[contributed by Dirk Reinbach]_#

- Ccache now updates the timestamps of files it clones or copies from the cache.
  On Windows, it now sets file timestamps with subsecond precision. Both changes
  help prevent unnecessary rebuilds. +
  [small]#_[contributed by Dirk Reinbach]_#

- Made ccache preserve successful compilations when serializing a result or
  storing a raw file fails. This covers cases such as concurrent MSVC
  compilations writing to the same `/sourceDependencies` output. +
  [small]#_[contributed by Dirk Reinbach and Joel Rosdahl]_#

- Fixed temporary file cleanup after failed local cache writes. +
  [small]#_[contributed by Joel Rosdahl]_#

- Made cache writes on Windows more reliable when antivirus or other software
  briefly holds files open. Ccache replaces open files when Windows allows it
  and retries renames on access or sharing errors. +
  [small]#_[contributed by Dirk Reinbach]_#

- Fixed error messages for failed renames and copies on Windows and prevented
  a crash when Windows has no message for an error code. +
  [small]#_[contributed by Dirk Reinbach]_#

=== Test improvements

- Fixed storage helper tests in working directories with long paths. +
  [small]#_[contributed by Joel Rosdahl]_#
---
 .../ccache/{ccache_4.14.3.bb => ccache_4.14.4.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/ccache/{ccache_4.14.3.bb => ccache_4.14.4.bb} (93%)

diff --git a/meta/recipes-devtools/ccache/ccache_4.14.3.bb b/meta/recipes-devtools/ccache/ccache_4.14.4.bb
similarity index 93%
rename from meta/recipes-devtools/ccache/ccache_4.14.3.bb
rename to meta/recipes-devtools/ccache/ccache_4.14.4.bb
index b05058b20c..4aa27e7393 100644
--- a/meta/recipes-devtools/ccache/ccache_4.14.3.bb
+++ b/meta/recipes-devtools/ccache/ccache_4.14.4.bb
@@ -16,7 +16,7 @@ DEPENDS = "zstd fmt xxhash"
 
 SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/${BP}.tar.gz"
 
-SRC_URI[sha256sum] = "d50587abd5b787a7ba48cb1d76f7a4f09036e0181e742fc7383a8b154d73f0ba"
+SRC_URI[sha256sum] = "8363eae5113ba3d11671fc71ef12f80bcd4c7fa68b5caf9a3ac184f8b9c03da1"
 
 inherit cmake github-releases
 
-- 
2.47.1


--===============9153477795221194501==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-ccache-upgrade-4.14.3-4.14.4.patch"

RnJvbSAwOWQ5MzYwY2Y2ZmRhNzZhYmU5ZmQ5ZjIxOGJmNDU1NGJiOTc5Yjc4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgMSBEZWMgMjAyNiAwNToyODoyMSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGNj
YWNoZTogdXBncmFkZSA0LjE0LjMgLT4gNC4xNC40Cgo9PSBDY2FjaGUgNC4xNC40ClJlbGVhc2Ug
ZGF0ZTogMjAyNi0xMS0zMAo9PT0gQnVnIGZpeGVzIGFuZCBpbXByb3ZlbWVudHMKCi0gRml4ZWQg
dHJhY2tpbmcgb2YgaGVhZGVycyBpbmNsdWRlZCBieSBpbmRlbnRlZCBNU1ZDIGluY2x1ZGUgZGly
ZWN0aXZlcywKICBwcmV2ZW50aW5nIHN0YWxlIGRpcmVjdCBtb2RlIGhpdHMgaWYgc3VjaCBoZWFk
ZXJzIGNoYW5nZS4gKwogIFtzbWFsbF0jX1tjb250cmlidXRlZCBieSBBbmRyZWFzIFJpbmdsc3Rl
dHRlcl1fIwoKLSBGaXhlZCBmYWxzZSBjYWNoZSBoaXRzIHdoZW4gYSBtYWNybyBkZWZpbml0aW9u
IGNoYW5nZXMgaW4gdGhlIHNvdXJjZSBvciBhCiAgaGVhZGVyIHVzZWQgdG8gY3JlYXRlIGFuIE1T
VkMgcHJlY29tcGlsZWQgaGVhZGVyIHdpdGggYC9ZY2AuICsKICBbc21hbGxdI19bY29udHJpYnV0
ZWQgYnkgRGlyayBSZWluYmFjaF1fIwotIE1hZGUgY2NhY2hlIGZhbGwgYmFjayB0byBNU1ZDIGZv
ciBvcHRpb25zIHRoYXQgZXhwbGljaXRseSBwcm9kdWNlIG9yIGNvbnN1bWUKICBDKysyMCBtb2R1
bGVzLiBDY2FjaGUgYWxzbyB0cmFja3MgSUZDIGZpbGVzIGluIHRoZSB3b3JraW5nIGRpcmVjdG9y
eSBmb3IKICBpbXBsaWNpdCBpbXBvcnRzLiArCiAgW3NtYWxsXSNfW2NvbnRyaWJ1dGVkIGJ5IENo
cmlzIEJ1cnJdXyMKCi0gTWFkZSBjY2FjaGUgZmFsbCBiYWNrIHRvIHRoZSBjb21waWxlciBmb3Ig
dG9vIGhhcmQgTVNWQyBvcHRpb24KICBgL2R5bmFtaWNkZW9wdGAuICsKICBbc21hbGxdI19bY29u
dHJpYnV0ZWQgYnkgRGlyayBSZWluYmFjaF1fIwoKLSBGaXhlZCBhIGJ1ZyB3aGVyZSBjb21waWxp
bmcgd2l0aCBgLXZgIGNvdWxkIHJlcG9ydCB0aGUgaW5jbHVkZSBzZWFyY2ggcGF0aHMKICBmcm9t
IGFuIGVhcmxpZXIgY29tcGlsYXRpb24uIFRoaXMgY291bGQgY2F1c2UgQ01ha2UgdG8gZGV0ZWN0
IHRoZSB3cm9uZwogIGltcGxpY2l0IGluY2x1ZGUgZGlyZWN0b3JpZXMuICsKICBbc21hbGxdI19b
Y29udHJpYnV0ZWQgYnkgRG1pdHJ5IFNlcmdlZXZpY2hdXyMKCi0gQ2NhY2hlIG5vdyBwcmVzZXJ2
ZXMgaHlwZXJsaW5rcyBpbiBHQ0MgZGlhZ25vc3RpY3MuICsKICBbc21hbGxdI19bY29udHJpYnV0
ZWQgYnkgR2l0SHViIHVzZXIgUGV0ZXIweDQ0IGFuZCBKb2VsIFJvc2RhaGxdXyMKCi0gRml4ZWQg
cHJlcHJvY2Vzc2luZyB3aXRoIGBwcmVmaXhfY29tbWFuZF9jcHBgIGFuZCBtdWx0aXBsZSBgLWFy
Y2hgIG9wdGlvbnMuICsKICBbc21hbGxdI19bY29udHJpYnV0ZWQgYnkgQW5kcmVhcyBSaW5nbHN0
ZXR0ZXJdXyMKCi0gRml4ZWQgY29tcGlsZXIgaWRlbnRpZmljYXRpb24gd2hlbiBjY2FjaGUgaXMg
dXNlZCBhcyBhIGxhdW5jaGVyIGFuZCB0aGUKICBjb21waWxlciBwYXRoIGlzIGl0c2VsZiBhIHN5
bWxpbmsgb3IgaGFyZCBsaW5rIHRvIGNjYWNoZS4gKwogIFtzbWFsbF0jX1tjb250cmlidXRlZCBi
eSBBbmRyZWFzIFdpbnRoZXIgYW5kIEpvZWwgUm9zZGFobF1fIwoKLSBGaXhlZCBmYWxsYmFjayB0
byB0aGUgY29tcGlsZXIgd2hlbiBgREVQRU5ERU5DSUVTX09VVFBVVGAsCiAgYFNVTlBST19ERVBF
TkRFTkNJRVNgIG9yIHRoZSBNU1ZDIHZhcmlhYmxlcyBgQ0xgIG9yIGBfQ0xfYCBhcmUgc2V0LiAr
CiAgW3NtYWxsXSNfW2NvbnRyaWJ1dGVkIGJ5IERpcmsgUmVpbmJhY2hdXyMKCi0gTWFkZSBjY2Fj
aGUgZmFsbCBiYWNrIHRvIHRoZSBjb21waWxlciB3aGVuIGNvbnZlcnRpbmcgYW4gYXJndW1lbnQg
cGF0aAogIGZhaWxzLiBJbnZhbGlkIGNoYXJhY3RlciBzZXF1ZW5jZXMgY291bnQgYXMgYmFkIGNv
bXBpbGVyIGFyZ3VtZW50cyBhbmQKICBvdGhlciBzeXN0ZW0gZXJyb3JzIGR1cmluZyBhcmd1bWVu
dCBwcm9jZXNzaW5nIGNvdW50IGFzIGludGVybmFsIGVycm9ycy4gKwogIFtzbWFsbF0jX1tjb250
cmlidXRlZCBieSBHaXRIdWIgdXNlciBzdGV2ZV9jb29rcyBhbmQgSm9lbCBSb3NkYWhsXV8jCgot
IEZpeGVkIGNhY2hlIGhpdHMgd2l0aCBgLW8gL2Rldi9udWxsYCBhbmQgYGZpbGVfY2xvbmVgIG9y
IGBoYXJkX2xpbmtgIHNvIHRoZXkKICBsZWF2ZSB0aGUgbnVsbCBkZXZpY2UgaW50YWN0LiArCiAg
W3NtYWxsXSNfW2NvbnRyaWJ1dGVkIGJ5IERpcmsgUmVpbmJhY2hdXyMKCi0gQ2NhY2hlIG5vdyB1
cGRhdGVzIHRoZSB0aW1lc3RhbXBzIG9mIGZpbGVzIGl0IGNsb25lcyBvciBjb3BpZXMgZnJvbSB0
aGUgY2FjaGUuCiAgT24gV2luZG93cywgaXQgbm93IHNldHMgZmlsZSB0aW1lc3RhbXBzIHdpdGgg
c3Vic2Vjb25kIHByZWNpc2lvbi4gQm90aCBjaGFuZ2VzCiAgaGVscCBwcmV2ZW50IHVubmVjZXNz
YXJ5IHJlYnVpbGRzLiArCiAgW3NtYWxsXSNfW2NvbnRyaWJ1dGVkIGJ5IERpcmsgUmVpbmJhY2hd
XyMKCi0gTWFkZSBjY2FjaGUgcHJlc2VydmUgc3VjY2Vzc2Z1bCBjb21waWxhdGlvbnMgd2hlbiBz
ZXJpYWxpemluZyBhIHJlc3VsdCBvcgogIHN0b3JpbmcgYSByYXcgZmlsZSBmYWlscy4gVGhpcyBj
b3ZlcnMgY2FzZXMgc3VjaCBhcyBjb25jdXJyZW50IE1TVkMKICBjb21waWxhdGlvbnMgd3JpdGlu
ZyB0byB0aGUgc2FtZSBgL3NvdXJjZURlcGVuZGVuY2llc2Agb3V0cHV0LiArCiAgW3NtYWxsXSNf
W2NvbnRyaWJ1dGVkIGJ5IERpcmsgUmVpbmJhY2ggYW5kIEpvZWwgUm9zZGFobF1fIwoKLSBGaXhl
ZCB0ZW1wb3JhcnkgZmlsZSBjbGVhbnVwIGFmdGVyIGZhaWxlZCBsb2NhbCBjYWNoZSB3cml0ZXMu
ICsKICBbc21hbGxdI19bY29udHJpYnV0ZWQgYnkgSm9lbCBSb3NkYWhsXV8jCgotIE1hZGUgY2Fj
aGUgd3JpdGVzIG9uIFdpbmRvd3MgbW9yZSByZWxpYWJsZSB3aGVuIGFudGl2aXJ1cyBvciBvdGhl
ciBzb2Z0d2FyZQogIGJyaWVmbHkgaG9sZHMgZmlsZXMgb3Blbi4gQ2NhY2hlIHJlcGxhY2VzIG9w
ZW4gZmlsZXMgd2hlbiBXaW5kb3dzIGFsbG93cyBpdAogIGFuZCByZXRyaWVzIHJlbmFtZXMgb24g
YWNjZXNzIG9yIHNoYXJpbmcgZXJyb3JzLiArCiAgW3NtYWxsXSNfW2NvbnRyaWJ1dGVkIGJ5IERp
cmsgUmVpbmJhY2hdXyMKCi0gRml4ZWQgZXJyb3IgbWVzc2FnZXMgZm9yIGZhaWxlZCByZW5hbWVz
IGFuZCBjb3BpZXMgb24gV2luZG93cyBhbmQgcHJldmVudGVkCiAgYSBjcmFzaCB3aGVuIFdpbmRv
d3MgaGFzIG5vIG1lc3NhZ2UgZm9yIGFuIGVycm9yIGNvZGUuICsKICBbc21hbGxdI19bY29udHJp
YnV0ZWQgYnkgRGlyayBSZWluYmFjaF1fIwoKPT09IFRlc3QgaW1wcm92ZW1lbnRzCgotIEZpeGVk
IHN0b3JhZ2UgaGVscGVyIHRlc3RzIGluIHdvcmtpbmcgZGlyZWN0b3JpZXMgd2l0aCBsb25nIHBh
dGhzLiArCiAgW3NtYWxsXSNfW2NvbnRyaWJ1dGVkIGJ5IEpvZWwgUm9zZGFobF1fIwotLS0KIC4u
Li9jY2FjaGUve2NjYWNoZV80LjE0LjMuYmIgPT4gY2NhY2hlXzQuMTQuNC5iYn0gICAgICAgICAg
ICAgICB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigt
KQogcmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9jY2FjaGUve2NjYWNoZV80LjE0LjMuYmIg
PT4gY2NhY2hlXzQuMTQuNC5iYn0gKDkzJSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2
dG9vbHMvY2NhY2hlL2NjYWNoZV80LjE0LjMuYmIgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvY2Nh
Y2hlL2NjYWNoZV80LjE0LjQuYmIKc2ltaWxhcml0eSBpbmRleCA5MyUKcmVuYW1lIGZyb20gbWV0
YS9yZWNpcGVzLWRldnRvb2xzL2NjYWNoZS9jY2FjaGVfNC4xNC4zLmJiCnJlbmFtZSB0byBtZXRh
L3JlY2lwZXMtZGV2dG9vbHMvY2NhY2hlL2NjYWNoZV80LjE0LjQuYmIKaW5kZXggYjA1MDU4YjIw
Yy4uNGFhMjdlNzM5MyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2NjYWNoZS9j
Y2FjaGVfNC4xNC4zLmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9jY2FjaGUvY2NhY2hl
XzQuMTQuNC5iYgpAQCAtMTYsNyArMTYsNyBAQCBERVBFTkRTID0gInpzdGQgZm10IHh4aGFzaCIK
IAogU1JDX1VSSSA9ICIke0dJVEhVQl9CQVNFX1VSSX0vZG93bmxvYWQvdiR7UFZ9LyR7QlB9LnRh
ci5neiIKIAotU1JDX1VSSVtzaGEyNTZzdW1dID0gImQ1MDU4N2FiZDViNzg3YTdiYTQ4Y2IxZDc2
ZjdhNGYwOTAzNmUwMTgxZTc0MmZjNzM4M2E4YjE1NGQ3M2YwYmEiCitTUkNfVVJJW3NoYTI1NnN1
bV0gPSAiODM2M2VhZTUxMTNiYTNkMTE2NzFmYzcxZWYxMmY4MGJjZDRjN2ZhNjhiNWNhZjlhM2Fj
MTg0ZjhiOWMwM2RhMSIKIAogaW5oZXJpdCBjbWFrZSBnaXRodWItcmVsZWFzZXMKIAotLSAKMi40
Ny4xCgo=

--===============9153477795221194501==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="ccache-changelog.txt"

== Ccache 4.14.4
Release date: 2026-11-30
=== Bug fixes and improvements

- Fixed tracking of headers included by indented MSVC include directives,
  preventing stale direct mode hits if such headers change. +
  [small]#_[contributed by Andreas Ringlstetter]_#

- Fixed false cache hits when a macro definition changes in the source or a
  header used to create an MSVC precompiled header with `/Yc`. +
  [small]#_[contributed by Dirk Reinbach]_#
- Made ccache fall back to MSVC for options that explicitly produce or consume
  C++20 modules. Ccache also tracks IFC files in the working directory for
  implicit imports. +
  [small]#_[contributed by Chris Burr]_#

- Made ccache fall back to the compiler for too hard MSVC option
  `/dynamicdeopt`. +
  [small]#_[contributed by Dirk Reinbach]_#

- Fixed a bug where compiling with `-v` could report the include search paths
  from an earlier compilation. This could cause CMake to detect the wrong
  implicit include directories. +
  [small]#_[contributed by Dmitry Sergeevich]_#

- Ccache now preserves hyperlinks in GCC diagnostics. +
  [small]#_[contributed by GitHub user Peter0x44 and Joel Rosdahl]_#

- Fixed preprocessing with `prefix_command_cpp` and multiple `-arch` options. +
  [small]#_[contributed by Andreas Ringlstetter]_#

- Fixed compiler identification when ccache is used as a launcher and the
  compiler path is itself a symlink or hard link to ccache. +
  [small]#_[contributed by Andreas Winther and Joel Rosdahl]_#

- Fixed fallback to the compiler when `DEPENDENCIES_OUTPUT`,
  `SUNPRO_DEPENDENCIES` or the MSVC variables `CL` or `_CL_` are set. +
  [small]#_[contributed by Dirk Reinbach]_#

- Made ccache fall back to the compiler when converting an argument path
  fails. Invalid character sequences count as bad compiler arguments and
  other system errors during argument processing count as internal errors. +
  [small]#_[contributed by GitHub user steve_cooks and Joel Rosdahl]_#

- Fixed cache hits with `-o /dev/null` and `file_clone` or `hard_link` so they
  leave the null device intact. +
  [small]#_[contributed by Dirk Reinbach]_#

- Ccache now updates the timestamps of files it clones or copies from the cache.
  On Windows, it now sets file timestamps with subsecond precision. Both changes
  help prevent unnecessary rebuilds. +
  [small]#_[contributed by Dirk Reinbach]_#

- Made ccache preserve successful compilations when serializing a result or
  storing a raw file fails. This covers cases such as concurrent MSVC
  compilations writing to the same `/sourceDependencies` output. +
  [small]#_[contributed by Dirk Reinbach and Joel Rosdahl]_#

- Fixed temporary file cleanup after failed local cache writes. +
  [small]#_[contributed by Joel Rosdahl]_#

- Made cache writes on Windows more reliable when antivirus or other software
  briefly holds files open. Ccache replaces open files when Windows allows it
  and retries renames on access or sharing errors. +
  [small]#_[contributed by Dirk Reinbach]_#

- Fixed error messages for failed renames and copies on Windows and prevented
  a crash when Windows has no message for an error code. +
  [small]#_[contributed by Dirk Reinbach]_#

=== Test improvements

- Fixed storage helper tests in working directories with long paths. +
  [small]#_[contributed by Joel Rosdahl]_#

--===============9153477795221194501==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/ccache/ccache-dbg: PKGV changed from 4.14.3 [default] to 4.14.4 [default]
packages/x86-64-v3-poky-linux/ccache/ccache-dbg: PKGSIZE changed from 42329440 to 42535976 (+0%)
packages/x86-64-v3-poky-linux/ccache/ccache-dbg: PV changed from "4.14.3" to "4.14.4"
packages/x86-64-v3-poky-linux/ccache/ccache-dev: PKGV changed from 4.14.3 [default] to 4.14.4 [default]
packages/x86-64-v3-poky-linux/ccache/ccache-dev: PV changed from "4.14.3" to "4.14.4"
packages/x86-64-v3-poky-linux/ccache/ccache-doc: PKGV changed from 4.14.3 [default] to 4.14.4 [default]
packages/x86-64-v3-poky-linux/ccache/ccache-doc: PV changed from "4.14.3" to "4.14.4"
packages/x86-64-v3-poky-linux/ccache/ccache-locale: PKGV changed from 4.14.3 [default] to 4.14.4 [default]
packages/x86-64-v3-poky-linux/ccache/ccache-locale: PV changed from "4.14.3" to "4.14.4"
packages/x86-64-v3-poky-linux/ccache/ccache-src: PKGV changed from 4.14.3 [default] to 4.14.4 [default]
packages/x86-64-v3-poky-linux/ccache/ccache-src: FILELIST: directory renamed /usr/src/debug/ccache/4.14.3/src/third_party/cxxurl/cxxurl -> /usr/src/debug/ccache/4.14.4/src/third_party/cxxurl/cxxurl, directory renamed /usr/src/debug/ccache/4.14.3/src/third_party/tl-expected/tl -> /usr/src/debug/ccache/4.14.4/src/third_party/tl-expected/tl, directory renamed /usr/src/debug/ccache/4.14.3/src/ccache -> /usr/src/debug/ccache/4.14.4/src/ccache, directory renamed /usr/src/debug/ccache/4.14.3/src/ccache/storage/local -> /usr/src/debug/ccache/4.14.4/src/ccache/storage/local, directory renamed /usr/src/debug/ccache/4.14.3/src/third_party/blake3/blake3 -> /usr/src/debug/ccache/4.14.4/src/third_party/blake3/blake3, directory renamed /usr/src/debug/ccache/4.14.3/src/ccache/compiler -> /usr/src/debug/ccache/4.14.4/src/ccache/compiler, directory renamed /usr/src/debug/ccache/4.14.3/src/ccache/storage -> /usr/src/debug/ccache/4.14.4/src/ccache/storage, directory renamed /usr/src/debug/ccache/4.14.3/
 src/ccache/storage/remote -> /usr/src/debug/ccache/4.14.4/src/ccache/storage/remote, directory renamed /usr/src/debug/ccache/4.14.3/src/ccache/util -> /usr/src/debug/ccache/4.14.4/src/ccache/util, directory renamed /usr/src/debug/ccache/4.14.3/src/third_party/cpp-httplib -> /usr/src/debug/ccache/4.14.4/src/third_party/cpp-httplib, directory renamed /usr/src/debug/ccache/4.14.3/src/ccache/core -> /usr/src/debug/ccache/4.14.4/src/ccache/core
packages/x86-64-v3-poky-linux/ccache/ccache-src: PKGSIZE changed from 1897294 to 1916155 (+1%)
packages/x86-64-v3-poky-linux/ccache/ccache-src: PV changed from "4.14.3" to "4.14.4"
packages/x86-64-v3-poky-linux/ccache/ccache-staticdev: PKGV changed from 4.14.3 [default] to 4.14.4 [default]
packages/x86-64-v3-poky-linux/ccache/ccache-staticdev: PV changed from "4.14.3" to "4.14.4"
packages/x86-64-v3-poky-linux/ccache/ccache: PKGV changed from 4.14.3 [default] to 4.14.4 [default]
packages/x86-64-v3-poky-linux/ccache/ccache: PKGSIZE changed from 2132520 to 2153008 (+1%)
packages/x86-64-v3-poky-linux/ccache/ccache: PV changed from "4.14.3" to "4.14.4"
packages/x86-64-v3-poky-linux/ccache: PKGV changed from 4.14.3 [default] to 4.14.4 [default]
packages/x86-64-v3-poky-linux/ccache: PV changed from "4.14.3" to "4.14.4"
packages/x86-64-v3-poky-linux/ccache: SRC_URI changed from "https://github.com/ccache/ccache/releases//download/v4.14.3/ccache-4.14.3.tar.gz" to "https://github.com/ccache/ccache/releases//download/v4.14.4/ccache-4.14.4.tar.gz"

--===============9153477795221194501==--
