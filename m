Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4172.1798540832333890196
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 02:40:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=B2fBN+aa;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Pgq+9JVs;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a2c1632acc-9ce884e1-4b03-468f-bef0-862512199338-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798540831;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=nnik8Q6nsmKW7oPx3Vbr2cZ5D7K5/0x87UXhZdFMhuY=;
	b=B2fBN+aaL52GLGDIMZlzzkweQ6cY5GSHy/BO1hw3w9BeDAwN7uclI7SHX/AGXYwi
	5+hq7nD7e8fqIs8qK+1TT+DcEzxLWrHwAojxgDfbovce/B/diTylV8m5Q3HLkiRTVYB
	FVeKJo2k/h3liDGGn6L0VTbSH+M5l7i+KPICQWnE=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798540831;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=nnik8Q6nsmKW7oPx3Vbr2cZ5D7K5/0x87UXhZdFMhuY=;
	b=Pgq+9JVsddKqArz1xK8trZrgrF0HNISTVrzXkOTwIQO0NUZA2CUCRG/08H6GQX0N
	4PZvuCz3GTeVxjCX1kcAR6+Lf67nCnLZFGj1G4HCaFKoHUV37n0WeXbz9Ucr1m1A9d4
	pYXWIYSdt4HtsOZ/P0eAmNoM/pLs6pZ/txgCM7u8=
Content-Type: multipart/mixed; boundary="===============2795602389387481508=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-pdm: upgrading to 2.30.1 SUCCEEDED
Message-ID: <010101a2c1632acc-9ce884e1-4b03-468f-bef0-862512199338-000000@us-west-2.amazonses.com>
Date: Tue, 29 Dec 2026 10:40:31 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.29-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 10:40:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253794

--===============2795602389387481508==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-pdm* to *2.30.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-pdm-upgrade-2.29.8-2.30.1.patch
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
From b9d903d543decb1e6872b4e4bde35c7f391ab8d2 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 29 Dec 2026 10:28:23 +0000
Subject: [PATCH] python3-pdm: upgrade 2.29.8 -> 2.30.1

## Release v2.30.1 (2026-12-29)
### Bug Fixes

- Propagate configured `pypi.ca_certs` to build backend subprocesses via
  `SSL_CERT_FILE` (or `SSL_CERT_DIR` for a directory) when not already set in
  the environment. ([#3317]( ))
- Look up each package on the index only once per resolution, which makes `pdm
  lock` faster when the resolver has to backtrack. ([#3667]( ))
- When running commands in a virtual environment, do not pass through a host
  PYTHONPATH that can expose packages outside the project environment. ([#3742](
  ))
- Allow importing a Poetry project that has no `[tool.poetry.dependencies]`
  table instead of failing with a missing `dependencies` key error.
- Compare incomplete Python versions such as `3.9` as equal to their zero-padded
  form `3.9.0` instead of sorting them after it.
- Consider every Python version a package is needed for when the package is
  required more than once with different `python_version` markers. Previously
  the lock file could miss dependencies, or pin a version that doesn't support
  some of the Python versions.
- Deduplicate and sort the dependency groups shown by `pdm outdated` (in both
  table and `--json` output).
- Fix `Requirement.matches()` so unnamed URL, VCS, and file requirements do not
  match unrelated entries when both keys are `None` or differ by subdirectory,
  preventing `pdm add` from overwriting and `pdm remove` from deleting other
  unnamed dependencies.
- Fix `pdm import` dropping a requirement that follows a line continuation ended
  by a blank line or a comment, and keep every `--extra-index-url`, `--find-
  links` and `--trusted-host` given on one line of a requirements file.
- Fix `pdm list --tree <pattern>` never finishing when packages depend on each
  other and none of them matches the pattern.
- Fix `pdm lock` hanging forever when a dependency marker excludes a range of
  Python versions up to the next major version, such as `python_version < "3.9"
  or python_version >= "4.0"`. Also fix a crash on patch wildcards like
  `!=3.9.7.*` in `requires-python`.
- Fix `pdm outdated` showing an empty table when the package index cannot be
  reached. It now fails with the error.
- Fix `pdm update --unconstrained` and `pdm add` failing with "Group ... already
  exists in another non-normalized form" when a dependency group is named
  differently in `pyproject.toml`, such as `Dev_Tools` for `dev-tools`.
- Fix a `RecursionError` when a package that depends on circular dependencies is
  resolved more than once.
- Fix environment variable expansion in source URL credentials when the username
  contains `@` (e.g. an email address), so a `${VAR}` password placeholder is
  expanded instead of being sent literally.
- Fix the markers and groups of packages with circular dependencies in the lock
  file. Some of these packages were not installed when they were needed, or were
  installed when they were not.
- Honor `PDM_SKIP_HOOKS` on commands without a `--skip` option and let explicit
  `--skip` arguments override it.
- Isolate cached dependency metadata by package source and distribution file so
  that resolving a package from one index cannot change the dependencies
  selected from another.
- Keep a dependency group as an empty list when `pdm remove` removes its last
  package or `pdm add -e` replaces it with an editable, instead of removing the
  group from `pyproject.toml`.
- Look for the candidates of a requirement only once per resolution, which makes
  `pdm lock` faster when many versions of a package conflict with it.
- Prefer the wheel with the highest build number when several wheels of the same
  version fit the environment equally well.
- Preserve long SPDX license expressions in `pdm list --fields licenses` instead
  of treating them as full license text.
- Prevent `pdm publish` from requesting an OIDC token for an upload URL set only
  in the project's `pdm.toml`.
- Prevent project inspection commands and `--dry-run` from creating a virtual
  environment or changing `.pdm-python`.
- Prevent third-party dependency metadata and lock files from expanding
  environment variables in URLs that the project has not declared.
- Support `||` and `|` in the version constraints of dependencies when importing
  a Poetry project, and `|` in its `python` constraint. Versions that cannot be
  written as one specifier are reported with a clear message.

### Removals and Deprecations

- Deprecate the `pre_invoke` plugin signal and stop automatically running
  project scripts named `pre_invoke`.

## Release v2.30.0 (2026-12-22)
### Features & Improvements

- Skip the update check when PDM is running via `uvx`, and suggest `uv tool
  upgrade pdm` when PDM is installed with `uv tool install`. ([#4020]( ))
- Add `pdm lock --check --strict`, which also fails when the lock file was
  generated by a different version of PDM instead of only warning about it.
  ([#4077]( ))

### Bug Fixes

- Show only the error message of each failed package operation instead of the

[Changelog truncated as it exceeds 5000 characters;
the full changelog can be found in an attachment to the AUH email]
---
 .../python/{python3-pdm_2.29.8.bb => python3-pdm_2.30.1.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-pdm_2.29.8.bb => python3-pdm_2.30.1.bb} (80%)

diff --git a/meta/recipes-devtools/python/python3-pdm_2.29.8.bb b/meta/recipes-devtools/python/python3-pdm_2.30.1.bb
similarity index 80%
rename from meta/recipes-devtools/python/python3-pdm_2.29.8.bb
rename to meta/recipes-devtools/python/python3-pdm_2.30.1.bb
index 4e31dc2040..efb2487e2a 100644
--- a/meta/recipes-devtools/python/python3-pdm_2.29.8.bb
+++ b/meta/recipes-devtools/python/python3-pdm_2.30.1.bb
@@ -4,7 +4,7 @@ LICENSE = "MIT"
 SECTION = "devel/python"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=2eb31a2cc1a758c34b499f287dd04ef2"
 
-SRC_URI[sha256sum] = "be2299898a4e3eeca88fcc7eb5dfa6e6bc882e619936cad8205710c23ac45305"
+SRC_URI[sha256sum] = "4dde46ea7d011fc038497e3cdec1d7d0b52aafd150107621a7bd886f782ffb99"
 
 inherit pypi python_pdm
 
-- 
2.47.1


--===============2795602389387481508==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-pdm: SRC_URI changed from "https://files.pythonhosted.org/packages/source/p/pdm/pdm-2.29.8.tar.gz" to "https://files.pythonhosted.org/packages/source/p/pdm/pdm-2.30.1.tar.gz"
packages/x86-64-v3-poky-linux/python3-pdm: PV changed from "2.29.8" to "2.30.1"
packages/x86-64-v3-poky-linux/python3-pdm: PKGV changed from 2.29.8 [default] to 2.30.1 [default]
packages/x86-64-v3-poky-linux/python3-pdm/python3-pdm-dbg: PV changed from "2.29.8" to "2.30.1"
packages/x86-64-v3-poky-linux/python3-pdm/python3-pdm-dbg: PKGV changed from 2.29.8 [default] to 2.30.1 [default]
packages/x86-64-v3-poky-linux/python3-pdm/python3-pdm-dev: PV changed from "2.29.8" to "2.30.1"
packages/x86-64-v3-poky-linux/python3-pdm/python3-pdm-dev: PKGV changed from 2.29.8 [default] to 2.30.1 [default]
packages/x86-64-v3-poky-linux/python3-pdm/python3-pdm-doc: PV changed from "2.29.8" to "2.30.1"
packages/x86-64-v3-poky-linux/python3-pdm/python3-pdm-doc: PKGV changed from 2.29.8 [default] to 2.30.1 [default]
packages/x86-64-v3-poky-linux/python3-pdm/python3-pdm-locale: PV changed from "2.29.8" to "2.30.1"
packages/x86-64-v3-poky-linux/python3-pdm/python3-pdm-locale: PKGV changed from 2.29.8 [default] to 2.30.1 [default]
packages/x86-64-v3-poky-linux/python3-pdm/python3-pdm-src: PV changed from "2.29.8" to "2.30.1"
packages/x86-64-v3-poky-linux/python3-pdm/python3-pdm-src: PKGV changed from 2.29.8 [default] to 2.30.1 [default]
packages/x86-64-v3-poky-linux/python3-pdm/python3-pdm-staticdev: PV changed from "2.29.8" to "2.30.1"
packages/x86-64-v3-poky-linux/python3-pdm/python3-pdm-staticdev: PKGV changed from 2.29.8 [default] to 2.30.1 [default]
packages/x86-64-v3-poky-linux/python3-pdm/python3-pdm: PV changed from "2.29.8" to "2.30.1"
packages/x86-64-v3-poky-linux/python3-pdm/python3-pdm: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pdm-2.29.8.dist-info -> /usr/lib/python3.15/site-packages/pdm-2.30.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/pdm-2.29.8.dist-info/licenses -> /usr/lib/python3.15/site-packages/pdm-2.30.1.dist-info/licenses
packages/x86-64-v3-poky-linux/python3-pdm/python3-pdm: PKGV changed from 2.29.8 [default] to 2.30.1 [default]
packages/x86-64-v3-poky-linux/python3-pdm/python3-pdm: PKGSIZE changed from 2667435 to 2739294 (+3%)
Changes to packages/x86-64-v3-poky-linux/python3-pdm (sysroot):
  /usr/lib/python3.15/site-packages/pdm-2.29.8.dist-info moved to /usr/lib/python3.15/site-packages/pdm-2.30.1.dist-info

--===============2795602389387481508==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-pdm-changelog.txt"

## Release v2.30.1 (2026-12-29)
### Bug Fixes

- Propagate configured `pypi.ca_certs` to build backend subprocesses via
  `SSL_CERT_FILE` (or `SSL_CERT_DIR` for a directory) when not already set in
  the environment. ([#3317]( ))
- Look up each package on the index only once per resolution, which makes `pdm
  lock` faster when the resolver has to backtrack. ([#3667]( ))
- When running commands in a virtual environment, do not pass through a host
  PYTHONPATH that can expose packages outside the project environment. ([#3742](
  ))
- Allow importing a Poetry project that has no `[tool.poetry.dependencies]`
  table instead of failing with a missing `dependencies` key error.
- Compare incomplete Python versions such as `3.9` as equal to their zero-padded
  form `3.9.0` instead of sorting them after it.
- Consider every Python version a package is needed for when the package is
  required more than once with different `python_version` markers. Previously
  the lock file could miss dependencies, or pin a version that doesn't support
  some of the Python versions.
- Deduplicate and sort the dependency groups shown by `pdm outdated` (in both
  table and `--json` output).
- Fix `Requirement.matches()` so unnamed URL, VCS, and file requirements do not
  match unrelated entries when both keys are `None` or differ by subdirectory,
  preventing `pdm add` from overwriting and `pdm remove` from deleting other
  unnamed dependencies.
- Fix `pdm import` dropping a requirement that follows a line continuation ended
  by a blank line or a comment, and keep every `--extra-index-url`, `--find-
  links` and `--trusted-host` given on one line of a requirements file.
- Fix `pdm list --tree <pattern>` never finishing when packages depend on each
  other and none of them matches the pattern.
- Fix `pdm lock` hanging forever when a dependency marker excludes a range of
  Python versions up to the next major version, such as `python_version < "3.9"
  or python_version >= "4.0"`. Also fix a crash on patch wildcards like
  `!=3.9.7.*` in `requires-python`.
- Fix `pdm outdated` showing an empty table when the package index cannot be
  reached. It now fails with the error.
- Fix `pdm update --unconstrained` and `pdm add` failing with "Group ... already
  exists in another non-normalized form" when a dependency group is named
  differently in `pyproject.toml`, such as `Dev_Tools` for `dev-tools`.
- Fix a `RecursionError` when a package that depends on circular dependencies is
  resolved more than once.
- Fix environment variable expansion in source URL credentials when the username
  contains `@` (e.g. an email address), so a `${VAR}` password placeholder is
  expanded instead of being sent literally.
- Fix the markers and groups of packages with circular dependencies in the lock
  file. Some of these packages were not installed when they were needed, or were
  installed when they were not.
- Honor `PDM_SKIP_HOOKS` on commands without a `--skip` option and let explicit
  `--skip` arguments override it.
- Isolate cached dependency metadata by package source and distribution file so
  that resolving a package from one index cannot change the dependencies
  selected from another.
- Keep a dependency group as an empty list when `pdm remove` removes its last
  package or `pdm add -e` replaces it with an editable, instead of removing the
  group from `pyproject.toml`.
- Look for the candidates of a requirement only once per resolution, which makes
  `pdm lock` faster when many versions of a package conflict with it.
- Prefer the wheel with the highest build number when several wheels of the same
  version fit the environment equally well.
- Preserve long SPDX license expressions in `pdm list --fields licenses` instead
  of treating them as full license text.
- Prevent `pdm publish` from requesting an OIDC token for an upload URL set only
  in the project's `pdm.toml`.
- Prevent project inspection commands and `--dry-run` from creating a virtual
  environment or changing `.pdm-python`.
- Prevent third-party dependency metadata and lock files from expanding
  environment variables in URLs that the project has not declared.
- Support `||` and `|` in the version constraints of dependencies when importing
  a Poetry project, and `|` in its `python` constraint. Versions that cannot be
  written as one specifier are reported with a clear message.

### Removals and Deprecations

- Deprecate the `pre_invoke` plugin signal and stop automatically running
  project scripts named `pre_invoke`.

## Release v2.30.0 (2026-12-22)
### Features & Improvements

- Skip the update check when PDM is running via `uvx`, and suggest `uv tool
  upgrade pdm` when PDM is installed with `uv tool install`. ([#4020]( ))
- Add `pdm lock --check --strict`, which also fails when the lock file was
  generated by a different version of PDM instead of only warning about it.
  ([#4077]( ))

### Bug Fixes

- Show only the error message of each failed package operation instead of the
  full traceback at the default verbosity; the traceback is still written to the
  debug log and shown with `-v`. ([#1639]( ))
- Suppress noisy "Failed to collect links" warnings when a package is not found
  on a secondary index. ([#3226]( ))
- Rebuild or re-download wheels when a cached wheel file referenced by PDM is
  missing from the local cache. ([#3345]( ))
- Restore writing TOML files modified without calling `open_for_write()` first,
  as older plugins do, and show a deprecation warning instead of raising
  `RuntimeError`. ([#4012]( ))
- `pdm self update` now reports a concise error instead of an internal exception
  when the configured index has no compatible PDM release. ([#4057]( ))
- Fix an unhandled `TypeError` when a requirement has an unsatisfiable
  environment marker (an empty marker such as `sys_platform == 'win32' and
  sys_platform == 'linux'`). `split_pyspec()` now returns an empty Python
  specifier for an empty marker, so the unreachable dependency is skipped during
  resolution instead of crashing `pdm lock`. ([#4060]( ))
- Require a lockfile for pylock export and reject the unsupported `--pyproject`
  option for this format. ([#4067]( ))
- Preserve compound PEP 751 `pylock.toml` markers combining
  `dependency_groups`/`extras` with environment markers across candidate
  evaluation, `pdm export`, `pdm lock --append`, and `uv.lock` generation.
  ([#4070]( ))
- Accept dependency group names in `pdm list --include` and `--exclude` that are
  not normalized, such as `Dev_Tools`, like `-G` does.
- Accept only a single numeric Python version in `.python-version` so a project
  cannot select an executable by path or name through that file.
- Build an `ssl.SSLContext` for custom CA bundles and client certificates so
  they can be combined without error or mutating the shared truststore context.
- Check locked source archive hashes before reusing cached wheels, including
  after metadata preparation.
- Fix `pdm remove` skipping lockfile updates and environment sync for dependency
  groups whose names are not normalized, such as `My_Group`.
- Fix `pdm run --json` failing with a `TypeError` when the shared `_` script
  options contain a `help`, `name` or `kind` key.
- Fix `pdm update` with package arguments failing for dependency groups whose
  names are not normalized, such as `My_Group`.
- Ignore interpreter paths in `.pdm-python` unless they are absolute.
- Ignore project-defined index certificate paths and restrict environment
  credentials to the index selected by PDM_PYPI_URL or global configuration.
- Refuse to create a virtual environment at a symlink unless `--force` is given.
  With `--force`, replace the link and leave its target untouched.
- Reject environment variables in project-defined package source URLs. Move URL
  templates to the global PDM configuration and reference the index by name.
  Local `file:///${PROJECT_ROOT}` URLs remain supported.
- Remove incomplete package cache entries when opening or extracting a wheel
  fails, releasing the cache lock before cleanup on Windows.
- Report a clear error instead of crashing with `AttributeError` when
  `tool.pdm.lock.targets` is not an array of tables.
- Require matching URLs before sharing global credentials or name-based keyring
  entries with project indexes and upload repositories. Apply the same check to
  upload credentials from environment variables.
- Restrict PyPI JSON API metadata lookups to the candidate's matching index
  source and skip find_links sources.
- Restrict `[tool.pdm.options]` to project commands so a project cannot supply
  arguments to commands that manage PDM, global configuration, interpreters, or
  caches.
- Sort the dependency groups shown by `pdm list`, which were joined in a
  different order from one run to the next.

### Documentation

- Fix the signal handler example in the `pdm.signals` API reference to accept
  the keyword arguments that PDM sends.
- Replace the removed `--reuse-env` option with `--recreate` in the docs for
  running self-contained scripts.

### Removals and Deprecations

- Remove the `project-config`, `package-type` and `deprecated-cross-platform`
  fixers. Run `pdm fix` with PDM 2.29.x before upgrading older projects. PDM no
  longer reads `.pdm.toml` or `tool.pdm.package-type`. Move `python.path` to
  `.pdm-python` and other project settings to `pdm.toml`. Set
  `tool.pdm.distribution` to `false` for applications and `true` for libraries.
  ([#4072]( ))
- Remove deprecated plugin APIs. Use `env_spec` instead of
  `ignore_compatibility` for providers, repositories and finders, and instead of
  `cross_platform` in `resolve_candidates_from_lockfile()`. Pass options
  following the removed arguments by keyword. Configure overrides and
  prereleases in `tool.pdm.resolution` instead of passing them to provider
  constructors.

  Use `Project.get_locked_repository()` instead of `Project.locked_repository`,
  iterate dependency sequences instead of using mapping methods or string keys,
  and pass formatting options to `lockfile.format_lockfile()` instead of
  `Project.write_lockfile()`. Replace `get_reuse_candidate()` with
  `iter_reuse_candidates()`. Override `Command.get_runner()`,
  `Project.get_synchronizer()` and `Project.get_resolver()` instead of setting
  `runner_cls`, `Core.synchronizer_class` and `Core.resolver_class`. ([#4072](
  ))
- Remove the deprecated `--no-lock` option. Use `--frozen-lockfile` instead. The
  `PDM_NO_LOCK` environment variable still works but now warns when used. Switch
  to `PDM_FROZEN_LOCKFILE`.

  For `pdm lock`, replace `--static-urls` and `--no-static-urls` with `-S
  static_urls` and `-S no_static_urls`. Use lock targets instead of `--no-cross-
  platform` or the `cross_platform` and `no_cross_platform` strategies. PDM
  still reads older lock files.

  Remove `pdm export --no-markers`. Requirements exports now retain environment
  markers. Installers evaluate them in the destination environment. Scripts that
  relied on filtering for the exporting machine and stripping markers will need
  to change. ([#4072]( ))
- Removed the `project-plugins` fixer. `pdm fix` leaves local `.pdm-plugins`
  directories and cached plugins untouched. To migrate, review
  `[tool.pdm].plugins` in `pyproject.toml`, then run `pdm install --plugins` to
  reinstall trusted plugins.

--===============2795602389387481508==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-pdm-upgrade-2.29.8-2.30.1.patch"

RnJvbSBiOWQ5MDNkNTQzZGVjYjFlNjg3MmI0ZTRiZGUzNWM3ZjM5MWFiOGQyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgMjkgRGVjIDIwMjYgMTA6Mjg6MjMgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXBkbTogdXBncmFkZSAyLjI5LjggLT4gMi4zMC4xCgojIyBSZWxlYXNlIHYyLjMwLjEg
KDIwMjYtMTItMjkpCiMjIyBCdWcgRml4ZXMKCi0gUHJvcGFnYXRlIGNvbmZpZ3VyZWQgYHB5cGku
Y2FfY2VydHNgIHRvIGJ1aWxkIGJhY2tlbmQgc3VicHJvY2Vzc2VzIHZpYQogIGBTU0xfQ0VSVF9G
SUxFYCAob3IgYFNTTF9DRVJUX0RJUmAgZm9yIGEgZGlyZWN0b3J5KSB3aGVuIG5vdCBhbHJlYWR5
IHNldCBpbgogIHRoZSBlbnZpcm9ubWVudC4gKFsjMzMxN10oICkpCi0gTG9vayB1cCBlYWNoIHBh
Y2thZ2Ugb24gdGhlIGluZGV4IG9ubHkgb25jZSBwZXIgcmVzb2x1dGlvbiwgd2hpY2ggbWFrZXMg
YHBkbQogIGxvY2tgIGZhc3RlciB3aGVuIHRoZSByZXNvbHZlciBoYXMgdG8gYmFja3RyYWNrLiAo
WyMzNjY3XSggKSkKLSBXaGVuIHJ1bm5pbmcgY29tbWFuZHMgaW4gYSB2aXJ0dWFsIGVudmlyb25t
ZW50LCBkbyBub3QgcGFzcyB0aHJvdWdoIGEgaG9zdAogIFBZVEhPTlBBVEggdGhhdCBjYW4gZXhw
b3NlIHBhY2thZ2VzIG91dHNpZGUgdGhlIHByb2plY3QgZW52aXJvbm1lbnQuIChbIzM3NDJdKAog
ICkpCi0gQWxsb3cgaW1wb3J0aW5nIGEgUG9ldHJ5IHByb2plY3QgdGhhdCBoYXMgbm8gYFt0b29s
LnBvZXRyeS5kZXBlbmRlbmNpZXNdYAogIHRhYmxlIGluc3RlYWQgb2YgZmFpbGluZyB3aXRoIGEg
bWlzc2luZyBgZGVwZW5kZW5jaWVzYCBrZXkgZXJyb3IuCi0gQ29tcGFyZSBpbmNvbXBsZXRlIFB5
dGhvbiB2ZXJzaW9ucyBzdWNoIGFzIGAzLjlgIGFzIGVxdWFsIHRvIHRoZWlyIHplcm8tcGFkZGVk
CiAgZm9ybSBgMy45LjBgIGluc3RlYWQgb2Ygc29ydGluZyB0aGVtIGFmdGVyIGl0LgotIENvbnNp
ZGVyIGV2ZXJ5IFB5dGhvbiB2ZXJzaW9uIGEgcGFja2FnZSBpcyBuZWVkZWQgZm9yIHdoZW4gdGhl
IHBhY2thZ2UgaXMKICByZXF1aXJlZCBtb3JlIHRoYW4gb25jZSB3aXRoIGRpZmZlcmVudCBgcHl0
aG9uX3ZlcnNpb25gIG1hcmtlcnMuIFByZXZpb3VzbHkKICB0aGUgbG9jayBmaWxlIGNvdWxkIG1p
c3MgZGVwZW5kZW5jaWVzLCBvciBwaW4gYSB2ZXJzaW9uIHRoYXQgZG9lc24ndCBzdXBwb3J0CiAg
c29tZSBvZiB0aGUgUHl0aG9uIHZlcnNpb25zLgotIERlZHVwbGljYXRlIGFuZCBzb3J0IHRoZSBk
ZXBlbmRlbmN5IGdyb3VwcyBzaG93biBieSBgcGRtIG91dGRhdGVkYCAoaW4gYm90aAogIHRhYmxl
IGFuZCBgLS1qc29uYCBvdXRwdXQpLgotIEZpeCBgUmVxdWlyZW1lbnQubWF0Y2hlcygpYCBzbyB1
bm5hbWVkIFVSTCwgVkNTLCBhbmQgZmlsZSByZXF1aXJlbWVudHMgZG8gbm90CiAgbWF0Y2ggdW5y
ZWxhdGVkIGVudHJpZXMgd2hlbiBib3RoIGtleXMgYXJlIGBOb25lYCBvciBkaWZmZXIgYnkgc3Vi
ZGlyZWN0b3J5LAogIHByZXZlbnRpbmcgYHBkbSBhZGRgIGZyb20gb3ZlcndyaXRpbmcgYW5kIGBw
ZG0gcmVtb3ZlYCBmcm9tIGRlbGV0aW5nIG90aGVyCiAgdW5uYW1lZCBkZXBlbmRlbmNpZXMuCi0g
Rml4IGBwZG0gaW1wb3J0YCBkcm9wcGluZyBhIHJlcXVpcmVtZW50IHRoYXQgZm9sbG93cyBhIGxp
bmUgY29udGludWF0aW9uIGVuZGVkCiAgYnkgYSBibGFuayBsaW5lIG9yIGEgY29tbWVudCwgYW5k
IGtlZXAgZXZlcnkgYC0tZXh0cmEtaW5kZXgtdXJsYCwgYC0tZmluZC0KICBsaW5rc2AgYW5kIGAt
LXRydXN0ZWQtaG9zdGAgZ2l2ZW4gb24gb25lIGxpbmUgb2YgYSByZXF1aXJlbWVudHMgZmlsZS4K
LSBGaXggYHBkbSBsaXN0IC0tdHJlZSA8cGF0dGVybj5gIG5ldmVyIGZpbmlzaGluZyB3aGVuIHBh
Y2thZ2VzIGRlcGVuZCBvbiBlYWNoCiAgb3RoZXIgYW5kIG5vbmUgb2YgdGhlbSBtYXRjaGVzIHRo
ZSBwYXR0ZXJuLgotIEZpeCBgcGRtIGxvY2tgIGhhbmdpbmcgZm9yZXZlciB3aGVuIGEgZGVwZW5k
ZW5jeSBtYXJrZXIgZXhjbHVkZXMgYSByYW5nZSBvZgogIFB5dGhvbiB2ZXJzaW9ucyB1cCB0byB0
aGUgbmV4dCBtYWpvciB2ZXJzaW9uLCBzdWNoIGFzIGBweXRob25fdmVyc2lvbiA8ICIzLjkiCiAg
b3IgcHl0aG9uX3ZlcnNpb24gPj0gIjQuMCJgLiBBbHNvIGZpeCBhIGNyYXNoIG9uIHBhdGNoIHdp
bGRjYXJkcyBsaWtlCiAgYCE9My45LjcuKmAgaW4gYHJlcXVpcmVzLXB5dGhvbmAuCi0gRml4IGBw
ZG0gb3V0ZGF0ZWRgIHNob3dpbmcgYW4gZW1wdHkgdGFibGUgd2hlbiB0aGUgcGFja2FnZSBpbmRl
eCBjYW5ub3QgYmUKICByZWFjaGVkLiBJdCBub3cgZmFpbHMgd2l0aCB0aGUgZXJyb3IuCi0gRml4
IGBwZG0gdXBkYXRlIC0tdW5jb25zdHJhaW5lZGAgYW5kIGBwZG0gYWRkYCBmYWlsaW5nIHdpdGgg
Ikdyb3VwIC4uLiBhbHJlYWR5CiAgZXhpc3RzIGluIGFub3RoZXIgbm9uLW5vcm1hbGl6ZWQgZm9y
bSIgd2hlbiBhIGRlcGVuZGVuY3kgZ3JvdXAgaXMgbmFtZWQKICBkaWZmZXJlbnRseSBpbiBgcHlw
cm9qZWN0LnRvbWxgLCBzdWNoIGFzIGBEZXZfVG9vbHNgIGZvciBgZGV2LXRvb2xzYC4KLSBGaXgg
YSBgUmVjdXJzaW9uRXJyb3JgIHdoZW4gYSBwYWNrYWdlIHRoYXQgZGVwZW5kcyBvbiBjaXJjdWxh
ciBkZXBlbmRlbmNpZXMgaXMKICByZXNvbHZlZCBtb3JlIHRoYW4gb25jZS4KLSBGaXggZW52aXJv
bm1lbnQgdmFyaWFibGUgZXhwYW5zaW9uIGluIHNvdXJjZSBVUkwgY3JlZGVudGlhbHMgd2hlbiB0
aGUgdXNlcm5hbWUKICBjb250YWlucyBgQGAgKGUuZy4gYW4gZW1haWwgYWRkcmVzcyksIHNvIGEg
YCR7VkFSfWAgcGFzc3dvcmQgcGxhY2Vob2xkZXIgaXMKICBleHBhbmRlZCBpbnN0ZWFkIG9mIGJl
aW5nIHNlbnQgbGl0ZXJhbGx5LgotIEZpeCB0aGUgbWFya2VycyBhbmQgZ3JvdXBzIG9mIHBhY2th
Z2VzIHdpdGggY2lyY3VsYXIgZGVwZW5kZW5jaWVzIGluIHRoZSBsb2NrCiAgZmlsZS4gU29tZSBv
ZiB0aGVzZSBwYWNrYWdlcyB3ZXJlIG5vdCBpbnN0YWxsZWQgd2hlbiB0aGV5IHdlcmUgbmVlZGVk
LCBvciB3ZXJlCiAgaW5zdGFsbGVkIHdoZW4gdGhleSB3ZXJlIG5vdC4KLSBIb25vciBgUERNX1NL
SVBfSE9PS1NgIG9uIGNvbW1hbmRzIHdpdGhvdXQgYSBgLS1za2lwYCBvcHRpb24gYW5kIGxldCBl
eHBsaWNpdAogIGAtLXNraXBgIGFyZ3VtZW50cyBvdmVycmlkZSBpdC4KLSBJc29sYXRlIGNhY2hl
ZCBkZXBlbmRlbmN5IG1ldGFkYXRhIGJ5IHBhY2thZ2Ugc291cmNlIGFuZCBkaXN0cmlidXRpb24g
ZmlsZSBzbwogIHRoYXQgcmVzb2x2aW5nIGEgcGFja2FnZSBmcm9tIG9uZSBpbmRleCBjYW5ub3Qg
Y2hhbmdlIHRoZSBkZXBlbmRlbmNpZXMKICBzZWxlY3RlZCBmcm9tIGFub3RoZXIuCi0gS2VlcCBh
IGRlcGVuZGVuY3kgZ3JvdXAgYXMgYW4gZW1wdHkgbGlzdCB3aGVuIGBwZG0gcmVtb3ZlYCByZW1v
dmVzIGl0cyBsYXN0CiAgcGFja2FnZSBvciBgcGRtIGFkZCAtZWAgcmVwbGFjZXMgaXQgd2l0aCBh
biBlZGl0YWJsZSwgaW5zdGVhZCBvZiByZW1vdmluZyB0aGUKICBncm91cCBmcm9tIGBweXByb2pl
Y3QudG9tbGAuCi0gTG9vayBmb3IgdGhlIGNhbmRpZGF0ZXMgb2YgYSByZXF1aXJlbWVudCBvbmx5
IG9uY2UgcGVyIHJlc29sdXRpb24sIHdoaWNoIG1ha2VzCiAgYHBkbSBsb2NrYCBmYXN0ZXIgd2hl
biBtYW55IHZlcnNpb25zIG9mIGEgcGFja2FnZSBjb25mbGljdCB3aXRoIGl0LgotIFByZWZlciB0
aGUgd2hlZWwgd2l0aCB0aGUgaGlnaGVzdCBidWlsZCBudW1iZXIgd2hlbiBzZXZlcmFsIHdoZWVs
cyBvZiB0aGUgc2FtZQogIHZlcnNpb24gZml0IHRoZSBlbnZpcm9ubWVudCBlcXVhbGx5IHdlbGwu
Ci0gUHJlc2VydmUgbG9uZyBTUERYIGxpY2Vuc2UgZXhwcmVzc2lvbnMgaW4gYHBkbSBsaXN0IC0t
ZmllbGRzIGxpY2Vuc2VzYCBpbnN0ZWFkCiAgb2YgdHJlYXRpbmcgdGhlbSBhcyBmdWxsIGxpY2Vu
c2UgdGV4dC4KLSBQcmV2ZW50IGBwZG0gcHVibGlzaGAgZnJvbSByZXF1ZXN0aW5nIGFuIE9JREMg
dG9rZW4gZm9yIGFuIHVwbG9hZCBVUkwgc2V0IG9ubHkKICBpbiB0aGUgcHJvamVjdCdzIGBwZG0u
dG9tbGAuCi0gUHJldmVudCBwcm9qZWN0IGluc3BlY3Rpb24gY29tbWFuZHMgYW5kIGAtLWRyeS1y
dW5gIGZyb20gY3JlYXRpbmcgYSB2aXJ0dWFsCiAgZW52aXJvbm1lbnQgb3IgY2hhbmdpbmcgYC5w
ZG0tcHl0aG9uYC4KLSBQcmV2ZW50IHRoaXJkLXBhcnR5IGRlcGVuZGVuY3kgbWV0YWRhdGEgYW5k
IGxvY2sgZmlsZXMgZnJvbSBleHBhbmRpbmcKICBlbnZpcm9ubWVudCB2YXJpYWJsZXMgaW4gVVJM
cyB0aGF0IHRoZSBwcm9qZWN0IGhhcyBub3QgZGVjbGFyZWQuCi0gU3VwcG9ydCBgfHxgIGFuZCBg
fGAgaW4gdGhlIHZlcnNpb24gY29uc3RyYWludHMgb2YgZGVwZW5kZW5jaWVzIHdoZW4gaW1wb3J0
aW5nCiAgYSBQb2V0cnkgcHJvamVjdCwgYW5kIGB8YCBpbiBpdHMgYHB5dGhvbmAgY29uc3RyYWlu
dC4gVmVyc2lvbnMgdGhhdCBjYW5ub3QgYmUKICB3cml0dGVuIGFzIG9uZSBzcGVjaWZpZXIgYXJl
IHJlcG9ydGVkIHdpdGggYSBjbGVhciBtZXNzYWdlLgoKIyMjIFJlbW92YWxzIGFuZCBEZXByZWNh
dGlvbnMKCi0gRGVwcmVjYXRlIHRoZSBgcHJlX2ludm9rZWAgcGx1Z2luIHNpZ25hbCBhbmQgc3Rv
cCBhdXRvbWF0aWNhbGx5IHJ1bm5pbmcKICBwcm9qZWN0IHNjcmlwdHMgbmFtZWQgYHByZV9pbnZv
a2VgLgoKIyMgUmVsZWFzZSB2Mi4zMC4wICgyMDI2LTEyLTIyKQojIyMgRmVhdHVyZXMgJiBJbXBy
b3ZlbWVudHMKCi0gU2tpcCB0aGUgdXBkYXRlIGNoZWNrIHdoZW4gUERNIGlzIHJ1bm5pbmcgdmlh
IGB1dnhgLCBhbmQgc3VnZ2VzdCBgdXYgdG9vbAogIHVwZ3JhZGUgcGRtYCB3aGVuIFBETSBpcyBp
bnN0YWxsZWQgd2l0aCBgdXYgdG9vbCBpbnN0YWxsYC4gKFsjNDAyMF0oICkpCi0gQWRkIGBwZG0g
bG9jayAtLWNoZWNrIC0tc3RyaWN0YCwgd2hpY2ggYWxzbyBmYWlscyB3aGVuIHRoZSBsb2NrIGZp
bGUgd2FzCiAgZ2VuZXJhdGVkIGJ5IGEgZGlmZmVyZW50IHZlcnNpb24gb2YgUERNIGluc3RlYWQg
b2Ygb25seSB3YXJuaW5nIGFib3V0IGl0LgogIChbIzQwNzddKCApKQoKIyMjIEJ1ZyBGaXhlcwoK
LSBTaG93IG9ubHkgdGhlIGVycm9yIG1lc3NhZ2Ugb2YgZWFjaCBmYWlsZWQgcGFja2FnZSBvcGVy
YXRpb24gaW5zdGVhZCBvZiB0aGUKCltDaGFuZ2Vsb2cgdHJ1bmNhdGVkIGFzIGl0IGV4Y2VlZHMg
NTAwMCBjaGFyYWN0ZXJzOwp0aGUgZnVsbCBjaGFuZ2Vsb2cgY2FuIGJlIGZvdW5kIGluIGFuIGF0
dGFjaG1lbnQgdG8gdGhlIEFVSCBlbWFpbF0KLS0tCiAuLi4vcHl0aG9uL3tweXRob24zLXBkbV8y
LjI5LjguYmIgPT4gcHl0aG9uMy1wZG1fMi4zMC4xLmJifSAgICAgfCAyICstCiAxIGZpbGUgY2hh
bmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMt
ZGV2dG9vbHMvcHl0aG9uL3tweXRob24zLXBkbV8yLjI5LjguYmIgPT4gcHl0aG9uMy1wZG1fMi4z
MC4xLmJifSAoODAlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24v
cHl0aG9uMy1wZG1fMi4yOS44LmJiIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRo
b24zLXBkbV8yLjMwLjEuYmIKc2ltaWxhcml0eSBpbmRleCA4MCUKcmVuYW1lIGZyb20gbWV0YS9y
ZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXBkbV8yLjI5LjguYmIKcmVuYW1lIHRvIG1l
dGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1wZG1fMi4zMC4xLmJiCmluZGV4IDRl
MzFkYzIwNDAuLmVmYjI0ODdlMmEgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9w
eXRob24vcHl0aG9uMy1wZG1fMi4yOS44LmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9w
eXRob24vcHl0aG9uMy1wZG1fMi4zMC4xLmJiCkBAIC00LDcgKzQsNyBAQCBMSUNFTlNFID0gIk1J
VCIKIFNFQ1RJT04gPSAiZGV2ZWwvcHl0aG9uIgogTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8v
TElDRU5TRTttZDU9MmViMzFhMmNjMWE3NThjMzRiNDk5ZjI4N2RkMDRlZjIiCiAKLVNSQ19VUklb
c2hhMjU2c3VtXSA9ICJiZTIyOTk4OThhNGUzZWVjYTg4ZmNjN2ViNWRmYTZlNmJjODgyZTYxOTkz
NmNhZDgyMDU3MTBjMjNhYzQ1MzA1IgorU1JDX1VSSVtzaGEyNTZzdW1dID0gIjRkZGU0NmVhN2Qw
MTFmYzAzODQ5N2UzY2RlYzFkN2QwYjUyYWFmZDE1MDEwNzYyMWE3YmQ4ODZmNzgyZmZiOTkiCiAK
IGluaGVyaXQgcHlwaSBweXRob25fcGRtCiAKLS0gCjIuNDcuMQoK

--===============2795602389387481508==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-pdm/python3-pdm: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pdm-2.29.8.dist-info -> /usr/lib/python3.15/site-packages/pdm-2.30.1.dist-info, directory renamed /usr/lib/python3.15/site-packages/pdm-2.29.8.dist-info/licenses -> /usr/lib/python3.15/site-packages/pdm-2.30.1.dist-info/licenses
Changes to packages/x86-64-v3-poky-linux/python3-pdm (sysroot):
  /usr/lib/python3.15/site-packages/pdm-2.29.8.dist-info moved to /usr/lib/python3.15/site-packages/pdm-2.30.1.dist-info

--===============2795602389387481508==--
