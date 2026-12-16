Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5347.1797404081156974145
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=bQJuKAUR;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=DJU0Gtv5;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a27da1b805-ecf231e1-013e-4473-80a0-c8887638b1ed-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404080;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=NNIQdBa6xCjCCPzCrPuegVFtWHlXliS1w0GwcIOzkGk=;
	b=bQJuKAURDGlT/jZ61Pj0QEl9TcQS8ySfnsMKk14Mpd5eYHOmkhcBxsS07MxTr/Uz
	zNzJ8hrvmF53CPsjM5QrG1h1SfcAF/L1X5D+dZNMk1WLOOZTacCGlTld8e7QzntnltD
	UiixpNsfxy1HvPGfj6wTBcGIr+pzKQ873ReWcgS4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404080;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=NNIQdBa6xCjCCPzCrPuegVFtWHlXliS1w0GwcIOzkGk=;
	b=DJU0Gtv5p7NfbHG06mmmyiDqofUUjusSy9EgcbzJsokbqWgzpywvIg1bA42dDhcb
	/xL1U3lmfdv1IzovvXCSFqWThxR/t+9eVfQtU2lhGksmgII88PeGkhZdy/A8LoqYFZS
	q9a0yVThx2zmmLgJoQfSLqFtACRScnXJ1fHxoXH0=
Content-Type: multipart/mixed; boundary="===============5345441767874572328=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Adam Duskett <adam.duskett@amarulasolutions.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] dnf: upgrading to 5.4.10.0 SUCCEEDED
Message-ID: <010101a27da1b805-ecf231e1-013e-4473-80a0-c8887638b1ed-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:40 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253041

--===============5345441767874572328==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *dnf* to *5.4.10.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-dnf-upgrade-5.4.9.0-5.4.10.0.patch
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
From 88e3855c5bc46e388b09ab0649457b54b7c95c3a Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 16 Dec 2026 05:23:46 +0000
Subject: [PATCH] dnf: upgrade 5.4.9.0 -> 5.4.10.0

#############################
 Changes between DNF and DNF5
#############################

This chapter describes the differences between `DNF5 <https://github.com/rpm-
software-management/dnf5>`_ and `DNF <https://github.com/rpm-software-
management/dnf>`_.

Changes on the CLI
==================

Options
-------

Global options scoping
^^^^^^^^^^^^^^^^^^^^^^
Options that cannot be applied to all commands or may be applicable but have no
effect are removed from general options and implemented only for related
commands.

Examples: ``--best``, ``--no-best`` are only relevant to several transaction
commands.

Option placement
^^^^^^^^^^^^^^^^
In DNF4, all options could typically be placed either before or after the
command name on the command line.
In DNF5, there is a distinction between general options and command-specific
options:

For example, both of the following are valid because ``--disable-repo`` is a
general option::

    dnf5 --disable-repo=updates install netcat
    dnf5 install --disable-repo=updates netcat

However, ``--downloadonly`` is a command-specific option for the ``install``
command, so only the first form works::

    dnf5 install --downloadonly netcat
    dnf5 --downloadonly install netcat  # error: unknown argument

See the :ref:`main man page <command_ref-label>` for the list of general options
and individual command man pages for their specific options.

Options renaming
^^^^^^^^^^^^^^^^
Renaming boolean options to the following formats:

The options with original names are retained for now as compatibility aliases.
Examples: ``--best`` and ``--no-best``.

Strict behavior
^^^^^^^^^^^^^^^

No value separator after short options
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Short options do not have a separator between the option name and the option
value. E.g. ``dnf -x package`` is equivalent to ``dnf --exclude package`` and
``dnf --exclude=package`` long forms. But ``dnf -x=package`` means
``dnf --exclude =package``.

Changes to individual options
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
``-4/-6``

``--disableexcludes`` and ``--disableexcludepkgs``
``--disable, --enable``
``--downloaddir``
``-e, --errorlevel``
``--help-cmd``
``--installroot``
``--noautoremove``
``--obsoletes``
``-R, --randomwait``
``--rpmverbosity``
``--sec-severity``
``-v, --verbose``
``--version``

Newly introduced options
^^^^^^^^^^^^^^^^^^^^^^^^
``--allow-downgrade``

``--dump-main-config``
``--from-repo``
``--installed-from-repo``
``--offline``
``--show-new-leaves``
``--skip-unavailable``
``--use-host-config``

Commands
--------

Optional subcommands
^^^^^^^^^^^^^^^^^^^^
Commands cannot have optional subcommands. Optional subcommands were ambiguous,
making it unclear whether the input was intended as a command argument or a
subcommand. Subcommands are now mandatory if present.

Examples:

Changes to individual commands
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
``alias``

``automatic``
``autoremove``
``builddep``
``config-manager``
``debuginfo-install``
``downgrade``
``download``
``group``
``help``
``history``
``info``
``install``
``list``
``makecache``
``mark``

@IF WITH_MODULEMD@
``module``

``needs-restarting``
``offline-distrosync``
``offline-upgrade``
``remove``
``repoclosure``
``repository-packages``
      Now: ``dnf5 --repo=<REPO_ID> check-upgrade [<package-spec>...]``

      The behavior is not fully replicated in DNF5. Two commands produce a
      similar result:
      ``dnf5 info --installed-from-repo=<REPO_ID> [<package-spec>...]`` lists
      installed packages from ``<REPO_ID>``.
      Then ``dnf5 --repo=<REPO_ID> info --available [<package-spec>...]`` lists
      packages available in ``<REPO_ID>``.

      Note: In DNF4, ``--available`` excluded already installed packages. In
      DNF5, installed packages are included but color-coded to indicate they are
      available for reinstall.

      Now: ``dnf5 --repo=<REPO_ID> info --available [<package-spec>...]``

      Note: In DNF4, ``--available`` excluded already installed packages. In
      DNF5, installed packages are included but color-coded to indicate they are
      available for reinstall.

      Now: ``dnf5 repoquery --info --installed-from-repo=<REPO_ID> --extras
      [<package-spec>...]``

      Note: DNF5 ``info`` does not support combining ``--installed-from-repo``
      with ``--extras``; ``repoquery --info`` is used instead.

      Now: ``dnf5 info --installed-from-repo=<REPO_ID> [<package-spec>...]``
      Now: ``dnf5 --repo=<REPO_ID> info --obsoletes [<package-spec>...]``
      Now: ``dnf5 --repo=<REPO_ID> info --recent [<package-spec>...]``
      Now: ``dnf5 --repo=<REPO_ID> info --upgrades [<package-spec>...]``
      Now: ``dnf5 install --from-repo=<REPO_ID> '*'``
      Now: ``dnf5 install --from-repo=<REPO_ID> <package-spec>...``

      The behavior is not fully replicated in DNF5. Two commands produce a
      similar result:
      ``dnf5 list --installed-from-repo=<REPO_ID> [<package-spec>...]`` lists
      installed packages from ``<REPO_ID>``.
      Then ``

[Changelog truncated as it exceeds 5000 characters;
the full changelog can be found in an attachment to the AUH email]
---
 .../dnf/dnf/0002-cmake-set-CMP0190-to-OLD.patch                 | 2 +-
 .../dnf/dnf/0003-Do-not-hardcode-system_cachedir.patch          | 2 +-
 .../dnf/dnf/0004-add-support-for-gcc-12-and-below.patch         | 2 +-
 .../0005-libdnf-fix-arm-arch-mapping-issues-for-qemuarmv5.patch | 2 +-
 meta/recipes-devtools/dnf/{dnf_5.4.9.0.bb => dnf_5.4.10.0.bb}   | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)
 rename meta/recipes-devtools/dnf/{dnf_5.4.9.0.bb => dnf_5.4.10.0.bb} (99%)

diff --git a/meta/recipes-devtools/dnf/dnf/0002-cmake-set-CMP0190-to-OLD.patch b/meta/recipes-devtools/dnf/dnf/0002-cmake-set-CMP0190-to-OLD.patch
index f7469f4e86..5c8f4187eb 100644
--- a/meta/recipes-devtools/dnf/dnf/0002-cmake-set-CMP0190-to-OLD.patch
+++ b/meta/recipes-devtools/dnf/dnf/0002-cmake-set-CMP0190-to-OLD.patch
@@ -1,4 +1,4 @@
-From 909bab6de0ebab5466525e4987d8289de8364a3e Mon Sep 17 00:00:00 2001
+From 82ff78f4ac1da52ab4eb5a9b5a23738089b54a36 Mon Sep 17 00:00:00 2001
 From: Adam Duskett <adam.duskett@amarulasolutions.com>
 Date: Thu, 15 Oct 2026 11:54:37 +0200
 Subject: [PATCH] cmake: set CMP0190 to OLD
diff --git a/meta/recipes-devtools/dnf/dnf/0003-Do-not-hardcode-system_cachedir.patch b/meta/recipes-devtools/dnf/dnf/0003-Do-not-hardcode-system_cachedir.patch
index cd2d4167ea..71931c4ceb 100644
--- a/meta/recipes-devtools/dnf/dnf/0003-Do-not-hardcode-system_cachedir.patch
+++ b/meta/recipes-devtools/dnf/dnf/0003-Do-not-hardcode-system_cachedir.patch
@@ -1,4 +1,4 @@
-From 8d0f96885f1cc4b6bf5e46ce322a0becadb14a96 Mon Sep 17 00:00:00 2001
+From 27ac8026b0012e55ec2e1556cb2f1119d9c7c422 Mon Sep 17 00:00:00 2001
 From: Adam Duskett <adam.duskett@amarulasolutions.com>
 Date: Thu, 15 Oct 2026 11:55:10 +0200
 Subject: [PATCH] Do not hardcode system_cachedir
diff --git a/meta/recipes-devtools/dnf/dnf/0004-add-support-for-gcc-12-and-below.patch b/meta/recipes-devtools/dnf/dnf/0004-add-support-for-gcc-12-and-below.patch
index 9c306c7c04..98077d0883 100644
--- a/meta/recipes-devtools/dnf/dnf/0004-add-support-for-gcc-12-and-below.patch
+++ b/meta/recipes-devtools/dnf/dnf/0004-add-support-for-gcc-12-and-below.patch
@@ -1,4 +1,4 @@
-From 0e0a2dfdfacf78615ab5c0707295be61c5b22c3c Mon Sep 17 00:00:00 2001
+From 1a6cea86b8311270ae4b972cd38288cf54c812d6 Mon Sep 17 00:00:00 2001
 From: Adam Duskett <adam.duskett@amarulasolutions.com>
 Date: Thu, 15 Oct 2026 11:58:24 +0200
 Subject: [PATCH] add support for gcc 12 and below
diff --git a/meta/recipes-devtools/dnf/dnf/0005-libdnf-fix-arm-arch-mapping-issues-for-qemuarmv5.patch b/meta/recipes-devtools/dnf/dnf/0005-libdnf-fix-arm-arch-mapping-issues-for-qemuarmv5.patch
index b3919d2e8f..5f1be1424e 100644
--- a/meta/recipes-devtools/dnf/dnf/0005-libdnf-fix-arm-arch-mapping-issues-for-qemuarmv5.patch
+++ b/meta/recipes-devtools/dnf/dnf/0005-libdnf-fix-arm-arch-mapping-issues-for-qemuarmv5.patch
@@ -1,4 +1,4 @@
-From ab7365e2903bebad4e7ae45a37a4f7bff7e23dde Mon Sep 17 00:00:00 2001
+From 046e1e0b1d7351a1711dd3595244663598c27563 Mon Sep 17 00:00:00 2001
 From: Adam Duskett <adam.duskett@amarulasolutions.com>
 Date: Thu, 15 Oct 2026 11:58:49 +0200
 Subject: [PATCH] libdnf: fix arm arch mapping issues for qemuarmv5
diff --git a/meta/recipes-devtools/dnf/dnf_5.4.9.0.bb b/meta/recipes-devtools/dnf/dnf_5.4.10.0.bb
similarity index 99%
rename from meta/recipes-devtools/dnf/dnf_5.4.9.0.bb
rename to meta/recipes-devtools/dnf/dnf_5.4.10.0.bb
index 14a502fd11..6f582a7e5b 100644
--- a/meta/recipes-devtools/dnf/dnf_5.4.9.0.bb
+++ b/meta/recipes-devtools/dnf/dnf_5.4.10.0.bb
@@ -37,7 +37,7 @@ SRC_URI = "git://github.com/rpm-software-management/dnf5.git;protocol=https;bran
            file://0004-add-support-for-gcc-12-and-below.patch \
            file://0005-libdnf-fix-arm-arch-mapping-issues-for-qemuarmv5.patch \
            "
-SRCREV = "d196cc836b83eb86b3b344f035df042a9d1100cd"
+SRCREV = "2de5a63f4a6a6f6730d60531033ad59d55f0d7d2"
 
 inherit bash-completion cmake gettext pkgconfig siteinfo systemd
 inherit_defer ${@bb.utils.contains('PACKAGECONFIG', 'python3', 'python3targetconfig', '', d)}
-- 
2.47.1


--===============5345441767874572328==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/dnf/dnf-bash-completion: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-bash-completion: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-dbg: PKGSIZE changed from 216406616 to 216381104 (-0%)
packages/x86-64-v3-poky-linux/dnf/dnf-dbg: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-dbg: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-dev: PKGSIZE changed from 973877 to 973879 (+0%)
packages/x86-64-v3-poky-linux/dnf/dnf-dev: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-dev: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-dnfdaemon-server: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-dnfdaemon-server: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-doc: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-doc: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ar: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ar: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ca: PKGSIZE changed from 132486 to 134157 (+1%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ca: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ca: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-cs: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-cs: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-de: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-de: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-el: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-el: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-eo: PKGSIZE changed from 125855 to 127036 (+1%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-eo: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-eo: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-es: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-es: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-et: PKGSIZE changed from 32298 to 33077 (+2%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-et: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-et: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-eu: PKGSIZE changed from 9167 to 9233 (+1%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-eu: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-eu: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-fi: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-fi: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-fr: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-fr: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-hu: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-hu: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ia: PKGSIZE changed from 2094 to 2240 (+7%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ia: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ia: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-id: PKGSIZE changed from 127146 to 129199 (+2%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-id: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-id: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-it: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-it: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ja: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ja: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ka: PKGSIZE changed from 215231 to 215807 (+0%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ka: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ka: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-kab: PKGSIZE changed from 38966 to 39311 (+1%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-kab: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-kab: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-kk: PKGSIZE changed from 1086 to 1285 (+18%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-kk: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-kk: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-km: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-km: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ko: PKGSIZE changed from 137735 to 138007 (+0%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ko: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ko: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-kw: PKGSIZE changed from 2744 to 2808 (+2%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-kw: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-kw: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-lo: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-lo: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-lt: PKGSIZE changed from 1664 to 1731 (+4%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-lt: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-lt: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-lv: PKGSIZE changed from 132276 to 132499 (+0%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-lv: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-lv: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-nl: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-nl: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-nn: PKGSIZE changed from 62098 to 63780 (+3%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-nn: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-nn: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-pa: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-pa: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-pl: PKGSIZE changed from 138015 to 138342 (+0%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-pl: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-pl: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-pt-br: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-pt-br: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ro: PKGSIZE changed from 140480 to 140812 (+0%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ro: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ro: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ru: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-ru: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-sr: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-sr: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-sv: PKGSIZE changed from 130283 to 130629 (+0%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-sv: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-sv: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-tr: PKGSIZE changed from 55687 to 59517 (+7%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-tr: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-tr: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-uk: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-uk: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-vi: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-vi: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-zh-cn: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-zh-cn: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-zh-hans: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-zh-hans: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-zh-hant: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-zh-hant: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-locale-zh-tw: PKGSIZE changed from 116796 to 116962 (+0%)
packages/x86-64-v3-poky-linux/dnf/dnf-locale-zh-tw: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-locale-zh-tw: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-plugins: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-plugins: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-python3: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-python3: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-src: FILELIST: directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/utils -> /usr/src/debug/dnf/5.4.10.0/libdnf5/utils, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/status -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/status, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/repoquery -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/repoquery, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/rpm -> /usr/src/debug/dnf/5.4.10.0/libdnf5/rpm, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5/common/sack -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5/common/sack, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5-cli/utils -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5-cli/utils, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/common/sack -> /usr/src/debug/dnf/5.4.10.0/libdnf5/common/sack, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5/repo -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5/rep
 o, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5/base -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5/base, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5-cli/progressbar/widgets -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5-cli/progressbar/widgets, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/comps/group -> /usr/src/debug/dnf/5.4.10.0/libdnf5/comps/group, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5/utils -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5/utils, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5-cli/progressbar/widgets -> /usr/src/debug/dnf/5.4.10.0/libdnf5-cli/progressbar/widgets, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5-cli/output/adapters -> /usr/src/debug/dnf/5.4.10.0/libdnf5-cli/output/adapters, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/common -> /usr/src/debug/dnf/5.4.10.0/libdnf5/common, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/plugin -> /usr/src/debug/dnf/5.4.10.0/libdnf5/
 plugin, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/system -> /usr/src/debug/dnf/5.4.10.0/libdnf5/system, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5/module -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5/module, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/provides -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/provides, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/module -> /usr/src/debug/dnf/5.4.10.0/libdnf5/module, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5/common -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5/common, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5/plugin -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5/plugin, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/utils/sqlite3 -> /usr/src/debug/dnf/5.4.10.0/libdnf5/utils/sqlite3, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/reinstall -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/reinstall, directory renamed /usr/src/debug/dnf/
 5.4.9.0/include/libdnf5/logger -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5/logger, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/debuginfo-install -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/debuginfo-install, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/utils/fs -> /usr/src/debug/dnf/5.4.10.0/libdnf5/utils/fs, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/download -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/download, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/logger -> /usr/src/debug/dnf/5.4.10.0/libdnf5/logger, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5-cli -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5-cli, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/do -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/do, directory renamed /usr/src/debug/dnf/5.4.9.0/common/utils -> /usr/src/debug/dnf/5.4.10.0/common/utils, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/makecache -> /usr/src/debug/dnf/5.4.10.
 0/dnf5/commands/makecache, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/list -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/list, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5/rpm -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5/rpm, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/utils/bgettext -> /usr/src/debug/dnf/5.4.10.0/libdnf5/utils/bgettext, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/search -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/search, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/downgrade -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/downgrade, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/repo -> /usr/src/debug/dnf/5.4.10.0/libdnf5/repo, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/system-upgrade -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/system-upgrade, directory renamed /usr/src/d
 ebug/dnf/5.4.9.0/include/libdnf5/conf -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5/conf, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/replay -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/replay, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5/advisory -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5/advisory, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/check-upgrade -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/check-upgrade, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/utils/dnf4convert -> /usr/src/debug/dnf/5.4.10.0/libdnf5/utils/dnf4convert, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/solv -> /usr/src/debug/dnf/5.4.10.0/libdnf5/solv, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/transaction/db -> /usr/src/debug/dnf/5.4.10.0/libdnf5/transaction/db, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5/utils/bgettext -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5/utils/bgettext, directory renamed /usr/src/debug/
 dnf/5.4.9.0/dnf5/commands/clean -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/clean, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5 -> /usr/src/debug/dnf/5.4.10.0/dnf5, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/group -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/group, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/history -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/history, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5-cli/progressbar -> /usr/src/debug/dnf/5.4.10.0/libdnf5-cli/progressbar, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/mark -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/mark, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/repo -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/repo, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5-cli/output -> /usr/src/debug/dnf/5.4.10.0/libdnf5-cli/output, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/advisory -> /usr/src/debug/dnf/5.4.10.0/libdnf5/advisory, directo
 ry renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/swap -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/swap, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5-cli/output/interfaces -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5-cli/output/interfaces, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/remove -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/remove, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/versionlock -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/versionlock, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5/utils/fs -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5/utils/fs, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5-cli/output/adapters -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5-cli/output/adapters, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/module -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/module, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/autoremove -> /usr/src/debug/dnf/5
 .4.10.0/dnf5/commands/autoremove, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/environment -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/environment, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5-cli/output -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5-cli/output, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/transaction -> /usr/src/debug/dnf/5.4.10.0/libdnf5/transaction, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5-cli -> /usr/src/debug/dnf/5.4.10.0/libdnf5-cli, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5/comps/environment -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5/comps/environment, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/advisory -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/advisory, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/check -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/check, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/distro-sync -> /usr/src/debug/dnf/5.4.10.
 0/dnf5/commands/distro-sync, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5/transaction -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5/transaction, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5/comps/group -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5/comps/group, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/base -> /usr/src/debug/dnf/5.4.10.0/libdnf5/base, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/leaves -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/leaves, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/include/dnf5 -> /usr/src/debug/dnf/5.4.10.0/dnf5/include/dnf5, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/upgrade -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/upgrade, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/comps/environment -> /usr/src/debug/dnf/5.4.10.0/libdnf5/comps/environment, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5/conf -> /usr/src/debug/dnf/5.4.10.0/libdnf5/conf, directory rena
 med /usr/src/debug/dnf/5.4.9.0/libdnf5/rpm/solv -> /usr/src/debug/dnf/5.4.10.0/libdnf5/rpm/solv, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5 -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5 -> /usr/src/debug/dnf/5.4.10.0/libdnf5, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/offline -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/offline, directory renamed /usr/src/debug/dnf/5.4.9.0/dnf5/commands/install -> /usr/src/debug/dnf/5.4.10.0/dnf5/commands/install, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5-cli/progressbar -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5-cli/progressbar, directory renamed /usr/src/debug/dnf/5.4.9.0/include/libdnf5/comps -> /usr/src/debug/dnf/5.4.10.0/include/libdnf5/comps, directory renamed /usr/src/debug/dnf/5.4.9.0/libdnf5-cli/utils -> /usr/src/debug/dnf/5.4.10.0/libdnf5-cli/utils, removed "/usr/src/debug/dnf/5.4.9.0/libdnf5/comps/comps_sack.cpp /usr/src/debug/d
 nf/5.4.9.0/libdnf5/comps/comps_sack_impl.hpp", added "/usr/src/debug/dnf/5.4.10.0/libdnf5/comps/comps_sack.cpp /usr/src/debug/dnf/5.4.10.0/libdnf5/comps/comps_sack_impl.hpp /usr/src/debug/dnf/5.4.10.0/libdnf5/comps/comps_id.hpp"
packages/x86-64-v3-poky-linux/dnf/dnf-src: PKGSIZE changed from 4047454 to 4050479 (+0%)
packages/x86-64-v3-poky-linux/dnf/dnf-src: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-src: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-staticdev: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-staticdev: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-systemd: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-systemd: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-test-dep: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-test-dep: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf-test-main: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf-test-main: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf/dnf: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf/dnf: PV changed from "5.4.9.0" to "5.4.10.0"
packages/x86-64-v3-poky-linux/dnf: SRC_URI changed from "git://github.com/rpm-software-management/dnf5.git;protocol=https;branch=main;tag=5.4.9.0 file://0002-cmake-set-CMP0190-to-OLD.patch file://0003-Do-not-hardcode-system_cachedir.patch file://0004-add-support-for-gcc-12-and-below.patch file://0005-libdnf-fix-arm-arch-mapping-issues-for-qemuarmv5.patch" to "git://github.com/rpm-software-management/dnf5.git;protocol=https;branch=main;tag=5.4.10.0 file://0002-cmake-set-CMP0190-to-OLD.patch file://0003-Do-not-hardcode-system_cachedir.patch file://0004-add-support-for-gcc-12-and-below.patch file://0005-libdnf-fix-arm-arch-mapping-issues-for-qemuarmv5.patch"
packages/x86-64-v3-poky-linux/dnf: PKGV changed from 5.4.9.0 [default] to 5.4.10.0 [default]
packages/x86-64-v3-poky-linux/dnf: PV changed from "5.4.9.0" to "5.4.10.0"

--===============5345441767874572328==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-dnf-upgrade-5.4.9.0-5.4.10.0.patch"

RnJvbSA4OGUzODU1YzViYzQ2ZTM4OGIwOWFiMDY0OTQ1N2I1NGI3Yzk1YzNhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMTYgRGVjIDIwMjYgMDU6MjM6NDYgKzAwMDAKU3ViamVjdDogW1BBVENIXSBk
bmY6IHVwZ3JhZGUgNS40LjkuMCAtPiA1LjQuMTAuMAoKIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMKIENoYW5nZXMgYmV0d2VlbiBETkYgYW5kIERORjUKIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMKClRoaXMgY2hhcHRlciBkZXNjcmliZXMgdGhlIGRpZmZlcmVuY2VzIGJldHdlZW4g
YERORjUgPGh0dHBzOi8vZ2l0aHViLmNvbS9ycG0tCnNvZnR3YXJlLW1hbmFnZW1lbnQvZG5mNT5g
XyBhbmQgYERORiA8aHR0cHM6Ly9naXRodWIuY29tL3JwbS1zb2Z0d2FyZS0KbWFuYWdlbWVudC9k
bmY+YF8uCgpDaGFuZ2VzIG9uIHRoZSBDTEkKPT09PT09PT09PT09PT09PT09CgpPcHRpb25zCi0t
LS0tLS0KCkdsb2JhbCBvcHRpb25zIHNjb3BpbmcKXl5eXl5eXl5eXl5eXl5eXl5eXl5eXgpPcHRp
b25zIHRoYXQgY2Fubm90IGJlIGFwcGxpZWQgdG8gYWxsIGNvbW1hbmRzIG9yIG1heSBiZSBhcHBs
aWNhYmxlIGJ1dCBoYXZlIG5vCmVmZmVjdCBhcmUgcmVtb3ZlZCBmcm9tIGdlbmVyYWwgb3B0aW9u
cyBhbmQgaW1wbGVtZW50ZWQgb25seSBmb3IgcmVsYXRlZApjb21tYW5kcy4KCkV4YW1wbGVzOiBg
YC0tYmVzdGBgLCBgYC0tbm8tYmVzdGBgIGFyZSBvbmx5IHJlbGV2YW50IHRvIHNldmVyYWwgdHJh
bnNhY3Rpb24KY29tbWFuZHMuCgpPcHRpb24gcGxhY2VtZW50Cl5eXl5eXl5eXl5eXl5eXl4KSW4g
RE5GNCwgYWxsIG9wdGlvbnMgY291bGQgdHlwaWNhbGx5IGJlIHBsYWNlZCBlaXRoZXIgYmVmb3Jl
IG9yIGFmdGVyIHRoZQpjb21tYW5kIG5hbWUgb24gdGhlIGNvbW1hbmQgbGluZS4KSW4gRE5GNSwg
dGhlcmUgaXMgYSBkaXN0aW5jdGlvbiBiZXR3ZWVuIGdlbmVyYWwgb3B0aW9ucyBhbmQgY29tbWFu
ZC1zcGVjaWZpYwpvcHRpb25zOgoKRm9yIGV4YW1wbGUsIGJvdGggb2YgdGhlIGZvbGxvd2luZyBh
cmUgdmFsaWQgYmVjYXVzZSBgYC0tZGlzYWJsZS1yZXBvYGAgaXMgYQpnZW5lcmFsIG9wdGlvbjo6
CgogICAgZG5mNSAtLWRpc2FibGUtcmVwbz11cGRhdGVzIGluc3RhbGwgbmV0Y2F0CiAgICBkbmY1
IGluc3RhbGwgLS1kaXNhYmxlLXJlcG89dXBkYXRlcyBuZXRjYXQKCkhvd2V2ZXIsIGBgLS1kb3du
bG9hZG9ubHlgYCBpcyBhIGNvbW1hbmQtc3BlY2lmaWMgb3B0aW9uIGZvciB0aGUgYGBpbnN0YWxs
YGAKY29tbWFuZCwgc28gb25seSB0aGUgZmlyc3QgZm9ybSB3b3Jrczo6CgogICAgZG5mNSBpbnN0
YWxsIC0tZG93bmxvYWRvbmx5IG5ldGNhdAogICAgZG5mNSAtLWRvd25sb2Fkb25seSBpbnN0YWxs
IG5ldGNhdCAgIyBlcnJvcjogdW5rbm93biBhcmd1bWVudAoKU2VlIHRoZSA6cmVmOmBtYWluIG1h
biBwYWdlIDxjb21tYW5kX3JlZi1sYWJlbD5gIGZvciB0aGUgbGlzdCBvZiBnZW5lcmFsIG9wdGlv
bnMKYW5kIGluZGl2aWR1YWwgY29tbWFuZCBtYW4gcGFnZXMgZm9yIHRoZWlyIHNwZWNpZmljIG9w
dGlvbnMuCgpPcHRpb25zIHJlbmFtaW5nCl5eXl5eXl5eXl5eXl5eXl4KUmVuYW1pbmcgYm9vbGVh
biBvcHRpb25zIHRvIHRoZSBmb2xsb3dpbmcgZm9ybWF0czoKClRoZSBvcHRpb25zIHdpdGggb3Jp
Z2luYWwgbmFtZXMgYXJlIHJldGFpbmVkIGZvciBub3cgYXMgY29tcGF0aWJpbGl0eSBhbGlhc2Vz
LgpFeGFtcGxlczogYGAtLWJlc3RgYCBhbmQgYGAtLW5vLWJlc3RgYC4KClN0cmljdCBiZWhhdmlv
cgpeXl5eXl5eXl5eXl5eXl4KCk5vIHZhbHVlIHNlcGFyYXRvciBhZnRlciBzaG9ydCBvcHRpb25z
Cl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eClNob3J0IG9wdGlvbnMgZG8g
bm90IGhhdmUgYSBzZXBhcmF0b3IgYmV0d2VlbiB0aGUgb3B0aW9uIG5hbWUgYW5kIHRoZSBvcHRp
b24KdmFsdWUuIEUuZy4gYGBkbmYgLXggcGFja2FnZWBgIGlzIGVxdWl2YWxlbnQgdG8gYGBkbmYg
LS1leGNsdWRlIHBhY2thZ2VgYCBhbmQKYGBkbmYgLS1leGNsdWRlPXBhY2thZ2VgYCBsb25nIGZv
cm1zLiBCdXQgYGBkbmYgLXg9cGFja2FnZWBgIG1lYW5zCmBgZG5mIC0tZXhjbHVkZSA9cGFja2Fn
ZWBgLgoKQ2hhbmdlcyB0byBpbmRpdmlkdWFsIG9wdGlvbnMKXl5eXl5eXl5eXl5eXl5eXl5eXl5e
Xl5eXl5eXl4KYGAtNC8tNmBgCgpgYC0tZGlzYWJsZWV4Y2x1ZGVzYGAgYW5kIGBgLS1kaXNhYmxl
ZXhjbHVkZXBrZ3NgYApgYC0tZGlzYWJsZSwgLS1lbmFibGVgYApgYC0tZG93bmxvYWRkaXJgYApg
YC1lLCAtLWVycm9ybGV2ZWxgYApgYC0taGVscC1jbWRgYApgYC0taW5zdGFsbHJvb3RgYApgYC0t
bm9hdXRvcmVtb3ZlYGAKYGAtLW9ic29sZXRlc2BgCmBgLVIsIC0tcmFuZG9td2FpdGBgCmBgLS1y
cG12ZXJib3NpdHlgYApgYC0tc2VjLXNldmVyaXR5YGAKYGAtdiwgLS12ZXJib3NlYGAKYGAtLXZl
cnNpb25gYAoKTmV3bHkgaW50cm9kdWNlZCBvcHRpb25zCl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5e
XgpgYC0tYWxsb3ctZG93bmdyYWRlYGAKCmBgLS1kdW1wLW1haW4tY29uZmlnYGAKYGAtLWZyb20t
cmVwb2BgCmBgLS1pbnN0YWxsZWQtZnJvbS1yZXBvYGAKYGAtLW9mZmxpbmVgYApgYC0tc2hvdy1u
ZXctbGVhdmVzYGAKYGAtLXNraXAtdW5hdmFpbGFibGVgYApgYC0tdXNlLWhvc3QtY29uZmlnYGAK
CkNvbW1hbmRzCi0tLS0tLS0tCgpPcHRpb25hbCBzdWJjb21tYW5kcwpeXl5eXl5eXl5eXl5eXl5e
Xl5eXgpDb21tYW5kcyBjYW5ub3QgaGF2ZSBvcHRpb25hbCBzdWJjb21tYW5kcy4gT3B0aW9uYWwg
c3ViY29tbWFuZHMgd2VyZSBhbWJpZ3VvdXMsCm1ha2luZyBpdCB1bmNsZWFyIHdoZXRoZXIgdGhl
IGlucHV0IHdhcyBpbnRlbmRlZCBhcyBhIGNvbW1hbmQgYXJndW1lbnQgb3IgYQpzdWJjb21tYW5k
LiBTdWJjb21tYW5kcyBhcmUgbm93IG1hbmRhdG9yeSBpZiBwcmVzZW50LgoKRXhhbXBsZXM6CgpD
aGFuZ2VzIHRvIGluZGl2aWR1YWwgY29tbWFuZHMKXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5eXl5e
Xl5eCmBgYWxpYXNgYAoKYGBhdXRvbWF0aWNgYApgYGF1dG9yZW1vdmVgYApgYGJ1aWxkZGVwYGAK
YGBjb25maWctbWFuYWdlcmBgCmBgZGVidWdpbmZvLWluc3RhbGxgYApgYGRvd25ncmFkZWBgCmBg
ZG93bmxvYWRgYApgYGdyb3VwYGAKYGBoZWxwYGAKYGBoaXN0b3J5YGAKYGBpbmZvYGAKYGBpbnN0
YWxsYGAKYGBsaXN0YGAKYGBtYWtlY2FjaGVgYApgYG1hcmtgYAoKQElGIFdJVEhfTU9EVUxFTURA
CmBgbW9kdWxlYGAKCmBgbmVlZHMtcmVzdGFydGluZ2BgCmBgb2ZmbGluZS1kaXN0cm9zeW5jYGAK
YGBvZmZsaW5lLXVwZ3JhZGVgYApgYHJlbW92ZWBgCmBgcmVwb2Nsb3N1cmVgYApgYHJlcG9zaXRv
cnktcGFja2FnZXNgYAogICAgICBOb3c6IGBgZG5mNSAtLXJlcG89PFJFUE9fSUQ+IGNoZWNrLXVw
Z3JhZGUgWzxwYWNrYWdlLXNwZWM+Li4uXWBgCgogICAgICBUaGUgYmVoYXZpb3IgaXMgbm90IGZ1
bGx5IHJlcGxpY2F0ZWQgaW4gRE5GNS4gVHdvIGNvbW1hbmRzIHByb2R1Y2UgYQogICAgICBzaW1p
bGFyIHJlc3VsdDoKICAgICAgYGBkbmY1IGluZm8gLS1pbnN0YWxsZWQtZnJvbS1yZXBvPTxSRVBP
X0lEPiBbPHBhY2thZ2Utc3BlYz4uLi5dYGAgbGlzdHMKICAgICAgaW5zdGFsbGVkIHBhY2thZ2Vz
IGZyb20gYGA8UkVQT19JRD5gYC4KICAgICAgVGhlbiBgYGRuZjUgLS1yZXBvPTxSRVBPX0lEPiBp
bmZvIC0tYXZhaWxhYmxlIFs8cGFja2FnZS1zcGVjPi4uLl1gYCBsaXN0cwogICAgICBwYWNrYWdl
cyBhdmFpbGFibGUgaW4gYGA8UkVQT19JRD5gYC4KCiAgICAgIE5vdGU6IEluIERORjQsIGBgLS1h
dmFpbGFibGVgYCBleGNsdWRlZCBhbHJlYWR5IGluc3RhbGxlZCBwYWNrYWdlcy4gSW4KICAgICAg
RE5GNSwgaW5zdGFsbGVkIHBhY2thZ2VzIGFyZSBpbmNsdWRlZCBidXQgY29sb3ItY29kZWQgdG8g
aW5kaWNhdGUgdGhleSBhcmUKICAgICAgYXZhaWxhYmxlIGZvciByZWluc3RhbGwuCgogICAgICBO
b3c6IGBgZG5mNSAtLXJlcG89PFJFUE9fSUQ+IGluZm8gLS1hdmFpbGFibGUgWzxwYWNrYWdlLXNw
ZWM+Li4uXWBgCgogICAgICBOb3RlOiBJbiBETkY0LCBgYC0tYXZhaWxhYmxlYGAgZXhjbHVkZWQg
YWxyZWFkeSBpbnN0YWxsZWQgcGFja2FnZXMuIEluCiAgICAgIERORjUsIGluc3RhbGxlZCBwYWNr
YWdlcyBhcmUgaW5jbHVkZWQgYnV0IGNvbG9yLWNvZGVkIHRvIGluZGljYXRlIHRoZXkgYXJlCiAg
ICAgIGF2YWlsYWJsZSBmb3IgcmVpbnN0YWxsLgoKICAgICAgTm93OiBgYGRuZjUgcmVwb3F1ZXJ5
IC0taW5mbyAtLWluc3RhbGxlZC1mcm9tLXJlcG89PFJFUE9fSUQ+IC0tZXh0cmFzCiAgICAgIFs8
cGFja2FnZS1zcGVjPi4uLl1gYAoKICAgICAgTm90ZTogRE5GNSBgYGluZm9gYCBkb2VzIG5vdCBz
dXBwb3J0IGNvbWJpbmluZyBgYC0taW5zdGFsbGVkLWZyb20tcmVwb2BgCiAgICAgIHdpdGggYGAt
LWV4dHJhc2BgOyBgYHJlcG9xdWVyeSAtLWluZm9gYCBpcyB1c2VkIGluc3RlYWQuCgogICAgICBO
b3c6IGBgZG5mNSBpbmZvIC0taW5zdGFsbGVkLWZyb20tcmVwbz08UkVQT19JRD4gWzxwYWNrYWdl
LXNwZWM+Li4uXWBgCiAgICAgIE5vdzogYGBkbmY1IC0tcmVwbz08UkVQT19JRD4gaW5mbyAtLW9i
c29sZXRlcyBbPHBhY2thZ2Utc3BlYz4uLi5dYGAKICAgICAgTm93OiBgYGRuZjUgLS1yZXBvPTxS
RVBPX0lEPiBpbmZvIC0tcmVjZW50IFs8cGFja2FnZS1zcGVjPi4uLl1gYAogICAgICBOb3c6IGBg
ZG5mNSAtLXJlcG89PFJFUE9fSUQ+IGluZm8gLS11cGdyYWRlcyBbPHBhY2thZ2Utc3BlYz4uLi5d
YGAKICAgICAgTm93OiBgYGRuZjUgaW5zdGFsbCAtLWZyb20tcmVwbz08UkVQT19JRD4gJyonYGAK
ICAgICAgTm93OiBgYGRuZjUgaW5zdGFsbCAtLWZyb20tcmVwbz08UkVQT19JRD4gPHBhY2thZ2Ut
c3BlYz4uLi5gYAoKICAgICAgVGhlIGJlaGF2aW9yIGlzIG5vdCBmdWxseSByZXBsaWNhdGVkIGlu
IERORjUuIFR3byBjb21tYW5kcyBwcm9kdWNlIGEKICAgICAgc2ltaWxhciByZXN1bHQ6CiAgICAg
IGBgZG5mNSBsaXN0IC0taW5zdGFsbGVkLWZyb20tcmVwbz08UkVQT19JRD4gWzxwYWNrYWdlLXNw
ZWM+Li4uXWBgIGxpc3RzCiAgICAgIGluc3RhbGxlZCBwYWNrYWdlcyBmcm9tIGBgPFJFUE9fSUQ+
YGAuCiAgICAgIFRoZW4gYGAKCltDaGFuZ2Vsb2cgdHJ1bmNhdGVkIGFzIGl0IGV4Y2VlZHMgNTAw
MCBjaGFyYWN0ZXJzOwp0aGUgZnVsbCBjaGFuZ2Vsb2cgY2FuIGJlIGZvdW5kIGluIGFuIGF0dGFj
aG1lbnQgdG8gdGhlIEFVSCBlbWFpbF0KLS0tCiAuLi4vZG5mL2RuZi8wMDAyLWNtYWtlLXNldC1D
TVAwMTkwLXRvLU9MRC5wYXRjaCAgICAgICAgICAgICAgICAgfCAyICstCiAuLi4vZG5mL2RuZi8w
MDAzLURvLW5vdC1oYXJkY29kZS1zeXN0ZW1fY2FjaGVkaXIucGF0Y2ggICAgICAgICAgfCAyICst
CiAuLi4vZG5mL2RuZi8wMDA0LWFkZC1zdXBwb3J0LWZvci1nY2MtMTItYW5kLWJlbG93LnBhdGNo
ICAgICAgICAgfCAyICstCiAuLi4vMDAwNS1saWJkbmYtZml4LWFybS1hcmNoLW1hcHBpbmctaXNz
dWVzLWZvci1xZW11YXJtdjUucGF0Y2ggfCAyICstCiBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvZG5m
L3tkbmZfNS40LjkuMC5iYiA9PiBkbmZfNS40LjEwLjAuYmJ9ICAgfCAyICstCiA1IGZpbGVzIGNo
YW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkKIHJlbmFtZSBtZXRhL3JlY2lw
ZXMtZGV2dG9vbHMvZG5mL3tkbmZfNS40LjkuMC5iYiA9PiBkbmZfNS40LjEwLjAuYmJ9ICg5OSUp
CgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2RuZi9kbmYvMDAwMi1jbWFrZS1z
ZXQtQ01QMDE5MC10by1PTEQucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvZG5mL2RuZi8w
MDAyLWNtYWtlLXNldC1DTVAwMTkwLXRvLU9MRC5wYXRjaAppbmRleCBmNzQ2OWY0ZTg2Li41Yzhm
NDE4N2ViIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvZG5mL2RuZi8wMDAyLWNt
YWtlLXNldC1DTVAwMTkwLXRvLU9MRC5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMv
ZG5mL2RuZi8wMDAyLWNtYWtlLXNldC1DTVAwMTkwLXRvLU9MRC5wYXRjaApAQCAtMSw0ICsxLDQg
QEAKLUZyb20gOTA5YmFiNmRlMGViYWI1NDY2NTI1ZTQ5ODdkODI4OWRlODM2NGEzZSBNb24gU2Vw
IDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gODJmZjc4ZjRhYzFkYTUyYWI0ZWI1YTliNWEyMzczODA4
OWI1NGEzNiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IEFkYW0gRHVza2V0dCA8YWRh
bS5kdXNrZXR0QGFtYXJ1bGFzb2x1dGlvbnMuY29tPgogRGF0ZTogVGh1LCAxNSBPY3QgMjAyNiAx
MTo1NDozNyArMDIwMAogU3ViamVjdDogW1BBVENIXSBjbWFrZTogc2V0IENNUDAxOTAgdG8gT0xE
CmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvZG5mL2RuZi8wMDAzLURvLW5vdC1o
YXJkY29kZS1zeXN0ZW1fY2FjaGVkaXIucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvZG5m
L2RuZi8wMDAzLURvLW5vdC1oYXJkY29kZS1zeXN0ZW1fY2FjaGVkaXIucGF0Y2gKaW5kZXggY2Qy
ZDQxNjdlYS4uNzE5MzFjNGNlYiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2Ru
Zi9kbmYvMDAwMy1Eby1ub3QtaGFyZGNvZGUtc3lzdGVtX2NhY2hlZGlyLnBhdGNoCisrKyBiL21l
dGEvcmVjaXBlcy1kZXZ0b29scy9kbmYvZG5mLzAwMDMtRG8tbm90LWhhcmRjb2RlLXN5c3RlbV9j
YWNoZWRpci5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gOGQwZjk2ODg1ZjFjYzRiNmJmNWU0
NmNlMzIyYTBiZWNhZGIxNGE5NiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gMjdhYzgw
MjZiMDAxMmU1NWVjMmUxNTU2Y2IyZjExMTlkOWM3YzQyMiBNb24gU2VwIDE3IDAwOjAwOjAwIDIw
MDEKIEZyb206IEFkYW0gRHVza2V0dCA8YWRhbS5kdXNrZXR0QGFtYXJ1bGFzb2x1dGlvbnMuY29t
PgogRGF0ZTogVGh1LCAxNSBPY3QgMjAyNiAxMTo1NToxMCArMDIwMAogU3ViamVjdDogW1BBVENI
XSBEbyBub3QgaGFyZGNvZGUgc3lzdGVtX2NhY2hlZGlyCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lw
ZXMtZGV2dG9vbHMvZG5mL2RuZi8wMDA0LWFkZC1zdXBwb3J0LWZvci1nY2MtMTItYW5kLWJlbG93
LnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2RuZi9kbmYvMDAwNC1hZGQtc3VwcG9ydC1m
b3ItZ2NjLTEyLWFuZC1iZWxvdy5wYXRjaAppbmRleCA5YzMwNmM3YzA0Li45ODA3N2QwODgzIDEw
MDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvZG5mL2RuZi8wMDA0LWFkZC1zdXBwb3J0
LWZvci1nY2MtMTItYW5kLWJlbG93LnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9k
bmYvZG5mLzAwMDQtYWRkLXN1cHBvcnQtZm9yLWdjYy0xMi1hbmQtYmVsb3cucGF0Y2gKQEAgLTEs
NCArMSw0IEBACi1Gcm9tIDBlMGEyZGZkZmFjZjc4NjE1YWI1YzA3MDcyOTViZTYxYzViMjJjM2Mg
TW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIDFhNmNlYTg2YjgzMTEyNzBhZTRiOTcyY2Qz
ODI4OGNmNTRjODEyZDYgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBBZGFtIER1c2tl
dHQgPGFkYW0uZHVza2V0dEBhbWFydWxhc29sdXRpb25zLmNvbT4KIERhdGU6IFRodSwgMTUgT2N0
IDIwMjYgMTE6NTg6MjQgKzAyMDAKIFN1YmplY3Q6IFtQQVRDSF0gYWRkIHN1cHBvcnQgZm9yIGdj
YyAxMiBhbmQgYmVsb3cKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9kbmYvZG5m
LzAwMDUtbGliZG5mLWZpeC1hcm0tYXJjaC1tYXBwaW5nLWlzc3Vlcy1mb3ItcWVtdWFybXY1LnBh
dGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2RuZi9kbmYvMDAwNS1saWJkbmYtZml4LWFybS1h
cmNoLW1hcHBpbmctaXNzdWVzLWZvci1xZW11YXJtdjUucGF0Y2gKaW5kZXggYjM5MTlkMmU4Zi4u
NWYxYmUxNDI0ZSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2RuZi9kbmYvMDAw
NS1saWJkbmYtZml4LWFybS1hcmNoLW1hcHBpbmctaXNzdWVzLWZvci1xZW11YXJtdjUucGF0Y2gK
KysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2RuZi9kbmYvMDAwNS1saWJkbmYtZml4LWFybS1h
cmNoLW1hcHBpbmctaXNzdWVzLWZvci1xZW11YXJtdjUucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1G
cm9tIGFiNzM2NWUyOTAzYmViYWQ0ZTdhZTQ1YTM3YTRmN2JmZjdlMjNkZGUgTW9uIFNlcCAxNyAw
MDowMDowMCAyMDAxCitGcm9tIDA0NmUxZTBiMWQ3MzUxYTE3MTFkZDM1OTUyNDQ2NjM1OThjMjc1
NjMgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBBZGFtIER1c2tldHQgPGFkYW0uZHVz
a2V0dEBhbWFydWxhc29sdXRpb25zLmNvbT4KIERhdGU6IFRodSwgMTUgT2N0IDIwMjYgMTE6NTg6
NDkgKzAyMDAKIFN1YmplY3Q6IFtQQVRDSF0gbGliZG5mOiBmaXggYXJtIGFyY2ggbWFwcGluZyBp
c3N1ZXMgZm9yIHFlbXVhcm12NQpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2Ru
Zi9kbmZfNS40LjkuMC5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9kbmYvZG5mXzUuNC4xMC4w
LmJiCnNpbWlsYXJpdHkgaW5kZXggOTklCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1kZXZ0b29s
cy9kbmYvZG5mXzUuNC45LjAuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9kbmYv
ZG5mXzUuNC4xMC4wLmJiCmluZGV4IDE0YTUwMmZkMTEuLjZmNTgyYTdlNWIgMTAwNjQ0Ci0tLSBh
L21ldGEvcmVjaXBlcy1kZXZ0b29scy9kbmYvZG5mXzUuNC45LjAuYmIKKysrIGIvbWV0YS9yZWNp
cGVzLWRldnRvb2xzL2RuZi9kbmZfNS40LjEwLjAuYmIKQEAgLTM3LDcgKzM3LDcgQEAgU1JDX1VS
SSA9ICJnaXQ6Ly9naXRodWIuY29tL3JwbS1zb2Z0d2FyZS1tYW5hZ2VtZW50L2RuZjUuZ2l0O3By
b3RvY29sPWh0dHBzO2JyYW4KICAgICAgICAgICAgZmlsZTovLzAwMDQtYWRkLXN1cHBvcnQtZm9y
LWdjYy0xMi1hbmQtYmVsb3cucGF0Y2ggXAogICAgICAgICAgICBmaWxlOi8vMDAwNS1saWJkbmYt
Zml4LWFybS1hcmNoLW1hcHBpbmctaXNzdWVzLWZvci1xZW11YXJtdjUucGF0Y2ggXAogICAgICAg
ICAgICAiCi1TUkNSRVYgPSAiZDE5NmNjODM2YjgzZWI4NmIzYjM0NGYwMzVkZjA0MmE5ZDExMDBj
ZCIKK1NSQ1JFViA9ICIyZGU1YTYzZjRhNmE2ZjY3MzBkNjA1MzEwMzNhZDU5ZDU1ZjBkN2QyIgog
CiBpbmhlcml0IGJhc2gtY29tcGxldGlvbiBjbWFrZSBnZXR0ZXh0IHBrZ2NvbmZpZyBzaXRlaW5m
byBzeXN0ZW1kCiBpbmhlcml0X2RlZmVyICR7QGJiLnV0aWxzLmNvbnRhaW5zKCdQQUNLQUdFQ09O
RklHJywgJ3B5dGhvbjMnLCAncHl0aG9uM3RhcmdldGNvbmZpZycsICcnLCBkKX0KLS0gCjIuNDcu
MQoK

--===============5345441767874572328==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/dnf/dnf-locale-kk: PKGSIZE changed from 1086 to 1285 (+18%)

--===============5345441767874572328==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="dnf-changelog.txt"

#############################
 Changes between DNF and DNF5
#############################

This chapter describes the differences between `DNF5 <https://github.com/rpm-
software-management/dnf5>`_ and `DNF <https://github.com/rpm-software-
management/dnf>`_.

Changes on the CLI
==================

Options
-------

Global options scoping
^^^^^^^^^^^^^^^^^^^^^^
Options that cannot be applied to all commands or may be applicable but have no
effect are removed from general options and implemented only for related
commands.

Examples: ``--best``, ``--no-best`` are only relevant to several transaction
commands.

Option placement
^^^^^^^^^^^^^^^^
In DNF4, all options could typically be placed either before or after the
command name on the command line.
In DNF5, there is a distinction between general options and command-specific
options:

For example, both of the following are valid because ``--disable-repo`` is a
general option::

    dnf5 --disable-repo=updates install netcat
    dnf5 install --disable-repo=updates netcat

However, ``--downloadonly`` is a command-specific option for the ``install``
command, so only the first form works::

    dnf5 install --downloadonly netcat
    dnf5 --downloadonly install netcat  # error: unknown argument

See the :ref:`main man page <command_ref-label>` for the list of general options
and individual command man pages for their specific options.

Options renaming
^^^^^^^^^^^^^^^^
Renaming boolean options to the following formats:

The options with original names are retained for now as compatibility aliases.
Examples: ``--best`` and ``--no-best``.

Strict behavior
^^^^^^^^^^^^^^^

No value separator after short options
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Short options do not have a separator between the option name and the option
value. E.g. ``dnf -x package`` is equivalent to ``dnf --exclude package`` and
``dnf --exclude=package`` long forms. But ``dnf -x=package`` means
``dnf --exclude =package``.

Changes to individual options
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
``-4/-6``

``--disableexcludes`` and ``--disableexcludepkgs``
``--disable, --enable``
``--downloaddir``
``-e, --errorlevel``
``--help-cmd``
``--installroot``
``--noautoremove``
``--obsoletes``
``-R, --randomwait``
``--rpmverbosity``
``--sec-severity``
``-v, --verbose``
``--version``

Newly introduced options
^^^^^^^^^^^^^^^^^^^^^^^^
``--allow-downgrade``

``--dump-main-config``
``--from-repo``
``--installed-from-repo``
``--offline``
``--show-new-leaves``
``--skip-unavailable``
``--use-host-config``

Commands
--------

Optional subcommands
^^^^^^^^^^^^^^^^^^^^
Commands cannot have optional subcommands. Optional subcommands were ambiguous,
making it unclear whether the input was intended as a command argument or a
subcommand. Subcommands are now mandatory if present.

Examples:

Changes to individual commands
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
``alias``

``automatic``
``autoremove``
``builddep``
``config-manager``
``debuginfo-install``
``downgrade``
``download``
``group``
``help``
``history``
``info``
``install``
``list``
``makecache``
``mark``

@IF WITH_MODULEMD@
``module``

``needs-restarting``
``offline-distrosync``
``offline-upgrade``
``remove``
``repoclosure``
``repository-packages``
      Now: ``dnf5 --repo=<REPO_ID> check-upgrade [<package-spec>...]``

      The behavior is not fully replicated in DNF5. Two commands produce a
      similar result:
      ``dnf5 info --installed-from-repo=<REPO_ID> [<package-spec>...]`` lists
      installed packages from ``<REPO_ID>``.
      Then ``dnf5 --repo=<REPO_ID> info --available [<package-spec>...]`` lists
      packages available in ``<REPO_ID>``.

      Note: In DNF4, ``--available`` excluded already installed packages. In
      DNF5, installed packages are included but color-coded to indicate they are
      available for reinstall.

      Now: ``dnf5 --repo=<REPO_ID> info --available [<package-spec>...]``

      Note: In DNF4, ``--available`` excluded already installed packages. In
      DNF5, installed packages are included but color-coded to indicate they are
      available for reinstall.

      Now: ``dnf5 repoquery --info --installed-from-repo=<REPO_ID> --extras
      [<package-spec>...]``

      Note: DNF5 ``info`` does not support combining ``--installed-from-repo``
      with ``--extras``; ``repoquery --info`` is used instead.

      Now: ``dnf5 info --installed-from-repo=<REPO_ID> [<package-spec>...]``
      Now: ``dnf5 --repo=<REPO_ID> info --obsoletes [<package-spec>...]``
      Now: ``dnf5 --repo=<REPO_ID> info --recent [<package-spec>...]``
      Now: ``dnf5 --repo=<REPO_ID> info --upgrades [<package-spec>...]``
      Now: ``dnf5 install --from-repo=<REPO_ID> '*'``
      Now: ``dnf5 install --from-repo=<REPO_ID> <package-spec>...``

      The behavior is not fully replicated in DNF5. Two commands produce a
      similar result:
      ``dnf5 list --installed-from-repo=<REPO_ID> [<package-spec>...]`` lists
      installed packages from ``<REPO_ID>``.
      Then ``dnf5 --repo=<REPO_ID> list --available [<package-spec>...]`` lists
      packages available in ``<REPO_ID>``.

      Note: In DNF4, ``--available`` excluded already installed packages. In
      DNF5, installed packages are included but color-coded to indicate they are
      available for reinstall.

      Now: ``dnf5 --repo=<REPO_ID> list --available [<package-spec>...]``

      Note: In DNF4, ``--available`` excluded already installed packages. In
      DNF5, installed packages are included but color-coded to indicate they are
      available for reinstall.

      Now: ``dnf5 repoquery --installed-from-repo=<REPO_ID> --extras [<package-
      spec>...]``

      Note: DNF5 ``list`` does not support combining ``--installed-from-repo``
      with ``--extras``; ``repoquery`` is used instead.

      Now: ``dnf5 list --installed-from-repo=<REPO_ID> [<package-spec>...]``
      Now: ``dnf5 --repo=<REPO_ID> list --obsoletes [<package-spec>...]``
      Now: ``dnf5 --repo=<REPO_ID> list --recent [<package-spec>...]``
      Now: ``dnf5 --repo=<REPO_ID> list --upgrades [<package-spec>...]``
      Now: ``dnf5 reinstall --from-repo=<REPO_ID> '*'``
      Now: ``dnf5 reinstall --from-repo=<REPO_ID> <package-spec>...``

      There is no direct DNF5 equivalent. Try ``dnf5 reinstall --installed-from-
      repo=<REPO_ID> --from-repo=<REPO_ID> '*'`` first.
      If that fails, fall back to ``dnf5 reinstall --from-repo=<REPO_ID> '*'``.

      There is no direct DNF5 equivalent. Try ``dnf5 reinstall --installed-from-
      repo=<REPO_ID> --from-repo=<REPO_ID> <package-spec>...`` first.
      If that fails, fall back to ``dnf5 reinstall --from-repo=<REPO_ID>
      <package-spec>...``.

      Now: ``dnf5 reinstall --installed-from-repo=<REPO_ID> --from-
      repo=<REPO_ID> '*'``

      Now: ``dnf5 reinstall --installed-from-repo=<REPO_ID> --from-
      repo=<REPO_ID> <package-spec>...``

      Now: ``dnf5 remove --installed-from-repo=<REPO_ID> '*'``
      Now: ``dnf5 remove --installed-from-repo=<REPO_ID> <package-spec>...``

      There is no direct DNF5 equivalent. Two commands can be used to achieve
      the same result:
      ``dnf5 --disable-repo=<REPO_ID> distro-sync --installed-from-
      repo=<REPO_ID>`` synchronizes packages installed from ``<REPO_ID>`` using
      another enabled repository.
      Then ``dnf5 remove --installed-from-repo=<REPO_ID> '*'`` removes the
      packages that were not found in another enabled repository and thus are
      still installed from ``<REPO_ID>``.

      There is no direct DNF5 equivalent. Two commands can be used to achieve
      the same result:
      ``dnf5 --disable-repo=<REPO_ID> distro-sync --installed-from-
      repo=<REPO_ID> <package-spec>...`` synchronizes packages installed from
      ``<REPO_ID>`` using another enabled repository.
      Then ``dnf5 remove --installed-from-repo=<REPO_ID> <package-spec>...``
      removes the packages that were not found in another enabled repository and
      thus are still installed from ``<REPO_ID>``.

      There is no direct DNF5 equivalent. Two commands can be used to achieve
      the same result:
      ``dnf5 --disable-repo=<REPO_ID> reinstall --installed-from-repo=<REPO_ID>
      --skip-unavailable '*'`` reinstalls packages installed from ``<REPO_ID>``
      using another enabled repository.
      Then ``dnf5 remove --installed-from-repo=<REPO_ID> '*'`` removes the
      packages that were not found in another enabled repository and thus are
      still installed from ``<REPO_ID>``.

      There is no direct DNF5 equivalent. Two commands can be used to achieve
      the same result:
      ``dnf5 --disable-repo=<REPO_ID> reinstall --installed-from-repo=<REPO_ID>
      --skip-unavailable <package-spec>...`` reinstalls packages installed from
      ``<REPO_ID>`` using another enabled repository.
      Then ``dnf5 remove --installed-from-repo=<REPO_ID> <package-spec>...``
      removes the packages that were not found in another enabled repository and
      thus are still installed from ``<REPO_ID>``.

      Now: ``dnf5 upgrade --from-repo=<REPO_ID> '*'``
      Now: ``dnf5 upgrade --from-repo=<REPO_ID> <package-spec>...``
``reposync``
``repolist``
``repoquery``
``shell``
``system-upgrade``
``upgrade``
``updateinfo``
``versionlock``

Changes on the API
==================

The differences between DNF4 and DNF5 API are not only in minor tweaks, but
there are major architectural changes, therefore, it is not feasible to cover
all the changes. The :ref:`tutorial_api_changes_ref-label` section describes the
most common use cases and points out the main differences.

Other notable changes on the API
--------------------------------

``PackageSet::operator[]``
``Package::get_epoch()``
DNF: ``Package.size``, libdnf: ``dnf_package_get_size()``

``dnf_sack_set_installonly``, ``dnf_sack_get_installonly``,
``dnf_sack_set_installonly_limit``, ``dnf_sack_get_installonly_limit``

``Query::filter()`` - ``HY_PKG_UPGRADES_BY_PRIORITY``,
``HY_PKG_OBSOLETES_BY_PRIORITY``, ``HY_PKG_LATEST_PER_ARCH_BY_PRIORITY``

``Query::filter()`` - ``HY_PKG_LATEST``
``ConfigMain::proxy_auth_method()`` and ``ConfigRepo::proxy_auth_method()``

Changes to configuration
========================

Deprecation of the ``strict`` option
------------------------------------
``strict`` configuration option is now deprecated due to its dual functionality:

 1. It allows the solver to skip uninstallable packages to resolve dependency
 problems.
 2. It permits DNF to skip unavailable packages (mostly for the ``install``
 command).

To address this, the functionality has been split into two configuration
options:

Additionally, corresponding command-line options ``--skip-broken`` and ``--skip-
unavailable`` have been introduced for commands where applicable.

Deprecation of the ``metadata_timer_sync`` option
-------------------------------------------------
The ``metadata_timer_sync`` configuration option is now obsoleted by the
|DNF_MAKECACHE_TIMER_NAME_INLINE_LITERAL| systemd timer settings.

Deprecation of the ``retries`` option
-------------------------------------
The ``retries`` configuration option is now deprecated. In dnf4, despite being
documented as the number of retries for downloading packages, it was only used
to limit the number of package re-downloads due to deltarpm errors. Deltarpm
support is currently not planned for DNF5.

Deprecation of the ``deltarpm`` and ``deltarpm_percentage`` options
-------------------------------------------------------------------
Support for delta RPMs is not planned for DNF5.

Changes to individual options
-----------------------------
``best``

``cachedir``
``cacheonly``
``disable_excludes``
``keepcache``
``optional_metadata_types``

Newly introduced configuration options
--------------------------------------
``allow_downgrade``

``skip_broken``, ``skip_unavailable``, ``strict``

Dropped configuration options
-----------------------------
``arch`` and ``basearch``

``errorlevel``

Changes to transaction resolving
================================

The solver setup was changed to ensure it tries to install the latest versions
of new dependencies, even if it results in bigger transactions.

--===============5345441767874572328==--
