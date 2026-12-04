Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3058.1796407240315300647
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=ExwFIv6N;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=XQkiQX1y;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a242372a30-4cd755d9-4723-4f3a-ab48-03aeeb138bf0-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407241;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=kZb8Xwp4dMCu9qbacCXliflpldPo7nz1TAaIk765fkk=;
	b=ExwFIv6NVq2QiW0Hdjl47z2oFKtxYNkPShN4BkuoZFNf8Uu813pxbwjXpzbBGyfm
	v/IcNcY/JyBRkGcluEdc95ylD8mzr2JpnhP4TPeoekXmwfE7kYDykLyoJ4EyH50oPK1
	ANb5//dUFn73E8AlfWk6NvIM8V0iAhPTJw6DubRA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407241;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=kZb8Xwp4dMCu9qbacCXliflpldPo7nz1TAaIk765fkk=;
	b=XQkiQX1yrXWIrFNbYYNi8IFCfWerCc2sj8y/T8Vj7Yi/ewzc0CG7BLccZuthV5eR
	VtUFeBCb1Rdq9AKSK38Cr0So/9rMxZcwW8lnFLQfZ/A6ckO0daX+LnT5NU4aafxBdkc
	rRiSvSQuLQoV73fY+Z81/X+ch1GXu8qsvANiJSj4=
Content-Type: multipart/mixed; boundary="===============8152918288005455801=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Adam Duskett <adam.duskett@amarulasolutions.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] dnf: upgrading to 5.4.9.0 FAILED
Message-ID: <010101a242372a30-4cd755d9-4723-4f3a-ab48-03aeeb138bf0-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:41 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252033

--===============8152918288005455801==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *dnf* to *5.4.9.0* has Failed (devtool error).

Detailed error information:

Running 'devtool upgrade' for recipe dnf failed.
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 2021 entries from dependency cache.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-87c9cfa528b9cc6eac8b9c9ec39fbfea56ccd51a"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:87c9cfa528b9cc6eac8b9c9ec39fbfea56ccd51a"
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
INFO: Extracting current version source...
INFO: Extracting upgraded version source...
INFO: Rebasing devtool onto d196cc836b83eb86b3b344f035df042a9d1100cd
WARNING: Command 'git rebase d196cc836b83eb86b3b344f035df042a9d1100cd' failed:
Auto-merging libdnf5/utils/system.cpp
CONFLICT (content): Merge conflict in libdnf5/utils/system.cpp

You will need to resolve conflicts in order to complete the upgrade.
INFO: Upgraded source extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/sources/dnf
INFO: New recipe is /srv/pokybuild/yocto-worker/auh/build/build/workspace/recipes/dnf/dnf_5.4.9.0.bb
INFO: Changelog extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/dnf.txt
INFO: Changelog metadata written to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/dnf.json



Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============8152918288005455801==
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

--===============8152918288005455801==--
