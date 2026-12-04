Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3066.1796407244603859123
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=OOsmMUX8;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=V/WxpnmV;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a24237623f-a3511eb4-7757-4e23-8f0e-cc32a2858311-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407255;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=O7bnv3FuXPvMbzk/G7fHsYBGyd06gFgdz4F11J4m3lQ=;
	b=OOsmMUX812TCtWwEWfzhpPjJtWVrafzMHdtldGmQN8dLhSc6y/vp/HdeOI4mLEPx
	5XQPr1rrvwXahWNNEQRduodXco0mBtcSzokGBXM0Izp7W1xURxAIZ1UX33/q+Kw6FRm
	nSNItGMSfuFXYcfyp9Q8cUMRYJVRzYXyPCPZNW0o=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407255;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=O7bnv3FuXPvMbzk/G7fHsYBGyd06gFgdz4F11J4m3lQ=;
	b=V/WxpnmV4zMQMnpYb1rgM1C39Zd4QfHgD4Fg0PManI0iq/IY0zh5bZ0O9dZPH+Le
	ibnp9qIQ/sjtS4joN0tiWaRK7HWTCud/i7y+ZciHt05dJoDpe8pCVTzWZc1OdbCFEdj
	4KU/YDrscYRYigJwJj7XRRtwWRFo/ykrfLIuYhPI=
Content-Type: multipart/mixed; boundary="===============7507465918179857626=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ross Burton <ross.burton@arm.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] libical: upgrading to 4.0.8 SUCCEEDED
Message-ID: <010101a24237623f-a3511eb4-7757-4e23-8f0e-cc32a2858311-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:55 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:01:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252087

--===============7507465918179857626==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libical* to *4.0.8* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libical-upgrade-4.0.7-4.0.8.patch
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
From 2e49715af95a99c702f62161554fc819402999ad Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 17:53:54 +0000
Subject: [PATCH] libical: upgrade 4.0.7 -> 4.0.8

# Libical v4.0.7
## Overview

This is a patch release and is fully source and binary compatible with version
4.0.0.

[Note: the libicalvcard is a released as a *Technical Preview*. As such,
its API is not finalized and no source or binary compatibility is guaranteed
with that library in the 4.0.x series.]

## ReleaseNotes

- libicalvcard:
  - `vcardcomponent_clone()` and friends now deep-copy TEXTLIST values (e.g.
    NICKNAME, CATEGORIES)
    and structured parameters (JSCOMPS), and keep the property group. Previously
    the clone shared
    them with the original, so freeing both freed the same memory twice.
  - Fixed a use-after-free and a memory leak when converting a vCalendar
    procedure alarm (PALARM)
    whose attachment is a plain path name.
- libical:
  - Fix busy status of recurring events in `icalcomponent_foreach_recurrence()`.
  - Fix `icalvalue_decode_ical_string()` and
    `icallangbind_property_eval_string()` reading past
    the end of a string that ends in a backslash or a newline.
  - `icaltimezone_truncate_vtimezone()` no longer reads the RRULE after freeing
    it when the new
     DTSTART is within a year of UNTIL (RSCALE rules), and no longer uses an
     uninitialized onset
     when no RRULE occurrence falls before the window close.
  - Fix IMAGE and STRUCTURED-DATA given by URI (with or without VALUE=URI)
    parsing to a URI value,
    whose string `icalproperty_get_image()` and
    `icalproperty_get_structureddata()` then read as
    an icalattach pointer.
  - Fix use-after-free and double free in `icalcomponent_merge_component()` when
    both calendars
    have a VTIMEZONE with the same TZID. Every VTIMEZONE of the merged calendar
    is now merged,
    and a conflicting VTIMEZONE is added under a renamed TZID (e.g. "Zone1")
    that its events use.
  - Fix out-of-bounds access to the year days bitmask in the recurrence iterator
    when an RSCALE
    date falls outside the year (e.g. BYWEEKNO with a DTSTART before the
    calendar's epoch).
  - Fix `icalrecur_iterator_set_range()` for a reverse range on a rule without
    UNTIL, which
    started the iteration at year 0 instead of at 'from'.
  - Fix `icalparser_clean()` for proper reuse by resetting internal structure
    values and clearing
    the root component to avoid a use-after-free.
  - Behavior change: The typed icalvalue getters now check that the value type
    of the icalvalue
    uses the same union member as the expected value type of the getter, as the
    vcardvalue getters
    have done since version 4.0.6. If the type mismatches, then they return the
    zero value for the
    expected value type. The typed setters error with ICAL_BADARG_ERROR instead
    of overwriting a
    value held in another union member.
- libicalss:
  - Fix heap-buffer-overflow in `icalspanlist_as_freebusy_matrix()` for busy
    spans that start
    before or end after the spanlist. `icalspanlist_from_vfreebusy()` now sets
    the spanlist
    start/end from DTSTART/DTEND and marks FBTYPE=FREE periods as free (all
    others as busy).
- Buildsystem changes:
  - Fix CMake command target_link_libraries() to use all-keywords as required
    since CMake v4.4.4.
  - When cross-compiling, don't build/install ical-glib-src-generator w/o
    existing binary

Please see the
[CHANGELOG](https://github.com/libical/libical/blob/4.0/CHANGELOG.md) for more.

# Libical v4.0.8
## Overview

This is a patch release and is fully source and binary compatible with version
4.0.0.

Version 4.0.8 will likely be the last release in the 4.0.x series.
Version 4.1.0 is on our planning board for the next release.

[Note: the libicalvcard is a released as a *Technical Preview*. As such,
its API is not finalized and no source or binary compatibility is guaranteed
with that library in the 4.0.x series.]

## ReleaseNotes
- Built-in timezones updated to tzdata2026f.

- libicalvcard:
  - BDAY, ANNIVERSARY and DEATHDATE with a timestamp value, such as
    `19531015T231000Z`, were written
    with `VALUE=TIMESTAMP`. RFC 6350 does not allow TIMESTAMP for these
    properties, but a TIMESTAMP
    is a valid DATE-TIME value. The VALUE parameter is now omitted.
  - Various fixes for fuzzer issues (OOM and cpu time).

- libicalvcal:
  - Fix an out-of-bounds write when decoding a BASE64 value whose padding
    contains more than
    two `=` characters. The decoder computed the output length as `3 - pad`,
    which wrapped
    to a huge value when `pad` exceeded 3 and was then used as the size of a
    `memcpy`.
  - Reject a vCalendar RRULE/EXRULE interval of 0 or one that does not fit in a
    short.
    Such an interval was converted into an iCalendar RRULE that never advances,
    so expanding it
    (e.g. with `icalcomponent_foreach_recurrence()`) looped forever.
  - Fix an out-of-bounds read in the lexer. When a value folded across lines put
    a newline at the
    last slot of the lookahead ring buffer, `lexLookahead()` peeked at the next
    character with
    `lexB

[Changelog truncated as it exceeds 5000 characters;
the full changelog can be found in an attachment to the AUH email]
---
 .../libical/{libical_4.0.7.bb => libical_4.0.8.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/libical/{libical_4.0.7.bb => libical_4.0.8.bb} (96%)

diff --git a/meta/recipes-support/libical/libical_4.0.7.bb b/meta/recipes-support/libical/libical_4.0.8.bb
similarity index 96%
rename from meta/recipes-support/libical/libical_4.0.7.bb
rename to meta/recipes-support/libical/libical_4.0.8.bb
index cbfcb0675e..fcd49b176c 100644
--- a/meta/recipes-support/libical/libical_4.0.7.bb
+++ b/meta/recipes-support/libical/libical_4.0.8.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=6d9294493d031c817783b0400a126c89 \
 SECTION = "libs"
 
 SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/${BP}.tar.gz"
-SRC_URI[sha256sum] = "47c05bc96e41416578cf1803bb2ba3f8d292cb17d5ac2fca539dee922bae8a94"
+SRC_URI[sha256sum] = "cd486bb3ece8256c34f1a236e174992c66ecb46b592a65f3f55d24d49eb66a5d"
 
 inherit cmake pkgconfig gobject-introspection vala github-releases
 
-- 
2.47.1


--===============7507465918179857626==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libical-upgrade-4.0.7-4.0.8.patch"

RnJvbSAyZTQ5NzE1YWY5NWE5OWM3MDJmNjIxNjE1NTRmYzgxOTQwMjk5OWFkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNzo1Mzo1NCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGxp
YmljYWw6IHVwZ3JhZGUgNC4wLjcgLT4gNC4wLjgKCiMgTGliaWNhbCB2NC4wLjcKIyMgT3ZlcnZp
ZXcKClRoaXMgaXMgYSBwYXRjaCByZWxlYXNlIGFuZCBpcyBmdWxseSBzb3VyY2UgYW5kIGJpbmFy
eSBjb21wYXRpYmxlIHdpdGggdmVyc2lvbgo0LjAuMC4KCltOb3RlOiB0aGUgbGliaWNhbHZjYXJk
IGlzIGEgcmVsZWFzZWQgYXMgYSAqVGVjaG5pY2FsIFByZXZpZXcqLiBBcyBzdWNoLAppdHMgQVBJ
IGlzIG5vdCBmaW5hbGl6ZWQgYW5kIG5vIHNvdXJjZSBvciBiaW5hcnkgY29tcGF0aWJpbGl0eSBp
cyBndWFyYW50ZWVkCndpdGggdGhhdCBsaWJyYXJ5IGluIHRoZSA0LjAueCBzZXJpZXMuXQoKIyMg
UmVsZWFzZU5vdGVzCgotIGxpYmljYWx2Y2FyZDoKICAtIGB2Y2FyZGNvbXBvbmVudF9jbG9uZSgp
YCBhbmQgZnJpZW5kcyBub3cgZGVlcC1jb3B5IFRFWFRMSVNUIHZhbHVlcyAoZS5nLgogICAgTklD
S05BTUUsIENBVEVHT1JJRVMpCiAgICBhbmQgc3RydWN0dXJlZCBwYXJhbWV0ZXJzIChKU0NPTVBT
KSwgYW5kIGtlZXAgdGhlIHByb3BlcnR5IGdyb3VwLiBQcmV2aW91c2x5CiAgICB0aGUgY2xvbmUg
c2hhcmVkCiAgICB0aGVtIHdpdGggdGhlIG9yaWdpbmFsLCBzbyBmcmVlaW5nIGJvdGggZnJlZWQg
dGhlIHNhbWUgbWVtb3J5IHR3aWNlLgogIC0gRml4ZWQgYSB1c2UtYWZ0ZXItZnJlZSBhbmQgYSBt
ZW1vcnkgbGVhayB3aGVuIGNvbnZlcnRpbmcgYSB2Q2FsZW5kYXIKICAgIHByb2NlZHVyZSBhbGFy
bSAoUEFMQVJNKQogICAgd2hvc2UgYXR0YWNobWVudCBpcyBhIHBsYWluIHBhdGggbmFtZS4KLSBs
aWJpY2FsOgogIC0gRml4IGJ1c3kgc3RhdHVzIG9mIHJlY3VycmluZyBldmVudHMgaW4gYGljYWxj
b21wb25lbnRfZm9yZWFjaF9yZWN1cnJlbmNlKClgLgogIC0gRml4IGBpY2FsdmFsdWVfZGVjb2Rl
X2ljYWxfc3RyaW5nKClgIGFuZAogICAgYGljYWxsYW5nYmluZF9wcm9wZXJ0eV9ldmFsX3N0cmlu
ZygpYCByZWFkaW5nIHBhc3QKICAgIHRoZSBlbmQgb2YgYSBzdHJpbmcgdGhhdCBlbmRzIGluIGEg
YmFja3NsYXNoIG9yIGEgbmV3bGluZS4KICAtIGBpY2FsdGltZXpvbmVfdHJ1bmNhdGVfdnRpbWV6
b25lKClgIG5vIGxvbmdlciByZWFkcyB0aGUgUlJVTEUgYWZ0ZXIgZnJlZWluZwogICAgaXQgd2hl
biB0aGUgbmV3CiAgICAgRFRTVEFSVCBpcyB3aXRoaW4gYSB5ZWFyIG9mIFVOVElMIChSU0NBTEUg
cnVsZXMpLCBhbmQgbm8gbG9uZ2VyIHVzZXMgYW4KICAgICB1bmluaXRpYWxpemVkIG9uc2V0CiAg
ICAgd2hlbiBubyBSUlVMRSBvY2N1cnJlbmNlIGZhbGxzIGJlZm9yZSB0aGUgd2luZG93IGNsb3Nl
LgogIC0gRml4IElNQUdFIGFuZCBTVFJVQ1RVUkVELURBVEEgZ2l2ZW4gYnkgVVJJICh3aXRoIG9y
IHdpdGhvdXQgVkFMVUU9VVJJKQogICAgcGFyc2luZyB0byBhIFVSSSB2YWx1ZSwKICAgIHdob3Nl
IHN0cmluZyBgaWNhbHByb3BlcnR5X2dldF9pbWFnZSgpYCBhbmQKICAgIGBpY2FscHJvcGVydHlf
Z2V0X3N0cnVjdHVyZWRkYXRhKClgIHRoZW4gcmVhZCBhcwogICAgYW4gaWNhbGF0dGFjaCBwb2lu
dGVyLgogIC0gRml4IHVzZS1hZnRlci1mcmVlIGFuZCBkb3VibGUgZnJlZSBpbiBgaWNhbGNvbXBv
bmVudF9tZXJnZV9jb21wb25lbnQoKWAgd2hlbgogICAgYm90aCBjYWxlbmRhcnMKICAgIGhhdmUg
YSBWVElNRVpPTkUgd2l0aCB0aGUgc2FtZSBUWklELiBFdmVyeSBWVElNRVpPTkUgb2YgdGhlIG1l
cmdlZCBjYWxlbmRhcgogICAgaXMgbm93IG1lcmdlZCwKICAgIGFuZCBhIGNvbmZsaWN0aW5nIFZU
SU1FWk9ORSBpcyBhZGRlZCB1bmRlciBhIHJlbmFtZWQgVFpJRCAoZS5nLiAiWm9uZTEiKQogICAg
dGhhdCBpdHMgZXZlbnRzIHVzZS4KICAtIEZpeCBvdXQtb2YtYm91bmRzIGFjY2VzcyB0byB0aGUg
eWVhciBkYXlzIGJpdG1hc2sgaW4gdGhlIHJlY3VycmVuY2UgaXRlcmF0b3IKICAgIHdoZW4gYW4g
UlNDQUxFCiAgICBkYXRlIGZhbGxzIG91dHNpZGUgdGhlIHllYXIgKGUuZy4gQllXRUVLTk8gd2l0
aCBhIERUU1RBUlQgYmVmb3JlIHRoZQogICAgY2FsZW5kYXIncyBlcG9jaCkuCiAgLSBGaXggYGlj
YWxyZWN1cl9pdGVyYXRvcl9zZXRfcmFuZ2UoKWAgZm9yIGEgcmV2ZXJzZSByYW5nZSBvbiBhIHJ1
bGUgd2l0aG91dAogICAgVU5USUwsIHdoaWNoCiAgICBzdGFydGVkIHRoZSBpdGVyYXRpb24gYXQg
eWVhciAwIGluc3RlYWQgb2YgYXQgJ2Zyb20nLgogIC0gRml4IGBpY2FscGFyc2VyX2NsZWFuKClg
IGZvciBwcm9wZXIgcmV1c2UgYnkgcmVzZXR0aW5nIGludGVybmFsIHN0cnVjdHVyZQogICAgdmFs
dWVzIGFuZCBjbGVhcmluZwogICAgdGhlIHJvb3QgY29tcG9uZW50IHRvIGF2b2lkIGEgdXNlLWFm
dGVyLWZyZWUuCiAgLSBCZWhhdmlvciBjaGFuZ2U6IFRoZSB0eXBlZCBpY2FsdmFsdWUgZ2V0dGVy
cyBub3cgY2hlY2sgdGhhdCB0aGUgdmFsdWUgdHlwZQogICAgb2YgdGhlIGljYWx2YWx1ZQogICAg
dXNlcyB0aGUgc2FtZSB1bmlvbiBtZW1iZXIgYXMgdGhlIGV4cGVjdGVkIHZhbHVlIHR5cGUgb2Yg
dGhlIGdldHRlciwgYXMgdGhlCiAgICB2Y2FyZHZhbHVlIGdldHRlcnMKICAgIGhhdmUgZG9uZSBz
aW5jZSB2ZXJzaW9uIDQuMC42LiBJZiB0aGUgdHlwZSBtaXNtYXRjaGVzLCB0aGVuIHRoZXkgcmV0
dXJuIHRoZQogICAgemVybyB2YWx1ZSBmb3IgdGhlCiAgICBleHBlY3RlZCB2YWx1ZSB0eXBlLiBU
aGUgdHlwZWQgc2V0dGVycyBlcnJvciB3aXRoIElDQUxfQkFEQVJHX0VSUk9SIGluc3RlYWQKICAg
IG9mIG92ZXJ3cml0aW5nIGEKICAgIHZhbHVlIGhlbGQgaW4gYW5vdGhlciB1bmlvbiBtZW1iZXIu
Ci0gbGliaWNhbHNzOgogIC0gRml4IGhlYXAtYnVmZmVyLW92ZXJmbG93IGluIGBpY2Fsc3Bhbmxp
c3RfYXNfZnJlZWJ1c3lfbWF0cml4KClgIGZvciBidXN5CiAgICBzcGFucyB0aGF0IHN0YXJ0CiAg
ICBiZWZvcmUgb3IgZW5kIGFmdGVyIHRoZSBzcGFubGlzdC4gYGljYWxzcGFubGlzdF9mcm9tX3Zm
cmVlYnVzeSgpYCBub3cgc2V0cwogICAgdGhlIHNwYW5saXN0CiAgICBzdGFydC9lbmQgZnJvbSBE
VFNUQVJUL0RURU5EIGFuZCBtYXJrcyBGQlRZUEU9RlJFRSBwZXJpb2RzIGFzIGZyZWUgKGFsbAog
ICAgb3RoZXJzIGFzIGJ1c3kpLgotIEJ1aWxkc3lzdGVtIGNoYW5nZXM6CiAgLSBGaXggQ01ha2Ug
Y29tbWFuZCB0YXJnZXRfbGlua19saWJyYXJpZXMoKSB0byB1c2UgYWxsLWtleXdvcmRzIGFzIHJl
cXVpcmVkCiAgICBzaW5jZSBDTWFrZSB2NC40LjQuCiAgLSBXaGVuIGNyb3NzLWNvbXBpbGluZywg
ZG9uJ3QgYnVpbGQvaW5zdGFsbCBpY2FsLWdsaWItc3JjLWdlbmVyYXRvciB3L28KICAgIGV4aXN0
aW5nIGJpbmFyeQoKUGxlYXNlIHNlZSB0aGUKW0NIQU5HRUxPR10oaHR0cHM6Ly9naXRodWIuY29t
L2xpYmljYWwvbGliaWNhbC9ibG9iLzQuMC9DSEFOR0VMT0cubWQpIGZvciBtb3JlLgoKIyBMaWJp
Y2FsIHY0LjAuOAojIyBPdmVydmlldwoKVGhpcyBpcyBhIHBhdGNoIHJlbGVhc2UgYW5kIGlzIGZ1
bGx5IHNvdXJjZSBhbmQgYmluYXJ5IGNvbXBhdGlibGUgd2l0aCB2ZXJzaW9uCjQuMC4wLgoKVmVy
c2lvbiA0LjAuOCB3aWxsIGxpa2VseSBiZSB0aGUgbGFzdCByZWxlYXNlIGluIHRoZSA0LjAueCBz
ZXJpZXMuClZlcnNpb24gNC4xLjAgaXMgb24gb3VyIHBsYW5uaW5nIGJvYXJkIGZvciB0aGUgbmV4
dCByZWxlYXNlLgoKW05vdGU6IHRoZSBsaWJpY2FsdmNhcmQgaXMgYSByZWxlYXNlZCBhcyBhICpU
ZWNobmljYWwgUHJldmlldyouIEFzIHN1Y2gsCml0cyBBUEkgaXMgbm90IGZpbmFsaXplZCBhbmQg
bm8gc291cmNlIG9yIGJpbmFyeSBjb21wYXRpYmlsaXR5IGlzIGd1YXJhbnRlZWQKd2l0aCB0aGF0
IGxpYnJhcnkgaW4gdGhlIDQuMC54IHNlcmllcy5dCgojIyBSZWxlYXNlTm90ZXMKLSBCdWlsdC1p
biB0aW1lem9uZXMgdXBkYXRlZCB0byB0emRhdGEyMDI2Zi4KCi0gbGliaWNhbHZjYXJkOgogIC0g
QkRBWSwgQU5OSVZFUlNBUlkgYW5kIERFQVRIREFURSB3aXRoIGEgdGltZXN0YW1wIHZhbHVlLCBz
dWNoIGFzCiAgICBgMTk1MzEwMTVUMjMxMDAwWmAsIHdlcmUgd3JpdHRlbgogICAgd2l0aCBgVkFM
VUU9VElNRVNUQU1QYC4gUkZDIDYzNTAgZG9lcyBub3QgYWxsb3cgVElNRVNUQU1QIGZvciB0aGVz
ZQogICAgcHJvcGVydGllcywgYnV0IGEgVElNRVNUQU1QCiAgICBpcyBhIHZhbGlkIERBVEUtVElN
RSB2YWx1ZS4gVGhlIFZBTFVFIHBhcmFtZXRlciBpcyBub3cgb21pdHRlZC4KICAtIFZhcmlvdXMg
Zml4ZXMgZm9yIGZ1enplciBpc3N1ZXMgKE9PTSBhbmQgY3B1IHRpbWUpLgoKLSBsaWJpY2FsdmNh
bDoKICAtIEZpeCBhbiBvdXQtb2YtYm91bmRzIHdyaXRlIHdoZW4gZGVjb2RpbmcgYSBCQVNFNjQg
dmFsdWUgd2hvc2UgcGFkZGluZwogICAgY29udGFpbnMgbW9yZSB0aGFuCiAgICB0d28gYD1gIGNo
YXJhY3RlcnMuIFRoZSBkZWNvZGVyIGNvbXB1dGVkIHRoZSBvdXRwdXQgbGVuZ3RoIGFzIGAzIC0g
cGFkYCwKICAgIHdoaWNoIHdyYXBwZWQKICAgIHRvIGEgaHVnZSB2YWx1ZSB3aGVuIGBwYWRgIGV4
Y2VlZGVkIDMgYW5kIHdhcyB0aGVuIHVzZWQgYXMgdGhlIHNpemUgb2YgYQogICAgYG1lbWNweWAu
CiAgLSBSZWplY3QgYSB2Q2FsZW5kYXIgUlJVTEUvRVhSVUxFIGludGVydmFsIG9mIDAgb3Igb25l
IHRoYXQgZG9lcyBub3QgZml0IGluIGEKICAgIHNob3J0LgogICAgU3VjaCBhbiBpbnRlcnZhbCB3
YXMgY29udmVydGVkIGludG8gYW4gaUNhbGVuZGFyIFJSVUxFIHRoYXQgbmV2ZXIgYWR2YW5jZXMs
CiAgICBzbyBleHBhbmRpbmcgaXQKICAgIChlLmcuIHdpdGggYGljYWxjb21wb25lbnRfZm9yZWFj
aF9yZWN1cnJlbmNlKClgKSBsb29wZWQgZm9yZXZlci4KICAtIEZpeCBhbiBvdXQtb2YtYm91bmRz
IHJlYWQgaW4gdGhlIGxleGVyLiBXaGVuIGEgdmFsdWUgZm9sZGVkIGFjcm9zcyBsaW5lcyBwdXQK
ICAgIGEgbmV3bGluZSBhdCB0aGUKICAgIGxhc3Qgc2xvdCBvZiB0aGUgbG9va2FoZWFkIHJpbmcg
YnVmZmVyLCBgbGV4TG9va2FoZWFkKClgIHBlZWtlZCBhdCB0aGUgbmV4dAogICAgY2hhcmFjdGVy
IHdpdGgKICAgIGBsZXhCCgpbQ2hhbmdlbG9nIHRydW5jYXRlZCBhcyBpdCBleGNlZWRzIDUwMDAg
Y2hhcmFjdGVyczsKdGhlIGZ1bGwgY2hhbmdlbG9nIGNhbiBiZSBmb3VuZCBpbiBhbiBhdHRhY2ht
ZW50IHRvIHRoZSBBVUggZW1haWxdCi0tLQogLi4uL2xpYmljYWwve2xpYmljYWxfNC4wLjcuYmIg
PT4gbGliaWNhbF80LjAuOC5iYn0gICAgICAgICAgICAgIHwgMiArLQogMSBmaWxlIGNoYW5nZWQs
IDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLXN1cHBv
cnQvbGliaWNhbC97bGliaWNhbF80LjAuNy5iYiA9PiBsaWJpY2FsXzQuMC44LmJifSAoOTYlKQoK
ZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmljYWwvbGliaWNhbF80LjAuNy5i
YiBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmljYWwvbGliaWNhbF80LjAuOC5iYgpzaW1pbGFy
aXR5IGluZGV4IDk2JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJpY2FsL2xp
YmljYWxfNC4wLjcuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmljYWwvbGli
aWNhbF80LjAuOC5iYgppbmRleCBjYmZjYjA2NzVlLi5mY2Q0OWIxNzZjIDEwMDY0NAotLS0gYS9t
ZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJpY2FsL2xpYmljYWxfNC4wLjcuYmIKKysrIGIvbWV0YS9y
ZWNpcGVzLXN1cHBvcnQvbGliaWNhbC9saWJpY2FsXzQuMC44LmJiCkBAIC0xMSw3ICsxMSw3IEBA
IExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTovL0xJQ0VOU0UudHh0O21kNT02ZDkyOTQ0OTNkMDMx
YzgxNzc4M2IwNDAwYTEyNmM4OSBcCiBTRUNUSU9OID0gImxpYnMiCiAKIFNSQ19VUkkgPSAiJHtH
SVRIVUJfQkFTRV9VUkl9L2Rvd25sb2FkL3Yke1BWfS8ke0JQfS50YXIuZ3oiCi1TUkNfVVJJW3No
YTI1NnN1bV0gPSAiNDdjMDViYzk2ZTQxNDE2NTc4Y2YxODAzYmIyYmEzZjhkMjkyY2IxN2Q1YWMy
ZmNhNTM5ZGVlOTIyYmFlOGE5NCIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICJjZDQ4NmJiM2VjZTgy
NTZjMzRmMWEyMzZlMTc0OTkyYzY2ZWNiNDZiNTkyYTY1ZjNmNTVkMjRkNDllYjY2YTVkIgogCiBp
bmhlcml0IGNtYWtlIHBrZ2NvbmZpZyBnb2JqZWN0LWludHJvc3BlY3Rpb24gdmFsYSBnaXRodWIt
cmVsZWFzZXMKIAotLSAKMi40Ny4xCgo=

--===============7507465918179857626==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libical-changelog.txt"

# Libical v4.0.7
## Overview

This is a patch release and is fully source and binary compatible with version
4.0.0.

[Note: the libicalvcard is a released as a *Technical Preview*. As such,
its API is not finalized and no source or binary compatibility is guaranteed
with that library in the 4.0.x series.]

## ReleaseNotes

- libicalvcard:
  - `vcardcomponent_clone()` and friends now deep-copy TEXTLIST values (e.g.
    NICKNAME, CATEGORIES)
    and structured parameters (JSCOMPS), and keep the property group. Previously
    the clone shared
    them with the original, so freeing both freed the same memory twice.
  - Fixed a use-after-free and a memory leak when converting a vCalendar
    procedure alarm (PALARM)
    whose attachment is a plain path name.
- libical:
  - Fix busy status of recurring events in `icalcomponent_foreach_recurrence()`.
  - Fix `icalvalue_decode_ical_string()` and
    `icallangbind_property_eval_string()` reading past
    the end of a string that ends in a backslash or a newline.
  - `icaltimezone_truncate_vtimezone()` no longer reads the RRULE after freeing
    it when the new
     DTSTART is within a year of UNTIL (RSCALE rules), and no longer uses an
     uninitialized onset
     when no RRULE occurrence falls before the window close.
  - Fix IMAGE and STRUCTURED-DATA given by URI (with or without VALUE=URI)
    parsing to a URI value,
    whose string `icalproperty_get_image()` and
    `icalproperty_get_structureddata()` then read as
    an icalattach pointer.
  - Fix use-after-free and double free in `icalcomponent_merge_component()` when
    both calendars
    have a VTIMEZONE with the same TZID. Every VTIMEZONE of the merged calendar
    is now merged,
    and a conflicting VTIMEZONE is added under a renamed TZID (e.g. "Zone1")
    that its events use.
  - Fix out-of-bounds access to the year days bitmask in the recurrence iterator
    when an RSCALE
    date falls outside the year (e.g. BYWEEKNO with a DTSTART before the
    calendar's epoch).
  - Fix `icalrecur_iterator_set_range()` for a reverse range on a rule without
    UNTIL, which
    started the iteration at year 0 instead of at 'from'.
  - Fix `icalparser_clean()` for proper reuse by resetting internal structure
    values and clearing
    the root component to avoid a use-after-free.
  - Behavior change: The typed icalvalue getters now check that the value type
    of the icalvalue
    uses the same union member as the expected value type of the getter, as the
    vcardvalue getters
    have done since version 4.0.6. If the type mismatches, then they return the
    zero value for the
    expected value type. The typed setters error with ICAL_BADARG_ERROR instead
    of overwriting a
    value held in another union member.
- libicalss:
  - Fix heap-buffer-overflow in `icalspanlist_as_freebusy_matrix()` for busy
    spans that start
    before or end after the spanlist. `icalspanlist_from_vfreebusy()` now sets
    the spanlist
    start/end from DTSTART/DTEND and marks FBTYPE=FREE periods as free (all
    others as busy).
- Buildsystem changes:
  - Fix CMake command target_link_libraries() to use all-keywords as required
    since CMake v4.4.4.
  - When cross-compiling, don't build/install ical-glib-src-generator w/o
    existing binary

Please see the
[CHANGELOG](https://github.com/libical/libical/blob/4.0/CHANGELOG.md) for more.

# Libical v4.0.8
## Overview

This is a patch release and is fully source and binary compatible with version
4.0.0.

Version 4.0.8 will likely be the last release in the 4.0.x series.
Version 4.1.0 is on our planning board for the next release.

[Note: the libicalvcard is a released as a *Technical Preview*. As such,
its API is not finalized and no source or binary compatibility is guaranteed
with that library in the 4.0.x series.]

## ReleaseNotes
- Built-in timezones updated to tzdata2026f.

- libicalvcard:
  - BDAY, ANNIVERSARY and DEATHDATE with a timestamp value, such as
    `19531015T231000Z`, were written
    with `VALUE=TIMESTAMP`. RFC 6350 does not allow TIMESTAMP for these
    properties, but a TIMESTAMP
    is a valid DATE-TIME value. The VALUE parameter is now omitted.
  - Various fixes for fuzzer issues (OOM and cpu time).

- libicalvcal:
  - Fix an out-of-bounds write when decoding a BASE64 value whose padding
    contains more than
    two `=` characters. The decoder computed the output length as `3 - pad`,
    which wrapped
    to a huge value when `pad` exceeded 3 and was then used as the size of a
    `memcpy`.
  - Reject a vCalendar RRULE/EXRULE interval of 0 or one that does not fit in a
    short.
    Such an interval was converted into an iCalendar RRULE that never advances,
    so expanding it
    (e.g. with `icalcomponent_foreach_recurrence()`) looped forever.
  - Fix an out-of-bounds read in the lexer. When a value folded across lines put
    a newline at the
    last slot of the lookahead ring buffer, `lexLookahead()` peeked at the next
    character with
    `lexBuf.buf[lexBuf.getPtr+1]` without wrapping the index, reading one
    element
    past the buffer. The sibling carriage-return branch already wrapped with `%
    MAX_LEX_LOOKAHEAD`.
  - Fix an endless loop with unbounded memory growth when parsing a QUOTED-
    PRINTABLE value with
    an `=` that is not followed by two hex digits, or a BASE64 or QUOTED-
    PRINTABLE value that runs
    to the end of the input. A bare `=` is now kept as is.

- libical:
  - A UID can no longer contain non-printable characters.
  - Fix unbounded recursion when parsing too many (100 or more) nested
    components
  - Reject a timezone location containing a `..` path component or an absolute
    path when resolving
    a VTIMEZONE TZID to a file under the zone directory (builds that read on-
    disk zoneinfo rather
    than the builtin data). A crafted TZID such as `../../some/file` could
    otherwise make
    `icaltimezone_fetch_timezone()` open a file outside the configured zone
    directory.
  - Drop CR and LF when writing values that are output without escaping (URI,
    CAL-ADDRESS, ATTACH URLs
    and enum x-values). A vCal quoted-printable value could decode to a line
    break that
    was written out verbatim, ending the content line early and injecting
    another property.
  - In builds with ICU, recurrences with a DAILY or longer frequency no longer
    move to a later time
    of day after an occurrence or DTSTART falls in a DST gap. For example, a
    weekly 02:30 Europe/Berlin
    event returned 03:30 for the week after the spring change too.
  - Fix `BYWEEKNO` with `BYDAY` at the ends of the week-numbering year. The last
    days of the last
    week were dropped when week 1 starts after January 1, days of the next
    year's week 1 were added
    (e.g. a 53rd week in a 52-week year), and with a WKST other than Monday the
    number of weeks in the
    year, and so negative `BYWEEKNO` values, followed ISO weeks.
  - Fix `RSCALE SKIP:` dates moved into another month are dropped when BYDAY is
    present. Also covers
    dates moved backward across a month boundary.
  - Fix heap-buffer-overflow read in `icalrecur_iterator_prev()` after the
    iteration of an HOURLY,
    MINUTELY or SECONDLY rule with a matching BYHOUR, BYMINUTE or BYSECOND
    reached the last supported
    year, which left the BY index past the end of the BY data.
  - `icalrecur_iterator_new()` rejects a SECONDLY, MINUTELY or HOURLY rule with
    a DATE DTSTART.
    Such a rule never advanced past DTSTART, so
    `icalcomponent_foreach_recurrence()` looped
    forever on e.g. `DTSTART;VALUE=DATE:20260101` with `RRULE:FREQ=HOURLY`, and
    `icalrecur_iterator_prev()` hung.
  - `FREQ=WEEKLY` recurrences with `INTERVAL` greater than 1 and a WKST other
    than Sunday (including
    the default Monday) now count weeks from the week that contains DTSTART when
    DTSTART is not the
    first BYDAY day of its week. For example, `FREQ=WEEKLY;INTERVAL=2;BYDAY=SU`
    with a Tuesday DTSTART
    used to skip the first Sunday and put every occurrence in the other weeks.
  - Various fixes for fuzzer issues (OOM and cputime).

- Buildsystem changes:
  - Generate export headers with CMake, fixing Windows static linking without
    requiring consumers
    to define `LIBICAL_*_STATIC_DEFINE`.
  - Give ical_cxx and ical_glib and icalss_cxx their own export macros to
    distinguish their symbols
    from those imported from the underlying libraries.

Please see the
[CHANGELOG](https://github.com/libical/libical/blob/4.0/CHANGELOG.md) for more.

--===============7507465918179857626==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libical: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/libical: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/libical: SRC_URI changed from "https://github.com/libical/libical/releases//download/v4.0.7/libical-4.0.7.tar.gz" to "https://github.com/libical/libical/releases//download/v4.0.8/libical-4.0.8.tar.gz"
packages/x86-64-v3-poky-linux/libical/libical-dbg: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/libical/libical-dbg: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/libical/libical-dbg: FILELIST: removed "/usr/lib/.debug/libicalvcard.so.4.0.7 /usr/lib/.debug/libicalss_cxx.so.4.0.7 /usr/lib/.debug/libical-glib.so.4.0.7 /usr/lib/.debug/libicalss.so.4.0.7 /usr/lib/.debug/libical.so.4.0.7 /usr/lib/.debug/libicalvcal.so.4.0.7 /usr/lib/.debug/libical_cxx.so.4.0.7", added "/usr/lib/.debug/libicalss.so.4.0.8 /usr/lib/.debug/libical-glib.so.4.0.8 /usr/lib/.debug/libicalvcard.so.4.0.8 /usr/lib/.debug/libicalss_cxx.so.4.0.8 /usr/lib/.debug/libical_cxx.so.4.0.8 /usr/lib/.debug/libicalvcal.so.4.0.8 /usr/lib/.debug/libical.so.4.0.8"
packages/x86-64-v3-poky-linux/libical/libical-dbg: PKGSIZE changed from 5057296 to 5066768 (+0%)
packages/x86-64-v3-poky-linux/libical/libical-dev: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/libical/libical-dev: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/libical/libical-dev: FILELIST: added "/usr/include/libical-glib/libical_glib_export.h /usr/include/libical/libical_ical_cxx_export.h /usr/include/libical/libical_icalss_cxx_export.h"
packages/x86-64-v3-poky-linux/libical/libical-dev: PKGSIZE changed from 4524210 to 4529916 (+0%)
packages/x86-64-v3-poky-linux/libical/libical-doc: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/libical/libical-doc: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/libical/libical-locale: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/libical/libical-locale: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/libical/libical-src: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/libical/libical-src: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/libical/libical-src: FILELIST: directory renamed /usr/src/debug/libical/4.0.7/src/libical-glib -> /usr/src/debug/libical/4.0.8/src/libical-glib, directory renamed /usr/src/debug/libical/4.0.7 -> /usr/src/debug/libical/4.0.8, directory renamed /usr/src/debug/libical/4.0.7/src/libicalss -> /usr/src/debug/libical/4.0.8/src/libicalss, directory renamed /usr/src/debug/libical/4.0.7/src/libicalvcard -> /usr/src/debug/libical/4.0.8/src/libicalvcard, directory renamed /usr/src/debug/libical/4.0.7/src/libical -> /usr/src/debug/libical/4.0.8/src/libical, directory renamed /usr/src/debug/libical/4.0.7/src/libicalvcal -> /usr/src/debug/libical/4.0.8/src/libicalvcal
packages/x86-64-v3-poky-linux/libical/libical-src: PKGSIZE changed from 4453467 to 4462633 (+0%)
packages/x86-64-v3-poky-linux/libical/libical-staticdev: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/libical/libical-staticdev: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/libical/libical: PKGV changed from 4.0.7 [default] to 4.0.8 [default]
packages/x86-64-v3-poky-linux/libical/libical: PV changed from "4.0.7" to "4.0.8"
packages/x86-64-v3-poky-linux/libical/libical: FILELIST: removed "/usr/lib/libical-glib.so.4.0.7 /usr/lib/libical_cxx.so.4.0.7 /usr/lib/libicalss_cxx.so.4.0.7 /usr/lib/libical.so.4.0.7 /usr/lib/libicalvcard.so.4.0.7 /usr/lib/libicalss.so.4.0.7 /usr/lib/libicalvcal.so.4.0.7", added "/usr/lib/libicalvcard.so.4.0.8 /usr/lib/libical.so.4.0.8 /usr/lib/libical_cxx.so.4.0.8 /usr/lib/libicalss_cxx.so.4.0.8 /usr/lib/libical-glib.so.4.0.8 /usr/lib/libicalvcal.so.4.0.8 /usr/lib/libicalss.so.4.0.8"
Changes to packages/x86-64-v3-poky-linux/libical (sysroot):
  /usr/lib/libical_cxx.so.4.0 changed symlink target from libical_cxx.so.4.0.7 to libical_cxx.so.4.0.8
  /usr/lib/libical-glib.so.4.0 changed symlink target from libical-glib.so.4.0.7 to libical-glib.so.4.0.8
  /usr/lib/libical.so.4.0 changed symlink target from libical.so.4.0.7 to libical.so.4.0.8
  /usr/lib/libicalss_cxx.so.4.0 changed symlink target from libicalss_cxx.so.4.0.7 to libicalss_cxx.so.4.0.8
  /usr/lib/libicalss.so.4.0 changed symlink target from libicalss.so.4.0.7 to libicalss.so.4.0.8
  /usr/lib/libicalvcal.so.4.0 changed symlink target from libicalvcal.so.4.0.7 to libicalvcal.so.4.0.8
  /usr/lib/libicalvcard.so.4.0 changed symlink target from libicalvcard.so.4.0.7 to libicalvcard.so.4.0.8
  /usr/lib/libical_cxx.so.4.0.7 moved to /usr/lib/libical_cxx.so.4.0.8
  /usr/lib/libical-glib.so.4.0.7 moved to /usr/lib/libical-glib.so.4.0.8
  /usr/lib/libical.so.4.0.7 moved to /usr/lib/libical.so.4.0.8
  /usr/lib/libicalss_cxx.so.4.0.7 moved to /usr/lib/libicalss_cxx.so.4.0.8
  /usr/lib/libicalss.so.4.0.7 moved to /usr/lib/libicalss.so.4.0.8
  /usr/lib/libicalvcal.so.4.0.7 moved to /usr/lib/libicalvcal.so.4.0.8
  /usr/lib/libicalvcard.so.4.0.7 moved to /usr/lib/libicalvcard.so.4.0.8
  /usr/include/libical-glib/libical_glib_export.h was added
  /usr/include/libical/libical_ical_cxx_export.h was added
  /usr/include/libical/libical_icalss_cxx_export.h was added
Changes to packages/x86_64-linux/libical-native (sysroot):
  /usr/lib/libical_cxx.so.4.0 changed symlink target from libical_cxx.so.4.0.7 to libical_cxx.so.4.0.8
  /usr/lib/libical-glib.so.4.0 changed symlink target from libical-glib.so.4.0.7 to libical-glib.so.4.0.8
  /usr/lib/libical.so.4.0 changed symlink target from libical.so.4.0.7 to libical.so.4.0.8
  /usr/lib/libicalss_cxx.so.4.0 changed symlink target from libicalss_cxx.so.4.0.7 to libicalss_cxx.so.4.0.8
  /usr/lib/libicalss.so.4.0 changed symlink target from libicalss.so.4.0.7 to libicalss.so.4.0.8
  /usr/lib/libicalvcal.so.4.0 changed symlink target from libicalvcal.so.4.0.7 to libicalvcal.so.4.0.8
  /usr/lib/libicalvcard.so.4.0 changed symlink target from libicalvcard.so.4.0.7 to libicalvcard.so.4.0.8
  /usr/lib/libical_cxx.so.4.0.7 moved to /usr/lib/libical_cxx.so.4.0.8
  /usr/lib/libical-glib.so.4.0.7 moved to /usr/lib/libical-glib.so.4.0.8
  /usr/lib/libical.so.4.0.7 moved to /usr/lib/libical.so.4.0.8
  /usr/lib/libicalss_cxx.so.4.0.7 moved to /usr/lib/libicalss_cxx.so.4.0.8
  /usr/lib/libicalss.so.4.0.7 moved to /usr/lib/libicalss.so.4.0.8
  /usr/lib/libicalvcal.so.4.0.7 moved to /usr/lib/libicalvcal.so.4.0.8
  /usr/lib/libicalvcard.so.4.0.7 moved to /usr/lib/libicalvcard.so.4.0.8
  /usr/include/libical-glib/libical_glib_export.h was added
  /usr/include/libical/libical_ical_cxx_export.h was added
  /usr/include/libical/libical_icalss_cxx_export.h was added

--===============7507465918179857626==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libical/libical-dev: FILELIST: added "/usr/include/libical/libical_icalss_cxx_export.h /usr/include/libical-glib/libical_glib_export.h /usr/include/libical/libical_ical_cxx_export.h"
packages/x86-64-v3-poky-linux/libical/libical: FILELIST: removed "/usr/lib/libical.so.4.0.7 /usr/lib/libical-glib.so.4.0.7 /usr/lib/libical_cxx.so.4.0.7 /usr/lib/libicalvcal.so.4.0.7 /usr/lib/libicalvcard.so.4.0.7 /usr/lib/libicalss_cxx.so.4.0.7 /usr/lib/libicalss.so.4.0.7", added "/usr/lib/libical_cxx.so.4.0.8 /usr/lib/libical-glib.so.4.0.8 /usr/lib/libical.so.4.0.8 /usr/lib/libicalss.so.4.0.8 /usr/lib/libicalss_cxx.so.4.0.8 /usr/lib/libicalvcard.so.4.0.8 /usr/lib/libicalvcal.so.4.0.8"
Changes to packages/x86-64-v3-poky-linux/libical (sysroot):
  /usr/lib/libical_cxx.so.4.0 changed symlink target from libical_cxx.so.4.0.7 to libical_cxx.so.4.0.8
  /usr/lib/libical-glib.so.4.0 changed symlink target from libical-glib.so.4.0.7 to libical-glib.so.4.0.8
  /usr/lib/libical.so.4.0 changed symlink target from libical.so.4.0.7 to libical.so.4.0.8
  /usr/lib/libicalss_cxx.so.4.0 changed symlink target from libicalss_cxx.so.4.0.7 to libicalss_cxx.so.4.0.8
  /usr/lib/libicalss.so.4.0 changed symlink target from libicalss.so.4.0.7 to libicalss.so.4.0.8
  /usr/lib/libicalvcal.so.4.0 changed symlink target from libicalvcal.so.4.0.7 to libicalvcal.so.4.0.8
  /usr/lib/libicalvcard.so.4.0 changed symlink target from libicalvcard.so.4.0.7 to libicalvcard.so.4.0.8
  /usr/lib/libical_cxx.so.4.0.7 moved to /usr/lib/libical_cxx.so.4.0.8
  /usr/lib/libical-glib.so.4.0.7 moved to /usr/lib/libical-glib.so.4.0.8
  /usr/lib/libical.so.4.0.7 moved to /usr/lib/libical.so.4.0.8
  /usr/lib/libicalss_cxx.so.4.0.7 moved to /usr/lib/libicalss_cxx.so.4.0.8
  /usr/lib/libicalss.so.4.0.7 moved to /usr/lib/libicalss.so.4.0.8
  /usr/lib/libicalvcal.so.4.0.7 moved to /usr/lib/libicalvcal.so.4.0.8
  /usr/lib/libicalvcard.so.4.0.7 moved to /usr/lib/libicalvcard.so.4.0.8
  /usr/include/libical-glib/libical_glib_export.h was added
  /usr/include/libical/libical_ical_cxx_export.h was added
  /usr/include/libical/libical_icalss_cxx_export.h was added
Changes to packages/x86_64-linux/libical-native (sysroot):
  /usr/lib/libical_cxx.so.4.0 changed symlink target from libical_cxx.so.4.0.7 to libical_cxx.so.4.0.8
  /usr/lib/libical-glib.so.4.0 changed symlink target from libical-glib.so.4.0.7 to libical-glib.so.4.0.8
  /usr/lib/libical.so.4.0 changed symlink target from libical.so.4.0.7 to libical.so.4.0.8
  /usr/lib/libicalss_cxx.so.4.0 changed symlink target from libicalss_cxx.so.4.0.7 to libicalss_cxx.so.4.0.8
  /usr/lib/libicalss.so.4.0 changed symlink target from libicalss.so.4.0.7 to libicalss.so.4.0.8
  /usr/lib/libicalvcal.so.4.0 changed symlink target from libicalvcal.so.4.0.7 to libicalvcal.so.4.0.8
  /usr/lib/libicalvcard.so.4.0 changed symlink target from libicalvcard.so.4.0.7 to libicalvcard.so.4.0.8
  /usr/lib/libical_cxx.so.4.0.7 moved to /usr/lib/libical_cxx.so.4.0.8
  /usr/lib/libical-glib.so.4.0.7 moved to /usr/lib/libical-glib.so.4.0.8
  /usr/lib/libical.so.4.0.7 moved to /usr/lib/libical.so.4.0.8
  /usr/lib/libicalss_cxx.so.4.0.7 moved to /usr/lib/libicalss_cxx.so.4.0.8
  /usr/lib/libicalss.so.4.0.7 moved to /usr/lib/libicalss.so.4.0.8
  /usr/lib/libicalvcal.so.4.0.7 moved to /usr/lib/libicalvcal.so.4.0.8
  /usr/lib/libicalvcard.so.4.0.7 moved to /usr/lib/libicalvcard.so.4.0.8
  /usr/include/libical-glib/libical_glib_export.h was added
  /usr/include/libical/libical_ical_cxx_export.h was added
  /usr/include/libical/libical_icalss_cxx_export.h was added

--===============7507465918179857626==--
