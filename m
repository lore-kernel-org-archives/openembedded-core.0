Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14925.1797004299768716936
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 07:51:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=G4KvxI7x;
 spf=pass (domain: smile.fr, ip: 209.85.221.48, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so688711f8f.0
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 07:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797004298; x=1797609098; darn=lists.openembedded.org;
        h=in-reply-to:references:subject:to:from:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7BWWtUluxJb/ekEB65IVh9PNBqj7bba2LUcXvaaU/Lk=;
        b=G4KvxI7x68jfBq89iakQfriCin8zKXadzIb1Crkc3eEKYXJZLIApATeq5mx1o+87xA
         cYEL1nPnbXJhfbDXZ8QUxJm8TT7zyjhi7XO9CaVHvrrAKPeDgCP2aU66/1HP0jspWF5h
         +VAORjlrPPc4YjjVHLOunRusWkVnUesEyczzzuJkySsMMGomGep0Gpv3ALhc+Tr0T4to
         SeoFyFv0w+HvR0Z/9i0l2Uj70y5IXke4ezzj75fOEl0zZ1pOXOtZOTWEX3cjFztE1Wlp
         Ho8PQx3zOVCp+6S//xmq09Fw8ctk+QqY9oxlRILtg7cBwrEs+u8NI9eE7pMuyKGeXlq+
         MVmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004298; x=1797609098;
        h=in-reply-to:references:subject:to:from:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7BWWtUluxJb/ekEB65IVh9PNBqj7bba2LUcXvaaU/Lk=;
        b=tc+7CaSa24+V4MLnBiDc/Xlj2sapsIbuV1jqn6HkpEgbfCeVbJXeuh5UmTW703abqO
         7XYmlQoFwBSNb7sa1pRDL7TPHqT5bNbviinqlTQONzb+iQqQeqCRLxnC0NXiX4UbwuGX
         Kks32B498FHI+YPeqiYVvL3NwBSffi6DC/khFoVZMR3t0b2F0J+EFSwDdo2tOcW/vl6u
         ZHMExHZLF6rzP4VpokVkEr7sW0h0QKKDuBQtm0ve09VnR4XbLyhoyrHcZ3eoE7ub3/Hg
         cd8Rutqe9OeUW7YVUdvMhDZB1JQQnpTGsvh5L4XJYkATYDTmuEJ5TdlLbkfW46Ktazws
         IHwA==
X-Forwarded-Encrypted: i=1; AL+hErGDf3NHLz0perP/BffiMMjdWTgrZaWoogWSQ3CA99z6A71gSUN/OZ01SBDS2UKl0Iffg7s1tUo/sjR/2mI0TeypLw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGLEm00QUkEJzaxnPsSPM0B2X82mAtLyTKJQdKdQFsf3Egot1WJ
	iRPg0JQ22zh6lMVv0qgVe7jTMZvHZ1PG3EZJekWTw17ufUEOgcb+ZcYxtRz4FtoqdwQ=
X-Gm-Gg: AZFdTZeVwub6zqzFcykdKWfgMgKD23mOzu96UAQnK6eyqkeS/RW6W9cSmDylS13vdaD
	egG6TJbYuWVC/DgwLzti9X1w6ejODv+CTUqCI/HumIEY/4sPhsxEAEUaGYbpD+HVWHnzS4/uGcd
	VY9KUgRWRy2Homd8jGzMyQh7qx5ig6vKYlIGsctpKq2vulTknPS5pv1v3O0VHDrgQ8eQ9rxsnrm
	Lv5J9RLAwOOAVRbFZqIxvsG6sE8ggqcVqylY5BSJENwo5mAf7HqBVfGxe9ZUHOHIz/8Emz8Zdn2
	j7njfkyDYajDofSOL5d2UeIZD5/IWuruNHKaKCiewbawcusmvWv5DZBu4q52C3hIDNlDole0CEQ
	PuL2JbVDbCOYU9nM7wO1e+QbWvovt5k6/QZb0oekOKC6Lykp/FFRx+6j1K1/5zApYy9QIctduNt
	MQlySqhHT0oSISaeIiJf7qGXNwhcWbAX+Td7XXende689To/tpJXGLEfXbN/g//gRHEAu1ozyGq
	wiVHsEiYJGygjsfdSSAz9gDxOPZo4QJVM7OMZU9s8nOGKlZQwYU/bcEIIJ9DsiancTYehQ4Vk6X
	rMSJNHj5Ap8ud8Zc9wlgUNCBL6Ks20xahr6cCECspesX9YnXpXTGeRyQ1ty7yf2u+t5/raIklJO
	fkVkWtp1BUA+aq8He0vNrdiqKHVaU7XfYGwWoq0gXI02m7w0UMLnL6pHR/RM=
X-Received: by 2002:a05:6000:4509:b0:4b7:7db4:2cd8 with SMTP id ffacd0b85a97d-4e33d82a1cemr3972246f8f.35.1797004298094;
        Fri, 11 Dec 2026 07:51:38 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af751bsm6340843f8f.50.2026.12.11.07.51.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:51:37 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 16:51:37 +0100
Message-Id: <DNI0UXMQ8N4F.SH2MGGP70GEE@smile.fr>
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core][wrynose][PATCH 0/2] acl: upgrade and restore ptest
X-Mailer: aerc 0.20.0
References: <20261202064331.184073-1-dkelaiya@cisco.com>
In-Reply-To: <20261202064331.184073-1-dkelaiya@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 15:51:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252653

On Wed Dec 2, 2026 at 7:43 AM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHIPS=
 PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Upgrade ACL from 2.3.2 to 2.4.0 on Wrynose to address CVE-2026-54369 and
> CVE-2026-54370.
>
> This replaces the earlier three-patch CVE backport series [1] and
> requests an exception to the stable release policy [6], following the
> review [2].
>
> The policy limits stable backports to bug and security fixes already
> applied on master. Features are excluded, and generic recipe upgrades
> are unlikely to be accepted. An exception needs a strong reason, such as
> following the preferred upstream approach [6].
>
> ACL 2.4.0 adds APIs and changes CLI behavior, linkage and internal
> implementation alongside the security fixes. These changes go beyond
> isolated fix backports and need consideration as part of this exception.
>
> The original series adds 5,910 lines, including descriptor-relative
> APIs, compatibility helpers and a replacement directory walker. It
> already imports substantial parts of 2.4.0. Using the upstream release
> avoids maintaining that extensive downstream patch stack and provides a
> clearer baseline for review and future maintenance.
>
> Upstream identifies 2.4.0 as the fixed release and recommends upgrading
> even older distributions [4]. That recommendation and the extent of the
> required backport are the grounds for requesting this exception.
>
> Changelog and compatibility analysis for 2.3.2 to 2.4.0 [3][4]:
>
> - API additions: four new _at functions provide directory-relative ACL
>   operations and control over symlink following. The export list retains
>   existing versioned symbols and adds ACL_1.3. Existing pathname APIs
>   keep their symlink-following behavior, so upgrading alone does not
>   harden callers of those pathname APIs. New declarations can clash with
>   application helpers; the included GNU tar fix addresses that conflict.
>
> - CLI behavior: getfacl -R and setfacl -R now visit symlinked directory
>   arguments unless -P is used. With -P, command-line symlinks produce
>   ELOOP instead of being silently skipped. Scripts relying on the old
>   traversal or error behavior may need adjustment.
>
> - Restore behavior: setfacl --restore -P enables hardened directory
>   resolution and requires openat2 support. By default, builds with
>   openat2 support warn about restores without -P; scripts that treat
>   stderr output as failure may be affected. Unsupported AT_* fallback
>   paths can require /proc/self/fd, so systems without a mounted /proc
>   may see failures. The stronger restore resolution is opt-in.
>
> - Other behavior fixes: invalid numeric UIDs and GIDs are rejected more
>   strictly, errno handling and ACL-read retries change, and restore
>   handles leading whitespace in filenames correctly. Restore --test
>   stops changing permissions. Callers and scripts depending on the
>   former invalid-input, diagnostic or dry-run behavior may observe
>   differences.
>
> - Linkage: libacl no longer links directly to libattr. Downstream code
>   using libattr functions must link it explicitly. The recipe retains
>   its attr build dependency for headers.
>
> - Internal, test and documentation changes: helper symbols are renamed,
>   the private walker is replaced, and compiler issues and dead code are
>   cleaned up. The walker header remains private. Tests, manuals and
>   German translations are updated; diagnostic text may change.
>
> Use the OE-Core master upgrade [5], including the tar 1.35 helper rename
> needed by the new libacl declarations. Remove the existing UID-lookup
> and mixed-output test patches, whose fixes are included in 2.4.0.
>
> Patch 2 backports the accepted master ptest correction [7]. ACL 2.4.0
> renamed its tests from .test to .run, and test lists must be obtained
> from the generated Makefile. Update the runner and package installation
> accordingly, retaining the test exclusions from master. This restores
> actual test execution instead of reporting success with no tests
> installed.
>
> References:
>
> [1] https://patchwork.yoctoproject.org/project/oe-core/list/?series=3D528=
87&state=3D*
> [2] https://lists.openembedded.org/g/openembedded-core/message/250965
> [3] https://download.savannah.nongnu.org/releases/acl/acl-2.4.0.tar.gz
> [4] https://www.openwall.com/lists/oss-security/2026/06/29/1
> [5] https://git.openembedded.org/openembedded-core/commit/?id=3D2830d1319=
eec866947f4fa4a1ac16e2ea6584be5
> [6] https://docs.yoctoproject.org/6.0/ref-manual/release-process.html#sta=
ble-release-process
> [7] https://git.openembedded.org/openembedded-core/commit/?id=3Dac4adf697=
51680b1f1d33c61631c76e2cc446e42
>
> Alexander Kanavin (2):
>   acl: upgrade 2.3.2 -> 2.4.0
>   acl: restore ptest
>
>  ...0001-Avoid-acl_-prefix-for-functions.patch | 90 +++++++++++++++++++
>  meta/recipes-extended/tar/tar_1.35.bb         | 22 ++---
>  ...t_uid-fix-memory-wasting-loop-if-use.patch | 49 ----------
>  ...isc.test-Don-t-mix-stdout-and-stderr.patch | 35 --------
>  meta/recipes-support/attr/acl/run-ptest       |  2 +-
>  .../attr/{acl_2.3.2.bb =3D> acl_2.4.0.bb}       | 10 +--
>  6 files changed, 106 insertions(+), 102 deletions(-)
>  create mode 100644 meta/recipes-extended/tar/tar/0001-Avoid-acl_-prefix-=
for-functions.patch
>  delete mode 100644 meta/recipes-support/attr/acl/0001-libmisc-__acl_get_=
uid-fix-memory-wasting-loop-if-use.patch
>  delete mode 100644 meta/recipes-support/attr/acl/0001-test-misc.test-Don=
-t-mix-stdout-and-stderr.patch
>  rename meta/recipes-support/attr/{acl_2.3.2.bb =3D> acl_2.4.0.bb} (80%)

Hello,

Can you send a new version with the relevant part of this cover-letter
inserted into the upgrade commit so that this info is kept into the git
history?

Also, technically this is the v2 (please remember to tag these versions,
this help review)

Thanks!
--=20
Yoann Congal
Smile ECS

