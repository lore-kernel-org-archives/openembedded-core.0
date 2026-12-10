Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14818.1796881991468586502
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 21:53:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=oledCZEe;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Zz98vEkm;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a25e8342c4-b476efcc-1a6d-441a-be96-c57ce9a19748-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796881990;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=5+e0bHirManaP4B4cFWRzcphMZgWDD559Gj8sZUJL00=;
	b=oledCZEeEnhaSHe/KsJG2JvgJy180ODAWh84toSOu+Xtjg6d69ughvRDuGIGkJVw
	bk8ItJI2Q+EhDeZE5U7tWnVF3lbz6UQJFzYikq5ru148BfwBzmZ141cOoyDfUmLKA+5
	6Vr95tx19vrE2K1rOeWgAGUo7flP61ubVUn/Mytg=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796881990;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=5+e0bHirManaP4B4cFWRzcphMZgWDD559Gj8sZUJL00=;
	b=Zz98vEkmdFA9dbdRZKqrkHJoVidhGcSesaOc/yOnQm6RPjdcyOqqIIfkH8FGk9vK
	kgSQb9NCQLsN5GUBMRBPi6REK59L+L2kh8etEznwWZfUIVyLYpr+miaQNpftIqJPs7A
	8cgIaTCmPUsFHN4sNWjGOWHwpw5eo+MhbL2ZnxnQ=
Content-Type: multipart/mixed; boundary="===============2989726937310521052=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Michael Opdenacker <michael.opdenacker@rootcommit.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] lame: upgrading to 4.1 FAILED
Message-ID: <010101a25e8342c4-b476efcc-1a6d-441a-be96-c57ce9a19748-000000@us-west-2.amazonses.com>
Date: Thu, 10 Dec 2026 05:53:10 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 05:53:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252491

--===============2989726937310521052==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *lame* to *4.1* has Failed (devtool error).

Detailed error information:

Running 'devtool upgrade' for recipe lame failed.
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 963 .bb files complete (0 cached, 963 parsed). 2020 targets, 42 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-69df1892dd46c92caacf2960415407b40d4ccf44"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:69df1892dd46c92caacf2960415407b40d4ccf44"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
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
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2021 targets, 42 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-69df1892dd46c92caacf2960415407b40d4ccf44"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:69df1892dd46c92caacf2960415407b40d4ccf44"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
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
Adding changed files:  23% |########                            | ETA:  0:00:00
Adding changed files:  47% |#################                   | ETA:  0:00:00
Adding changed files:  71% |#########################           | ETA:  0:00:00
Adding changed files:  95% |##################################  | ETA:  0:00:00
Adding changed files: 100% |####################################| Time: 0:00:00
INFO: Extracting current version source...
INFO: Extracting upgraded version source...
INFO: Fetching https://downloads.sourceforge.net/lame/lame-4.1.tar.gz...
INFO: Rebasing devtool onto f6f9addbff2c6356a3f2da0d41b95d28f644586d
WARNING: Command 'git rebase f6f9addbff2c6356a3f2da0d41b95d28f644586d' failed:
Auto-merging configure.ac
CONFLICT (content): Merge conflict in configure.ac

You will need to resolve conflicts in order to complete the upgrade.
INFO: Upgraded source extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/sources/lame
INFO: New recipe is /srv/pokybuild/yocto-worker/auh/build/build/workspace/recipes/lame/lame_4.1.bb
INFO: Changelog extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/lame.txt
INFO: Changelog metadata written to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/lame.json



Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============2989726937310521052==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="lame-changelog.txt"

2026-12-09 11:46  aleidinger
2026-12-09 11:44  aleidinger
2026-12-09 11:29  aleidinger
2026-12-09 11:29  aleidinger
2026-12-09 11:29  aleidinger

  PowerShell does not tell $Dir from $dir, so the local variable of
  the
  two dependency helpers had the same name as the -Dir parameter.
  The
  generated matrix does not change.

2026-12-09 11:29  aleidinger
2026-12-09 11:29  aleidinger
2026-12-09 11:28  aleidinger
2026-11-06 08:06  aleidinger
2026-11-06 07:53  aleidinger
2026-11-06 07:47  aleidinger

  A beta carries its number in the package version, as in 4.1beta1.
  The check
  takes that number from LAME_PATCH_VERSION, so the name and the
  version that
  the program prints have to agree.

2026-11-05 11:51  aleidinger
2026-11-05 11:34  aleidinger
2026-11-05 11:31  aleidinger
2026-11-05 11:12  aleidinger
2026-11-05 11:12  aleidinger

  The tarball carries none of the optional libraries, so the
  Windows check
  skipped the decoder, libsndfile and DirectShow cells whatever was
  installed.

2026-11-05 11:11  aleidinger

  The folders given to the matrix reached only the nmake cells; the
  MSBuild and
  client cells looked under vc_solution regardless. The mpg123 and
  libsndfile
  options now name a folder with one subfolder per platform, as the
  setup script
  lays them out, and each cell gets the path for its platform.

2026-11-05 11:11  aleidinger

  The check still looked for the macros that the parser lost when
  it was split
  into one function per group, so it found no option at all and
  failed.

2026-11-05 11:11  aleidinger
2026-11-05 11:11  aleidinger
2026-11-05 11:10  aleidinger

  The generator printed the notes as bullets, so nothing matched
  the [1] and
  [2] in the text, and a hand edit had added them a second time. It
  now numbers
  them under a Notes heading, separates table columns and keeps the
  text in
  front of a table. USAGE is generated again, with the option
  descriptions that
  changed since the hand edit.

2026-11-01 20:48  aleidinger

  The test compared the title gain with its reference for exact
  equality. On
  32-bit x86 without SSE, both lie on the same histogram step, but
  the
  reference keeps more precision than a float, so the test failed.
  A gain now
  fails when it is half a step or more from the reference.

2026-11-01 20:47  aleidinger

  The quantization vector test reads and sets MXCSR itself. On
  32-bit x86, where
  the compiler does not enable SSE by default, it did not compile,
  and make
  check stopped before any test ran. The two accesses now sit in
  functions
  marked like the library's own SSE code.

2026-11-01 20:47  aleidinger

  The debug cell enabled the internal options, which configure
  accepts only in
  an alpha version. So the distribution check of a beta or a
  release tarball
  failed in that cell. The internal options now have their own
  cell, and the
  matrix skips it outside an alpha.

2026-11-01 20:47  aleidinger

  An encode call returned -10 when the resampler could not allocate
  its
  buffers, and -2 when any other allocation failed. The
  documentation of the
  encode and flush functions now lists each return value as a
  number.

2026-11-01 20:47  aleidinger

  The page named the CPU of a test machine and listed lessons from
  how an
  experiment was run. Neither describes the code.

2026-11-01 11:38  aleidinger
2026-11-01 11:31  aleidinger
2026-10-31 16:56  aleidinger

  The test opened the pipe once more to release a writer that might
  still be waiting. When lame had already read the pipe, the writer
  was
  gone and that reader waited forever, so a run could leave a
  process
  behind. The test now ends the writer itself.

2026-10-31 16:23  aleidinger

  The probe now loads the Atspi and Gio modules with importlib. It
  no
  longer binds names it never uses, so pyflakes stops reporting
  them.

2026-10-31 16:23  aleidinger

  mp3x shows the frame READ_AHEAD frames behind the newest one.
  When the
  pause comes before that frame, Back stays disabled for up to
  READ_AHEAD + 2 steps. The driver now steps until Back is enabled.

2026-10-28 16:53  aleidinger
2026-10-28 16:52  aleidinger
2026-10-28 16:52  aleidinger
2026-10-28 16:52  aleidinger
2026-10-28 16:52  aleidinger
2026-10-28 16:51  aleidinger
2026-10-28 16:51  aleidinger
2026-10-28 16:51  aleidinger
2026-10-28 16:50  aleidinger
2026-10-28 16:50  aleidinger
2026-10-28 16:50  aleidinger
2026-10-28 16:49  aleidinger
2026-10-28 16:49  aleidinger
2026-10-24 12:16  aleidinger
2026-10-24 12:16  aleidinger
2026-10-24 12:15  aleidinger
2026-10-24 12:15  aleidinger
2026-10-24 12:14  aleidinger
2026-10-24 12:14  aleidinger
2026-10-24 12:14  aleidinger
2026-10-24 12:14  aleidinger
2026-10-17 16:23  aleidinger
2026-10-17 16:23  aleidinger
2026-10-17 16:22  aleidinger
2026-10-17 16:22  aleidinger
2026-10-17 16:21  aleidinger
2026-10-17 16:21  aleidinger
2026-10-17 16:21  aleidinger
2026-10-17 16:21  aleidinger
2026-10-17 16:20  aleidinger
2026-10-17 16:20  aleidinger
2026-10-14 11:42  aleidinger
2026-10-14 11:41  aleidinger
2026-10-14 11:41  aleidinger
2026-10-14 11:41  aleidinger

  On a 32-bit build, a padding near 4 GB wrapped the tag size
  before it was
  compared with the 28-bit limit, and the tag was written past the
  buffer.

2026-10-14 11:40  aleidinger

  The level meter compared its column with an unsigned size; the
  bound is now
  the last column before the line end.

2026-10-14 11:40  aleidinger

  The tab and focus checks failed whenever the timer fired before
  the dialog
  appeared.

2026-10-14 11:40  aleidinger

  gr_info is split into what is fixed for the granule, the Huffman
  division
  and the quantization. The searches keep their best result as
  copies of the
  last two, and xrpow is saved only in the modes that restore it.

2026-10-14 11:39  aleidinger
2026-10-14 11:38  aleidinger
2026-10-14 11:38  aleidinger
2026-10-14 11:38  aleidinger
2026-10-14 11:38  aleidinger
2026-10-14 11:37  aleidinger
2026-10-14 11:37  aleidinger
2026-10-14 11:37  aleidinger
2026-10-14 11:37  aleidinger
2026-10-14 11:36  aleidinger
2026-10-14 11:35  aleidinger
2026-10-14 11:35  aleidinger
2026-10-14 11:35  aleidinger
2026-10-14 11:35  aleidinger
2026-10-14 11:34  aleidinger
2026-10-14 11:34  aleidinger
2026-10-14 11:33  aleidinger
2026-10-14 11:33  aleidinger
2026-10-14 11:33  aleidinger
2026-10-14 11:32  aleidinger
2026-10-14 11:32  aleidinger
2026-10-14 11:31  aleidinger
2026-10-14 11:31  aleidinger
2026-10-14 11:31  aleidinger
2026-10-14 11:31  aleidinger
2026-10-14 11:30  aleidinger
2026-10-14 11:30  aleidinger
2026-10-14 11:29  aleidinger
2026-10-14 11:29  aleidinger
2026-10-14 11:29  aleidinger
2026-10-14 11:28  aleidinger
2026-10-14 11:28  aleidinger
2026-10-14 11:28  aleidinger
2026-10-14 11:27  aleidinger
2026-10-14 11:27  aleidinger
2026-10-14 11:27  aleidinger
2026-10-14 11:27  aleidinger
2026-10-10 15:25  aleidinger
2026-10-10 15:22  aleidinger
2026-10-10 15:22  aleidinger
2026-10-10 15:22  aleidinger
2026-10-10 15:21  aleidinger

  The ACM codec offers CBR, ABR and VBR formats, each family with
  its own
  range. Its settings dialog has two tabs, Formats and Encoding,
  and adds
  the encoding quality, VBR bitrate limits and the advanced
  settings of
  the filter.

  The DirectShow filter drops voice mode, no short blocks and mode
  fixed,
  and adds the private bit, the bit reservoir and ABR, also through
  the
  new IAudioEncoderProperties2 interface.

  Both use the desktop font, the same names and texts for the same
  settings, and the same About box.

2026-10-10 15:21  aleidinger
2026-10-10 15:21  aleidinger
2026-10-10 15:20  aleidinger
2026-10-10 15:20  aleidinger
2026-10-10 15:20  aleidinger
2026-10-10 15:19  aleidinger

  The check whether LAME builds its own ID3v2 tag calls
  lame_get_id3v2_tag(), which needs lame_init_params() first.

2026-10-10 15:19  aleidinger
2026-10-10 15:18  aleidinger
2026-10-10 15:18  aleidinger
2026-10-10 15:18  aleidinger
2026-10-10 15:18  aleidinger
2026-10-10 15:17  aleidinger
2026-10-08 14:29  aleidinger
2026-10-08 14:28  aleidinger
2026-10-08 14:28  aleidinger
2026-10-08 14:28  aleidinger
2026-10-08 14:27  aleidinger
2026-10-08 14:27  aleidinger
2026-10-08 14:27  aleidinger
2026-10-08 14:27  aleidinger
2026-10-08 14:27  aleidinger
2026-10-08 14:26  aleidinger
2026-10-08 14:26  aleidinger
2026-10-08 14:26  aleidinger
2026-10-08 14:26  aleidinger
2026-10-08 14:25  aleidinger

  A program built with __stdcall as its default, as the DirectShow
  filter is,
  declared its report functions with that convention, and the
  library called
  them with __cdecl.

2026-10-08 14:25  aleidinger
2026-10-08 14:24  aleidinger
2026-10-08 14:24  aleidinger
2026-10-08 14:24  aleidinger
2026-10-08 14:24  aleidinger
2026-10-08 14:24  aleidinger
2026-10-08 14:23  aleidinger

  When the downstream filter rejected a sample, the filter went on
  encoding
  and delivering. It now stops and returns the result, so the
  upstream filter
  stops sending.

2026-10-08 14:23  aleidinger
2026-10-08 14:23  aleidinger

  The codec does not decode, and an MP3 to PCM stream does not
  open, so a
  suggestion for one only made the application fail later.

2026-10-08 14:22  aleidinger
2026-10-08 14:22  aleidinger
2026-10-08 14:22  aleidinger
2026-10-08 14:22  aleidinger

  A close after a query open deleted whatever the application had
  put into
  the stream's instance data; the codec keeps its stream in the
  driver's own
  field now. The codec also returns a source size for a destination
  size, and
  does not count a partial sample frame at the end of the source as
  used. A
  conversion that ends the MP3 stream checks that the flush fits
  before it
  encodes anything.

2026-10-08 14:21  aleidinger

  Each prepared header started a new encoder, which leaked the
  previous one
  and restarted the MP3 stream in the middle. The encoder now
  starts when the
  stream opens, is flushed by a conversion with the END flag, or by
  the last
  conversion of a client that does not send it, and starts again,
  with the
  settings as they are then, with the next conversion or on START.

2026-10-08 14:21  aleidinger
2026-10-08 14:21  aleidinger
2026-10-08 14:21  aleidinger
2026-10-08 14:20  aleidinger
2026-10-08 14:20  aleidinger
2026-10-08 14:20  aleidinger
2026-10-08 14:19  aleidinger
2026-10-08 14:19  aleidinger
2026-10-08 14:19  aleidinger
2026-10-08 14:19  aleidinger
2026-10-08 14:18  aleidinger

  The DirectShow filter's registry class keeps only the members the
  filter
  calls, and takes value names as constant strings.

2026-10-08 14:18  aleidinger
2026-10-08 14:18  aleidinger
2026-10-08 14:18  aleidinger

  Each encode and flush call gets the output buffer size of its own
  stream, not
  that of the stream initialised last. Debug output goes to the
  debugger in
  debug builds only.

2026-10-08 14:17  aleidinger

  The codec uses the standard operator new and checks for a failed
  allocation
  with std::nothrow. When the configuration dialog is cancelled,
  the codec
  returns DRVCNF_CANCEL to the host.

2026-10-08 14:17  aleidinger
2026-10-08 14:17  aleidinger
2026-10-08 14:17  aleidinger
2026-10-08 14:16  aleidinger

  In alpha and beta builds the version includes the build date and
  time, which
  overflowed the buffer of the configuration dialog.

2026-10-08 14:16  aleidinger

  With a minimum below the step, the list wrapped around and grew
  without end,
  in the codec's format list and in the configuration dialog.

2026-10-08 14:16  aleidinger
2026-10-08 14:15  aleidinger
2026-10-08 14:15  aleidinger
2026-10-08 14:15  aleidinger
2026-10-08 14:15  aleidinger
2026-10-08 14:14  aleidinger
2026-10-08 14:14  aleidinger
2026-10-08 14:14  aleidinger
2026-10-08 14:13  aleidinger
2026-10-08 14:13  aleidinger
2026-10-08 14:13  aleidinger
2026-10-08 14:13  aleidinger
2026-10-08 14:12  aleidinger
2026-10-08 14:12  aleidinger
2026-10-08 14:12  aleidinger
  Not compiled: the code is built only with the OS/2 compiler.
2026-10-08 14:12  aleidinger
2026-10-08 14:12  aleidinger
2026-10-08 14:11  aleidinger
2026-10-08 14:11  aleidinger
2026-10-08 14:10  aleidinger
2026-10-08 14:10  aleidinger
2026-10-08 14:10  aleidinger
2026-10-08 14:10  aleidinger
2026-10-08 14:09  aleidinger
2026-10-08 14:09  aleidinger
2026-10-08 14:09  aleidinger
2026-10-08 14:09  aleidinger
2026-10-08 14:08  aleidinger

  The album histogram of the ReplayGain analysis is gone, so each
  encoder
  instance is 48 KB smaller.

2026-10-08 14:08  aleidinger
2026-10-08 14:07  aleidinger
2026-10-08 14:07  aleidinger
2026-10-08 14:07  aleidinger
2026-10-08 14:07  aleidinger
2026-10-08 14:07  aleidinger
2026-10-08 14:06  aleidinger
  With the option, a mono input was encoded as silence.
2026-10-08 14:06  aleidinger
2026-10-08 14:06  aleidinger
2026-10-08 14:06  aleidinger

  The header moves to test/common. It finds the LAME tag through
  the flags of
  the Xing header instead of assuming all four optional fields.

2026-10-08 14:03  aleidinger
2026-10-08 14:03  aleidinger
2026-10-08 14:03  aleidinger

  Built with clang and fast floating point math, a few encodes
  change in
  rounding only: the compiler folds the constants of the shared
  function in a
  different way. The perceptual quality is unchanged.

2026-10-08 14:02  aleidinger

  Built with fast floating point math, a few encodes change in
  rounding only:
  the shared code adds the same terms in a different order. The
  perceptual
  quality is unchanged.

2026-10-08 14:02  aleidinger
2026-10-08 14:01  aleidinger
2026-10-08 14:01  aleidinger
2026-10-08 14:01  aleidinger
2026-10-08 14:00  aleidinger
2026-10-08 14:00  aleidinger
2026-10-08 14:00  aleidinger
2026-10-08 13:59  aleidinger
2026-10-08 13:59  aleidinger
2026-10-08 13:59  aleidinger
2026-10-08 13:58  aleidinger
2026-10-08 13:58  aleidinger
2026-10-08 13:58  aleidinger
2026-10-08 13:58  aleidinger
2026-10-08 13:57  aleidinger
2026-10-08 13:57  aleidinger
2026-10-08 13:57  aleidinger
2026-10-08 13:56  aleidinger
2026-10-08 13:56  aleidinger
2026-10-08 13:56  aleidinger
2026-10-08 13:56  aleidinger
2026-10-08 13:55  aleidinger
2026-10-08 13:55  aleidinger
2026-10-08 13:54  aleidinger
2026-10-08 13:54  aleidinger
2026-10-08 13:54  aleidinger
2026-10-08 13:54  aleidinger
2026-10-08 13:53  aleidinger
2026-10-08 13:53  aleidinger
2026-10-08 13:53  aleidinger
2026-10-08 13:53  aleidinger
2026-10-08 13:53  aleidinger
2026-10-08 13:52  aleidinger
2026-10-08 13:52  aleidinger
2026-10-08 13:52  aleidinger
2026-10-08 13:51  aleidinger
2026-10-08 13:51  aleidinger
2026-10-08 13:51  aleidinger
2026-10-08 13:51  aleidinger
2026-10-08 13:50  aleidinger
2026-10-08 13:50  aleidinger
2026-10-08 13:50  aleidinger
2026-10-08 13:49  aleidinger
2026-10-08 13:49  aleidinger
2026-10-08 13:49  aleidinger
2026-10-08 13:48  aleidinger
2026-10-08 13:48  aleidinger
2026-10-08 13:48  aleidinger
2026-10-04 17:14  aleidinger
2026-10-04 17:13  aleidinger
2026-10-04 17:13  aleidinger
2026-10-04 17:13  aleidinger
2026-10-04 17:12  aleidinger
2026-10-04 17:12  aleidinger
2026-10-04 17:12  aleidinger
2026-10-04 17:11  aleidinger
2026-10-04 17:11  aleidinger
2026-10-04 17:11  aleidinger
2026-10-04 17:11  aleidinger
2026-10-04 17:10  aleidinger
2026-10-04 17:10  aleidinger
2026-10-04 17:09  aleidinger
2026-10-04 17:09  aleidinger
2026-10-04 17:09  aleidinger
2026-10-04 17:09  aleidinger
2026-10-04 10:57  aleidinger
2026-10-04 10:57  aleidinger
2026-10-04 10:57  aleidinger
2026-10-04 10:57  aleidinger
2026-10-04 10:56  aleidinger
2026-10-03 16:37  aleidinger
2026-10-03 15:01  aleidinger
2026-10-03 15:01  aleidinger
2026-10-03 15:01  aleidinger
2026-10-03 15:00  aleidinger
2026-10-03 15:00  aleidinger
2026-10-03 14:59  aleidinger
2026-10-03 14:59  aleidinger
2026-10-03 14:59  aleidinger
2026-10-03 14:59  aleidinger
2026-10-03 14:58  aleidinger
2026-10-03 14:58  aleidinger
2026-10-03 14:58  aleidinger
2026-10-03 14:57  aleidinger
2026-10-03 14:57  aleidinger
2026-10-03 14:57  aleidinger
2026-10-03 14:56  aleidinger
2026-10-03 14:56  aleidinger
2026-10-03 14:56  aleidinger
2026-10-03 14:55  aleidinger
2026-10-03 14:55  aleidinger
2026-10-03 14:55  aleidinger
2026-10-03 14:54  aleidinger
2026-10-03 14:54  aleidinger
2026-10-03 14:54  aleidinger
2026-10-03 14:53  aleidinger
2026-10-03 14:53  aleidinger
2026-10-03 14:53  aleidinger
2026-10-03 14:52  aleidinger
2026-10-03 14:52  aleidinger
2026-10-03 14:52  aleidinger
2026-10-03 14:51  aleidinger
2026-10-03 14:51  aleidinger
2026-10-03 14:50  aleidinger
2026-10-03 14:50  aleidinger
2026-10-03 14:50  aleidinger
2026-10-03 14:49  aleidinger
2026-10-03 14:49  aleidinger
2026-09-19 07:32  aleidinger

  The manual page, the HTML documentation and the gain_analysis
  headers sent
  readers to www.replaygain.org for what ReplayGain is and how the
  gain is
  computed. That domain has served unrelated content since at least
  2017
  (Debian bug #859636). The specification is kept on the
  Hydrogenaudio wiki
  now, and the page there describes the algorithm libmp3lame
  implements, down
  to the filter coefficients.

  What ReplayGain is, how LAME measures it and where the value goes
  is said
  once: in a REPLAYGAIN section of the manual page, and as the
  introduction
  of a ReplayGain group in the HTML documentation, each giving the
  specification's address. The option entries say what each switch
  changes
  and point there. gen-usage.py no longer breaks a word longer than
  the line
  width, which the address is.

2026-09-17 11:43  aleidinger

  Subversion first, git where the sources are tracked there, none
  from a tree
  that is neither; asked at build time.

  Based on a patch by Elio Blanca, SF patch #85.
2026-09-17 11:43  aleidinger
  SF patch #31.
2026-09-17 11:43  aleidinger

  With the advanced property page's "Keep all frequencies" set, the
  encoder
  runs without its lowpass and highpass filters. The DirectShow
  test sets
  the switch, has the LAME tag written, and reads off that tag that
  no
  lowpass was applied. Two comparisons of unsigned values against
  zero on
  the basic page go, and the property pages' message handlers
  return the
  type the base class declares.

2026-09-17 11:42  aleidinger
2026-09-12 15:27  aleidinger

  console.h declares the printf format of console_printf(),
  error_printf(),
  report_printf() and the four va_list reporters, so a compiler
  that checks
  formats checks these too. That finds two error messages printing
  a size_t
  with %d and two calls handing a built string in as the format;
  the sizes
  are printed as unsigned long and the strings go through "%s".

2026-09-12 15:26  aleidinger
2026-09-12 15:23  aleidinger

  Both components take their file version from
  libmp3lame/version.h, and
  the codec reports the same number as its driver version and in
  its long
  name, so there is one version to read off an installed copy.

  SF bug #416.
2026-09-12 08:19  aleidinger

  An out-of-range format index is refused rather than reported as a
  success.

2026-09-09 19:49  aleidinger
2026-09-09 12:05  aleidinger
  This fixes doxygen output.
2026-09-09 12:05  aleidinger

  The reference showed one enumerator of one enumeration, because
  it hides
  members that nothing documents.
  The bitrate strategies, channel modes, presets, bit reservoir
  constraints and
  status codes are now described where they are declared.

2026-09-09 12:05  aleidinger
2026-09-09 12:05  aleidinger

  The encoder takes integer samples, so a floating point sample
  beyond full
  scale cannot be carried in and the reader clamps it. The
  conversion happens
  before any scaling the user asks for, so no later stage can
  recover it.

  The reader counts those samples and the frontend reports the
  count at the end
  of the encode, so the file can be re-encoded at a lower input
  level. This is
  separate from the clipping report beside it, which measures the
  decoded output
  at the current gain and needs decoding on the fly.

  A sample of exactly full scale is clamped but not counted: -1.0
  becomes the
  smallest integer either way. -32768/32768 is exactly -1.0, so a
  16 bit
  recording touching full scale becomes a floating point file made
  of such
  samples, and counting them would report an intact file as
  clipped.

  The unit test asserts the count rises for clipped samples and for
  nothing
  else, including at that boundary.

  SF bug #512.
2026-09-09 12:04  aleidinger

  The frontend reads floating point audio through two readers,
  libsndfile
  and the LAME internal reader.

  The libsndfile path asked libsndfile to convert the samples to
  integers, which
  scales a file by its own peak. A quiet file was encoded at full
  scale, and the
  same file encoded differently depending on how LAME was
  configured.

  Both readers now take the samples as they are and convert them in
  one place.
  Files holding double precision samples take the same path.

  The unit test pins that conversion in both file reading backends.
  What it
  cannot see is a whole file being scaled before it is called, so
  the harness
  that compares two builds end to end has the check for that.

  SF bug #510.
2026-08-27 15:21  aleidinger
2026-08-27 14:10  aleidinger

  Whether the builtin exists and whether it knows a given feature
  name are
  separate questions, and a name it does not know is a compile
  error: GCC 5
  has the builtin without the AVX-512 names, so it cannot build
  LAME.
  Reported by Elio Blanca.

2026-08-27 14:10  aleidinger
2026-08-27 14:09  aleidinger

  Automake reads the list of test-driver extensions before any
  condition
  has an answer, and everything in the unit-test directory sits
  inside
  one.

2026-08-27 14:09  aleidinger

  Two of the unit tests compile a frontend source in directly.
  Automake
  puts such an object next to the makefile that builds it unless
  told
  otherwise, and warns that a future release will stop doing so;
  the
  option it names puts the object in the matching subdirectory of
  the
  build tree instead.

2026-08-27 14:09  aleidinger

  The check defines a floating point type and a feature macro that
  no
  source file in the tree reads.

2026-08-26 14:41  aleidinger

  The DLL was built and smoke-tested for its exports, and then
  never run:
  unlike the ACM codec and the DirectShow filter, no component test
  drove
  it through its own interface.

  lame_blade_test loads the built lame_enc.dll and makes the calls
  a Blade
  host makes - encoding from both sample layouts, draining the
  stream, and
  rewriting the reserved tag frame over a bare file and over an
  ID3v2 tag -
  then walks the frames that come out against the configured rate.
  The
  build matrix gains one cell per architecture that builds the DLL
  and its
  test together and requires both, the 64-bit build included.

2026-08-26 14:40  aleidinger

  Its project file only ever carried 32-bit configurations, and
  nothing in
  the interface asks for that: the entry points are cdecl and
  exported
  undecorated, and the configuration structure has the same layout
  and size
  on both architectures. The static library it links has built for
  x64 since
  the solution was converted.

  The 64-bit build turns up three narrowing conversions on the way
  into
  fseek(), whose offset is a long on Windows whatever the word
  size.

2026-08-26 14:40  aleidinger

  A conditional around the polyphase analysis window suppressed
  that table
  when a macro was defined, to make room for a substitute the same
  commit
  expected. The substitute never arrived: it was to be
  GOGO-no-coda's
  assembler subband filter, and the only assembler that ever came
  from there
  was the FFT, since replaced by intrinsics.

  Nothing else in the library defines the table, so defining the
  macro
  deleted it and the file stopped compiling. The list of build
  definitions
  described the switch with a question mark, and that entry goes
  with it.

2026-08-26 14:39  aleidinger
  Six of the nineteen have been overtaken, some of them long ago.

  The Visual Studio solutions build every target the project-files
  entry asks
  for, and the compiler versions it names have not shipped this
  century.

  Standard input works in a build configured for libsndfile, which
  is not asked
  to read it - the reader that already handles a pipe does.

  The decoder whose intensity-stereo handling one entry reports
  against is no
  longer part of this tree, so the report has nowhere to go here.

  The threshold of hearing is evaluated over six partitions of the
  topmost
  scalefactor band, where the entry hoped for two or three, and
  over the
  short-block band beside it as well.

  The assembler entry names a project whose last release is twenty
  years old,
  and the work that answered the question it was asking went to
  intrinsics
  instead, on four instruction sets with a run-time choice between
  them.

  The last entry asks for an extension named nowhere else in the
  source, the
  change log or the history, and a name on its own cannot be acted
  on.

2026-08-26 14:39  aleidinger

  The codec carried its own copy of the standard's bitrate and
  sampling-frequency tables, and its own routine for picking the
  nearest
  valid sample rate - a duplicate of a library function, with a
  note beside
  it asking for the library's. libmp3lame publishes both, so the
  codec asks
  for them instead of restating them.

  The order the codec presents is unchanged, because it is not
  presentation:
  a host asks for a format by number and that number is a subscript
  into
  these tables.

2026-08-26 14:39  aleidinger

  The debug helper wrote into a fixed buffer with a call that
  leaves no
  terminator when the text does not fit, and rewrote the last three
  bytes of
  the module path at an offset computed from a length that is zero
  when the
  path lookup fails, putting the stores far outside the buffer. The
  ID3v2
  check read ten bytes from the file and compared them as a string.

2026-08-26 14:39  aleidinger

  The project file for lame_enc.dll shipped in the distribution but
  belonged to
  no solution, so opening either one gave no way to build the
  component and the
  project list in README.vs.txt did not name it. It stayed outside
  the warning
  level and the build matrix that cover the rest of the tree.

  The target is 32-bit, so it is selected for Win32 and left
  unbuilt in the
  solution's x64 configurations, as mp3rtp already is.

2026-08-26 14:39  aleidinger

  The internal Doxygen configuration reported nine warnings. None
  of them
  stopped anything: the reference is generated on request, and a
  page that
  comes out wrong costs nothing at build time.

  Three blocks of disabled code in the ACM codec are commented out
  with
  /* ... */ and each holds another /* inside it. A compiler ends
  such a
  block at the first */ and is content; Doxygen counts the inner
  one and
  then runs off the end of the file looking for a close that is not
  there.
  Those blocks now sit behind #if 0, which says what is meant of
  disabled
  code and does not depend on how a scanner counts comment markers.
  The
  conversion has to close the inner comment properly, because
  inside #if 0
  it is a comment again rather than text within one. A fourth block
  of the
  same shape goes with them.

  The rest is documentation that no longer describes what it sits
  on: two
  parameter lists that name one argument and leave the other, a
  parameter
  whose name was taken from the first word of its own description,
  blocks
  left behind on declarations that are commented out, whose
  parameter lists
  were then carried down to the next function that still exists,
  and an
  angle-bracketed placeholder in prose that was read as markup.

  Rendering the two document sets before and after gives the same
  pages and
  the same entries, so this is the warnings and nothing else.

2026-08-26 14:38  aleidinger

  IAMStreamConfig::GetStreamCaps() describes what the encoder can
  produce, and
  it built each answer by copying the output pin's own media type
  and writing
  an MP3 format into the copy. That type carries no format block
  before the pin
  connects, which is the state an application enumerating formats
  finds it in,
  and none afterwards either when the pin has connected as a stream
  - which is
  what a file writer downstream asks for. In both cases the write
  went through
  a null pointer and the application taking inventory of the
  encoder crashed.

  The entry is now built from the capability table, so what the pin
  happens to
  be connected as no longer decides whether the call works.

  The index one past the last entry was accepted as well. It read
  the zeroed
  slot after the table and divided by its 0 Hz sample rate; it is
  refused now,
  as is the same index on the side that fills the table in, where
  the bound was
  tested after the store rather than before it.

  The filter-graph test asks for the capability list in both pin
  states, and
  for the boundary indices. Reported by an anonymous user, bug
  ticket #424.

2026-08-26 14:38  aleidinger

  The nine tag options had a row apiece in the reference's index
  and nothing
  in the body for the row to link to, as did the two options that
  choose how
  tag text is encoded - the third of those three was described and
  they were
  not. A twelfth link named the decoding sense of -t, whose entry
  exists under
  another name.

  Each now has an entry. What they say is what the built-in help
  and the
  manual page already said, so the three accounts agree; --tv also
  gains what
  neither of them mentions, that setting the same frame twice
  replaces it
  rather than adding a second one.

  USAGE is generated from this file, so a link with nothing behind
  it came out
  there as a heading with nothing under it. There are no such links
  left.

2026-08-26 14:38  aleidinger

  Fourteen of the seventy-five long options the parser accepts had
  no entry in
  lame(1), --nogaptags and --flush among them - the first of those
  is the
  complaint the bug report about this documentation opens with.
  Each now has
  one, in the section it belongs to rather than appended at the
  end, and each
  says what the built-in help and the HTML reference already said
  about it, so
  the three accounts agree.

  The page renders with no warnings from groff, and every long
  option is now
  the subject of an entry rather than merely mentioned somewhere in
  the prose,
  which is the weaker thing a search for the name would have shown.

2026-08-26 14:37  aleidinger

  USAGE is the plain-text form of the documentation, and it was
  kept beside
  the HTML by hand. It had drifted: it named 61 of the 75 long
  options the
  parser accepts - two of the missing ones were added in the round
  that found
  this - and misspelled --resample in a sentence explaining how to
  switch
  resampling off, which had been reported and left for years.

  It is now written by a script from doc/html/usage.html and
  doc/html/detailed.html, both of which have to be edited for a new
  option or
  a new example anyway. The file says where it comes from.

  The examples that used to sit at the top of it now sit on the
  Usage page,
  which is where the rest of the introduction is, with two more
  beside them:
  raw PCM through a pipe, and filtering explicitly at a low
  bitrate. The list
  of the scripts in misc/ moves there too, and gains the one that
  was never
  mentioned.

  Every example in the documentation has now been run, which none
  of them ever
  had been. Four did not work as printed: three of the --cbr
  examples were
  written without the file names, and the fifth was the synopsis
  rather than a
  command. What each of those three says the encoder will do was
  measured, and
  is right.

  Generating the text also made two gaps in the HTML visible:
  --id3v2-utf8 and
  --ignorelength were described nowhere, and three links from the
  index table
  pointed at anchors the body does not define.

2026-08-26 14:37  aleidinger

  Tag text given on the command line is converted from the locale's
  character
  set into the one the tag needs. That conversion stops at the
  first character
  it cannot produce, and its result was discarded, so a value the
  locale
  cannot express was written cut off at that point and nothing was
  said. On a
  machine whose locale is plain ASCII - which is what a process
  gets when the
  requested locale is not installed - that is every accented
  character.

  What could be converted is still written, since a transliterating
  conversion
  is what was asked for, and the value that lost part of itself is
  now named
  along with the encoding it could not be written in. A run that
  converts
  cleanly says nothing, and --silent covers these messages as it
  covers the
  other tag ones.

  The three converters had the same body apart from two encoding
  names and, in
  one of them, a byte-order mark to leave room for, so they are now
  one. Three
  copies were three places for the answer to go unread.

2026-08-26 14:36  aleidinger

  The encoder's output pin is built on CTransformOutputPin, and its
  interface
  query handed anything it did not recognise to CBaseOutputPin
  instead - the
  class below that. What CTransformOutputPin answers for itself is
  seeking:
  it passes IMediaSeeking and IMediaPosition back to whatever feeds
  the
  filter's input, so that an application can ask the graph how long
  the stream
  is and where it is. Skipping it, the pin answered E_NOINTERFACE
  and a graph
  containing the filter could not be seeked.

  The filter object's own query already goes to its direct parent;
  this makes
  the pin agree with it.

  The filter-graph test gains the arm that distinguishes the two:
  with the
  input pin connected, the output pin is asked for both interfaces
  and for the
  duration of the stream. Asking for the duration as well is what
  separates a
  pin that answers the question from one that also knows the
  answer.

2026-08-26 14:36  aleidinger

  The heading above the encoding progress display reserved six
  digits for the
  frame counter. A file long enough to need more than that pushed
  every column
  of the row out from under the heading it belongs to, which is
  what the
  counter is read against.

  The width is taken from the number of frames the file will
  produce, decided
  once when the heading is printed and used for every row after it,
  so the two
  cannot drift apart. It is never narrower than the six digits it
  always was.

  The decoding display is left as it is: its line has no heading
  above it, so
  there is nothing for it to line up with.

2026-08-26 14:36  aleidinger

  doc/html assigned to docdir, which is one of the standard
  directory
  variables configure already sets and --docdir already controls.
  Assigning
  to it discarded whatever the user had asked for, so the pages
  always landed
  under the same place no matter what was requested.

  The pages keep their own subdirectory below the documentation
  directory,
  and it is now named for this package rather than reusing htmldir,
  which is
  another variable configure owns and which already means the
  directory the
  HTML documentation goes in.

  The default location does not move.
2026-08-26 14:36  aleidinger

  --enable-debug arranges for floating point exceptions to raise a
  signal
  rather than pass silently. On Unix that was compiled wherever the
  operating
  system is Linux, which is two guesses at once: it reaches for a
  header that
  belongs to GNU libc, and it uses the mask names of the x87 unit.
  Android and
  musl are Linux and have neither, so the build stopped there; a
  Linux machine
  with no x87 stops on the second half for its own reason.

  Configure now asks for what the code uses. The first choice is
  feenableexcept(), which needs no architecture names and covers
  the systems
  the x87 path never reached - the BSDs, and Linux on anything
  without an x87.
  Where it is absent the x87 path remains, and where the header
  arrives without
  the mask names, neither is compiled and a debug build does
  without the aid.

  Whether an armed exception then traps at all is the hardware's
  business: an
  AArch64 implementation need not offer trapping exceptions, and
  there the call
  succeeds and execution carries on.

  Nothing here is compiled into a normal build.
2026-08-26 14:36  aleidinger

  Both --clipdetect and --replaygain-accurate work by decoding the
  stream as
  it is encoded and measuring the result. That measurement reads
  the decoded
  samples in the encoder's own scale, where full scale is 32768;
  the decoding
  library hands them back normalised to one. The two have disagreed
  since the
  decoder was replaced, by a factor of 32768, and neither option
  has worked
  since: --clipdetect could not report clipping under any
  circumstances, and
  --replaygain-accurate returned the same figure for every input -
  a figure
  so far outside the range the tag can express that LAME warned
  about it.
  --replaygain-fast, the default, analyses the input rather than
  the decoded
  output and was never affected.

  The samples are brought into the encoder's scale where the
  decoder's output
  crosses into it, rather than at each of the places that read
  them, so the
  function's declaration and its callers agree again and a future
  caller gets
  what the declaration promises. It now says what that scale is.

  The encoded audio does not move. What changes is the ReplayGain
  information
  in the LAME tag, and only when one of the two options is given.

  A unit test covers the scale, which nothing did before - it is
  not visible
  in any signature, which is why the change went unnoticed. The
  test asks the
  question without naming the factor: the same stream decoded
  through the
  clipped path, whose scale its type fixes, must give the same peak
  as the
  unclipped one.

2026-08-26 14:35  aleidinger

  LAME computes the ReplayGain figures and stores them in its own
  tag. The
  new --replaygain-id3v2 writes them additionally as the two
  user-defined
  ID3v2 text frames REPLAYGAIN_TRACK_GAIN and
  REPLAYGAIN_TRACK_PEAK. It is
  off by default.

  The figures are not known until the audio has been encoded, and
  the tag is
  written before it, so the frames are reserved with placeholders
  and
  overwritten in place afterwards - the same way the LAME tag frame
  is
  filled in. The values take the form the ReplayGain specification
  gives,
  which is not a fixed width, so the reservation asks for a few
  bytes of
  ID3v2 padding that the finished frames give back. That the
  rewritten tag
  really is the length of the one already in the file is checked
  before
  anything is written, and a mismatch leaves the file alone rather
  than
  overwriting the audio behind the tag.

  The peak is a by-product of decoding while encoding, so its frame
  is
  written only where something measured one. Three situations
  produce no
  frames at all, each saying so rather than leaving a placeholder
  behind: an
  output that cannot be written to twice, an input whose own tag is
  passed
  through unchanged, and ReplayGain analysis switched off.

2026-08-26 14:32  aleidinger

  --preserve-modtime copies the input file's modification and
  access times
  onto the output, when encoding and when decoding alike. It is off
  by
  default. Without it every file a re-encoded collection produces
  carries
  the moment of the run, and a library that was ordered by date no
  longer
  is.

  The times are read before the input is opened, because reading a
  file
  updates its access time: taken at the end, what would be
  preserved is
  the moment of the encode rather than anything the input had.
  Creation
  time is left alone - there is no portable way to set one.

  Standard input and standard output have no file to take the times
  from
  or to give them to, so a pipe on either side is passed over
  silently. A
  named file that could not be stamped is reported.

2026-08-23 08:45  aleidinger

  While encoding, the figure under the histogram was the average of
  the rates
  the individual frames were coded at, weighted by how many frames
  used each.
  That is not the bitrate of the file: the frames differ in size
  from their
  nominal rate, and the difference, while small, is exactly what
  the display is
  asked about.

  The frontend writes every one of those bytes and can divide them
  by their
  playing time. The tag frame is left out of the total, since it
  carries
  metadata rather than audio and is not among the frames counted
  alongside it -
  with it in, a constant excess would be reported, largest on the
  shortest
  files. Constant bitrate encodes therefore still display their
  nominal rate.

  Reported by Elio Blanca, patch ticket #65. The patch there
  reaches the same
  figure through a new library entry point over an internal
  counter; the counter
  has not yet seen the tag frame or the flush when the display is
  drawn, and the
  number the frontend already holds needs no addition to the
  library's
  interface.

2026-08-23 08:45  aleidinger

  libmp3lame asks libtool to link the shared library against an
  export list, so
  that only its documented interface leaves the object. libtool
  does that with
  whatever the host provides, and a toolchain that provides nothing
  of the kind
  could not build the library at all - reported for tcc, which
  links executables
  itself and rejects the option outright.

  configure now asks libtool whether such a link works and leaves
  the export
  list out where it does not, saying so on the console and in its
  summary,
  because a library built that way exports everything it defines.
  The question
  goes to libtool rather than to the compiler, since the mechanism
  differs
  between hosts and testing for any one of them would discard the
  export list
  where it works perfectly by another.

  Reported by Elio Blanca on the lame-dev list.
2026-08-23 08:44  aleidinger

  The frontend calls strnlen in six places and nothing tested for
  it, so a
  system predating C11 and POSIX.1-2008 could not link the tools -
  reported on
  Mac OS X 10.5.8. configure now asks for the function, and the
  frontend
  supplies its own where the answer is no.

  The replacement is a bounded scan rather than a call to strlen.
  Each of these
  call sites reads a buffer that need not contain a terminator at
  all, which is
  why they were written bounded, and substituting strlen would put
  back the
  unbounded read they exist to avoid.

  Reported by Robert Kausch on the lame-dev list.
2026-08-23 08:43  aleidinger

  The optimisation and security hardening flags configure adds were
  chosen by
  compiling a trivial program with each one. Several of them make
  the compiler
  emit references to a support library, so a toolchain can accept
  the flag,
  pass the probe, and then fail to link anything built with it -
  reported on
  Haiku, where the stack protector needs a library the system does
  not ship.
  The probe now links, which is the question it was meant to ask.

  The flags chosen on a working toolchain do not change; the
  linker-flag probe
  beside it already worked this way.

  Reported by Robert Kausch on the lame-dev list.
2026-08-22 11:57  aleidinger

  The block describing the tag listed the table of contents before
  the frame
  count and the stream size, put the LAME tag at 20 bytes, and
  totalled to a
  figure matching neither of the two defines it sat above. The
  writer emits
  those fields the other way round: the six it counts are
  VBRHEADERSIZE's 120
  bytes, and the 36-byte LAME tag that follows brings
  LAMEHEADERSIZE to 156.
  Each define now carries its own sum.

  Reported by Vincent HO-SUNE on SourceForge (patch #100). The same
  ticket also
  sets a further bit in the header flags word. That part is not
  taken here.
  Nothing is known to read it - the LAME tag is found by its
  version string,
  here and everywhere else - while setting it would alter the
  header of every
  file the encoder writes, on Xing headers as well as on the Info
  headers it is
  named for.

2026-08-22 11:57  aleidinger

  Input and output sample rates that agreed to about four digits
  were treated
  as equal and the audio was passed through unresampled. That was a
  guard
  rather than a policy: a resampling ratio very close to one used
  to be rounded
  to an exact integer, which chose the wrong filter length and let
  the window
  index run past the precomputed filter table. The rounding was
  corrected in
  2015; sample rates are integers, so equality is the whole
  question. The TODO
  entry that recorded the workaround goes with it, and that list is
  a bullet
  list now, so retiring an entry no longer renumbers the rest.

  A unit test states the decision over rates that straddle the
  width of the old
  guard, including the two that sat on its edges, and encodes
  across a
  one-hertz mismatch end to end, so the path that used to fault is
  exercised on
  every run.

  Reported, with a patch, by Riley Gabriel on SourceForge (patch
  #101).

2026-08-22 11:56  aleidinger

  When an input file cannot be read to the end, the frontend's
  readers say so,
  but the encoding and decoding loops both ended on the same
  condition as a
  clean end of input. A truncated output file was written, nothing
  was printed,
  and the process reported success, so a caller in a script had no
  way to tell a
  finished encode from an abandoned one.

  Both loops now stop where the read failed, name the failure, and
  exit
  non-zero - the status a missing input file has always produced.
  Output for
  input that reads to the end is unchanged, byte for byte.

  A unit test drives the built frontend over a deliberately damaged
  file on both
  paths, with a clean input and a missing one beside it, so it can
  pass neither
  on a build where everything fails nor on one where nothing does.

  Reported, with a patch for the encoding case, by Van de Bugger on
  SourceForge
  (bug #513).

2026-08-21 12:53  aleidinger

  Describes the threshold formula and the curve types built on it,
  the Bark
  conversion, and the adjustment that scales the threshold to the
  loudness of
  the granule - including why that adjustment responds
  asymmetrically, and that
  switching it off is the only way to encode against a threshold
  making no
  assumption about playback level.

  The long-block analysis window is recorded as a to-do rather than
  a fact: the
  tree says the choice makes no real difference and does not appear
  to have
  measured it, and the two candidates differ in exactly the
  property the
  tonality estimate depends on.

2026-08-21 10:04  aleidinger

  Linking a program against a static libmp3lame through pkg-config
  yields
  only -lmp3lame. lame.pc names no private dependencies, so the
  math
  library is unresolved in every build, and libmpg123 as well
  wherever the
  decoder is configured in.

  Name them from the same configure decisions the library is built
  with.
  libmpg123 goes in Requires.private, which also brings its search
  path and
  its own private libraries; the math library has no pkg-config
  file of its
  own, so it goes in Libs.private, as whichever library configure
  selected.

  Only what libmp3lame itself links is named. The command line
  tools use
  several further libraries, and none of them belongs in a file
  that
  describes the library.

  A unit test compares the file with libtool's record of the link
  in both
  directions, so it can neither fall behind what the library needs
  nor
  offer a consumer more than it does.

  Reported with a patch by Maarten on SourceForge (bug #526).
2026-08-21 10:03  aleidinger

  The model carried no reference documentation, and the account in
  its file
  header no longer matched the encoder: it described two tonality
  estimators
  where there is one, an optional additive-masking mode that is not
  optional,
  and an unpredictability term that no longer exists.

  That header is replaced with a description of what the model
  computes and in
  what order, and every function and tuning constant gains one. Two
  constants
  are described as reachable only from disabled code, because that
  is what they
  are; the pre-echo control they belong to now runs after the
  mapping to
  scalefactor bands, where the position of an attack inside the
  granule is
  known.

2026-08-16 17:48  aleidinger

  The RTP version is 2 and the header's version field is two bits
  wide, but the
  field was declared signed, so the value does not fit and a
  compiler that
  rejects a truncation which changes a constant stops the build
  outright. The
  sequence number has the same shape: sixteen bits, seeded from a
  random value
  that uses all of them, and read back negative ever since.

  Nothing about the packets changes. The header goes on the wire by
  casting the
  structure to four words and putting each into network byte order,
  so what is
  sent is the bit pattern rather than the value, and that pattern
  is the same
  under either declaration - as the unit test covering the emitted
  packets
  asserts, version and payload type and an advancing sequence
  number included.

2026-08-16 12:01  aleidinger

  The property sheet holding the client components' common compiler
  settings
  was not listed among the files a distribution tarball is built
  from, so a
  release did not carry it. All five client projects import it
  without a
  condition - the ACM codec and the DirectShow filter as well as
  their tests -
  and an import naming a file that is not there stops the project
  from loading
  rather than falling back on a default, so the client solution
  could not be
  opened at all from an unpacked release. Working copies were
  unaffected.

2026-08-16 10:36  aleidinger

  Loading a configuration and saving one were not the same shape.
  The load
  side is a public method the driver calls when it is created. The
  save side
  was a method with an empty body next to a writer that required
  the
  configuration file to already exist and to already be well
  formed: it read
  the file, and returned having written nothing when that read
  failed.

  The installer lays a configuration file down beside the codec, so
  this
  normally holds. When it does not - the file removed, emptied or
  damaged -
  the settings dialog appeared to work and nothing was kept, with
  nothing said
  about it, and the next load went back to the defaults.

  The writer now builds the elements it needs when they are not
  there, so a
  save succeeds against a missing or empty file, and the empty
  method is the
  counterpart its name promised: it writes the parameters the
  object holds to
  the configuration it was loaded from. The dialog saves through
  it.

  Loading still writes nothing when there is no file to read. The
  defaults
  stand until something asks for a save, rather than every instance
  of a driver
  writing into the directory the codec was installed into, for a
  change the
  user did not make.

  Also here, in the same function: a configuration entry carrying
  no name was
  asked to compare its name, and the file is edited by hand often
  enough for
  that to matter.

2026-08-16 10:35  aleidinger

  The codec looks up a root element and a child of it in the file
  it keeps
  beside itself, and then uses both without asking whether either
  was found.
  A file that parses as XML but is shaped some other way makes one
  of them a
  null pointer. Five of the six places that read the file did this;
  the sixth
  already checked, and is what the other five now look like.

  The file is hand-editable and is exactly what a failed write
  truncates, so
  this is not a malformed-input case so much as an ordinary one. It
  matters
  more than the same mistake elsewhere would: this class runs
  inside a driver
  that Windows has loaded into some other application's process, so
  following
  a null pointer takes that application down rather than the codec.

  A file that cannot be read at all already leaves the defaults in
  place, and
  that is now what a file that reads but is not ours does too.

  The tests cover three shapes of it, and check the values
  afterwards rather
  than only that nothing crashed - a build that stopped opening the
  file would
  otherwise pass. Their output is now unbuffered, because a test
  that can take
  its own process down loses a buffered transcript exactly when it
  is needed.

2026-08-16 10:35  aleidinger

  The class declared a method for saving parameters out of the
  config dialog
  that has no definition anywhere. What looks like one is inside a
  block
  comment, because the line meant to close that comment has a space
  in the
  middle of it, and its only call site was commented out as well -
  which is why
  the codec still linked.

  The dialog already saves through the method it calls on OK, so
  nothing was
  waiting on this. What it cost was a reader's time: it is among
  the first
  things found when looking for where a configuration is written.

2026-08-16 10:34  aleidinger

  The two cells that build the Windows client components stopped at
  the smoke
  test, which reports that each DLL loads and exports what it
  should. They now
  go on to run the tests that drive each component through the
  framework it
  exists for, so a cell answers what the component does and not
  only that it
  was produced.

  The filter's cell builds one project rather than the solution, so
  the program
  that exercises it is named there too; without that the cell would
  look for a
  binary nothing in it built. The codec's cell runs the filter's
  test as well,
  where it reports a skip, since that cell does not build the
  filter.

  Every step but the last now carries its own status check. Only
  the last
  command's code reaches the caller, so a failure earlier in the
  sequence was
  previously reported by whatever ran after it.

2026-08-16 10:34  aleidinger

  The filter had no test of what it does once loaded. This adds a
  console
  program that takes the built binary and obtains the filter from
  the DLL's own
  class factory - the only thing a registration adds is the CLSID
  lookup - then
  lets the graph manager do the rest: insert the parser the source
  needs,
  negotiate a media type across both pin connections, and stream a
  WAV file
  through the encoder into a file.

  What comes out is read back as MPEG frames rather than counted as
  bytes, and
  the filter's own property interface is exercised once its input
  pin is
  connected, which is where its header says settings hold rather
  than being
  overridden by the media type's defaults.

  The filter is built only where the DirectShow base class sources
  are laid
  out, so the test skips when there is nothing to load, and takes a
  switch that
  turns the same absence into a failure for a caller that expects
  one.

2026-08-16 10:33  aleidinger

  The rate and configuration checks compile the codec's sources in,
  which says
  nothing about the codec Windows actually loads. This adds a
  second part that
  takes the built binary and hands it to the ACM: the framework
  registers the
  driver for the calling process alone - no registry entry, no
  administrator -
  and then does the message dispatch, the format negotiation and
  the buffer
  handling, as an application converting audio would.

  A second of a sine wave is encoded and the result is read back as
  MPEG frames
  rather than counted as bytes. A byte total that comes out low
  cannot
  distinguish a tail the encoder never flushed from a bitrate it
  quietly
  substituted; the frame headers can.

2026-08-16 10:33  aleidinger

  Neither Windows client component has a test of what it computes.
  The
  autotools suite cannot reach them - both are distributed but
  never compiled
  there - and the test project already in the clients solution
  exercises the
  encoder library rather than either client.

  This adds a console program that compiles the codec's own sources
  in and
  asserts the sample rate smart output mode offers for a given
  source and
  bitrate, and that a configured ratio with a fractional part
  survives being
  written and read back. Each rate case is paired with the
  arithmetic the
  function used to have, which has to answer differently, so a
  build where the
  call had been dropped would not pass.

  The assertions come from a header in the tree rather than a test
  library, so
  the tests run for whoever unpacks the distribution with nothing
  else
  installed.

2026-08-16 10:32  aleidinger

  The decoding class declares a member that has never been defined
  and never
  been called. Nothing in the ACM's own interface asks for one: the
  output
  sample rate of a decoded stream is the one the destination format
  already
  carries, and the driver hands it straight to the stream object.
  Only the
  encoding side derives a rate, because only encoding may choose a
  different
  one.

2026-08-16 10:32  aleidinger

  One entry for both: what a user of the codec sees is a single
  change to
  how smart output mode behaves. The affected format pairs are
  named,
  because a conversion that resamples where it did not is worth
  being able
  to recognise.

2026-08-16 10:31  aleidinger

  In smart-output mode the codec derives an output sample rate from
  the
  compression ratio and then refuses any conversion whose
  destination does
  not match it, so this ratio decides which conversions are
  possible at
  all. Every operand of the expression is an integer, so the
  division
  truncated before the comparison and a ratio of 13.7 was treated
  as 13.

  Three source and destination pairs are affected, all of them at
  that
  ratio: 24 kHz stereo at 56 kbps, 48 kHz mono at 56 kbps and 48
  kHz
  stereo at 112 kbps. Each of them now downsamples as intended
  instead of
  keeping the source rate.

2026-08-16 10:31  aleidinger

  The smart-output threshold is a compression ratio, and the ratios
  it is
  compared against are fractional - 13.78 for 44.1 kHz stereo at
  128 kbps
  against a default threshold of 15 - so the fractional part is
  where the
  setting does its work. It was stored as a whole number, which
  left a
  configured 2.5 working for the session and floored on the next
  save.

  Both directions now go through the C locale rather than the
  host's. The
  codec is loaded into whatever application asked for it, so the
  decimal
  separator in force is that application's: without this, a ratio
  one host
  wrote would read back wrong on the next. Every other value in the
  file
  is a whole number, a flag or a name, so nothing written by an
  earlier
  build changes meaning, and a whole ratio is still written whole.

2026-08-16 10:31  aleidinger

  The ACM codec and the DirectShow filter build again, but neither
  had ever
  been measured against the warning level the rest of the tree is
  held to.
  At /W4 they were not clean, and neither was the small sample
  encoder that
  sits in the same solution.

  Most of what the level reported is not this project's code: the
  vendored
  XML parser and the DirectShow base classes, which the filter
  compiles
  directly because it derives from the classes they implement.
  Neither can
  be acted on without forking it, so both are now compiled at their
  own
  author's warning level and the bar measures what is left.

  Of the rest, the unreferenced formal parameters are the case the
  library
  already suppresses for this compiler - debug-output stubs and
  window
  procedures that must accept a signature they do not use - so the
  clients
  now share that policy instead of being the only place it does not
  apply.
  The deliberate narrowing conversions are cast at the site, with
  what
  bounds the value written beside them, rather than disabled
  wholesale.

  The remainder was ordinary: an assignment used as a condition,
  three
  locals that were never read, and two returns after a switch whose
  every
  case already returns.

  Two narrowing conversions in the ACM configuration writer are
  left alone.
  They put a fractional ratio into an integer attribute, so what
  they change
  is a stored value and not only its type; that is a question about
  the
  configuration format and is handled on its own.

2026-08-16 10:30  aleidinger

  Each identifier is written twice: once as the registry spelling
  in a comment
  and once as the numbers the compiler reads. All four disagreed,
  every one of
  them in the second field, and nothing in a build compares the
  two.

  The numbers are what the filter registers and instantiates under,
  so the
  comments are what changes. They are also the form a reader copies
  into a
  registry entry or a bug report, where the wrong value points at a
  class that
  does not exist.

2026-08-16 10:30  aleidinger

  One entry for the whole set, since what a user sees is a single
  change: two
  components that did not build now do.

2026-08-16 10:29  aleidinger

  The build matrix covered the main solution and never the clients
  one, so
  neither the ACM codec nor the DirectShow filter was built by
  anything that
  reports a result. The codec needs nothing beyond Visual Studio
  and is therefore
  always built; the filter is built where its base class sources
  are laid out,
  and the generator says which cells it did not produce and why,
  the same way it
  already does for the optional libraries.

  Both cells end in a smoke test whose exit status is the cell's,
  because a clean
  build answers a different question than the one that matters for
  these two.
  They are DLLs that Windows loads into another program's process:
  the test loads
  each one, which runs its initialisation, resolves the entry
  points it exists to
  provide, and reads its import table for a runtime that would have
  to be shipped
  beside it. The import table is read from the binary rather than
  taken from the
  project settings, since that is the only place the answer
  actually lives.

  The setup script lays the base class sources out like the other
  dependencies.
  Because they are a folder inside a sample repository rather than
  a release
  archive, it accepts either the repository archive or just that
  folder, and
  finds the right directory by a file only the base classes have
  instead of
  trusting the shape of the archive.

2026-08-16 10:28  aleidinger

  The build instructions asked for an SDK that Microsoft retired
  years ago, and
  for a solution inside it to be converted and built first. What
  the filter needs
  is the base class sources, which are published on their own, and
  unpacking them
  is the whole setup.

2026-08-16 10:28  aleidinger

  Building the filter used to mean installing the Windows SDK 7.1,
  opening a
  solution from its samples folder, converting it and compiling two
  of its
  configurations first. That SDK has been retired for years, and
  none of it was
  ever necessary: the base classes compile against the current
  Windows SDK with
  the current toolset, and what the filter actually needs from them
  is their
  source, because the classes it derives from are implemented in
  the .cpp files.

  The sources are now compiled into the filter and configured the
  way every other
  external dependency here is configured - one switch and one path
  in a property
  sheet - so getting them amounts to unpacking a folder. They are
  treated as
  external headers so that their warnings stay theirs, and the
  filter is not
  selected for building unless they are present, the same
  arrangement the
  analyzer has with its toolkit. Building it without them says
  which switch to
  set instead of failing on a missing include.

2026-08-16 10:27  aleidinger

  More than half the unresolved symbols were the DirectShow class,
  interface and
  media type identifiers. They live in a library the project never
  listed, so
  every one of them was missing.

  The rest were the C runtime, and the cause was the project's own
  entry point
  override. Since Visual Studio 2015 the runtime is three
  libraries, and the
  directives naming two of them arrive with the startup object that
  the linker
  selects for the entry point it chose itself. Override that and
  the other two
  are never searched.

  Dropping the override alone would have been a silent regression
  rather than a
  fix: with no DllMain of its own the filter gets the runtime's
  do-nothing stub,
  links cleanly, and never initialises. It now provides one that
  forwards, so the
  runtime comes up first and the filter second.

  The filter is also a DLL that Windows loads into another
  program's process, and
  it now links the static runtime for the same reason as the codec
  next to it.

  Finally the project and the linker disagreed about the name of
  the file being
  produced.

2026-08-16 10:26  aleidinger

  The resource script included an MFC header while the project is
  configured
  without MFC, and the Build Tools editions carry no MFC at all, so
  the resource
  compiler stopped before anything reached the linker. The non-MFC
  equivalent
  supplies everything the script uses.

  The codec is a DLL that Windows loads into another program's
  process, where a
  missing redistributable is indistinguishable from a broken codec.
  It now links
  the static runtime, which is what libmp3lame and lame.exe have
  always used: the
  codec was the one part built against the DLL runtime while
  linking a static
  library built against the other.

  Its module definition file also declared a library name and a
  description.
  Neither has an effect on this target and both only produced
  linker warnings.
  The export list is what the file is for.

  The readme asked for a development kit that has not been
  available for two
  decades. The Windows SDK supplies the one header that was needed
  from it, and
  the other has been in the source tree all along.

2026-08-16 10:26  aleidinger

  The <ctype.h> functions are defined for the values of an unsigned
  char
  and for EOF, and nothing else. The seventeen call sites that
  passed a
  plain char directly could reach them with a negative value for
  any byte
  above 0x7F - on glibc, an index taken from before the start of
  the
  classification table. Ordinary input reaches them: a tag field or
  a
  genre name with an accented letter, and a command line with one.

  The two ID3 helpers that need this in several places now say it
  once.

2026-08-16 10:25  aleidinger

  When the upper part of a granule is zero the quantization loop
  skips the
  remaining bands by setting the band index one past the last one.
  The
  previous-noise cache is still consulted at that index in the same
  pass,
  and for a short block that index is one past the end of the cache
  array,
  so the branch it decides was taken on whatever followed the array
  in
  memory rather than on a noise value. Restrict the lookup to
  indices the
  cache has.

  The assertion a few functions further down stated only the upper
  half of
  the range its two reads need; it now states both.

2026-08-09 17:56  aleidinger

  Two vector routines were carried unreachable, behind environment
  variables and
  an alpha-only build, so that the one thing nobody could answer
  from a desk
  could be answered from a machine: what they cost inside a real
  encode. Testers
  on two microarchitectures have now answered it, twenty-five runs
  an arm in both
  orderings, and neither routine earns its place.

  The scalefactor-band noise estimate costs about five percent of a
  variable
  bitrate encode where it runs at all, and cannot be told from zero
  on the other
  part. Its reduction is pinned to a fixed association so that
  every processor of
  an architecture produces the same bits, and that pin does not
  widen with the
  registers, so the extra lanes buy the cost of entering them and
  nothing else.

  The Huffman table search splits by vendor, a small gain on one
  and a cost on
  the other, and it is reached from both the constant and the
  variable bitrate
  paths - so there is no setting at which it could be turned on for
  everyone
  without the mode test the dispatch ladder exists to avoid.

  The tier above AVX2 keeps the routine that did earn it, the
  quantization loop.
  Nothing a user can observe changes: no released version compiled
  either of the
  removed routines, and no build ran them unless its environment
  asked.

  The reasoning, the numbers and what they were measured against
  are in the
  internal dispatch documentation, next to the older decisions of
  the same shape,
  because a routine that was written and then rejected is exactly
  the work that
  gets done twice if the result is not written down.

2026-08-09 13:46  aleidinger

  The encoder delay and padding are read into a local that is left
  uninitialised and fetched by a call whose result was discarded.
  Nothing
  today makes that call fail, so nothing today goes wrong; but the
  value
  goes straight out to the caller as a count of samples to trim,
  and there
  is no version of that being worth leaving to whether a library
  keeps
  behaving as it does now. A call that does not answer now reports
  the
  figure as unavailable, which is what every caller already
  handles.

  That is also the more useful reading of -1, and the documentation
  gave
  the other one: it said the figure did not fit. It usually means
  the
  stream never carried it, since these two live in the LAME tag and
  most
  of what a decoder meets has no such tag. A caller told only about
  overflow would treat an ordinary file as a damaged one.

2026-08-09 13:46  aleidinger

  hip_decode_init() hands back nothing where the library was built
  without
  libmpg123, and its documentation tells callers that checking the
  result
  is enough, because a caller who skips the check meets the same
  absence at
  the first decode instead, as an error. One of the five decoding
  entry
  points kept that promise. The other four read the handle first,
  so what
  a caller actually met was a crash - and only in a library that
  does have
  a decoder, which is the configuration where the check is easiest
  to
  forget.

  The guard goes where all of them converge rather than into each,
  and the
  existing one stays: it is the only one there is in a build with
  no
  decoder, where none of the shared path is compiled. The three
  return
  descriptions that did not mention a null handle now do, so the
  five read
  alike.

2026-08-09 13:45  aleidinger

  The decoding half of the library had three tests, all about a
  handle
  that was never created. What a decoder does with a stream this
  library
  encoded had no coverage: what it reports about the frames,
  whether one
  call returns what several return in pieces, and where the encoder
  delay
  comes from - which is the only reason to prefer one entry point
  over
  another.

  The tests skip rather than fail where the library was built
  without
  libmpg123, so one file covers both configurations and the
  decoderless
  build is checked rather than excluded. The obsolete entry points
  need no
  decoder at all. What they promise is to stay inert, and that
  includes
  not writing to the buffers they are handed - worth pinning
  precisely
  because nothing else would notice if it stopped being true.

2026-08-09 13:44  aleidinger

  The RTP socket test asked for Winsock only where the compiler is
  not
  MinGW, so on a MinGW toolchain it took the POSIX branch and
  stopped at a
  header that does not exist there. The build stops at the first
  target
  that fails, so this cost not that one test but every unit test on
  that
  toolchain.

  rtp.c, which the test compiles in and shares a socket with, has
  always
  spelled the same question the other way, and the two have to
  agree: the
  shared socket is declared in terms of a type only one of the
  branches
  defines. The receive timeout goes with it, since Winsock wants
  milliseconds where the POSIX call wants a struct.

2026-08-09 13:44  aleidinger

  The integer encode entry points each declare a different input
  scaling,
  and nothing recorded what that means for the stream they produce.
  Fed
  the same audio at the scaling each one asks for, they agree byte
  for
  byte. That is now a test rather than something to be
  rediscovered, and
  it comes with the same audio at the wrong scaling, so the
  agreement
  cannot quietly come to hold for no reason.

  The post-encode statistics, the two LAME tag calls and the two
  reporting calls had no coverage at all. The histograms are pinned
  through their invariants - what they sum to, and whether the two
  dimensional tables agree with the one dimensional ones - rather
  than
  through any particular set of counts, so a future encoder change
  moves
  them without breaking anything.

2026-08-09 13:44  aleidinger

  The WAVE reader guarded only against a width of zero, so any
  other value the
  header declared was taken at face value. Integer widths it has no
  case for were
  caught later, by the sample reader, in a message naming neither
  the file nor the
  field.

  Floating point data was worse off. Such a file is read at 32 bits
  and converted;
  declared at any other width it was unpacked as integers of that
  width and the
  buffer then reinterpreted as floats, which produced noise and no
  diagnostic
  anywhere along the way.

  The accepted widths are now settled where the header is read,
  from what the
  reader implements: 8, 16, 24 and 32 bit integers, and 32 bit
  floating point.
  The AIFF reader has enumerated its widths all along; the two now
  agree.

2026-08-09 13:43  aleidinger

  Every other function declaration in the installed header pins its
  calling
  convention explicitly; this one relied on whatever the consuming
  project's
  compiler defaults to. A caller built with a non-default
  convention therefore had
  no agreement with the library about this entry point alone.

  The exported set, the symbol's name and the generated code are
  all unchanged.

2026-08-09 13:43  aleidinger

  The reference described the resampling but not what becomes of
  the input rate
  itself. It is recorded nowhere in the stream: a frame names its
  own sampling
  frequency from the fixed set the format defines, so a decoder
  reports the rate
  LAME encoded at, and the rate the material arrived at cannot be
  recovered from
  the file.

  The accepted range is now stated as well. There is no upper bound
  beyond the
  parameter's own type, and rates far above anything the output
  formats allow are
  resampled like any other.

2026-08-09 13:42  aleidinger

  A WAVE header states its sample rate in 32 unsigned bits, while
  the encoder
  takes that rate as a signed integer. A file declaring a rate in
  the upper half
  of the field's range was converted before anything examined it,
  and the refusal
  that followed reported the converted value - a header claiming
  4294967295 Hz
  was refused as a sample rate of -1, a number appearing nowhere in
  the file.

  The rate is now checked while the declared value is still intact,
  so such a
  header is refused as the malformed field it is and the message
  names the rate
  the file actually carries. Nothing the encoder can use is
  affected: the high
  rates it resamples down are accepted as before, and the accepted
  range now ends
  exactly where the encoder's own does.

  The AIFF reader already checks its sample rate this way; the two
  readers now
  agree.

2026-08-04 16:32  aleidinger

  The two environment variables that select the experimental
  AVX-512 kernels were
  read wherever the question was asked. One of those places is the
  dispatch of the
  scalefactor-band noise estimate, which a variable-bitrate encode
  enters millions
  of times, so a machine running the AVX-512 tier walked the whole
  environment
  block on each of them - and did so precisely when the variable
  was unset, which
  is the arm anyone measuring the experiment uses as their
  reference.

  The cost is large enough to be mistaken for the thing under test.
  It appears
  only on that tier and only in variable-bitrate mode, because
  those are the
  conditions the gate tests, so it wears the shape of a processor's
  behaviour;
  two testers on different vendors reported it as one, and it
  reproduces on a
  machine that cannot execute a single AVX-512 instruction.

  The environment is now read where the vector routines are chosen,
  once, as the
  encoder is initialised. Both switches are settings of a run
  rather than
  questions asked inside it, so setting either after initialisation
  no longer has
  an effect - which is what a switch this shape should have meant
  all along.

  Nothing a released build does changes: the whole path is compiled
  only into an
  alpha, and the value returned for any given environment is the
  same one as
  before.

2026-08-04 16:32  aleidinger

  The build matrix has one cell that enables maintainer mode, and
  maintainer mode
  switches on the Autotools rebuild rules. Those call the
  version-suffixed tool
  the generated Makefiles name, so on a machine carrying a
  different automake the
  tool is simply not there, make stops with status 127, and the
  distribution check
  reports a failure that is about the host rather than about the
  source.

  The generator now reads the required version out of the tree's
  own configure and
  treats it like any other missing prerequisite: the cell is not
  laid out, and
  matrix-info.txt records why. Nothing has to be kept in step by
  hand when the
  tree is regenerated with a newer automake.

  A cell that is not laid out had no directory and so left no trace
  in the
  distribution check at all - the run merely had fewer checks in
  it, with nothing
  saying which were gone. Each one is now reported as a skipped
  check naming its
  reason, which also covers the cells dropped for a missing
  library. A
  configuration that quietly stops being checked is worse than one
  that says it is
  not being checked.

2026-08-04 16:32  aleidinger

  The AIFF reader test compiles get_audio.c in, so it inherits
  whichever file
  io backend configure selected. Under --with-fileio=sndfile that
  file calls
  libsndfile directly, but the test named only cmocka and
  libmp3lame, so it
  failed to link there while every other configuration was fine and
  the
  default backend hid it entirely.

  The libraries are empty for the default backend, so nothing
  changes for it.
  The include path was already right, reaching every target in that
  directory.

2026-08-04 16:31  aleidinger

  Makefile.MSVC listed the encoder DLL source as
  dll/BladeMP3EncDll.c, while the
  file in the repository is Dll/BladeMP3EncDLL.c. This makefile is
  the nmake build
  and so only ever runs on Windows, where the lookup is
  case-insensitive and the
  path resolves regardless, which is why it went unnoticed since
  the file was
  imported; on a case-sensitive filesystem it names nothing.

  The remaining lower-case dll references are the object directory
  the makefile
  creates for itself and the target of the same name, neither of
  which is a path
  in the repository, and they are unchanged. The build produces the
  same DLL.

2026-08-02 13:06  aleidinger

  The comment named the output not being a regular file; the
  library is handed
  the stream when the call is made and never learns what kind of
  file it is.
  Whether a tag is written was decided earlier, by the caller or by
  the encoder.

2026-08-02 13:06  aleidinger

  Seventeen functions of the installed interface carried no Doxygen
  block, so
  the reference neither described them nor could link to them from
  its own
  prose: the interleaved and wider-type encode entry points, the
  statistics
  calls, the two LAME-tag calls and the decoder's analysis hooks.
  Most of them
  did carry an explanation in the header, written in a form the
  generator does
  not read.

  The blocks sit at the definitions, as the rest of the interface
  does. The
  statistics calls gain a section of their own, which is where the
  properties
  they share belong: when the counters may be read, what the
  bitrate and
  stereo-mode slots stand for, and that a block type is counted per
  granule and
  channel rather than per frame.

  Documentation only; the library behaves as before.
2026-08-02 10:35  aleidinger

  The reference could not refer to eight of the functions it
  documents. A
  mention of one of them in the section text came out as plain
  words while
  every neighbouring mention became a link, and nothing reported
  it: the
  documentation generator had quietly resolved the name to a
  second, empty
  entry for the same function rather than to the one carrying the
  text.

  That second entry exists because a definition and its declaration
  are only
  the same function to the generator if they read the same. Two
  spellings in
  this tree differ without differing: a parameter a build may
  legitimately not
  use is marked as such at the definition, and three callback
  parameters are
  written out longhand where the installed header names the type.
  The marker
  is now resolved before the comparison, and the three parameters
  are spelled
  the way the header spells them.

  Resolving it is scoped to the configuration that publishes the
  reference.
  That configuration reads the interface and nothing else, and it
  is the one
  where the empty entry has no page left to fall back on. The
  internal
  documentation covers the whole tree, where reading every macro
  before the
  comparison would change entries that have nothing to do with
  this, and it
  keeps its file pages, so the same mention links there either way.

  The interface is untouched - the marker is not part of any type
  and the
  callback type is the same type under both spellings - so the
  library builds
  to the same code and encodes the same bitstream. What changes is
  that a
  reader who meets a function's name in a description can now
  follow it, for
  all of the interface rather than most of it.

2026-08-02 09:19  aleidinger

  The generated API documentation described the library one
  implementation
  file at a time: five of libmp3lame's sources had a page of their
  own, and
  the file index listed them, so a reader looking for the interface
  was
  offered the encoder's internals first. That was never a decision
  - it is
  what a documentation generator does by default when the
  descriptions are
  written next to the code they describe, and it survived the
  earlier round
  that stopped publishing the headers verbatim.

  The descriptions stay exactly where they are, at each function's
  definition, and are now collected into a reference organised by
  what a
  caller is doing: encoding, settings, tags, decoding and version,
  in the
  order a program uses them. The public documentation carries no
  file pages
  at all, so nothing implementation-side appears in it; the
  internal
  documentation is unchanged and still shows every file. Every
  entity that
  was documented before is documented after, on the section page
  for its
  part of the interface.

2026-08-02 09:13  aleidinger

  Free format takes the bitrate from the caller rather than from
  the
  standard's tables, so it can name a frame smaller than the side
  information that frame has to carry - MPEG-1 at 48 kHz and 8
  kbit/s is 24
  bytes against 38. Nothing rejected it, and what happened next
  depended on
  the build: with assertions live the encoder ended the process
  partway
  through the first frame, and with them compiled out it reported
  success
  after writing megabytes of data that was not an MP3.

  It is now refused before encoding starts, and the report names
  the lowest
  bitrate that will work for the sample rate and channel count in
  use. The
  floor is the room the tightest stream the bitrate tables allow
  leaves for
  audio, so nothing that encodes today is affected. The manual page
  said any
  bitrate above 8 kbit/s could be used with this option, which is
  true only
  where a frame is large enough for one.

2026-08-02 09:12  aleidinger

  At the format's low end - MPEG-2 at 8 kbit/s, two channels with
  CRC - a
  frame has one byte of room beyond its own side info, so a silent
  lead-in
  leaves one frame header waiting to be written for every eight
  bits of the
  bit reservoir. Past six seconds of silence there were more of
  them than
  the encoder had room for, and it overwrote the oldest rather than
  keeping
  it: the file lost the headers of the next 255 frames, while the
  encoder
  reported it once and returned success. There is now room for
  twice as
  many headers as the reservoir can call for, and no other setting
  comes
  near even the old limit.

2026-08-01 17:03  aleidinger

  The RTP sender had no test of any kind, and it is the one
  frontend
  component whose behaviour is a protocol rather than a file
  format: what
  it accepts as a destination, what it refuses, and what it puts on
  the
  wire.

  The tests read back what the sender connected to rather than
  inferring
  it, so they hold it to the address and the address family that
  were
  asked for, and one of them receives what the sender emits and
  checks
  the RTP header against the payload it was given. An IPv4-only
  build is
  covered as well: it has to refuse an IPv6 destination, not accept
  it
  and do something else with it.

  Loopback delivery is not something a unit test can insist on - a
  host
  firewall may drop it, and some do - so the test that needs it
  probes
  the path first and skips when nothing can get through. The
  distinction
  matters in the other direction too: whether a name resolves on
  this
  machine is asked separately from whether the sender can resolve
  names,
  because only the first is a reason to skip.

  The tests are built where the socket and resolver calls exist,
  which is
  the same answer that decides whether mp3rtp can be built at all.

2026-08-01 17:03  aleidinger

  The frame analyzer compiles GTK's headers as part of its own
  translation units, so warnings from a dependency's headers were
  reported against this project and moved with whatever GTK release
  happened to be installed.

  Those include directories are now declared as external ones,
  which the
  compiler treats accordingly and which leaves our own sources at
  the
  level they had. That is preferable to naming individual warning
  numbers in our source, which would have to be revisited whenever
  the
  dependency changes.

2026-08-01 17:02  aleidinger

  The RTP sender had two implementations, one for Windows and one
  for
  everything else, and they had drifted apart in what they do
  rather than
  only in how they spell it: only one of them resolved host names
  or
  accepted IPv6 destinations, only one enabled broadcast, and they
  disagreed about the multicast loopback option and about how an
  error is
  reported. Which one a user got depended on their platform, and
  the
  manual page had to describe both.

  There is now one implementation. A destination may be an IPv4
  address,
  an IPv6 address or a host name everywhere, and the frontend no
  longer
  filters that argument through a character set no host name could
  pass -
  whether an address exists is the resolver's answer. A build for
  IPv4
  destinations only is still available, and is now offered on
  Windows as
  well, where there had been no such choice.

  Building it needed fixing too. Under MinGW mp3rtp could not be
  built at
  all: the configure check looked for the socket function in the C
  library
  and in libsocket, and on that platform it is in neither, so the
  program
  was refused. The check now links the calls the program really
  makes, and
  only mp3rtp links the library that provides them. The Visual
  Studio
  project and the nmake makefile name that library as well - the
  interfaces replacing the deprecated ones are not in the one those
  targets had been linking, and without the change the program does
  not
  link at all.

  Removed along the way: a block of #undef directives whose macros
  are
  defined nowhere this file can see. The preprocessed output is
  unchanged
  by their removal on both a Linux and a FreeBSD compiler, with and
  without IPv6.

  This also clears the last deprecation warnings from the one
  Windows
  build configuration that compiles this file at the project's
  warning
  level.

2026-08-01 09:12  aleidinger

  The mpg123 section asked for a trailing backslash the property
  sheet does not
  use, and quoted a default that has one; both dependency sections
  then named the
  on/off switch where they meant the path macro whose default they
  were quoting.
  The path needs no separator of its own, and the case where a
  trailing one really
  does harm - a value passed on the MSBuild command line, where it
  escapes the
  closing quote - is now the case the text describes.

2026-08-01 09:12  aleidinger

  The optional-library cells are generated only where that library
  is laid out for
  the platform being built, while the closing summary asked the
  probe made for the
  32-bit nmake cells. A machine holding one platform's library and
  not the other's
  therefore got a run that quietly built no cell for it and
  reported nothing
  missing - and the run's own record named the library as found, so
  a matrix that
  passed read as covering a configuration nothing had attempted.

  The cells left out are now named, with the platform and the path
  looked for, on
  the console and in the run's record beside the cells that were
  generated.

2026-08-01 09:11  aleidinger

  The Windows distribution of libmpg123 ships a module definition
  file and no
  import library, so the build makes one. It made it in the
  distribution folder,
  from a property sheet that every project using the decoder
  shares, and those
  projects are built in parallel - so on a folder nobody had built
  in yet they all
  wrote that one file at the same moment, and the build failed on
  whichever
  project lost. The library then stayed behind in a directory the
  build does not
  own, and the nmake build had quietly come to depend on finding it
  there.

  Each project now builds its own into its own intermediate
  directory, and the
  nmake build into its output directory. Nothing is written into
  the distribution
  folder any more, which needs only the headers, the definition
  file and the DLL.

  The runtime libraries copied next to the binaries are shared in
  the same way, so
  those copies now leave a file that is already in place alone.

2026-08-01 08:36  aleidinger

  Frames identified by a description - TXXX, WXXX and COMM - were
  taken to be
  the same frame whenever the stored description merely began the
  incoming one,
  so the second of --tv "TXXX=foo=..." and --tv "TXXX=foobar=..."
  replaced the
  first and its text was lost. An empty description begins every
  other one, so a
  comment carrying none vanished as soon as a described comment was
  added.

  A description now has to end where the stored one does. Repeating
  a
  description still replaces the frame it names, so correcting a
  value is
  unaffected.

2026-08-01 08:35  aleidinger

  A build configured to hand file input to libsndfile accepted
  anything: when
  libsndfile did not recognise a file, it was retried as raw PCM at
  the
  default rate and channel count, so a corrupt or wrong-format file
  - eight
  bytes of anything at all - encoded to a valid MP3 of noise and
  reported
  success. The same files are refused by a build using LAME's own
  reader,
  which decided long ago that failing beats encoding hundreds of
  formats it
  does not support.

  The retry now happens only for input the user marked as raw with
  -r, which
  is the only thing that can say so: libsndfile cannot recognise
  headerless
  PCM, so an unrecognised file is nothing more than unrecognised.
  Everything
  else falls through to LAME's reader and is refused there.

2026-08-01 08:35  aleidinger

  Two macros were defined together and meant the same thing:
  HAVE_MPG123,
  saying libmpg123 is present, and DECODE_ON_THE_FLY, naming the
  feature that
  needs it. The Windows configuration header derived the second
  from the
  first, so no build system here could set one without the other,
  and a
  reader had no way to tell that from two genuinely independent
  conditions.

  DECODE_ON_THE_FLY is the one that goes. An out-of-tree build
  system that
  defines it has to define HAVE_MPG123 instead - otherwise the code
  that
  decodes while encoding is quietly compiled out rather than
  failing to
  build.

2026-08-01 08:34  aleidinger

  --preset help and -? printed what was asked for and then exited
  with the
  status that means the command line was wrong, while --help,
  --longhelp,
  --version and --license all reported success. A script driving
  lame, or a
  pipeline checking the exit status, could not tell a help request
  from a
  mistake.

2026-08-01 08:33  aleidinger

  The matrix is a star, one cell per configuration axis, which
  assumes that a
  regression in an axis is visible from that axis alone. That does
  not hold
  where one surface is reachable only through another: the code
  compiled when
  the decoder is absent is compiled nowhere else, so an ordinary
  build has
  nothing to warn about, and the decoder-off cell does not make a
  warning
  fatal. Both flips are needed before there is anything to see,
  which is why
  the failures this covers were each found by hand instead.

  The unit tests stay out of the cell list on purpose. The existing
  option for
  extra configure arguments adds them to every cell, this one
  included, which
  is the wider combination for no extra cells.

2026-08-01 08:33  aleidinger

  The test drives the parser under a setjmp trap and names the loop
  counter
  in the message it prints when the trap fires. A local that is
  modified
  between setjmp and longjmp without being volatile has an
  indeterminate
  value after the jump, so that message could report a case other
  than the
  one that failed.

  It is also what kept the unit tests from being built with the
  stricter
  warnings turned on, which make the diagnostic fatal.

2026-08-01 08:33  aleidinger

  The table search can choose a table the standard defines no code
  words
  for, and it is the side information writer that turns that choice
  into the
  one the standard does define - as a side effect of writing the
  header,
  into the shared structure the code word writer reads afterwards.
  So the
  data half was safe only because the header half runs first, in
  every path
  there happens to be, and nothing said so.

  Both halves now ask for the codebook they are about to use, and
  the search
  result is left alone. The bitstream is unchanged: the same
  substitution
  happens, at the point where it is needed rather than before it.

2026-08-01 08:32  aleidinger

  The clipping figures come from the loudest sample the encoder saw
  in its
  own decoded output. Material whose samples are all zero leaves
  that at
  zero, and the headroom is derived from its logarithm, so the
  figure was
  computed from an infinity and converted to an integer, which is
  undefined.
  What a user saw was a claim that the waveform is some two hundred
  million
  decibels away from full scale.

  Silence is ordinary input for this measurement - a muted track,
  an empty
  capture, a long leading gap - so it gets an answer rather than an
  exception: no clipping, no scaling, and a message that says there
  is no
  headroom to report. The encoded audio is not affected; nor is any
  input
  that contains a signal.

2026-08-01 08:31  aleidinger
2026-08-01 08:30  aleidinger

  The frontend's MP3 reader asked libmp3lame for a decoder and then
  read a
  field out of it without testing the handle. The library returns
  nothing
  when the allocation fails and when the decoder refuses to open
  the feed,
  so this is reachable in an ordinary build rather than only under
  memory
  exhaustion, and the check that was written - for a member of the
  handle -
  reads as though the handle itself had already been established.

2026-08-01 08:30  aleidinger

  The null check in the call that finishes a frame's analysis data
  was
  written after the dereference it guards. Every caller in the tree
  has
  already used the handle by the time it calls, so nothing reaches
  it that
  way today - but the check reads as though the case were handled,
  which is
  what a new caller would rely on. The header now states that both
  hooks
  accept a decoder that was never created, which is the ordinary
  case for a
  library built without the mpg123 decoder.

2026-08-01 08:30  aleidinger

  Which set of vector routines a build picks for itself could until
  now only
  be observed on a machine that has the instruction sets in
  question, so the
  cases that matter most were exercised nowhere: a processor wider
  than the
  binary, which is the ordinary case rather than an exotic one, and
  a machine
  offering nothing at all. The choice is made from the recorded
  capability
  bits and nothing else, so setting those by hand covers every
  combination on
  any host, including the ones that host does not have.

2026-07-31 10:24  aleidinger

  Adding the vector-routines interface and retiring the MMX and
  3DNow! enables
  changed both the set of exported entry points and the layout of
  the state
  behind them. Both were intended; what was missed is that the
  baseline the ABI
  check compares against still describes the state before them, so
  the check
  reports a change that nobody has recorded a decision about.

  Record it. The interface only gained entry points, and every
  layout change
  reported is inside structures a caller reaches solely through an
  opaque
  handle, so nothing that links today stops linking and the soname
  stands.

2026-07-31 10:24  aleidinger
2026-07-30 19:05  aleidinger

  The variable-bitrate noise estimate had an AVX-512 form. It was
  written,
  measured at 6.6% slower than the narrower code on a -V 2 encode,
  and dropped on
  that number. The number was honest, and it is now known to have
  been taken in a
  configuration nobody intended: the AVX-512 table-search routines
  could not be
  reached from an encode at all, so this routine was the only
  512-bit code a -V
  run executed, and it paid the frequency cost of entering the wide
  registers by
  itself. Alongside a table search that is already in them, the
  same comparison
  need not come out the same way.

  That is a question, not a claim, and it can only be answered on
  hardware the
  project does not have. So the routine returns compiled but
  unreachable, under
  LAME_AVX512_SFB_NOISE and the same alpha-only condition as the
  switch beside
  it, and the two together give a tester three arms: neither, the
  table search
  alone, and both. Only the last can show an interaction, and it is
  the arm that
  did not exist when the routine was rejected.

  Not un-rejected, then: nothing here changes what any build a user
  can obtain
  does, and the decision stands until there are numbers against it.

  The form selected is the bit-exact one - it quantizes four blocks
  at a time but
  folds their sums in the pinned association, so it computes what
  the narrower
  tier computes. Output identity is therefore something a tester
  can check rather
  than something they have to trade away, and a difference would be
  a defect.

2026-07-30 19:04  aleidinger

  ARM builds have run the plain C code: the vector routines are x86
  intrinsics,
  and until the selection was by name there was no way to offer a
  set that is not
  an x86 one. On the current shape this is a row in the table the
  library already
  keeps, so the option, the help text and the installed header gain
  the set
  without any of them being touched.

  One routine, not seven. Each of the x86 kernels was taken in turn
  and measured
  against what the compiler already produces on AArch64: three of
  them clang
  vectorises unprompted - including a native 32-bit signed maximum,
  which is the
  only reason the SSE2 sibling of that routine exists at all - and
  two more were
  written and came out slower than the scalar code. What pays is
  the escape-coded
  Huffman counting loop, worth about 3.5% of a 320 kbit/s encode
  and about 1% of
  a -V one. The internal ladder page records which is which, so the
  four that are
  absent read as a result rather than as work nobody got round to.

  The set is built wherever the compiler can build it and used
  where the
  processor reports it, on 64- and 32-bit ARM alike. Advanced SIMD
  is
  architectural on AArch64, so there the run-time question answers
  itself; it is
  optional on ARMv7, where the answer has to come from the
  operating system, and
  every one of them spells it differently.

2026-07-30 19:03  aleidinger

  The vector ladder gains a rung above AVX2, carrying the
  constant-bitrate
  quantization loop. Three members of the lame-dev list measured it
  on hardware
  the project does not own: on an Intel Ice Lake part it is worth
  about 6.5% of a
  320 kbit/s encode, and on the two AMD processors it was measured
  on it makes no
  difference or costs about 1%.

  It is enabled wherever the processor can execute it, with no test
  on vendor or
  model. A percent at one setting on one microarchitecture does not
  pay for a
  dispatcher whose behaviour cannot be predicted from the hardware
  alone, so the
  trade-off is stated in the changelog instead of being encoded in
  the selection.
  The gate that confined the tier to alpha builds while its worth
  was unknown is
  gone with the question it existed for.

  The Huffman table search is a second question and is left open
  rather than
  answered by assumption. AVX-512 forms of it exist and are tested,
  but the table
  search is reached through a function pointer that only a per-tier
  wrapper sets,
  and no such wrapper was ever written - so those routines have
  never executed
  inside an encode, on any machine, and the measurements above
  cannot be about
  them. The wrapper is added here and installed only in an alpha
  build with
  LAME_AVX512_CHOOSE_TABLE set, which is a request for
  measurements, not a
  default. An alpha that has taken the path says so in the
  --verbose header, so a
  report can be told apart from a report about a run that did not.

  The variable-bitrate noise estimate deliberately has no AVX-512
  version. One
  was written, and it both failed to reproduce the narrower tier's
  output exactly
  - widening the sum breaks the association that keeps every
  processor of an
  architecture bit-identical - and ran 6.6% slower at -V 2 than the
  code it would
  have replaced, on the one machine where the tier is worth
  anything at all. So
  the top rung is a partial one: the internal ladder page records
  what was built,
  what each machine measured, and why the parts ended differently.

  Adding a set is a row in the table that answers every question
  about vector
  routines, so the installed header does not change.

  Measured and reported by Tobias Damisch, Elio Blanca and Todd
  Zullinger.

2026-07-30 19:03  aleidinger

  --noasm can only take capability away: it says which
  instruction-set families
  the encoder may not use, and the answer to "run this encode on
  SSE2 although
  the processor also has AVX2" has to be assembled out of negations
  - which stops
  working the moment a machine has a set the option cannot name.

  --vector names the set to run instead. auto is the default and
  keeps today's
  behaviour, none is the plain C code, and a name pins the encode
  to that set.
  The names come from the library rather than from a list in the
  frontend, so
  --longhelp offers exactly what this binary can honour on this
  processor, and a
  name it cannot honour is refused rather than quietly replaced by
  another - a
  measurement that reports on a set nobody asked for is worse than
  one that does
  not run.

  Asking for none also leaves the processor unasked about its
  capabilities,
  nothing depending on the answer any more. For the users the
  manual sends to
  this option - the ones whose processor cannot survive the
  question - that is
  the whole of its value, so it is a documented property of none
  rather than an
  undocumented consequence of some flag being cleared elsewhere.

  --noasm keeps working and says what to use instead. Its mapping
  is exact, so no
  existing command line changes what it encodes: sse became none,
  avx2 became
  sse2, and mmx and 3dnow selected nothing to begin with. Where
  both options
  appear, --vector decides.

2026-07-30 19:02  aleidinger

  The configuration report listed processor features rather than
  choices. It
  named MMX, 3DNow! and SSE, none of which this library selects on
  - the
  vectorized routines are compiled for SSE2 - so the report could
  not be
  reconciled with what an encode did, and the line naming the set
  actually used
  was printed only when there was one, where its absence could not
  be told apart
  from a version that never printed it.

  The feature line now lists only the instruction sets this build
  carries
  routines for and this processor can run, which is exactly the
  range a
  selection may name, and the line reporting the outcome always
  follows it. The
  two together answer both halves of the question a benchmark run
  asks: what
  could have been used, and what was.

  MMX and 3DNow! had no code behind them and now have no state
  either.
  lame_set_asm_optimizations() refuses those two families and
  lame_get_asm_optimizations() reports them as not enabled, rather
  than storing
  a flag whose only possible effect was to change a report; --noasm
  mmx and
  --noasm 3dnow are inert for the same reason. No encode changes.

2026-07-30 19:02  aleidinger

  The existing lame_set/get_asm_optimizations() pair names x86
  instruction-set
  families, and that has become the wrong shape for the question. A
  family is
  not what the library selects: the routines are compiled for SSE2,
  while SSE
  there is the group switch for all of them rather than a peer of
  AVX2. Naming
  each further instruction set, on this architecture or another,
  would mean a
  new value in a public enum in the installed header every time -
  and none of
  that lets a caller say "run this encode on SSE2 although the
  processor also
  has AVX2", which is what measuring one set against another needs.

  So the set of names becomes data rather than an enum. Four calls
  report how
  many sets this build compiled in and what they are called, select
  one of them
  by name, and report which one an instance ended up running.
  Adding a set is a
  table row; callers and the header are untouched.

  Names are the real instruction set, lowercase, and the displayed
  spelling is
  that name upper-cased, so there is one string per set and the two
  cannot
  drift. The same table answers the enumeration, the name lookup,
  the selection
  and the configuration report, because keeping those answers in
  separate places
  is how a build comes to advertise a set the encoder never
  dispatches.

  A request that cannot be honoured is refused where it is made
  rather than
  quietly downgraded at initialisation: three distinct failures
  separate a
  misspelt name from a set this build lacks from one the processor
  cannot
  execute, since those ask for three different things from whoever
  hit them.

  The default selects the widest set the processor offers, which is
  what the
  library did before, so an encode that asks for nothing is
  unchanged.

  The older pair stays exported and keeps working; it is documented
  as
  deprecated. MMX and 3DNow! are called out further, because this
  library has
  had no code for either in years and they now select nothing at
  all.

2026-07-30 19:01  aleidinger

  The test target encodes a reference file with the frontend from
  this build and
  counts how many bytes the result differs from the committed
  reference. It runs
  the frontend through libtool's wrapper, and on the systems where
  that wrapper
  is an executable rather than a shell script it does nothing to
  the library
  search path - so the frontend starts against whatever libmp3lame
  the host has
  installed.

  For this target that is not a cosmetic difference. The number it
  prints exists
  to tell a developer whether their change moved the encoder's
  output; produced
  by a different library, it describes that library instead, and a
  build with no
  change at all can report thousands of differing bytes. Where the
  installed
  library is old enough not to export everything the frontend
  needs, the encode
  does not run at all and the comparison is made against a file
  that was never
  written.

  Both rules that run a binary from this build now name the build's
  own library
  directory, which is what the unit tests were given for the same
  reason. On the
  systems where libtool already handled it nothing changes.

2026-07-28 18:40  aleidinger

  One id3tag test declares a sample count large enough to drive the
  play-length
  field past a 32-bit millisecond value. That count does not fit an
  unsigned
  long everywhere, and the test knew it: it asked at run time and
  skipped itself
  where the type is narrower.

  Asking at run time is too late. The constant is still compiled,
  so on a
  platform with a 32-bit unsigned long it is truncated on the way
  in and the
  compiler says so - a warning on every build of the suite there,
  about a value
  the guard guarantees is never used. Moving the guard into the
  preprocessor
  keeps the behaviour identical on both kinds of platform and
  leaves nothing for
  the narrow one to complain about.

  No library code changes, and the test's result is unchanged
  everywhere: it runs
  where the value is representable and skips where it is not,
  exactly as before.

2026-07-28 18:40  aleidinger

  Every test in test/unit links libmp3lame, and on a machine that
  already has
  libmp3lame installed some of them were loading the installed copy
  instead of
  the one the build had just produced. A test suite that reports on
  a library
  nobody under test asked for is worse than one that fails: where
  the installed
  version happens to be close enough, the run is green and says
  nothing.

  This was not visible on Unix, and the reason is worth stating
  because it is
  why nobody had noticed. Libtool's wrapper there is a shell script
  and exports
  a library search path pointing into the build tree, so the right
  thing happens
  by accident of the platform. On Windows libtool produces a
  wrapper executable
  instead, which does nothing equivalent, and the loader takes the
  first match on
  the ordinary search path - the installed one. Seven of the
  fourteen programs
  were running against a library several releases old; six failed
  to start at
  all, and one produced assertion failures that looked like defects
  in this tree.

  Naming the build's own directory in the test environment makes
  the answer the
  same everywhere rather than a property of which wrapper libtool
  chose. Both
  search-path variables are set: the two families of systems
  consult different
  ones, and neither is harmful where it is not used.

  No library or test code changes.
2026-07-28 18:39  aleidinger

  Second of the passes over the exported symbols no unit test
  reached.
  The existing id3tag tests cover the field setters across the
  three text
  encodings; what they never touch is the other half of the API -
  the
  calls that choose a tag version or a text encoding, reset the tag
  state,
  pad it, enumerate the genre list, or set the track number.

  The three deprecated UCS-2 setters are documented as aliases for
  their
  UTF-16 counterparts, so each is checked by building the same tag
  twice,
  once through the alias and once through its target, and comparing
  the
  two byte for byte. Looking for the frame instead would pass on an
  alias
  wired to the wrong function, which is the only way an alias can
  be
  wrong.

  Where a call has a documented consequence beyond its own field,
  that
  consequence is what is asserted: selecting UTF-8 is checked by
  reading
  the version out of the tag header, the space-padding option by
  counting
  the filler bytes of a known-width ID3v1 field against a build
  without
  it, and the padding shortcut by requiring it to produce the same
  tag as
  the general call with the size it documents.

  The genre enumeration is asserted to be a permutation - every
  genre
  reported exactly once - rather than merely the right length,
  which a
  list that repeated one entry and skipped another would also
  satisfy.

  No library code changes.
2026-07-28 18:38  aleidinger

  Comparing the library's export list against the names the
  unit-test
  suite mentions leaves 63 of 242 exported symbols reached by no
  test at
  all. This covers the cheapest part of that gap: everything that
  reports
  a property of the build rather than of an encoder, and needs no
  encoder
  instance to call.

  The version tests are written against the API rather than against
  the
  version macros. Each string form is built at its own site, so
  checking
  the strings against the numerical form asks whether they agree -
  which a
  version bump that updates one site and not another can answer
  wrongly,
  where a test that rebuilt the macro expressions could not. Beyond
  the
  version number itself the strings are documented as unspecified,
  and
  nothing here asserts more than that; the one exception is the
  compact
  form, whose layout is fixed because callers copy it into
  fixed-size
  fields.

  The bitrate and sample-rate accessors exist so that a caller of
  the
  shared library can read tables that are not themselves exported.
  Their
  values come from the MPEG specification and cannot change, so
  they are
  asserted exactly, along with the range checking the accessors
  add.

  Three entry points of the parameter API were missed by the
  earlier pass
  over it because they are not plain pairs: the announced input
  length,
  whose "length not known" default a caller has to be able to
  recognize,
  and the two deprecated aliases that combine or forward to the
  decode-while-encoding settings. Whether those can be switched on
  at all
  depends on the build, so the tests ask the library instead of
  assuming.

  No library code changes.
2026-07-28 18:38  aleidinger

  The baseline ships in the release tarball so that a build from it
  can run the
  ABI check, but it recorded a good deal about the machine that
  produced it: the
  dynamic dependency list, declarations of libc functions the
  library only calls,
  and types that reached the dump through some other library's
  headers. On a
  glibc host built with the project's own settings that dependency
  list names
  libmvec, which does not exist on FreeBSD, so the shipped file
  described one
  operating system rather than the interface.

  It is now generated with the interface alone in it. Nothing about
  what the
  check can detect changes: a build missing an exported function is
  still
  reported as missing it, on either compiler tried.

  Two consequences worth having in the guide, both of which had
  been learned the
  hard way and written down nowhere. The compilation flags no
  longer affect the
  result, so the recipe no longer depends on a detail that quietly
  changed
  meaning when a user's CFLAGS began adding to the project's own
  rather than
  replacing them. And the file is architecture-specific while being
  deliberately
  compiler-independent, so the guide now says which of the three
  checks to
  disregard when running on an architecture other than the one the
  baseline was
  generated for.

  The guide also now states the rule that made all of this
  confusing to work out:
  a regeneration is read with abidiff, never with diff. The two
  dumps of one
  unchanged interface can differ by thousands of lines of XML and
  mean nothing at
  all.

2026-07-28 18:37  aleidinger

  lame_set_asm_optimizations() allows or forbids an instruction-set
  family, and
  nothing could read that setting back: neither what a preset or
  another part of
  a program had left behind, nor whether a family a caller named
  was one this
  library knows. The setter cannot answer the second question at
  all - it accepts
  an unrecognized family, sets nothing, and returns the value it
  was given, which
  is indistinguishable from success.

  The new getter answers for one family at a time, the same shape
  the setter
  takes, and distinguishes four answers: the family is allowed, it
  has been
  forbidden, the instance is not usable, or the family is not
  available in this
  instance. It reports the setting rather than the instruction set
  an encode will
  really use: the families are not independent, so forbidding SSE
  also rules out
  AVX2 while the AVX2 setting stays as it was.

  This adds an exported symbol and the ABI baseline records it. No
  existing
  behaviour changes, and no soname bump is needed for an addition.

2026-07-28 18:37  aleidinger

  lame_get_athaa_type() answered "nothing has been chosen" for the
  whole life
  of an encoder that had not set the scheme itself. Initialization
  resolved
  the default into internal state without recording it on the
  instance, so
  the scheme an encode was actually using could not be read at all.

  The resolved scheme is now stored where the getter can see it.
  Which scheme
  is chosen stays LAME's own business and may differ between
  releases, so the
  documentation says to ask rather than to assume a number. Every
  neighbouring
  setting sharing this "not chosen yet" default already resolved
  this way;
  this brings the last one into line. The encode itself is
  unchanged.

2026-07-28 13:39  aleidinger

  The navigation panel of the internal documentation showed the
  maintainer
  tool collection and the frame analyzer page twice each: once as
  an entry
  of its own with nothing beneath it, and once a few rows further
  down
  with its sections. The two rows carried different capitalisation,
  which
  is what gave it away.

  A page given its own navigation entry is also part of the general
  page
  list, and the panel renders both. Dropping the two dedicated
  entries
  leaves each page listed exactly once, still at the top level and
  still
  with its sections, so nothing became harder to find. An entry
  pointing
  at a source file rather than at a page does not double up, which
  is why
  the public reference was unaffected.

2026-07-28 13:20  aleidinger

  A doxygen run that reads no input still writes a complete set of
  stylesheets, scripts and images and exits successfully. The
  result looks
  entirely healthy and contains no documentation at all, so both
  the
  publishing script and the distribution check refuse to accept a
  set that
  shows no sign of having parsed anything.

  They recognised that case by looking for one particular generated
  page.
  Which pages the renderer emits follows the settings it was run
  with
  rather than the content, so scoping the public reference away
  from
  verbatim header copies removed the page they looked for, and both
  started rejecting a perfectly good set. They now require a
  function from
  the installed header to be documented somewhere in each set,
  which is
  the question they were meant to be asking and does not depend on
  how the
  pages happen to be laid out.

  The distribution check also lints the frame analyzer's manual
  page. It
  had been checking the other two since they existed, and the new
  one was
  never added to the list.

2026-07-28 12:20  aleidinger

  The public reference carried a verbatim copy of every header the
  documentation parses - the psychoacoustic model, the quantizer,
  the bit
  reservoir and the rest - and listed all of them in its file
  index, as
  though a caller could use any of it. What a caller may use is the
  one
  installed header, and describing that is what this document is
  for.

  The source is unaffected and stays where it has always been, in
  the
  release tarball and the repository. The internal documentation
  goes on
  carrying the copies, which is where reading a header beside its
  description is useful.

2026-07-28 12:16  aleidinger

  mp3x had no user documentation at all. What each graph shows,
  what the
  display controls change and which keys drive the transport
  existed only
  as comments in the sources, and the keyboard was written down
  nowhere.
  It now has a manual page, installed where the program itself is
  and
  distributed either way, so a release carries it for someone who
  configures the analyzer in later.

  The analyzer's own interfaces are documented for people working
  on it,
  in the internal documentation set. The engine, the plotting layer
  and
  the per-file session already carried careful comments, but not in
  a form
  the documentation build publishes, so none of it reached either
  document. A companion page collects the ownership, transport and
  end-of-input rules that span all four implementation files, along
  with
  the test-only instrumentation and the regression routine that had
  lived
  in a plain text file beside them.

2026-07-27 19:27  aleidinger

  The frontend's iconv check ran before any of the optional
  libraries had been
  located, so it tested the C library's <iconv.h> without the
  include paths the
  frontend is actually compiled with. Where those paths lead to a
  GNU libiconv
  installed beside the C library's iconv, its header renames
  iconv_open to
  libiconv_open - so the check answered for a different header than
  the build
  uses, reported that no separate library was needed, and the
  frontend then
  failed to link on an undefined libiconv_open.

  Whether it failed was decided by the installation prefix, because
  the library
  search only found that libiconv when the prefix being configured
  happened to be
  the one it was installed under. Configuring into any other prefix
  - which is
  what make distcheck does - could not link the frontend at all,
  while the
  default prefix concealed the problem entirely.

  The check now runs last, with the include and library search
  paths pkg-config
  reported for GTK, the decoder and libsndfile. They are taken from
  what
  pkg-config said rather than assumed, since an installation prefix
  is
  configurable and not always the conventional one. Only the -I and
  -L options
  are carried over: the link options are written for libtool, which
  links the
  frontend, and include flags that a bare compiler rejects
  outright. Where no
  such paths exist nothing is added and the check behaves exactly
  as before -
  nothing can bring in a foreign <iconv.h> without also saying
  where its library
  lives.

  The configuration summary now reports iconv as well. Tag
  transliteration is
  compiled out when iconv is unavailable, so an unnoticed negative
  result would
  silently drop a feature instead of failing the build.

2026-07-27 19:26  aleidinger

  The distribution check compares the version in the tarball's name
  against the
  one configure declares and the one version.h carries. It stripped
  the archive
  suffix with a basic regular expression using \| alternation,
  which is a GNU
  extension: on a BSD sed the suffix was never stripped, the
  comparison could
  not match, and the check reported the tarball as misnamed. It has
  done that on
  every FreeBSD run it has ever made, while passing on Linux, which
  is why the
  mistake survived - the platform where it works is the one it was
  written on.

  One plain expression per suffix does the same job in a basic
  regular
  expression on either sed.

2026-07-27 19:26  aleidinger

  The Windows matrix generator looks the optional decoder up once,
  for the nmake
  cells, which are 32-bit. It then passed that same path to the
  MSBuild decoder
  cell, which is built for the selected platform - by default x64.
  On a machine
  holding only the 32-bit library that cell could not resolve a
  single decoder
  symbol, and the matrix reported a failure that was its own doing
  rather than
  the tree's.

  The project file already resolves the decoder per platform, so
  the cell only
  has to turn the option on and leave the path alone, exactly as
  the libsndfile
  cell beside it does. It is now emitted only when the library for
  that platform
  is actually present, so a missing one drops the cell instead of
  failing it.

2026-07-27 19:25  aleidinger

  The matrix built every optional surface except one: no cell
  passed
  --enable-mp3x, so the analyzer frontend was never compiled or
  linked by it on
  any platform. A change to those sources could pass the entire
  matrix on every
  compiler and still not build.

  There is a cell for it now, gated on GTK 4 the way the sndfile
  cell is gated
  on libsndfile, and probed with the same version constraint
  configure applies,
  so a GTK 4 too old to build the analyzer counts as absent here
  rather than
  producing a cell that cannot configure. Where GTK 4 is missing
  the cell is
  skipped with that reason recorded, which is the honest report: on
  such a host
  the analyzer cannot be covered at all.

2026-07-27 19:25  aleidinger
  Patches by Maya R. Odinezenko, SF patch #104.
2026-07-27 19:25  aleidinger

  The frame analyzer is a GTK 4 program now. Its GTK 1.2
  predecessor was still
  in the tree and still shipped in the release archive while being
  compiled
  nowhere, and the build system and the build notes went on
  describing how to
  obtain and link GTK 1.2 on three platforms. None of it is
  reachable any more,
  so the sources, the build support and the notes go together
  rather than
  documenting something that is not there.

  On Windows the analyzer is a Visual Studio target, built for x64
  alone: GTK 4
  for MSVC is published for that architecture and for no other, so
  a 32-bit
  analyzer would have nothing to link against. That also takes it
  out of the
  nmake makefile, whose native target is 32-bit x86; the makefile
  names where to
  build it instead. The Visual Studio project finds GTK 4 the same
  way it finds
  mpg123 and libsndfile - a per-platform folder under vc_solution -
  rather than
  at a fixed path on a fixed drive.

  On the autotools side the bundled macro that located GTK 1.2
  through the
  obsolete gtk-config script has no caller left, so it goes, and
  with it the
  three configure options that came with it - --with-gtk-prefix,
  --with-gtk-exec-prefix and --disable-gtktest - which described a
  search that
  no longer happens and would have gone on being offered in
  configure --help.
  The coverage harness was probing for that same gtk-config script
  to decide
  whether the analyzer could be covered, so it was answering a
  question nothing
  asks any more; it now asks pkg-config for the GTK 4 that
  configure requires.

2026-07-27 19:24  aleidinger

  The frame analyzer was written against GTK 1.2, which has not
  been
  available on current systems for many years, so in practice mp3x
  could
  no longer be built. This is a reimplementation on GTK 4, keeping
  the
  program name, the command line, the analyzer data and all eight
  plots,
  and adding what a desktop program is expected to have: opening
  and
  replacing a file from within the program, a recent-files list,
  and PNG
  export of the graphs.

  Frame processing, session lifetime, plotting and the user
  interface are
  separated so that replacing the open file and shutting down have
  clear
  ownership boundaries. The analyzer engine itself stays toolkit
  independent.

  mp3x now requires GTK 4.10 and a decoder-enabled build, and GTK
  is
  probed with pkg-config rather than the obsolete gtk-config
  script. At
  end of input the delayed encoder and decoder output is drained,
  so the
  final frames are analyzed rather than dropped.

  The GTK 1.2 sources are no longer compiled but stay in the
  release
  archive.

  Patch by Maya R. Odinezenko, SF patch #104.
2026-07-27 19:23  aleidinger

  MinGW builds of the command line tools lose characters that are
  not in
  the active code page. The narrow entry point receives an already
  lossy command line, and filenames are handed to the narrow
  fopen(),
  so a path the user can see in Explorer may be unopenable.

  Use the Windows wide-character entry point for the MinGW frontend
  programs, convert the UTF-16 argument array to UTF-8 before the
  common
  frontend sees it, and open files through the existing
  wide-character
  helpers. -municode is applied only when linking the frontend
  programs;
  a library-only build needs no Windows startup object, and a MinGW
  frontend build whose toolchain cannot provide that startup is
  refused
  rather than silently built without it.

  The UTF-8 to UTF-16 conversion is also made strict: an invalid
  sequence
  is now an error instead of being silently replaced. This affects
  the
  Microsoft toolchain too, which already used the wide entry point.

  The wide entry point and the strict conversion are one change and
  not
  two: with the strict conversion in place but the narrow entry
  point
  still selected, MinGW would reject the very command line it is
  given.

  MSVC builds and every non-Windows platform are unaffected - the
  added
  code is inside the existing _WIN32 branch and the added configure
  logic inside a MinGW host case.

  Patch by Maya R. Odinezenko, SF patch #104.
2026-07-27 19:22  aleidinger
  Patch by Maya R. Odinezenko, SF patch #107.
2026-07-27 19:21  aleidinger

  MP3 input from a genuine Windows pipe can silently produce
  incorrect
  decoded output. In native cmd.exe pipelines, the affected
  frontend
  produced 182,204 bytes instead of 176,400 and exited with status
  0;
  under MSYS2 it failed with a nonzero status. The cmd.exe pipeline
  output
  matched decoding the same audio encoded without a Xing/Info
  frame, so
  encoder-delay and padding trimming had been lost.

  LAME's Windows FILE * reader bridge installs its seek callback
  with
  mpg123_replace_reader_handle(). mpg123_open_handle() reaches
  get_fileinfo(), whose first operation seeks to the end to
  determine the
  stream length and inspect ID3v1. On Windows the fseek() return
  value is
  undefined for a device that cannot seek. On a pipe it reported
  success,
  so mpg123 classified the stream as seekable, read 128 bytes for
  the
  ID3v1 check, and could not return to the beginning. The value
  reported
  by ftell() reflects bytes buffered in the pipe rather than a
  stream
  length, so the failure mode depends on pipe occupancy.

  Classify the native handle with GetFileType() before seeking.
  Keep the
  existing fseek() path only for FILE_TYPE_DISK and report other
  handles
  as non-seekable without reading or repositioning the stream.

  Ordinary pathnames and standard input redirected from a regular
  file
  are disk handles and keep the existing path. Non-Windows builds
  are
  unaffected because the added code remains within the existing
  _WIN32
  branch.

  With the patch, lame produced identical decoded PCM for pathname,
  redirected regular-file standard input, and genuine-pipe routes
  on
  macOS, Debian, Windows UCRT64, and Windows MINGW64/MSVCRT. On
  Windows,
  the callback consumed zero bytes before recognizing the pipe as
  non-seekable.

  Patch by Maya R. Odinezenko, SF patch #107.
2026-07-27 14:58  aleidinger

  The ABI page said libabigail is unavailable on FreeBSD, which is
  wrong -
  it is in the ports tree. It also explained the committed baseline
  in
  terms of two particular releases, which reads as if the baseline
  goes
  stale on its own; it does not, because it records the last
  intentional
  ABI change and everything since is measured against that. Say so
  once,
  without naming versions, and say plainly that deciding a change
  is an
  intentional ABI change is the maintainer's call rather than
  something a
  red run authorises.

  The quality page described only the reference test set, which is
  isolated instruments and test signals. That is the right material
  for
  finding where an encoder breaks and the wrong material for
  judging
  whether a listener would notice, so a quality claim is only as
  broad as
  the corpus behind it. Describe the real-music set used alongside
  it,
  what each of the two answers, and why the setup script does not
  and
  cannot fetch the second one.

  Also drop the list of which website pages link to which
  documentation
  set from the publishing page - it describes the site, not this
  tree, and
  goes stale there.

2026-07-27 14:58  aleidinger

  The public documentation set had no entry point. Nothing declared
  in
  lame.h was published at all, because the header carried no
  file-level
  Doxygen block, so the reference was assembled from the library
  sources
  that happened to have one. The API was reachable only by opening
  those
  files one at a time, or through an alphabetically split index of
  global
  symbols named after the implementation.

  lame.h now documents itself, which gives the whole interface on
  one
  page, and that page is named in the navigation instead of sitting
  among
  implementation files. The include lists shown on those pages are
  dropped
  from the public set: they name headers that are neither installed
  nor
  usable by a caller. They stay in the internal set, where they are
  useful.

  Four internal types were also being published as if they were
  part of
  the interface, because they carry a documentation comment and the
  public
  configuration could only filter out undocumented ones. They are
  now
  marked internal, like the internal functions around them.

  The development harnesses get their own place in the internal set
  rather
  than being scattered through the page list, with a short parent
  page
  explaining what each is for.

2026-07-27 14:57  aleidinger

  The default hardening builds the command line tools as
  position-independent executables. That needs position-independent
  objects to link against: it works when the tools link the shared
  library, and cannot work when they link the static one, whose
  objects
  are not built PIC.

  The guard only recognised --disable-dynamic-frontends, which asks
  for a
  statically linked frontend explicitly. Configuring
  --disable-shared
  arrives at the same place implicitly - there is no shared library
  left
  for the tools to link - and they were still asked to be
  position-independent. On a toolchain that does not default to PIE
  that
  combination fails to link. Skip the flags in both cases.

2026-07-27 12:55  aleidinger
2026-07-27 11:37  aleidinger

  A libmp3lame built without libmpg123 cannot decode anything, and
  only one of
  the two calls that create a decoder said so. The other returned a
  decoder
  that failed on every use, so the absence surfaced at the first
  piece of audio
  rather than at the point it could be acted on - and there it
  looks like a
  problem with the input, not with the build. Both calls now return
  nothing,
  which a caller can check before reading any data.

  The failure a caller sees is unchanged in kind, only in timing: a
  program that
  already checks what it gets back needs no change, and one that
  does not fails
  at the same call it failed at before. Nothing changes in a build
  that has the
  decoder, which is every default build.

  The path that reported the absence was also leaking the instance
  it had just
  allocated; it is freed now, in both calls.

2026-07-27 11:36  aleidinger

  The internal dispatch page explains the two rungs that are
  missing for
  counter-intuitive reasons. A third belongs beside them now: an
  AVX-512
  tier above AVX2 was written, taken to hardware that has the
  instruction
  set, and measured end to end - and it is not worth carrying.

  Three machines reported. On Zen 4, constant bitrate at 320 kbit/s
  - the
  case with the most for such a tier to win - came out 1.0% slower
  than
  the AVX2 tier, with the runs each way not overlapping, and the
  same
  result came back from a second run on a different input file. On
  Zen 5
  the same comparison returned equal figures to three decimals over
  twenty-five runs each way. Variable bitrate was a wash
  everywhere. An
  Ice Lake laptop reported a 7.6% gain, but from three sequential
  runs per
  arm on a thermally constrained part, and its own data shows
  roughly a
  fifth of that as drift between two runs of identical code; the
  page
  records it as the one measurement still outstanding rather than
  as a
  result.

  The kernels produced bit-identical output, so this is a statement
  about
  the width and not about the code. It is also not the statement
  everyone
  expected about double-pumped datapaths: Zen 5 does not carry that
  restriction and still measured zero. What binds is the work
  itself -
  loops that are already gather-bound, or bound by a fixed
  reduction
  order, stay that way when the registers get wider. Widening the
  one
  routine whose reduction order could have been changed cost it
  exact
  agreement with the existing tier on both machines that ran the
  tests,
  which is a correctness answer rather than a speed one.

  This goes in the ladder page rather than only in the commit
  history
  because a negative result nobody wrote down is a negative result
  someone
  re-derives. The section records what was tested and on which
  hardware,
  not just the conclusion, and states what would reopen the
  question.

  Measured and reported by Tobias Damisch, Elio Blanca and Todd
  Zullinger.

2026-07-27 11:36  aleidinger

  The tree's warning-free state was established in one build
  configuration.
  Measured across the configuration matrix it did not hold in three
  others:
  a build without the decoder, a build without the analyzer hooks,
  and -
  in every cell, including the default one - any GCC-family
  compiler on
  Windows. None of this is visible from an ordinary Linux build,
  which is
  why it survived the earlier cleanup.

  Three causes, none of them a behaviour change:

  Parameters that exist only for the decoder or the analyzer are
  unused
  exactly when those are configured out. They now carry the
  project's
  "may be unused" attribute, which is what the earlier sweep
  applied to
  the parameters that were unused in the default build.

  An MSVC-specific pragma was guarded by a macro that MinGW defines
  as
  well, so every GCC or Clang build on Windows parsed a pragma it
  does not
  know and said so, twice. It now keys off the MSVC compiler macro,
  the
  guard the rest of the tree already uses for the same purpose.

  The audio reader asked the same question about the input format
  three
  times over. One local answers it once, which reads better and
  also
  settles a possibly-uninitialized diagnostic that the repetition
  provoked: the compiler could not know the three answers agree,
  and in a
  build without the decoder it saw a buffer that is filled under
  one of
  them and read under another.

2026-07-27 11:36  aleidinger

  Three unit tests compile a frontend source file directly, because
  the
  functions they exercise are not visible outside it, and they link
  that
  one translation unit against a small set of stand-ins instead of
  the
  whole frontend. Several of the functions it calls sit behind
  conditions
  the usual build does not meet - a build configured without the
  decoder,
  a debug or unoptimized build, Windows - so no stand-in was ever
  written
  for them and "make check" fails to link in each of those
  configurations.

  In the usual build the suite links only because the compiler
  discards
  the one remaining call together with the branch it sits in.
  Lowering
  the optimization level is enough to break the test suite, which
  makes
  the green result an accident of how the tree happens to be built
  rather
  than a property of the tests.

  The missing stand-ins are supplied, so the suite builds wherever
  the
  project does. They are defined unconditionally, and the real
  prototypes
  are included rather than repeated: a signature that drifts then
  fails to
  compile instead of failing to link, and the test-side file does
  not have
  to track conditions that live in the frontend.

2026-07-27 11:35  aleidinger

  The absolute threshold of hearing is the quiet-room curve, the
  level below
  which a tone is inaudible with nothing else playing. In an
  ordinary encode
  it is only the floor, and the masking the psychoacoustic model
  derives from
  the signal itself does the real work. Two options ask for the
  floor alone
  instead - one for every block, one for short blocks only - which
  is a way
  to hear what the model contributes, and to compare an encode made
  without
  it.

  Neither had any effect on the encoded audio. The place where the
  model's
  threshold is folded in over the floor no longer consulted them,
  so the two
  settings survived only in the analyzer's display and in the flag
  that marks
  an encode as non-standard. A caller could set either, hear no
  difference,
  and have nothing to point at. The fold is now skipped when the
  corresponding option is set, which is what the analyzer's own
  handling of
  the same two settings had gone on doing all along.

  Both options are off by default and the guards are unreachable
  without
  them, so an ordinary encode is untouched: the output is byte for
  byte
  identical for CBR and for VBR. With either option set the output
  changes,
  which is the point, and was confirmed rather than assumed - a run
  with each
  option differs both from the same build without it and from the
  previous
  behaviour.

2026-07-27 11:35  aleidinger

  Several encoder settings are stored with a negative marker
  meaning "not
  chosen yet", which the initialization resolves to a real default.
  Reading
  one of them back before then is a legal thing for a caller to do,
  and it
  is how a caller learns that a setting is still at whatever the
  encoder
  will pick.

  The getter for the temporal masking setting asserted its value
  was zero or
  one, which the marker is not, so that call aborted the process
  instead of
  answering. Assertions are deliberately left enabled in release
  builds of
  this library, so this was not confined to a debugging
  configuration. The
  neighbouring setting with the same shape already admits its own
  marker;
  this one now does the same.

  The unit tests gained a case for the whole class: every setting
  that has
  such a marker is read on a freshly created encoder, and read
  again after
  initialization to confirm the marker does not survive it. The
  existing
  tests could not have caught this, because they all set a value
  before
  reading it back and so never see the marker. The new case fails
  against
  the unfixed source, which is what makes it worth having.

  Behaviour is otherwise unchanged: the getter returns what it
  always
  returned once a value has been chosen, and no encoding path reads
  it
  through this function. The encoded bitstream is identical for CBR
  and
  VBR.

2026-07-27 11:33  aleidinger

  Completes the public API documentation with the ID3 tagging
  interface -
  the last of its files the reference did not cover. That file is
  described too, so the tagging API has a page of its own.

  The properties that apply to all of it are stated once: the tags
  have to
  be set before the encoder is initialized, since the ID3v2 tag
  precedes the
  audio; which tags get written is a choice of its own; and the
  setters that
  return nothing cannot report a failure, including a failure to
  allocate.

  The recurring hazard in this interface is silent truncation, so
  each field
  says what it costs. ID3v1 fields are fixed-length, and text
  longer than
  the field is cut without a word - which means the same call can
  be exact
  in one tag and lossy in the other. The comment field is the
  sharpest
  case: it loses two characters as soon as a track number is set,
  because
  those bytes are what carries the track number, so a comment that
  was
  accepted can be shortened by a later call about something else.

  Where a function reports something, the reference says what the
  report
  actually means. Setting a track number returns an error for a
  value ID3v1
  cannot hold, although the value is written to ID3v2 and the call
  did what
  it could. Setting a genre accepts a name outside the standard
  list
  without complaint, and replaces a name that is in the list with
  the list's
  own spelling. Attaching cover art determines the image format
  from the
  data rather than trusting the caller, and refuses anything it
  does not
  recognize. The two functions that hand a rendered tag back are
  documented
  with the buffer-sizing convention they share, in which the result
  has to
  be compared against the size passed in to know whether anything
  was
  copied.

  Documentation only: the comment-stripped source is unchanged byte
  for
  byte, so neither the library's behaviour nor its interface is
  affected.

2026-07-27 11:33  aleidinger

  The library ships a decoder alongside the encoder, because
  encoding needs
  one: measuring what a file will sound like means decoding it
  again. It is
  exposed for its own sake as a small API of its own, and until now
  the
  public reference did not mention it at all. The file it lives in
  is
  described too, so the decoder has a page of its own.

  The entry points are documented with the two properties a caller
  has to
  know before anything else. The decoder is a separate object from
  the
  encoder, created and destroyed by its own calls. And the decoding
  itself
  is done by an optional external library: a build without it
  cannot decode,
  and neither of the two calls that create a decoder hands one
  back, so
  checking that result is what tells a caller whether decoding is
  available
  before any input has been read.

  Each decode entry point states how much output space it requires,
  which is
  where the two families differ and where a caller can go wrong
  quietly: the
  one-frame calls need room for a frame, while the convenience call
  that
  consumes a whole buffer needs room for every frame in it and
  cannot check.
  A return of zero is documented as the normal state at the start
  of a
  stream rather than as a failure.

  The three functions that would route the decoder's diagnostics
  accept a
  callback and discard it, so nothing is reported however they are
  called;
  they say so. The obsolete entry points from the era when the
  decoder was
  a single global object are marked obsolete and record that they
  return an
  error without decoding, which matters because a caller that
  ignores the
  result reads output buffers that were never written.

  Documentation only: the comment-stripped source is unchanged byte
  for
  byte, so neither the library's behaviour nor its interface is
  affected.

2026-07-27 11:32  aleidinger

  Completes the parameter interface: the block-type and
  noise-shaping
  controls, the attack thresholds, emphasis, the read-only figures
  a caller
  can ask the encoder for, the presets, the instruction-set
  switches and the
  last few settings that sit outside the main groups.

  The three functions that write the block-type choice share one
  field, so
  the last one called decides and the other two are forgotten; each
  of them
  now says so, and says which values do not simply overwrite what
  was there.
  The preset entry point is documented as applying its bundle
  immediately -
  so a call that precedes it is overwritten and one that follows it
  wins -
  and as the one function here that returns something other than
  zero on
  success, while silently accepting a preset it does not recognize.
  The
  instruction-set switches are described as a way to forbid a
  family rather
  than to require one, as naming x86 instruction sets and nothing
  else, and
  with the dependency between two of them; the newest is noted with
  the
  release it arrives in and as absent from older headers, along
  with what to
  do about that. Their return value
  gets an example, because it reports on the encoder instance
  rather than
  on the request and is easy to read as a success indication - and,
  since
  writing that down showed there is no way to read the setting back
  at all,
  a to-do to provide one.

  The read-only figures say what they are worth and when. Several
  of them
  share a value with "not available", so each entry states what an
  uninitialized instance returns and whether that is
  distinguishable from a
  real measurement; one of them has always returned a constant,
  because the
  figure it names cannot be computed by an encoder that sees a
  single track.

  Seventeen functions in this file are declared only in an internal
  header,
  never in the installed one. They had been documented alongside
  the rest,
  which would have published them in the public reference as though
  they
  were part of the interface; they are now marked internal and
  appear in the
  internal documentation only.

  Documentation only: the comment-stripped source is unchanged byte
  for
  byte, so neither the library's behaviour nor its interface is
  affected.

2026-07-27 11:32  aleidinger

  Continues the public API documentation with the section the
  source itself
  introduces as the one not to touch without knowing what you are
  doing:
  the masking offsets, the absolute threshold of hearing and its
  adaptive
  adjustment, the block-type coupling, temporal and inter-channel
  masking,
  and substep noise shaping.

  Two of these settings no longer affect the encoded audio. Asking
  for
  masking against the threshold of hearing alone, whether for all
  blocks or
  only for short ones, is not read by the quantizer any more; what
  remains
  is that one of the two still marks the encode as non-standard in
  the VBR
  header, which is a durable property of the file even though the
  audio is
  identical. Saying so is the point of documenting them - the
  alternative
  is a caller changing a setting, hearing no difference, and
  concluding
  something else is wrong. Dropping the threshold entirely, which
  looks
  like the same kind of switch, does still work, and the reference
  now
  distinguishes the three.

  Several settings resolve their default during initialization
  rather than
  at instance creation, so the same getter answers differently
  before and
  after it with nobody having chosen anything. Each such entry says
  so and
  sends the caller to the getter, rather than naming the value:
  what an
  unset setting resolves to is the encoder's business and not
  something
  this interface undertakes to keep. One of them cannot be read
  back even
  after initialization; documenting it made clear that this is a
  gap rather
  than a decision, so the entry says so and carries a to-do to
  close it.
  Two others can never be returned to the unresolved state, because
  the
  setter accepts a narrower range of values than the field holds.

  Where a setting is a packed word rather than the number or flag
  its name
  suggests, the layout is written out: which bits enable substep
  shaping,
  extend it to short blocks, or select its variant. The block-type
  coupling
  entry records that it shares one field with two other functions,
  so the
  last one called wins, and that a stereo encode overrides the
  request
  during initialization regardless.

  Documentation only: the comment-stripped source is unchanged byte
  for
  byte, so neither the library's behaviour nor its interface is
  affected.

2026-07-27 11:31  aleidinger

  Continues the public API documentation with the choice between
  constant,
  average and variable bitrate, the quality level and the bitrate
  bounds
  that go with it, and the lowpass and highpass filters.

  The quality level is documented as running the opposite way to a
  bitrate,
  0 being the best, and both entry points that set it are recorded
  as
  clamping an out-of-range value and returning an error for it
  anyway - a
  combination a caller will otherwise read as "nothing happened".

  Several of these settings are rewritten during initialization,
  and the
  reference now says so, because the alternative is a caller
  concluding the
  library ignored them. The bitrate bounds are snapped to the rates
  the
  format actually offers, so asking for one number and reading back
  a
  nearby one is correct behaviour. The target average is clamped
  into the
  window the bounds leave, and it is not confined to the average
  bitrate
  mode: with a constant bitrate and no bitrate set, it becomes the
  bitrate.

  The two filters look symmetrical and are not, which is the single
  most
  useful thing to know about them. A lowpass cutoff of zero asks
  LAME to
  pick one, and picking one can change the output sample rate,
  because the
  encoder then chooses the lowest rate that still carries the
  cutoff. A
  highpass cutoff of zero means no highpass at all: nothing derives
  one,
  so the filter exists only if a caller asks for it. The transition
  widths
  are preferences in both cases, since the polyphase filter can
  only place
  a transition on a band boundary.

  Documentation only: the comment-stripped source is unchanged byte
  for
  byte, so neither the library's behaviour nor its interface is
  affected.

2026-07-27 11:30  aleidinger

  Continues the public API documentation with the settings that
  shape the
  frames themselves - the four header flag bits, the optional
  per-frame
  checksum and the bit reservoir - and with the quantization and
  noise
  shaping controls that follow them.

  The header flags are documented as what they are: declarations
  LAME
  writes through and never acts on, one of which defaults to set
  rather
  than clear. The checksum entry states its price, two bytes per
  frame
  taken out of the space left for audio, and warns that the header
  bit
  carries the opposite sense to the setting.

  Three of these are not the booleans their names suggest. The ISO
  compliance setting is a three-way choice of how large a bit
  reservoir the
  bitstream may rely on, and its default is the most permissive of
  the
  three rather than the zero the name implies. The psychoacoustic
  tuning
  entry point is a single integer packing six unrelated fields,
  whose
  layout and quarter-decibel encoding a caller has no way to
  discover; it
  is now written out, together with the advice to compose the value
  against
  what is already there instead of assigning it. The two
  quantization
  comparison settings are unset by default and acquire different
  values
  during initialization, so reading one before and after
  initializing gives
  two different answers with nobody having set anything.

  The remaining experimental switches are described by what they do
  to the
  encode - one gives up the extra bits normally spent on the
  topmost
  scalefactor band, the other forces a short-block analysis the
  model would
  otherwise skip - and the obsolete padding control is marked
  obsolete and
  states that it reports success unconditionally, having nothing
  left to
  fail at.

  Documentation only: the comment-stripped source is unchanged byte
  for
  byte, so neither the library's behaviour nor its interface is
  affected.

2026-07-27 11:29  aleidinger

  Continues the public API documentation with the settings that
  steer an
  encode as a whole: the algorithm-effort level, the channel mode,
  the
  bitrate and the compression ratio it can be given as instead,
  free
  format, the analyzer and header switches, the ReplayGain and
  decode-while-encoding measurements, the gapless bookkeeping, and
  the
  three callbacks that decide where the library's own output goes.

  Several of these behave in ways a caller cannot guess from the
  name, and
  each is now said where it will be read. The effort level is not
  the
  audio quality setting and clamps out-of-range values instead of
  refusing
  them. Setting a bitrate above the tabulated maximum silently
  switches
  the bit reservoir off, because the two cannot be combined. Asking
  to
  decode while encoding fails outright in a library built without
  that
  feature, which is a build property and not a mistake by the
  caller. And
  the automatic mid/side function ignores its argument entirely:
  whatever
  it is given, it selects joint stereo.

  The obsolete entry points are marked as such and say what to call
  instead - several are now plain aliases for the function that
  replaced
  them, and one has done nothing at all since the encoder it
  belonged to
  was removed.

  Documentation only: the comment-stripped source is unchanged byte
  for
  byte, so neither the library's behaviour nor its interface is
  affected.

2026-07-27 11:29  aleidinger

  Continues filling in the public API documentation with the
  settings that
  describe the encoder's input: how many samples there are, at what
  rate
  and in how many channels, what to scale them by, and what rate to
  write
  into the stream.

  Two properties of this whole interface are stated once, at the
  file, and
  not repeated on every function. A setter validates only what it
  can see,
  so whether a combination of settings is usable is decided later;
  and a
  getter cannot report an error at all - given an unusable instance
  it
  returns 0, which for most of these settings is also a legitimate
  value,
  so a caller has to check the instance rather than the result.

  Two things worth a caller's attention are said where they will be
  read.
  Both settings that describe the input have defaults, so an
  encoder that
  is never told about its input initializes successfully and
  encodes as
  though it were CD audio - a wrong result rather than an error.
  And the
  sample count is not a limit on encoding: it feeds a frame
  estimate, and
  its default is the documented "length not known" value rather
  than a
  count.

  Documentation only: the comment-stripped source is unchanged byte
  for
  byte, so neither the library's behaviour nor its interface is
  affected.

2026-07-27 11:28  aleidinger

  The generated documentation has so far only ever existed in
  whoever's
  build directory produced it. This adds the step that puts it
  where
  people can read it: build both sets - the public library
  reference and
  the internal developer documentation - and copy them into the
  website
  working tree.

  It stops at the working tree. Committing and uploading the
  website is
  the maintainer's step, the same as committing to the repository,
  so the
  script writes, says exactly what it wrote, and gets out of the
  way.

  Both sets are published, which is a decision rather than a
  default: the
  internal one documents structures and functions that carry no
  stability
  promise at all. It is therefore linked only from the
  developer-facing
  pages, and never without saying what it is not.

  The copy is a clean copy, so a page that no longer exists stops
  being
  served rather than lingering. And nothing is copied at all unless
  the
  generated documentation contains something that could only have
  come
  from parsed source: a run that reads no input still exits
  successfully
  and still writes a complete set of stylesheets and images, and
  copying
  that over the website would quietly replace a working reference
  with an
  empty one.

  The generated HTML is not added to the distribution; it is
  reproducible
  from the tarball, and a second copy would only go stale.

2026-07-27 11:27  aleidinger

  Rolling a release currently ends with a tarball nobody has tried.
  This
  adds a script that takes one, unpacks it, builds it in every
  configuration the machine can build, runs the tests in each, and
  reports
  every step as a named check with a short description of what it
  establishes and a verdict.

  Everything it uses comes out of the tarball rather than the tree
  it was
  rolled from - the build harness, the ABI check, the man pages -
  because
  a file missing from the tarball is exactly the defect being
  looked for.
  It continues through all its checks and only exits non-zero at
  the end,
  since a release candidate is more useful fully surveyed than
  abandoned
  at the first problem.

  A check that cannot be made reports one of two verdicts rather
  than one.
  SKIP means a prerequisite is missing on this machine and
  installing it
  would produce a real answer; not applicable means the check has
  no
  meaning on this path at all and nothing installable would change
  that.
  The distinction is what makes a log from somebody else's machine
  readable, and it is what lets the PowerShell companion for the
  native
  Windows build be honest about the checks that only exist in the
  autotools build.

  The build harness gained one option along the way: extra
  configure
  arguments to be added to every cell. The per-cell unit tests need
  it -
  without it no cell enables them, so those checks would have
  reported
  "skipped" for ever while looking like they were being run.

2026-07-27 11:26  aleidinger

  Continues filling in the public API documentation, this round the
  calls
  that bracket an encode: creating an instance, turning the
  settings into a
  usable encoder, starting and finishing a bitstream, releasing the
  instance, and the two reporting calls that describe the
  configuration
  those steps arrived at. Each states what it assumes, what it
  returns and
  what it does not do - notably that finishing the stream is not
  the same
  as releasing it, and that the one call kept only for binary
  compatibility with older releases loses the window between the
  two.

  The encoding engine's own file is described as well, so the
  reference
  has a page for it rather than a set of functions with nothing
  around
  them. The long-standing request for friendlier output from the
  detailed
  configuration dump is kept with it, as a to-do on the function it
  concerns rather than a note floating in front of it.

  The reference had also been listing internal structures. The only
  one a
  caller ever names is the version struct, which is documented; the
  rest
  are LAME's own and are now hidden, which completes the split the
  previous
  round set up for functions and removes the last name in the
  public
  reference that is not an exported symbol.

  Documentation only: the comment-stripped source of both files is
  unchanged byte for byte, so neither the library's behaviour nor
  its
  interface is affected.

2026-07-27 11:25  aleidinger

  The functions reporting LAME's version, the psychoacoustic
  model's version
  and the build's pointer width are part of the public API but were
  described
  in a line each, with no statement of what a caller may do with
  the returned
  string or when two builds produce the same one - which is the
  property that
  decides whether a version belongs in an encoded stream. Document
  them at
  their definitions, with the numerical form's structure and an
  example of
  testing for a minimum version.

  One of them was documented as feeding the LAME tag. It does not:
  the tag
  carries its own string from a function that is not exported,
  whose width is
  fixed by the tag format, and which is now marked internal. The
  public
  function has no length guarantee at all, so a caller copying it
  into a fixed
  field has to bound the copy - said where that caller will read
  it.

  The public documentation configuration now hides undocumented
  members. The
  public and internal APIs are defined in the same files and are
  told apart by
  the internal marker, not by excluding directories; without this
  an internal
  function's name still appeared in the public output once its
  comment body had
  been stripped.

  Documentation only: the comment-stripped token stream of every
  touched file
  is byte-identical.

2026-07-27 11:24  aleidinger

  The sample rate declared in an AIFF header reaches the encoder as
  an int,
  with nothing checking that the conversion is defined. It is not,
  for any
  value outside that type's range, and a crafted COMM chunk can
  declare
  three kinds of such a value: an infinity, which is what an
  all-ones
  exponent means; a finite rate far above the range; and a negative
  one. In
  practice each converts to something the encoder then refuses, so
  the file
  is rejected either way - but only by accident of what the
  conversion
  happens to produce.

  Validate the rate where the chunk's other fields are validated
  and treat
  one that cannot be represented as the malformed field it is.
  Nothing a
  real encoder writes is affected. The unit test covers each of the
  three,
  none of which it reached before.

  Frontend-only; the library and the bitstream are untouched.
2026-07-27 11:24  aleidinger

  The floating point encoding entry points screen their input for
  NaN and
  infinity, because such a sample spreads through the psycho
  acoustic model and
  trips an assertion inside it. The library is built with
  -ffast-math, which
  tells the compiler that no such value ever occurs and so entitles
  it to delete
  the screen. Compilers have begun acting on that: from clang 21
  onwards the
  screen is absent from the built library on every platform, and
  one non-finite
  sample from the caller terminates the application. gcc and
  earlier clang keep
  it, which is why this presented as a single platform misbehaving.

  Spelling the test in terms of the raw exponent bits does not
  avoid it - the
  integer comparison is recognised as a floating point class test
  and folded just
  as isfinite() would be. The value instead reaches the comparison
  through a
  volatile object, which the compiler may not reason across. The
  cost does not
  rise above the run-to-run spread of an encode.

  The unit test needs the same treatment for the same reason: built
  with the
  library's flags it could not construct a non-finite sample to
  test with, so it
  failed whether or not the library was sound - and would have gone
  on failing
  after a fix.

  The comment on the optimization flags gains the general point,
  since the flag
  is where this is worth knowing about.

2026-07-27 11:23  aleidinger
2026-07-27 11:23  aleidinger

  Passing CFLAGS to configure suppressed the project's own
  optimization
  settings entirely. One flag on the command line was enough to
  drop
  -ffast-math, which the DSP code is validated with and which
  changes the
  encoder's output, along with the rest of them - silently, and
  with
  nothing in the build log to say so.

  They are now always applied, with the given CFLAGS placed after
  them, so
  it adds to the build and overrides only what it names.
  CFLAGS='-g' asks
  for debug information and keeps the optimization; CFLAGS='-O2 -g'
  asks
  for both and still keeps the arithmetic settings. Anything can
  still be
  countermanded by naming its opposite, since the later flag wins.

  A default build is unchanged, flag for flag.

  The maintainer guide for the ABI check asked for CFLAGS='-g -O2'
  to get
  the debug information its deepest check needs, which was this
  problem in
  miniature; it now asks for CFLAGS='-g'.

2026-07-27 11:22  aleidinger

  Both are exported from the library and called across the library
  boundary by the frontends, but they were declared only in an
  internal
  header. An analyzer frontend outside the tree therefore had to
  write the
  prototypes itself, which is what our own frontend did too - with
  a
  comment saying the internal header pulls in too much to include.

  Declaring them where the rest of the decoding interface lives
  removes
  that. The plotting structure stays an incomplete type: it is only
  ever
  passed by pointer, its layout is internal and moves with the
  encoder, and
  a caller that wires the hooks up never needs its fields. One that
  does
  need them includes the internal header and takes what comes with
  it.

  The two now-redundant declarations are dropped.
2026-07-27 11:21  aleidinger

  The unit-test page said which configure option turns the suite on
  and
  left the rest to be worked out. Added the operational half: that
  the
  option is what matters and having CMocka installed does not
  enable
  anything on its own, where the per-test logs and the collected
  failure
  log are written, and that a single test binary runs on its own.

  The distinction worth stating is between the two targets that
  sound
  interchangeable. Only "make check" can fail; "make test" prints a
  count
  of the bytes by which the encoder's output differs from the
  committed
  reference and always succeeds, and that count is expected to be
  non-zero
  on a different processor or compiler. Reaching for it to find out
  whether
  something is broken gives an answer that means nothing.

2026-07-27 11:19  aleidinger

  The exported interface is written down twice, once per platform,
  and both
  files are maintained by hand: the linker is told to export
  exactly what
  they list, so they are not documentation of the ABI, they are the
  ABI.
  Nothing checked them against each other or against the library
  that was
  actually built.

  The new target does, in three steps that get deeper as the tools
  allow.
  The export lists are compared with one another, which needs
  nothing but
  the source tree. The built library's export table is read back
  and
  compared with the list for its platform. Where libabigail is
  installed
  and the build carries debug information, the interface is
  compared with a
  baseline committed alongside, which also catches the changes that
  keep
  every name intact: a parameter that changed type, a struct that
  gained a
  member, an enum whose values moved.

  A missing tool skips a step and never fails the run; a step that
  could be
  made and did not hold does. The check needs no audio input and no
  second
  build to compare against, so it also runs from an unpacked
  tarball, and
  the baseline ships in the distribution so that it can.

  The two lists have never named the same set of symbols, and
  bringing them
  together is part of this. The rule they follow: one list per
  operating
  system, not one per build, each the logical OR over every
  configuration
  we ship. A symbol belongs in it when the code is compiled in and
  is part
  of the exported interface, whatever any single build does with
  it.
  Deprecated code that is still built is still exported and still
  belongs;
  only what is not compiled at all, or is not part of the
  interface, stays
  out.

  Applying that, the DLL gains what the shared library alone
  exported so
  far: the decoder analysis hooks, so that an analyzer frontend
  outside the
  library can reach them on Windows too (SF bug #515, which was
  answered on
  POSIX alone), the Latin-1 tag setters whose ucs2, utf16 and utf8
  counterparts the DLL has exported all along, and the deprecated
  entry
  points whose declarations the header compiles out while their
  definitions
  are still built. Adding a name to the Windows list is additive;
  nothing
  that links against the DLL today is affected.

  What a green run does not say is written down with it: it
  compares
  against the union of the configurations we ship rather than the
  one that
  was built, so it cannot say what this build contains; it says
  nothing
  about behaviour, so an entry point that links and does nothing
  passes; it
  reads only the library built here, so a fault in the Windows list
  surfaces only in a Windows build; and it inspects the library's
  exports
  rather than the programs we ship, so a symbol the frontend needs
  can be
  dropped with every check still green - which is how the analysis
  hooks
  were nearly lost.

2026-07-27 11:19  aleidinger

  The rule that expands the Doxyfile templates substituted a
  placeholder
  named the same as one of Autoconf's own variables. Because the
  makefile
  itself goes through config.status, the search pattern was
  replaced along
  with everything else, leaving a rule that looked for the absolute
  source
  path inside the template and matched nothing.

  Nothing was substituted, so both configurations were handed input
  paths
  that do not exist and documented an empty tree: the generated
  output was
  stylesheets and icons with not one page of content in it. Doxygen
  reports
  missing inputs as warnings among its others and still exits
  successfully,
  which is why the documentation appeared to build for as long as
  it did.

  Renaming the placeholder to one Autoconf has no reason to touch
  fixes it.
  The neighbouring placeholders were never affected, having names
  it does
  not recognize. The internal configuration now produces 849 files
  where it
  produced 45, and the public one 152.

2026-07-25 10:36  aleidinger

  The page documented only the current invocation, so a reader
  coming
  from the older single-argument form had no signal from the manual
  that
  the syntax had changed, or why - it had to be pieced together
  from the
  changelog or the source. Add a short HISTORY section so the
  manual page
  answers that on its own.

2026-07-25 10:36  aleidinger

  Record the run-time SIMD work in the user-facing history: which
  inner
  loops were vectorized, the measured whole-encode speedups for CBR
  and
  VBR on both toolchains, that AVX2 helps CBR only, and the new
  --noasm avx2 lever that keeps SSE2 while disabling just the AVX2
  tier.

2026-07-25 10:35  aleidinger

  The run-time SIMD dispatch for the hot quantization loops makes
  two
  choices that are counter-intuitive and easy to reopen later: the
  ladder
  skips SSE4.1/SSE4.2 entirely, and the variable-bitrate noise
  estimate is
  offered at SSE2 only. Add an internal Doxygen page recording why
  - a
  16-bit code path is denser than the 32-bit SSE4 instructions for
  data
  this small, and the noise routine is gather-bound with a fixed
  reduction
  order that a wider vector cannot exploit - and cross-reference it
  from
  the dispatch selector and the affected routines.

2026-07-25 10:35  aleidinger

  Estimating how much quantization noise a scalefactor band would
  carry is one
  of the larger costs of a variable-bitrate encode: the band is
  quantized and
  the squared error summed, once per candidate scalefactor, many
  times per
  frame. As with the xr^(3/4) quantiser, every compiler was left to
  vectorise
  this on its own and they did so unevenly, so "the encoder" ran
  materially
  different code depending only on which one built it. The loop now
  has an SSE2
  implementation chosen at run time, the way the Huffman table
  search and the
  xr^(3/4) quantiser already are, so every x86-64 CPU runs it. An
  AVX2 version
  was written and measured and made no difference to this routine's
  variable-bitrate work - the eight-wide gather is no faster than
  the SSE2 one on
  the cores tested - so it is not carried; the capability ladder
  allows a routine
  to exist at a single tier. The scalar routine stays as the common
  ground and
  the correctness reference, and narrow bands - about a third of
  the calls,
  carrying a fifth of the values - keep to it, below a width taken
  from a
  histogram of real encodes.

  The quantization part is elementwise and produces the same
  integers as before.
  The sum of squares is a floating-point reduction, and there the
  compilers had
  quietly disagreed: gcc and clang, under this library's fast-math,
  reassociate
  the sum into the natural horizontal one and agree with each
  other, while MSVC
  keeps the source order. The vector code pins the gcc/clang order
  and holds the
  running sum in a register so the compiler does not reassociate it
  back, so the
  vector code and all three toolchains now compute the estimate the
  same
  way where before it was compiler-dependent. Pinning that order
  changes the
  last bit of the estimate on the toolchains that had reassociated
  differently.
  On the material tested this leaves the encoded bitstream
  unchanged on
  everything except the hardest transient tracks, where it flips a
  single
  scalefactor; scored against the original with PEAQ that flip is
  perceptually
  identical (the objective difference grade does not move), and
  every track of
  the quality corpus scores an unchanged grade across the
  variable-bitrate modes.

  Because the compilers already vectorised much of this, the wall
  clock is
  unchanged on gcc and clang; the measurable gain is on MSVC, which
  had left more
  of it scalar - a few percent of a variable-bitrate encode on a
  Core i7-10700.

  A unit test checks the SSE2 routine against a double-precision
  reference over
  the tail cases and the ends of the index range, which a real
  encode cannot be
  relied on to reach. The scalar routine and the alternative
  IEEE-754
  formulation are left untouched; a build selecting the latter
  keeps its own path.

2026-07-25 10:34  aleidinger

  Each cmocka test silences its unused fixture argument with a
  `(void) state;`
  statement in the body. The library marks a deliberately unused
  parameter with
  an attribute macro instead, and one of the tests had started to
  follow that;
  the rest had not, so the same intent was written two ways across
  the suite.

  This settles on the macro everywhere the parameter is
  unconditionally unused.
  Most of these tests compile against the public library API alone
  and pull in no
  internal header; making them reach into one just to borrow the
  macro would be
  the wrong dependency for a public-API test, so they take it from
  a small header
  of their own that carries the same definition. The tests that
  already include
  the internal header use it directly.

  Only the always-unused case is converted. Casts that exist to
  discard a return
  value, and ones whose parameter is unused only in a particular
  build
  configuration, are deliberately left as they were - the macro
  would say the
  wrong thing about them.

2026-07-25 10:33  aleidinger

  Turning the scaled spectral values into quantized integers is one
  of the
  larger costs of a constant-bitrate encode, and every compiler was
  left to
  vectorise its inner loop or not on its own. Some do: current gcc
  and clang
  already emit the four-wide sequence. MSVC does not, and left the
  loop
  essentially scalar, so "the encoder" ran materially different
  code depending
  only on which compiler built it. Writing the loop out makes every
  toolchain
  run the same code, the way the CPU-dispatch ladder already makes
  every CPU of
  one architecture do - and it recovers about eight percent of a
  constant-bitrate
  encode on the toolchain that had been leaving it on the table,
  with a gather on
  the wider tier on top.

  The loop is elementwise - scale, truncate, look up a rounding
  term, add,
  truncate - with no accumulation, so the vector form produces the
  same integers
  as the scalar one and the output does not move. A unit test
  checks it against
  an independent scalar reference over the tail and the ends of the
  index range,
  which a real encode cannot be relied on to reach.

  There is one exception, and it is a property of the old code
  rather than the
  new. On 32-bit x86 the compilers compute scalar floating point in
  the x87
  unit, which keeps a wider intermediate than single precision; the
  scalar loop
  therefore rounded from that wider value, while the vector form
  rounds from a
  true single-precision one. So a 32-bit build's output shifts
  slightly - the
  same shift a 64-bit build already had relative to it, now
  reaching 32-bit too.
  64-bit builds, and 32-bit builds that do scalar float on SSE, are
  unaffected.

  Short regions stay on the scalar path, where the setup does not
  pay for
  itself; a fifth of the calls are that short and they carry under
  a percent of
  the values.

2026-07-25 10:32  aleidinger

  Choosing the table that encodes a region in the fewest bits is a
  quarter to a
  third of the time a constant-bitrate encode spends, and more than
  a fifth of
  a variable-bitrate one - the largest single cost in the encoder
  that had no
  vector implementation on any platform, and none of the compilers
  in use
  vectorise the table lookups on their own.

  The work is integer arithmetic over constant integer tables, so
  the vector
  form computes the same sums in a different order and the output
  is identical
  by construction rather than by measurement. A unit test checks
  the routines
  against a plain scalar reference over the boundaries an encode
  cannot be
  relied on to reach.

  What makes it worth doing is narrowing the values to sixteen bits
  first.
  They are quantized magnitudes far below that, and the narrower
  form both puts
  eight of them in a register instead of four and brings two useful
  instructions into reach on the baseline: a signed maximum, and a
  multiply-add
  that turns a pair of values into their table index on its own. So
  the whole
  gain is available on any processor of the last two decades rather
  than only
  on recent ones; the wider tier adds a further doubling of the
  maximum alone,
  and nothing above the baseline helps the lookups at all.

  Narrowing saturates, which only the maximum can meet. It reports
  its value
  exactly while that value can matter, and something larger than
  the rejection
  threshold otherwise - which is all its caller asks. A
  compile-time check
  ties that to the threshold, so raising the threshold past the
  saturation
  point stops the build instead of quietly changing a result.

  Regions below a few dozen values stay on the scalar path: a third
  of them are
  that short, they hold about a twentieth of the values between
  them, and the
  vector form is slower there than the loop it replaces.

2026-07-25 10:31  aleidinger

  The encoder chooses its vector code from one ordered list of
  instruction
  sets, so adding a wider one is a new entry rather than another
  flag tested at
  every call site. AVX2 becomes the top entry, above SSE2: the
  configure
  summary reports what was built, and --verbose reports what the
  running
  machine actually got.

  The --noasm switch, which already turned the vector code off
  wholesale, gains
  a name for the new tier. It can disable AVX2 on its own and leave
  SSE2 in
  use, so one tier can be measured against the one below it and
  against the
  plain C path the way a speed test or a bug hunt wants; disabling
  SSE still
  removes the whole group above it, and the switch may be repeated
  to turn off
  more than one.

  Detecting AVX2 is not one question but three. The processor must
  have the
  instructions, the operating system must preserve the wider
  registers across a
  context switch, and only then may that state be read at all.
  Asking the
  first alone reports success on a system where the registers are
  silently
  corrupted, so the path that queries the processor directly now
  asks all
  three; compilers offering their own feature test already cover
  it.

  The build-time test compiles both an integer and a floating point
  construct,
  because they do not answer alike: on 32-bit x86 under the
  optimization flags
  used here, one toolchain accepts the first and rejects the
  second. A test
  that asked about integers alone would promise a capability the
  build cannot
  deliver. Where the per-function form is rejected, the fallback
  gives the
  file its own baseline, as the tier below already does.

  The list is per architecture and names real instruction sets, so
  each
  architecture carries only the entries that exist on it and
  reports its own.
  None of it is exported and the library interface is unchanged.

2026-07-25 10:30  aleidinger

  A configuration header states what the platform has; including a
  system
  header from it puts that header in front of every translation
  unit
  whether or not it needs one. The sources that use the fixed-width
  integer types already ask for them through the guard the rest of
  the
  tree uses, so reporting the header as present is enough to reach
  them on
  Windows too.

2026-07-25 10:30  aleidinger

  Two defects in the analyzer frontend, both surfaced by warnings
  the
  Windows build had never counted.

  The plot title is split at the first newline using a byte offset
  held in
  an int, which is then compared against the string length as a
  signed
  value and used for the remainder's length. Hold the offset in the
  type
  the string functions actually return and convert once, at the
  drawing
  call that wants its own signed length.

  Separately, the version-string stringify macro redefined a macro
  of the
  same name that the version header already provides with a
  different
  meaning, so which of the two the rest of the file saw depended on
  include
  order. Use the existing one instead of declaring a second.

2026-07-25 10:29  aleidinger

  The Windows configuration header turns off MSVC's deprecation
  warnings
  for the standard library names this code deliberately keeps, but
  two
  cases slipped past it. The legacy encoder DLL includes no
  configuration
  header at all, so nothing that header sets ever applied to it.
  And the
  POSIX names MSVC deprecates in favour of an underscored spelling
  of its
  own answer to a different switch than the one already set.

  Give the DLL the same configuration prologue every other source
  has, and
  set the second switch beside the first. The deprecation reports
  left in
  this build are the legacy sockets calls in the RTP frontend,
  which are
  worth replacing rather than silencing.

2026-07-25 10:29  aleidinger

  The Windows configuration header declared int8_t and its siblings
  itself, from a time before the compilers used here shipped
  <stdint.h>.
  Under MSVC that made int8_t an alias of plain char, so as soon as
  an
  optional library's header pulled in the real <stdint.h> the type
  was
  redefined as signed char and the build reported it. The
  alternative
  spelling in the same block declared the names as object-like
  macros,
  which silently corrupts any later declaration using one of them
  as a
  type.

  Include the standard header instead and report it as present, so
  the
  guards elsewhere in the tree that ask for it take the same path
  on
  Windows as they do everywhere else. The two floating-point
  aliases the
  block also declared had no users.

2026-07-25 10:28  aleidinger

  The decoder returns the number of samples it produced in an int,
  and the
  demultiplexing loop indexes the caller's output buffers with it.
  That
  count was narrowed from the decoder's own size_t without a check.
  libmpg123 bounds a single frame far below the limit, so this is
  not
  reachable in practice, but a wrapped count would then be used as
  a
  length against buffers sized by the caller.

  Report the failure at the point the count is computed instead.
2026-07-25 10:28  aleidinger

  lame_get_maximum_number_of_samples() derives a sample count from
  a
  size_t buffer size and returns it in an int, without bounding any
  step
  of the estimate. From a buffer of about 780 MB upward the frame
  count
  multiplied by the frame size overflows, and the function returns
  a
  negative sample count, which no encode call can accept. Larger
  buffers
  return arbitrary values.

  This is not specific to 64-bit builds. Only the division narrows
  with
  the pointer width, and it is the least reachable of the three
  conversions; the overflow of the product is reached on any
  platform
  whose size_t can express the buffer size.

  Bound each step to the range its result is returned in, so a
  buffer too
  large to describe reports the largest sample count an encode call
  can
  take rather than a wrapped one. Answers below that limit are
  unchanged.

2026-07-23 08:15  aleidinger
2026-07-23 08:14  aleidinger

  Where LAME is built without IPv6, the destination address is read
  with a
  field width of eleven characters into a buffer of sixteen. A
  dotted quad can
  be fifteen, so anything longer is silently cut short and the
  stream is sent to
  a different host than the one asked for, with no diagnostic -
  including the
  multicast address the program's own usage text suggests. Widen
  the field to
  what the buffer holds.

2026-07-23 08:14  aleidinger

  mp3rtp has never had one, so a distribution that builds the
  program installs
  a binary its users have no documentation for. The page is
  installed only where
  the program is, and distributed unconditionally.

  Manual page contributed by Fabian Greffrath.
2026-07-23 08:13  aleidinger
2026-07-23 08:13  aleidinger
2026-07-23 08:12  aleidinger

  The manual page, the HTML option reference and the install notes
  all described
  the vectorized routines as assembler optimizations that appear
  only if an
  assembler was found at build time. Neither half is true any more:
  the routines
  are compiled into every x86 binary and chosen per processor at
  run time, and
  nothing needs an assembler.

  "--noasm" keeps its three values, but only one of them still
  selects
  something, so say which. The install notes also told readers to
  build with a
  makefile that was removed along with the bundled decoder.

2026-07-23 08:11  aleidinger

  The vectorized routines have been part of LAME since 3.98, and
  the two checks
  that could switch them on only ever succeeded on 64-bit Windows:
  one tested a
  macro that every x86-64 Windows toolchain defines, the other was
  defined in a
  single Visual Studio property sheet. Even there only one of the
  two routines
  was reached; the other needed the property sheet. So Linux,
  FreeBSD, macOS
  and every 32-bit build compiled the routines into the binary and
  then called
  the plain C code instead.

  32-bit x86 did not even compile them. The configure check asked
  whether the
  compiler targets SSE2 by default, which is a stricter question
  than the code
  asks, since the routines carry a per-function target attribute
  and need no
  such baseline. That check was tightened in 3.100 to repair a real
  build
  failure, and the attribute that made the strictness unnecessary
  arrived in
  3.101, but the check was never revisited.

  Both conditions are replaced by what every toolchain already
  publishes: a
  compile-time test of the target baseline, and a run-time query of
  the
  processor where the baseline does not already guarantee the
  instructions. The
  routines are now built on every x86 target and chosen per CPU, so
  one binary
  serves machines with and without SSE2, and "lame --verbose"
  reports what the
  machine it is running on actually got. The configure check is
  compiled with
  the flags the build really uses, because one supported
  combination rejects the
  attribute and a check run with other flags would enable code that
  then fails
  to compile - which is how 32-bit x86 lost these routines in the
  first place.

  With the intrinsics reaching every platform, the hand-written
  assembler has
  nothing left to offer. It required an external assembler, was
  unreachable on
  any 64-bit host, targeted an instruction set AMD removed from its
  processors
  in 2010, and half of its files had not been assembled by any
  build system in
  this century. It is removed, together with the build machinery,
  the configure
  switch and the Visual Studio configurations that existed to
  select it or to
  select the vector code that is now always present. No assembler
  is needed to
  build LAME any more.

  This changes which code path the encoder runs, so the output can
  differ in the
  last bits from a build that used the C path; it is
  quality-neutral by
  measurement rather than identical.

2026-07-22 12:51  aleidinger

  Sanitizer runs report only on code that actually executes, and
  they are
  far too slow to run against every option combination the encoder
  accepts.
  Choosing which invocations to run under them was a matter of
  judgement,
  with no way to tell an invocation that reaches new code from one
  that only
  repeats what another already covered.

  Measure it instead. The harness builds an instrumented matrix
  whose cells
  are the axes of conditional compilation - a line inside a
  preprocessor
  conditional that no configuration enables cannot be reached by
  any test,
  however the test is written - runs a workload against each cell
  while
  capturing coverage per invocation, and reports what each
  configuration
  uniquely contributes together with a ranked, minimal set of
  invocations.

  The workload deliberately includes invocations that are supposed
  to fail.
  The input-rejection paths are reachable only by an invocation
  that exits
  non-zero, so a harness that treats a non-zero exit as its own
  failure
  silently drops exactly the error handling a sanitizer run most
  wants to
  exercise. Every entry declares its expected outcome and a
  mismatch in
  either direction is reported.

  The option lists under test/ are read directly rather than
  copied, so the
  encoder-settings coverage curated there stays maintained in one
  place.

  Maintainer tooling; none of it is needed to build or use LAME.
2026-07-22 11:27  aleidinger
2026-07-22 11:26  aleidinger

  The summary printed at the end of configure covered only the
  version
  type, the frontend linking, and whether the internal options and
  the
  unit tests were enabled. Everything else about the resulting
  build - the
  optional libraries that were found, which programs will actually
  be
  built, and the code generation settings - had to be read back out
  of the
  configure log.

  List them. The vector routines are named by the instruction sets
  the
  build compiles them for rather than by what the host CPU
  supports, since
  the two are not the same thing.

  libsndfile is reported with three outcomes rather than two:
  asking for it
  and not finding it falls back to the internal file io, which
  until now
  was visible only as a single warning in a long log.

2026-07-22 11:13  aleidinger

  Extends the existing warning-cleanup point with the 64 bit
  narrowing
  conversions and the obsolete empty parameter lists, crediting the
  parts
  that came from a contributed patch, and records the truncated
  declared
  length as an entry of its own.

2026-07-22 11:12  aleidinger

  Four console helpers and one character-encoding helper are
  defined with
  an empty parameter list, the pre-standard form that declares
  nothing
  about what the function takes. For the console ones the header
  already
  declared them as taking no arguments, so each definition
  disagreed with
  its own prototype. Compilers that diagnose the obsolete form warn
  at
  every one of them.

  Declare them as taking no arguments.

  A declaration for a frontend entry point that has no definition
  and no
  callers anywhere in the tree is removed rather than converted.
  The
  header it sat in is internal to the frontend and is not
  installed, so
  nothing outside the tree can refer to it.

  The console conversions are from a patch by Maya R. Odinezenko
  (SF patch
  #106); the remaining conversion and the removal are not.

2026-07-22 11:10  aleidinger

  When told to read exactly as many samples as the input declares,
  the
  frontend held that declared count, and its running total of
  samples
  already read, in an unsigned int. The count reaches it from the
  library
  as an unsigned long. Where long is the wider type, a declared
  length
  above 2^32 samples was truncated before it was used, so reading
  stopped
  at the wrong point.

  Hold both at the source width instead. Only the final clamp still
  narrows, and the test guarding it already bounds the value to
  less than
  one frame. Choosing the API's own type rather than a fixed-width
  one
  keeps this a no-op where long and int are the same width.

  The documented sentinel for an unknown length keeps its value at
  either
  width, so streams of unknown length are unaffected.

  SF patch #105 flagged the same conversion; it is addressed here
  by
  widening rather than by casting.

2026-07-22 11:09  aleidinger

  Where long is wider than int, the frontend implicitly narrows
  long,
  off_t and size_t values to int when storing sample counts,
  decoder
  delays, sample rates and argument lengths. Compilers that
  diagnose
  implicit narrowing warn at every one of them, so a warning-clean
  frontend build is not possible on 64-bit targets.

  Cast at each site. Every value is bounded to the int range either
  by
  construction or by a range check already in place, so this states
  the
  intent of conversions that were already happening and does not
  change
  behaviour.

  Based on patches by Maya R. Odinezenko (SF patch #105, #106).
2026-07-22 11:09  aleidinger

  The MP3 writer assembles bytes by shifting a value into position
  and OR-ing it
  into the buffer. The value being placed can carry the sign bit,
  so shifting it
  left to position it is a left shift that overflows the signed int
  - undefined,
  though only the low bits are ever kept. The three writers that
  share this
  pattern (the two putbits variants and the header writer) now
  shift through
  unsigned, which is defined and leaves the stored bytes unchanged.

  The CRC-16 update likewise shifts its running value left each
  step, and that
  value grows past bit 30, making the signed shift a shift into the
  sign bit.
  Computing the CRC through unsigned locals makes every step
  defined; the tested
  bit and the polynomial XOR are unchanged, so the CRC is
  identical.

  Output is bitstream-critical, so this was checked byte-for-byte
  against the
  unmodified library across steady-tone, transient/short-block, and
  error-protected (CRC-bearing) encodes at several bitrate and
  quality settings,
  plus the decode paths - all identical. UBSan no longer reports
  either line; the
  baseline reproduced both, including the CRC shift, on the
  error-protected
  encode.

2026-07-22 11:08  aleidinger

  In the short-block subblock-gain path, a scalefactor is reduced
  and, when it
  goes negative, used to compute an amplification exponent: 210 +
  (s << (scale +
  1)). By that point s is always negative - the non-negative case
  has already
  continued - so the shift is a left shift of a negative value,
  which UBSan
  flags. The intent is s * 2^(scale + 1); s is a small negative
  number that
  cannot overflow, so writing it as a multiply by a power of two is
  defined and
  gives the identical result.

  Because this is quantization, output is bitstream-critical.
  Verified
  byte-identical against the unmodified library on transient,
  short-block-heavy
  material under -V2, -b 320, -q 0 and --preset insane (the
  settings that reach
  this path), as well as the steady-tone and tagged cases, and the
  UBSan reports
  for this line are gone (the baseline hit it six times on the
  transient input).

2026-07-22 11:05  aleidinger

  frame_id_matches walks a one-byte mask up through the four bytes
  of a frame
  id, shifting it left by 8 each step: 0xff, 0xff00, 0xff0000,
  0xff000000. The
  step that produces 0xff000000 overflows the signed int, and the
  following one
  shifts that negative value again - both undefined, and UBSan
  flags the first.
  The value is only ever used as a bitmask, so the sign is
  irrelevant to the
  result.

  Making the mask unsigned turns reaching and shifting past the top
  byte into a
  defined wrap and leaves every mask value, and therefore every
  comparison and
  the returned bits, exactly as before.

  Verified against the unmodified library: encoding with a full set
  of ID3v2
  tags (which is what drives this matcher) produces byte-identical
  output, as do
  the plain encode and decode paths, and the UBSan report for this
  line is gone.

2026-07-22 11:04  aleidinger

  UBSan flags several integer operations in the WAV/AIFF/PCM reader
  as
  undefined, all value-dependent so a plain static pass cannot see
  them. None
  changes the output on a two's-complement machine, but each is
  undefined by the
  standard and worth making defined.

  unpack_read_samples assembles each PCM sample by shifting input
  bytes into an
  int. A byte of 0x80 or more shifted into the top position sets
  the sign bit,
  which is a left shift that overflows the signed int. The fix
  shifts through
  unsigned, which has the same width as int here (so every shift
  amount stays in
  range) and converts back to the same sample value. All eight
  branches of the
  byte-width/endianness ladder get the same treatment, not only the
  three the
  test corpus happened to reach, since they share the identical
  defect.

  The MPEG decode path likewise shifts a 16-bit sample up into an
  int; a negative
  sample made that a left shift of a negative value, fixed the same
  way.

  The WAV header size writer took a signed int. The streaming path
  writes a
  placeholder length of 0x7FFFFFFF, and the header adds the 44-byte
  prefix to it,
  overflowing the int. The size fields are unsigned by definition,
  so the writer
  now takes unsigned and the placeholder arithmetic is a defined
  unsigned wrap -
  the bytes emitted are unchanged.

  Verified value-identical against the unmodified reader:
  8/16/32-bit WAV and
  big-endian AIFF encode to byte-identical MP3, and decode to
  byte-identical WAV
  both to a file and to a pipe (the streaming placeholder path),
  with the same
  0x80000023 length still written. Frontend-only; the library and
  the bitstream
  are untouched.

2026-07-22 11:03  aleidinger

  set_get.c is almost all getter/setter pairs, and the command-line
  frontend
  drives only a fraction of them: a coverage run of the encoder
  leaves more
  than half the file's lines unexecuted. Those lines are not dead -
  they are
  the public interface every library caller relies on - so they are
  exactly
  the part that most needs a test and had none.

  The new test exercises each setter three ways where it applies: a
  valid
  round-trip through the matching getter, a call on an invalid
  handle (the
  validity-guard tail every function shares), and an out-of-range
  value (the
  reject path the frontend never takes). It groups the functions by
  contract
  - plain round-trip, 0/1 boolean validation, range checks,
  clamping, and
  setters with side effects on other fields - and adds the
  read-only,
  init-populated getters and the surviving deprecated stubs. A few
  of those
  stubs are still exported but no longer prototyped in the public
  header; the
  test declares them locally so that slice of the ABI is covered
  too.

  The internal-only tuning setters (masking adjust, ATH curve,
  short-block
  thresholds, substep, sfscale, subblock gain, and the like) are
  covered
  under the very gate the frontend uses for them: a normal build
  compiles
  that section out, while a build configured with --enable-internal
  runs the
  extra checks against the private set_get.h. Those symbols are
  withheld from
  the shared library, so under that option the test links the
  static archive
  to reach them. This half depends on the internal-options build
  support, so
  it must be applied after that change.

  This lifts set_get.c line coverage from roughly one half to 93%
  on its own,
  and gives the ABI a regression guard: a change that alters a
  validation
  rule, a clamp boundary, or an invalid-handle return now fails a
  test
  instead of silently shifting behaviour for downstream callers.

2026-07-22 11:02  aleidinger

  The frontend gates its developer-only tuning options (short-block
  thresholds,
  masking adjust, ATH curve, substep, sfscale, subblock gain, tune,
  preset-notune) behind a switch that, until now, nothing turned
  on: it was tied
  to no configure option and not to the alpha version either. So
  even in an alpha
  release those options parsed and silently did nothing. Worse, if
  the switch was
  turned on by hand the frontend no longer linked at all, because
  the setters it
  then calls are deliberately absent from the shared library's
  export list.

  This adds a configure option, --enable-internal, that makes the
  feature real
  and buildable. It is only meaningful for an alpha version, so
  asking for it on a
  beta or release tree is a hard configure error rather than a
  silent no-op.
  Because the internal setters are intentionally not exported, a
  frontend that
  uses them must link the static archive; --enable-internal
  therefore forces
  static frontend linking, and configure reports that it did so,
  and why,
  alongside a short summary of the resulting configuration. The
  export list is
  left untouched: a build with the option enabled produces a shared
  library with
  exactly the same public interface as one without it.

  The switch is defined per target - for the frontend and for the
  parameter-API
  unit test that also exercises these setters - rather than
  globally. A global
  definition would drag the internal code path of the argument
  parser into the
  other unit tests that compile it only for their argument helpers;
  those link
  the shared library, where the setters are not present. Keeping
  the definition
  local leaves them, and the library itself, exactly as they were.

  The internal header follows suit: the prototypes for these
  setters are now
  visible only when the option is enabled, matching the frontend.
  The handful
  that the library calls internally (the preset entry point, the
  scalefactor-scale
  setter, the M/S fix setter) stay visible in every build, since
  intra-library
  callers need them regardless.

2026-07-22 11:02  aleidinger

  The float sample reader scaled positive and negative samples by
  two
  constants named after the largest and the smallest representable
  integer. Neither name described its value: the negative one was
  negated
  into a positive magnitude, and the positive one was converted
  from a
  number a float cannot hold and rounded up. Both therefore stood
  for
  2^31, so the distinction the names implied did not exist.

  Use one constant named for what it is, the magnitude a full-scale
  sample
  maps to, and record why the surrounding clamps keep the
  conversion in
  range. The value is unchanged, so float input encodes
  byte-identically.

2026-07-19 15:24  aleidinger

  Record the truncated-header and decode write-failure detection,
  the
  Windows short-to-long path fix, the warning-clean build across
  GCC,
  Clang and MSVC, and the stricter maintainer-mode warnings.

2026-07-19 15:23  aleidinger

  When maintainer mode is configured, build the GCC/Clang tree with
  -Wextra
  and -Wshadow and treat all warnings as errors, so a lapse in
  warning
  cleanliness fails the build for developers. Regular and release
  builds
  are unaffected: maintainer mode is off by default, and each flag
  is
  probed for acceptance before use so an unsupported compiler skips
  it.

2026-07-19 15:22  aleidinger

  Several WAV and AIFF header fields were parsed and then
  discarded, and
  two AIFF format identifiers were never referenced at all.

  Put the ones that carry a real invariant to work: an extensible
  format
  header now has to describe a large enough extension and may not
  claim
  more valid bits than its samples hold, and an AIFF file in 64 bit
  floating point is named as unsupported instead of failing as if
  it were
  corrupt. The block alignment and byte rate only restate what the
  other
  fields say and are frequently written wrong, so they are reported
  as a
  mismatch under --verbose rather than rejected. The channel mask
  is
  advisory and is skipped, and the unreferenced identifier is
  dropped.

  Well-formed files, including extensible ones, are unaffected.
2026-07-19 15:17  aleidinger

  The fixed-width byte readers used by the WAV and AIFF header
  parsers
  ignored the result of fread(), so a file ending in the middle of
  a
  header was parsed as if the missing bytes were zeros and could
  drive the
  encoder with bogus format parameters.

  Let the readers report a short read instead of returning a value
  that
  cannot be distinguished from data, and chain them at each call
  site so
  the first short read stops the remaining reads and rejects the
  file
  through the existing "corrupt or unsupported format" path.
  Well-formed
  files are unaffected.

2026-07-19 11:56  aleidinger

  Several functions ignore some of their parameters: the
  compatibility
  decode entry points always fail, the analysis-hook setters are
  not yet
  implemented, and the MP3 reader and its file opener reach their
  input
  through global state or use their arguments only when the MPEG
  decoder
  is built in.

  Add a portable attribute macro for a deliberately-unused
  parameter and
  apply it at these sites. Because the attribute states that a
  parameter
  may go unused rather than that it does, it also covers the
  arguments
  that are live only in one of the two decoder configurations,
  leaving a
  build with extra parameter warnings quiet either way. The normal
  build
  is unaffected.

2026-07-19 11:50  aleidinger

  The energy array passed to the VBR psychoacoustic analysis holds
  four
  elements, but its declaration announced two, and the compiler
  reported
  the call it makes with that array as writing past the end. The
  perceptual-entropy array in the bit-allocation helper was defined
  with
  an unspecified leading bound while its declaration gave one.

  State the bounds the callers actually pass. An array bound is not
  part
  of a parameter's type, so the generated code is unchanged.

  Also drop the declaration of a psychoacoustic entry point that
  has no
  definition and no callers; it carried the same stale bound.

2026-07-19 11:49  aleidinger

  Expanding the input path from its short 8.3 form copied the long
  name
  with a bound derived from the remaining buffer space rather than
  from the
  name, and neither branch guaranteed a terminating NUL. Where the
  path had
  no directory part this left the tail of the previous, longer name
  in
  place, and a name that did not fit overwrote the path with a
  truncated
  one instead of being rejected.

  Measure the name, establish where it goes, and copy it with a
  bounded
  conversion that always terminates, leaving the path untouched
  when the
  result would not fit. The search for the last separator no longer
  subtracts pointers that may be null.

2026-07-19 11:46  aleidinger

  The decode path wrote the WAV header and the decoded samples
  without
  checking whether the writes succeeded, so a failure such as a
  full
  output device was ignored: the whole input was decoded into a
  stream
  that could accept nothing, and the program still exited
  successfully
  leaving a truncated or empty file.

  Let the sample writer report a failed write and stop the decode
  at the
  first one, reporting the error and exiting with a non-zero
  status.
  Successful decodes are unaffected.

2026-07-19 11:41  aleidinger

  The bit-packing that assembles the LAME/Info tag frame header
  formed its
  low-bit field mask by complementing a left-shifted signed -1. A
  left
  shift of a negative value is undefined behaviour in C, and every
  use of
  the macro was flagged by -Wshift-negative-value.

  Form the mask from an unsigned all-ones value instead. The mask
  value is
  unchanged, so the emitted tag - and thus the whole encoded
  bitstream -
  is byte-identical; verified across VBR, CBR and ABR encodes.

2026-07-19 09:16  aleidinger

  MSVC's /W4 deprecates the standard ISO C string and stdio
  functions in
  favour of its own non-portable _s replacements. Define
  _CRT_SECURE_NO_WARNINGS in the MSVC config header, which every
  translation unit includes before any C runtime header, so both
  the nmake
  and the project-file builds are covered from a single place, and
  remove
  the duplicate definition from the project-file build.

2026-07-19 09:16  aleidinger

  Two inner-scope locals reused the name of a variable in an
  enclosing
  scope: the gain-adjustment temporary in the VBR preset code
  shadowed the
  interpolation fraction, and the ID3v2 tag write count shadowed
  the
  per-frame write count. Give each inner variable its own name so
  no
  declaration hides another.

2026-07-19 09:15  aleidinger

  The ReplayGain analysis helper declared its config and gain-state
  pointers unconditionally, but references them only inside the
  DECODE_ON_THE_FLY block. In the default build they are unused.
  Move
  the declarations inside that block so they exist only where used.

2026-07-19 09:15  aleidinger

  The intentional stub and compatibility entry points leave
  parameters
  unused, which MSVC reports at /W4. Disable that warning for the
  MSVC
  build alongside the existing suppressions, rather than annotating
  each
  site: the GCC/Clang build already flags a genuinely unused
  parameter, so
  that build stays the check for real cases.

2026-07-19 09:14  aleidinger

  Several switch statements handle a remainder count by
  deliberately
  falling from one case into the next. Mark each fall-through with
  a
  comment the compiler recognizes, so the intent is explicit and
  the
  fall-through warning stays quiet, replacing the two
  static-analyzer
  markers that the compiler does not accept.

2026-07-19 09:14  aleidinger

  Several float encoder settings were compared against integer
  literals
  through the floating-point comparison macros, which applied the
  floating-point absolute value to an integer operand. Give the
  constants
  floating-point type so the comparison stays in floating point;
  the
  compared values are unchanged.

2026-07-19 09:13  aleidinger

  A loop counter in the LAME tag writer and a sample-rate local in
  the
  analysis hook are dead, and the float-conversion constants in the
  VBR
  quantizer are referenced only by the IEEE-754 fast path. Remove
  the dead
  locals and the unused rounding constant, and compile the
  conversion
  constants only when that fast path is built.
  ---
  lame/libmp3lame/VbrTag.c | 1 -
  lame/libmp3lame/mpglib_interface.c | 1 -
  lame/libmp3lame/vbrquantize.c | 5 ++---
  3 files changed, 2 insertions(+), 5 deletions(-)

  diff --git a/lame/libmp3lame/VbrTag.c b/lame/libmp3lame/VbrTag.c
  index 2ea6dda..baedcc2 100644
  --- a/lame/libmp3lame/VbrTag.c
  +++ b/lame/libmp3lame/VbrTag.c
  @@ -593,7 +593,6 @@ PutLameVBR(lame_global_flags const *gfp,
  size_t nMusicLength, uint8_t * pbtStrea
  SessionConfig_t const *const cfg = &gfc->cfg;

  int nBytesWritten = 0;
  - int i;

  int enc_delay = gfc->ov_enc.encoder_delay; /* encoder delay */
  int enc_padding = gfc->ov_enc.encoder_padding; /* encoder padding
  */
  diff --git a/lame/libmp3lame/mpglib_interface.c
  b/lame/libmp3lame/mpglib_interface.c
  index b81a60d..5cb834f 100644
  --- a/lame/libmp3lame/mpglib_interface.c
  +++ b/lame/libmp3lame/mpglib_interface.c
  @@ -513,7 +513,6 @@ void hip_finish_pinfo(hip_t hip)
  #ifndef NOANALYSIS
  #ifdef HAVE_MPG123
  struct mpg123_frameinfo fi;
  - long rate;
  plotting_data *pinfo = hip->pinfo;
  if(!hip || !hip->pinfo)
  return;
  diff --git a/lame/libmp3lame/vbrquantize.c
  b/lame/libmp3lame/vbrquantize.c
  index 773824c..f979517 100644
  --- a/lame/libmp3lame/vbrquantize.c
  +++ b/lame/libmp3lame/vbrquantize.c
  @@ -105,11 +105,10 @@ typedef VOLATILE union {
  # define XRPOW_FTOI(src,dest) ((dest) = (int)(src))
  #endif

  +#if TAKEHIRO_IEEE754_HACK
  static int const MAGIC_INT = MAGIC_INT_def;
  -#if !TAKEHIRO_IEEE754_HACK
  -static DOUBLEX const ROUNDFAC = ROUNDFAC_def;
  -#endif
  static DOUBLEX const MAGIC_FLOAT = MAGIC_FLOAT_def;
  +#endif

  inline static float
  --
  2.55.0.windows.3

2026-07-19 09:13  aleidinger

  The VBR tag reader guarded its table-of-contents copy with a test
  that
  the toc member is non-NULL. That member is a fixed array, so its
  address
  can never be NULL and the test is always true. Drop the dead
  guard at
  both the parsing and the debug-dump sites.

2026-07-19 09:12  aleidinger

  When encoding a single channel, the VBR block-type decision still
  consults a two-channel long/short-block array whose second entry
  is
  never filled, so the channel-coupling test reads uninitialized
  stack.
  Depending on that value it could spuriously force short blocks on
  a mono
  frame.

  Initialize both entries to the neutral long-block value. The real
  channels are overwritten by the attack detector, so stereo is
  unaffected and the absent second channel no longer influences the
  coupled decision. Encoder output is unchanged for well-formed
  input.

2026-07-19 09:12  aleidinger

  The generated per-cell build script and the driver both ran from
  the
  matrix master directory, so every cell configured and built there
  rather
  than in its own out-of-tree directory, each overwriting the
  previous
  cell's configuration and object files. The matrix therefore never
  tested
  the configurations in isolation: a cell's pass/fail and its build
  warnings reflected whatever survived the last cell's clobbering.

  Have each generated build script change into its own directory
  before
  configuring, so every cell is a genuine isolated out-of-tree
  build.

2026-07-18 10:29  aleidinger

  Record the unknown-length sentinel recognition (external
  contribution),
  the frame-count estimate overflow guards, and writing the full
  audio
  play-length in the ID3v2 tag.

2026-07-18 10:29  aleidinger

  The TLEN duration, derived from the declared sample count, was
  clamped
  to a 32-bit millisecond count of about 49.7 days - far below what
  the
  field and the tag format allow. Store it at the field's full
  width so
  a longer declared length is written in full where the platform
  can
  represent that many samples; shorter lengths are unchanged.

2026-07-18 10:28  aleidinger

  Cover lame_get_totalframes() for the documented unknown-length
  sentinel, which must report unknown rather than an estimate, and
  for a
  declared length whose frame count would exceed the int the
  estimate is
  returned in, which must not overflow it. Both go through the
  public
  API. The overflow case is only reachable where unsigned long is
  wider
  than int and is skipped elsewhere.

2026-07-18 10:25  aleidinger

  Several places derive a frame count from an unsigned long sample
  or
  frame count and store it in an int: the total-frames estimate for
  the
  encoder and for the libmpg123 decoder, and the decoder progress
  display. Where long is wider than int a declared length large
  enough
  to exceed the int overflows it; the resampling branch of the
  encoder
  estimate already guarded against this, the others did not. Bound
  each
  to its field's range, yielding the unknown estimate past the
  limit as
  the guarded branch does.
  ---
  lame/frontend/get_audio.c | 2 +-
  lame/frontend/timestatus.c | 11 ++++++++---
  lame/libmp3lame/set_get.c | 2 ++
  3 files changed, 11 insertions(+), 4 deletions(-)

  diff --git a/lame/frontend/get_audio.c
  b/lame/frontend/get_audio.c
  index 2f8df10..5ecda2e 100644
  --- a/lame/frontend/get_audio.c
  +++ b/lame/frontend/get_audio.c
  @@ -2034,7 +2034,7 @@ int lame123_decode_initfile(FILE *fd,
  mp3data_struct *mp3data, int *enc_delay, i
  if libmpg123 got that info from Info tag or not. */
  /* I am paranoid about off_t being larger than long or int. */
  len = mpg123_framelength(global.hip->mh);
  - if(len <= (unsigned long)-1)
  + if(len <= ((unsigned int)-1)/2) /* totalframes is int, bound to
  INT_MAX */
  mp3data->totalframes = len;
  else
  return -1;
  diff --git a/lame/frontend/timestatus.c
  b/lame/frontend/timestatus.c
  index e6f1a71..c68d5b3 100644
  --- a/lame/frontend/timestatus.c
  +++ b/lame/frontend/timestatus.c
  @@ -382,16 +382,21 @@ decoder_progress_init(unsigned long n, int
  framesize)
  /* also recognize the documented unknown sentinel; the (0ul-1ul)
  test
  alone matches it only where long is 32-bit */
  if (n != MAX_U_32_NUM && n != (0ul-1ul)) {
  + unsigned long frames_total;
  if (framesize == 576 || framesize == 1152) {
  - dp->frames_total = calcNumBlocks(n, framesize);
  + frames_total = calcNumBlocks(n, framesize);
  dp->samples = 576 + calcEndPadding(n, framesize);
  }
  else if (framesize > 0) {
  - dp->frames_total = n / framesize;
  + frames_total = n / framesize;
  }
  else {
  - dp->frames_total = n;
  + frames_total = n;
  }
  + /* frames_total is an int; a length that would overflow it
  leaves the
  + total unknown, as the sentinel above does */
  + if (frames_total <= ((unsigned int)-1)/2)
  + dp->frames_total = frames_total;
  }
  return dp;
  }
  diff --git a/lame/libmp3lame/set_get.c
  b/lame/libmp3lame/set_get.c
  index 76b99c1..0a748a2 100644
  --- a/lame/libmp3lame/set_get.c
  +++ b/lame/libmp3lame/set_get.c
  @@ -2163,6 +2163,8 @@ lame_get_totalframes(const
  lame_global_flags * gfp)
  pcm_samples_to_encode = ceil(resampled_samples_to_encode);
  }
  else {
  + if (pcm_samples_to_encode / pcm_samples_per_frame >= (unsigned
  long)(INT_MAX-2))
  + return 0; /* overflow, happens eventually, no estimate! */
  frames = pcm_samples_to_encode / pcm_samples_per_frame;
  pcm_samples_to_encode -= frames * pcm_samples_per_frame;
  }
  --
  2.55.0.windows.3

2026-07-18 10:24  aleidinger

  The frontend and libmp3lame test num_samples against (0ul-1ul) to
  detect "length unknown", but the documented default and the
  unknown
  sentinel used elsewhere in the code is 2^32-1 (lame.h: "default =
  2^32-1"; MAX_U_32_NUM in util.h and the frontend). The two values
  coincide only where long is 32 bits, so on LP64 the unknown case
  is
  never recognized: lame_get_totalframes() returns an estimate
  instead
  of 0, and stdin encodes show a bogus ~3.7M-frame total with a
  phantom
  ETA.

  Recognize MAX_U_32_NUM in both places. The (0ul-1ul) comparison
  is
  kept to preserve existing LP64 behavior. Values merely larger
  than the
  sentinel -- legitimate on LP64, e.g. the raw-input file-size
  fallback
  for very large files -- keep their real estimates.

  Tested on Apple Silicon (LP64): the sentinel and the default now
  report unknown; 53113, 0x100000000 and ULONG_MAX behave as
  before;
  encoded output is byte-identical. Where long is 32 bits the new
  test
  collapses to the old one by value equality.

  Patch by Maya R. Odinezenko <maya@elevatorium.org>
2026-07-17 18:13  aleidinger

  Record the interleaved-encode rejection on a mono session, the
  decoder
  rescan loop, the terminal capability-string buffer, the ID3v2
  tag-size
  limit and the mp3rtp error-path close.

2026-07-17 18:13  aleidinger

  mp3rtp opens its output file only after the RTP socket is set up
  and the
  argument vector is rebuilt. Two early failure paths - the socket
  setup
  failing and the argument-vector allocation failing - closed that
  file
  first, on an uninitialized handle. Remove both closes; nothing is
  open
  there yet.

2026-07-17 18:12  aleidinger

  get_termcap_string filled a fixed-size local buffer through
  tgetstr,
  which takes no length for the area it writes, so a terminal whose
  capability string was longer than the buffer overran it. Pass a
  null
  area so the library returns the string from its own storage, and
  copy
  that out under the existing bound.

2026-07-17 18:12  aleidinger

  The ID3v2 tag length is stored in a 28-bit synchsafe field. Album
  art or
  padding supplied by the caller can push the tag past that, at
  which point
  the four length bytes wrap and describe a shorter tag than was
  written,
  leaving the frames after it unparseable. Produce no tag in that
  case
  rather than a corrupt one.

  The unit tests drive the size over the limit through both the
  padding and
  the album-art paths and confirm an ordinary tag is still written.

2026-07-17 18:11  aleidinger

  Decoding has gone through libmpg123 since 3.101, and the older
  bundled
  mpglib and Amiga MPEGA decoder paths are no longer selected by
  any build.
  Remove the dead code they left: the mpglib header scan and frame
  reader
  in the frontend, the Amiga decoder source, the stale build flags
  and
  header comments, and the legacy hand-written Unix makefile that
  still
  enabled them.

  The --mp1input, --mp2input and --mp3input options depend on the
  decoder,
  so offer them only when it is built in; they were previously
  listed under
  the removed bundled-decoder macro and so never shown at all.
  Remove the
  long-deprecated --ogginput option, which only printed a notice.

  The public decode interface stays; it is implemented on top of
  libmpg123
  and keeps working, and libmp3lame's exported symbols are
  unchanged.

2026-07-17 18:10  aleidinger

  The interleaved encoding entry points read the left and right
  channels
  from one buffer with a stride of two. On a session opened with a
  single
  input channel that buffer holds only one channel, and nothing
  bounds the
  strided read, so the second channel is read a channel's worth of
  samples
  past the end of the buffer.

  Refuse the combination with an input-data error rather than read
  outside
  the caller's buffer. A mono session is fed through the
  non-interleaved
  entry points, which is what the interleaving front ends already
  do.

  The unit tests cover each interleaved entry point on a mono
  session, and
  check that an ordinary mono encode and a stereo interleaved
  encode are
  left working.

  Reported on SourceForge (bug #522).
2026-07-17 12:59  aleidinger
2026-07-17 12:58  aleidinger

  The probe asked each candidate library for initscr, which nothing
  in LAME
  calls. The console code drives the terminal through the termcap
  interface,
  tgetent, tgetnum and tgetstr, and selects its header from
  whichever one is
  present. A library can offer initscr and still fail to satisfy
  that header:
  where ncurses is packaged as a static library whose termcap
  header declares
  those entry points as DLL imports, the probe succeeded and the
  frontend
  then failed to link against the library the probe had picked.

  Compiling the same header and calls the console code compiles
  asks the
  question the link step will ask. The candidates are also tried in
  the order
  they are written, keeping the first that satisfies the test
  rather than the
  last to be tested, which is what the unguarded checks amounted
  to.

  Where none of them satisfies it, terminal support stays disabled,
  a case
  the console code already accounts for, instead of breaking the
  build.

  SourceForge bug #436.
2026-07-17 12:57  aleidinger

  Amplified noise shaping degrades CBR and ABR encoding instead of
  improving it, which is why the faster quality settings, the ones
  that
  leave it off, sound better than the slower ones. It applies to
  the
  default quality setting.

  The amplification weighs bands against a distortion measure
  produced by
  the psychoacoustic model. CBR and ABR were moved onto the newer
  model
  without adapting their encoding loops to it, so that measure no
  longer
  means to them what the amplification assumes. VBR was written
  against
  that model and is unaffected, so it keeps the amplification.

  Keeping the amplification out of the two modes it hurts treats
  the
  symptom; reconciling those encoding loops with the psychoacoustic
  model
  is still to be done.

  For these two modes the amplification was the only difference
  between
  quality settings 3 and 4, and between 1 and 2, so each of those
  pairs
  selects the same encoding.

  Reported and analysed by Maik Merten (SF bug #516).
2026-07-17 12:46  aleidinger
2026-07-17 12:46  aleidinger
2026-07-17 12:45  aleidinger

  The outer search loop filled its "best bit count" from the
  incumbent one
  statement before the accepted candidate replaced it, so the value
  trailed the
  search by one accepted candidate, while the adjacent noise
  bookkeeping recorded
  the correct one. The bound derived from it in the no-distortion
  branch was
  biased tight, because scalefactor amplification trends toward
  more bits.

  Take the count from the candidate being accepted. VBR output is
  unchanged; CBR
  and ABR output changes, with no measurable difference in
  perceived quality.

2026-07-17 12:45  aleidinger

  When a granule runs out of bits the reduction step flattens the
  scalefactor
  distribution toward the global gain, but it bounded the result
  only to the
  representable range, not to each band's minimum scalefactor.
  Under bit
  starvation a band could then be handed a scalefactor below the
  minimum the
  allocator requires - the sibling reduction path already guards
  against this.
  Apply the same lower bound here, so every path that feeds the
  allocator keeps
  each band at or above its minimum.

2026-07-17 12:42  aleidinger

  parse.c includes <locale.h> only when both HAVE_ICONV and
  HAVE_LANGINFO_H
  are defined, but the setlocale(LC_CTYPE, "") call was guarded on
  HAVE_LANGINFO_H alone. A configuration with langinfo but without
  iconv then
  compiled the call with neither setlocale() nor LC_CTYPE declared,
  which
  breaks the frontend build (seen on macOS with a C23 default). The
  call only
  prepares nl_langinfo() for the iconv conversions, so require
  iconv for it as
  well, matching the include.

2026-07-17 12:42  aleidinger

  The frame analyzer's per-band spectrum buffer holds double
  values, but the
  encoder-side copy filled it from the encoder's FLOAT array with a
  raw byte
  copy, which reinterprets the bit patterns instead of converting
  them. In the
  usual build where FLOAT is float the analyzer's MDCT display
  therefore showed
  garbage. Copy element by element so the values are converted,
  correct for
  either width of FLOAT.

2026-07-17 12:41  aleidinger

  The resampler allocated its FIR input and filter buffers without
  checking
  the result and then dereferenced them while precomputing the
  filter
  coefficients, turning an allocation failure into a crash. Check
  the
  allocations, release any partial allocation, and report the
  failure to
  the caller as out of memory.

2026-07-17 12:40  aleidinger

  The HTML manual references a stylesheet and several images, but
  only the
  pages themselves were installed and packaged - the images and the
  stylesheet
  were left behind, so both the installed copy and the release
  tarball rendered
  the documentation without them.

  List the images and the stylesheet alongside the pages so they
  are installed
  into the same tree and included in the distribution.

2026-07-16 14:35  aleidinger

  The two solution files move from the GUID-keyed format to the XML
  .slnx one,
  which lists projects by path and drops the duplicated
  identifiers. Building
  them needs Visual Studio 17.14, or the 17.13 Build Tools; the
  project files are
  unchanged and still open in older versions. The mp3x analyzer
  stays unselected,
  as it was.

  Based on a patch from Michael Fink (SF patch #103), adapted.
2026-07-16 14:34  aleidinger

  The native-Windows build matrix built the default configuration
  and, when
  pointed at an mpg123, the decoder. libsndfile and the mp3x
  analyzer went
  unbuilt, so a change could break either without the matrix
  noticing. Add a cell
  for each optional library on both the nmake and MSBuild paths,
  generated only
  when the library is present, so the matrix still runs with
  whatever is
  installed. A companion setup-windows-deps.ps1 lays the libraries
  out where both
  the builds and the matrix look for them, from archives fetched by
  hand.

2026-07-16 14:33  aleidinger

  The mp3x frame analyzer needs GTK1, for which gtk1-win is the
  only current
  Windows port. Neither build could compile against it: the Visual
  Studio project
  omitted the folders holding glib's and gdk's generated config
  headers, and the
  nmake build pointed at a layout no download provides. Point both
  at the
  gtk1-win tree and gate it behind a HaveGtk switch, mirroring
  mpg123 and
  libsndfile, so a normal build is unaffected and mp3x stays
  unselected by
  default.

  Two further defects surfaced once mp3x compiled. gtk1-win ships
  headers named
  like LAME's own (version.h, config.h), so the nmake build has to
  search its own
  include directories first. And the mp3x and mp3rtp targets
  depended on the
  phony that only builds the objects, not the target that archives
  the static
  library, so they linked only when another target built it first.

  Based on a patch from Michael Fink (SF patch #103), adapted.
2026-07-16 14:32  aleidinger

  Current libsndfile Windows releases ship sndfile.lib and
  sndfile.dll as a
  plain zip, where the build still named the old libsndfile-1
  files. Linking
  against a current libsndfile therefore failed on both Windows
  build paths,
  and the nmake path had no include directory for it at all. Name
  the current
  files, give the nmake build the missing include path, and point
  the
  instructions at the current download.

  Based on a patch from Michael Fink (SF patch #103), adapted.
2026-07-16 14:31  aleidinger

  A change to the psycho acoustic model or the quantizer is meant
  to alter the
  output, so the bitstream check that guards everything else says
  nothing about
  whether it was an improvement. Judging that by ear does not
  survive review
  either.

  One script lays out reference audio from the EBU SQAM CD, which
  is not
  shipped: its licence covers testing but not clearly
  redistribution, so it is
  fetched by hand and pointed at. The other encodes that audio with
  a baseline
  and a candidate build, scores each against the original with
  PEAQ, and reports
  the difference per track. Per track rather than as a total,
  because a
  regression in one hard case disappears into a corpus average -
  which is what
  the transient tracks in the default selection are there to catch.

  The scorer is not part of any distribution and has to be built;
  where it is
  missing the script says so and where to get it. Its scores are a
  relative
  signal between two builds, not a measure of absolute quality: no
  free PEAQ
  implementation meets the conformance requirements.

2026-07-16 14:30  aleidinger

  The option files drove the bitrate and quality axes hard but left
  whole
  families of the encoder untouched.

  Of the stereo modes only mono and plain stereo were exercised;
  joint stereo
  is the default, so it was covered by every line that says
  nothing, but forced
  mid/side and dual channel were not reached at all, and neither
  were the two
  modes that fold a single channel down through the channel
  scalers.

  The old variable bitrate routine had no coverage whatsoever. It
  gets a file
  of its own, mirroring the sweep the default routine already gets,
  as it is a
  separate implementation rather than a setting. --vbr-new needs no
  such file:
  it selects the same routine as the default.

  The remaining gaps - the hearing threshold settings, block
  switching, the
  high pass, and the presets - are single settings rather than an
  axis to
  sweep, so they get one line each alongside the other one-off
  options.

2026-07-16 14:29  aleidinger

  The script has not run for years: it is written for Python 2,
  whose print
  statement and commands module Python 3 removed outright, and no
  interpreter
  still ships them.

  It builds its command lines as argument lists rather than shell
  strings, so a
  path with a space in it survives, and counts the differing bytes
  itself
  instead of driving cmp and wc through a shell, which the two
  comments asking
  for it did not have the module to do. Decoding for comparison now
  uses the
  encoder under test rather than whichever lame is installed.

2026-07-16 14:27  aleidinger

  Timing an encoder by hand invites two mistakes that quietly
  produce a wrong
  answer. With dynamic frontends the encoder in the build directory
  is a
  libtool wrapper, so a naive run times a shell start-up; its
  executable, used
  directly, binds to an installed libmp3lame where the host has one
  and then
  measures that library rather than the build being tested.

  The script takes a baseline and a candidate build matrix, runs
  both encoders
  over the same input, and reports the difference along with
  whether the
  measurement varied too much to mean anything. It compares the
  bitstreams in
  the same pass, because a speedup that changes the output is a bug
  unless the
  change was meant to.

2026-07-16 14:26  aleidinger
2026-07-16 14:24  aleidinger

  None of the decoder-on cells and neither 32-bit MSBuild cell
  could build.

  The matrix pointed every project in the solution at one
  intermediate
  directory, so they overwrote each other's objects and fought over
  one program
  database. The projects already place those per configuration and
  per project;
  they now take a base directory the matrix can move per cell
  instead.

  The analyzer was still built on 32-bit, where it needs a GTK that
  this
  project does not ship. It is now left out of the build the way it
  already is
  on 64-bit, and stays in the solution.

  mp3rtp linked the decoder-enabled library without the decoder,
  and a single
  -Arch value ended up indexed as a string, which selected a
  platform of "W".
  mp3rtp also picks up the mpg123 path the way the other consumers
  of the
  library do, so it can be quoted like them.

  Cells are only emitted for what is present: the nmake cell needs
  the import
  library, which the MSBuild cell generates for itself.

2026-07-16 14:23  aleidinger

  Building with MPG123=YES never worked: the directory it points at
  ends in a
  backslash, which escapes the closing quote of the include option,
  so the
  compiler swallowed the source file name and stopped. The paths
  now bring
  their own separator, which also lets the directory be quoted
  against spaces.

2026-07-16 14:23  aleidinger

  A NaN or an infinity has no meaning as an audio sample, but the
  floating point
  entry points pass whatever they are given into the psycho
  acoustic model, where
  it spreads across the band energies and turns the surrounding
  frames into noise.
  A debug build then aborts deep inside the model, far away from
  the buffer which
  caused it, and a release build encodes the result without a word.
  Callers
  computing their samples rather than reading them from a file - a
  resampler
  dividing by zero, a decoder passing on a corrupt stream - can
  produce such
  values without noticing.

  Screen the floating point sample types while the data can still
  be attributed
  to the caller's buffer, and refuse the call with an error code of
  its own,
  which leaves the ABI intact. Integer sample types cannot express
  a non-finite
  value and are taken as given, so those entry points are untouched
  and the
  encoded bitstream does not change. Refusal is an ordinary
  documented outcome,
  so it returns rather than asserting.

  The screening inspects the exponent bits instead of calling
  isfinite(): the
  library is built with fast floating point maths, under which the
  compiler may
  assume that no such value occurs and fold the check away. It
  costs about a
  tenth of a percent of the encoding time.

  The unit tests also pin the input ranges the entry points
  document, which a
  suite built only from NaNs could not tell apart from a screen
  which rejected
  everything.

2026-07-16 14:22  aleidinger

  lameerror.h duplicates the error code enumeration of the public
  header, under
  the same name, and is included by nothing.

2026-07-16 14:20  aleidinger

  Each of the three bitrate index lookups in lame_init_params()
  runs on a value
  FindNearestBitrate() has just taken from the bitrate table, and
  then clamps the
  index in case the lookup failed. It cannot fail: both functions
  work on the same
  table row, derive the MPEG version from the sample rate the same
  way, and the
  value is handed straight from one to the other. A sweep over
  every version and
  sample rate, for bitrates from -10000 to 10000 kbps, reaches no
  clamp.

2026-07-14 18:31  aleidinger
2026-07-14 18:29  aleidinger

  The vc_solution solution, project and property files were named
  for a
  specific Visual Studio release, although the build supports a
  range of
  toolsets. Name them for the build itself so the name no longer
  implies one
  version and need not be reissued when the toolset advances;
  update the
  cross-references and the packaging list to match.

2026-07-14 18:21  aleidinger

  The Unix build chose optimization flags from hard-coded,
  per-compiler-version
  and per-CPU lists that had decayed over time: flags dropped from
  current GCC,
  a Clang path that never enabled -ffast-math, and -mtune=native
  leaking into
  generic i586/i686 builds. Probe the compiler at configure time
  and keep only
  the flags it accepts, so GCC and Clang each get a suitable set
  without upkeep
  as they evolve. The same probing drives --enable-expopt, and
  --enable-native
  offers machine-specific tuning as an explicit, non-portable
  opt-in.

  Enable security hardening by default (fortified libc calls,
  stack-protector-strong, stack-clash and control-flow protection,
  full RELRO
  and a non-executable stack); --disable-hardening opts out. Link
  the frontends
  dynamically by default so they can be built as
  position-independent
  executables; --disable-dynamic-frontends links a self-contained
  static
  frontend. Give the Visual Studio / MSVC build the matching
  hardening (Control
  Flow Guard, buffer security checks, CET, DEP, ASLR), drop several
  obsolete
  code-generation switches, and compile the release build's
  consistency
  assertions out.

  Per-component encoding speed on two machines (synthetic input,
  single core,
  medians of 12 runs; not comparable between machines, and
  system-dependent):

  configuration step GCC / i7-10700 Clang / Xeon X5675
  VBR CBR VBR CBR
  new opt + hardening, static +0.1% -0.3% -7.2% -5.9% vs old
  baseline
  dynamic / PIE default +1.7% +0.6% +3.3% +4.6% vs static above
  --enable-expopt=norm +2.1% +3.1% -0.2% -3.5% vs default
  --enable-native -8.5% -8.8% -1.1% -5.0% vs default
  net: default vs old baseline +1.9% +0.2% -4.1% -1.6%

  (Negative is faster.) The default is faster on Clang, which picks
  up
  -ffast-math, and about a percent slower on GCC, the cost of
  position-
  independent frontends. --enable-expopt=norm is not a win for this
  workload;
  --enable-native helps most on recent CPUs.

  The Windows builds have no configure step, so their flags are
  fixed. A 32-bit
  MSVC command-line build (i7-10700, medians of 9 runs) is about
  3.7% faster VBR
  and 2.5% faster CBR overall: dropping the stale switches and the
  release
  assertions saves roughly 4.7% / 3.0%, against which the hardening
  options cost
  about a percent. Fast floating point is not enabled on Windows;
  on a 32-bit
  build it perturbs the psychoacoustic model past the tolerance its
  assertions
  allow.

2026-07-13 19:44  aleidinger

  Validating a change against the configurations it can affect
  meant
  configuring and building each one by hand. Provide generators
  that lay out
  those builds and drive them together.

  - A POSIX generator for the autotools build and a Windows
  generator for
  the nmake and MSBuild builds create one out-of-tree build per
  configuration under a master directory, in a star layout: a
  full-featured base plus one build per interesting build option
  flipped
  away from it.
  - Each master directory gets a driver that builds every
  configuration
  without stopping at the first failure, tees each build log to a
  file and
  reports the failed builds together with their log locations.
  - Compilers are detected on PATH for the POSIX build and through
  the
  standard installer query for Windows, and optional dependencies
  are
  probed so a configuration that cannot be built locally is skipped
  with a
  warning.
  - A how-to under doc/ describes the layout, the per-platform
  prerequisites
  and the workflow, and is part of the internal documentation.

2026-07-13 19:42  aleidinger

  The Visual Studio build left a generated config.h in the source
  root after
  every build, dirtying the checkout. Keep it with the build output
  instead,
  so building never modifies the source tree.

2026-07-13 19:40  aleidinger

  The nmake build could only run inside the source tree, where it
  left its
  intermediate files scattered among the sources. Let it build from
  a
  separate directory, as the autotools and Visual Studio builds
  already can,
  so a build can be kept apart from a clean checkout. The
  traditional in-tree
  build is unaffected.

2026-07-12 15:48  aleidinger

  Bring the two Windows build paths (the nmake Makefile.MSVC and
  the Visual
  Studio solution) up to date and into agreement with each other
  and with
  the autotools build.

  - Retarget the Visual Studio projects to the current platform
  toolset and
  rename the solution and its files to the supported Visual Studio
  version,
  refreshing the build instructions to match. Newer toolchains
  build the
  projects without a manual retarget.
  - Move the Windows build onto the external libmpg123 decoder,
  matching the
  autotools build; the bundled mpglib decoder has been retired. The
  nmake
  build documents how to point at a libmpg123 install, and the
  Takehiro
  IEEE-754 rounding shortcut is now off by default on both Windows
  build
  paths, as it already is elsewhere.
  - Use the same floating-point model as the autotools build by
  default: the
  nmake build no longer defaults to single precision, so all three
  builds
  agree unless single precision is requested explicitly.
  - Fix a Visual Studio project setting where the libmpg123
  import-library
  pre-link step ran even when the decoder was disabled, which broke
  the
  build unless the library happened to be present.
  - Ignore the locally provided external libraries so they are
  never
  committed, and give the Visual Studio project files consistent
  line
  endings.

2026-07-12 13:27  aleidinger

  The Takehiro IEEE-754 rounding shortcut is opt-in and off by
  default, but
  the switch never took effect: the guards tested whether the
  configure
  macro was defined rather than its value, and the build always
  defines it,
  so the shortcut was always compiled in. Test the value instead,
  so the
  default build uses the portable rounding path as intended.

  The shortcut only speeds up float-to-int conversion on much older
  CPUs
  that lack a fast native conversion instruction; on current
  hardware
  disabling it is faster, and the default output changes slightly
  (a
  different rounding table). Measured on a Xeon X5675, encoding a
  23.8 min
  corpus (hyperfine, 1 warmup + 10 hot runs, CPU-pinned):

  CBR -b320: 40.23 +/- 0.50 s -> 37.25 +/- 0.59 s (1.08x faster)
  VBR -V2: 30.48 +/- 0.44 s -> 27.76 +/- 0.31 s (1.10x faster)

  SF bug #521
2026-07-12 13:27  aleidinger

  The MP3 decoder's per-frame analysis hooks hip_set_pinfo and
  hip_finish_pinfo belong to the documented decoder API and are
  used by the
  bundled frontends, but they were missing from the shared
  library's export
  list. Linking a frontend against the shared library - as
  --enable-dynamic-frontends does - therefore failed with
  undefined-symbol
  errors. Add both so dynamic-frontend builds link.

  hip_set_pinfo is the symbol named in the report; hip_finish_pinfo
  is a
  second omission of the same kind, reached by the core file reader
  once the
  first is resolved.

  SF bug #515
2026-07-12 08:06  aleidinger

  Several allocation sites in the library init path and the
  frontend
  dereferenced the result without checking it, turning an
  allocation
  failure into a crash rather than a clean error. The trigger is
  out-of-memory, not attacker input - but the crash is avoidable.

  Check these allocations and fail gracefully: the library init
  path
  reports the failure to its caller; the frontend paths print an
  error and
  stop. Sites that already handle failure are left alone, as are
  two whose
  fix is more invasive (the resampler init and an input-buffer
  realloc),
  which are better handled on their own.

2026-07-12 08:05  aleidinger

  The ID3v2 tag writer routed both the UTF-8 and UTF-16
  command-line
  encodings through a single path typed for UTF-16. For
  --id3v2-utf8 that
  mismatches the actual byte-oriented data and reaches tag setters
  current
  toolchains reject, so LAME fails to build with GCC 16 - and
  misencodes
  UTF-8 tags where it does build.

  Give each encoding its own path so the data and the setters it
  feeds
  always agree. The UTF-8 field-value case needs a UTF-8 setter the
  library
  did not expose, so add one beside the existing field-value
  setters.

  Covered by new unit tests for the id3tag API and the frontend tag
  dispatch across all three text encodings.

2026-07-12 08:04  aleidinger

  The Doxygen setup produced a single documentation set that mixed
  the
  public library API with internal implementation detail. Separate
  the two
  so each audience gets what it needs:

  - the public configuration documents the supported API (the
  interface
  declared in lame.h) and nothing else;
  - a new internal configuration additionally covers the static
  internals
  of the library and frontend and the unit-test suite, with its own
  front
  page that points library users back to the public docs.

  Both draw from a shared base configuration and override only
  where they
  differ, so the two cannot drift apart. The unit-test suite gains
  a
  documented home: a "Unit tests" group page plus per-file and
  per-function
  comments on the tests and their link stubs.

  The templates, front pages, theme and logo are added to the
  distribution
  so the documentation can be regenerated from a release tarball,
  not only
  from a checkout.

2026-07-12 08:00  aleidinger

  parse_args() merged the LAMEOPT tokens and the real argv[] into a
  fixed
  str_argv[512]. merge_argv() correctly skipped writes past slot
  512, but it
  returned the raw, unclamped argc + str_argc - 1 - so with more
  than ~511
  total tokens the caller looped past the initialised entries and
  dereferenced
  uninitialised str_argv[] slots as argument pointers (a stack
  over-read from
  an ordinary but long command line), and every argument past the
  512th was
  silently dropped.

  Allocate str_argv to actually hold every token (argc + the
  LAMEOPT length as
  an upper bound on its token count + 1) and free it when done;
  argc and the
  environment are both bounded by the OS ARG_MAX, so the size stays
  in range.
  This removes both the over-read and the silent truncation.
  merge_argv() also
  clamps its returned count to N as a defensive invariant, so the
  helper can
  never report more entries than the array it was given holds.

2026-07-12 06:45  aleidinger

  The positional filename arguments (input, output, and each nogap
  input)
  were copied into their char[PATH_MAX+1] buffers with
  strncpy(dst, argv[i], PATH_MAX+1). strncpy only null-terminates
  when the
  source is shorter than the count, so a filename of PATH_MAX+1
  bytes or
  more filled the buffer completely with no terminator; scanPath()
  and
  scanBasename() then scan it as a plain C string ("for (; *s;
  ++s)") and
  walk off the end of the stack array.

  The long-option paths (--nogapout, --out-dir) already guard
  against this
  by checking strnlen(nextArg, PATH_MAX) and force-terminating.
  Factor that
  bounded copy into a small helper, set_path_arg(), and route all
  three
  positional-filename copies through it: an over-long name is
  rejected with
  an error instead of leaving a non-terminated buffer.

2026-07-11 16:11  aleidinger

  Guards the fix that rejects AIFF/AIFC files whose FORM chunk size
  is less
  than 4. Such a size underflowed the chunk-size accounting and
  drove the
  header parser through ~1e9 near-empty iterations before
  returning, a hang
  triggerable by a ~16-byte file.

  parse_aiff_header() is static, so the test compiles
  frontend/get_audio.c
  in directly. Because a malformed and a valid-but-empty file both
  end at the
  same -1 return, the test wraps fread(): once armed it caps the
  read budget
  and longjmps out, so a build missing the guard fails fast instead
  of
  hanging the suite. A well-formed minimal AIFF is checked too, to
  show the
  guard rejects only the malformed case.

2026-07-11 13:27  aleidinger

  Introduce a dedicated test/unit/ tree, built with CMocka and run
  via
  "make check", so that fixes from here on can ship with a
  regression test
  instead of being verified once by hand and left unguarded.

  The harness is disabled by default: a plain "configure && make"
  is wholly
  unaffected, and the test binaries build only under "make check".
  When
  --enable-unit-tests is requested explicitly, configure requires
  CMocka
  through pkg-config and fails with a clear message if it is
  absent, rather
  than silently configuring a test target that builds nothing.

  The existing hand-maintained material under test/ (lametest.py,
  the .op
  reference files, the ad-hoc smoke program) is now dist-tracked
  for the
  first time. This commit adds only the scaffolding and a minimal
  smoke
  test; the first real per-function test follows separately.

2026-07-11 07:55  aleidinger
2026-07-11 07:44  aleidinger
2026-07-11 07:42  aleidinger

--===============2989726937310521052==--
