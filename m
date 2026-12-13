Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.64063.1797202208457490440
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 14:50:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=E9LHdQGB;
 spf=pass (domain: smile.fr, ip: 209.85.128.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so22470615e9.1
        for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 14:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797202207; x=1797807007; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hLU3taLODWsPbegwZ0dJ21Dx8KaxTUdSGXY04uhFRf0=;
        b=E9LHdQGBzKthZCQABcLOkHF4bGWd6nPniYFKVTEfQIQyu6Ai5/X+gaKEm3MSldlTeJ
         TH91G+BzogWLsnpDmZmGf5KDvH0FHZljNAZ5UryDpvgZLwllfaWu0ji9p0pqGNeVnzPJ
         ipwCEYJqfIfCZ1BOIVlA2eh6nqA/N8Lrk1Lqvq6CIzY0io3bgOoxsSyI5jzGhuEV93EU
         ZDAPf+/lHs+6IGujHqeNPtyVKjMdSzCCgJQlEQP3LsMEwUYDvDMAP3f6WX27I48+pam3
         Sd6PzUsRw4yyb5YX47sCswItKPQwJySTVO7BHuGaf4pAvp+cSHL7KiviLf5H1KaM5Eva
         6vUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797202207; x=1797807007;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hLU3taLODWsPbegwZ0dJ21Dx8KaxTUdSGXY04uhFRf0=;
        b=KnsZPV0ZOo7QxAqL1y4oZTdZTud2b3/0xb3xm2FW6KSGQwaYHj5G0yJHxwyflViD6+
         HGLOEYL6NkJirKP35b264amWIKE9271Hxjrwg/aezQR/O9xT7x02NFsE45Jddx5607nE
         iAaTnXPunFXD4t8yArIuqLwackXYfyTsa6r24N3Zdm0Q7rD21RmxcZiekkUf/0HOVGS8
         ly05wfmJf5DhRXjaKzcreC2SKPPQGjhxp6AbzozlITdEB6H5TIjd6lgSRbGhD5dFpe6z
         NGBfLuBheByxb7svctE1e/YOcr0j6N4cT7f736aL4ijY0uWeCuuOo+mjZS6jhFShdq47
         0Esw==
X-Forwarded-Encrypted: i=1; AL+hErEA9T4YJ950sxAgMqTsWwQg8DOuNpunhltHSdn53nN9fP32RoOREmc4cG9R/536ukCCnXX2XUkrZIqacaHWPwJCqQ==@lists.openembedded.org
X-Gm-Message-State: APuU4Z/FFDTGHvrxRAvk4qbulx6Ve3t6SHOXsTuOYKbvudgq5djpAn2Y
	6Hog/+WIJaRXdJPlzwIfpU+xivKuWUwi8oBiDtiV3VrnIbpPwQqHRAU7q16rAoi6b3M=
X-Gm-Gg: AZFdTZe1V375DhgLGnyRU4CYKyuAwA7XNhGzTG0IhY2q4PwuVpFqQ3fJJ0cZM210uf8
	bkSOrWHn1R9jbGbmg/K2nrzQYgzlr/QZ/RFd5nzloEPs7Sgwg/xtaaMGp1QDQmdwGaKqcMvjsCs
	ARJlFf65/kp1r8gxOIo6HY6XalQ8mtapBl0vOhqW1cVAqrTKOhSynQ4WC+AVsH03INF3KgwHPx/
	eUa43AheyhVhom6k+ZAyt6rzu7N7dnJCKOZ+XrT7HRX+41wLWD22XxGiV0VoXo+JJRpHIwMZcrr
	QLsc3BZmgrJpV0UCBvZkOxkSFYntTZ+vFT9fWwTWzIymUVk2pqVn8Pehj00PAA/fLl4+gtcYa7x
	LHDa7sl745UgTY05JR3lAGCGXcqHFUKM9teou9K40L7XkbyW40HOoaySxzAdGl57xkGGwPmN+mz
	ICUJGQoS8Xg2pitVK44VokWa0s6x4HrdS8U/Z40XevvDZyLGRq2LsrL2JCs3LE52nzYV2LUHq18
	L8yF7A87kilWc5WWnnxJrG4gaRZSmSZORc2a0l8Nfiu17p2F7oyvPrmVWKZPGYwsjp4ZHWper66
	xNgzND9c3HGdzHdLmu0u9stu9jVEoGIuLIJ8/3r4PIL1BTvdrIg694DnEFsTT0eGta3YIgz/9tm
	zMaE7jZNHwaIgvdbwhQktY7g7lnWK0Joi1ecfQJuVIckSNeYdWdS1IqoALLHD
X-Received: by 2002:a05:600c:3f0c:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bc36784daamr87728935e9.0.1797202206914;
        Sun, 13 Dec 2026 14:50:06 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4c5fa8sm193192255e9.13.2026.12.13.14.50.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 14:50:06 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 23:50:06 +0100
Message-Id: <DNJZ0FKZRWRQ.5BX3HVUBN6AG@smile.fr>
Subject: Re: [OE-core][wrynose][v3 PATCH 02/27] python3-git: fix
 CVE-2026-67323
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <yurade@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261106144331.3354811-1-yurade@cisco.com>
 <20261119042242.1640611-1-yurade@cisco.com>
 <20261119042242.1640611-3-yurade@cisco.com>
In-Reply-To: <20261119042242.1640611-3-yurade@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 22:50:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252725

On Thu Nov 19, 2026 at 5:22 AM CET, Yogita Urade -X (yurade - E INFOCHIPS P=
RIVATE LIMITED at Cisco) via openembedded-core wrote:
> This patch applies the upstream fix as referenced in [2],
> using the commit shown in [1].
>
> [1] https://github.com/gitpython-developers/GitPython/commit/701ce32fe5ba=
8cb622c0e0342a376a6beb47d738
> [2] https://security-tracker.debian.org/tracker/CVE-2026-67323
>
> Signed-off-by: Yogita Urade <yurade@cisco.com>
> ---
> Changes in v2:
> - Changed the advisory reference from NVD to Debian Security Tracker.
>   Changed the ls_remote documentation to describe --upload-pack
>   without --exec.
> ---
>  .../python/python3-git/CVE-2026-67323.patch   | 356 ++++++++++++++++++
>  .../python/python3-git_3.1.43.bb              |   1 +
>  2 files changed, 357 insertions(+)
>  create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-673=
23.patch
>
> diff --git a/meta/recipes-devtools/python/python3-git/CVE-2026-67323.patc=
h b/meta/recipes-devtools/python/python3-git/CVE-2026-67323.patch
> new file mode 100644
> index 0000000000..3901f6244b
> --- /dev/null
> +++ b/meta/recipes-devtools/python/python3-git/CVE-2026-67323.patch
> @@ -0,0 +1,356 @@
> +From 80bf84d6f24adcc181b78d71fa94544924a85b2c Mon Sep 17 00:00:00 2001
> +From: "GPT 5.6" <codex@openai.com>
> +Date: Sun, 12 Jul 2026 15:06:42 +0200
> +Subject: [PATCH] fix: Guard unsafe git command options (GHSA-956x-8gvw-w=
g5v)
> +
> +Reject command options that can execute arbitrary helpers or write files=
 when passed through archive, revision traversal, blame, clone, fetch, pull=
, push, and ls-remote APIs. Validate positional option tokens and transform=
ed keyword options consistently, including Git-supported long-option abbrev=
iations, attached short-option values, and falsey stringifiable remotes. Pr=
eserve explicit allow_unsafe_options and allow_unsafe_protocols escape hatc=
hes.
> +
> +Add regression coverage for each guarded API, option spelling and abbrev=
iation forms, inert keyword values, mixed positional and keyword candidates=
, tuple blame options, stringifiable remotes, and unsafe commands that must=
 not create marker files.
> +
> +CVE: CVE-2026-67323
> +Upstream-Status: Backport [https://github.com/gitpython-developers/GitPy=
thon/commit/701ce32fe5ba8cb622c0e0342a376a6beb47d738]
> +
> +Backport Changes:
> +- Omitted test/test_clone.py, test/test_commit.py, test/test_git.py,
> +  test/test_remote.py, test/test_repo.py because the current PyPI
> +  source archive does not include the test suite and the python3-git
> +  recipe does not run it.
> +
> +Reviewed-by: Sebastian Thiel <sebastian.thiel@icloud.com>
> +(cherry picked from commit 701ce32fe5ba8cb622c0e0342a376a6beb47d738)
> +Signed-off-by: Yogita Urade <yurade@cisco.com>
> +---
> + git/cmd.py            | 37 +++++++++++++++++++++-
> + git/objects/commit.py | 12 +++++++
> + git/remote.py         | 15 ++++++--
> + git/repo/base.py      | 80 +++++++++++++++++++++++++++++++++++++++----
> + 4 files changed, 133 insertions(+), 11 deletions(-)
> +
> +diff --git a/git/cmd.py b/git/cmd.py
> +@@ -999,6 +1019,22 @@ Git.__getattr__
> +             return super().__getattribute__(name)
> +         return lambda *args, **kwargs: self._call_process(name, *args, =
**kwargs)
> +=20
> ++    def ls_remote(
> ++        self,
> ++        *args: Any,
> ++        allow_unsafe_options: bool =3D False,
> ++        **kwargs: Any,
> ++    ) -> Union[str, bytes, Tuple[int, Union[str, bytes], str], "Git.Aut=
oInterrupt"]:

> +diff --git a/git/objects/commit.py b/git/objects/commit.py
> +index d957c905..6e2ff759 100644
> +--- a/git/objects/commit.py
> ++++ b/git/objects/commit.py
> +@@ -302,6 +308,7 @@ Commit.iter_items
> +         repo: "Repo",
> +         rev: Union[str, "Commit", "SymbolicReference"],
> +         paths: Union[PathLike, Sequence[PathLike]] =3D "",
> ++        allow_unsafe_options: bool =3D False,
> +         **kwargs: Any,
> +     ) -> Iterator["Commit"]:
> +         R"""Find all commits matching the given criteria.
> +diff --git a/git/repo/base.py b/git/repo/base.py
> +index 8059fceb..e9e7aa66 100644
> +--- a/git/repo/base.py
> ++++ b/git/repo/base.py
> +@@ -743,6 +757,7 @@ Repo.iter_commits
> +         self,
> +         rev: Union[str, Commit, "SymbolicReference", None] =3D None,
> +         paths: Union[PathLike, Sequence[PathLike]] =3D "",
> ++        allow_unsafe_options: bool =3D False,
> +         **kwargs: Any,
> +     ) -> Iterator[Commit]:
> +         """An iterator of :class:`~git.objects.commit.Commit` objects r=
epresenting the
> +@@ -1132,7 +1170,8 @@ Repo.blame
> +         rev: Union[str, HEAD, None],
> +         file: str,
> +         incremental: bool =3D False,
> +-        rev_opts: Optional[List[str]] =3D None,
> ++        rev_opts: Optional[Sequence[str]] =3D None,
> ++        allow_unsafe_options: bool =3D False,
> +         **kwargs: Any,
> +     ) -> List[List[Commit | List[str | bytes] | None]] | Iterator[Blame=
Entry] | None:
> +         """The blame information for the given file at the given revisi=
on.
> +@@ -1539,6 +1589,8 @@ Repo.archive
> +         ostream: Union[TextIO, BinaryIO],
> +         treeish: Optional[str] =3D None,
> +         prefix: Optional[str] =3D None,
> ++        allow_unsafe_options: bool =3D False,
> ++        allow_unsafe_protocols: bool =3D False,
> +         **kwargs: Any,
> +     ) -> Repo:
> +         """Archive the tree at the given revision.

Hello,

IIUC, all of the above hunks are user visible API change. The default
behavior looks kept by setting those new bool arguments to False by
default. But, these need documentation (in the OE-Core commit message):
* What function does change? Why is it not breaking existing code?
* Are the type annotation changes safe for existing code?
* If a user is using these, what do they need to do to not be vulnerable
  to CVE-2026-67323?

I'll hold this one for now and keep reviewing the others hoping I can
pull at least some of them.

Thanks!
--=20
Yoann Congal
Smile ECS

