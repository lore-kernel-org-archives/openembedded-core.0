Received: from a27-31.smtp-out.us-west-2.amazonses.com (a27-31.smtp-out.us-west-2.amazonses.com [54.240.27.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5377.1797404081383788141
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=cnMl2SlC;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=4wnj/PLG;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.31, mailfrom: 010101a27da1b9aa-877978ba-8d3f-4633-8c73-16eb4f7a9ecf-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404080;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=LtJGpbzMU3TkK3bQooWSN2uoz//964oU0NBav84Etuc=;
	b=cnMl2SlCDsmw/+gtod6AJ/RRYmTYvtuQzHRYrSGatZNfTsmQBr/nmTfnZ2EO2aEN
	nMjnSQyt0OtKueZm1WYA9J18KXpNspUhTo7Fi2VBDkjQyfZz4EH0xMlJnUqYNANvkUq
	iVJLmI6pVNYjneLFYxyuaIJX6NbYG/aEirjA27Fk=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404080;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=LtJGpbzMU3TkK3bQooWSN2uoz//964oU0NBav84Etuc=;
	b=4wnj/PLGQpe10tbybZqyItEl7Q9DYL+zSbGSK143lwr+Fm9vzqIQBbzUItkotecv
	XKMFEMua8y7mtg4uFc4HYYj4qWO69cGOqq1mL1q/CCd2wQ26yMr4UlbN/4h4eomyvwt
	qp7AElVrSfTRtjvfA4QsL6pvbj1FJcIP+2eLxvCw=
Content-Type: multipart/mixed; boundary="===============5379010987675405981=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Trevor Gamblin <tgamblin@baylibre.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-pyparsing: upgrading to 3.3.4 SUCCEEDED
Message-ID: <010101a27da1b9aa-877978ba-8d3f-4633-8c73-16eb4f7a9ecf-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:40 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.31
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253043

--===============5379010987675405981==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-pyparsing* to *3.3.4* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-pyparsing-upgrade-3.3.3-3.3.4.patch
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
From fcc40aaf363d8de37b91c56e2014a0ab3fa989a9 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 16 Dec 2026 05:35:10 +0000
Subject: [PATCH] python3-pyparsing: upgrade 3.3.3 -> 3.3.4

Version 3.3.4 - December, 2026
------------------------------
- Restored the recursive `infix_notation` implementation from pyparsing 3.3.2
  to preserve operator matching, token nesting, and results names (issues
  #672 and #674), as well as previous railroad diagram construction. Deeply
  nested infix notation expressions may again run into Python's recursion limit.

- Fixed `nested_expr` so `ParserElement.ignore()` skips matches inside
  the list. In 3.3.3 the stack-based parser kept those matches as tokens, and
  a match placed immediately before the closer failed the parse. Also fixes
  regression where parse actions were not applied to nested occurrences of the
  expression. Fixes #693 and #695, submitted by WU Leizhi et AI. (see PR #694
  and regression test added in PR #697 submitted by ekanshul)

- Restored scalar result-name behavior for a single optional repetition (issue
  #674, PR #682), while retaining iterative handling for larger bounds. PR
  submitted by fhgffy.

- Fixed `Each` ignoring maximum counts on bounded repetition expressions,
  submitted by Sskift et AI. (PR #715).

- Fixed exponential regex backtracking in `quoted_string`, `dbl_quoted_string`,
  `sgl_quoted_string`, `python_quoted_string`, and `QuotedString` with an end
  quote of 3 or more characters, when parsing a string with no closing quote.
  PR #725 submitted by kumkuma78. Similar solution provided in PR #656, along
  with additional unit testing, submitted by Guillermo Garcia.

- Fixed handling of octal, hex, and Unicode escapes in parsing quoted strings.
  PR #684, submitted by Priyansh Kansara.

- Fixed empty-match detection for compiled `Regex` patterns and callables
  returning them, preventing extra matches past end of input; submitted by
  Sskift et AI.

- Fixed `make_compressed_re()` consuming generators and iterators during input
  validation; submitted by Sskift et AI.

- Performance and memory optimization when exceptions are raised with packrat
  parsing enabled. PR #701 submitted by Afonso Ribiero.

- Fixed HTML escaping of parser element names in railroad diagrams generated
  by `create_diagram`; names were previously written into the page headings as
  raw markup. PR #730 submitted by Karan Kumar et AI.

- Fixed recursive implementations of `ParseResults.as_list()` and internal
  `_flatten` utility to each use its own managed stack of iterators.

- Added unit tests adapted from apache/iceberg-python's row filter parser,
  which is built on `infix_notation`, to catch regressions like those in
  pyparsing 3.3.3 #672. Submitted by G.Sanjana Reddy et AI

- Added a regression test that a parse action on `nested_expr` runs for inner
  matches as well as the outer one when using multi-character delimiters.
  Submitted by ANSHUL SINGH et AI.
---
 .../{python3-pyparsing_3.3.3.bb => python3-pyparsing_3.3.4.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-pyparsing_3.3.3.bb => python3-pyparsing_3.3.4.bb} (90%)

diff --git a/meta/recipes-devtools/python/python3-pyparsing_3.3.3.bb b/meta/recipes-devtools/python/python3-pyparsing_3.3.4.bb
similarity index 90%
rename from meta/recipes-devtools/python/python3-pyparsing_3.3.3.bb
rename to meta/recipes-devtools/python/python3-pyparsing_3.3.4.bb
index fbb0d64293..5e3eaa9cd6 100644
--- a/meta/recipes-devtools/python/python3-pyparsing_3.3.3.bb
+++ b/meta/recipes-devtools/python/python3-pyparsing_3.3.4.bb
@@ -10,7 +10,7 @@ BUGTRACKER = "https://github.com/pyparsing/pyparsing/issues"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=9c8a9625037eff2407f8456010875183"
 
-SRC_URI[sha256sum] = "928ae7e20211f3b6f3915a72f06a0cfd29ab9d24279dd6346b6b1a7146397d36"
+SRC_URI[sha256sum] = "dc235457bb2f8ec8dd7c902195634c4287a65c7a8cd616570a530538299fc260"
 
 inherit pypi python_flit_core
 
-- 
2.47.1


--===============5379010987675405981==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-pyparsing: SRC_URI changed from "https://files.pythonhosted.org/packages/source/p/pyparsing/pyparsing-3.3.3.tar.gz" to "https://files.pythonhosted.org/packages/source/p/pyparsing/pyparsing-3.3.4.tar.gz"
packages/x86-64-v3-poky-linux/python3-pyparsing: PV changed from "3.3.3" to "3.3.4"
packages/x86-64-v3-poky-linux/python3-pyparsing: PKGV changed from 3.3.3 [default] to 3.3.4 [default]
packages/x86-64-v3-poky-linux/python3-pyparsing/python3-pyparsing-dbg: PV changed from "3.3.3" to "3.3.4"
packages/x86-64-v3-poky-linux/python3-pyparsing/python3-pyparsing-dbg: PKGV changed from 3.3.3 [default] to 3.3.4 [default]
packages/x86-64-v3-poky-linux/python3-pyparsing/python3-pyparsing-dev: PV changed from "3.3.3" to "3.3.4"
packages/x86-64-v3-poky-linux/python3-pyparsing/python3-pyparsing-dev: PKGV changed from 3.3.3 [default] to 3.3.4 [default]
packages/x86-64-v3-poky-linux/python3-pyparsing/python3-pyparsing-doc: PV changed from "3.3.3" to "3.3.4"
packages/x86-64-v3-poky-linux/python3-pyparsing/python3-pyparsing-doc: PKGV changed from 3.3.3 [default] to 3.3.4 [default]
packages/x86-64-v3-poky-linux/python3-pyparsing/python3-pyparsing-locale: PV changed from "3.3.3" to "3.3.4"
packages/x86-64-v3-poky-linux/python3-pyparsing/python3-pyparsing-locale: PKGV changed from 3.3.3 [default] to 3.3.4 [default]
packages/x86-64-v3-poky-linux/python3-pyparsing/python3-pyparsing-src: PV changed from "3.3.3" to "3.3.4"
packages/x86-64-v3-poky-linux/python3-pyparsing/python3-pyparsing-src: PKGV changed from 3.3.3 [default] to 3.3.4 [default]
packages/x86-64-v3-poky-linux/python3-pyparsing/python3-pyparsing-staticdev: PV changed from "3.3.3" to "3.3.4"
packages/x86-64-v3-poky-linux/python3-pyparsing/python3-pyparsing-staticdev: PKGV changed from 3.3.3 [default] to 3.3.4 [default]
packages/x86-64-v3-poky-linux/python3-pyparsing/python3-pyparsing: PKGSIZE changed from 1101327 to 1074086 (-2%)
packages/x86-64-v3-poky-linux/python3-pyparsing/python3-pyparsing: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pyparsing-3.3.3.dist-info -> /usr/lib/python3.15/site-packages/pyparsing-3.3.4.dist-info, directory renamed /usr/lib/python3.15/site-packages/pyparsing-3.3.3.dist-info/licenses -> /usr/lib/python3.15/site-packages/pyparsing-3.3.4.dist-info/licenses
packages/x86-64-v3-poky-linux/python3-pyparsing/python3-pyparsing: PV changed from "3.3.3" to "3.3.4"
packages/x86-64-v3-poky-linux/python3-pyparsing/python3-pyparsing: PKGV changed from 3.3.3 [default] to 3.3.4 [default]
Changes to packages/x86-64-v3-poky-linux/python3-pyparsing (sysroot):
  /usr/lib/python3.15/site-packages/pyparsing-3.3.3.dist-info moved to /usr/lib/python3.15/site-packages/pyparsing-3.3.4.dist-info

--===============5379010987675405981==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-pyparsing-upgrade-3.3.3-3.3.4.patch"

RnJvbSBmY2M0MGFhZjM2M2Q4ZGUzN2I5MWM1NmUyMDE0YTBhYjNmYTk4OWE5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMTYgRGVjIDIwMjYgMDU6MzU6MTAgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXB5cGFyc2luZzogdXBncmFkZSAzLjMuMyAtPiAzLjMuNAoKVmVyc2lvbiAzLjMuNCAt
IERlY2VtYmVyLCAyMDI2Ci0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQotIFJlc3RvcmVk
IHRoZSByZWN1cnNpdmUgYGluZml4X25vdGF0aW9uYCBpbXBsZW1lbnRhdGlvbiBmcm9tIHB5cGFy
c2luZyAzLjMuMgogIHRvIHByZXNlcnZlIG9wZXJhdG9yIG1hdGNoaW5nLCB0b2tlbiBuZXN0aW5n
LCBhbmQgcmVzdWx0cyBuYW1lcyAoaXNzdWVzCiAgIzY3MiBhbmQgIzY3NCksIGFzIHdlbGwgYXMg
cHJldmlvdXMgcmFpbHJvYWQgZGlhZ3JhbSBjb25zdHJ1Y3Rpb24uIERlZXBseQogIG5lc3RlZCBp
bmZpeCBub3RhdGlvbiBleHByZXNzaW9ucyBtYXkgYWdhaW4gcnVuIGludG8gUHl0aG9uJ3MgcmVj
dXJzaW9uIGxpbWl0LgoKLSBGaXhlZCBgbmVzdGVkX2V4cHJgIHNvIGBQYXJzZXJFbGVtZW50Lmln
bm9yZSgpYCBza2lwcyBtYXRjaGVzIGluc2lkZQogIHRoZSBsaXN0LiBJbiAzLjMuMyB0aGUgc3Rh
Y2stYmFzZWQgcGFyc2VyIGtlcHQgdGhvc2UgbWF0Y2hlcyBhcyB0b2tlbnMsIGFuZAogIGEgbWF0
Y2ggcGxhY2VkIGltbWVkaWF0ZWx5IGJlZm9yZSB0aGUgY2xvc2VyIGZhaWxlZCB0aGUgcGFyc2Uu
IEFsc28gZml4ZXMKICByZWdyZXNzaW9uIHdoZXJlIHBhcnNlIGFjdGlvbnMgd2VyZSBub3QgYXBw
bGllZCB0byBuZXN0ZWQgb2NjdXJyZW5jZXMgb2YgdGhlCiAgZXhwcmVzc2lvbi4gRml4ZXMgIzY5
MyBhbmQgIzY5NSwgc3VibWl0dGVkIGJ5IFdVIExlaXpoaSBldCBBSS4gKHNlZSBQUiAjNjk0CiAg
YW5kIHJlZ3Jlc3Npb24gdGVzdCBhZGRlZCBpbiBQUiAjNjk3IHN1Ym1pdHRlZCBieSBla2Fuc2h1
bCkKCi0gUmVzdG9yZWQgc2NhbGFyIHJlc3VsdC1uYW1lIGJlaGF2aW9yIGZvciBhIHNpbmdsZSBv
cHRpb25hbCByZXBldGl0aW9uIChpc3N1ZQogICM2NzQsIFBSICM2ODIpLCB3aGlsZSByZXRhaW5p
bmcgaXRlcmF0aXZlIGhhbmRsaW5nIGZvciBsYXJnZXIgYm91bmRzLiBQUgogIHN1Ym1pdHRlZCBi
eSBmaGdmZnkuCgotIEZpeGVkIGBFYWNoYCBpZ25vcmluZyBtYXhpbXVtIGNvdW50cyBvbiBib3Vu
ZGVkIHJlcGV0aXRpb24gZXhwcmVzc2lvbnMsCiAgc3VibWl0dGVkIGJ5IFNza2lmdCBldCBBSS4g
KFBSICM3MTUpLgoKLSBGaXhlZCBleHBvbmVudGlhbCByZWdleCBiYWNrdHJhY2tpbmcgaW4gYHF1
b3RlZF9zdHJpbmdgLCBgZGJsX3F1b3RlZF9zdHJpbmdgLAogIGBzZ2xfcXVvdGVkX3N0cmluZ2As
IGBweXRob25fcXVvdGVkX3N0cmluZ2AsIGFuZCBgUXVvdGVkU3RyaW5nYCB3aXRoIGFuIGVuZAog
IHF1b3RlIG9mIDMgb3IgbW9yZSBjaGFyYWN0ZXJzLCB3aGVuIHBhcnNpbmcgYSBzdHJpbmcgd2l0
aCBubyBjbG9zaW5nIHF1b3RlLgogIFBSICM3MjUgc3VibWl0dGVkIGJ5IGt1bWt1bWE3OC4gU2lt
aWxhciBzb2x1dGlvbiBwcm92aWRlZCBpbiBQUiAjNjU2LCBhbG9uZwogIHdpdGggYWRkaXRpb25h
bCB1bml0IHRlc3RpbmcsIHN1Ym1pdHRlZCBieSBHdWlsbGVybW8gR2FyY2lhLgoKLSBGaXhlZCBo
YW5kbGluZyBvZiBvY3RhbCwgaGV4LCBhbmQgVW5pY29kZSBlc2NhcGVzIGluIHBhcnNpbmcgcXVv
dGVkIHN0cmluZ3MuCiAgUFIgIzY4NCwgc3VibWl0dGVkIGJ5IFByaXlhbnNoIEthbnNhcmEuCgot
IEZpeGVkIGVtcHR5LW1hdGNoIGRldGVjdGlvbiBmb3IgY29tcGlsZWQgYFJlZ2V4YCBwYXR0ZXJu
cyBhbmQgY2FsbGFibGVzCiAgcmV0dXJuaW5nIHRoZW0sIHByZXZlbnRpbmcgZXh0cmEgbWF0Y2hl
cyBwYXN0IGVuZCBvZiBpbnB1dDsgc3VibWl0dGVkIGJ5CiAgU3NraWZ0IGV0IEFJLgoKLSBGaXhl
ZCBgbWFrZV9jb21wcmVzc2VkX3JlKClgIGNvbnN1bWluZyBnZW5lcmF0b3JzIGFuZCBpdGVyYXRv
cnMgZHVyaW5nIGlucHV0CiAgdmFsaWRhdGlvbjsgc3VibWl0dGVkIGJ5IFNza2lmdCBldCBBSS4K
Ci0gUGVyZm9ybWFuY2UgYW5kIG1lbW9yeSBvcHRpbWl6YXRpb24gd2hlbiBleGNlcHRpb25zIGFy
ZSByYWlzZWQgd2l0aCBwYWNrcmF0CiAgcGFyc2luZyBlbmFibGVkLiBQUiAjNzAxIHN1Ym1pdHRl
ZCBieSBBZm9uc28gUmliaWVyby4KCi0gRml4ZWQgSFRNTCBlc2NhcGluZyBvZiBwYXJzZXIgZWxl
bWVudCBuYW1lcyBpbiByYWlscm9hZCBkaWFncmFtcyBnZW5lcmF0ZWQKICBieSBgY3JlYXRlX2Rp
YWdyYW1gOyBuYW1lcyB3ZXJlIHByZXZpb3VzbHkgd3JpdHRlbiBpbnRvIHRoZSBwYWdlIGhlYWRp
bmdzIGFzCiAgcmF3IG1hcmt1cC4gUFIgIzczMCBzdWJtaXR0ZWQgYnkgS2FyYW4gS3VtYXIgZXQg
QUkuCgotIEZpeGVkIHJlY3Vyc2l2ZSBpbXBsZW1lbnRhdGlvbnMgb2YgYFBhcnNlUmVzdWx0cy5h
c19saXN0KClgIGFuZCBpbnRlcm5hbAogIGBfZmxhdHRlbmAgdXRpbGl0eSB0byBlYWNoIHVzZSBp
dHMgb3duIG1hbmFnZWQgc3RhY2sgb2YgaXRlcmF0b3JzLgoKLSBBZGRlZCB1bml0IHRlc3RzIGFk
YXB0ZWQgZnJvbSBhcGFjaGUvaWNlYmVyZy1weXRob24ncyByb3cgZmlsdGVyIHBhcnNlciwKICB3
aGljaCBpcyBidWlsdCBvbiBgaW5maXhfbm90YXRpb25gLCB0byBjYXRjaCByZWdyZXNzaW9ucyBs
aWtlIHRob3NlIGluCiAgcHlwYXJzaW5nIDMuMy4zICM2NzIuIFN1Ym1pdHRlZCBieSBHLlNhbmph
bmEgUmVkZHkgZXQgQUkKCi0gQWRkZWQgYSByZWdyZXNzaW9uIHRlc3QgdGhhdCBhIHBhcnNlIGFj
dGlvbiBvbiBgbmVzdGVkX2V4cHJgIHJ1bnMgZm9yIGlubmVyCiAgbWF0Y2hlcyBhcyB3ZWxsIGFz
IHRoZSBvdXRlciBvbmUgd2hlbiB1c2luZyBtdWx0aS1jaGFyYWN0ZXIgZGVsaW1pdGVycy4KICBT
dWJtaXR0ZWQgYnkgQU5TSFVMIFNJTkdIIGV0IEFJLgotLS0KIC4uLi97cHl0aG9uMy1weXBhcnNp
bmdfMy4zLjMuYmIgPT4gcHl0aG9uMy1weXBhcnNpbmdfMy4zLjQuYmJ9ICB8IDIgKy0KIDEgZmls
ZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1lIG1ldGEvcmVj
aXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhvbjMtcHlwYXJzaW5nXzMuMy4zLmJiID0+IHB5dGhv
bjMtcHlwYXJzaW5nXzMuMy40LmJifSAoOTAlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1k
ZXZ0b29scy9weXRob24vcHl0aG9uMy1weXBhcnNpbmdfMy4zLjMuYmIgYi9tZXRhL3JlY2lwZXMt
ZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHlwYXJzaW5nXzMuMy40LmJiCnNpbWlsYXJpdHkgaW5k
ZXggOTAlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1w
eXBhcnNpbmdfMy4zLjMuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24v
cHl0aG9uMy1weXBhcnNpbmdfMy4zLjQuYmIKaW5kZXggZmJiMGQ2NDI5My4uNWUzZWFhOWNkNiAx
MDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXB5cGFyc2lu
Z18zLjMuMy5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHlw
YXJzaW5nXzMuMy40LmJiCkBAIC0xMCw3ICsxMCw3IEBAIEJVR1RSQUNLRVIgPSAiaHR0cHM6Ly9n
aXRodWIuY29tL3B5cGFyc2luZy9weXBhcnNpbmcvaXNzdWVzIgogTElDRU5TRSA9ICJNSVQiCiBM
SUNfRklMRVNfQ0hLU1VNID0gImZpbGU6Ly9MSUNFTlNFO21kNT05YzhhOTYyNTAzN2VmZjI0MDdm
ODQ1NjAxMDg3NTE4MyIKIAotU1JDX1VSSVtzaGEyNTZzdW1dID0gIjkyOGFlN2UyMDIxMWYzYjZm
MzkxNWE3MmYwNmEwY2ZkMjlhYjlkMjQyNzlkZDYzNDZiNmIxYTcxNDYzOTdkMzYiCitTUkNfVVJJ
W3NoYTI1NnN1bV0gPSAiZGMyMzU0NTdiYjJmOGVjOGRkN2M5MDIxOTU2MzRjNDI4N2E2NWM3YThj
ZDYxNjU3MGE1MzA1MzgyOTlmYzI2MCIKIAogaW5oZXJpdCBweXBpIHB5dGhvbl9mbGl0X2NvcmUK
IAotLSAKMi40Ny4xCgo=

--===============5379010987675405981==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-pyparsing-changelog.txt"

Version 3.3.4 - December, 2026
------------------------------
- Restored the recursive `infix_notation` implementation from pyparsing 3.3.2
  to preserve operator matching, token nesting, and results names (issues
  #672 and #674), as well as previous railroad diagram construction. Deeply
  nested infix notation expressions may again run into Python's recursion limit.

- Fixed `nested_expr` so `ParserElement.ignore()` skips matches inside
  the list. In 3.3.3 the stack-based parser kept those matches as tokens, and
  a match placed immediately before the closer failed the parse. Also fixes
  regression where parse actions were not applied to nested occurrences of the
  expression. Fixes #693 and #695, submitted by WU Leizhi et AI. (see PR #694
  and regression test added in PR #697 submitted by ekanshul)

- Restored scalar result-name behavior for a single optional repetition (issue
  #674, PR #682), while retaining iterative handling for larger bounds. PR
  submitted by fhgffy.

- Fixed `Each` ignoring maximum counts on bounded repetition expressions,
  submitted by Sskift et AI. (PR #715).

- Fixed exponential regex backtracking in `quoted_string`, `dbl_quoted_string`,
  `sgl_quoted_string`, `python_quoted_string`, and `QuotedString` with an end
  quote of 3 or more characters, when parsing a string with no closing quote.
  PR #725 submitted by kumkuma78. Similar solution provided in PR #656, along
  with additional unit testing, submitted by Guillermo Garcia.

- Fixed handling of octal, hex, and Unicode escapes in parsing quoted strings.
  PR #684, submitted by Priyansh Kansara.

- Fixed empty-match detection for compiled `Regex` patterns and callables
  returning them, preventing extra matches past end of input; submitted by
  Sskift et AI.

- Fixed `make_compressed_re()` consuming generators and iterators during input
  validation; submitted by Sskift et AI.

- Performance and memory optimization when exceptions are raised with packrat
  parsing enabled. PR #701 submitted by Afonso Ribiero.

- Fixed HTML escaping of parser element names in railroad diagrams generated
  by `create_diagram`; names were previously written into the page headings as
  raw markup. PR #730 submitted by Karan Kumar et AI.

- Fixed recursive implementations of `ParseResults.as_list()` and internal
  `_flatten` utility to each use its own managed stack of iterators.

- Added unit tests adapted from apache/iceberg-python's row filter parser,
  which is built on `infix_notation`, to catch regressions like those in
  pyparsing 3.3.3 #672. Submitted by G.Sanjana Reddy et AI

- Added a regression test that a parse action on `nested_expr` runs for inner
  matches as well as the outer one when using multi-character delimiters.
  Submitted by ANSHUL SINGH et AI.

--===============5379010987675405981==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-pyparsing/python3-pyparsing: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pyparsing-3.3.3.dist-info -> /usr/lib/python3.15/site-packages/pyparsing-3.3.4.dist-info, directory renamed /usr/lib/python3.15/site-packages/pyparsing-3.3.3.dist-info/licenses -> /usr/lib/python3.15/site-packages/pyparsing-3.3.4.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-pyparsing (sysroot):
  /usr/lib/python3.15/site-packages/pyparsing-3.3.3.dist-info moved to /usr/lib/python3.15/site-packages/pyparsing-3.3.4.dist-info

--===============5379010987675405981==--
