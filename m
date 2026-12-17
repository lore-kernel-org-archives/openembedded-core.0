Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14634.1797487096362661728
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 21:58:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=mzaHQNPs;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=jT23HN2S;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a282946ee3-caeb4ba1-8f60-4222-958f-b4d9e8456041-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797487095;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=q3jESAe+e6x+TsbNFU2eVV5o8BUJmsxZ8od83RJ0iBs=;
	b=mzaHQNPsMitP6z8No64SSYuyEM1vmbG7lDKQWPVMF5s1zlkMS2GuJGSQ6vaS2NCR
	H/MCH9MNmBmcORxZ+JtDlzsGBMfIaP8m0tEgX4SUB2SDkXBO9+pL0/EvVrcItnXH6qn
	JGbs7nL3oVFQNJ7dVcDaLFZxWIimzgvCVKr7R2sg=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797487095;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=q3jESAe+e6x+TsbNFU2eVV5o8BUJmsxZ8od83RJ0iBs=;
	b=jT23HN2SEByLYy+VsrUX3R6XRbOlrHkxUhINBqRptuZkM+HxqIj575U/+IaBmFct
	ogujcTbfywqwHqFGaS92IOQUvKUMJ8yk66mtp17K4+cKinGc5Pw3eeQNgAsL/NUmBQe
	oa819Yq3Ff/8dpjuiVFppnVvtZ29UGC3dT56Bzb4=
Content-Type: multipart/mixed; boundary="===============5901144996413752953=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: =?utf-8?q?Enrico_J=C3=B6rns_=3Cyocto=40pengutronix=2Ede=3E?=@yoctoproject.org
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] barebox-tools: upgrading to 2026.12.0 SUCCEEDED
Message-ID: <010101a282946ee3-caeb4ba1-8f60-4222-958f-b4d9e8456041-000000@us-west-2.amazonses.com>
Date: Thu, 17 Dec 2026 05:58:15 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.17-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 05:58:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253145

--===============5901144996413752953==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *barebox-tools* to *2026.12.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-barebox-tools-upgrade-2026.11.0-2026.12.0.patch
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
From 04ecc13f633ec81ab75a518df913b9765c9df76b Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Thu, 17 Dec 2026 05:11:27 +0000
Subject: [PATCH] barebox-tools: upgrade 2026.11.0 -> 2026.12.0

Release v2026.12.0
==================

Asynchronous aborts are unmasked on ARM
---------------------------------------

barebox now unmasks asynchronous aborts (SError on ARM64) as soon as its
exception vectors are installed in the PBL and in barebox proper. They used
to stay masked until Linux unmasked them, which then warned about a pending
abort on ARM32 (``Hit pending asynchronous external abort``) and usually
panicked on ARM64.

An asynchronous abort caused by barebox or left pending by an earlier boot
stage now stops barebox with an exception instead, also on boards that
booted with that warning so far. The access that triggers it, e.g. to
unclocked or powered down hardware, needs to be fixed.

Boot related globalvars are reverted after booting
--------------------------------------------------

``global.bootm.*``, ``global.linux.*``, ``global.of.*`` and
``global.boot.watchdog_timeout`` are now snapshotted before each boot
entry and each bootm and restored afterwards, so changes made while
booting no longer leak into subsequent boot attempts.

Boot entries therefore no longer need to put Kernel command line options
into ``global.linux.bootargs.dyn.*``. The boot scripts shipped with the
default environment have dropped the ``.dyn`` infix.

``global.linux.bootargs.dyn.*`` variables are no longer cleared after a
boot entry returns, but restored to their previous values. Values set
in this namespace before calling ``boot`` are thus kept and passed to
all boot entries instead of only the first one. Settings meant for all
boot entries should be put into a different variable, e.g.
``global.linux.bootargs.base``, as ``.dyn`` no longer has a special
meaning.

Clock mux rate selection
------------------------

The default rate selection for mux clocks has been aligned with Linux.
Previously, barebox mux clocks selected the parent whose rate was closest
to the requested rate. Now, the default behavior is to select the highest
parent rate that does not exceed the requested rate (round-down).

Drivers that need the old closest-rate behavior should set the
``CLK_MUX_ROUND_CLOSEST`` flag on the mux clock.

Round-down can also fail where the old code could not: when every parent
runs faster than the requested rate there is no candidate left, and
``clk_round_rate()`` and ``clk_set_rate()`` return ``-EINVAL`` instead of
settling on the closest parent.

clk_ops::round_rate removed
---------------------------

``struct clk_ops`` no longer has a ``round_rate`` callback; clock drivers
now implement ``determine_rate`` instead, as in Linux. A ``round_rate``
implementation translates mechanically::

  -static long foo_round_rate(struct clk_hw *hw, unsigned long rate,
  -                           unsigned long *prate)
  +static int foo_determine_rate(struct clk_hw *hw,
  +                              struct clk_rate_request *req)
   {
  -        return compute(rate, *prate);
  +        req->rate = compute(req->rate, req->best_parent_rate);
  +        return 0;
   }

Where ``round_rate`` wrote back a new parent rate through ``*prate``,
``determine_rate`` assigns ``req->best_parent_rate``; the framework
propagates that to the parent when ``CLK_SET_RATE_PARENT`` is set. A
``determine_rate`` can additionally pick a different parent by setting
``req->best_parent_hw``, which ``round_rate`` had no way to express.

``clk_set_rate()`` on a clock that cannot change its rate at all -- no
``set_rate``, no ``determine_rate`` and no ``CLK_SET_RATE_PARENT`` --
now returns 0 and leaves the rate alone, where it used to return
``-ENOSYS``. This matches Linux' ``clk_core_set_rate_nolock()``, which
bails out with 0 once the rounded rate equals the current one. Use
``clk_round_rate()`` to find out which rate a clock will settle on.

devboot is now an option of the boot command
---------------------------------------------

devboot is implemented in C as the ``-D`` option of the ``boot`` command,
which needs ``CONFIG_BOOT_DEVBOOT``. The ``devboot`` command remains as a
shorthand for ``boot -D``, so ``devboot mmc`` keeps working as before.

The ``devboot`` boot target has been removed. Configurations booting with
devboot by default through it, like::

  nv boot.default=devboot@system0

now fail with ``Nothing bootable found on 'devboot@system0'``. Set the
boot target directly and enable devboot separately instead::

  nv boot.default=system0
  nv boot.devboot=1

Kernel command line fragments set by the devboot script no longer need the
``global.linux.bootargs.devboot.`` namespace: all changes the script makes
to the boot related globalvars are reverted once the ``boot`` command
returns.

EFI applications booted via bootm no longer return to barebox
-------------------------------------------------------------

When barebox runs as EFI payload, :ref:`command_bootm` now shuts down
barebox before starting any EFI application, not only EFI-stubbed Linux
kernels. If the application returns, barebox exits to the firmware instead
of returning to the shel

[Changelog truncated as it exceeds 5000 characters;
the full changelog can be found in an attachment to the AUH email]
---
 meta/recipes-bsp/barebox/barebox-common.inc | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-bsp/barebox/barebox-common.inc b/meta/recipes-bsp/barebox/barebox-common.inc
index f0924e3e8e..6d186c2cb7 100644
--- a/meta/recipes-bsp/barebox/barebox-common.inc
+++ b/meta/recipes-bsp/barebox/barebox-common.inc
@@ -3,6 +3,6 @@ SECTION = "bootloaders"
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=f5125d13e000b9ca1f0d3364286c4192"
 
-PV = "2026.11.0"
+PV = "2026.12.0"
 SRC_URI = "https://barebox.org/download/barebox-${PV}.tar.bz2"
-SRC_URI[sha256sum] = "81e10862fd4178aa10d8704e98f023c47ed7d1597f15e31d04e369599e1bd160"
+SRC_URI[sha256sum] = "b8145ba9409de53ae31448d4e199aa575deb664d28f90185e7589764f90feba6"
-- 
2.47.1


--===============5901144996413752953==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-dbg: PV changed from "2026.11.0" to "2026.12.0"
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-dbg: PKGV changed from 2026.11.0 [default] to 2026.12.0 [default]
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-dev: PV changed from "2026.11.0" to "2026.12.0"
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-dev: PKGV changed from 2026.11.0 [default] to 2026.12.0 [default]
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-doc: PV changed from "2026.11.0" to "2026.12.0"
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-doc: PKGV changed from 2026.11.0 [default] to 2026.12.0 [default]
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-locale: PV changed from "2026.11.0" to "2026.12.0"
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-locale: PKGV changed from 2026.11.0 [default] to 2026.12.0 [default]
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-src: PV changed from "2026.11.0" to "2026.12.0"
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-src: PKGV changed from 2026.11.0 [default] to 2026.12.0 [default]
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-staticdev: PV changed from "2026.11.0" to "2026.12.0"
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools-staticdev: PKGV changed from 2026.11.0 [default] to 2026.12.0 [default]
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools: PV changed from "2026.11.0" to "2026.12.0"
packages/x86-64-v3-poky-linux/barebox-tools/barebox-tools: PKGV changed from 2026.11.0 [default] to 2026.12.0 [default]
packages/x86-64-v3-poky-linux/barebox-tools: PV changed from "2026.11.0" to "2026.12.0"
packages/x86-64-v3-poky-linux/barebox-tools: PKGV changed from 2026.11.0 [default] to 2026.12.0 [default]
packages/x86-64-v3-poky-linux/barebox-tools: SRC_URI changed from "https://barebox.org/download/barebox-2026.11.0.tar.bz2" to "https://barebox.org/download/barebox-2026.12.0.tar.bz2"

--===============5901144996413752953==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="barebox-tools-changelog.txt"

Release v2026.12.0
==================

Asynchronous aborts are unmasked on ARM
---------------------------------------

barebox now unmasks asynchronous aborts (SError on ARM64) as soon as its
exception vectors are installed in the PBL and in barebox proper. They used
to stay masked until Linux unmasked them, which then warned about a pending
abort on ARM32 (``Hit pending asynchronous external abort``) and usually
panicked on ARM64.

An asynchronous abort caused by barebox or left pending by an earlier boot
stage now stops barebox with an exception instead, also on boards that
booted with that warning so far. The access that triggers it, e.g. to
unclocked or powered down hardware, needs to be fixed.

Boot related globalvars are reverted after booting
--------------------------------------------------

``global.bootm.*``, ``global.linux.*``, ``global.of.*`` and
``global.boot.watchdog_timeout`` are now snapshotted before each boot
entry and each bootm and restored afterwards, so changes made while
booting no longer leak into subsequent boot attempts.

Boot entries therefore no longer need to put Kernel command line options
into ``global.linux.bootargs.dyn.*``. The boot scripts shipped with the
default environment have dropped the ``.dyn`` infix.

``global.linux.bootargs.dyn.*`` variables are no longer cleared after a
boot entry returns, but restored to their previous values. Values set
in this namespace before calling ``boot`` are thus kept and passed to
all boot entries instead of only the first one. Settings meant for all
boot entries should be put into a different variable, e.g.
``global.linux.bootargs.base``, as ``.dyn`` no longer has a special
meaning.

Clock mux rate selection
------------------------

The default rate selection for mux clocks has been aligned with Linux.
Previously, barebox mux clocks selected the parent whose rate was closest
to the requested rate. Now, the default behavior is to select the highest
parent rate that does not exceed the requested rate (round-down).

Drivers that need the old closest-rate behavior should set the
``CLK_MUX_ROUND_CLOSEST`` flag on the mux clock.

Round-down can also fail where the old code could not: when every parent
runs faster than the requested rate there is no candidate left, and
``clk_round_rate()`` and ``clk_set_rate()`` return ``-EINVAL`` instead of
settling on the closest parent.

clk_ops::round_rate removed
---------------------------

``struct clk_ops`` no longer has a ``round_rate`` callback; clock drivers
now implement ``determine_rate`` instead, as in Linux. A ``round_rate``
implementation translates mechanically::

  -static long foo_round_rate(struct clk_hw *hw, unsigned long rate,
  -                           unsigned long *prate)
  +static int foo_determine_rate(struct clk_hw *hw,
  +                              struct clk_rate_request *req)
   {
  -        return compute(rate, *prate);
  +        req->rate = compute(req->rate, req->best_parent_rate);
  +        return 0;
   }

Where ``round_rate`` wrote back a new parent rate through ``*prate``,
``determine_rate`` assigns ``req->best_parent_rate``; the framework
propagates that to the parent when ``CLK_SET_RATE_PARENT`` is set. A
``determine_rate`` can additionally pick a different parent by setting
``req->best_parent_hw``, which ``round_rate`` had no way to express.

``clk_set_rate()`` on a clock that cannot change its rate at all -- no
``set_rate``, no ``determine_rate`` and no ``CLK_SET_RATE_PARENT`` --
now returns 0 and leaves the rate alone, where it used to return
``-ENOSYS``. This matches Linux' ``clk_core_set_rate_nolock()``, which
bails out with 0 once the rounded rate equals the current one. Use
``clk_round_rate()`` to find out which rate a clock will settle on.

devboot is now an option of the boot command
---------------------------------------------

devboot is implemented in C as the ``-D`` option of the ``boot`` command,
which needs ``CONFIG_BOOT_DEVBOOT``. The ``devboot`` command remains as a
shorthand for ``boot -D``, so ``devboot mmc`` keeps working as before.

The ``devboot`` boot target has been removed. Configurations booting with
devboot by default through it, like::

  nv boot.default=devboot@system0

now fail with ``Nothing bootable found on 'devboot@system0'``. Set the
boot target directly and enable devboot separately instead::

  nv boot.default=system0
  nv boot.devboot=1

Kernel command line fragments set by the devboot script no longer need the
``global.linux.bootargs.devboot.`` namespace: all changes the script makes
to the boot related globalvars are reverted once the ``boot`` command
returns.

EFI applications booted via bootm no longer return to barebox
-------------------------------------------------------------

When barebox runs as EFI payload, :ref:`command_bootm` now shuts down
barebox before starting any EFI application, not only EFI-stubbed Linux
kernels. If the application returns, barebox exits to the firmware instead
of returning to the shell or trying the next boot entry.

EFI applications that are expected to return, like an EFI shell, should be
executed directly from the shell instead.

EFI-stubbed kernels started from the shell get no Linux bootargs
----------------------------------------------------------------

When barebox runs as EFI payload, an EFI-stubbed Linux kernel executed
directly from the shell, e.g. ``/boot/bzImage``, used to get the
``global.linux.bootargs.*`` variables as its load options and thus as
kernel command line. Now it only gets the arguments following its path on
the command line, usually none, so the kernel starts without ``console=``
and the other options configured in barebox.

Boot the kernel with :ref:`command_bootm` instead, which keeps passing the
Linux bootargs (see :ref:`efi_load_options`).

Legacy bootargs variable ignored with CONFIG_FLEXIBLE_BOOTARGS
--------------------------------------------------------------

With ``CONFIG_FLEXIBLE_BOOTARGS`` enabled, the kernel command line used to
fall back to the legacy ``bootargs`` environment variable whenever the
concatenation of all ``global.linux.bootargs.*`` variables came out empty.
This fallback is gone, only the global variables are used now.

The fallback was already mostly unreachable: once a boot entry had run,
``global.linux.bootargs.dyn.ip`` and ``global.linux.bootargs.dyn.root`` were
registered and the separator between the two empty variables made the
concatenation non-empty.

Set ``global.linux.bootargs.base`` instead of ``bootargs``, or disable
``CONFIG_FLEXIBLE_BOOTARGS`` to keep using the legacy variable.

``global.linux.mtdparts.*`` and ``global.linux.blkdevparts.*`` are now
passed to the kernel even if no ``global.linux.bootargs.*`` variable has a
value. Previously, they were dropped along with taking the fallback.

Absolute symlinks are resolved from the root directory
------------------------------------------------------

The target of an absolute symbolic link is now looked up from barebox' root
directory, like in Linux. It used to be looked up relative to the directory
containing the link, so that a link ``/tmp/b`` to ``/tmp/a`` resolved to
``/tmp/tmp/a``.

Relative links are not affected. This includes the links generated by
Debian and Ubuntu (``/vmlinuz`` and ``/initrd.img`` pointing to
``boot/...``), by OpenEmbedded (``/boot/Image`` pointing to
``Image-<version>``) and the merged-/usr links like ``/lib`` pointing to
``usr/lib``.

The old lookup only found the intended file for absolute links in the top
directory of a mounted root file system. None of the generators above
creates these, so only hand-made links are affected, e.g. ``/Image``
pointing to ``/boot/Image-6.12`` on a root file system mounted at
``/mnt/mmc0.1``. ``bootm /mnt/mmc0.1/Image`` now looks for
``/boot/Image-6.12`` in barebox' root directory and fails. Make the link
relative (``boot/Image-6.12``), or pass the path of the link target
directly.

Orion NAND flash is now called nand0
------------------------------------

The NAND controller driver of the Marvell Orion and Kirkwood SoCs now
registers its flash as ``nand0`` like all other raw NAND drivers, so
``/dev/orion_nand0`` and its partitions, e.g. ``/dev/orion_nand0.barebox``,
become ``/dev/nand0`` and ``/dev/nand0.barebox``. Board code and
environments using the old names need to be adapted.

As the driver failed to probe in releases since v2024.05.0, this mainly
concerns setups updated from older releases.

--===============5901144996413752953==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-barebox-tools-upgrade-2026.11.0-2026.12.0.patch"

RnJvbSAwNGVjYzEzZjYzM2VjODFhYjc1YTUxOGRmOTEzYjk3NjVjOWRmNzZiIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFRodSwgMTcgRGVjIDIwMjYgMDU6MTE6MjcgKzAwMDAKU3ViamVjdDogW1BBVENIXSBi
YXJlYm94LXRvb2xzOiB1cGdyYWRlIDIwMjYuMTEuMCAtPiAyMDI2LjEyLjAKClJlbGVhc2UgdjIw
MjYuMTIuMAo9PT09PT09PT09PT09PT09PT0KCkFzeW5jaHJvbm91cyBhYm9ydHMgYXJlIHVubWFz
a2VkIG9uIEFSTQotLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KCmJhcmVi
b3ggbm93IHVubWFza3MgYXN5bmNocm9ub3VzIGFib3J0cyAoU0Vycm9yIG9uIEFSTTY0KSBhcyBz
b29uIGFzIGl0cwpleGNlcHRpb24gdmVjdG9ycyBhcmUgaW5zdGFsbGVkIGluIHRoZSBQQkwgYW5k
IGluIGJhcmVib3ggcHJvcGVyLiBUaGV5IHVzZWQKdG8gc3RheSBtYXNrZWQgdW50aWwgTGludXgg
dW5tYXNrZWQgdGhlbSwgd2hpY2ggdGhlbiB3YXJuZWQgYWJvdXQgYSBwZW5kaW5nCmFib3J0IG9u
IEFSTTMyIChgYEhpdCBwZW5kaW5nIGFzeW5jaHJvbm91cyBleHRlcm5hbCBhYm9ydGBgKSBhbmQg
dXN1YWxseQpwYW5pY2tlZCBvbiBBUk02NC4KCkFuIGFzeW5jaHJvbm91cyBhYm9ydCBjYXVzZWQg
YnkgYmFyZWJveCBvciBsZWZ0IHBlbmRpbmcgYnkgYW4gZWFybGllciBib290CnN0YWdlIG5vdyBz
dG9wcyBiYXJlYm94IHdpdGggYW4gZXhjZXB0aW9uIGluc3RlYWQsIGFsc28gb24gYm9hcmRzIHRo
YXQKYm9vdGVkIHdpdGggdGhhdCB3YXJuaW5nIHNvIGZhci4gVGhlIGFjY2VzcyB0aGF0IHRyaWdn
ZXJzIGl0LCBlLmcuIHRvCnVuY2xvY2tlZCBvciBwb3dlcmVkIGRvd24gaGFyZHdhcmUsIG5lZWRz
IHRvIGJlIGZpeGVkLgoKQm9vdCByZWxhdGVkIGdsb2JhbHZhcnMgYXJlIHJldmVydGVkIGFmdGVy
IGJvb3RpbmcKLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0KCmBgZ2xvYmFsLmJvb3RtLipgYCwgYGBnbG9iYWwubGludXguKmBgLCBgYGdsb2JhbC5vZi4q
YGAgYW5kCmBgZ2xvYmFsLmJvb3Qud2F0Y2hkb2dfdGltZW91dGBgIGFyZSBub3cgc25hcHNob3R0
ZWQgYmVmb3JlIGVhY2ggYm9vdAplbnRyeSBhbmQgZWFjaCBib290bSBhbmQgcmVzdG9yZWQgYWZ0
ZXJ3YXJkcywgc28gY2hhbmdlcyBtYWRlIHdoaWxlCmJvb3Rpbmcgbm8gbG9uZ2VyIGxlYWsgaW50
byBzdWJzZXF1ZW50IGJvb3QgYXR0ZW1wdHMuCgpCb290IGVudHJpZXMgdGhlcmVmb3JlIG5vIGxv
bmdlciBuZWVkIHRvIHB1dCBLZXJuZWwgY29tbWFuZCBsaW5lIG9wdGlvbnMKaW50byBgYGdsb2Jh
bC5saW51eC5ib290YXJncy5keW4uKmBgLiBUaGUgYm9vdCBzY3JpcHRzIHNoaXBwZWQgd2l0aCB0
aGUKZGVmYXVsdCBlbnZpcm9ubWVudCBoYXZlIGRyb3BwZWQgdGhlIGBgLmR5bmBgIGluZml4LgoK
YGBnbG9iYWwubGludXguYm9vdGFyZ3MuZHluLipgYCB2YXJpYWJsZXMgYXJlIG5vIGxvbmdlciBj
bGVhcmVkIGFmdGVyIGEKYm9vdCBlbnRyeSByZXR1cm5zLCBidXQgcmVzdG9yZWQgdG8gdGhlaXIg
cHJldmlvdXMgdmFsdWVzLiBWYWx1ZXMgc2V0CmluIHRoaXMgbmFtZXNwYWNlIGJlZm9yZSBjYWxs
aW5nIGBgYm9vdGBgIGFyZSB0aHVzIGtlcHQgYW5kIHBhc3NlZCB0bwphbGwgYm9vdCBlbnRyaWVz
IGluc3RlYWQgb2Ygb25seSB0aGUgZmlyc3Qgb25lLiBTZXR0aW5ncyBtZWFudCBmb3IgYWxsCmJv
b3QgZW50cmllcyBzaG91bGQgYmUgcHV0IGludG8gYSBkaWZmZXJlbnQgdmFyaWFibGUsIGUuZy4K
YGBnbG9iYWwubGludXguYm9vdGFyZ3MuYmFzZWBgLCBhcyBgYC5keW5gYCBubyBsb25nZXIgaGFz
IGEgc3BlY2lhbAptZWFuaW5nLgoKQ2xvY2sgbXV4IHJhdGUgc2VsZWN0aW9uCi0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLQoKVGhlIGRlZmF1bHQgcmF0ZSBzZWxlY3Rpb24gZm9yIG11eCBjbG9ja3Mg
aGFzIGJlZW4gYWxpZ25lZCB3aXRoIExpbnV4LgpQcmV2aW91c2x5LCBiYXJlYm94IG11eCBjbG9j
a3Mgc2VsZWN0ZWQgdGhlIHBhcmVudCB3aG9zZSByYXRlIHdhcyBjbG9zZXN0CnRvIHRoZSByZXF1
ZXN0ZWQgcmF0ZS4gTm93LCB0aGUgZGVmYXVsdCBiZWhhdmlvciBpcyB0byBzZWxlY3QgdGhlIGhp
Z2hlc3QKcGFyZW50IHJhdGUgdGhhdCBkb2VzIG5vdCBleGNlZWQgdGhlIHJlcXVlc3RlZCByYXRl
IChyb3VuZC1kb3duKS4KCkRyaXZlcnMgdGhhdCBuZWVkIHRoZSBvbGQgY2xvc2VzdC1yYXRlIGJl
aGF2aW9yIHNob3VsZCBzZXQgdGhlCmBgQ0xLX01VWF9ST1VORF9DTE9TRVNUYGAgZmxhZyBvbiB0
aGUgbXV4IGNsb2NrLgoKUm91bmQtZG93biBjYW4gYWxzbyBmYWlsIHdoZXJlIHRoZSBvbGQgY29k
ZSBjb3VsZCBub3Q6IHdoZW4gZXZlcnkgcGFyZW50CnJ1bnMgZmFzdGVyIHRoYW4gdGhlIHJlcXVl
c3RlZCByYXRlIHRoZXJlIGlzIG5vIGNhbmRpZGF0ZSBsZWZ0LCBhbmQKYGBjbGtfcm91bmRfcmF0
ZSgpYGAgYW5kIGBgY2xrX3NldF9yYXRlKClgYCByZXR1cm4gYGAtRUlOVkFMYGAgaW5zdGVhZCBv
ZgpzZXR0bGluZyBvbiB0aGUgY2xvc2VzdCBwYXJlbnQuCgpjbGtfb3BzOjpyb3VuZF9yYXRlIHJl
bW92ZWQKLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCgpgYHN0cnVjdCBjbGtfb3BzYGAgbm8g
bG9uZ2VyIGhhcyBhIGBgcm91bmRfcmF0ZWBgIGNhbGxiYWNrOyBjbG9jayBkcml2ZXJzCm5vdyBp
bXBsZW1lbnQgYGBkZXRlcm1pbmVfcmF0ZWBgIGluc3RlYWQsIGFzIGluIExpbnV4LiBBIGBgcm91
bmRfcmF0ZWBgCmltcGxlbWVudGF0aW9uIHRyYW5zbGF0ZXMgbWVjaGFuaWNhbGx5OjoKCiAgLXN0
YXRpYyBsb25nIGZvb19yb3VuZF9yYXRlKHN0cnVjdCBjbGtfaHcgKmh3LCB1bnNpZ25lZCBsb25n
IHJhdGUsCiAgLSAgICAgICAgICAgICAgICAgICAgICAgICAgIHVuc2lnbmVkIGxvbmcgKnByYXRl
KQogICtzdGF0aWMgaW50IGZvb19kZXRlcm1pbmVfcmF0ZShzdHJ1Y3QgY2xrX2h3ICpodywKICAr
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc3RydWN0IGNsa19yYXRlX3JlcXVlc3QgKnJl
cSkKICAgewogIC0gICAgICAgIHJldHVybiBjb21wdXRlKHJhdGUsICpwcmF0ZSk7CiAgKyAgICAg
ICAgcmVxLT5yYXRlID0gY29tcHV0ZShyZXEtPnJhdGUsIHJlcS0+YmVzdF9wYXJlbnRfcmF0ZSk7
CiAgKyAgICAgICAgcmV0dXJuIDA7CiAgIH0KCldoZXJlIGBgcm91bmRfcmF0ZWBgIHdyb3RlIGJh
Y2sgYSBuZXcgcGFyZW50IHJhdGUgdGhyb3VnaCBgYCpwcmF0ZWBgLApgYGRldGVybWluZV9yYXRl
YGAgYXNzaWducyBgYHJlcS0+YmVzdF9wYXJlbnRfcmF0ZWBgOyB0aGUgZnJhbWV3b3JrCnByb3Bh
Z2F0ZXMgdGhhdCB0byB0aGUgcGFyZW50IHdoZW4gYGBDTEtfU0VUX1JBVEVfUEFSRU5UYGAgaXMg
c2V0LiBBCmBgZGV0ZXJtaW5lX3JhdGVgYCBjYW4gYWRkaXRpb25hbGx5IHBpY2sgYSBkaWZmZXJl
bnQgcGFyZW50IGJ5IHNldHRpbmcKYGByZXEtPmJlc3RfcGFyZW50X2h3YGAsIHdoaWNoIGBgcm91
bmRfcmF0ZWBgIGhhZCBubyB3YXkgdG8gZXhwcmVzcy4KCmBgY2xrX3NldF9yYXRlKClgYCBvbiBh
IGNsb2NrIHRoYXQgY2Fubm90IGNoYW5nZSBpdHMgcmF0ZSBhdCBhbGwgLS0gbm8KYGBzZXRfcmF0
ZWBgLCBubyBgYGRldGVybWluZV9yYXRlYGAgYW5kIG5vIGBgQ0xLX1NFVF9SQVRFX1BBUkVOVGBg
IC0tCm5vdyByZXR1cm5zIDAgYW5kIGxlYXZlcyB0aGUgcmF0ZSBhbG9uZSwgd2hlcmUgaXQgdXNl
ZCB0byByZXR1cm4KYGAtRU5PU1lTYGAuIFRoaXMgbWF0Y2hlcyBMaW51eCcgYGBjbGtfY29yZV9z
ZXRfcmF0ZV9ub2xvY2soKWBgLCB3aGljaApiYWlscyBvdXQgd2l0aCAwIG9uY2UgdGhlIHJvdW5k
ZWQgcmF0ZSBlcXVhbHMgdGhlIGN1cnJlbnQgb25lLiBVc2UKYGBjbGtfcm91bmRfcmF0ZSgpYGAg
dG8gZmluZCBvdXQgd2hpY2ggcmF0ZSBhIGNsb2NrIHdpbGwgc2V0dGxlIG9uLgoKZGV2Ym9vdCBp
cyBub3cgYW4gb3B0aW9uIG9mIHRoZSBib290IGNvbW1hbmQKLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCgpkZXZib290IGlzIGltcGxlbWVudGVkIGluIEMgYXMg
dGhlIGBgLURgYCBvcHRpb24gb2YgdGhlIGBgYm9vdGBgIGNvbW1hbmQsCndoaWNoIG5lZWRzIGBg
Q09ORklHX0JPT1RfREVWQk9PVGBgLiBUaGUgYGBkZXZib290YGAgY29tbWFuZCByZW1haW5zIGFz
IGEKc2hvcnRoYW5kIGZvciBgYGJvb3QgLURgYCwgc28gYGBkZXZib290IG1tY2BgIGtlZXBzIHdv
cmtpbmcgYXMgYmVmb3JlLgoKVGhlIGBgZGV2Ym9vdGBgIGJvb3QgdGFyZ2V0IGhhcyBiZWVuIHJl
bW92ZWQuIENvbmZpZ3VyYXRpb25zIGJvb3Rpbmcgd2l0aApkZXZib290IGJ5IGRlZmF1bHQgdGhy
b3VnaCBpdCwgbGlrZTo6CgogIG52IGJvb3QuZGVmYXVsdD1kZXZib290QHN5c3RlbTAKCm5vdyBm
YWlsIHdpdGggYGBOb3RoaW5nIGJvb3RhYmxlIGZvdW5kIG9uICdkZXZib290QHN5c3RlbTAnYGAu
IFNldCB0aGUKYm9vdCB0YXJnZXQgZGlyZWN0bHkgYW5kIGVuYWJsZSBkZXZib290IHNlcGFyYXRl
bHkgaW5zdGVhZDo6CgogIG52IGJvb3QuZGVmYXVsdD1zeXN0ZW0wCiAgbnYgYm9vdC5kZXZib290
PTEKCktlcm5lbCBjb21tYW5kIGxpbmUgZnJhZ21lbnRzIHNldCBieSB0aGUgZGV2Ym9vdCBzY3Jp
cHQgbm8gbG9uZ2VyIG5lZWQgdGhlCmBgZ2xvYmFsLmxpbnV4LmJvb3RhcmdzLmRldmJvb3QuYGAg
bmFtZXNwYWNlOiBhbGwgY2hhbmdlcyB0aGUgc2NyaXB0IG1ha2VzCnRvIHRoZSBib290IHJlbGF0
ZWQgZ2xvYmFsdmFycyBhcmUgcmV2ZXJ0ZWQgb25jZSB0aGUgYGBib290YGAgY29tbWFuZApyZXR1
cm5zLgoKRUZJIGFwcGxpY2F0aW9ucyBib290ZWQgdmlhIGJvb3RtIG5vIGxvbmdlciByZXR1cm4g
dG8gYmFyZWJveAotLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tCgpXaGVuIGJhcmVib3ggcnVucyBhcyBFRkkgcGF5bG9hZCwgOnJlZjpg
Y29tbWFuZF9ib290bWAgbm93IHNodXRzIGRvd24KYmFyZWJveCBiZWZvcmUgc3RhcnRpbmcgYW55
IEVGSSBhcHBsaWNhdGlvbiwgbm90IG9ubHkgRUZJLXN0dWJiZWQgTGludXgKa2VybmVscy4gSWYg
dGhlIGFwcGxpY2F0aW9uIHJldHVybnMsIGJhcmVib3ggZXhpdHMgdG8gdGhlIGZpcm13YXJlIGlu
c3RlYWQKb2YgcmV0dXJuaW5nIHRvIHRoZSBzaGVsCgpbQ2hhbmdlbG9nIHRydW5jYXRlZCBhcyBp
dCBleGNlZWRzIDUwMDAgY2hhcmFjdGVyczsKdGhlIGZ1bGwgY2hhbmdlbG9nIGNhbiBiZSBmb3Vu
ZCBpbiBhbiBhdHRhY2htZW50IHRvIHRoZSBBVUggZW1haWxdCi0tLQogbWV0YS9yZWNpcGVzLWJz
cC9iYXJlYm94L2JhcmVib3gtY29tbW9uLmluYyB8IDQgKystLQogMSBmaWxlIGNoYW5nZWQsIDIg
aW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMt
YnNwL2JhcmVib3gvYmFyZWJveC1jb21tb24uaW5jIGIvbWV0YS9yZWNpcGVzLWJzcC9iYXJlYm94
L2JhcmVib3gtY29tbW9uLmluYwppbmRleCBmMDkyNGUzZThlLi42ZDE4NmMyY2I3IDEwMDY0NAot
LS0gYS9tZXRhL3JlY2lwZXMtYnNwL2JhcmVib3gvYmFyZWJveC1jb21tb24uaW5jCisrKyBiL21l
dGEvcmVjaXBlcy1ic3AvYmFyZWJveC9iYXJlYm94LWNvbW1vbi5pbmMKQEAgLTMsNiArMyw2IEBA
IFNFQ1RJT04gPSAiYm9vdGxvYWRlcnMiCiAKIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTovL0NP
UFlJTkc7bWQ1PWY1MTI1ZDEzZTAwMGI5Y2ExZjBkMzM2NDI4NmM0MTkyIgogCi1QViA9ICIyMDI2
LjExLjAiCitQViA9ICIyMDI2LjEyLjAiCiBTUkNfVVJJID0gImh0dHBzOi8vYmFyZWJveC5vcmcv
ZG93bmxvYWQvYmFyZWJveC0ke1BWfS50YXIuYnoyIgotU1JDX1VSSVtzaGEyNTZzdW1dID0gIjgx
ZTEwODYyZmQ0MTc4YWExMGQ4NzA0ZTk4ZjAyM2M0N2VkN2QxNTk3ZjE1ZTMxZDA0ZTM2OTU5OWUx
YmQxNjAiCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiYjgxNDViYTk0MDlkZTUzYWUzMTQ0OGQ0ZTE5
OWFhNTc1ZGViNjY0ZDI4ZjkwMTg1ZTc1ODk3NjRmOTBmZWJhNiIKLS0gCjIuNDcuMQoK

--===============5901144996413752953==--
