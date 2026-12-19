Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10948.1797661075660803429
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 22:17:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=DT/f3oCz;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=tq9IU62c;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a28cf32643-bf42c013-7451-46ee-abdd-763e4976521e-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797661075;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=rkmbeaT4cvOzaZVMIBCGCWKsoYjGxIZkZFfGktjqP+w=;
	b=DT/f3oCzf8AMMOPxqn8nmJe6oZ/VCIxz8ltUx1eoJ06oYSNnlUnwpYi5sBqstE4e
	4SZN5Vy9d54FmaIxL+/VvnfUZl3fTy4H8QW4JXVlryepdduxCAKyi4f/s11HXfiixoW
	QZ75vBkG5fh+IuZBa+d/cu2bXEvE0XQhSESB43GI=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797661075;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=rkmbeaT4cvOzaZVMIBCGCWKsoYjGxIZkZFfGktjqP+w=;
	b=tq9IU62c4ULxIyZmJ6IXUUtutA2/Jr+0a5lSwQM0Kpq9vbahovd5Wkx9YehMe3o1
	prbcn5g+8IJaveL3dbMRkizW0F+PFZaLsN3XFyREaf5/g6mdlzeZ2Geq7AnzMiPlhQg
	yl1Kath5i50AZedTQb5oqPoSuUk59yHtZkwCFBaY=
Content-Type: multipart/mixed; boundary="===============0641955204751182692=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Thejas Raj <thejas.raj@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] tcl8: upgrading to 8.6.19 FAILED
Message-ID: <010101a28cf32643-bf42c013-7451-46ee-abdd-763e4976521e-000000@us-west-2.amazonses.com>
Date: Sat, 19 Dec 2026 06:17:55 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.19-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 06:18:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253357

--===============0641955204751182692==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *tcl8* to *8.6.19* has Failed (devtool error).

Detailed error information:

Running 'devtool upgrade' for recipe tcl8 failed.
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2018 targets, 42 skipped, 0 masked, 0 errors.
Removing 1 recipes from the x86_64 sysroot...done.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-d8571fa6a4e917571a67fc6da4bdb7f9843073a8"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:d8571fa6a4e917571a67fc6da4bdb7f9843073a8"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 10 Local 10 Mirrors 0 Missed 0 Current 20 (100% match, 100% complete)
done.
NOTE: Executing Tasks
NOTE: Tasks Summary: Attempted 103 tasks of which 100 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 965 .bb files complete (0 cached, 965 parsed). 2019 targets, 42 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-d8571fa6a4e917571a67fc6da4bdb7f9843073a8"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:d8571fa6a4e917571a67fc6da4bdb7f9843073a8"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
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
Adding changed files:  34% |############                        | ETA:  0:00:00
Adding changed files:  68% |########################            | ETA:  0:00:00
Adding changed files: 100% |####################################| Time: 0:00:00
INFO: Extracting current version source...
INFO: Extracting upgraded version source...
INFO: Fetching https://downloads.sourceforge.net/tcl/tcl-core8.6.19-src.tar.gz...
INFO: Rebasing devtool onto dc63fb4f08e4b34c78d871fef2c53db4bf2e0ac4
WARNING: Command 'git rebase dc63fb4f08e4b34c78d871fef2c53db4bf2e0ac4' failed:
Auto-merging unix/Makefile.in
CONFLICT (content): Merge conflict in unix/Makefile.in
Auto-merging unix/tcl.m4

You will need to resolve conflicts in order to complete the upgrade.
INFO: Upgraded source extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/sources/tcl8
INFO: New recipe is /srv/pokybuild/yocto-worker/auh/build/build/workspace/recipes/tcl8/tcl8_8.6.19.bb
INFO: Changelog extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/tcl8.txt
INFO: Changelog metadata written to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/tcl8.json



Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============0641955204751182692==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="tcl8-changelog.txt"

=> tcltest 2.5.11
2026-06-30 format honours LC_NUMERIC for %f/%g (nijtmans)
2026-06-30 Crash in Tcl_UtfToUpper/Lower/Title (nijtmans)

2026-07-13 Warning: argument 1 of 'Tcl_SetPanicProc' might be a candiate
for a format attribute (nijtmans)

2026-08-28 Missing libtcl?.?.dll.a in Cygwin (nijtmans)
2026-09-11 (new) Unicode version 18 (nijtmans)

2026-09-21 platform::identify broken on Red Hat Linux (nijtmans)
=> platform 1.1.2

2026-10-01 (bug) Protect mcpackagelocale against invalid locale
(nijtmans,sebres)
=> msgcat 1.6.2

2026-10-02 tzdata updated to Olson's tzdata2026e (nijtmans)
2026-10-11 regexp sometimes allows an invalid backref to be matched (lane)
2026-10-11 regexp -all did not try to match at the end of the string (storchaka)

2026-10-13 regexp/regsub -all restarted matching on the substring after the
previous match (storchaka)

2026-10-13 with REG_BOSONLY only the first alternative was anchored at the
beginning of the string (lane)

2026-10-13 lsearch -regexp released the pattern when matching failed (storchaka)

2026-10-13 restore the blocking mode when [socket -async] connects at once
(storchaka)

2026-10-13 writing a file beyond the file size limit (ulimit -f) killed the
process with SIGXFSZ (storchaka)

2026-10-16 tailcall panicked in a command called directly by its objProc
(storchaka)

2026-10-16  on Windows a joinable thread which exits before it is joined leaked
(storchaka)

2026-10-17 he locale: BCE and CE era names were swapped (storchaka)

2026-10-17 a second yieldto after one failed with "C stack busy" panicked
(storchaka)

2026-10-18 on Unix, Tcl_JoinThread() should not call pthread_join() for detached
threads (storchaka)

2026-10-19 http.test: use a port just released by the OS (storchaka)
2026-10-19 zlib-8.3 and zlib-9.3 connected to localhost (storchaka)
2026-10-19 clock scan put the half-hour time zones 30 minutes off (storchaka)

2026-10-20 safe interp got the parent's -errorinfo and -errorstack through a
failing alias (storchaka)

2026-10-20 Windows: make distclean left tcl.pc behind (storchaka)

2026-10-20 Windows: native MSYS2/Cygwin builds no longer need an installed tclsh
(storchaka)

2026-10-20 buildall.vc.bat: install looked for missing static dde/registry
libraries (storchaka)

2026-10-21 viewport meta tag in the generated HTML pages for mobile browsers
(storchaka)

2026-10-23 Windows (msvcrt): format printed infinities as "1.#INF", or as a
wrong number like "1" for %.0f (storchaka)

2026-10-26 tcl_startOfPreviousWord ignores the last character when start is the
string length (storchaka)

2026-10-27 Don't assume that Windows has no usable zlib (storchaka)

2026-10-27 Make packages work in an out-of-tree build with "configure
--srcdir=..." (storchaka)

2026-10-27 no longer replace "::" in manual page with "_" on installation
(storchaka)

2026-10-27 dlerror() is not thread safe (storchaka)
2026-10-29 msgcat did not check the locales (storchaka)
2026-10-29 compiler warnings in UCRT environment (nijtmans)
2026-10-29 error deleting: file already exists on Vista (storchaka)
2026-10-30 Unsetting env vars in slave interps (storchaka)
2026-11-01 tzdata updated to Olson's tzdata2026f (nijtmans)
2026-11-02 'clock -timezone' escapes safe interp (storchaka)
2026-11-10 Update to zlib 1.4.0 (nijtmans)
2026-11-11 Segault upon sequence of execution traces (storchaka)
2026-11-11 file cmd fails to copy to VFAT (storchaka)

2026-11-14 MS-Win: fix exec+wish call of batch files with spaces in path or
arguments (storchaka,oehlmann)

2026-11-16 infinite recursion during 'file exists' if working directory has been
removed (storchaka)

2026-11-17 under Tk, runAllTests exited with status 0 before reporting errors
(storchaka)

2026-11-18 the regexp engine could overflow the C stack on deeply nested REs
(storchaka)

2026-11-18 incorrect argument handling by [regexp] when compiled (storchaka)

2026-11-18 compiled code calling an imported command kept the old compiled form
(storchaka)

2026-11-19 Possible overread in Tcl_ZlibInflate() (nijtmans)
2026-11-21 time limit timer callback could re-run (storchaka)
2026-11-21 writes accepted after non-blocking chan close write (storchaka)

2026-11-21 gets with -translation auto merged lines after a "\r" at the end of a
read (storchaka)

2026-11-22 Windows: "open" failed with an empty error message after dup2()
(storchaka)

2026-11-23 Tcl_FSChdir crash on macos/macports after seteuid (nadkarni)

2026-11-24 Free-form clock scan silently wraps numbers that do not fit into an
int (storchaka)

2026-11-24 Crash on invalid Unicode code points (nadkarni)
2026-11-25 Crash on use-after-free in Windows socket thread (nadkarni)
2026-11-25 file ensemble bugs for vfs (nadkarni)
2026-11-26 AfterDelay overflow (storchaka)
2026-12-01 execing command that starts with 2 fails (storchaka)
2026-12-01 arguments to TclCreatePipeline cannot start with '|' (storchaka)

2026-12-01 Call mkdir(path, 0777) and let the kernel apply the umask or ACL
(storchaka)

2026-12-02 exec hangs, iff stdin & stdout both were previously closed
(storchaka)

2026-12-08 use after free in a compiled [array set] (storchaka)
2026-12-10 unexpected 'result' in trace execution leave (storchaka)
2026-12-10 Transchan loses input data when written to (storchaka)
2026-12-10 Tcl_GetInterpPath() and Tcl_GetParent() used freed memory (storchaka)
2026-12-10 delete and copy fail in linux when path contains ".." (storchaka)

2026-12-11 an error in an execution trace lost the frame of the traced command
(storchaka)

2026-12-11 compiled [self n] should be ambiguous (storchaka)
2026-12-15 tcltest => 2.6.2 (nijtmans)
2026-12-15 glob matching can take exponential time (storchaka)
2026-12-15 "string match" read past the end of a byte array pattern (storchaka)
2026-12-15 upvar memory leak (storchaka)

2026-12-16 after an execution trace callback deletion, commands were no longer
compiled inline (storchaka)

2026-12-18 Deadlock during fork in TclpAlloc (storchaka)
- Released 8.6.19, Dec 18, 2026 - details at https://core.tcl-lang.org/tcl/ -

--===============0641955204751182692==--
