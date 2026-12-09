Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8107.1796816532722395143
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 03:42:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=UDfzK5Fo;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 59939C08CA0
	for <openembedded-core@lists.openembedded.org>; Wed,  9 Dec 2026 11:42:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4C2D6601DE;
	Wed,  9 Dec 2026 11:42:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A36E511ED0CBA;
	Wed, 09 Dec 2026 12:42:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796816526; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=YtUv74zrusU66IReDGxYRiiC+vRiGdEYOlWhii+AtCw=;
	b=UDfzK5FoXjiqgLE0aFRhH9PPfRisz9RxsCyem+oF8dBxie/df7f5nq+QBMiO8rHQE+fMuB
	mjPE+GBFbO8/dJcOil9x77yE5aBWFLa3ylJZdJBjUTVYsqC7wDDIkw4OqbYjTfVd/EWJTi
	qkZsLAgEgbTN/BsewWo7UHr9ruaCtvWmJS/wWMW64ELclZgf5uCrpXeO1rLsutlzK4ZvmY
	jSPRr8aa/+HtVs7TRkTgEZJMpt/+G/0OlS/z5rVrPlZsmAhex5rmnY6CVGqLliCsRiUkEz
	xf0zzSpSN6hlpdnQDWk4/BVxEXKP3cUmcP8qHHinQN1kKeTa9fd+J3NM3cvqtA==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:42:02 +0100
Message-Id: <DNG6AR8NKNW2.2SKWTZMKGC27A@bootlin.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <peter.marko@siemens.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH] python3: upgrade 3.15.2 -> 3.15.3
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261208232800.1869917-1-peter.marko@siemens.com>
In-Reply-To: <20261208232800.1869917-1-peter.marko@siemens.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 11:42:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252376

On Wed Dec 9, 2026 at 12:27 AM CET, Peter Marko via openembedded-core wrote=
:
> From: Peter Marko <peter.marko@siemens.com>
>
> Remove patches included in this release and refresh remaining ones with
> devtool.
>
> Release notes [1]:
> Python 3.15.3 is the third maintenance release of 3.15, containing
> around 423 bugfixes, build improvements and documentation changes from
> 169 contributors since 3.15.2.
>
> Detailed changelog [2] (list of security topics):
> * gh-162577: Update zstd to v1.6.0 in Android, iOS, and Windows builds
>   to address CVE 2026-124851.
> * gh-162493: Update bundled libexpat to version 2.11.0 for the fixes to
>   CVE 2026-124317, CVE 2026-128241, and CVE 2026-134703.
> * CVE 2026-16052, gh-161707: http.cookies now raises CookieError on any
>   attempt to set a value string that contains the reserved separator
>   character ; to any attribute except comment.
> * CVE 2026-115791, gh-161705: Remove sys.path[0] in gzip, tarfile and
>   ipfile command line interface to prevent shadowing standard library
>   modules from extracted files. Issue reported by Jelle Zijlstra, patch
>   by Gregory P. Smith and Victor Stinner.
> * CVE 2026-124249, gh-161569: Fix http.cookiejar.CookieJar deleting a
>   stored cookie when a response from an unrelated host sets an already
>   expired cookie with a Domain or Path attribute pointing at that
>   cookie. The cookie policy is now consulted before an expired cookie is
>   allowed to delete an existing one.
> * gh-161192: Update bundled libexpat to version 2.10.0 for the fixes to
>   CVE 2026-113351, CVE 2026-115506, CVE 2026-117610 and CVE 2026-118370.
> * CVE 2026-116566, gh-160898: socket.getaddrinfo() now rejects null
>   bytes within host and port parameters as this previously caused the
>   values to be silently truncated.
> * CVE 2026-115559, gh-160369: imaplib.IMAP4.starttls() now rejects
>   unexpected plaintext buffered after the STARTTLS response, preventing
>   it from being processed as TLS-protected data.
> * gh-160499: Fix unbounded memory growth in asyncio TLS connections when
>   a peer stops reading but keeps sending records that make OpenSSL
>   generate its own replies (such as TLS 1.2 renegotiation alerts).
>   Reading from the peer is now paused when this output accumulates,
>   instead of only when application data does.
> * gh-160506: Fix os.path.realpath() on Windows returning the wrong path
>   for a broken relative symbolic link reached through a symbolic link to
>   a directory. This allowed tarfile extraction with the 'data' or 'tar'
>   filter to create a file outside the destination directory.
> * gh-161323: On Windows, the 'tar' and 'data' tarfile extraction filters
>   now refuse member names and link targets that have a drive but are not
>   absolute, such as C:foo, with AbsolutePathError or AbsoluteLinkError.
>   Such members could be extracted outside the destination directory.
>   Fixes CVE 2026-107784.
> * gh-160420: Fix zoneinfo.ZoneInfo on Windows accepting keys in which a
>   component after a / starts with a drive letter, such as
>   America/C:\file. Such a key could open a file outside the tzdata
>   package; it now raises ValueError.
> * gh-158907: ProxyBasicAuthHandler and ProxyDigestAuthHandler no longer
>   send credentials in response to 407 from a direct origin. A
>   scheme-less lookup against the origin host could match passwords
>   stored for an HTTPS URL and retry the cleartext request with
>   Proxy-Authorization.
> * gh-158928: Fix a buffer overflow when initializing a bytearray from an =
iterator.
>
> [1] https://www.python.org/downloads/release/python-3153/
> [2] https://docs.python.org/release/3.15.3/whatsnew/changelog.html
>
> Signed-off-by: Peter Marko <peter.marko@siemens.com>
> ---

Hi Peter,

Thanks for the upgrade.

I can see ptest failures both on python3 and python3-jinja2. I suspect
both are related with this upgrade:

WARNING: core-image-ptest-python3-1.0-r0 do_testimage: There were failing p=
tests.
Traceback (most recent call last):
  File "/srv/pokybuild/yocto-worker/qemux86-64-musl-ptest/build/layers/open=
embedded-core/meta/lib/oeqa/runtime/cases/ptest.py", line 27, in test_ptest=
runner_expectfail
    self.do_ptestrunner()
    ~~~~~~~~~~~~~~~~~~~^^
  File "/srv/pokybuild/yocto-worker/qemux86-64-musl-ptest/build/layers/open=
embedded-core/meta/lib/oeqa/runtime/cases/ptest.py", line 121, in do_ptestr=
unner
    self.fail(failmsg)
    ~~~~~~~~~^^^^^^^^^
AssertionError:
Failed ptests:
{'python3': ['test_callback_too_many_args',
             'test_lru_recursion',
             'test_max_level',
             'test_deep_nested_struct_frozendict',
             'test_deep_nested_struct_frozenset',
             'test_deep_nested_struct_set',
             'python3']}

WARNING: core-image-ptest-python3-jinja2-1.0-r0 do_testimage: There were fa=
iling ptests.
Traceback (most recent call last):
  File "/srv/pokybuild/yocto-worker/qemux86-64-musl-ptest/build/layers/open=
embedded-core/meta/lib/oeqa/runtime/cases/ptest.py", line 27, in test_ptest=
runner_expectfail
    self.do_ptestrunner()
    ~~~~~~~~~~~~~~~~~~~^^
  File "/srv/pokybuild/yocto-worker/qemux86-64-musl-ptest/build/layers/open=
embedded-core/meta/lib/oeqa/runtime/cases/ptest.py", line 121, in do_ptestr=
unner
    self.fail(failmsg)
    ~~~~~~~~~^^^^^^^^^
AssertionError:=20
Failed ptests:
{'python3-jinja2': ['tests/test_core_tags.py:TestIfCondition.test_elif_deep=
']}

https://autobuilder.yoctoproject.org/valkyrie/#/builders/110/builds/1729
https://autobuilder.yoctoproject.org/valkyrie/#/builders/109/builds/1713

Can you have a look at these failure?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

