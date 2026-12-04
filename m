Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3055.1796407239084133006
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Z6CYniD9;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Kqn3AfQS;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a2423745f7-007982b6-bedb-4a85-8853-1f27f9fa4aeb-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407248;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=1jo+xztaAus27FiSzRBwwxu5Qe9CDHTXC5Ryqp9swG4=;
	b=Z6CYniD9sGmXoKLa2ZJSVg3jMkRs6dJ6aw1XxD1JGr6QSu9u2DqM6NV6bf4/7SI+
	yPSsnACnJth4KLLo4xADClmpgbmS8VuFfPFF/A2uE4eG9kkz8JUVHjRCjNhI5iYJeKQ
	HGXX4hQgDsZu8Sjf9jqI+l4g92kRunbLI2/21EmY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407248;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=1jo+xztaAus27FiSzRBwwxu5Qe9CDHTXC5Ryqp9swG4=;
	b=Kqn3AfQSMDeZF8T+ch9xPzir+MOccVPEKclYe/6xZ+xnRi5vF8tEWWv4Y9/Ao9Rh
	lRQhw7LLH695njvaqggp1ZMYnMi+UL1SNjG4ZWW9DdD5ghY7RPbKUmZAZoB86ipJdnO
	zro0dHdZwwdhZcW6Cd5lO33tmsDUT3Xsty3l70Ms=
Content-Type: multipart/mixed; boundary="===============3994546390832202141=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ross Burton <ross.burton@arm.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-tomlkit: upgrading to 0.15.3 SUCCEEDED
Message-ID: <010101a2423745f7-007982b6-bedb-4a85-8853-1f27f9fa4aeb-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:48 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:01:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252056

--===============3994546390832202141==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-tomlkit* to *0.15.3* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-tomlkit-upgrade-0.15.2-0.15.3.patch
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
From c01de5f91a1bca4a2a8e81016cd206034e48044f Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 14:45:12 +0000
Subject: [PATCH] python3-tomlkit: upgrade 0.15.2 -> 0.15.3

## [0.15.3] - 2026-11-24
### Changed

- Speed up looking up and replacing keys in tables: string lookups no longer
  build a temporary key, and replacing an existing value no longer scans every
  key in the table, which made updating many keys of a large table quadratic.
  ([#704]( ))
- Speed up repeated array appends by keeping existing indexes instead of
  rebuilding them. ([#666]( ))
- Speed up creating string values and keys, e.g. when building a document from
  Python data and dumping it: strings are escaped in one pass instead of per
  character, and the escape and bare-key character sets are built once. ([#709](
  ))
- `comment()`, `Item.comment()` and `Array.add_line(..., comment=...)` now raise
  `ValueError` for control characters that TOML forbids in comments (anything
  but tab, plus `DEL`), including a bare carriage return; `comment()` still
  accepts LF and CRLF line breaks. Previously such comments were written out and
  produced a document that could not be parsed back. ([#705]( ))
- `date()` now raises `ValueError` when given a datetime string such as
  `"1979-05-13T12:34:56"` instead of returning a datetime. ([#673]( ))
- `Array.sort()` now reorders the serialized values too, keeping the array's
  formatting and comments in place; previously `list.sort()` only reordered the
  Python list, so `dumps()` still wrote the old order. ([#644]( ))

### Fixed

- `dumps(..., sort_keys=True)` now sorts the keys of a parsed document
  recursively, matching the behavior on a plain `dict`; previously only the top-
  level keys were sorted while nested tables, inline tables, arrays of tables
  and inline tables inside an array kept their original order. ([#614]( ))
- Allow `Table.setdefault()` and `InlineTable.setdefault()` to retrieve existing
  values without supplying a default, matching document and mapping behavior.
  ([#710]( ))
- Fix `item()` and `dumps()` writing a `datetime` whose UTC offset is not a
  whole number of minutes (e.g. the historical LMT offsets `zoneinfo` gives,
  such as `-00:44:30`) as invalid TOML like `1900-01-01T12:00:00Z:30`, which no
  parser accepts. Such a value is now written as the same instant in UTC; this
  also covers `DateTime.replace()` and `astimezone()`. ([#701]( ))
- Allow `DateTime.astimezone()` to use the local timezone when no timezone
  argument is supplied, matching `datetime.datetime`. ([#651]( ))
- Arithmetic and `replace()` results for `Integer`, `Float`, `String`,
  `DateTime`, `Date` and `Time` no longer share the original item's `Trivia`, so
  changing the result's comment or indentation no longer rewrites the item still
  stored in the document. ([#683]( ))
- Fix `round()` on a `Float` without `ndigits` returning a `Float` (e.g. `2.0`)
  instead of an `Integer`, matching `round()` on a plain `float`. ([#695]( ))
- Fix a regression in 0.15.1 where `string(..., multiline=True, escape=False)`
  added an extra newline to a value starting with a newline, making it
  impossible to write such a raw string verbatim; with `escape=False` the value
  is now used as given again. ([#655]( ))
- Preserve single-line literal quotes when replacing a table field with a plain
  string, falling back to basic quoting when the value requires escaping.
  ([#325]( ))
- Fix invalid output after deleting the last key under a dotted key inside an
  inline table; the emptied table now renders as `b = {}`. ([#664]( ))
- Fix valid TOML being rejected as a duplicate when an out-of-order table header
  extends a table built from several dotted keys, e.g. `[a]` with `b.c = 1` and
  `b.d = 2`, then `[a.b.e]` after another table. ([#632]( ))
- Fix an `AttributeError` when a table is defined out of order under an indented
  header nested four or more levels deep, e.g. ` [a.b.c.d]` then `[a.b.c]`.
  ([#663]( ))
- Fix an out-of-order table being moved when it is separated from its sibling by
  an array of tables (e.g. `[tool.poetry]`, `[[plugins]]`, `[tool.other]`), so
  the document no longer round-trips unchanged. ([#702]( ))
- Fix `update()` on an out-of-order table dropping sibling keys stored in its
  other fragments when one of the updated keys appears in a later fragment.
  ([#675]( ))
- Fix deleting, popping or replacing a key that was newly added to an out-of-
  order table. ([#699]( ))
- Fix `TOMLDocument.value` and comparisons keeping only the last fragment of an
  array of tables split by other tables; all entries are now included, matching
  `unwrap()`. ([#697]( ))
- Fix assigning plain dicts to a slice of an array of tables (e.g. `doc["a"][:1]
  = [{"x": 4}]`) producing invalid output and leaving `unwrap()` and
  `json.dumps()` out of sync; an extended slice of the wrong length now raises
  before changing the document. ([#631]( ))
- Assigning a value that is not a table to an item or slice of an array of
  tables now raises `ValueError` before changing the document. ([#712]( ))
- Fix a `RecursionError` when parsing a dotted key at the maximum nesting depth
  followed by ano

[Changelog truncated as it exceeds 5000 characters;
the full changelog can be found in an attachment to the AUH email]
---
 .../{python3-tomlkit_0.15.2.bb => python3-tomlkit_0.15.3.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-tomlkit_0.15.2.bb => python3-tomlkit_0.15.3.bb} (83%)

diff --git a/meta/recipes-devtools/python/python3-tomlkit_0.15.2.bb b/meta/recipes-devtools/python/python3-tomlkit_0.15.3.bb
similarity index 83%
rename from meta/recipes-devtools/python/python3-tomlkit_0.15.2.bb
rename to meta/recipes-devtools/python/python3-tomlkit_0.15.3.bb
index cf67cea552..40b5112bf2 100644
--- a/meta/recipes-devtools/python/python3-tomlkit_0.15.2.bb
+++ b/meta/recipes-devtools/python/python3-tomlkit_0.15.3.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://pypi.org/project/tomlkit/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=31aac0dbc1babd278d5386dadb7f8e82"
 
-SRC_URI[sha256sum] = "83e32755ba1d20d9340bd069ee97e9f6232ba2346b63ffcba425de01f7e327a6"
+SRC_URI[sha256sum] = "b3c3020ec1a4bd469d12e31fb4da938e7f6ba758cdbec3fd9047db63120eaf81"
 
 inherit pypi python_poetry_core ptest-python-pytest
 
-- 
2.47.1


--===============3994546390832202141==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-tomlkit-changelog.txt"

## [0.15.3] - 2026-11-24
### Changed

- Speed up looking up and replacing keys in tables: string lookups no longer
  build a temporary key, and replacing an existing value no longer scans every
  key in the table, which made updating many keys of a large table quadratic.
  ([#704]( ))
- Speed up repeated array appends by keeping existing indexes instead of
  rebuilding them. ([#666]( ))
- Speed up creating string values and keys, e.g. when building a document from
  Python data and dumping it: strings are escaped in one pass instead of per
  character, and the escape and bare-key character sets are built once. ([#709](
  ))
- `comment()`, `Item.comment()` and `Array.add_line(..., comment=...)` now raise
  `ValueError` for control characters that TOML forbids in comments (anything
  but tab, plus `DEL`), including a bare carriage return; `comment()` still
  accepts LF and CRLF line breaks. Previously such comments were written out and
  produced a document that could not be parsed back. ([#705]( ))
- `date()` now raises `ValueError` when given a datetime string such as
  `"1979-05-13T12:34:56"` instead of returning a datetime. ([#673]( ))
- `Array.sort()` now reorders the serialized values too, keeping the array's
  formatting and comments in place; previously `list.sort()` only reordered the
  Python list, so `dumps()` still wrote the old order. ([#644]( ))

### Fixed

- `dumps(..., sort_keys=True)` now sorts the keys of a parsed document
  recursively, matching the behavior on a plain `dict`; previously only the top-
  level keys were sorted while nested tables, inline tables, arrays of tables
  and inline tables inside an array kept their original order. ([#614]( ))
- Allow `Table.setdefault()` and `InlineTable.setdefault()` to retrieve existing
  values without supplying a default, matching document and mapping behavior.
  ([#710]( ))
- Fix `item()` and `dumps()` writing a `datetime` whose UTC offset is not a
  whole number of minutes (e.g. the historical LMT offsets `zoneinfo` gives,
  such as `-00:44:30`) as invalid TOML like `1900-01-01T12:00:00Z:30`, which no
  parser accepts. Such a value is now written as the same instant in UTC; this
  also covers `DateTime.replace()` and `astimezone()`. ([#701]( ))
- Allow `DateTime.astimezone()` to use the local timezone when no timezone
  argument is supplied, matching `datetime.datetime`. ([#651]( ))
- Arithmetic and `replace()` results for `Integer`, `Float`, `String`,
  `DateTime`, `Date` and `Time` no longer share the original item's `Trivia`, so
  changing the result's comment or indentation no longer rewrites the item still
  stored in the document. ([#683]( ))
- Fix `round()` on a `Float` without `ndigits` returning a `Float` (e.g. `2.0`)
  instead of an `Integer`, matching `round()` on a plain `float`. ([#695]( ))
- Fix a regression in 0.15.1 where `string(..., multiline=True, escape=False)`
  added an extra newline to a value starting with a newline, making it
  impossible to write such a raw string verbatim; with `escape=False` the value
  is now used as given again. ([#655]( ))
- Preserve single-line literal quotes when replacing a table field with a plain
  string, falling back to basic quoting when the value requires escaping.
  ([#325]( ))
- Fix invalid output after deleting the last key under a dotted key inside an
  inline table; the emptied table now renders as `b = {}`. ([#664]( ))
- Fix valid TOML being rejected as a duplicate when an out-of-order table header
  extends a table built from several dotted keys, e.g. `[a]` with `b.c = 1` and
  `b.d = 2`, then `[a.b.e]` after another table. ([#632]( ))
- Fix an `AttributeError` when a table is defined out of order under an indented
  header nested four or more levels deep, e.g. ` [a.b.c.d]` then `[a.b.c]`.
  ([#663]( ))
- Fix an out-of-order table being moved when it is separated from its sibling by
  an array of tables (e.g. `[tool.poetry]`, `[[plugins]]`, `[tool.other]`), so
  the document no longer round-trips unchanged. ([#702]( ))
- Fix `update()` on an out-of-order table dropping sibling keys stored in its
  other fragments when one of the updated keys appears in a later fragment.
  ([#675]( ))
- Fix deleting, popping or replacing a key that was newly added to an out-of-
  order table. ([#699]( ))
- Fix `TOMLDocument.value` and comparisons keeping only the last fragment of an
  array of tables split by other tables; all entries are now included, matching
  `unwrap()`. ([#697]( ))
- Fix assigning plain dicts to a slice of an array of tables (e.g. `doc["a"][:1]
  = [{"x": 4}]`) producing invalid output and leaving `unwrap()` and
  `json.dumps()` out of sync; an extended slice of the wrong length now raises
  before changing the document. ([#631]( ))
- Assigning a value that is not a table to an item or slice of an array of
  tables now raises `ValueError` before changing the document. ([#712]( ))
- Fix a `RecursionError` when parsing a dotted key at the maximum nesting depth
  followed by another key under the same prefix; `Container`, `Table` and
  `InlineTable` now implement `__deepcopy__`, and errors while assembling tables
  are reported as `ParseError`. ([#714]( ))
- Custom encoders registered with `register_encoder()` now receive only the
  `_parent` and `_sort_keys` keyword arguments they declare (or both when they
  accept `**kwargs`); previously an encoder declaring `_parent` but not
  `_sort_keys` failed with `TypeError`, and one declaring only `_sort_keys`
  never received it. ([#698]( ))

[unreleased]: https://github.com/python-poetry/tomlkit/compare/0.15.3...master
[0.15.3]: https://github.com/python-poetry/tomlkit/releases/tag/0.15.3

--===============3994546390832202141==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-tomlkit-upgrade-0.15.2-0.15.3.patch"

RnJvbSBjMDFkZTVmOTFhMWJjYTRhMmE4ZTgxMDE2Y2QyMDYwMzRlNDgwNDRmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNDo0NToxMiArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtdG9tbGtpdDogdXBncmFkZSAwLjE1LjIgLT4gMC4xNS4zCgojIyBbMC4xNS4zXSAtIDIw
MjYtMTEtMjQKIyMjIENoYW5nZWQKCi0gU3BlZWQgdXAgbG9va2luZyB1cCBhbmQgcmVwbGFjaW5n
IGtleXMgaW4gdGFibGVzOiBzdHJpbmcgbG9va3VwcyBubyBsb25nZXIKICBidWlsZCBhIHRlbXBv
cmFyeSBrZXksIGFuZCByZXBsYWNpbmcgYW4gZXhpc3RpbmcgdmFsdWUgbm8gbG9uZ2VyIHNjYW5z
IGV2ZXJ5CiAga2V5IGluIHRoZSB0YWJsZSwgd2hpY2ggbWFkZSB1cGRhdGluZyBtYW55IGtleXMg
b2YgYSBsYXJnZSB0YWJsZSBxdWFkcmF0aWMuCiAgKFsjNzA0XSggKSkKLSBTcGVlZCB1cCByZXBl
YXRlZCBhcnJheSBhcHBlbmRzIGJ5IGtlZXBpbmcgZXhpc3RpbmcgaW5kZXhlcyBpbnN0ZWFkIG9m
CiAgcmVidWlsZGluZyB0aGVtLiAoWyM2NjZdKCApKQotIFNwZWVkIHVwIGNyZWF0aW5nIHN0cmlu
ZyB2YWx1ZXMgYW5kIGtleXMsIGUuZy4gd2hlbiBidWlsZGluZyBhIGRvY3VtZW50IGZyb20KICBQ
eXRob24gZGF0YSBhbmQgZHVtcGluZyBpdDogc3RyaW5ncyBhcmUgZXNjYXBlZCBpbiBvbmUgcGFz
cyBpbnN0ZWFkIG9mIHBlcgogIGNoYXJhY3RlciwgYW5kIHRoZSBlc2NhcGUgYW5kIGJhcmUta2V5
IGNoYXJhY3RlciBzZXRzIGFyZSBidWlsdCBvbmNlLiAoWyM3MDldKAogICkpCi0gYGNvbW1lbnQo
KWAsIGBJdGVtLmNvbW1lbnQoKWAgYW5kIGBBcnJheS5hZGRfbGluZSguLi4sIGNvbW1lbnQ9Li4u
KWAgbm93IHJhaXNlCiAgYFZhbHVlRXJyb3JgIGZvciBjb250cm9sIGNoYXJhY3RlcnMgdGhhdCBU
T01MIGZvcmJpZHMgaW4gY29tbWVudHMgKGFueXRoaW5nCiAgYnV0IHRhYiwgcGx1cyBgREVMYCks
IGluY2x1ZGluZyBhIGJhcmUgY2FycmlhZ2UgcmV0dXJuOyBgY29tbWVudCgpYCBzdGlsbAogIGFj
Y2VwdHMgTEYgYW5kIENSTEYgbGluZSBicmVha3MuIFByZXZpb3VzbHkgc3VjaCBjb21tZW50cyB3
ZXJlIHdyaXR0ZW4gb3V0IGFuZAogIHByb2R1Y2VkIGEgZG9jdW1lbnQgdGhhdCBjb3VsZCBub3Qg
YmUgcGFyc2VkIGJhY2suIChbIzcwNV0oICkpCi0gYGRhdGUoKWAgbm93IHJhaXNlcyBgVmFsdWVF
cnJvcmAgd2hlbiBnaXZlbiBhIGRhdGV0aW1lIHN0cmluZyBzdWNoIGFzCiAgYCIxOTc5LTA1LTEz
VDEyOjM0OjU2ImAgaW5zdGVhZCBvZiByZXR1cm5pbmcgYSBkYXRldGltZS4gKFsjNjczXSggKSkK
LSBgQXJyYXkuc29ydCgpYCBub3cgcmVvcmRlcnMgdGhlIHNlcmlhbGl6ZWQgdmFsdWVzIHRvbywg
a2VlcGluZyB0aGUgYXJyYXkncwogIGZvcm1hdHRpbmcgYW5kIGNvbW1lbnRzIGluIHBsYWNlOyBw
cmV2aW91c2x5IGBsaXN0LnNvcnQoKWAgb25seSByZW9yZGVyZWQgdGhlCiAgUHl0aG9uIGxpc3Qs
IHNvIGBkdW1wcygpYCBzdGlsbCB3cm90ZSB0aGUgb2xkIG9yZGVyLiAoWyM2NDRdKCApKQoKIyMj
IEZpeGVkCgotIGBkdW1wcyguLi4sIHNvcnRfa2V5cz1UcnVlKWAgbm93IHNvcnRzIHRoZSBrZXlz
IG9mIGEgcGFyc2VkIGRvY3VtZW50CiAgcmVjdXJzaXZlbHksIG1hdGNoaW5nIHRoZSBiZWhhdmlv
ciBvbiBhIHBsYWluIGBkaWN0YDsgcHJldmlvdXNseSBvbmx5IHRoZSB0b3AtCiAgbGV2ZWwga2V5
cyB3ZXJlIHNvcnRlZCB3aGlsZSBuZXN0ZWQgdGFibGVzLCBpbmxpbmUgdGFibGVzLCBhcnJheXMg
b2YgdGFibGVzCiAgYW5kIGlubGluZSB0YWJsZXMgaW5zaWRlIGFuIGFycmF5IGtlcHQgdGhlaXIg
b3JpZ2luYWwgb3JkZXIuIChbIzYxNF0oICkpCi0gQWxsb3cgYFRhYmxlLnNldGRlZmF1bHQoKWAg
YW5kIGBJbmxpbmVUYWJsZS5zZXRkZWZhdWx0KClgIHRvIHJldHJpZXZlIGV4aXN0aW5nCiAgdmFs
dWVzIHdpdGhvdXQgc3VwcGx5aW5nIGEgZGVmYXVsdCwgbWF0Y2hpbmcgZG9jdW1lbnQgYW5kIG1h
cHBpbmcgYmVoYXZpb3IuCiAgKFsjNzEwXSggKSkKLSBGaXggYGl0ZW0oKWAgYW5kIGBkdW1wcygp
YCB3cml0aW5nIGEgYGRhdGV0aW1lYCB3aG9zZSBVVEMgb2Zmc2V0IGlzIG5vdCBhCiAgd2hvbGUg
bnVtYmVyIG9mIG1pbnV0ZXMgKGUuZy4gdGhlIGhpc3RvcmljYWwgTE1UIG9mZnNldHMgYHpvbmVp
bmZvYCBnaXZlcywKICBzdWNoIGFzIGAtMDA6NDQ6MzBgKSBhcyBpbnZhbGlkIFRPTUwgbGlrZSBg
MTkwMC0wMS0wMVQxMjowMDowMFo6MzBgLCB3aGljaCBubwogIHBhcnNlciBhY2NlcHRzLiBTdWNo
IGEgdmFsdWUgaXMgbm93IHdyaXR0ZW4gYXMgdGhlIHNhbWUgaW5zdGFudCBpbiBVVEM7IHRoaXMK
ICBhbHNvIGNvdmVycyBgRGF0ZVRpbWUucmVwbGFjZSgpYCBhbmQgYGFzdGltZXpvbmUoKWAuIChb
IzcwMV0oICkpCi0gQWxsb3cgYERhdGVUaW1lLmFzdGltZXpvbmUoKWAgdG8gdXNlIHRoZSBsb2Nh
bCB0aW1lem9uZSB3aGVuIG5vIHRpbWV6b25lCiAgYXJndW1lbnQgaXMgc3VwcGxpZWQsIG1hdGNo
aW5nIGBkYXRldGltZS5kYXRldGltZWAuIChbIzY1MV0oICkpCi0gQXJpdGhtZXRpYyBhbmQgYHJl
cGxhY2UoKWAgcmVzdWx0cyBmb3IgYEludGVnZXJgLCBgRmxvYXRgLCBgU3RyaW5nYCwKICBgRGF0
ZVRpbWVgLCBgRGF0ZWAgYW5kIGBUaW1lYCBubyBsb25nZXIgc2hhcmUgdGhlIG9yaWdpbmFsIGl0
ZW0ncyBgVHJpdmlhYCwgc28KICBjaGFuZ2luZyB0aGUgcmVzdWx0J3MgY29tbWVudCBvciBpbmRl
bnRhdGlvbiBubyBsb25nZXIgcmV3cml0ZXMgdGhlIGl0ZW0gc3RpbGwKICBzdG9yZWQgaW4gdGhl
IGRvY3VtZW50LiAoWyM2ODNdKCApKQotIEZpeCBgcm91bmQoKWAgb24gYSBgRmxvYXRgIHdpdGhv
dXQgYG5kaWdpdHNgIHJldHVybmluZyBhIGBGbG9hdGAgKGUuZy4gYDIuMGApCiAgaW5zdGVhZCBv
ZiBhbiBgSW50ZWdlcmAsIG1hdGNoaW5nIGByb3VuZCgpYCBvbiBhIHBsYWluIGBmbG9hdGAuIChb
IzY5NV0oICkpCi0gRml4IGEgcmVncmVzc2lvbiBpbiAwLjE1LjEgd2hlcmUgYHN0cmluZyguLi4s
IG11bHRpbGluZT1UcnVlLCBlc2NhcGU9RmFsc2UpYAogIGFkZGVkIGFuIGV4dHJhIG5ld2xpbmUg
dG8gYSB2YWx1ZSBzdGFydGluZyB3aXRoIGEgbmV3bGluZSwgbWFraW5nIGl0CiAgaW1wb3NzaWJs
ZSB0byB3cml0ZSBzdWNoIGEgcmF3IHN0cmluZyB2ZXJiYXRpbTsgd2l0aCBgZXNjYXBlPUZhbHNl
YCB0aGUgdmFsdWUKICBpcyBub3cgdXNlZCBhcyBnaXZlbiBhZ2Fpbi4gKFsjNjU1XSggKSkKLSBQ
cmVzZXJ2ZSBzaW5nbGUtbGluZSBsaXRlcmFsIHF1b3RlcyB3aGVuIHJlcGxhY2luZyBhIHRhYmxl
IGZpZWxkIHdpdGggYSBwbGFpbgogIHN0cmluZywgZmFsbGluZyBiYWNrIHRvIGJhc2ljIHF1b3Rp
bmcgd2hlbiB0aGUgdmFsdWUgcmVxdWlyZXMgZXNjYXBpbmcuCiAgKFsjMzI1XSggKSkKLSBGaXgg
aW52YWxpZCBvdXRwdXQgYWZ0ZXIgZGVsZXRpbmcgdGhlIGxhc3Qga2V5IHVuZGVyIGEgZG90dGVk
IGtleSBpbnNpZGUgYW4KICBpbmxpbmUgdGFibGU7IHRoZSBlbXB0aWVkIHRhYmxlIG5vdyByZW5k
ZXJzIGFzIGBiID0ge31gLiAoWyM2NjRdKCApKQotIEZpeCB2YWxpZCBUT01MIGJlaW5nIHJlamVj
dGVkIGFzIGEgZHVwbGljYXRlIHdoZW4gYW4gb3V0LW9mLW9yZGVyIHRhYmxlIGhlYWRlcgogIGV4
dGVuZHMgYSB0YWJsZSBidWlsdCBmcm9tIHNldmVyYWwgZG90dGVkIGtleXMsIGUuZy4gYFthXWAg
d2l0aCBgYi5jID0gMWAgYW5kCiAgYGIuZCA9IDJgLCB0aGVuIGBbYS5iLmVdYCBhZnRlciBhbm90
aGVyIHRhYmxlLiAoWyM2MzJdKCApKQotIEZpeCBhbiBgQXR0cmlidXRlRXJyb3JgIHdoZW4gYSB0
YWJsZSBpcyBkZWZpbmVkIG91dCBvZiBvcmRlciB1bmRlciBhbiBpbmRlbnRlZAogIGhlYWRlciBu
ZXN0ZWQgZm91ciBvciBtb3JlIGxldmVscyBkZWVwLCBlLmcuIGAgW2EuYi5jLmRdYCB0aGVuIGBb
YS5iLmNdYC4KICAoWyM2NjNdKCApKQotIEZpeCBhbiBvdXQtb2Ytb3JkZXIgdGFibGUgYmVpbmcg
bW92ZWQgd2hlbiBpdCBpcyBzZXBhcmF0ZWQgZnJvbSBpdHMgc2libGluZyBieQogIGFuIGFycmF5
IG9mIHRhYmxlcyAoZS5nLiBgW3Rvb2wucG9ldHJ5XWAsIGBbW3BsdWdpbnNdXWAsIGBbdG9vbC5v
dGhlcl1gKSwgc28KICB0aGUgZG9jdW1lbnQgbm8gbG9uZ2VyIHJvdW5kLXRyaXBzIHVuY2hhbmdl
ZC4gKFsjNzAyXSggKSkKLSBGaXggYHVwZGF0ZSgpYCBvbiBhbiBvdXQtb2Ytb3JkZXIgdGFibGUg
ZHJvcHBpbmcgc2libGluZyBrZXlzIHN0b3JlZCBpbiBpdHMKICBvdGhlciBmcmFnbWVudHMgd2hl
biBvbmUgb2YgdGhlIHVwZGF0ZWQga2V5cyBhcHBlYXJzIGluIGEgbGF0ZXIgZnJhZ21lbnQuCiAg
KFsjNjc1XSggKSkKLSBGaXggZGVsZXRpbmcsIHBvcHBpbmcgb3IgcmVwbGFjaW5nIGEga2V5IHRo
YXQgd2FzIG5ld2x5IGFkZGVkIHRvIGFuIG91dC1vZi0KICBvcmRlciB0YWJsZS4gKFsjNjk5XSgg
KSkKLSBGaXggYFRPTUxEb2N1bWVudC52YWx1ZWAgYW5kIGNvbXBhcmlzb25zIGtlZXBpbmcgb25s
eSB0aGUgbGFzdCBmcmFnbWVudCBvZiBhbgogIGFycmF5IG9mIHRhYmxlcyBzcGxpdCBieSBvdGhl
ciB0YWJsZXM7IGFsbCBlbnRyaWVzIGFyZSBub3cgaW5jbHVkZWQsIG1hdGNoaW5nCiAgYHVud3Jh
cCgpYC4gKFsjNjk3XSggKSkKLSBGaXggYXNzaWduaW5nIHBsYWluIGRpY3RzIHRvIGEgc2xpY2Ug
b2YgYW4gYXJyYXkgb2YgdGFibGVzIChlLmcuIGBkb2NbImEiXVs6MV0KICA9IFt7IngiOiA0fV1g
KSBwcm9kdWNpbmcgaW52YWxpZCBvdXRwdXQgYW5kIGxlYXZpbmcgYHVud3JhcCgpYCBhbmQKICBg
anNvbi5kdW1wcygpYCBvdXQgb2Ygc3luYzsgYW4gZXh0ZW5kZWQgc2xpY2Ugb2YgdGhlIHdyb25n
IGxlbmd0aCBub3cgcmFpc2VzCiAgYmVmb3JlIGNoYW5naW5nIHRoZSBkb2N1bWVudC4gKFsjNjMx
XSggKSkKLSBBc3NpZ25pbmcgYSB2YWx1ZSB0aGF0IGlzIG5vdCBhIHRhYmxlIHRvIGFuIGl0ZW0g
b3Igc2xpY2Ugb2YgYW4gYXJyYXkgb2YKICB0YWJsZXMgbm93IHJhaXNlcyBgVmFsdWVFcnJvcmAg
YmVmb3JlIGNoYW5naW5nIHRoZSBkb2N1bWVudC4gKFsjNzEyXSggKSkKLSBGaXggYSBgUmVjdXJz
aW9uRXJyb3JgIHdoZW4gcGFyc2luZyBhIGRvdHRlZCBrZXkgYXQgdGhlIG1heGltdW0gbmVzdGlu
ZyBkZXB0aAogIGZvbGxvd2VkIGJ5IGFubwoKW0NoYW5nZWxvZyB0cnVuY2F0ZWQgYXMgaXQgZXhj
ZWVkcyA1MDAwIGNoYXJhY3RlcnM7CnRoZSBmdWxsIGNoYW5nZWxvZyBjYW4gYmUgZm91bmQgaW4g
YW4gYXR0YWNobWVudCB0byB0aGUgQVVIIGVtYWlsXQotLS0KIC4uLi97cHl0aG9uMy10b21sa2l0
XzAuMTUuMi5iYiA9PiBweXRob24zLXRvbWxraXRfMC4xNS4zLmJifSAgICB8IDIgKy0KIDEgZmls
ZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1lIG1ldGEvcmVj
aXBlcy1kZXZ0b29scy9weXRob24ve3B5dGhvbjMtdG9tbGtpdF8wLjE1LjIuYmIgPT4gcHl0aG9u
My10b21sa2l0XzAuMTUuMy5iYn0gKDgzJSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2
dG9vbHMvcHl0aG9uL3B5dGhvbjMtdG9tbGtpdF8wLjE1LjIuYmIgYi9tZXRhL3JlY2lwZXMtZGV2
dG9vbHMvcHl0aG9uL3B5dGhvbjMtdG9tbGtpdF8wLjE1LjMuYmIKc2ltaWxhcml0eSBpbmRleCA4
MyUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXRvbWxr
aXRfMC4xNS4yLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhv
bjMtdG9tbGtpdF8wLjE1LjMuYmIKaW5kZXggY2Y2N2NlYTU1Mi4uNDBiNTExMmJmMiAxMDA2NDQK
LS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXRvbWxraXRfMC4xNS4y
LmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy10b21sa2l0XzAu
MTUuMy5iYgpAQCAtMyw3ICszLDcgQEAgSE9NRVBBR0UgPSAiaHR0cHM6Ly9weXBpLm9yZy9wcm9q
ZWN0L3RvbWxraXQvIgogTElDRU5TRSA9ICJNSVQiCiBMSUNfRklMRVNfQ0hLU1VNID0gImZpbGU6
Ly9MSUNFTlNFO21kNT0zMWFhYzBkYmMxYmFiZDI3OGQ1Mzg2ZGFkYjdmOGU4MiIKIAotU1JDX1VS
SVtzaGEyNTZzdW1dID0gIjgzZTMyNzU1YmExZDIwZDkzNDBiZDA2OWVlOTdlOWY2MjMyYmEyMzQ2
YjYzZmZjYmE0MjVkZTAxZjdlMzI3YTYiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiYjNjMzAyMGVj
MWE0YmQ0NjlkMTJlMzFmYjRkYTkzOGU3ZjZiYTc1OGNkYmVjM2ZkOTA0N2RiNjMxMjBlYWY4MSIK
IAogaW5oZXJpdCBweXBpIHB5dGhvbl9wb2V0cnlfY29yZSBwdGVzdC1weXRob24tcHl0ZXN0CiAK
LS0gCjIuNDcuMQoK

--===============3994546390832202141==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-tomlkit: PKGV changed from 0.15.2 [default] to 0.15.3 [default]
packages/x86-64-v3-poky-linux/python3-tomlkit: SRC_URI changed from "https://files.pythonhosted.org/packages/source/t/tomlkit/tomlkit-0.15.2.tar.gz" to "https://files.pythonhosted.org/packages/source/t/tomlkit/tomlkit-0.15.3.tar.gz"
packages/x86-64-v3-poky-linux/python3-tomlkit: PV changed from "0.15.2" to "0.15.3"
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit-dbg: PKGV changed from 0.15.2 [default] to 0.15.3 [default]
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit-dbg: PV changed from "0.15.2" to "0.15.3"
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit-dev: PKGV changed from 0.15.2 [default] to 0.15.3 [default]
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit-dev: PV changed from "0.15.2" to "0.15.3"
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit-doc: PKGV changed from 0.15.2 [default] to 0.15.3 [default]
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit-doc: PV changed from "0.15.2" to "0.15.3"
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit-locale: PKGV changed from 0.15.2 [default] to 0.15.3 [default]
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit-locale: PV changed from "0.15.2" to "0.15.3"
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit-ptest: FILELIST: added "/usr/lib/python3-tomlkit/ptest/tests/test_container_updates.py /usr/lib/python3-tomlkit/ptest/tests/test_array_appends.py /usr/lib/python3-tomlkit/ptest/tests/test_encoder_dispatch.py"
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit-ptest: PKGV changed from 0.15.2 [default] to 0.15.3 [default]
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit-ptest: PV changed from "0.15.2" to "0.15.3"
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit-ptest: PKGSIZE changed from 470383 to 504043 (+7%)
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit-src: PKGV changed from 0.15.2 [default] to 0.15.3 [default]
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit-src: PV changed from "0.15.2" to "0.15.3"
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit-staticdev: PKGV changed from 0.15.2 [default] to 0.15.3 [default]
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit-staticdev: PV changed from "0.15.2" to "0.15.3"
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit: FILELIST: directory renamed /usr/lib/python3.15/site-packages/tomlkit-0.15.2.dist-info/licenses -> /usr/lib/python3.15/site-packages/tomlkit-0.15.3.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/tomlkit-0.15.2.dist-info -> /usr/lib/python3.15/site-packages/tomlkit-0.15.3.dist-info
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit: PKGV changed from 0.15.2 [default] to 0.15.3 [default]
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit: PV changed from "0.15.2" to "0.15.3"
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit: PKGSIZE changed from 565502 to 590057 (+4%)
Changes to packages/x86-64-v3-poky-linux/python3-tomlkit (sysroot):
  /usr/lib/python3.15/site-packages/tomlkit-0.15.2.dist-info moved to /usr/lib/python3.15/site-packages/tomlkit-0.15.3.dist-info
Changes to packages/x86_64-linux/python3-tomlkit-native (sysroot):
  /usr/lib/python3.15/site-packages/tomlkit-0.15.2.dist-info moved to /usr/lib/python3.15/site-packages/tomlkit-0.15.3.dist-info

--===============3994546390832202141==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit-ptest: FILELIST: added "/usr/lib/python3-tomlkit/ptest/tests/test_array_appends.py /usr/lib/python3-tomlkit/ptest/tests/test_container_updates.py /usr/lib/python3-tomlkit/ptest/tests/test_encoder_dispatch.py"
packages/x86-64-v3-poky-linux/python3-tomlkit/python3-tomlkit: FILELIST: directory renamed /usr/lib/python3.15/site-packages/tomlkit-0.15.2.dist-info -> /usr/lib/python3.15/site-packages/tomlkit-0.15.3.dist-info, directory renamed /usr/lib/python3.15/site-packages/tomlkit-0.15.2.dist-info/licenses -> /usr/lib/python3.15/site-packages/tomlkit-0.15.3.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-tomlkit (sysroot):
  /usr/lib/python3.15/site-packages/tomlkit-0.15.2.dist-info moved to /usr/lib/python3.15/site-packages/tomlkit-0.15.3.dist-info
Changes to packages/x86_64-linux/python3-tomlkit-native (sysroot):
  /usr/lib/python3.15/site-packages/tomlkit-0.15.2.dist-info moved to /usr/lib/python3.15/site-packages/tomlkit-0.15.3.dist-info

--===============3994546390832202141==--
