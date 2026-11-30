Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26506.1796015804679175035
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 21:16:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=fWiqmvQr;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=4bn4P5KG;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a22ae24d4c-c3af4d7c-b28d-4117-9d8f-16f86279e668-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796015803;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=5QUSpsHD2ocMXUY+swF1KZgwGkJfhgwuKJzdxhZ5A+M=;
	b=fWiqmvQrDSBDNcz+9Ur/aMLZXH3P1B/5xprr2N9za7NWlr4OTZyqmb+OAfsFA7Z2
	NhoFx1s85mDSz+IMs03jrgI++upxePmSv0em3CB4vjd9cIzK7mT6ctd87cfGhIbu7B4
	x6MlUn9H+5lFNxYV3ZmYgVTsvfgGR4d/9zPmMy2g=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796015803;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=5QUSpsHD2ocMXUY+swF1KZgwGkJfhgwuKJzdxhZ5A+M=;
	b=4bn4P5KGUdZqnCxWNLQ/dhmJUaIVhLsTFBoqmDFDeu+UP8+sKBpyYonG9lE1BxXK
	W6zGxYjZhxXzO3ZCgSchOuocfu961m+o1F1yNX/gkr+iKD7sHJ8xVvwgUqKvsPumRMR
	kZ5Tjy9YYQoTB4zPl+zEsImok6FfKSwRUVJ/CgYc=
Content-Type: multipart/mixed; boundary="===============1211183733043744842=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] libxml-parser-perl: upgrading to 2.61 FAILED
Message-ID: <010101a22ae24d4c-c3af4d7c-b28d-4117-9d8f-16f86279e668-000000@us-west-2.amazonses.com>
Date: Mon, 30 Nov 2026 05:16:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.11.30-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 05:16:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251571

--===============1211183733043744842==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libxml-parser-perl* to *2.61* has Failed (devtool error).

Detailed error information:

Running 'devtool upgrade' for recipe libxml-parser-perl failed.
NOTE: Reconnecting to bitbake server...
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 963 .bb files complete (0 cached, 963 parsed). 2014 targets, 43 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-39019629a4ad25557f120ec98305a4a2ad6a8558"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:39019629a4ad25557f120ec98305a4a2ad6a8558"
meta-yocto-bsp       
meta-poky            = "master:6ee74fbbe3a36dabb7f8f85ee10691eaf8aa3252"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 22 Local 22 Mirrors 0 Missed 0 Current 8 (100% match, 100% complete)
done.
NOTE: Executing Tasks
NOTE: Tasks Summary: Attempted 103 tasks of which 100 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2015 targets, 43 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-39019629a4ad25557f120ec98305a4a2ad6a8558"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:39019629a4ad25557f120ec98305a4a2ad6a8558"
meta-yocto-bsp       
meta-poky            = "master:6ee74fbbe3a36dabb7f8f85ee10691eaf8aa3252"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 1 Local 0 Mirrors 0 Missed 1 Current 0 (0% match, 0% complete)
done.
NOTE: Executing Tasks
NOTE: Tasks Summary: Attempted 3 tasks of which 0 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
Adding changed files:   0% |                                   | ETA:  --:--:--
Adding changed files:   0% |                                   | ETA:  --:--:--
Adding changed files: 100% |####################################| Time: 0:00:00
INFO: Creating workspace layer in /srv/pokybuild/yocto-worker/auh/build/build/workspace
INFO: Extracting current version source...
INFO: Extracting upgraded version source...
INFO: Fetching https://cpan.metacpan.org/authors/id/T/TO/TODDR/XML-Parser-2.61.tar.gz...
INFO: Rebasing devtool onto 55e0380484b4ba6205100d87853d80b666d6277f
WARNING: Command 'git rebase 55e0380484b4ba6205100d87853d80b666d6277f' failed:
Auto-merging Makefile.PL
CONFLICT (content): Merge conflict in Makefile.PL

You will need to resolve conflicts in order to complete the upgrade.
INFO: Using source tree as build directory since that would be the default for this recipe
INFO: Upgraded source extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/sources/libxml-parser-perl
INFO: New recipe is /srv/pokybuild/yocto-worker/auh/build/build/workspace/recipes/libxml-parser-perl/libxml-parser-perl_2.61.bb
INFO: Changelog extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/libxml-parser-perl.txt
INFO: Changelog metadata written to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/libxml-parser-perl.json



Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============1211183733043744842==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libxml-parser-perl-changelog.txt"

2.61 2026-11-29 (by Todd Rinaldo)

  Fixes:
    - PR #307 Don't load encoding maps from the current working
      directory. The encoding name in an XML declaration is
      attacker-controlled; removing curdir from @Encoding_Path and
      closing the bare-name fallback in load_encoding() prevents
      directory-planted .enc files from being loaded
    - PR #295 GH #277 Fix OOB heap read in convert_to_unicode via
      crafted encoding map. Bounds-check the prefix index from the
      bytemap before indexing enc->prefixes[]; also validate at load
      time that every bytemap entry marked as a prefix index is less
      than pfxsize
    - PR #291 GH #281 Add MaxEntitySize option (default 10 MB) to
      limit LWP external entity fetches and prevent unbounded memory
      consumption
    - PR #303 GH #299 Find MSVC-built libexpat.lib during expat
      detection on Windows; fall back to probing 'libexpat' on
      MSWin32 and propagate the name to Expat/Makefile.PL
    - PR #292 GH #280 Use xml_escape() in Stream.pm Start handler
      instead of manual regex substitutions to escape attribute values
    - PR #290 GH #282 Prevent RETVAL SV leak in XML_LoadEncoding when
      croak fires; mortalize RETVAL immediately after creation and
      remove dead NULL checks after Newx calls
    - PR #287 Fix escaping of CR/LF/TAB in Stream style attribute
      value serialization so round-trip parsing cannot silently
      corrupt whitespace
    - PR #271 Validate PrefixMap bmap_start bounds in XML_LoadEncoding;
      reject the encoding file if bmap_start + len exceeds bmsize
    - PR #270 Return undef from ErrorString for unknown error codes
      instead of passing NULL to newSVpv(), which is undefined behavior

  Improvements:
    - PR #293 GH #279 Extract _expat_options() as a shared private
      method to eliminate duplication between parse() and parse_start()

  Maintenance:
    - PR #305 Update CI actions: actions/checkout v7, codecov-action v7,
      perl-actions/perl-versions v2.0; fix node24 deprecation warnings
    - PR #304 GH #300 Pin test coverage for predefined entity
      redefinition behavior (expat ignores non-conforming declarations
      for amp, apos, gt, lt, quot per backwards-compat decision)
    - PR #301 GH #275 Document external entity risks for untrusted XML
      and show how to block or ignore external entities with a custom
      ExternEnt handler
    - PR #302 Clarify that MaxEntitySize also applies to local file
      entities (not just HTTP responses); document per-entity semantics
    - PR #306 Fix unresolved setHandlers link in Parser.pm POD
    - PR #286 Simplify xml_escape() regex escaping with quotemeta
    - PR #288 Consolidate CallbackVector cleanup into free_cbv() to
      eliminate duplicated inline cleanup in XML_ParserFree
    - PR #283 Enable use warnings in Expat.pm and LWPExternEnt.pl
    - PR #273 Add Codecov coverage thresholds (70% project, 70% patch)
      and PR comment layout to codecov.yml
    - Clean up MANIFEST.SKIP to use #!include_default and exclude
      .claude/ files

--===============1211183733043744842==--
