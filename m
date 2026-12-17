Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20559.1797513930939905780
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 05:25:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=bHrRU4Wq;
 spf=pass (domain: gmail.com, ip: 209.85.167.50, mailfrom: martin.jansa@gmail.com)
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c565597922so222813e87.0
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 05:25:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513929; cv=none;
        d=google.com; s=arc-20260327;
        b=kB7GIrmsSSlsdM6V9TEoBjWHZmIEx5l1xqMhLGWdFX254PcmF5htZFL4NTH+y4bNML
         lwxvUR30jA3BuqdBQOwIwmuwnLzpNNabntMvlXjzqada6kXA0XDwbuKiIMPplgb2HtbY
         V3EZA5dP6TWpJ8NyWEEyLECBj5EGZtH5lwtP6GKw4XOXA+IpT/od7K/U7+8AAaEs6rvz
         9Exg41DuH81XFnklGrXYvl5F4VsKFUbJUZKOVv57/BWVAIm7PLNlhB7JnXqZ+2c4uWrY
         mTzOlymbOkVkLJJUMHu/DocwMGuHs6aWmDbDeUdB4yI6JHR+bDsKDa4m7mlaZ1Zw4Uo9
         CwdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eZfyAMpWWWch4e9oq37ig0AGsn4oGnml5Quh2kuRUNg=;
        fh=r2HniydW6rAF8eOyyIsBLfvKd1mq7Lta9RXtVye45zM=;
        b=fX6Ze8XKaeqdvUaohlYR/Cu8CLDuf5dbdfE7JDR2eG1jf3NLcQMtl2u93eYMIfmHzS
         re14mtP8VbWb6SeRCRPG7tfw48QkY/b2u4qL0HDTQKEngsRWyVpikX5Jpu8QaH4iCrlB
         RJuYVy4x/e+XIv40juhD7H0FTeFN8azzLXEG642VduQqMA8GTJhhR6+DSZXMtCgES548
         X4+u+/A6zGilu6GZgtVpZz70UgRXBmD+w53U6UG+7WYCMvdynxX3q0U4ORIyyeWYlTdI
         LCMpMBvZf2eQLoJrPFa7grcs6NmmiSDqlfFQJ0zOeQZyT+G/vGWeodxo04iC33024Xz6
         9TQQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513929; x=1798118729; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eZfyAMpWWWch4e9oq37ig0AGsn4oGnml5Quh2kuRUNg=;
        b=bHrRU4WqkdQk7qexPd9d8siuBq9WHrZbHIR9nm6huJMRAOTjCImpjdh71/4G9QMTal
         KsE63WlGlLKwgolOOnJczKCxAfiJREv/Eeysm+jPv7cMSEVwx08igi0PlactOF+OyZ8H
         GxMRZcMeV0AcL2clPYEQlLXiBuwPGrynfy0R04oDzReKBUcbCzr2gaz3/OcXL6mxP7iL
         AkKG7IFCbWmxPk+LzgZr4M6Po+y2hMIjZ5QJq1lVW1WuCEv4oodNRIksb4/BI70jJsoY
         5ShCHwUltZ+EpoZJYwkrRuXcp+57+SkswCGCH/AkDFLOdhG6BM1zXPREh8tyAX/W96My
         F40A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513929; x=1798118729;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZfyAMpWWWch4e9oq37ig0AGsn4oGnml5Quh2kuRUNg=;
        b=VKuxFdBfHKMSxgB6ajk3MukppsghD9SYN3+SMBqKZ+yV+vC+SgufeMnfo92unbPpkN
         ANnxOK3/7Zo/6FjK38k6q4WjXYlVnTrOvDGDAxCl395AgOPn1KAIfjbKn9ppeuG92trO
         MIkb7bLATMKc4P8o83LaL8gVXQCbTFmXDBFFyT9hw6oG5gxC5Mp1oNblOwN1Kk2c34tP
         ktE9XLkXlYz3v4B4XrbidBXLmm/GoujQ6aTzUscGgR1BO3UcJbgvhc0knp+8qBaK+awf
         Q1qlW+hAvK3lOzmHkh8gN4zau/ogkUtmmvVqypdiQYzVxsFgP12W95ENho33CEiLeuVA
         OcMg==
X-Gm-Message-State: AB4q+uGX7i8yoplbUC4CJFZb7H7nJ11nBur38K3lzl5kovlgi23n8Udx
	kLpoGFZBpRYzI05zpOYYTlDqNyYHXXWP5m/nTtpXTqo74QVxQT/h2upQZb0ohDCLK8k1cfRZgC5
	FyDud0zbqZt/9dz+Cvz2itQJmas0ycJ8uPrnoe/g=
X-Gm-Gg: AZFdTZfE7m8Z55MtzKt6zrdvWIdqweFHbN4QC2Kc4EnolYrO4nRrCldnXbGnhM0kIgS
	ehnEoxxRv4lD58A07ceckvDEA4rND5k2KO1vHtw9BbtBmBsJhyXPVaoQKZrZ1VfnZCm1KRgvrCm
	pOHs6vSj8syL/emj/pwB7JorLAJk7i2jfEndd7EsxuM8MxM1y0HZLsQf+MHs0hoAzTlHV1lMEPz
	zKRvYzjacYIU2aNZvQwXsZCDU78lz+1ruSG2Uod/IUk8dn797IqfLz0XSuTlOkQ3BROOTcem1to
	YeFwPviglMDRJnF8PejdUVEah6iiyWLlD4JTSw2E6zEma+L/TtTvRt8nBSYSVmWLaIH/qwxeX9U
	VpRsiouvn+zFfQX2xrTMZiqnm0qiXPb8Wo49R+LfvBK3MKa1uFYe7K0u/QiQtvNOHyq4QOwXPVH
	oQBK8hB88AK1UelRpOGgovGNtSEdDp5rMdWPBPuBsm
X-Received: by 2002:a05:6512:10ca:b0:5c3:9f01:ec6c with SMTP id
 2adb3069b0e04-5c55ad8b61amr542386e87.18.1797513927373; Thu, 17 Dec 2026
 05:25:27 -0800 (PST)
MIME-Version: 1.0
References: <20261130011401.68860-1-tim.orling@konsulko.com>
 <20261130172147.791861-1-tim.orling@konsulko.com> <20261130172147.791861-9-tim.orling@konsulko.com>
In-Reply-To: <20261130172147.791861-9-tim.orling@konsulko.com>
From: Martin Jansa <martin.jansa@gmail.com>
Date: Thu, 17 Dec 2026 14:25:13 +0100
X-Gm-Features: Aa3M54o0O_kpPHsGremZrG-Fop47RhODtfvlRJ22EMhFxucwo5C72Egdo434i6Q
Message-ID: <CA+chaQcRWm_iJs-0Pm_2ioxyMZ1MZ6Q2UwoWAU2abdXeQmT_jg@mail.gmail.com>
Subject: Re: [OE-core] [PATCH v2 8/8] perl: generate perl-rdepends.txt with perl.req
To: tim.orling@konsulko.com
Cc: openembedded-core@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:25:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253199

Just FYI.

With this change and
PACKAGECONFIG:remove =3D "gdbm"
in a bbappend, I'm seeing:
ERROR: perl-5.44.0-r0 do_package_qa: QA Issue:
perl-module-memoize-ndbm-file rdepends on perl-module-ndbm-file, but
it isn't a build dependency? [build-deps]

I'll check later what the root cause is (I guess ndbm-file isn't
created without gdbm support, but memoize-ndbm-file is), in worst case
I'll just reset RDEPENDS:perl-module-memoize-ndbm-file in the same
bbappend to avoid this.

buildhistory-diff confirms ndbm-file and gdbm-file modules being added
after deleting that PACKAGECONFIG:remove.

packages/cortexa72-oe-linux/perl: PACKAGES: added
"perl-module-ndbm-file perl-module-gdbm-file"
packages/cortexa72-oe-linux/perl/perl-dbg: RRECOMMENDS: added
"gdbm-dbg gdbm-compat-dbg"
packages/cortexa72-oe-linux/perl/perl-dev: RRECOMMENDS: added
"gdbm-compat-dev gdbm-dev perl-module-gdbm-file-dev"
packages/cortexa72-oe-linux/perl/perl-doc: FILELIST: added
"/usr/share/man/man3/NDBM_File.3 /usr/share/man/man3/GDBM_File.3"
packages/cortexa72-oe-linux/perl/perl-modules: RDEPENDS: added
"perl-module-ndbm-file perl-module-gdbm-file"
Changes to packages/cortexa72-oe-linux/perl (sysroot):
  /usr/lib/perl5/5.44.0/aarch64-linux/auto/GDBM_File was added
  /usr/lib/perl5/5.44.0/aarch64-linux/auto/GDBM_File/GDBM_File.so was added
  /usr/lib/perl5/5.44.0/aarch64-linux/auto/NDBM_File was added
  /usr/lib/perl5/5.44.0/aarch64-linux/auto/NDBM_File/NDBM_File.so was added
  /usr/lib/perl5/5.44.0/aarch64-linux/GDBM_File.pm was added
  /usr/lib/perl5/5.44.0/aarch64-linux/NDBM_File.pm was added
Changes to packages/x86_64-linux/perl-native (sysroot):
  /usr/lib/perl5/5.44.0/x86_64-linux/auto/GDBM_File was added
  /usr/lib/perl5/5.44.0/x86_64-linux/auto/GDBM_File/GDBM_File.so was added
  /usr/lib/perl5/5.44.0/x86_64-linux/auto/NDBM_File was added
  /usr/lib/perl5/5.44.0/x86_64-linux/auto/NDBM_File/NDBM_File.so was added
  /usr/lib/perl5/5.44.0/x86_64-linux/GDBM_File.pm was added
  /usr/lib/perl5/5.44.0/x86_64-linux/NDBM_File.pm was added

Cheers,


On Mon, Nov 30, 2026 at 6:22=E2=80=AFPM Tim Orling via openembedded-core
<tim.orling=3Dkonsulko.com@lists.openembedded.org> wrote:
>
> The egrep/sed pipeline in do_create_rdepends_inc missed many module
> dependencies and needed a growing exclusion list, so most perl-module
> packages lacked e.g. Carp, Scalar::Util and File::Spec [YOCTO #13376].
> Rewrite it as a python task which maps modules to packages by file path
> and perl.prov and takes requirements from perl.req, including indented
> requires, which in perl are mostly lazy loads. Modules shipped in perl
> itself (strict, warnings, ...) are no longer listed, as every module
> package already depends on perl.
>
> This adds 771 dependencies and drops 20; five of the dropped ones are
> real but not detected by perl.req (e.g. "use autouse Cwd") and move to
> the manual preamble. Tested on qemux86-64: with only oe-core in pkgdata,
> perl-rdeps warnings for perl drop from 344 to 1 (perl-misc).
>
> AI-Generated: Uses Claude Code (Claude Opus 5.5)
> Signed-off-by: Tim Orling <tim.orling@konsulko.com>
> ---
>  .../perl/files/perl-rdepends.txt              | 2708 +++++++----------
>  meta/recipes-devtools/perl/perl_5.44.0.bb     |  110 +-
>  2 files changed, 1179 insertions(+), 1639 deletions(-)
>
> diff --git a/meta/recipes-devtools/perl/files/perl-rdepends.txt b/meta/re=
cipes-devtools/perl/files/perl-rdepends.txt
> index de383d5ccc..af4ad229a9 100644
> --- a/meta/recipes-devtools/perl/files/perl-rdepends.txt
> +++ b/meta/recipes-devtools/perl/files/perl-rdepends.txt
> @@ -1,230 +1,193 @@
>
>  # Some additional dependencies that the above doesn't manage to figure o=
ut
> -RDEPENDS:perl-module-file-path +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-file-spec +=3D "perl-module-file-spec-unix"
>  RDEPENDS:perl-module-file-spec +=3D "perl-module-constant"
> -RDEPENDS:perl-module-scalar-util +=3D "perl-module-list-util"
> -RDEPENDS:perl-module-file-temp +=3D "perl-module-scalar-util"
> -RDEPENDS:perl-module-file-temp +=3D "perl-module-file-spec"
> -RDEPENDS:perl-module-io-file +=3D "perl-module-symbol"
> -RDEPENDS:perl-module-io-file +=3D "perl-module-carp"
>  RDEPENDS:perl-module-math-bigint +=3D "perl-module-math-bigint-calc"
>  RDEPENDS:perl-module-test-builder +=3D "perl-module-list-util"
> -RDEPENDS:perl-module-test-builder +=3D "perl-module-scalar-util"
> -RDEPENDS:perl-module-test-builder-formatter +=3D "perl-module-test2-form=
atter-tap"
>  RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-fail"
>  RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-pass"
>  RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-v2"
> -RDEPENDS:perl-module-test2-formatter-tap +=3D "perl-module-test2-formatt=
er"
>  RDEPENDS:perl-module-thread-queue +=3D "perl-module-attributes"
>  RDEPENDS:perl-module-overload +=3D "perl-module-overloading"
> +RDEPENDS:perl-module-app-cpan +=3D "perl-module-cwd"
> +RDEPENDS:perl-module-extutils-constant-xs +=3D "perl-module-extutils-con=
stant"
> +RDEPENDS:perl-module-extutils-mm-any +=3D "perl-module-autosplit"
> +RDEPENDS:perl-module-math-bigrat +=3D "perl-module-math-bigint"
> +RDEPENDS:perl-module-sys-syslog +=3D "perl-module-sys-hostname"
>
> -# Generated depends list beyond this line
> -RDEPENDS:perl-module-anydbm-file +=3D "perl-module-strict"
> -RDEPENDS:perl-module-anydbm-file +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-app-cpan +=3D "perl-module-config"
> +# Generated depends list beyond this line (bitbake perl -c create_rdepen=
ds_inc)
> +RDEPENDS:perl-module--charnames +=3D "perl-module-bytes"
> +RDEPENDS:perl-module--charnames +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module--charnames +=3D "perl-module-re"
> +RDEPENDS:perl-module--charnames +=3D "perl-module-unicore"
> +RDEPENDS:perl-module-app-cpan +=3D "perl-module-autouse"
>  RDEPENDS:perl-module-app-cpan +=3D "perl-module-constant"
>  RDEPENDS:perl-module-app-cpan +=3D "perl-module-cpan"
> -RDEPENDS:perl-module-app-cpan +=3D "perl-module-cwd"
>  RDEPENDS:perl-module-app-cpan +=3D "perl-module-data-dumper"
>  RDEPENDS:perl-module-app-cpan +=3D "perl-module-file-basename"
>  RDEPENDS:perl-module-app-cpan +=3D "perl-module-file-find"
> +RDEPENDS:perl-module-app-cpan +=3D "perl-module-file-spec-functions"
>  RDEPENDS:perl-module-app-cpan +=3D "perl-module-getopt-std"
>  RDEPENDS:perl-module-app-cpan +=3D "perl-module-if"
>  RDEPENDS:perl-module-app-cpan +=3D "perl-module-net-ping"
> -RDEPENDS:perl-module-app-cpan +=3D "perl-module-strict"
>  RDEPENDS:perl-module-app-cpan +=3D "perl-module-user-pwent"
> -RDEPENDS:perl-module-app-cpan +=3D "perl-module-vars"
> -RDEPENDS:perl-module-app-cpan +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-app-prove +=3D "perl-module-app-prove-state"
>  RDEPENDS:perl-module-app-prove +=3D "perl-module-base"
> +RDEPENDS:perl-module-app-prove +=3D "perl-module-carp"
>  RDEPENDS:perl-module-app-prove +=3D "perl-module-constant"
> +RDEPENDS:perl-module-app-prove +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-app-prove +=3D "perl-module-getopt-long"
> -RDEPENDS:perl-module-app-prove +=3D "perl-module-strict"
>  RDEPENDS:perl-module-app-prove +=3D "perl-module-tap-harness"
>  RDEPENDS:perl-module-app-prove +=3D "perl-module-tap-harness-env"
> +RDEPENDS:perl-module-app-prove +=3D "perl-module-tap-object"
>  RDEPENDS:perl-module-app-prove +=3D "perl-module-text-parsewords"
> -RDEPENDS:perl-module-app-prove +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-app-prove-state +=3D "perl-module-app-prove-state-r=
esult"
>  RDEPENDS:perl-module-app-prove-state +=3D "perl-module-base"
> +RDEPENDS:perl-module-app-prove-state +=3D "perl-module-carp"
>  RDEPENDS:perl-module-app-prove-state +=3D "perl-module-constant"
>  RDEPENDS:perl-module-app-prove-state +=3D "perl-module-file-find"
> -RDEPENDS:perl-module-app-prove-state +=3D "perl-module-strict"
> +RDEPENDS:perl-module-app-prove-state +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-app-prove-state +=3D "perl-module-tap-base"
>  RDEPENDS:perl-module-app-prove-state +=3D "perl-module-tap-parser-yamlis=
h-reader"
>  RDEPENDS:perl-module-app-prove-state +=3D "perl-module-tap-parser-yamlis=
h-writer"
> -RDEPENDS:perl-module-app-prove-state +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-app-prove-state-result +=3D "perl-module-app-prove-=
state-result-test"
> +RDEPENDS:perl-module-app-prove-state-result +=3D "perl-module-carp"
>  RDEPENDS:perl-module-app-prove-state-result +=3D "perl-module-constant"
> -RDEPENDS:perl-module-app-prove-state-result +=3D "perl-module-strict"
> -RDEPENDS:perl-module-app-prove-state-result +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-app-prove-state-result-test +=3D "perl-module-stric=
t"
> -RDEPENDS:perl-module-app-prove-state-result-test +=3D "perl-module-warni=
ngs"
> +RDEPENDS:perl-module-archive-tar +=3D "perl-module-archive-tar-constant"
> +RDEPENDS:perl-module-archive-tar +=3D "perl-module-archive-tar-file"
> +RDEPENDS:perl-module-archive-tar +=3D "perl-module-carp"
> +RDEPENDS:perl-module-archive-tar +=3D "perl-module-cwd"
> +RDEPENDS:perl-module-archive-tar +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-archive-tar +=3D "perl-module-file-path"
> +RDEPENDS:perl-module-archive-tar +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-archive-tar +=3D "perl-module-file-spec-unix"
> +RDEPENDS:perl-module-archive-tar +=3D "perl-module-io-file"
> +RDEPENDS:perl-module-archive-tar +=3D "perl-module-io-zlib"
>  RDEPENDS:perl-module-archive-tar-constant +=3D "perl-module-constant"
>  RDEPENDS:perl-module-archive-tar-constant +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-archive-tar-constant +=3D "perl-module-io-compress-=
bzip2"
> -RDEPENDS:perl-module-archive-tar-constant +=3D "perl-module-strict"
>  RDEPENDS:perl-module-archive-tar-constant +=3D "perl-module-time-local"
> -RDEPENDS:perl-module-archive-tar-constant +=3D "perl-module-vars"
> -RDEPENDS:perl-module-archive-tar-constant +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-archive-tar-file +=3D "perl-module-archive-tar"
>  RDEPENDS:perl-module-archive-tar-file +=3D "perl-module-archive-tar-cons=
tant"
> +RDEPENDS:perl-module-archive-tar-file +=3D "perl-module-carp"
>  RDEPENDS:perl-module-archive-tar-file +=3D "perl-module-file-basename"
> +RDEPENDS:perl-module-archive-tar-file +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-archive-tar-file +=3D "perl-module-file-spec-unix"
>  RDEPENDS:perl-module-archive-tar-file +=3D "perl-module-io-file"
> -RDEPENDS:perl-module-archive-tar-file +=3D "perl-module-strict"
> -RDEPENDS:perl-module-archive-tar-file +=3D "perl-module-vars"
> -RDEPENDS:perl-module-archive-tar +=3D "perl-module-archive-tar-constant"
> -RDEPENDS:perl-module-archive-tar +=3D "perl-module-archive-tar-file"
> -RDEPENDS:perl-module-archive-tar +=3D "perl-module-config"
> -RDEPENDS:perl-module-archive-tar +=3D "perl-module-cwd"
> -RDEPENDS:perl-module-archive-tar +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-archive-tar +=3D "perl-module-file-path"
> -RDEPENDS:perl-module-archive-tar +=3D "perl-module-io-file"
> -RDEPENDS:perl-module-archive-tar +=3D "perl-module-io-zlib"
> -RDEPENDS:perl-module-archive-tar +=3D "perl-module-strict"
> -RDEPENDS:perl-module-archive-tar +=3D "perl-module-vars"
> -RDEPENDS:perl-module-attribute-handlers +=3D "perl-module-strict"
> -RDEPENDS:perl-module-attribute-handlers +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-attribute-handlers +=3D "perl-module-carp"
> +RDEPENDS:perl-module-attributes +=3D "perl-module-carp"
>  RDEPENDS:perl-module-attributes +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-attributes +=3D "perl-module-strict"
> -RDEPENDS:perl-module-attributes +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-attributes +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-autodie +=3D "perl-module-carp"
> +RDEPENDS:perl-module-autodie +=3D "perl-module-constant"
> +RDEPENDS:perl-module-autodie +=3D "perl-module-fatal"
> +RDEPENDS:perl-module-autodie +=3D "perl-module-lib"
> +RDEPENDS:perl-module-autodie +=3D "perl-module-parent"
> +RDEPENDS:perl-module-autodie-exception +=3D "perl-module-carp"
>  RDEPENDS:perl-module-autodie-exception +=3D "perl-module-constant"
>  RDEPENDS:perl-module-autodie-exception +=3D "perl-module-fatal"
>  RDEPENDS:perl-module-autodie-exception +=3D "perl-module-fcntl"
>  RDEPENDS:perl-module-autodie-exception +=3D "perl-module-overload"
> -RDEPENDS:perl-module-autodie-exception +=3D "perl-module-strict"
> -RDEPENDS:perl-module-autodie-exception +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-autodie-exception +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-autodie-exception-system +=3D "perl-module-autodie-=
exception"
> +RDEPENDS:perl-module-autodie-exception-system +=3D "perl-module-carp"
>  RDEPENDS:perl-module-autodie-exception-system +=3D "perl-module-parent"
> -RDEPENDS:perl-module-autodie-exception-system +=3D "perl-module-strict"
> -RDEPENDS:perl-module-autodie-exception-system +=3D "perl-module-warnings=
"
>  RDEPENDS:perl-module-autodie-hints +=3D "perl-module-b"
> +RDEPENDS:perl-module-autodie-hints +=3D "perl-module-carp"
>  RDEPENDS:perl-module-autodie-hints +=3D "perl-module-constant"
> -RDEPENDS:perl-module-autodie-hints +=3D "perl-module-strict"
> -RDEPENDS:perl-module-autodie-hints +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-autodie +=3D "perl-module-constant"
> -RDEPENDS:perl-module-autodie +=3D "perl-module-lib"
> -RDEPENDS:perl-module-autodie +=3D "perl-module-parent"
> -RDEPENDS:perl-module-autodie +=3D "perl-module-strict"
> -RDEPENDS:perl-module-autodie +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-autodie-scope-guard +=3D "perl-module-strict"
> -RDEPENDS:perl-module-autodie-scope-guard +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-autodie-scope-guardstack +=3D "perl-module-autodie-=
scope-guard"
> -RDEPENDS:perl-module-autodie-scope-guardstack +=3D "perl-module-strict"
> -RDEPENDS:perl-module-autodie-scope-guardstack +=3D "perl-module-warnings=
"
> -RDEPENDS:perl-module-autodie-skip +=3D "perl-module-strict"
> -RDEPENDS:perl-module-autodie-skip +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-autodie-util +=3D "perl-module-autodie-scope-guards=
tack"
>  RDEPENDS:perl-module-autodie-util +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-autodie-util +=3D "perl-module-strict"
> -RDEPENDS:perl-module-autodie-util +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-autoloader +=3D "perl-module-strict"
> -RDEPENDS:perl-module-autosplit +=3D "perl-module-config"
> +RDEPENDS:perl-module-autoloader +=3D "perl-module-carp"
> +RDEPENDS:perl-module-autosplit +=3D "perl-module-carp"
>  RDEPENDS:perl-module-autosplit +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-autosplit +=3D "perl-module-file-basename"
>  RDEPENDS:perl-module-autosplit +=3D "perl-module-file-path"
> -RDEPENDS:perl-module-autosplit +=3D "perl-module-strict"
> -RDEPENDS:perl-module-base +=3D "perl-module-strict"
> +RDEPENDS:perl-module-autosplit +=3D "perl-module-file-spec-functions"
> +RDEPENDS:perl-module-autouse +=3D "perl-module-carp"
> +RDEPENDS:perl-module-b +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-b +=3D "perl-module-xsloader"
>  RDEPENDS:perl-module-b-concise +=3D "perl-module-b"
>  RDEPENDS:perl-module-b-concise +=3D "perl-module-b-op-private"
> -RDEPENDS:perl-module-b-concise +=3D "perl-module-config"
> +RDEPENDS:perl-module-b-concise +=3D "perl-module-carp"
>  RDEPENDS:perl-module-b-concise +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-b-concise +=3D "perl-module-feature"
> -RDEPENDS:perl-module-b-concise +=3D "perl-module-strict"
> -RDEPENDS:perl-module-b-concise +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-b-deparse +=3D "perl-module-b"
> +RDEPENDS:perl-module-b-deparse +=3D "perl-module-builtin"
> +RDEPENDS:perl-module-b-deparse +=3D "perl-module-carp"
> +RDEPENDS:perl-module-b-deparse +=3D "perl-module-data-dumper"
> +RDEPENDS:perl-module-b-deparse +=3D "perl-module-feature"
> +RDEPENDS:perl-module-b-deparse +=3D "perl-module-if"
> +RDEPENDS:perl-module-b-deparse +=3D "perl-module-re"
> +RDEPENDS:perl-module-b-showlex +=3D "perl-module-b"
> +RDEPENDS:perl-module-b-showlex +=3D "perl-module-b-concise"
> +RDEPENDS:perl-module-b-showlex +=3D "perl-module-b-terse"
> +RDEPENDS:perl-module-b-terse +=3D "perl-module-b"
> +RDEPENDS:perl-module-b-terse +=3D "perl-module-b-concise"
> +RDEPENDS:perl-module-b-terse +=3D "perl-module-carp"
> +RDEPENDS:perl-module-b-xref +=3D "perl-module-b"
> +RDEPENDS:perl-module-base +=3D "perl-module-carp"
> +RDEPENDS:perl-module-benchmark +=3D "perl-module-carp"
>  RDEPENDS:perl-module-benchmark +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-benchmark +=3D "perl-module-strict"
> +RDEPENDS:perl-module-bigfloat +=3D "perl-module-carp"
>  RDEPENDS:perl-module-bigfloat +=3D "perl-module-constant"
>  RDEPENDS:perl-module-bigfloat +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-bigfloat +=3D "perl-module-overload"
> -RDEPENDS:perl-module-bigfloat +=3D "perl-module-strict"
> -RDEPENDS:perl-module-bigfloat +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-bigint +=3D "perl-module-carp"
>  RDEPENDS:perl-module-bigint +=3D "perl-module-constant"
>  RDEPENDS:perl-module-bigint +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-bigint +=3D "perl-module-overload"
> -RDEPENDS:perl-module-bigint +=3D "perl-module-strict"
> -RDEPENDS:perl-module-bigint +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-bignum +=3D "perl-module-carp"
>  RDEPENDS:perl-module-bignum +=3D "perl-module-constant"
>  RDEPENDS:perl-module-bignum +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-bignum +=3D "perl-module-overload"
> -RDEPENDS:perl-module-bignum +=3D "perl-module-strict"
> -RDEPENDS:perl-module-bignum +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-bigrat +=3D "perl-module-carp"
>  RDEPENDS:perl-module-bigrat +=3D "perl-module-constant"
>  RDEPENDS:perl-module-bigrat +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-bigrat +=3D "perl-module-overload"
> -RDEPENDS:perl-module-bigrat +=3D "perl-module-strict"
> -RDEPENDS:perl-module-bigrat +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-blib +=3D "perl-module-cwd"
> -RDEPENDS:perl-module-b +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-b +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-b-showlex +=3D "perl-module-b"
> -RDEPENDS:perl-module-b-showlex +=3D "perl-module-b-concise"
> -RDEPENDS:perl-module-b-showlex +=3D "perl-module-b-terse"
> -RDEPENDS:perl-module-b-showlex +=3D "perl-module-strict"
> -RDEPENDS:perl-module-b-terse +=3D "perl-module-b"
> -RDEPENDS:perl-module-b-terse +=3D "perl-module-b-concise"
> -RDEPENDS:perl-module-b-terse +=3D "perl-module-strict"
> -RDEPENDS:perl-module-builtin +=3D "perl-module-strict"
> -RDEPENDS:perl-module-builtin +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-b-xref +=3D "perl-module-b"
> -RDEPENDS:perl-module-b-xref +=3D "perl-module-config"
> -RDEPENDS:perl-module-b-xref +=3D "perl-module-strict"
> -RDEPENDS:perl-module--charnames +=3D "perl-module-bytes"
> -RDEPENDS:perl-module-charnames +=3D "perl-module-bytes"
> +RDEPENDS:perl-module-blib +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-carp +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-carp-heavy +=3D "perl-module-carp"
>  RDEPENDS:perl-module-charnames +=3D "perl-module--charnames"
> -RDEPENDS:perl-module--charnames +=3D "perl-module-re"
> +RDEPENDS:perl-module-charnames +=3D "perl-module-bytes"
>  RDEPENDS:perl-module-charnames +=3D "perl-module-re"
> -RDEPENDS:perl-module--charnames +=3D "perl-module-strict"
> -RDEPENDS:perl-module-charnames +=3D "perl-module-strict"
> -RDEPENDS:perl-module--charnames +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-charnames +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-class-struct +=3D "perl-module-carp"
>  RDEPENDS:perl-module-class-struct +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-class-struct +=3D "perl-module-strict"
> -RDEPENDS:perl-module-class-struct +=3D "perl-module-warnings-register"
> -RDEPENDS:perl-module-compress-raw-bzip2 +=3D "perl-module-bytes "
> +RDEPENDS:perl-module-compress-raw-bzip2 +=3D "perl-module-bytes"
> +RDEPENDS:perl-module-compress-raw-bzip2 +=3D "perl-module-carp"
>  RDEPENDS:perl-module-compress-raw-bzip2 +=3D "perl-module-constant"
>  RDEPENDS:perl-module-compress-raw-bzip2 +=3D "perl-module-dynaloader"
>  RDEPENDS:perl-module-compress-raw-bzip2 +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-compress-raw-bzip2 +=3D "perl-module-strict "
> -RDEPENDS:perl-module-compress-raw-bzip2 +=3D "perl-module-warnings "
>  RDEPENDS:perl-module-compress-raw-bzip2 +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-compress-raw-zlib +=3D "perl-module-bytes "
> +RDEPENDS:perl-module-compress-raw-zlib +=3D "perl-module-bytes"
> +RDEPENDS:perl-module-compress-raw-zlib +=3D "perl-module-carp"
>  RDEPENDS:perl-module-compress-raw-zlib +=3D "perl-module-constant"
>  RDEPENDS:perl-module-compress-raw-zlib +=3D "perl-module-dynaloader"
>  RDEPENDS:perl-module-compress-raw-zlib +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-compress-raw-zlib +=3D "perl-module-strict "
> -RDEPENDS:perl-module-compress-raw-zlib +=3D "perl-module-warnings "
>  RDEPENDS:perl-module-compress-raw-zlib +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-compress-zlib +=3D "perl-module-bytes "
> +RDEPENDS:perl-module-compress-zlib +=3D "perl-module-bytes"
> +RDEPENDS:perl-module-compress-zlib +=3D "perl-module-carp"
>  RDEPENDS:perl-module-compress-zlib +=3D "perl-module-compress-raw-zlib"
>  RDEPENDS:perl-module-compress-zlib +=3D "perl-module-constant"
>  RDEPENDS:perl-module-compress-zlib +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-compress-zlib +=3D "perl-module-io-compress-base-co=
mmon"
>  RDEPENDS:perl-module-compress-zlib +=3D "perl-module-io-compress-gzip"
>  RDEPENDS:perl-module-compress-zlib +=3D "perl-module-io-compress-gzip-co=
nstants"
> -RDEPENDS:perl-module-compress-zlib +=3D "perl-module-io-handle "
> +RDEPENDS:perl-module-compress-zlib +=3D "perl-module-io-handle"
>  RDEPENDS:perl-module-compress-zlib +=3D "perl-module-io-uncompress-gunzi=
p"
> -RDEPENDS:perl-module-compress-zlib +=3D "perl-module-strict "
> -RDEPENDS:perl-module-compress-zlib +=3D "perl-module-warnings "
> -RDEPENDS:perl-module-config-extensions +=3D "perl-module-config"
> +RDEPENDS:perl-module-compress-zlib +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-config-extensions +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-config-extensions +=3D "perl-module-strict"
> -RDEPENDS:perl-module-config-perl-v +=3D "perl-module-config"
>  RDEPENDS:perl-module-config-perl-v +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-config-perl-v +=3D "perl-module-strict"
> -RDEPENDS:perl-module-config-perl-v +=3D "perl-module-vars"
> -RDEPENDS:perl-module-config-perl-v +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-constant +=3D "perl-module-strict"
> -RDEPENDS:perl-module-constant +=3D "perl-module-warnings-register"
> +RDEPENDS:perl-module-constant +=3D "perl-module-carp"
>  RDEPENDS:perl-module-corelist +=3D "perl-module-list-util"
> -RDEPENDS:perl-module-corelist +=3D "perl-module-corelist"
> -RDEPENDS:perl-module-corelist +=3D "perl-module-strict"
>  RDEPENDS:perl-module-corelist +=3D "perl-module-version"
> -RDEPENDS:perl-module-corelist +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-b"
> -RDEPENDS:perl-module-cpan +=3D "perl-module-config"
> +RDEPENDS:perl-module-cpan +=3D "perl-module-carp"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-cwd"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-data-dumper"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-dirhandle"
> +RDEPENDS:perl-module-cpan +=3D "perl-module-dumpvalue"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-errno"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-extutils-makemaker"
> @@ -233,334 +196,238 @@ RDEPENDS:perl-module-cpan +=3D "perl-module-fcntl=
"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-file-basename"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-file-copy"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-file-find"
> -RDEPENDS:perl-module-cpan +=3D "perl-module-filehandle"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-file-path"
> +RDEPENDS:perl-module-cpan +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-cpan +=3D "perl-module-filehandle"
> +RDEPENDS:perl-module-cpan +=3D "perl-module-http-tiny"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-json-pp"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-lib"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-net-ping"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-overload"
> +RDEPENDS:perl-module-cpan +=3D "perl-module-parse-cpan-meta"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-posix"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-safe"
> -RDEPENDS:perl-module-cpan +=3D "perl-module-strict"
> +RDEPENDS:perl-module-cpan +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-sys-hostname"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-term-readline"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-text-parsewords"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-text-wrap"
>  RDEPENDS:perl-module-cpan +=3D "perl-module-time-local"
> -RDEPENDS:perl-module-cpan +=3D "perl-module-vars"
> -RDEPENDS:perl-module-cpan +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-cwd +=3D "perl-module-errno"
>  RDEPENDS:perl-module-cwd +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-cwd +=3D "perl-module-strict"
> +RDEPENDS:perl-module-cwd +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-cwd +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-data-dumper +=3D "perl-module-b-deparse"
> +RDEPENDS:perl-module-data-dumper +=3D "perl-module-carp"
>  RDEPENDS:perl-module-data-dumper +=3D "perl-module-constant"
>  RDEPENDS:perl-module-data-dumper +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-data-dumper +=3D "perl-module-strict"
> -RDEPENDS:perl-module-data-dumper +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-data-dumper +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-data-dumper +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-dbm-filter-compress +=3D "perl-module-strict"
> -RDEPENDS:perl-module-dbm-filter-compress +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-dbm-filter-encode +=3D "perl-module-strict"
> -RDEPENDS:perl-module-dbm-filter-encode +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-dbm-filter-int32 +=3D "perl-module-strict"
> -RDEPENDS:perl-module-dbm-filter-int32 +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-dbm-filter-null +=3D "perl-module-strict"
> -RDEPENDS:perl-module-dbm-filter-null +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-dbm-filter +=3D "perl-module-strict"
> -RDEPENDS:perl-module-dbm-filter +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-dbm-filter-utf8 +=3D "perl-module-strict"
> -RDEPENDS:perl-module-dbm-filter-utf8 +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-db +=3D "perl-module-strict"
> -RDEPENDS:perl-module-deprecate +=3D "perl-module-strict"
> -RDEPENDS:perl-module-deprecate +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-db +=3D "perl-module-meta-notation"
> +RDEPENDS:perl-module-dbm-filter +=3D "perl-module-carp"
> +RDEPENDS:perl-module-dbm-filter-compress +=3D "perl-module-carp"
> +RDEPENDS:perl-module-dbm-filter-encode +=3D "perl-module-carp"
> +RDEPENDS:perl-module-dbm-filter-utf8 +=3D "perl-module-carp"
> +RDEPENDS:perl-module-deprecate +=3D "perl-module-carp"
>  RDEPENDS:perl-module-devel-peek +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-devel-peek +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-devel-ppport +=3D "perl-module-file-find"
> -RDEPENDS:perl-module-devel-ppport +=3D "perl-module-getopt-long"
> -RDEPENDS:perl-module-devel-ppport +=3D "perl-module-strict"
> -RDEPENDS:perl-module-devel-ppport +=3D "perl-module-vars"
> +RDEPENDS:perl-module-devel-selfstubber +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-devel-selfstubber +=3D "perl-module-selfloader"
> -RDEPENDS:perl-module-diagnostics +=3D "perl-module-config"
> +RDEPENDS:perl-module-diagnostics +=3D "perl-module-carp"
>  RDEPENDS:perl-module-diagnostics +=3D "perl-module-getopt-std"
> -RDEPENDS:perl-module-diagnostics +=3D "perl-module-strict"
>  RDEPENDS:perl-module-diagnostics +=3D "perl-module-text-tabs"
> +RDEPENDS:perl-module-digest-base +=3D "perl-module-carp"
>  RDEPENDS:perl-module-digest-base +=3D "perl-module-mime-base64"
> -RDEPENDS:perl-module-digest-base +=3D "perl-module-strict"
> -RDEPENDS:perl-module-digest-base +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-digest-file +=3D "perl-module-carp"
>  RDEPENDS:perl-module-digest-file +=3D "perl-module-digest"
>  RDEPENDS:perl-module-digest-file +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-digest-file +=3D "perl-module-strict"
> -RDEPENDS:perl-module-digest-file +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-digest-md5 +=3D "perl-module-digest-base"
>  RDEPENDS:perl-module-digest-md5 +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-digest-md5 +=3D "perl-module-strict"
> -RDEPENDS:perl-module-digest-md5 +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-digest-md5 +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-digest +=3D "perl-module-strict"
> -RDEPENDS:perl-module-digest +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-digest-sha +=3D "perl-module-carp"
>  RDEPENDS:perl-module-digest-sha +=3D "perl-module-cwd"
>  RDEPENDS:perl-module-digest-sha +=3D "perl-module-digest-base"
>  RDEPENDS:perl-module-digest-sha +=3D "perl-module-dynaloader"
>  RDEPENDS:perl-module-digest-sha +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-digest-sha +=3D "perl-module-fcntl"
>  RDEPENDS:perl-module-digest-sha +=3D "perl-module-integer"
> -RDEPENDS:perl-module-digest-sha +=3D "perl-module-strict"
> -RDEPENDS:perl-module-digest-sha +=3D "perl-module-vars"
> -RDEPENDS:perl-module-digest-sha +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-digest-sha +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-dynaloader +=3D "perl-module-config"
> -RDEPENDS:perl-module-dynaloader +=3D "perl-module-strict"
> -RDEPENDS:perl-module-dynaloader +=3D "perl-module-vars"
> +RDEPENDS:perl-module-dirhandle +=3D "perl-module-carp"
> +RDEPENDS:perl-module-dirhandle +=3D "perl-module-symbol"
> +RDEPENDS:perl-module-dynaloader +=3D "perl-module-carp"
> +RDEPENDS:perl-module-encode +=3D "perl-module-bytes"
> +RDEPENDS:perl-module-encode +=3D "perl-module-carp"
> +RDEPENDS:perl-module-encode +=3D "perl-module-constant"
> +RDEPENDS:perl-module-encode +=3D "perl-module-encode-alias"
> +RDEPENDS:perl-module-encode +=3D "perl-module-encode-config"
> +RDEPENDS:perl-module-encode +=3D "perl-module-encode-encoding"
> +RDEPENDS:perl-module-encode +=3D "perl-module-encode-mime-name"
> +RDEPENDS:perl-module-encode +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-encode +=3D "perl-module-parent"
> +RDEPENDS:perl-module-encode +=3D "perl-module-storable"
> +RDEPENDS:perl-module-encode +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-encode-alias +=3D "perl-module-carp"
>  RDEPENDS:perl-module-encode-alias +=3D "perl-module-constant"
>  RDEPENDS:perl-module-encode-alias +=3D "perl-module-encode"
>  RDEPENDS:perl-module-encode-alias +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-encode-alias +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-alias +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-encode-byte +=3D "perl-module-encode"
> -RDEPENDS:perl-module-encode-byte +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-byte +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-encode-byte +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-encode-cjkconstants +=3D "perl-module-carp"
>  RDEPENDS:perl-module-encode-cjkconstants +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-encode-cjkconstants +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-cjkconstants +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-encode-cn-hz +=3D "perl-module-encode"
> -RDEPENDS:perl-module-encode-cn-hz +=3D "perl-module-parent"
> -RDEPENDS:perl-module-encode-cn-hz +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-cn-hz +=3D "perl-module-utf8"
> -RDEPENDS:perl-module-encode-cn-hz +=3D "perl-module-vars"
> -RDEPENDS:perl-module-encode-cn-hz +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-encode-cn +=3D "perl-module-encode"
>  RDEPENDS:perl-module-encode-cn +=3D "perl-module-encode-cn-hz"
> -RDEPENDS:perl-module-encode-cn +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-cn +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-encode-cn +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-encode-config +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-config +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-encode-cn-hz +=3D "perl-module-encode"
> +RDEPENDS:perl-module-encode-cn-hz +=3D "perl-module-encode-encoding"
> +RDEPENDS:perl-module-encode-cn-hz +=3D "perl-module-parent"
> +RDEPENDS:perl-module-encode-cn-hz +=3D "perl-module-utf8"
>  RDEPENDS:perl-module-encode-ebcdic +=3D "perl-module-encode"
> -RDEPENDS:perl-module-encode-ebcdic +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-ebcdic +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-encode-ebcdic +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-encode-encoder +=3D "perl-module-carp"
>  RDEPENDS:perl-module-encode-encoder +=3D "perl-module-constant"
>  RDEPENDS:perl-module-encode-encoder +=3D "perl-module-encode"
>  RDEPENDS:perl-module-encode-encoder +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-encode-encoder +=3D "perl-module-overload"
> -RDEPENDS:perl-module-encode-encoder +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-encoder +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-encode-encoding +=3D "perl-module-carp"
>  RDEPENDS:perl-module-encode-encoding +=3D "perl-module-constant"
>  RDEPENDS:perl-module-encode-encoding +=3D "perl-module-encode"
>  RDEPENDS:perl-module-encode-encoding +=3D "perl-module-encode-mime-name"
> -RDEPENDS:perl-module-encode-encoding +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-encoding +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-encode-gsm0338 +=3D "perl-module-carp"
>  RDEPENDS:perl-module-encode-gsm0338 +=3D "perl-module-encode"
> +RDEPENDS:perl-module-encode-gsm0338 +=3D "perl-module-encode-encoding"
>  RDEPENDS:perl-module-encode-gsm0338 +=3D "perl-module-parent"
> -RDEPENDS:perl-module-encode-gsm0338 +=3D "perl-module-strict"
>  RDEPENDS:perl-module-encode-gsm0338 +=3D "perl-module-utf8"
> -RDEPENDS:perl-module-encode-gsm0338 +=3D "perl-module-vars"
> -RDEPENDS:perl-module-encode-gsm0338 +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-encode-guess +=3D "perl-module-bytes"
> +RDEPENDS:perl-module-encode-guess +=3D "perl-module-carp"
>  RDEPENDS:perl-module-encode-guess +=3D "perl-module-constant"
>  RDEPENDS:perl-module-encode-guess +=3D "perl-module-encode"
> +RDEPENDS:perl-module-encode-guess +=3D "perl-module-encode-encoding"
>  RDEPENDS:perl-module-encode-guess +=3D "perl-module-encode-unicode"
>  RDEPENDS:perl-module-encode-guess +=3D "perl-module-parent"
> -RDEPENDS:perl-module-encode-guess +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-guess +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-encode-jp +=3D "perl-module-encode"
> +RDEPENDS:perl-module-encode-jp +=3D "perl-module-encode-jp-jis7"
> +RDEPENDS:perl-module-encode-jp +=3D "perl-module-xsloader"
>  RDEPENDS:perl-module-encode-jp-h2z +=3D "perl-module-encode-cjkconstants=
"
> -RDEPENDS:perl-module-encode-jp-h2z +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-jp-h2z +=3D "perl-module-vars"
> -RDEPENDS:perl-module-encode-jp-h2z +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-encode-jp-jis7 +=3D "perl-module-bytes"
>  RDEPENDS:perl-module-encode-jp-jis7 +=3D "perl-module-encode"
>  RDEPENDS:perl-module-encode-jp-jis7 +=3D "perl-module-encode-cjkconstant=
s"
> +RDEPENDS:perl-module-encode-jp-jis7 +=3D "perl-module-encode-encoding"
>  RDEPENDS:perl-module-encode-jp-jis7 +=3D "perl-module-encode-jp-h2z"
>  RDEPENDS:perl-module-encode-jp-jis7 +=3D "perl-module-parent"
> -RDEPENDS:perl-module-encode-jp-jis7 +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-jp-jis7 +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-encode-jp +=3D "perl-module-encode"
> -RDEPENDS:perl-module-encode-jp +=3D "perl-module-encode-jp-jis7"
> -RDEPENDS:perl-module-encode-jp +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-jp +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-encode-jp +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-encode-kr-2022-kr +=3D "perl-module-encode"
> -RDEPENDS:perl-module-encode-kr-2022-kr +=3D "perl-module-encode-cjkconst=
ants"
> -RDEPENDS:perl-module-encode-kr-2022-kr +=3D "perl-module-parent"
> -RDEPENDS:perl-module-encode-kr-2022-kr +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-kr-2022-kr +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-encode-kr +=3D "perl-module-encode"
>  RDEPENDS:perl-module-encode-kr +=3D "perl-module-encode-kr-2022-kr"
> -RDEPENDS:perl-module-encode-kr +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-kr +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-encode-kr +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-encode-mime-header-iso-2022-jp +=3D "perl-module-co=
nstant"
> -RDEPENDS:perl-module-encode-mime-header-iso-2022-jp +=3D "perl-module-en=
code-cjkconstants"
> -RDEPENDS:perl-module-encode-mime-header-iso-2022-jp +=3D "perl-module-pa=
rent"
> -RDEPENDS:perl-module-encode-mime-header-iso-2022-jp +=3D "perl-module-st=
rict"
> -RDEPENDS:perl-module-encode-mime-header-iso-2022-jp +=3D "perl-module-wa=
rnings"
> +RDEPENDS:perl-module-encode-kr-2022-kr +=3D "perl-module-encode"
> +RDEPENDS:perl-module-encode-kr-2022-kr +=3D "perl-module-encode-cjkconst=
ants"
> +RDEPENDS:perl-module-encode-kr-2022-kr +=3D "perl-module-encode-encoding=
"
> +RDEPENDS:perl-module-encode-kr-2022-kr +=3D "perl-module-parent"
> +RDEPENDS:perl-module-encode-mime-header +=3D "perl-module-carp"
>  RDEPENDS:perl-module-encode-mime-header +=3D "perl-module-encode"
> +RDEPENDS:perl-module-encode-mime-header +=3D "perl-module-encode-encodin=
g"
>  RDEPENDS:perl-module-encode-mime-header +=3D "perl-module-mime-base64"
>  RDEPENDS:perl-module-encode-mime-header +=3D "perl-module-parent"
> -RDEPENDS:perl-module-encode-mime-header +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-mime-header +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-encode-mime-name +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-mime-name +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-encode +=3D "perl-module-bytes"
> -RDEPENDS:perl-module-encode +=3D "perl-module-constant"
> -RDEPENDS:perl-module-encode +=3D "perl-module-encode-alias"
> -RDEPENDS:perl-module-encode +=3D "perl-module-encode-config"
> -RDEPENDS:perl-module-encode +=3D "perl-module-encode-configlocal-pm"
> -RDEPENDS:perl-module-encode +=3D "perl-module-encode-mime-name"
> -RDEPENDS:perl-module-encode +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-encode +=3D "perl-module-parent"
> -RDEPENDS:perl-module-encode +=3D "perl-module-storable"
> -RDEPENDS:perl-module-encode +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-encode +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-encode-mime-header-iso-2022-jp +=3D "perl-module-co=
nstant"
> +RDEPENDS:perl-module-encode-mime-header-iso-2022-jp +=3D "perl-module-en=
code-cjkconstants"
> +RDEPENDS:perl-module-encode-mime-header-iso-2022-jp +=3D "perl-module-en=
code-mime-header"
> +RDEPENDS:perl-module-encode-mime-header-iso-2022-jp +=3D "perl-module-pa=
rent"
>  RDEPENDS:perl-module-encode-symbol +=3D "perl-module-encode"
> -RDEPENDS:perl-module-encode-symbol +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-symbol +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-encode-symbol +=3D "perl-module-xsloader"
>  RDEPENDS:perl-module-encode-tw +=3D "perl-module-encode"
> -RDEPENDS:perl-module-encode-tw +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-tw +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-encode-tw +=3D "perl-module-xsloader"
>  RDEPENDS:perl-module-encode-unicode +=3D "perl-module-encode"
> +RDEPENDS:perl-module-encode-unicode +=3D "perl-module-encode-encoding"
>  RDEPENDS:perl-module-encode-unicode +=3D "perl-module-parent"
> -RDEPENDS:perl-module-encode-unicode +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-unicode +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-encode-unicode +=3D "perl-module-xsloader"
>  RDEPENDS:perl-module-encode-unicode-utf7 +=3D "perl-module-encode"
> +RDEPENDS:perl-module-encode-unicode-utf7 +=3D "perl-module-encode-encodi=
ng"
>  RDEPENDS:perl-module-encode-unicode-utf7 +=3D "perl-module-mime-base64"
>  RDEPENDS:perl-module-encode-unicode-utf7 +=3D "perl-module-parent"
>  RDEPENDS:perl-module-encode-unicode-utf7 +=3D "perl-module-re"
> -RDEPENDS:perl-module-encode-unicode-utf7 +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encode-unicode-utf7 +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-encoding +=3D "perl-module-config"
> +RDEPENDS:perl-module-encoding +=3D "perl-module-carp"
>  RDEPENDS:perl-module-encoding +=3D "perl-module-constant"
>  RDEPENDS:perl-module-encoding +=3D "perl-module-encode"
>  RDEPENDS:perl-module-encoding +=3D "perl-module-filter-util-call"
>  RDEPENDS:perl-module-encoding +=3D "perl-module-i18n-langinfo"
>  RDEPENDS:perl-module-encoding +=3D "perl-module-posix"
> -RDEPENDS:perl-module-encoding +=3D "perl-module-strict"
>  RDEPENDS:perl-module-encoding +=3D "perl-module-utf8"
> -RDEPENDS:perl-module-encoding +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-encoding-warnings +=3D "perl-module-strict"
> -RDEPENDS:perl-module-encoding-warnings +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-encoding-warnings +=3D "perl-module-carp"
> +RDEPENDS:perl-module-english +=3D "perl-module-carp"
>  RDEPENDS:perl-module-english +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-env +=3D "perl-module-config"
>  RDEPENDS:perl-module-env +=3D "perl-module-tie-array"
> +RDEPENDS:perl-module-errno +=3D "perl-module-carp"
>  RDEPENDS:perl-module-errno +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-errno +=3D "perl-module-strict"
> -RDEPENDS:perl-module-experimental +=3D "perl-module-strict"
> +RDEPENDS:perl-module-experimental +=3D "perl-module-carp"
>  RDEPENDS:perl-module-experimental +=3D "perl-module-version"
> -RDEPENDS:perl-module-experimental +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-exporter-heavy +=3D "perl-module-strict"
>  RDEPENDS:perl-module-exporter +=3D "perl-module-exporter-heavy"
> -RDEPENDS:perl-module-exporter +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-cbuilder-base +=3D "perl-module-config"
> +RDEPENDS:perl-module-exporter-heavy +=3D "perl-module-carp"
> +RDEPENDS:perl-module-extutils-cbuilder +=3D "perl-module-file-basename"
> +RDEPENDS:perl-module-extutils-cbuilder +=3D "perl-module-file-path"
> +RDEPENDS:perl-module-extutils-cbuilder +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-extutils-cbuilder +=3D "perl-module-perl-ostype"
>  RDEPENDS:perl-module-extutils-cbuilder-base +=3D "perl-module-cwd"
>  RDEPENDS:perl-module-extutils-cbuilder-base +=3D "perl-module-dynaloader=
"
>  RDEPENDS:perl-module-extutils-cbuilder-base +=3D "perl-module-extutils-m=
ksymlists"
>  RDEPENDS:perl-module-extutils-cbuilder-base +=3D "perl-module-file-basen=
ame"
> +RDEPENDS:perl-module-extutils-cbuilder-base +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-extutils-cbuilder-base +=3D "perl-module-file-temp"
>  RDEPENDS:perl-module-extutils-cbuilder-base +=3D "perl-module-ipc-cmd"
> -RDEPENDS:perl-module-extutils-cbuilder-base +=3D "perl-module-strict"
>  RDEPENDS:perl-module-extutils-cbuilder-base +=3D "perl-module-text-parse=
words"
> -RDEPENDS:perl-module-extutils-cbuilder-base +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-extutils-cbuilder +=3D "perl-module-file-basename"
> -RDEPENDS:perl-module-extutils-cbuilder +=3D "perl-module-file-path"
> -RDEPENDS:perl-module-extutils-cbuilder +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-cbuilder +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-extutils-cbuilder-platform-aix +=3D "perl-module-ex=
tutils-cbuilder-platform-unix"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-aix +=3D "perl-module-st=
rict"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-aix +=3D "perl-module-wa=
rnings"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-android +=3D "perl-modul=
e-config"
> +RDEPENDS:perl-module-extutils-cbuilder-platform-aix +=3D "perl-module-fi=
le-spec"
>  RDEPENDS:perl-module-extutils-cbuilder-platform-android +=3D "perl-modul=
e-extutils-cbuilder-platform-unix"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-android +=3D "perl-modul=
e-strict"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-android +=3D "perl-modul=
e-warnings"
> +RDEPENDS:perl-module-extutils-cbuilder-platform-android +=3D "perl-modul=
e-file-spec"
>  RDEPENDS:perl-module-extutils-cbuilder-platform-cygwin +=3D "perl-module=
-extutils-cbuilder-platform-unix"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-cygwin +=3D "perl-module=
-strict"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-cygwin +=3D "perl-module=
-warnings"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-darwin +=3D "perl-module=
-config"
> +RDEPENDS:perl-module-extutils-cbuilder-platform-cygwin +=3D "perl-module=
-file-spec"
>  RDEPENDS:perl-module-extutils-cbuilder-platform-darwin +=3D "perl-module=
-extutils-cbuilder-platform-unix"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-darwin +=3D "perl-module=
-strict"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-darwin +=3D "perl-module=
-warnings"
>  RDEPENDS:perl-module-extutils-cbuilder-platform-dec-osf +=3D "perl-modul=
e-extutils-cbuilder-platform-unix"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-dec-osf +=3D "perl-modul=
e-strict"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-dec-osf +=3D "perl-modul=
e-warnings"
> +RDEPENDS:perl-module-extutils-cbuilder-platform-dec-osf +=3D "perl-modul=
e-file-spec"
>  RDEPENDS:perl-module-extutils-cbuilder-platform-os2 +=3D "perl-module-ex=
tutils-cbuilder-platform-unix"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-os2 +=3D "perl-module-st=
rict"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-os2 +=3D "perl-module-wa=
rnings"
>  RDEPENDS:perl-module-extutils-cbuilder-platform-unix +=3D "perl-module-e=
xtutils-cbuilder-base"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-unix +=3D "perl-module-s=
trict"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-unix +=3D "perl-module-w=
arnings"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-vms +=3D "perl-module-co=
nfig"
>  RDEPENDS:perl-module-extutils-cbuilder-platform-vms +=3D "perl-module-ex=
tutils-cbuilder-base"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-vms +=3D "perl-module-st=
rict"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-vms +=3D "perl-module-wa=
rnings"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-windows-bcc +=3D "perl-m=
odule-strict"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-windows-bcc +=3D "perl-m=
odule-warnings"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-windows-gcc +=3D "perl-m=
odule-strict"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-windows-gcc +=3D "perl-m=
odule-warnings"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-windows-msvc +=3D "perl-=
module-strict"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-windows-msvc +=3D "perl-=
module-warnings"
> +RDEPENDS:perl-module-extutils-cbuilder-platform-vms +=3D "perl-module-fi=
le-spec-functions"
>  RDEPENDS:perl-module-extutils-cbuilder-platform-windows +=3D "perl-modul=
e-extutils-cbuilder-base"
>  RDEPENDS:perl-module-extutils-cbuilder-platform-windows +=3D "perl-modul=
e-file-basename"
> +RDEPENDS:perl-module-extutils-cbuilder-platform-windows +=3D "perl-modul=
e-file-spec"
>  RDEPENDS:perl-module-extutils-cbuilder-platform-windows +=3D "perl-modul=
e-io-file"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-windows +=3D "perl-modul=
e-strict"
> -RDEPENDS:perl-module-extutils-cbuilder-platform-windows +=3D "perl-modul=
e-warnings"
> +RDEPENDS:perl-module-extutils-command +=3D "perl-module-carp"
> +RDEPENDS:perl-module-extutils-command +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-extutils-command +=3D "perl-module-file-copy"
> +RDEPENDS:perl-module-extutils-command +=3D "perl-module-file-find"
> +RDEPENDS:perl-module-extutils-command +=3D "perl-module-file-path"
> +RDEPENDS:perl-module-extutils-command +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-extutils-command-mm +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-extutils-command-mm +=3D "perl-module-extutils-comm=
and"
>  RDEPENDS:perl-module-extutils-command-mm +=3D "perl-module-extutils-inst=
all"
> +RDEPENDS:perl-module-extutils-command-mm +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-extutils-command-mm +=3D "perl-module-getopt-long"
> -RDEPENDS:perl-module-extutils-command-mm +=3D "perl-module-strict"
>  RDEPENDS:perl-module-extutils-command-mm +=3D "perl-module-test-harness"
> -RDEPENDS:perl-module-extutils-command-mm +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-extutils-command +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-extutils-command +=3D "perl-module-file-copy"
> -RDEPENDS:perl-module-extutils-command +=3D "perl-module-file-find"
> -RDEPENDS:perl-module-extutils-command +=3D "perl-module-file-path"
> -RDEPENDS:perl-module-extutils-command +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-command +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-extutils-constant-base +=3D "perl-module-constant"
> -RDEPENDS:perl-module-extutils-constant-base +=3D "perl-module-extutils-c=
onstant-utils"
> -RDEPENDS:perl-module-extutils-constant-base +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-constant-base +=3D "perl-module-text-wrap"
> -RDEPENDS:perl-module-extutils-constant-base +=3D "perl-module-vars"
> +RDEPENDS:perl-module-extutils-constant +=3D "perl-module-carp"
>  RDEPENDS:perl-module-extutils-constant +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-extutils-constant +=3D "perl-module-extutils-consta=
nt-proxysubs"
>  RDEPENDS:perl-module-extutils-constant +=3D "perl-module-extutils-consta=
nt-utils"
>  RDEPENDS:perl-module-extutils-constant +=3D "perl-module-extutils-consta=
nt-xs"
>  RDEPENDS:perl-module-extutils-constant +=3D "perl-module-filehandle"
> -RDEPENDS:perl-module-extutils-constant +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-constant +=3D "perl-module-vars"
> +RDEPENDS:perl-module-extutils-constant-base +=3D "perl-module-carp"
> +RDEPENDS:perl-module-extutils-constant-base +=3D "perl-module-constant"
> +RDEPENDS:perl-module-extutils-constant-base +=3D "perl-module-extutils-c=
onstant-utils"
> +RDEPENDS:perl-module-extutils-constant-base +=3D "perl-module-text-wrap"
> +RDEPENDS:perl-module-extutils-constant-proxysubs +=3D "perl-module-carp"
>  RDEPENDS:perl-module-extutils-constant-proxysubs +=3D "perl-module-extut=
ils-constant-utils"
>  RDEPENDS:perl-module-extutils-constant-proxysubs +=3D "perl-module-extut=
ils-constant-xs"
> -RDEPENDS:perl-module-extutils-constant-proxysubs +=3D "perl-module-stric=
t"
> -RDEPENDS:perl-module-extutils-constant-proxysubs +=3D "perl-module-vars"
> +RDEPENDS:perl-module-extutils-constant-utils +=3D "perl-module-carp"
>  RDEPENDS:perl-module-extutils-constant-utils +=3D "perl-module-constant"
>  RDEPENDS:perl-module-extutils-constant-utils +=3D "perl-module-posix"
> -RDEPENDS:perl-module-extutils-constant-utils +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-constant-utils +=3D "perl-module-vars"
> +RDEPENDS:perl-module-extutils-constant-xs +=3D "perl-module-carp"
>  RDEPENDS:perl-module-extutils-constant-xs +=3D "perl-module-data-dumper"
> -RDEPENDS:perl-module-extutils-constant-xs +=3D "perl-module-extutils-con=
stant"
>  RDEPENDS:perl-module-extutils-constant-xs +=3D "perl-module-extutils-con=
stant-base"
>  RDEPENDS:perl-module-extutils-constant-xs +=3D "perl-module-extutils-con=
stant-utils"
> -RDEPENDS:perl-module-extutils-constant-xs +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-constant-xs +=3D "perl-module-vars"
> -RDEPENDS:perl-module-extutils-embed +=3D "perl-module-config"
>  RDEPENDS:perl-module-extutils-embed +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-extutils-embed +=3D "perl-module-extutils-liblist"
>  RDEPENDS:perl-module-extutils-embed +=3D "perl-module-extutils-makemaker=
"
> +RDEPENDS:perl-module-extutils-embed +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-extutils-embed +=3D "perl-module-getopt-std"
> -RDEPENDS:perl-module-extutils-embed +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-installed +=3D "perl-module-config"
> -RDEPENDS:perl-module-extutils-installed +=3D "perl-module-data-dumper"
> -RDEPENDS:perl-module-extutils-installed +=3D "perl-module-extutils-makem=
aker"
> -RDEPENDS:perl-module-extutils-installed +=3D "perl-module-extutils-packl=
ist"
> -RDEPENDS:perl-module-extutils-installed +=3D "perl-module-file-basename"
> -RDEPENDS:perl-module-extutils-installed +=3D "perl-module-file-find"
> -RDEPENDS:perl-module-extutils-installed +=3D "perl-module-strict"
>  RDEPENDS:perl-module-extutils-install +=3D "perl-module-autosplit"
> -RDEPENDS:perl-module-extutils-install +=3D "perl-module-config"
> +RDEPENDS:perl-module-extutils-install +=3D "perl-module-carp"
>  RDEPENDS:perl-module-extutils-install +=3D "perl-module-cwd"
>  RDEPENDS:perl-module-extutils-install +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-extutils-install +=3D "perl-module-extutils-packlis=
t"
> @@ -569,25 +436,22 @@ RDEPENDS:perl-module-extutils-install +=3D "perl-mo=
dule-file-compare"
>  RDEPENDS:perl-module-extutils-install +=3D "perl-module-file-copy"
>  RDEPENDS:perl-module-extutils-install +=3D "perl-module-file-find"
>  RDEPENDS:perl-module-extutils-install +=3D "perl-module-file-path"
> -RDEPENDS:perl-module-extutils-install +=3D "perl-module-strict"
> +RDEPENDS:perl-module-extutils-install +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-extutils-installed +=3D "perl-module-carp"
> +RDEPENDS:perl-module-extutils-installed +=3D "perl-module-data-dumper"
> +RDEPENDS:perl-module-extutils-installed +=3D "perl-module-extutils-makem=
aker"
> +RDEPENDS:perl-module-extutils-installed +=3D "perl-module-extutils-packl=
ist"
> +RDEPENDS:perl-module-extutils-installed +=3D "perl-module-file-basename"
> +RDEPENDS:perl-module-extutils-installed +=3D "perl-module-file-find"
> +RDEPENDS:perl-module-extutils-installed +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-extutils-liblist +=3D "perl-module-extutils-liblist=
-kid"
> +RDEPENDS:perl-module-extutils-liblist +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-extutils-liblist-kid +=3D "perl-module-cwd"
>  RDEPENDS:perl-module-extutils-liblist-kid +=3D "perl-module-extutils-mak=
emaker-config"
>  RDEPENDS:perl-module-extutils-liblist-kid +=3D "perl-module-file-basenam=
e"
> -RDEPENDS:perl-module-extutils-liblist-kid +=3D "perl-module-strict"
> +RDEPENDS:perl-module-extutils-liblist-kid +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-extutils-liblist-kid +=3D "perl-module-text-parsewo=
rds"
> -RDEPENDS:perl-module-extutils-liblist-kid +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-extutils-liblist +=3D "perl-module-extutils-liblist=
-kid"
> -RDEPENDS:perl-module-extutils-liblist +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-liblist +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-extutils-makemaker-config +=3D "perl-module-config"
> -RDEPENDS:perl-module-extutils-makemaker-config +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-makemaker-config +=3D "perl-module-warning=
s"
> -RDEPENDS:perl-module-extutils-makemaker-locale +=3D "perl-module-base"
> -RDEPENDS:perl-module-extutils-makemaker-locale +=3D "perl-module-encode"
> -RDEPENDS:perl-module-extutils-makemaker-locale +=3D "perl-module-encode-=
alias"
> -RDEPENDS:perl-module-extutils-makemaker-locale +=3D "perl-module-i18n-la=
nginfo"
> -RDEPENDS:perl-module-extutils-makemaker-locale +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-makemaker-locale +=3D "perl-module-warning=
s"
> +RDEPENDS:perl-module-extutils-makemaker +=3D "perl-module-carp"
>  RDEPENDS:perl-module-extutils-makemaker +=3D "perl-module-cpan"
>  RDEPENDS:perl-module-extutils-makemaker +=3D "perl-module-cwd"
>  RDEPENDS:perl-module-extutils-makemaker +=3D "perl-module-exporter"
> @@ -597,88 +461,62 @@ RDEPENDS:perl-module-extutils-makemaker +=3D "perl-=
module-extutils-manifest"
>  RDEPENDS:perl-module-extutils-makemaker +=3D "perl-module-extutils-mm"
>  RDEPENDS:perl-module-extutils-makemaker +=3D "perl-module-extutils-my"
>  RDEPENDS:perl-module-extutils-makemaker +=3D "perl-module-file-path"
> -RDEPENDS:perl-module-extutils-makemaker +=3D "perl-module-strict"
> +RDEPENDS:perl-module-extutils-makemaker +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-extutils-makemaker +=3D "perl-module-version"
> -RDEPENDS:perl-module-extutils-makemaker +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-extutils-makemaker-version +=3D "perl-module-strict=
"
> -RDEPENDS:perl-module-extutils-makemaker-version +=3D "perl-module-vars"
> -RDEPENDS:perl-module-extutils-makemaker-version +=3D "perl-module-warnin=
gs"
> -RDEPENDS:perl-module-extutils-manifest +=3D "perl-module-config"
> +RDEPENDS:perl-module-extutils-makemaker-locale +=3D "perl-module-base"
> +RDEPENDS:perl-module-extutils-makemaker-locale +=3D "perl-module-encode"
> +RDEPENDS:perl-module-extutils-makemaker-locale +=3D "perl-module-encode-=
alias"
> +RDEPENDS:perl-module-extutils-makemaker-locale +=3D "perl-module-exporte=
r"
> +RDEPENDS:perl-module-extutils-makemaker-locale +=3D "perl-module-i18n-la=
nginfo"
> +RDEPENDS:perl-module-extutils-manifest +=3D "perl-module-carp"
>  RDEPENDS:perl-module-extutils-manifest +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-extutils-manifest +=3D "perl-module-file-basename"
>  RDEPENDS:perl-module-extutils-manifest +=3D "perl-module-file-copy"
>  RDEPENDS:perl-module-extutils-manifest +=3D "perl-module-file-find"
>  RDEPENDS:perl-module-extutils-manifest +=3D "perl-module-file-path"
> -RDEPENDS:perl-module-extutils-manifest +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-manifest +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-extutils-manifest +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-extutils-miniperl +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-extutils-miniperl +=3D "perl-module-extutils-embed"
> -RDEPENDS:perl-module-extutils-miniperl +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mkbootstrap +=3D "perl-module-config"
> -RDEPENDS:perl-module-extutils-mkbootstrap +=3D "perl-module-dynaloader"
>  RDEPENDS:perl-module-extutils-mkbootstrap +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-extutils-mkbootstrap +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mkbootstrap +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-extutils-mksymlists +=3D "perl-module-config"
> +RDEPENDS:perl-module-extutils-mksymlists +=3D "perl-module-carp"
>  RDEPENDS:perl-module-extutils-mksymlists +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-extutils-mksymlists +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mksymlists +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-extutils-mm +=3D "perl-module-extutils-liblist"
> +RDEPENDS:perl-module-extutils-mm +=3D "perl-module-extutils-makemaker"
> +RDEPENDS:perl-module-extutils-mm +=3D "perl-module-extutils-makemaker-co=
nfig"
>  RDEPENDS:perl-module-extutils-mm-aix +=3D "perl-module-extutils-makemake=
r-config"
>  RDEPENDS:perl-module-extutils-mm-aix +=3D "perl-module-extutils-mm-unix"
> -RDEPENDS:perl-module-extutils-mm-aix +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mm-aix +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-extutils-mm-any +=3D "perl-module-autosplit"
> +RDEPENDS:perl-module-extutils-mm-any +=3D "perl-module-carp"
>  RDEPENDS:perl-module-extutils-mm-any +=3D "perl-module-cpan"
>  RDEPENDS:perl-module-extutils-mm-any +=3D "perl-module-data-dumper"
>  RDEPENDS:perl-module-extutils-mm-any +=3D "perl-module-extutils-makemake=
r"
>  RDEPENDS:perl-module-extutils-mm-any +=3D "perl-module-extutils-makemake=
r-config"
>  RDEPENDS:perl-module-extutils-mm-any +=3D "perl-module-file-basename"
>  RDEPENDS:perl-module-extutils-mm-any +=3D "perl-module-file-find"
> -RDEPENDS:perl-module-extutils-mm-any +=3D "perl-module-strict"
> +RDEPENDS:perl-module-extutils-mm-any +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-extutils-mm-any +=3D "perl-module-version"
> -RDEPENDS:perl-module-extutils-mm-any +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-extutils-mm-beos +=3D "perl-module-extutils-makemak=
er-config"
>  RDEPENDS:perl-module-extutils-mm-beos +=3D "perl-module-extutils-mm-any"
>  RDEPENDS:perl-module-extutils-mm-beos +=3D "perl-module-extutils-mm-unix=
"
> -RDEPENDS:perl-module-extutils-mm-beos +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mm-beos +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-extutils-mm-beos +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-extutils-mm-cygwin +=3D "perl-module-extutils-makem=
aker-config"
>  RDEPENDS:perl-module-extutils-mm-cygwin +=3D "perl-module-extutils-mm-un=
ix"
>  RDEPENDS:perl-module-extutils-mm-cygwin +=3D "perl-module-extutils-mm-wi=
n32"
> -RDEPENDS:perl-module-extutils-mm-cygwin +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mm-cygwin +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-extutils-mm-cygwin +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-extutils-mm-darwin +=3D "perl-module-extutils-mm-un=
ix"
> -RDEPENDS:perl-module-extutils-mm-darwin +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mm-darwin +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-extutils-mm-dos +=3D "perl-module-extutils-mm-any"
>  RDEPENDS:perl-module-extutils-mm-dos +=3D "perl-module-extutils-mm-unix"
> -RDEPENDS:perl-module-extutils-mm-dos +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mm-dos +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-extutils-mm-macos +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mm-macos +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-extutils-mm-nw5 +=3D "perl-module-extutils-makemake=
r"
>  RDEPENDS:perl-module-extutils-mm-nw5 +=3D "perl-module-extutils-makemake=
r-config"
>  RDEPENDS:perl-module-extutils-mm-nw5 +=3D "perl-module-extutils-mm-win32=
"
>  RDEPENDS:perl-module-extutils-mm-nw5 +=3D "perl-module-file-basename"
> -RDEPENDS:perl-module-extutils-mm-nw5 +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mm-nw5 +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-extutils-mm-os2 +=3D "perl-module-extutils-makemake=
r"
>  RDEPENDS:perl-module-extutils-mm-os2 +=3D "perl-module-extutils-mm-any"
>  RDEPENDS:perl-module-extutils-mm-os2 +=3D "perl-module-extutils-mm-unix"
> -RDEPENDS:perl-module-extutils-mm-os2 +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mm-os2 +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-extutils-mm-os2 +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-extutils-mm-os390 +=3D "perl-module-extutils-makema=
ker-config"
>  RDEPENDS:perl-module-extutils-mm-os390 +=3D "perl-module-extutils-mm-uni=
x"
> -RDEPENDS:perl-module-extutils-mm-os390 +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mm-os390 +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-extutils-mm +=3D "perl-module-extutils-liblist"
> -RDEPENDS:perl-module-extutils-mm +=3D "perl-module-extutils-makemaker"
> -RDEPENDS:perl-module-extutils-mm +=3D "perl-module-extutils-makemaker-co=
nfig"
> -RDEPENDS:perl-module-extutils-mm +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mm +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-extutils-mm-qnx +=3D "perl-module-extutils-mm-unix"
> -RDEPENDS:perl-module-extutils-mm-qnx +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mm-qnx +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-extutils-mm-unix +=3D "perl-module-carp"
>  RDEPENDS:perl-module-extutils-mm-unix +=3D "perl-module-cwd"
>  RDEPENDS:perl-module-extutils-mm-unix +=3D "perl-module-encode"
>  RDEPENDS:perl-module-extutils-mm-unix +=3D "perl-module-extutils-liblist=
"
> @@ -687,12 +525,8 @@ RDEPENDS:perl-module-extutils-mm-unix +=3D "perl-mod=
ule-extutils-makemaker-config"
>  RDEPENDS:perl-module-extutils-mm-unix +=3D "perl-module-extutils-mm-any"
>  RDEPENDS:perl-module-extutils-mm-unix +=3D "perl-module-file-basename"
>  RDEPENDS:perl-module-extutils-mm-unix +=3D "perl-module-file-find"
> -RDEPENDS:perl-module-extutils-mm-unix +=3D "perl-module-strict"
>  RDEPENDS:perl-module-extutils-mm-unix +=3D "perl-module-version"
> -RDEPENDS:perl-module-extutils-mm-unix +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-extutils-mm-uwin +=3D "perl-module-extutils-mm-unix=
"
> -RDEPENDS:perl-module-extutils-mm-uwin +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mm-uwin +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-extutils-mm-vms +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-extutils-mm-vms +=3D "perl-module-extutils-liblist-=
kid"
>  RDEPENDS:perl-module-extutils-mm-vms +=3D "perl-module-extutils-makemake=
r"
> @@ -701,384 +535,334 @@ RDEPENDS:perl-module-extutils-mm-vms +=3D "perl-m=
odule-extutils-mm-any"
>  RDEPENDS:perl-module-extutils-mm-vms +=3D "perl-module-extutils-mm-unix"
>  RDEPENDS:perl-module-extutils-mm-vms +=3D "perl-module-file-basename"
>  RDEPENDS:perl-module-extutils-mm-vms +=3D "perl-module-file-find"
> -RDEPENDS:perl-module-extutils-mm-vms +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mm-vms +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-extutils-mm-vos +=3D "perl-module-extutils-mm-unix"
> -RDEPENDS:perl-module-extutils-mm-vos +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mm-vos +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-extutils-mm-win32 +=3D "perl-module-extutils-makema=
ker"
>  RDEPENDS:perl-module-extutils-mm-win32 +=3D "perl-module-extutils-makema=
ker-config"
>  RDEPENDS:perl-module-extutils-mm-win32 +=3D "perl-module-extutils-mm-any=
"
>  RDEPENDS:perl-module-extutils-mm-win32 +=3D "perl-module-extutils-mm-uni=
x"
>  RDEPENDS:perl-module-extutils-mm-win32 +=3D "perl-module-file-basename"
> -RDEPENDS:perl-module-extutils-mm-win32 +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mm-win32 +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-extutils-mm-win32 +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-extutils-mm-win95 +=3D "perl-module-extutils-makema=
ker-config"
>  RDEPENDS:perl-module-extutils-mm-win95 +=3D "perl-module-extutils-mm-win=
32"
> -RDEPENDS:perl-module-extutils-mm-win95 +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-mm-win95 +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-extutils-my +=3D "perl-module-extutils-mm"
> -RDEPENDS:perl-module-extutils-my +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-packlist +=3D "perl-module-config"
> +RDEPENDS:perl-module-extutils-packlist +=3D "perl-module-carp"
>  RDEPENDS:perl-module-extutils-packlist +=3D "perl-module-cwd"
> -RDEPENDS:perl-module-extutils-packlist +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-parsexs-constants +=3D "perl-module-strict=
"
> -RDEPENDS:perl-module-extutils-parsexs-constants +=3D "perl-module-warnin=
gs"
> -RDEPENDS:perl-module-extutils-parsexs-countlines +=3D "perl-module-stric=
t"
> -RDEPENDS:perl-module-extutils-parsexs-eval +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-parsexs-eval +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-extutils-parsexs-node +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-parsexs-node +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-extutils-parsexs +=3D "perl-module-config"
> +RDEPENDS:perl-module-extutils-packlist +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-extutils-parsexs +=3D "perl-module-cwd"
>  RDEPENDS:perl-module-extutils-parsexs +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-extutils-parsexs +=3D "perl-module-extutils-parsexs=
-constants"
>  RDEPENDS:perl-module-extutils-parsexs +=3D "perl-module-extutils-parsexs=
-countlines"
>  RDEPENDS:perl-module-extutils-parsexs +=3D "perl-module-extutils-parsexs=
-eval"
> -RDEPENDS:perl-module-extutils-parsexs +=3D "perl-module-extutils-parsexs=
-utilities"
>  RDEPENDS:perl-module-extutils-parsexs +=3D "perl-module-extutils-parsexs=
-node"
> +RDEPENDS:perl-module-extutils-parsexs +=3D "perl-module-extutils-parsexs=
-utilities"
> +RDEPENDS:perl-module-extutils-parsexs +=3D "perl-module-fields"
>  RDEPENDS:perl-module-extutils-parsexs +=3D "perl-module-file-basename"
> -RDEPENDS:perl-module-extutils-parsexs +=3D "perl-module-re"
> -RDEPENDS:perl-module-extutils-parsexs +=3D "perl-module-strict"
> +RDEPENDS:perl-module-extutils-parsexs +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-extutils-parsexs +=3D "perl-module-symbol"
> +RDEPENDS:perl-module-extutils-parsexs-constants +=3D "perl-module-symbol=
"
> +RDEPENDS:perl-module-extutils-parsexs-node +=3D "perl-module-fields"
> +RDEPENDS:perl-module-extutils-parsexs-node +=3D "perl-module-re"
> +RDEPENDS:perl-module-extutils-parsexs-node +=3D "perl-module-symbol"
>  RDEPENDS:perl-module-extutils-parsexs-utilities +=3D "perl-module-export=
er"
>  RDEPENDS:perl-module-extutils-parsexs-utilities +=3D "perl-module-extuti=
ls-parsexs-constants"
>  RDEPENDS:perl-module-extutils-parsexs-utilities +=3D "perl-module-extuti=
ls-typemaps"
> -RDEPENDS:perl-module-extutils-parsexs-utilities +=3D "perl-module-strict=
"
> -RDEPENDS:perl-module-extutils-parsexs-utilities +=3D "perl-module-warnin=
gs"
> -RDEPENDS:perl-module-extutils-pl2bat +=3D "perl-module-config"
> -RDEPENDS:perl-module-extutils-pl2bat +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-pl2bat +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-extutils-parsexs-utilities +=3D "perl-module-file-s=
pec"
> +RDEPENDS:perl-module-extutils-pl2bat +=3D "perl-module-carp"
>  RDEPENDS:perl-module-extutils-testlib +=3D "perl-module-cwd"
> +RDEPENDS:perl-module-extutils-testlib +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-extutils-testlib +=3D "perl-module-lib"
> -RDEPENDS:perl-module-extutils-testlib +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-testlib +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-extutils-typemaps-cmd +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-extutils-typemaps-cmd +=3D "perl-module-extutils-ty=
pemaps"
> -RDEPENDS:perl-module-extutils-typemaps-cmd +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-typemaps-cmd +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-extutils-typemaps-inputmap +=3D "perl-module-strict=
"
> -RDEPENDS:perl-module-extutils-typemaps-inputmap +=3D "perl-module-warnin=
gs"
> -RDEPENDS:perl-module-extutils-typemaps-outputmap +=3D "perl-module-re"
> -RDEPENDS:perl-module-extutils-typemaps-outputmap +=3D "perl-module-stric=
t"
> -RDEPENDS:perl-module-extutils-typemaps-outputmap +=3D "perl-module-warni=
ngs"
>  RDEPENDS:perl-module-extutils-typemaps +=3D "perl-module-extutils-parsex=
s"
>  RDEPENDS:perl-module-extutils-typemaps +=3D "perl-module-extutils-parsex=
s-constants"
>  RDEPENDS:perl-module-extutils-typemaps +=3D "perl-module-extutils-typema=
ps-inputmap"
>  RDEPENDS:perl-module-extutils-typemaps +=3D "perl-module-extutils-typema=
ps-outputmap"
>  RDEPENDS:perl-module-extutils-typemaps +=3D "perl-module-extutils-typema=
ps-type"
> -RDEPENDS:perl-module-extutils-typemaps +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-typemaps +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-extutils-typemaps-cmd +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-extutils-typemaps-cmd +=3D "perl-module-extutils-ty=
pemaps"
> +RDEPENDS:perl-module-extutils-typemaps-outputmap +=3D "perl-module-re"
>  RDEPENDS:perl-module-extutils-typemaps-type +=3D "perl-module-extutils-t=
ypemaps"
> -RDEPENDS:perl-module-extutils-typemaps-type +=3D "perl-module-strict"
> -RDEPENDS:perl-module-extutils-typemaps-type +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-fatal +=3D "perl-module-autodie"
>  RDEPENDS:perl-module-fatal +=3D "perl-module-autodie-exception-system"
>  RDEPENDS:perl-module-fatal +=3D "perl-module-autodie-hints"
>  RDEPENDS:perl-module-fatal +=3D "perl-module-autodie-util"
> -RDEPENDS:perl-module-fatal +=3D "perl-module-config"
> +RDEPENDS:perl-module-fatal +=3D "perl-module-carp"
>  RDEPENDS:perl-module-fatal +=3D "perl-module-constant"
>  RDEPENDS:perl-module-fatal +=3D "perl-module-fcntl"
>  RDEPENDS:perl-module-fatal +=3D "perl-module-posix"
> -RDEPENDS:perl-module-fatal +=3D "perl-module-strict"
> +RDEPENDS:perl-module-fatal +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-fatal +=3D "perl-module-tie-refhash"
> -RDEPENDS:perl-module-fatal +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-fcntl +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-fcntl +=3D "perl-module-strict"
>  RDEPENDS:perl-module-fcntl +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-feature +=3D "perl-module-carp"
>  RDEPENDS:perl-module-fields +=3D "perl-module-base"
> +RDEPENDS:perl-module-fields +=3D "perl-module-carp"
>  RDEPENDS:perl-module-fields +=3D "perl-module-hash-util"
> -RDEPENDS:perl-module-fields +=3D "perl-module-strict"
>  RDEPENDS:perl-module-file-basename +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-file-basename +=3D "perl-module-re"
> -RDEPENDS:perl-module-file-basename +=3D "perl-module-strict"
> -RDEPENDS:perl-module-file-basename +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-filecache +=3D "perl-module-parent"
> -RDEPENDS:perl-module-filecache +=3D "perl-module-strict"
> +RDEPENDS:perl-module-file-compare +=3D "perl-module-carp"
>  RDEPENDS:perl-module-file-compare +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-file-compare +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-file-copy +=3D "perl-module-builtin"
> -RDEPENDS:perl-module-file-copy +=3D "perl-module-config"
> +RDEPENDS:perl-module-file-copy +=3D "perl-module-carp"
>  RDEPENDS:perl-module-file-copy +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-file-copy +=3D "perl-module-file-basename"
> +RDEPENDS:perl-module-file-copy +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-file-copy +=3D "perl-module-overload"
> -RDEPENDS:perl-module-file-copy +=3D "perl-module-strict"
> -RDEPENDS:perl-module-file-copy +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-file-dosglob +=3D "perl-module-strict"
>  RDEPENDS:perl-module-file-dosglob +=3D "perl-module-text-parsewords"
> -RDEPENDS:perl-module-file-dosglob +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-file-dosglob +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-file-fetch +=3D "perl-module-carp"
>  RDEPENDS:perl-module-file-fetch +=3D "perl-module-constant"
>  RDEPENDS:perl-module-file-fetch +=3D "perl-module-cwd"
>  RDEPENDS:perl-module-file-fetch +=3D "perl-module-file-basename"
>  RDEPENDS:perl-module-file-fetch +=3D "perl-module-file-copy"
> -RDEPENDS:perl-module-file-fetch +=3D "perl-module-filehandle"
>  RDEPENDS:perl-module-file-fetch +=3D "perl-module-file-path"
> +RDEPENDS:perl-module-file-fetch +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-file-fetch +=3D "perl-module-file-spec-unix"
>  RDEPENDS:perl-module-file-fetch +=3D "perl-module-file-temp"
> +RDEPENDS:perl-module-file-fetch +=3D "perl-module-filehandle"
>  RDEPENDS:perl-module-file-fetch +=3D "perl-module-ipc-cmd"
> -RDEPENDS:perl-module-file-fetch +=3D "perl-module-locale-maketext-simple=
"
>  RDEPENDS:perl-module-file-fetch +=3D "perl-module-load"
> +RDEPENDS:perl-module-file-fetch +=3D "perl-module-locale-maketext-simple=
"
>  RDEPENDS:perl-module-file-fetch +=3D "perl-module-params-check"
> -RDEPENDS:perl-module-file-fetch +=3D "perl-module-strict"
> -RDEPENDS:perl-module-file-fetch +=3D "perl-module-vars"
>  RDEPENDS:perl-module-file-find +=3D "perl-module-cwd"
>  RDEPENDS:perl-module-file-find +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-file-find +=3D "perl-module-file-basename"
> -RDEPENDS:perl-module-file-find +=3D "perl-module-strict"
> -RDEPENDS:perl-module-file-find +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-file-find +=3D "perl-module-warnings-register"
> -RDEPENDS:perl-module-file-globmapper +=3D "perl-module-file-glob"
> -RDEPENDS:perl-module-file-globmapper +=3D "perl-module-strict"
> -RDEPENDS:perl-module-file-globmapper +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-file-find +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-file-glob +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-file-glob +=3D "perl-module-strict"
>  RDEPENDS:perl-module-file-glob +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-filehandle +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-filehandle +=3D "perl-module-fcntl"
> -RDEPENDS:perl-module-filehandle +=3D "perl-module-io-file"
> -RDEPENDS:perl-module-filehandle +=3D "perl-module-strict"
> +RDEPENDS:perl-module-file-globmapper +=3D "perl-module-carp"
> +RDEPENDS:perl-module-file-globmapper +=3D "perl-module-file-glob"
> +RDEPENDS:perl-module-file-path +=3D "perl-module-carp"
>  RDEPENDS:perl-module-file-path +=3D "perl-module-cwd"
>  RDEPENDS:perl-module-file-path +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-file-path +=3D "perl-module-file-basename"
> -RDEPENDS:perl-module-file-path +=3D "perl-module-strict"
> -RDEPENDS:perl-module-file-path +=3D "perl-module-vars"
> +RDEPENDS:perl-module-file-path +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-file-spec-amigaos +=3D "perl-module-file-spec-unix"
> +RDEPENDS:perl-module-file-spec-cygwin +=3D "perl-module-file-spec-unix"
> +RDEPENDS:perl-module-file-spec-epoc +=3D "perl-module-file-spec-unix"
> +RDEPENDS:perl-module-file-spec-functions +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-file-spec-functions +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-file-spec-functions +=3D "perl-module-file-spec-uni=
x"
> +RDEPENDS:perl-module-file-spec-mac +=3D "perl-module-cwd"
> +RDEPENDS:perl-module-file-spec-mac +=3D "perl-module-file-spec-unix"
> +RDEPENDS:perl-module-file-spec-os2 +=3D "perl-module-cwd"
> +RDEPENDS:perl-module-file-spec-os2 +=3D "perl-module-file-spec-unix"
> +RDEPENDS:perl-module-file-spec-unix +=3D "perl-module-constant"
> +RDEPENDS:perl-module-file-spec-unix +=3D "perl-module-cwd"
> +RDEPENDS:perl-module-file-spec-unix +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-file-spec-vms +=3D "perl-module-cwd"
> +RDEPENDS:perl-module-file-spec-vms +=3D "perl-module-file-basename"
> +RDEPENDS:perl-module-file-spec-vms +=3D "perl-module-file-spec-unix"
> +RDEPENDS:perl-module-file-spec-win32 +=3D "perl-module-cwd"
> +RDEPENDS:perl-module-file-spec-win32 +=3D "perl-module-file-spec-unix"
> +RDEPENDS:perl-module-file-stat +=3D "perl-module-carp"
>  RDEPENDS:perl-module-file-stat +=3D "perl-module-class-struct"
>  RDEPENDS:perl-module-file-stat +=3D "perl-module-constant"
>  RDEPENDS:perl-module-file-stat +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-file-stat +=3D "perl-module-fcntl"
> -RDEPENDS:perl-module-file-stat +=3D "perl-module-overload "
> -RDEPENDS:perl-module-file-stat +=3D "perl-module-warnings-register"
> +RDEPENDS:perl-module-file-stat +=3D "perl-module-overload"
> +RDEPENDS:perl-module-file-stat +=3D "perl-module-symbol"
> +RDEPENDS:perl-module-file-temp +=3D "perl-module-carp"
>  RDEPENDS:perl-module-file-temp +=3D "perl-module-constant"
>  RDEPENDS:perl-module-file-temp +=3D "perl-module-cwd"
>  RDEPENDS:perl-module-file-temp +=3D "perl-module-errno"
>  RDEPENDS:perl-module-file-temp +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-file-temp +=3D "perl-module-fcntl"
>  RDEPENDS:perl-module-file-temp +=3D "perl-module-file-path"
> +RDEPENDS:perl-module-file-temp +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-file-temp +=3D "perl-module-io-handle"
>  RDEPENDS:perl-module-file-temp +=3D "perl-module-io-seekable"
>  RDEPENDS:perl-module-file-temp +=3D "perl-module-overload"
>  RDEPENDS:perl-module-file-temp +=3D "perl-module-parent"
>  RDEPENDS:perl-module-file-temp +=3D "perl-module-posix"
> -RDEPENDS:perl-module-file-temp +=3D "perl-module-strict"
> +RDEPENDS:perl-module-file-temp +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-file-temp +=3D "perl-module-symbol"
> +RDEPENDS:perl-module-filecache +=3D "perl-module-carp"
> +RDEPENDS:perl-module-filecache +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-filecache +=3D "perl-module-parent"
> +RDEPENDS:perl-module-filehandle +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-filehandle +=3D "perl-module-fcntl"
> +RDEPENDS:perl-module-filehandle +=3D "perl-module-io-file"
> +RDEPENDS:perl-module-filter-simple +=3D "perl-module-carp"
>  RDEPENDS:perl-module-filter-simple +=3D "perl-module-filter-util-call"
>  RDEPENDS:perl-module-filter-simple +=3D "perl-module-text-balanced"
> +RDEPENDS:perl-module-filter-util-call +=3D "perl-module-carp"
>  RDEPENDS:perl-module-filter-util-call +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-filter-util-call +=3D "perl-module-strict"
> -RDEPENDS:perl-module-filter-util-call +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-filter-util-call +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-findbin +=3D "perl-module-carp"
>  RDEPENDS:perl-module-findbin +=3D "perl-module-cwd"
>  RDEPENDS:perl-module-findbin +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-findbin +=3D "perl-module-file-basename"
> -RDEPENDS:perl-module-findbin +=3D "perl-module-strict"
> -RDEPENDS:perl-module-findbin +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-findbin +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-gdbm-file +=3D "perl-module-carp"
>  RDEPENDS:perl-module-gdbm-file +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-gdbm-file +=3D "perl-module-strict"
>  RDEPENDS:perl-module-gdbm-file +=3D "perl-module-tie-hash"
> -RDEPENDS:perl-module-gdbm-file +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-gdbm-file +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-getopt-long-parser +=3D "perl-module-getopt-long"
> -RDEPENDS:perl-module-getopt-long-parser +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-getopt-long +=3D "perl-module-base"
>  RDEPENDS:perl-module-getopt-long +=3D "perl-module-constant"
>  RDEPENDS:perl-module-getopt-long +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-getopt-long +=3D "perl-module-getopt-long-parser"
>  RDEPENDS:perl-module-getopt-long +=3D "perl-module-overload"
>  RDEPENDS:perl-module-getopt-long +=3D "perl-module-pod-usage"
> -RDEPENDS:perl-module-getopt-long +=3D "perl-module-strict"
>  RDEPENDS:perl-module-getopt-long +=3D "perl-module-text-parsewords"
> -RDEPENDS:perl-module-getopt-long +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-getopt-long-parser +=3D "perl-module-getopt-long"
>  RDEPENDS:perl-module-getopt-std +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-getopt-std +=3D "perl-module-strict"
> -RDEPENDS:perl-module-getopt-std +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-hash-util-fieldhash +=3D "perl-module-builtin"
> -RDEPENDS:perl-module-hash-util-fieldhash +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-hash-util-fieldhash +=3D "perl-module-strict"
> -RDEPENDS:perl-module-hash-util-fieldhash +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-hash-util-fieldhash +=3D "perl-module-xsloader"
>  RDEPENDS:perl-module-hash-util +=3D "perl-module-builtin"
> +RDEPENDS:perl-module-hash-util +=3D "perl-module-carp"
>  RDEPENDS:perl-module-hash-util +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-hash-util +=3D "perl-module-hash-util-fieldhash"
> -RDEPENDS:perl-module-hash-util +=3D "perl-module-strict"
> -RDEPENDS:perl-module-hash-util +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-hash-util +=3D "perl-module-warnings-register"
>  RDEPENDS:perl-module-hash-util +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-hash-util-fieldhash +=3D "perl-module-builtin"
> +RDEPENDS:perl-module-hash-util-fieldhash +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-hash-util-fieldhash +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-http-tiny +=3D "perl-module-errno"
> +RDEPENDS:perl-module-http-tiny +=3D "perl-module-fcntl"
> +RDEPENDS:perl-module-http-tiny +=3D "perl-module-io-socket"
> +RDEPENDS:perl-module-http-tiny +=3D "perl-module-mime-base64"
> +RDEPENDS:perl-module-http-tiny +=3D "perl-module-socket"
> +RDEPENDS:perl-module-http-tiny +=3D "perl-module-time-hires"
> +RDEPENDS:perl-module-http-tiny +=3D "perl-module-time-local"
>  RDEPENDS:perl-module-i18n-collate +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-i18n-collate +=3D "perl-module-overload"
>  RDEPENDS:perl-module-i18n-collate +=3D "perl-module-posix"
> -RDEPENDS:perl-module-i18n-collate +=3D "perl-module-strict"
> -RDEPENDS:perl-module-i18n-collate +=3D "perl-module-warnings-register"
> +RDEPENDS:perl-module-i18n-langinfo +=3D "perl-module-carp"
>  RDEPENDS:perl-module-i18n-langinfo +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-i18n-langinfo +=3D "perl-module-strict"
> -RDEPENDS:perl-module-i18n-langinfo +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-i18n-langinfo +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-i18n-langtags-detect +=3D "perl-module-i18n-langtag=
s"
> -RDEPENDS:perl-module-i18n-langtags-detect +=3D "perl-module-strict"
> -RDEPENDS:perl-module-i18n-langtags-list +=3D "perl-module-strict"
>  RDEPENDS:perl-module-i18n-langtags +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-i18n-langtags +=3D "perl-module-strict"
> -RDEPENDS:perl-module-if +=3D "perl-module-strict"
> +RDEPENDS:perl-module-i18n-langtags-detect +=3D "perl-module-i18n-langtag=
s"
> +RDEPENDS:perl-module-io +=3D "perl-module-carp"
> +RDEPENDS:perl-module-io +=3D "perl-module-xsloader"
>  RDEPENDS:perl-module-io-compress-adapter-bzip2 +=3D "perl-module-bytes"
>  RDEPENDS:perl-module-io-compress-adapter-bzip2 +=3D "perl-module-compres=
s-raw-bzip2"
>  RDEPENDS:perl-module-io-compress-adapter-bzip2 +=3D "perl-module-io-comp=
ress-base-common"
> -RDEPENDS:perl-module-io-compress-adapter-bzip2 +=3D "perl-module-strict"
> -RDEPENDS:perl-module-io-compress-adapter-bzip2 +=3D "perl-module-warning=
s"
>  RDEPENDS:perl-module-io-compress-adapter-deflate +=3D "perl-module-bytes=
"
>  RDEPENDS:perl-module-io-compress-adapter-deflate +=3D "perl-module-compr=
ess-raw-zlib"
>  RDEPENDS:perl-module-io-compress-adapter-deflate +=3D "perl-module-expor=
ter"
>  RDEPENDS:perl-module-io-compress-adapter-deflate +=3D "perl-module-io-co=
mpress-base-common"
> -RDEPENDS:perl-module-io-compress-adapter-deflate +=3D "perl-module-stric=
t"
> -RDEPENDS:perl-module-io-compress-adapter-deflate +=3D "perl-module-warni=
ngs"
>  RDEPENDS:perl-module-io-compress-adapter-identity +=3D "perl-module-byte=
s"
>  RDEPENDS:perl-module-io-compress-adapter-identity +=3D "perl-module-io-c=
ompress-base-common"
> -RDEPENDS:perl-module-io-compress-adapter-identity +=3D "perl-module-stri=
ct"
> -RDEPENDS:perl-module-io-compress-adapter-identity +=3D "perl-module-warn=
ings"
> +RDEPENDS:perl-module-io-compress-base +=3D "perl-module-carp"
> +RDEPENDS:perl-module-io-compress-base +=3D "perl-module-io-compress-base=
-common"
> +RDEPENDS:perl-module-io-compress-base +=3D "perl-module-io-file"
> +RDEPENDS:perl-module-io-compress-base +=3D "perl-module-io-handle"
> +RDEPENDS:perl-module-io-compress-base +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-io-compress-base +=3D "perl-module-symbol"
>  RDEPENDS:perl-module-io-compress-base-common +=3D "perl-module-bytes"
> +RDEPENDS:perl-module-io-compress-base-common +=3D "perl-module-carp"
>  RDEPENDS:perl-module-io-compress-base-common +=3D "perl-module-constant"
>  RDEPENDS:perl-module-io-compress-base-common +=3D "perl-module-encode"
>  RDEPENDS:perl-module-io-compress-base-common +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-io-compress-base-common +=3D "perl-module-file-glob=
mapper"
> -RDEPENDS:perl-module-io-compress-base-common +=3D "perl-module-strict "
> -RDEPENDS:perl-module-io-compress-base-common +=3D "perl-module-strict"
> +RDEPENDS:perl-module-io-compress-base-common +=3D "perl-module-scalar-ut=
il"
>  RDEPENDS:perl-module-io-compress-base-common +=3D "perl-module-utf8"
> -RDEPENDS:perl-module-io-compress-base-common +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-io-compress-base +=3D "perl-module-io-compress-base=
-common"
> -RDEPENDS:perl-module-io-compress-base +=3D "perl-module-io-file"
> -RDEPENDS:perl-module-io-compress-base +=3D "perl-module-io-handle "
> -RDEPENDS:perl-module-io-compress-base +=3D "perl-module-strict "
> -RDEPENDS:perl-module-io-compress-base +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-io-compress-bzip2 +=3D "perl-module-bytes"
> -RDEPENDS:perl-module-io-compress-bzip2 +=3D "perl-module-exporter "
> +RDEPENDS:perl-module-io-compress-bzip2 +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-io-compress-bzip2 +=3D "perl-module-io-compress-ada=
pter-bzip2"
>  RDEPENDS:perl-module-io-compress-bzip2 +=3D "perl-module-io-compress-bas=
e"
>  RDEPENDS:perl-module-io-compress-bzip2 +=3D "perl-module-io-compress-bas=
e-common"
> -RDEPENDS:perl-module-io-compress-bzip2 +=3D "perl-module-strict "
> -RDEPENDS:perl-module-io-compress-bzip2 +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-io-compress-deflate +=3D "perl-module-bytes"
> -RDEPENDS:perl-module-io-compress-deflate +=3D "perl-module-exporter "
> +RDEPENDS:perl-module-io-compress-deflate +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-io-compress-deflate +=3D "perl-module-io-compress-a=
dapter-deflate"
>  RDEPENDS:perl-module-io-compress-deflate +=3D "perl-module-io-compress-b=
ase-common"
>  RDEPENDS:perl-module-io-compress-deflate +=3D "perl-module-io-compress-r=
awdeflate"
>  RDEPENDS:perl-module-io-compress-deflate +=3D "perl-module-io-compress-z=
lib-constants"
> -RDEPENDS:perl-module-io-compress-deflate +=3D "perl-module-strict "
> -RDEPENDS:perl-module-io-compress-deflate +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-io-compress-gzip-constants +=3D "perl-module-bytes"
> -RDEPENDS:perl-module-io-compress-gzip-constants +=3D "perl-module-consta=
nt"
> -RDEPENDS:perl-module-io-compress-gzip-constants +=3D "perl-module-export=
er"
> -RDEPENDS:perl-module-io-compress-gzip-constants +=3D "perl-module-strict=
 "
> -RDEPENDS:perl-module-io-compress-gzip-constants +=3D "perl-module-warnin=
gs"
>  RDEPENDS:perl-module-io-compress-gzip +=3D "perl-module-bytes"
> -RDEPENDS:perl-module-io-compress-gzip +=3D "perl-module-exporter "
> +RDEPENDS:perl-module-io-compress-gzip +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-io-compress-gzip +=3D "perl-module-io-compress-adap=
ter-deflate"
>  RDEPENDS:perl-module-io-compress-gzip +=3D "perl-module-io-compress-base=
-common"
>  RDEPENDS:perl-module-io-compress-gzip +=3D "perl-module-io-compress-gzip=
-constants"
>  RDEPENDS:perl-module-io-compress-gzip +=3D "perl-module-io-compress-rawd=
eflate"
>  RDEPENDS:perl-module-io-compress-gzip +=3D "perl-module-io-compress-zlib=
-extra"
> -RDEPENDS:perl-module-io-compress-gzip +=3D "perl-module-strict "
> -RDEPENDS:perl-module-io-compress-gzip +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-io-compress-gzip-constants +=3D "perl-module-bytes"
> +RDEPENDS:perl-module-io-compress-gzip-constants +=3D "perl-module-consta=
nt"
> +RDEPENDS:perl-module-io-compress-gzip-constants +=3D "perl-module-export=
er"
>  RDEPENDS:perl-module-io-compress-rawdeflate +=3D "perl-module-bytes"
>  RDEPENDS:perl-module-io-compress-rawdeflate +=3D "perl-module-compress-r=
aw-zlib"
> -RDEPENDS:perl-module-io-compress-rawdeflate +=3D "perl-module-exporter "
> +RDEPENDS:perl-module-io-compress-rawdeflate +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-io-compress-rawdeflate +=3D "perl-module-fcntl"
>  RDEPENDS:perl-module-io-compress-rawdeflate +=3D "perl-module-io-compres=
s-adapter-deflate"
>  RDEPENDS:perl-module-io-compress-rawdeflate +=3D "perl-module-io-compres=
s-base"
>  RDEPENDS:perl-module-io-compress-rawdeflate +=3D "perl-module-io-compres=
s-base-common"
> -RDEPENDS:perl-module-io-compress-rawdeflate +=3D "perl-module-strict "
> -RDEPENDS:perl-module-io-compress-rawdeflate +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-io-compress-zip-constants +=3D "perl-module-constan=
t"
> -RDEPENDS:perl-module-io-compress-zip-constants +=3D "perl-module-exporte=
r"
> -RDEPENDS:perl-module-io-compress-zip-constants +=3D "perl-module-strict =
"
> -RDEPENDS:perl-module-io-compress-zip-constants +=3D "perl-module-warning=
s"
>  RDEPENDS:perl-module-io-compress-zip +=3D "perl-module-bytes"
>  RDEPENDS:perl-module-io-compress-zip +=3D "perl-module-compress-raw-zlib=
"
> -RDEPENDS:perl-module-io-compress-zip +=3D "perl-module-config"
> -RDEPENDS:perl-module-io-compress-zip +=3D "perl-module-exporter "
> +RDEPENDS:perl-module-io-compress-zip +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-io-compress-zip +=3D "perl-module-fcntl"
> +RDEPENDS:perl-module-io-compress-zip +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-io-compress-zip +=3D "perl-module-io-compress-adapt=
er-deflate"
>  RDEPENDS:perl-module-io-compress-zip +=3D "perl-module-io-compress-adapt=
er-identity"
>  RDEPENDS:perl-module-io-compress-zip +=3D "perl-module-io-compress-base-=
common"
> -RDEPENDS:perl-module-io-compress-zip +=3D "perl-module-io-compress-bzip2=
 "
> +RDEPENDS:perl-module-io-compress-zip +=3D "perl-module-io-compress-bzip2=
"
>  RDEPENDS:perl-module-io-compress-zip +=3D "perl-module-io-compress-rawde=
flate"
>  RDEPENDS:perl-module-io-compress-zip +=3D "perl-module-io-compress-zip-c=
onstants"
>  RDEPENDS:perl-module-io-compress-zip +=3D "perl-module-io-compress-zlib-=
extra"
> -RDEPENDS:perl-module-io-compress-zip +=3D "perl-module-strict "
> -RDEPENDS:perl-module-io-compress-zip +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-io-compress-zip-constants +=3D "perl-module-constan=
t"
> +RDEPENDS:perl-module-io-compress-zip-constants +=3D "perl-module-exporte=
r"
>  RDEPENDS:perl-module-io-compress-zlib-constants +=3D "perl-module-bytes"
>  RDEPENDS:perl-module-io-compress-zlib-constants +=3D "perl-module-consta=
nt"
>  RDEPENDS:perl-module-io-compress-zlib-constants +=3D "perl-module-export=
er"
> -RDEPENDS:perl-module-io-compress-zlib-constants +=3D "perl-module-strict=
 "
> -RDEPENDS:perl-module-io-compress-zlib-constants +=3D "perl-module-warnin=
gs"
>  RDEPENDS:perl-module-io-compress-zlib-extra +=3D "perl-module-bytes"
>  RDEPENDS:perl-module-io-compress-zlib-extra +=3D "perl-module-io-compres=
s-gzip-constants"
> -RDEPENDS:perl-module-io-compress-zlib-extra +=3D "perl-module-strict "
> -RDEPENDS:perl-module-io-compress-zlib-extra +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-io-dir +=3D "perl-module-carp"
>  RDEPENDS:perl-module-io-dir +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-io-dir +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-io-dir +=3D "perl-module-file-stat"
>  RDEPENDS:perl-module-io-dir +=3D "perl-module-io-file"
> -RDEPENDS:perl-module-io-dir +=3D "perl-module-strict"
> +RDEPENDS:perl-module-io-dir +=3D "perl-module-symbol"
>  RDEPENDS:perl-module-io-dir +=3D "perl-module-tie-hash"
> +RDEPENDS:perl-module-io-file +=3D "perl-module-carp"
>  RDEPENDS:perl-module-io-file +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-io-file +=3D "perl-module-fcntl"
>  RDEPENDS:perl-module-io-file +=3D "perl-module-io-seekable"
>  RDEPENDS:perl-module-io-file +=3D "perl-module-selectsaver"
> -RDEPENDS:perl-module-io-file +=3D "perl-module-strict"
> +RDEPENDS:perl-module-io-file +=3D "perl-module-symbol"
> +RDEPENDS:perl-module-io-handle +=3D "perl-module-carp"
>  RDEPENDS:perl-module-io-handle +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-io-handle +=3D "perl-module-io"
>  RDEPENDS:perl-module-io-handle +=3D "perl-module-io-file"
>  RDEPENDS:perl-module-io-handle +=3D "perl-module-selectsaver"
> -RDEPENDS:perl-module-io-handle +=3D "perl-module-strict"
> -RDEPENDS:perl-module-io +=3D "perl-module-strict"
> -RDEPENDS:perl-module-io +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-io +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-io-handle +=3D "perl-module-symbol"
> +RDEPENDS:perl-module-io-pipe +=3D "perl-module-carp"
>  RDEPENDS:perl-module-io-pipe +=3D "perl-module-fcntl"
>  RDEPENDS:perl-module-io-pipe +=3D "perl-module-io-handle"
> -RDEPENDS:perl-module-io-pipe +=3D "perl-module-strict"
> +RDEPENDS:perl-module-io-pipe +=3D "perl-module-symbol"
>  RDEPENDS:perl-module-io-poll +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-io-poll +=3D "perl-module-io-handle"
> -RDEPENDS:perl-module-io-poll +=3D "perl-module-strict"
> +RDEPENDS:perl-module-io-seekable +=3D "perl-module-carp"
>  RDEPENDS:perl-module-io-seekable +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-io-seekable +=3D "perl-module-fcntl"
>  RDEPENDS:perl-module-io-seekable +=3D "perl-module-io-handle"
> -RDEPENDS:perl-module-io-seekable +=3D "perl-module-strict"
>  RDEPENDS:perl-module-io-select +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-io-select +=3D "perl-module-strict"
> -RDEPENDS:perl-module-io-select +=3D "perl-module-warnings-register"
> +RDEPENDS:perl-module-io-socket +=3D "perl-module-carp"
> +RDEPENDS:perl-module-io-socket +=3D "perl-module-errno"
> +RDEPENDS:perl-module-io-socket +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-io-socket +=3D "perl-module-io-handle"
> +RDEPENDS:perl-module-io-socket +=3D "perl-module-io-select"
> +RDEPENDS:perl-module-io-socket +=3D "perl-module-io-socket-inet"
> +RDEPENDS:perl-module-io-socket +=3D "perl-module-io-socket-unix"
> +RDEPENDS:perl-module-io-socket +=3D "perl-module-socket"
> +RDEPENDS:perl-module-io-socket-inet +=3D "perl-module-carp"
>  RDEPENDS:perl-module-io-socket-inet +=3D "perl-module-errno"
>  RDEPENDS:perl-module-io-socket-inet +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-io-socket-inet +=3D "perl-module-io-socket"
>  RDEPENDS:perl-module-io-socket-inet +=3D "perl-module-socket"
> -RDEPENDS:perl-module-io-socket-inet +=3D "perl-module-strict"
> -RDEPENDS:perl-module-io-socket-ip +=3D "perl-module-base"
> +RDEPENDS:perl-module-io-socket-ip +=3D "perl-module-carp"
>  RDEPENDS:perl-module-io-socket-ip +=3D "perl-module-constant"
>  RDEPENDS:perl-module-io-socket-ip +=3D "perl-module-errno"
> +RDEPENDS:perl-module-io-socket-ip +=3D "perl-module-io-socket"
> +RDEPENDS:perl-module-io-socket-ip +=3D "perl-module-parent"
>  RDEPENDS:perl-module-io-socket-ip +=3D "perl-module-posix"
>  RDEPENDS:perl-module-io-socket-ip +=3D "perl-module-socket"
> -RDEPENDS:perl-module-io-socket-ip +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-io-socket +=3D "perl-module-errno"
> -RDEPENDS:perl-module-io-socket +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-io-socket +=3D "perl-module-io-handle"
> -RDEPENDS:perl-module-io-socket +=3D "perl-module-io-select"
> -RDEPENDS:perl-module-io-socket +=3D "perl-module-io-socket-inet"
> -RDEPENDS:perl-module-io-socket +=3D "perl-module-io-socket-unix"
> -RDEPENDS:perl-module-io-socket +=3D "perl-module-socket"
> -RDEPENDS:perl-module-io-socket +=3D "perl-module-strict"
> +RDEPENDS:perl-module-io-socket-unix +=3D "perl-module-carp"
>  RDEPENDS:perl-module-io-socket-unix +=3D "perl-module-io-socket"
> -RDEPENDS:perl-module-io-socket-unix +=3D "perl-module-strict"
>  RDEPENDS:perl-module-io-uncompress-adapter-bunzip2 +=3D "perl-module-byt=
es"
>  RDEPENDS:perl-module-io-uncompress-adapter-bunzip2 +=3D "perl-module-com=
press-raw-bzip2"
>  RDEPENDS:perl-module-io-uncompress-adapter-bunzip2 +=3D "perl-module-io-=
compress-base-common"
> -RDEPENDS:perl-module-io-uncompress-adapter-bunzip2 +=3D "perl-module-str=
ict"
> -RDEPENDS:perl-module-io-uncompress-adapter-bunzip2 +=3D "perl-module-war=
nings"
>  RDEPENDS:perl-module-io-uncompress-adapter-identity +=3D "perl-module-by=
tes"
>  RDEPENDS:perl-module-io-uncompress-adapter-identity +=3D "perl-module-co=
mpress-raw-zlib"
>  RDEPENDS:perl-module-io-uncompress-adapter-identity +=3D "perl-module-io=
-compress-base-common"
> -RDEPENDS:perl-module-io-uncompress-adapter-identity +=3D "perl-module-io=
-compress-zip-constants "
> -RDEPENDS:perl-module-io-uncompress-adapter-identity +=3D "perl-module-st=
rict"
> -RDEPENDS:perl-module-io-uncompress-adapter-identity +=3D "perl-module-wa=
rnings"
> +RDEPENDS:perl-module-io-uncompress-adapter-identity +=3D "perl-module-io=
-compress-zip-constants"
>  RDEPENDS:perl-module-io-uncompress-adapter-inflate +=3D "perl-module-byt=
es"
>  RDEPENDS:perl-module-io-uncompress-adapter-inflate +=3D "perl-module-com=
press-raw-zlib"
>  RDEPENDS:perl-module-io-uncompress-adapter-inflate +=3D "perl-module-io-=
compress-base-common"
> -RDEPENDS:perl-module-io-uncompress-adapter-inflate +=3D "perl-module-str=
ict"
> -RDEPENDS:perl-module-io-uncompress-adapter-inflate +=3D "perl-module-war=
nings"
>  RDEPENDS:perl-module-io-uncompress-anyinflate +=3D "perl-module-bytes"
> -RDEPENDS:perl-module-io-uncompress-anyinflate +=3D "perl-module-exporter=
 "
> +RDEPENDS:perl-module-io-uncompress-anyinflate +=3D "perl-module-exporter=
"
>  RDEPENDS:perl-module-io-uncompress-anyinflate +=3D "perl-module-io-compr=
ess-base-common"
>  RDEPENDS:perl-module-io-uncompress-anyinflate +=3D "perl-module-io-uncom=
press-adapter-inflate"
>  RDEPENDS:perl-module-io-uncompress-anyinflate +=3D "perl-module-io-uncom=
press-base"
> @@ -1086,57 +870,46 @@ RDEPENDS:perl-module-io-uncompress-anyinflate +=3D=
 "perl-module-io-uncompress-gunz
>  RDEPENDS:perl-module-io-uncompress-anyinflate +=3D "perl-module-io-uncom=
press-inflate"
>  RDEPENDS:perl-module-io-uncompress-anyinflate +=3D "perl-module-io-uncom=
press-rawinflate"
>  RDEPENDS:perl-module-io-uncompress-anyinflate +=3D "perl-module-io-uncom=
press-unzip"
> -RDEPENDS:perl-module-io-uncompress-anyinflate +=3D "perl-module-strict"
> -RDEPENDS:perl-module-io-uncompress-anyinflate +=3D "perl-module-warnings=
"
>  RDEPENDS:perl-module-io-uncompress-anyuncompress +=3D "perl-module-bytes=
"
> -RDEPENDS:perl-module-io-uncompress-anyuncompress +=3D "perl-module-expor=
ter "
> +RDEPENDS:perl-module-io-uncompress-anyuncompress +=3D "perl-module-expor=
ter"
>  RDEPENDS:perl-module-io-uncompress-anyuncompress +=3D "perl-module-io-co=
mpress-base-common"
>  RDEPENDS:perl-module-io-uncompress-anyuncompress +=3D "perl-module-io-un=
compress-base"
> -RDEPENDS:perl-module-io-uncompress-anyuncompress +=3D "perl-module-stric=
t"
> -RDEPENDS:perl-module-io-uncompress-anyuncompress +=3D "perl-module-warni=
ngs"
>  RDEPENDS:perl-module-io-uncompress-base +=3D "perl-module-bytes"
> +RDEPENDS:perl-module-io-uncompress-base +=3D "perl-module-carp"
>  RDEPENDS:perl-module-io-uncompress-base +=3D "perl-module-constant"
>  RDEPENDS:perl-module-io-uncompress-base +=3D "perl-module-io-compress-ba=
se-common"
> -RDEPENDS:perl-module-io-uncompress-base +=3D "perl-module-io-file "
> +RDEPENDS:perl-module-io-uncompress-base +=3D "perl-module-io-file"
>  RDEPENDS:perl-module-io-uncompress-base +=3D "perl-module-list-util"
> -RDEPENDS:perl-module-io-uncompress-base +=3D "perl-module-strict "
> -RDEPENDS:perl-module-io-uncompress-base +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-io-uncompress-base +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-io-uncompress-base +=3D "perl-module-symbol"
>  RDEPENDS:perl-module-io-uncompress-bunzip2 +=3D "perl-module-bytes"
> -RDEPENDS:perl-module-io-uncompress-bunzip2 +=3D "perl-module-exporter "
> +RDEPENDS:perl-module-io-uncompress-bunzip2 +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-io-uncompress-bunzip2 +=3D "perl-module-io-compress=
-base-common"
>  RDEPENDS:perl-module-io-uncompress-bunzip2 +=3D "perl-module-io-uncompre=
ss-adapter-bunzip2"
>  RDEPENDS:perl-module-io-uncompress-bunzip2 +=3D "perl-module-io-uncompre=
ss-base"
> -RDEPENDS:perl-module-io-uncompress-bunzip2 +=3D "perl-module-strict "
> -RDEPENDS:perl-module-io-uncompress-bunzip2 +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-io-uncompress-gunzip +=3D "perl-module-bytes"
>  RDEPENDS:perl-module-io-uncompress-gunzip +=3D "perl-module-compress-raw=
-zlib"
> -RDEPENDS:perl-module-io-uncompress-gunzip +=3D "perl-module-exporter "
> +RDEPENDS:perl-module-io-uncompress-gunzip +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-io-uncompress-gunzip +=3D "perl-module-io-compress-=
base-common"
>  RDEPENDS:perl-module-io-uncompress-gunzip +=3D "perl-module-io-compress-=
gzip-constants"
>  RDEPENDS:perl-module-io-uncompress-gunzip +=3D "perl-module-io-compress-=
zlib-extra"
>  RDEPENDS:perl-module-io-uncompress-gunzip +=3D "perl-module-io-uncompres=
s-rawinflate"
> -RDEPENDS:perl-module-io-uncompress-gunzip +=3D "perl-module-strict "
> -RDEPENDS:perl-module-io-uncompress-gunzip +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-io-uncompress-inflate +=3D "perl-module-bytes"
> -RDEPENDS:perl-module-io-uncompress-inflate +=3D "perl-module-exporter "
> +RDEPENDS:perl-module-io-uncompress-inflate +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-io-uncompress-inflate +=3D "perl-module-io-compress=
-base-common"
>  RDEPENDS:perl-module-io-uncompress-inflate +=3D "perl-module-io-compress=
-zlib-constants"
>  RDEPENDS:perl-module-io-uncompress-inflate +=3D "perl-module-io-uncompre=
ss-rawinflate"
> -RDEPENDS:perl-module-io-uncompress-inflate +=3D "perl-module-strict "
> -RDEPENDS:perl-module-io-uncompress-inflate +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-io-uncompress-rawinflate +=3D "perl-module-bytes"
>  RDEPENDS:perl-module-io-uncompress-rawinflate +=3D "perl-module-compress=
-raw-zlib"
> -RDEPENDS:perl-module-io-uncompress-rawinflate +=3D "perl-module-exporter=
 "
> +RDEPENDS:perl-module-io-uncompress-rawinflate +=3D "perl-module-exporter=
"
>  RDEPENDS:perl-module-io-uncompress-rawinflate +=3D "perl-module-io-compr=
ess-base-common"
>  RDEPENDS:perl-module-io-uncompress-rawinflate +=3D "perl-module-io-uncom=
press-adapter-inflate"
>  RDEPENDS:perl-module-io-uncompress-rawinflate +=3D "perl-module-io-uncom=
press-base"
> -RDEPENDS:perl-module-io-uncompress-rawinflate +=3D "perl-module-strict "
> -RDEPENDS:perl-module-io-uncompress-rawinflate +=3D "perl-module-warnings=
"
>  RDEPENDS:perl-module-io-uncompress-unzip +=3D "perl-module-bytes"
>  RDEPENDS:perl-module-io-uncompress-unzip +=3D "perl-module-compress-raw-=
zlib"
>  RDEPENDS:perl-module-io-uncompress-unzip +=3D "perl-module-constant"
>  RDEPENDS:perl-module-io-uncompress-unzip +=3D "perl-module-encode"
> -RDEPENDS:perl-module-io-uncompress-unzip +=3D "perl-module-exporter "
> +RDEPENDS:perl-module-io-uncompress-unzip +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-io-uncompress-unzip +=3D "perl-module-fcntl"
>  RDEPENDS:perl-module-io-uncompress-unzip +=3D "perl-module-io-compress-b=
ase-common"
>  RDEPENDS:perl-module-io-uncompress-unzip +=3D "perl-module-io-compress-z=
ip-constants"
> @@ -1145,61 +918,53 @@ RDEPENDS:perl-module-io-uncompress-unzip +=3D "per=
l-module-io-file"
>  RDEPENDS:perl-module-io-uncompress-unzip +=3D "perl-module-io-uncompress=
-adapter-identity"
>  RDEPENDS:perl-module-io-uncompress-unzip +=3D "perl-module-io-uncompress=
-adapter-inflate"
>  RDEPENDS:perl-module-io-uncompress-unzip +=3D "perl-module-io-uncompress=
-rawinflate"
> -RDEPENDS:perl-module-io-uncompress-unzip +=3D "perl-module-strict "
> -RDEPENDS:perl-module-io-uncompress-unzip +=3D "perl-module-time-local "
> -RDEPENDS:perl-module-io-uncompress-unzip +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-io-uncompress-unzip +=3D "perl-module-time-local"
> +RDEPENDS:perl-module-io-zlib +=3D "perl-module-carp"
>  RDEPENDS:perl-module-io-zlib +=3D "perl-module-fcntl"
>  RDEPENDS:perl-module-io-zlib +=3D "perl-module-io-handle"
> -RDEPENDS:perl-module-io-zlib +=3D "perl-module-strict"
> +RDEPENDS:perl-module-io-zlib +=3D "perl-module-symbol"
>  RDEPENDS:perl-module-io-zlib +=3D "perl-module-tie-handle"
> -RDEPENDS:perl-module-io-zlib +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-carp"
>  RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-constant"
>  RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-extutils-makemaker"
> +RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-filehandle"
>  RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-io-handle"
>  RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-io-select"
>  RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-ipc-open3"
> -RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-locale-maketext-simple"
>  RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-load"
> +RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-locale-maketext-simple"
>  RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-params-check"
>  RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-posix"
>  RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-socket"
> -RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-strict"
> +RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-symbol"
>  RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-text-parsewords"
>  RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-time-hires"
> -RDEPENDS:perl-module-ipc-cmd +=3D "perl-module-vars"
> +RDEPENDS:perl-module-ipc-msg +=3D "perl-module-carp"
>  RDEPENDS:perl-module-ipc-msg +=3D "perl-module-class-struct"
>  RDEPENDS:perl-module-ipc-msg +=3D "perl-module-ipc-sysv"
> -RDEPENDS:perl-module-ipc-msg +=3D "perl-module-strict"
> -RDEPENDS:perl-module-ipc-msg +=3D "perl-module-vars"
>  RDEPENDS:perl-module-ipc-open2 +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-ipc-open2 +=3D "perl-module-ipc-open3"
> -RDEPENDS:perl-module-ipc-open2 +=3D "perl-module-strict"
> +RDEPENDS:perl-module-ipc-open3 +=3D "perl-module-carp"
>  RDEPENDS:perl-module-ipc-open3 +=3D "perl-module-constant"
>  RDEPENDS:perl-module-ipc-open3 +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-ipc-open3 +=3D "perl-module-fcntl"
>  RDEPENDS:perl-module-ipc-open3 +=3D "perl-module-io-pipe"
>  RDEPENDS:perl-module-ipc-open3 +=3D "perl-module-posix"
> -RDEPENDS:perl-module-ipc-open3 +=3D "perl-module-strict"
> +RDEPENDS:perl-module-ipc-open3 +=3D "perl-module-symbol"
> +RDEPENDS:perl-module-ipc-semaphore +=3D "perl-module-carp"
>  RDEPENDS:perl-module-ipc-semaphore +=3D "perl-module-class-struct"
>  RDEPENDS:perl-module-ipc-semaphore +=3D "perl-module-ipc-sysv"
> -RDEPENDS:perl-module-ipc-semaphore +=3D "perl-module-strict"
> -RDEPENDS:perl-module-ipc-semaphore +=3D "perl-module-vars"
> +RDEPENDS:perl-module-ipc-sharedmem +=3D "perl-module-carp"
>  RDEPENDS:perl-module-ipc-sharedmem +=3D "perl-module-class-struct"
>  RDEPENDS:perl-module-ipc-sharedmem +=3D "perl-module-ipc-sysv"
> -RDEPENDS:perl-module-ipc-sharedmem +=3D "perl-module-strict"
> -RDEPENDS:perl-module-ipc-sharedmem +=3D "perl-module-vars"
> -RDEPENDS:perl-module-ipc-sysv +=3D "perl-module-config"
> +RDEPENDS:perl-module-ipc-sysv +=3D "perl-module-carp"
>  RDEPENDS:perl-module-ipc-sysv +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-ipc-sysv +=3D "perl-module-strict"
> -RDEPENDS:perl-module-ipc-sysv +=3D "perl-module-vars"
>  RDEPENDS:perl-module-ipc-sysv +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-json-pp-boolean +=3D "perl-module-overload"
> -RDEPENDS:perl-module-json-pp-boolean +=3D "perl-module-strict"
> -RDEPENDS:perl-module-json-pp-boolean +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-json-pp +=3D "perl-module-b"
>  RDEPENDS:perl-module-json-pp +=3D "perl-module-bytes"
> +RDEPENDS:perl-module-json-pp +=3D "perl-module-carp"
>  RDEPENDS:perl-module-json-pp +=3D "perl-module-constant"
>  RDEPENDS:perl-module-json-pp +=3D "perl-module-encode"
>  RDEPENDS:perl-module-json-pp +=3D "perl-module-exporter"
> @@ -1207,148 +972,110 @@ RDEPENDS:perl-module-json-pp +=3D "perl-module-j=
son-pp-boolean"
>  RDEPENDS:perl-module-json-pp +=3D "perl-module-math-bigfloat"
>  RDEPENDS:perl-module-json-pp +=3D "perl-module-math-bigint"
>  RDEPENDS:perl-module-json-pp +=3D "perl-module-overload"
> -RDEPENDS:perl-module-json-pp +=3D "perl-module-strict"
> -RDEPENDS:perl-module-less +=3D "perl-module-strict"
> -RDEPENDS:perl-module-less +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-lib +=3D "perl-module-config"
> -RDEPENDS:perl-module-lib +=3D "perl-module-strict"
> +RDEPENDS:perl-module-json-pp +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-json-pp-boolean +=3D "perl-module-overload"
> +RDEPENDS:perl-module-lib +=3D "perl-module-carp"
>  RDEPENDS:perl-module-list-util +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-list-util +=3D "perl-module-strict"
> -RDEPENDS:perl-module-list-util +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-list-util +=3D "perl-module-xsloader"
>  RDEPENDS:perl-module-list-util-xs +=3D "perl-module-list-util"
> -RDEPENDS:perl-module-list-util-xs +=3D "perl-module-strict"
> -RDEPENDS:perl-module-list-util-xs +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-loaded +=3D "perl-module-strict"
> -RDEPENDS:perl-module-loaded +=3D "perl-module-vars"
> -RDEPENDS:perl-module-load +=3D "perl-module-config"
> +RDEPENDS:perl-module-load +=3D "perl-module-carp"
>  RDEPENDS:perl-module-load +=3D "perl-module-constant"
> +RDEPENDS:perl-module-load +=3D "perl-module-corelist"
>  RDEPENDS:perl-module-load +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-load +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-load +=3D "perl-module-filehandle"
>  RDEPENDS:perl-module-load +=3D "perl-module-locale-maketext-simple"
> -RDEPENDS:perl-module-load +=3D "perl-module-corelist"
> -RDEPENDS:perl-module-load +=3D "perl-module-load"
> +RDEPENDS:perl-module-load +=3D "perl-module-metadata"
>  RDEPENDS:perl-module-load +=3D "perl-module-params-check"
> -RDEPENDS:perl-module-load +=3D "perl-module-strict"
> -RDEPENDS:perl-module-load +=3D "perl-module-vars"
>  RDEPENDS:perl-module-load +=3D "perl-module-version"
> -RDEPENDS:perl-module-load +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-locale-maketext-gutsloader +=3D "perl-module-locale=
-maketext"
> -RDEPENDS:perl-module-locale-maketext-guts +=3D "perl-module-locale-maket=
ext"
> +RDEPENDS:perl-module-loaded +=3D "perl-module-base"
> +RDEPENDS:perl-module-loaded +=3D "perl-module-carp"
> +RDEPENDS:perl-module-loaded +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-locale +=3D "perl-module-carp"
> +RDEPENDS:perl-module-locale-maketext +=3D "perl-module-carp"
>  RDEPENDS:perl-module-locale-maketext +=3D "perl-module-i18n-langtags"
>  RDEPENDS:perl-module-locale-maketext +=3D "perl-module-i18n-langtags-det=
ect"
>  RDEPENDS:perl-module-locale-maketext +=3D "perl-module-integer"
> -RDEPENDS:perl-module-locale-maketext +=3D "perl-module-strict"
> +RDEPENDS:perl-module-locale-maketext-guts +=3D "perl-module-locale-maket=
ext"
> +RDEPENDS:perl-module-locale-maketext-gutsloader +=3D "perl-module-locale=
-maketext"
>  RDEPENDS:perl-module-locale-maketext-simple +=3D "perl-module-base"
> -RDEPENDS:perl-module-locale-maketext-simple +=3D "perl-module-strict"
> -RDEPENDS:perl-module-locale +=3D "perl-module-config"
> -RDEPENDS:perl-module-locale +=3D "perl-module-strict"
> -RDEPENDS:perl-module-locale +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-locale-maketext-simple +=3D "perl-module-locale-mak=
etext"
> +RDEPENDS:perl-module-math-bigfloat +=3D "perl-module-carp"
>  RDEPENDS:perl-module-math-bigfloat +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-math-bigfloat +=3D "perl-module-math-bigint"
>  RDEPENDS:perl-module-math-bigfloat +=3D "perl-module-math-bigrat"
>  RDEPENDS:perl-module-math-bigfloat +=3D "perl-module-math-complex"
>  RDEPENDS:perl-module-math-bigfloat +=3D "perl-module-overload"
> -RDEPENDS:perl-module-math-bigfloat +=3D "perl-module-strict"
> -RDEPENDS:perl-module-math-bigfloat +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-math-bigfloat +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-math-bigfloat-trace +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-math-bigfloat-trace +=3D "perl-module-math-bigfloat=
"
>  RDEPENDS:perl-module-math-bigfloat-trace +=3D "perl-module-overload"
> -RDEPENDS:perl-module-math-bigfloat-trace +=3D "perl-module-strict"
> -RDEPENDS:perl-module-math-bigfloat-trace +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-math-bigint +=3D "perl-module-carp"
> +RDEPENDS:perl-module-math-bigint +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-math-bigint +=3D "perl-module-math-bigfloat"
> +RDEPENDS:perl-module-math-bigint +=3D "perl-module-math-bigrat"
> +RDEPENDS:perl-module-math-bigint +=3D "perl-module-math-complex"
> +RDEPENDS:perl-module-math-bigint +=3D "perl-module-overload"
> +RDEPENDS:perl-module-math-bigint +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-math-bigint-calc +=3D "perl-module-carp"
>  RDEPENDS:perl-module-math-bigint-calc +=3D "perl-module-constant"
>  RDEPENDS:perl-module-math-bigint-calc +=3D "perl-module-integer"
>  RDEPENDS:perl-module-math-bigint-calc +=3D "perl-module-math-bigint-lib"
> -RDEPENDS:perl-module-math-bigint-calc +=3D "perl-module-strict"
> -RDEPENDS:perl-module-math-bigint-calc +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-math-bigint-fastcalc +=3D "perl-module-config"
> +RDEPENDS:perl-module-math-bigint-fastcalc +=3D "perl-module-carp"
>  RDEPENDS:perl-module-math-bigint-fastcalc +=3D "perl-module-math-bigint-=
calc"
> -RDEPENDS:perl-module-math-bigint-fastcalc +=3D "perl-module-strict"
> -RDEPENDS:perl-module-math-bigint-fastcalc +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-math-bigint-fastcalc +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-math-bigint-lib +=3D "perl-module-carp"
>  RDEPENDS:perl-module-math-bigint-lib +=3D "perl-module-overload"
> -RDEPENDS:perl-module-math-bigint-lib +=3D "perl-module-strict"
> -RDEPENDS:perl-module-math-bigint-lib +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-math-bigint +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-math-bigint +=3D "perl-module-math-bigfloat"
> -RDEPENDS:perl-module-math-bigint +=3D "perl-module-math-bigrat"
> -RDEPENDS:perl-module-math-bigint +=3D "perl-module-math-complex"
> -RDEPENDS:perl-module-math-bigint +=3D "perl-module-overload"
> -RDEPENDS:perl-module-math-bigint +=3D "perl-module-strict"
> -RDEPENDS:perl-module-math-bigint +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-math-bigint-trace +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-math-bigint-trace +=3D "perl-module-math-bigint"
>  RDEPENDS:perl-module-math-bigint-trace +=3D "perl-module-overload"
> -RDEPENDS:perl-module-math-bigint-trace +=3D "perl-module-strict"
> -RDEPENDS:perl-module-math-bigint-trace +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-math-bigrat +=3D "perl-module-carp"
> +RDEPENDS:perl-module-math-bigrat +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-math-bigrat +=3D "perl-module-math-bigfloat"
> -RDEPENDS:perl-module-math-bigrat +=3D "perl-module-math-bigint"
>  RDEPENDS:perl-module-math-bigrat +=3D "perl-module-math-complex"
>  RDEPENDS:perl-module-math-bigrat +=3D "perl-module-overload"
> -RDEPENDS:perl-module-math-bigrat +=3D "perl-module-strict"
> -RDEPENDS:perl-module-math-bigrat +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-math-bigrat +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-math-bigrat-trace +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-math-bigrat-trace +=3D "perl-module-math-bigrat"
>  RDEPENDS:perl-module-math-bigrat-trace +=3D "perl-module-overload"
> -RDEPENDS:perl-module-math-bigrat-trace +=3D "perl-module-strict"
> -RDEPENDS:perl-module-math-bigrat-trace +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-math-complex +=3D "perl-module-config"
>  RDEPENDS:perl-module-math-complex +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-math-complex +=3D "perl-module-overload"
> -RDEPENDS:perl-module-math-complex +=3D "perl-module-strict"
> -RDEPENDS:perl-module-math-complex +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-math-complex +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-math-trig +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-math-trig +=3D "perl-module-math-complex"
> -RDEPENDS:perl-module-math-trig +=3D "perl-module-strict"
> -RDEPENDS:perl-module-memoize-anydbm-file +=3D "perl-module-strict"
> -RDEPENDS:perl-module-memoize-expire +=3D "perl-module-strict"
> -RDEPENDS:perl-module-memoize +=3D "perl-module-strict"
> +RDEPENDS:perl-module-memoize +=3D "perl-module-carp"
> +RDEPENDS:perl-module-memoize +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-memoize +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-memoize-expire +=3D "perl-module-carp"
> +RDEPENDS:perl-module-memoize-ndbm-file +=3D "perl-module-ndbm-file"
>  RDEPENDS:perl-module-memoize-sdbm-file +=3D "perl-module-sdbm-file"
> -RDEPENDS:perl-module-memoize-sdbm-file +=3D "perl-module-strict"
>  RDEPENDS:perl-module-memoize-storable +=3D "perl-module-storable"
> -RDEPENDS:perl-module-memoize-storable +=3D "perl-module-strict"
> +RDEPENDS:perl-module-metadata +=3D "perl-module-carp"
> +RDEPENDS:perl-module-metadata +=3D "perl-module-encode"
> +RDEPENDS:perl-module-metadata +=3D "perl-module-fcntl"
> +RDEPENDS:perl-module-metadata +=3D "perl-module-file-find"
> +RDEPENDS:perl-module-metadata +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-metadata +=3D "perl-module-version"
>  RDEPENDS:perl-module-mime-base64 +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-mime-base64 +=3D "perl-module-strict"
> -RDEPENDS:perl-module-mime-base64 +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-mime-base64 +=3D "perl-module-xsloader"
>  RDEPENDS:perl-module-mime-quotedprint +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-mime-quotedprint +=3D "perl-module-mime-base64"
> -RDEPENDS:perl-module-mime-quotedprint +=3D "perl-module-strict"
> -RDEPENDS:perl-module-mime-quotedprint +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-mro +=3D "perl-module-strict"
> -RDEPENDS:perl-module-mro +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-mro +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-ndbm-file +=3D "perl-module-tie-hash"
> +RDEPENDS:perl-module-ndbm-file +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-net-cmd +=3D "perl-module-carp"
>  RDEPENDS:perl-module-net-cmd +=3D "perl-module-constant"
>  RDEPENDS:perl-module-net-cmd +=3D "perl-module-errno"
>  RDEPENDS:perl-module-net-cmd +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-net-cmd +=3D "perl-module-strict"
> -RDEPENDS:perl-module-net-cmd +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-net-cmd +=3D "perl-module-symbol"
>  RDEPENDS:perl-module-net-config +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-net-config +=3D "perl-module-socket"
> -RDEPENDS:perl-module-net-config +=3D "perl-module-strict"
> -RDEPENDS:perl-module-net-config +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-net-domain +=3D "perl-module-carp"
>  RDEPENDS:perl-module-net-domain +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-net-domain +=3D "perl-module-net-config"
>  RDEPENDS:perl-module-net-domain +=3D "perl-module-posix"
>  RDEPENDS:perl-module-net-domain +=3D "perl-module-socket"
> -RDEPENDS:perl-module-net-domain +=3D "perl-module-strict"
> -RDEPENDS:perl-module-net-domain +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-net-ftp-a +=3D "perl-module-net-ftp-dataconn"
> -RDEPENDS:perl-module-net-ftp-a +=3D "perl-module-strict"
> -RDEPENDS:perl-module-net-ftp-a +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-net-ftp-dataconn +=3D "perl-module-errno"
> -RDEPENDS:perl-module-net-ftp-dataconn +=3D "perl-module-net-cmd"
> -RDEPENDS:perl-module-net-ftp-dataconn +=3D "perl-module-strict"
> -RDEPENDS:perl-module-net-ftp-dataconn +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-net-ftp-e +=3D "perl-module-net-ftp-i"
> -RDEPENDS:perl-module-net-ftp-e +=3D "perl-module-strict"
> -RDEPENDS:perl-module-net-ftp-e +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-net-ftp-i +=3D "perl-module-net-ftp-dataconn"
> -RDEPENDS:perl-module-net-ftp-i +=3D "perl-module-strict"
> -RDEPENDS:perl-module-net-ftp-i +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-net-ftp-l +=3D "perl-module-net-ftp-i"
> -RDEPENDS:perl-module-net-ftp-l +=3D "perl-module-strict"
> -RDEPENDS:perl-module-net-ftp-l +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-net-ftp +=3D "perl-module-carp"
>  RDEPENDS:perl-module-net-ftp +=3D "perl-module-constant"
>  RDEPENDS:perl-module-net-ftp +=3D "perl-module-fcntl"
>  RDEPENDS:perl-module-net-ftp +=3D "perl-module-file-basename"
> @@ -1359,25 +1086,31 @@ RDEPENDS:perl-module-net-ftp +=3D "perl-module-ne=
t-config"
>  RDEPENDS:perl-module-net-ftp +=3D "perl-module-net-ftp-a"
>  RDEPENDS:perl-module-net-ftp +=3D "perl-module-net-netrc"
>  RDEPENDS:perl-module-net-ftp +=3D "perl-module-socket"
> -RDEPENDS:perl-module-net-ftp +=3D "perl-module-strict"
>  RDEPENDS:perl-module-net-ftp +=3D "perl-module-time-local"
> -RDEPENDS:perl-module-net-ftp +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-net-ftp-a +=3D "perl-module-carp"
> +RDEPENDS:perl-module-net-ftp-a +=3D "perl-module-net-ftp-dataconn"
> +RDEPENDS:perl-module-net-ftp-dataconn +=3D "perl-module-carp"
> +RDEPENDS:perl-module-net-ftp-dataconn +=3D "perl-module-errno"
> +RDEPENDS:perl-module-net-ftp-dataconn +=3D "perl-module-net-cmd"
> +RDEPENDS:perl-module-net-ftp-e +=3D "perl-module-net-ftp-i"
> +RDEPENDS:perl-module-net-ftp-i +=3D "perl-module-carp"
> +RDEPENDS:perl-module-net-ftp-i +=3D "perl-module-net-ftp-dataconn"
> +RDEPENDS:perl-module-net-ftp-l +=3D "perl-module-net-ftp-i"
>  RDEPENDS:perl-module-net-hostent +=3D "perl-module-class-struct"
>  RDEPENDS:perl-module-net-hostent +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-net-hostent +=3D "perl-module-socket"
>  RDEPENDS:perl-module-net-netent +=3D "perl-module-class-struct"
>  RDEPENDS:perl-module-net-netent +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-net-netent +=3D "perl-module-socket"
> +RDEPENDS:perl-module-net-netrc +=3D "perl-module-carp"
>  RDEPENDS:perl-module-net-netrc +=3D "perl-module-filehandle"
> -RDEPENDS:perl-module-net-netrc +=3D "perl-module-strict"
> -RDEPENDS:perl-module-net-netrc +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-net-nntp +=3D "perl-module-carp"
>  RDEPENDS:perl-module-net-nntp +=3D "perl-module-io-socket"
>  RDEPENDS:perl-module-net-nntp +=3D "perl-module-io-socket-ip"
>  RDEPENDS:perl-module-net-nntp +=3D "perl-module-net-cmd"
>  RDEPENDS:perl-module-net-nntp +=3D "perl-module-net-config"
> -RDEPENDS:perl-module-net-nntp +=3D "perl-module-strict"
>  RDEPENDS:perl-module-net-nntp +=3D "perl-module-time-local"
> -RDEPENDS:perl-module-net-nntp +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-net-ping +=3D "perl-module-carp"
>  RDEPENDS:perl-module-net-ping +=3D "perl-module-constant"
>  RDEPENDS:perl-module-net-ping +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-net-ping +=3D "perl-module-fcntl"
> @@ -1385,310 +1118,274 @@ RDEPENDS:perl-module-net-ping +=3D "perl-module=
-filehandle"
>  RDEPENDS:perl-module-net-ping +=3D "perl-module-io-socket-inet"
>  RDEPENDS:perl-module-net-ping +=3D "perl-module-posix"
>  RDEPENDS:perl-module-net-ping +=3D "perl-module-socket"
> -RDEPENDS:perl-module-net-ping +=3D "perl-module-strict"
>  RDEPENDS:perl-module-net-ping +=3D "perl-module-time-hires"
> -RDEPENDS:perl-module-net-ping +=3D "perl-module-vars"
> +RDEPENDS:perl-module-net-pop3 +=3D "perl-module-carp"
>  RDEPENDS:perl-module-net-pop3 +=3D "perl-module-io-socket"
>  RDEPENDS:perl-module-net-pop3 +=3D "perl-module-io-socket-ip"
>  RDEPENDS:perl-module-net-pop3 +=3D "perl-module-mime-base64"
>  RDEPENDS:perl-module-net-pop3 +=3D "perl-module-net-cmd"
>  RDEPENDS:perl-module-net-pop3 +=3D "perl-module-net-config"
>  RDEPENDS:perl-module-net-pop3 +=3D "perl-module-net-netrc"
> -RDEPENDS:perl-module-net-pop3 +=3D "perl-module-strict"
> -RDEPENDS:perl-module-net-pop3 +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-net-protoent +=3D "perl-module-class-struct"
>  RDEPENDS:perl-module-net-protoent +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-net-servent +=3D "perl-module-class-struct"
>  RDEPENDS:perl-module-net-servent +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-net-smtp +=3D "perl-module-carp"
>  RDEPENDS:perl-module-net-smtp +=3D "perl-module-io-socket"
>  RDEPENDS:perl-module-net-smtp +=3D "perl-module-io-socket-ip"
>  RDEPENDS:perl-module-net-smtp +=3D "perl-module-mime-base64"
>  RDEPENDS:perl-module-net-smtp +=3D "perl-module-net-cmd"
>  RDEPENDS:perl-module-net-smtp +=3D "perl-module-net-config"
>  RDEPENDS:perl-module-net-smtp +=3D "perl-module-socket"
> -RDEPENDS:perl-module-net-smtp +=3D "perl-module-strict"
> -RDEPENDS:perl-module-net-smtp +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-net-time +=3D "perl-module-carp"
>  RDEPENDS:perl-module-net-time +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-net-time +=3D "perl-module-io-select"
>  RDEPENDS:perl-module-net-time +=3D "perl-module-io-socket"
>  RDEPENDS:perl-module-net-time +=3D "perl-module-net-config"
> -RDEPENDS:perl-module-net-time +=3D "perl-module-strict"
> -RDEPENDS:perl-module-net-time +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-next +=3D "perl-module-carp"
>  RDEPENDS:perl-module-next +=3D "perl-module-overload"
> -RDEPENDS:perl-module-next +=3D "perl-module-strict"
> -RDEPENDS:perl-module-next +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-ok +=3D "perl-module-strict"
> +RDEPENDS:perl-module-o +=3D "perl-module-b"
> +RDEPENDS:perl-module-o +=3D "perl-module-carp"
>  RDEPENDS:perl-module-ok +=3D "perl-module-test-more"
> +RDEPENDS:perl-module-opcode +=3D "perl-module-carp"
>  RDEPENDS:perl-module-opcode +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-opcode +=3D "perl-module-strict"
>  RDEPENDS:perl-module-opcode +=3D "perl-module-subs"
>  RDEPENDS:perl-module-opcode +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-open +=3D "perl-module-carp"
>  RDEPENDS:perl-module-open +=3D "perl-module-encode"
>  RDEPENDS:perl-module-open +=3D "perl-module-encoding"
> -RDEPENDS:perl-module-open +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-o +=3D "perl-module-b"
>  RDEPENDS:perl-module-ops +=3D "perl-module-opcode"
> -RDEPENDS:perl-module-overloading +=3D "perl-module-overload-numbers"
> -RDEPENDS:perl-module-overloading +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-overload +=3D "perl-module-mro"
> -RDEPENDS:perl-module-overload +=3D "perl-module-strict"
> -RDEPENDS:perl-module-overload +=3D "perl-module-warnings-register"
> +RDEPENDS:perl-module-overloading +=3D "perl-module-overload-numbers"
> +RDEPENDS:perl-module-params-check +=3D "perl-module-carp"
>  RDEPENDS:perl-module-params-check +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-params-check +=3D "perl-module-locale-maketext-simp=
le"
> -RDEPENDS:perl-module-params-check +=3D "perl-module-strict"
> -RDEPENDS:perl-module-params-check +=3D "perl-module-vars"
> -RDEPENDS:perl-module-parent +=3D "perl-module-strict"
> -RDEPENDS:perl-module-perlfaq +=3D "perl-module-strict"
> -RDEPENDS:perl-module-perlfaq +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-perlio-encoding +=3D "perl-module-strict"
> +RDEPENDS:perl-module-parse-cpan-meta +=3D "perl-module-carp"
> +RDEPENDS:perl-module-parse-cpan-meta +=3D "perl-module-cpan"
> +RDEPENDS:perl-module-parse-cpan-meta +=3D "perl-module-encode"
> +RDEPENDS:perl-module-parse-cpan-meta +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-perl-ostype +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-perl5db +=3D "perl-module-cwd"
> +RDEPENDS:perl-module-perl5db +=3D "perl-module-feature"
> +RDEPENDS:perl-module-perl5db +=3D "perl-module-io-socket"
> +RDEPENDS:perl-module-perl5db +=3D "perl-module-meta-notation"
> +RDEPENDS:perl-module-perl5db +=3D "perl-module-mro"
> +RDEPENDS:perl-module-perl5db +=3D "perl-module-term-readline"
> +RDEPENDS:perl-module-perl5db +=3D "perl-module-threads"
> +RDEPENDS:perl-module-perl5db +=3D "perl-module-threads-shared"
>  RDEPENDS:perl-module-perlio-encoding +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-perlio-mmap +=3D "perl-module-strict"
> -RDEPENDS:perl-module-perlio-mmap +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-perlio-mmap +=3D "perl-module-xsloader"
>  RDEPENDS:perl-module-perlio-via +=3D "perl-module-xsloader"
>  RDEPENDS:perl-module-perlio-via-quotedprint +=3D "perl-module-mime-quote=
dprint"
> -RDEPENDS:perl-module-perlio-via-quotedprint +=3D "perl-module-strict"
>  RDEPENDS:perl-module-pod-checker +=3D "perl-module-base"
> +RDEPENDS:perl-module-pod-checker +=3D "perl-module-carp"
>  RDEPENDS:perl-module-pod-checker +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-pod-checker +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-checker +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-checker +=3D "perl-module-pod-simple-methody"
>  RDEPENDS:perl-module-pod-escapes +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-pod-escapes +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-escapes +=3D "perl-module-vars"
> -RDEPENDS:perl-module-pod-escapes +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-pod-functions +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-pod-functions +=3D "perl-module-strict"
> +RDEPENDS:perl-module-pod-html +=3D "perl-module-cwd"
> +RDEPENDS:perl-module-pod-html +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-pod-html +=3D "perl-module-file-basename"
> +RDEPENDS:perl-module-pod-html +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-pod-html +=3D "perl-module-file-spec-unix"
> +RDEPENDS:perl-module-pod-html +=3D "perl-module-locale"
> +RDEPENDS:perl-module-pod-html +=3D "perl-module-parent"
> +RDEPENDS:perl-module-pod-html +=3D "perl-module-pod-html-util"
> +RDEPENDS:perl-module-pod-html +=3D "perl-module-pod-simple-search"
> +RDEPENDS:perl-module-pod-html +=3D "perl-module-pod-simple-simpletree"
> +RDEPENDS:perl-module-pod-html +=3D "perl-module-pod-simple-xhtml"
> +RDEPENDS:perl-module-pod-html-util +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-pod-html-util +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-pod-html-util +=3D "perl-module-file-spec-unix"
> +RDEPENDS:perl-module-pod-html-util +=3D "perl-module-getopt-long"
> +RDEPENDS:perl-module-pod-html-util +=3D "perl-module-locale"
> +RDEPENDS:perl-module-pod-html-util +=3D "perl-module-pod-simple-xhtml"
> +RDEPENDS:perl-module-pod-html-util +=3D "perl-module-text-tabs"
> +RDEPENDS:perl-module-pod-man +=3D "perl-module-carp"
>  RDEPENDS:perl-module-pod-man +=3D "perl-module-file-basename"
> +RDEPENDS:perl-module-pod-man +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-pod-man +=3D "perl-module-parent"
>  RDEPENDS:perl-module-pod-man +=3D "perl-module-perlio"
>  RDEPENDS:perl-module-pod-man +=3D "perl-module-pod-simple"
> -RDEPENDS:perl-module-pod-man +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-man +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-pod-parselink +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-pod-parselink +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-parselink +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-pod-perldoc-baseto +=3D "perl-module-config"
> -RDEPENDS:perl-module-pod-perldoc-baseto +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-perldoc-baseto +=3D "perl-module-vars"
> -RDEPENDS:perl-module-pod-perldoc-baseto +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-pod-perldoc-getoptsoo +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-perldoc-getoptsoo +=3D "perl-module-vars"
> -RDEPENDS:perl-module-pod-perldoc +=3D "perl-module-config"
> +RDEPENDS:perl-module-pod-perldoc +=3D "perl-module-carp"
>  RDEPENDS:perl-module-pod-perldoc +=3D "perl-module-encode"
>  RDEPENDS:perl-module-pod-perldoc +=3D "perl-module-fcntl"
>  RDEPENDS:perl-module-pod-perldoc +=3D "perl-module-file-basename"
> +RDEPENDS:perl-module-pod-perldoc +=3D "perl-module-file-spec-functions"
>  RDEPENDS:perl-module-pod-perldoc +=3D "perl-module-file-temp"
> +RDEPENDS:perl-module-pod-perldoc +=3D "perl-module-http-tiny"
>  RDEPENDS:perl-module-pod-perldoc +=3D "perl-module-pod-perldoc-getoptsoo=
"
> -RDEPENDS:perl-module-pod-perldoc +=3D "perl-module-strict"
>  RDEPENDS:perl-module-pod-perldoc +=3D "perl-module-text-parsewords"
> -RDEPENDS:perl-module-pod-perldoc +=3D "perl-module-vars"
> -RDEPENDS:perl-module-pod-perldoc +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-perldoc-baseto +=3D "perl-module-carp"
> +RDEPENDS:perl-module-pod-perldoc-baseto +=3D "perl-module-file-spec-func=
tions"
>  RDEPENDS:perl-module-pod-perldoc-toansi +=3D "perl-module-parent"
> +RDEPENDS:perl-module-pod-perldoc-toansi +=3D "perl-module-pod-perldoc-ba=
seto"
>  RDEPENDS:perl-module-pod-perldoc-toansi +=3D "perl-module-pod-text-color=
"
> -RDEPENDS:perl-module-pod-perldoc-toansi +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-perldoc-toansi +=3D "perl-module-vars"
> -RDEPENDS:perl-module-pod-perldoc-toansi +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-pod-perldoc-tochecker +=3D "perl-module-pod-checker=
"
> -RDEPENDS:perl-module-pod-perldoc-tochecker +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-perldoc-tochecker +=3D "perl-module-vars"
> -RDEPENDS:perl-module-pod-perldoc-tochecker +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-pod-perldoc-toman +=3D "perl-module-encode"
> +RDEPENDS:perl-module-pod-perldoc-toman +=3D "perl-module-file-spec-funct=
ions"
>  RDEPENDS:perl-module-pod-perldoc-toman +=3D "perl-module-io-handle"
>  RDEPENDS:perl-module-pod-perldoc-toman +=3D "perl-module-io-select"
>  RDEPENDS:perl-module-pod-perldoc-toman +=3D "perl-module-ipc-open3"
>  RDEPENDS:perl-module-pod-perldoc-toman +=3D "perl-module-parent"
>  RDEPENDS:perl-module-pod-perldoc-toman +=3D "perl-module-pod-man"
> +RDEPENDS:perl-module-pod-perldoc-toman +=3D "perl-module-pod-perldoc-bas=
eto"
>  RDEPENDS:perl-module-pod-perldoc-toman +=3D "perl-module-pod-perldoc-top=
od"
> -RDEPENDS:perl-module-pod-perldoc-toman +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-perldoc-toman +=3D "perl-module-vars"
> -RDEPENDS:perl-module-pod-perldoc-toman +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-perldoc-toman +=3D "perl-module-symbol"
>  RDEPENDS:perl-module-pod-perldoc-tonroff +=3D "perl-module-parent"
>  RDEPENDS:perl-module-pod-perldoc-tonroff +=3D "perl-module-pod-man"
> -RDEPENDS:perl-module-pod-perldoc-tonroff +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-perldoc-tonroff +=3D "perl-module-vars"
> -RDEPENDS:perl-module-pod-perldoc-tonroff +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-perldoc-tonroff +=3D "perl-module-pod-perldoc-b=
aseto"
>  RDEPENDS:perl-module-pod-perldoc-topod +=3D "perl-module-parent"
> -RDEPENDS:perl-module-pod-perldoc-topod +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-perldoc-topod +=3D "perl-module-vars"
> -RDEPENDS:perl-module-pod-perldoc-topod +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-perldoc-topod +=3D "perl-module-pod-perldoc-bas=
eto"
>  RDEPENDS:perl-module-pod-perldoc-tortf +=3D "perl-module-parent"
> -RDEPENDS:perl-module-pod-perldoc-tortf +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-perldoc-tortf +=3D "perl-module-vars"
> -RDEPENDS:perl-module-pod-perldoc-tortf +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-perldoc-tortf +=3D "perl-module-pod-simple-rtf"
>  RDEPENDS:perl-module-pod-perldoc-toterm +=3D "perl-module-parent"
> +RDEPENDS:perl-module-pod-perldoc-toterm +=3D "perl-module-pod-perldoc-ba=
seto"
>  RDEPENDS:perl-module-pod-perldoc-toterm +=3D "perl-module-pod-text-termc=
ap"
> -RDEPENDS:perl-module-pod-perldoc-toterm +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-perldoc-toterm +=3D "perl-module-vars"
> -RDEPENDS:perl-module-pod-perldoc-toterm +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-pod-perldoc-totext +=3D "perl-module-parent"
> +RDEPENDS:perl-module-pod-perldoc-totext +=3D "perl-module-pod-perldoc-ba=
seto"
>  RDEPENDS:perl-module-pod-perldoc-totext +=3D "perl-module-pod-text"
> -RDEPENDS:perl-module-pod-perldoc-totext +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-perldoc-totext +=3D "perl-module-vars"
> -RDEPENDS:perl-module-pod-perldoc-totext +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-perldoc-totk +=3D "perl-module-file-spec-functi=
ons"
> +RDEPENDS:perl-module-pod-perldoc-totk +=3D "perl-module-parent"
> +RDEPENDS:perl-module-pod-perldoc-totk +=3D "perl-module-pod-perldoc"
> +RDEPENDS:perl-module-pod-perldoc-totk +=3D "perl-module-pod-perldoc-base=
to"
>  RDEPENDS:perl-module-pod-perldoc-toxml +=3D "perl-module-parent"
> -RDEPENDS:perl-module-pod-perldoc-toxml +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-perldoc-toxml +=3D "perl-module-vars"
> -RDEPENDS:perl-module-pod-perldoc-toxml +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-perldoc-toxml +=3D "perl-module-pod-simple-xmlo=
utstream"
> +RDEPENDS:perl-module-pod-simple +=3D "perl-module-carp"
> +RDEPENDS:perl-module-pod-simple +=3D "perl-module-integer"
> +RDEPENDS:perl-module-pod-simple +=3D "perl-module-pod-escapes"
> +RDEPENDS:perl-module-pod-simple +=3D "perl-module-pod-simple-blackbox"
> +RDEPENDS:perl-module-pod-simple +=3D "perl-module-pod-simple-linksection=
"
> +RDEPENDS:perl-module-pod-simple +=3D "perl-module-pod-simple-tiedoutfh"
> +RDEPENDS:perl-module-pod-simple +=3D "perl-module-symbol"
> +RDEPENDS:perl-module-pod-simple-blackbox +=3D "perl-module-carp"
>  RDEPENDS:perl-module-pod-simple-blackbox +=3D "perl-module-if"
>  RDEPENDS:perl-module-pod-simple-blackbox +=3D "perl-module-integer"
>  RDEPENDS:perl-module-pod-simple-blackbox +=3D "perl-module-pod-simple"
>  RDEPENDS:perl-module-pod-simple-blackbox +=3D "perl-module-pod-simple-tr=
anscode"
> -RDEPENDS:perl-module-pod-simple-blackbox +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-simple-blackbox +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-simple-checker +=3D "perl-module-carp"
>  RDEPENDS:perl-module-pod-simple-checker +=3D "perl-module-pod-simple"
>  RDEPENDS:perl-module-pod-simple-checker +=3D "perl-module-pod-simple-met=
hody"
> -RDEPENDS:perl-module-pod-simple-checker +=3D "perl-module-strict"
>  RDEPENDS:perl-module-pod-simple-checker +=3D "perl-module-text-wrap"
> -RDEPENDS:perl-module-pod-simple-checker +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-simple-debug +=3D "perl-module-carp"
>  RDEPENDS:perl-module-pod-simple-debug +=3D "perl-module-pod-simple"
> -RDEPENDS:perl-module-pod-simple-debug +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-simple-debug +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-simple-dumpastext +=3D "perl-module-carp"
>  RDEPENDS:perl-module-pod-simple-dumpastext +=3D "perl-module-pod-simple"
> -RDEPENDS:perl-module-pod-simple-dumpastext +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-simple-dumpastext +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-simple-dumpasxml +=3D "perl-module-carp"
>  RDEPENDS:perl-module-pod-simple-dumpasxml +=3D "perl-module-pod-simple"
> -RDEPENDS:perl-module-pod-simple-dumpasxml +=3D "perl-module-strict"
>  RDEPENDS:perl-module-pod-simple-dumpasxml +=3D "perl-module-text-wrap"
> -RDEPENDS:perl-module-pod-simple-dumpasxml +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-simple-html +=3D "perl-module-carp"
> +RDEPENDS:perl-module-pod-simple-html +=3D "perl-module-pod-simple-pullpa=
rser"
> +RDEPENDS:perl-module-pod-simple-htmlbatch +=3D "perl-module-carp"
> +RDEPENDS:perl-module-pod-simple-htmlbatch +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-pod-simple-htmlbatch +=3D "perl-module-pod-simple-h=
tml"
> +RDEPENDS:perl-module-pod-simple-htmlbatch +=3D "perl-module-pod-simple-p=
rogress"
> +RDEPENDS:perl-module-pod-simple-htmlbatch +=3D "perl-module-pod-simple-s=
earch"
> +RDEPENDS:perl-module-pod-simple-htmlbatch +=3D "perl-module-symbol"
> +RDEPENDS:perl-module-pod-simple-htmllegacy +=3D "perl-module-getopt-long=
"
> +RDEPENDS:perl-module-pod-simple-htmllegacy +=3D "perl-module-pod-simple-=
html"
>  RDEPENDS:perl-module-pod-simple-justpod +=3D "perl-module-pod-simple-met=
hody"
> -RDEPENDS:perl-module-pod-simple-justpod +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-simple-justpod +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-pod-simple-linksection +=3D "perl-module-overload"
>  RDEPENDS:perl-module-pod-simple-linksection +=3D "perl-module-pod-simple=
-blackbox"
> -RDEPENDS:perl-module-pod-simple-linksection +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-simple-linksection +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-pod-simple-methody +=3D "perl-module-pod-simple"
> -RDEPENDS:perl-module-pod-simple-methody +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-simple-methody +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-pod-simple +=3D "perl-module-integer"
> -RDEPENDS:perl-module-pod-simple +=3D "perl-module-pod-escapes"
> -RDEPENDS:perl-module-pod-simple +=3D "perl-module-pod-simple-blackbox"
> -RDEPENDS:perl-module-pod-simple +=3D "perl-module-pod-simple-linksection=
"
> -RDEPENDS:perl-module-pod-simple +=3D "perl-module-pod-simple-tiedoutfh"
> -RDEPENDS:perl-module-pod-simple +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-simple +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-pod-simple-progress +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-simple-progress +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-pod-simple-pullparserendtoken +=3D "perl-module-pod=
-simple-pullparsertoken"
> -RDEPENDS:perl-module-pod-simple-pullparserendtoken +=3D "perl-module-str=
ict"
> -RDEPENDS:perl-module-pod-simple-pullparserendtoken +=3D "perl-module-war=
nings"
> +RDEPENDS:perl-module-pod-simple-pullparser +=3D "perl-module-carp"
>  RDEPENDS:perl-module-pod-simple-pullparser +=3D "perl-module-pod-simple"
>  RDEPENDS:perl-module-pod-simple-pullparser +=3D "perl-module-pod-simple-=
pullparserendtoken"
>  RDEPENDS:perl-module-pod-simple-pullparser +=3D "perl-module-pod-simple-=
pullparserstarttoken"
>  RDEPENDS:perl-module-pod-simple-pullparser +=3D "perl-module-pod-simple-=
pullparsertexttoken"
> -RDEPENDS:perl-module-pod-simple-pullparser +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-simple-pullparser +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-simple-pullparserendtoken +=3D "perl-module-pod=
-simple-pullparsertoken"
> +RDEPENDS:perl-module-pod-simple-pullparserstarttoken +=3D "perl-module-c=
arp"
>  RDEPENDS:perl-module-pod-simple-pullparserstarttoken +=3D "perl-module-p=
od-simple-pullparsertoken"
> -RDEPENDS:perl-module-pod-simple-pullparserstarttoken +=3D "perl-module-s=
trict"
> -RDEPENDS:perl-module-pod-simple-pullparserstarttoken +=3D "perl-module-w=
arnings"
>  RDEPENDS:perl-module-pod-simple-pullparsertexttoken +=3D "perl-module-po=
d-simple-pullparsertoken"
> -RDEPENDS:perl-module-pod-simple-pullparsertexttoken +=3D "perl-module-st=
rict"
> -RDEPENDS:perl-module-pod-simple-pullparsertexttoken +=3D "perl-module-wa=
rnings"
> -RDEPENDS:perl-module-pod-simple-pullparsertoken +=3D "perl-module-strict=
"
> -RDEPENDS:perl-module-pod-simple-pullparsertoken +=3D "perl-module-warnin=
gs"
> +RDEPENDS:perl-module-pod-simple-rtf +=3D "perl-module-carp"
>  RDEPENDS:perl-module-pod-simple-rtf +=3D "perl-module-if"
>  RDEPENDS:perl-module-pod-simple-rtf +=3D "perl-module-integer"
>  RDEPENDS:perl-module-pod-simple-rtf +=3D "perl-module-pod-simple-pullpar=
ser"
> -RDEPENDS:perl-module-pod-simple-rtf +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-simple-rtf +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-pod-simple-search +=3D "perl-module-config"
> +RDEPENDS:perl-module-pod-simple-search +=3D "perl-module-carp"
>  RDEPENDS:perl-module-pod-simple-search +=3D "perl-module-cwd"
>  RDEPENDS:perl-module-pod-simple-search +=3D "perl-module-file-basename"
> -RDEPENDS:perl-module-pod-simple-search +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-simple-search +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-simple-search +=3D "perl-module-file-spec"
> +RDEPENDS:perl-module-pod-simple-simpletree +=3D "perl-module-carp"
>  RDEPENDS:perl-module-pod-simple-simpletree +=3D "perl-module-pod-simple"
> -RDEPENDS:perl-module-pod-simple-simpletree +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-simple-simpletree +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-pod-simple-textcontent +=3D "perl-module-pod-simple=
"
> -RDEPENDS:perl-module-pod-simple-textcontent +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-simple-textcontent +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-simple-text +=3D "perl-module-carp"
>  RDEPENDS:perl-module-pod-simple-text +=3D "perl-module-pod-simple"
>  RDEPENDS:perl-module-pod-simple-text +=3D "perl-module-pod-simple-method=
y"
> -RDEPENDS:perl-module-pod-simple-text +=3D "perl-module-strict"
>  RDEPENDS:perl-module-pod-simple-text +=3D "perl-module-text-wrap"
> -RDEPENDS:perl-module-pod-simple-text +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-pod-simple-tiedoutfh +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-simple-tiedoutfh +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-pod-simple-transcodedumb +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-simple-transcodedumb +=3D "perl-module-warnings=
"
> -RDEPENDS:perl-module-pod-simple-transcode +=3D "perl-module-strict"
> +RDEPENDS:perl-module-pod-simple-textcontent +=3D "perl-module-carp"
> +RDEPENDS:perl-module-pod-simple-textcontent +=3D "perl-module-pod-simple=
"
> +RDEPENDS:perl-module-pod-simple-tiedoutfh +=3D "perl-module-carp"
> +RDEPENDS:perl-module-pod-simple-tiedoutfh +=3D "perl-module-symbol"
>  RDEPENDS:perl-module-pod-simple-transcodesmart +=3D "perl-module-encode"
>  RDEPENDS:perl-module-pod-simple-transcodesmart +=3D "perl-module-pod-sim=
ple"
> -RDEPENDS:perl-module-pod-simple-transcodesmart +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-simple-transcodesmart +=3D "perl-module-warning=
s"
> +RDEPENDS:perl-module-pod-simple-xhtml +=3D "perl-module-pod-simple-metho=
dy"
> +RDEPENDS:perl-module-pod-simple-xmloutstream +=3D "perl-module-carp"
>  RDEPENDS:perl-module-pod-simple-xmloutstream +=3D "perl-module-pod-simpl=
e"
> -RDEPENDS:perl-module-pod-simple-xmloutstream +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-simple-xmloutstream +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-pod-text-color +=3D "perl-module-pod-text"
> -RDEPENDS:perl-module-pod-text-color +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-text-color +=3D "perl-module-term-ansicolor"
> -RDEPENDS:perl-module-pod-text-color +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-pod-text-overstrike +=3D "perl-module-pod-text"
> -RDEPENDS:perl-module-pod-text-overstrike +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-text-overstrike +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-text +=3D "perl-module-carp"
>  RDEPENDS:perl-module-pod-text +=3D "perl-module-encode"
>  RDEPENDS:perl-module-pod-text +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-pod-text +=3D "perl-module-parent"
>  RDEPENDS:perl-module-pod-text +=3D "perl-module-perlio"
>  RDEPENDS:perl-module-pod-text +=3D "perl-module-pod-simple"
> -RDEPENDS:perl-module-pod-text +=3D "perl-module-strict"
> -RDEPENDS:perl-module-pod-text +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-pod-text-color +=3D "perl-module-parent"
> +RDEPENDS:perl-module-pod-text-color +=3D "perl-module-pod-text"
> +RDEPENDS:perl-module-pod-text-color +=3D "perl-module-term-ansicolor"
> +RDEPENDS:perl-module-pod-text-overstrike +=3D "perl-module-parent"
> +RDEPENDS:perl-module-pod-text-overstrike +=3D "perl-module-pod-text"
> +RDEPENDS:perl-module-pod-text-termcap +=3D "perl-module-parent"
>  RDEPENDS:perl-module-pod-text-termcap +=3D "perl-module-pod-text"
>  RDEPENDS:perl-module-pod-text-termcap +=3D "perl-module-posix"
> -RDEPENDS:perl-module-pod-text-termcap +=3D "perl-module-strict"
>  RDEPENDS:perl-module-pod-text-termcap +=3D "perl-module-term-cap"
> -RDEPENDS:perl-module-pod-text-termcap +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-pod-usage +=3D "perl-module-config"
> +RDEPENDS:perl-module-pod-usage +=3D "perl-module-carp"
>  RDEPENDS:perl-module-pod-usage +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-pod-usage +=3D "perl-module-strict"
> +RDEPENDS:perl-module-pod-usage +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-posix +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-posix +=3D "perl-module-fcntl"
> -RDEPENDS:perl-module-posix +=3D "perl-module-strict"
>  RDEPENDS:perl-module-posix +=3D "perl-module-tie-hash"
> -RDEPENDS:perl-module-posix +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-posix +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-re +=3D "perl-module-carp"
>  RDEPENDS:perl-module-re +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-re +=3D "perl-module-strict"
>  RDEPENDS:perl-module-re +=3D "perl-module-term-cap"
> -RDEPENDS:perl-module-re +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-re +=3D "perl-module-xsloader"
>  RDEPENDS:perl-module-safe +=3D "perl-module-b"
> +RDEPENDS:perl-module-safe +=3D "perl-module-carp"
>  RDEPENDS:perl-module-safe +=3D "perl-module-opcode"
> -RDEPENDS:perl-module-safe +=3D "perl-module-strict"
> +RDEPENDS:perl-module-safe +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-safe +=3D "perl-module-utf8"
> +RDEPENDS:perl-module-scalar-util +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-scalar-util +=3D "perl-module-list-util"
>  RDEPENDS:perl-module-sdbm-file +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-sdbm-file +=3D "perl-module-strict"
>  RDEPENDS:perl-module-sdbm-file +=3D "perl-module-tie-hash"
> -RDEPENDS:perl-module-sdbm-file +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-sdbm-file +=3D "perl-module-xsloader"
>  RDEPENDS:perl-module-search-dict +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-search-dict +=3D "perl-module-feature"
> -RDEPENDS:perl-module-search-dict +=3D "perl-module-strict"
> +RDEPENDS:perl-module-selectsaver +=3D "perl-module-symbol"
>  RDEPENDS:perl-module-selfloader +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-selfloader +=3D "perl-module-io-handle"
> -RDEPENDS:perl-module-selfloader +=3D "perl-module-strict"
> +RDEPENDS:perl-module-sigtrap +=3D "perl-module-carp"
> +RDEPENDS:perl-module-sigtrap +=3D "perl-module-meta-notation"
> +RDEPENDS:perl-module-sigtrap +=3D "perl-module-symbol"
> +RDEPENDS:perl-module-socket +=3D "perl-module-carp"
>  RDEPENDS:perl-module-socket +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-socket +=3D "perl-module-strict"
> -RDEPENDS:perl-module-socket +=3D "perl-module-warnings-register"
> +RDEPENDS:perl-module-socket +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-socket +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-sort +=3D "perl-module-strict"
> -RDEPENDS:perl-module-sort +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-sort +=3D "perl-module-carp"
> +RDEPENDS:perl-module-source-encoding +=3D "perl-module-utf8"
> +RDEPENDS:perl-module-stable +=3D "perl-module-carp"
>  RDEPENDS:perl-module-stable +=3D "perl-module-experimental"
> -RDEPENDS:perl-module-stable +=3D "perl-module-strict"
>  RDEPENDS:perl-module-stable +=3D "perl-module-version"
> -RDEPENDS:perl-module-stable +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-storable +=3D "perl-module-carp"
>  RDEPENDS:perl-module-storable +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-storable +=3D "perl-module-io-file"
> -RDEPENDS:perl-module-subs +=3D "perl-module-strict"
> -RDEPENDS:perl-module-subs +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-storable +=3D "perl-module-fcntl"
> +RDEPENDS:perl-module-storable +=3D "perl-module-xsloader"
>  RDEPENDS:perl-module-sub-util +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-sub-util +=3D "perl-module-list-util"
> -RDEPENDS:perl-module-sub-util +=3D "perl-module-strict"
> -RDEPENDS:perl-module-sub-util +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-symbol +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-sys-hostname +=3D "perl-module-carp"
>  RDEPENDS:perl-module-sys-hostname +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-sys-hostname +=3D "perl-module-posix"
> -RDEPENDS:perl-module-sys-hostname +=3D "perl-module-strict"
> -RDEPENDS:perl-module-sys-hostname +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-sys-hostname +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-sys-syslog +=3D "perl-module-config"
> +RDEPENDS:perl-module-sys-syslog +=3D "perl-module-carp"
>  RDEPENDS:perl-module-sys-syslog +=3D "perl-module-constant"
>  RDEPENDS:perl-module-sys-syslog +=3D "perl-module-dynaloader"
>  RDEPENDS:perl-module-sys-syslog +=3D "perl-module-exporter"
> @@ -1696,117 +1393,111 @@ RDEPENDS:perl-module-sys-syslog +=3D "perl-modu=
le-fcntl"
>  RDEPENDS:perl-module-sys-syslog +=3D "perl-module-file-basename"
>  RDEPENDS:perl-module-sys-syslog +=3D "perl-module-posix"
>  RDEPENDS:perl-module-sys-syslog +=3D "perl-module-socket"
> -RDEPENDS:perl-module-sys-syslog +=3D "perl-module-strict"
> -RDEPENDS:perl-module-sys-syslog +=3D "perl-module-sys-hostname"
> -RDEPENDS:perl-module-sys-syslog +=3D "perl-module-vars"
> -RDEPENDS:perl-module-sys-syslog +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-sys-syslog +=3D "perl-module-warnings-register"
>  RDEPENDS:perl-module-sys-syslog +=3D "perl-module-xsloader"
>  RDEPENDS:perl-module-tap-base +=3D "perl-module-base"
>  RDEPENDS:perl-module-tap-base +=3D "perl-module-constant"
> -RDEPENDS:perl-module-tap-base +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-base +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-tap-base +=3D "perl-module-tap-object"
>  RDEPENDS:perl-module-tap-formatter-base +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-formatter-base +=3D "perl-module-config"
>  RDEPENDS:perl-module-tap-formatter-base +=3D "perl-module-posix"
> -RDEPENDS:perl-module-tap-formatter-base +=3D "perl-module-strict"
> +RDEPENDS:perl-module-tap-formatter-base +=3D "perl-module-tap-base"
>  RDEPENDS:perl-module-tap-formatter-base +=3D "perl-module-tap-formatter-=
color"
> -RDEPENDS:perl-module-tap-formatter-base +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-tap-formatter-color +=3D "perl-module-base"
>  RDEPENDS:perl-module-tap-formatter-color +=3D "perl-module-constant"
> -RDEPENDS:perl-module-tap-formatter-color +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-formatter-color +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-tap-formatter-color +=3D "perl-module-tap-object"
> +RDEPENDS:perl-module-tap-formatter-console +=3D "perl-module-base"
> +RDEPENDS:perl-module-tap-formatter-console +=3D "perl-module-posix"
> +RDEPENDS:perl-module-tap-formatter-console +=3D "perl-module-tap-formatt=
er-base"
>  RDEPENDS:perl-module-tap-formatter-console-parallelsession +=3D "perl-mo=
dule-base"
> +RDEPENDS:perl-module-tap-formatter-console-parallelsession +=3D "perl-mo=
dule-carp"
>  RDEPENDS:perl-module-tap-formatter-console-parallelsession +=3D "perl-mo=
dule-constant"
>  RDEPENDS:perl-module-tap-formatter-console-parallelsession +=3D "perl-mo=
dule-file-path"
> -RDEPENDS:perl-module-tap-formatter-console-parallelsession +=3D "perl-mo=
dule-strict"
> -RDEPENDS:perl-module-tap-formatter-console-parallelsession +=3D "perl-mo=
dule-warnings"
> -RDEPENDS:perl-module-tap-formatter-console +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-formatter-console +=3D "perl-module-posix"
> -RDEPENDS:perl-module-tap-formatter-console +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-formatter-console +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-tap-formatter-console-parallelsession +=3D "perl-mo=
dule-file-spec"
> +RDEPENDS:perl-module-tap-formatter-console-parallelsession +=3D "perl-mo=
dule-tap-formatter-console-session"
>  RDEPENDS:perl-module-tap-formatter-console-session +=3D "perl-module-bas=
e"
> -RDEPENDS:perl-module-tap-formatter-console-session +=3D "perl-module-str=
ict"
> -RDEPENDS:perl-module-tap-formatter-console-session +=3D "perl-module-war=
nings"
> +RDEPENDS:perl-module-tap-formatter-console-session +=3D "perl-module-tap=
-formatter-session"
>  RDEPENDS:perl-module-tap-formatter-file +=3D "perl-module-base"
>  RDEPENDS:perl-module-tap-formatter-file +=3D "perl-module-posix"
> -RDEPENDS:perl-module-tap-formatter-file +=3D "perl-module-strict"
> +RDEPENDS:perl-module-tap-formatter-file +=3D "perl-module-tap-formatter-=
base"
>  RDEPENDS:perl-module-tap-formatter-file +=3D "perl-module-tap-formatter-=
file-session"
> -RDEPENDS:perl-module-tap-formatter-file +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-tap-formatter-file-session +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-formatter-file-session +=3D "perl-module-strict=
"
> -RDEPENDS:perl-module-tap-formatter-file-session +=3D "perl-module-warnin=
gs"
> +RDEPENDS:perl-module-tap-formatter-file-session +=3D "perl-module-tap-fo=
rmatter-session"
>  RDEPENDS:perl-module-tap-formatter-session +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-formatter-session +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-formatter-session +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-tap-harness-env +=3D "perl-module-constant"
> -RDEPENDS:perl-module-tap-harness-env +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-harness-env +=3D "perl-module-tap-object"
> -RDEPENDS:perl-module-tap-harness-env +=3D "perl-module-text-parsewords"
> -RDEPENDS:perl-module-tap-harness-env +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-tap-formatter-session +=3D "perl-module-tap-base"
>  RDEPENDS:perl-module-tap-harness +=3D "perl-module-base"
> +RDEPENDS:perl-module-tap-harness +=3D "perl-module-carp"
>  RDEPENDS:perl-module-tap-harness +=3D "perl-module-file-path"
> +RDEPENDS:perl-module-tap-harness +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-tap-harness +=3D "perl-module-io-handle"
> -RDEPENDS:perl-module-tap-harness +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-harness +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-tap-object +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-object +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-tap-harness +=3D "perl-module-tap-base"
> +RDEPENDS:perl-module-tap-harness-env +=3D "perl-module-constant"
> +RDEPENDS:perl-module-tap-harness-env +=3D "perl-module-tap-object"
> +RDEPENDS:perl-module-tap-harness-env +=3D "perl-module-text-parsewords"
> +RDEPENDS:perl-module-tap-object +=3D "perl-module-carp"
> +RDEPENDS:perl-module-tap-parser +=3D "perl-module-base"
> +RDEPENDS:perl-module-tap-parser +=3D "perl-module-carp"
> +RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-base"
> +RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-grammar"
> +RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-iterator"
> +RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-iteratorfac=
tory"
> +RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-result"
> +RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-resultfacto=
ry"
> +RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-source"
> +RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-sourcehandl=
er-executable"
> +RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-sourcehandl=
er-file"
> +RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-sourcehandl=
er-handle"
> +RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-sourcehandl=
er-perl"
> +RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-sourcehandl=
er-rawtap"
>  RDEPENDS:perl-module-tap-parser-aggregator +=3D "perl-module-base"
>  RDEPENDS:perl-module-tap-parser-aggregator +=3D "perl-module-benchmark"
> -RDEPENDS:perl-module-tap-parser-aggregator +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-aggregator +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-tap-parser-aggregator +=3D "perl-module-carp"
> +RDEPENDS:perl-module-tap-parser-aggregator +=3D "perl-module-tap-object"
>  RDEPENDS:perl-module-tap-parser-grammar +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-grammar +=3D "perl-module-strict"
> +RDEPENDS:perl-module-tap-parser-grammar +=3D "perl-module-carp"
> +RDEPENDS:perl-module-tap-parser-grammar +=3D "perl-module-tap-object"
>  RDEPENDS:perl-module-tap-parser-grammar +=3D "perl-module-tap-parser-res=
ultfactory"
>  RDEPENDS:perl-module-tap-parser-grammar +=3D "perl-module-tap-parser-yam=
lish-reader"
> -RDEPENDS:perl-module-tap-parser-grammar +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-tap-parser-iterator-array +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-iterator-array +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-iterator-array +=3D "perl-module-warning=
s"
> -RDEPENDS:perl-module-tap-parser-iteratorfactory +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-iteratorfactory +=3D "perl-module-consta=
nt"
> -RDEPENDS:perl-module-tap-parser-iteratorfactory +=3D "perl-module-file-b=
asename"
> -RDEPENDS:perl-module-tap-parser-iteratorfactory +=3D "perl-module-strict=
"
> -RDEPENDS:perl-module-tap-parser-iteratorfactory +=3D "perl-module-warnin=
gs"
>  RDEPENDS:perl-module-tap-parser-iterator +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-iterator +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-iterator +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-tap-parser-iterator +=3D "perl-module-carp"
> +RDEPENDS:perl-module-tap-parser-iterator +=3D "perl-module-tap-object"
> +RDEPENDS:perl-module-tap-parser-iterator-array +=3D "perl-module-base"
> +RDEPENDS:perl-module-tap-parser-iterator-array +=3D "perl-module-tap-par=
ser-iterator"
>  RDEPENDS:perl-module-tap-parser-iterator-process +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-iterator-process +=3D "perl-module-confi=
g"
> +RDEPENDS:perl-module-tap-parser-iterator-process +=3D "perl-module-const=
ant"
>  RDEPENDS:perl-module-tap-parser-iterator-process +=3D "perl-module-io-ha=
ndle"
> -RDEPENDS:perl-module-tap-parser-iterator-process +=3D "perl-module-stric=
t"
> -RDEPENDS:perl-module-tap-parser-iterator-process +=3D "perl-module-warni=
ngs"
> +RDEPENDS:perl-module-tap-parser-iterator-process +=3D "perl-module-tap-p=
arser-iterator"
>  RDEPENDS:perl-module-tap-parser-iterator-stream +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-iterator-stream +=3D "perl-module-strict=
"
> -RDEPENDS:perl-module-tap-parser-iterator-stream +=3D "perl-module-warnin=
gs"
> +RDEPENDS:perl-module-tap-parser-iterator-stream +=3D "perl-module-tap-pa=
rser-iterator"
> +RDEPENDS:perl-module-tap-parser-iteratorfactory +=3D "perl-module-base"
> +RDEPENDS:perl-module-tap-parser-iteratorfactory +=3D "perl-module-carp"
> +RDEPENDS:perl-module-tap-parser-iteratorfactory +=3D "perl-module-consta=
nt"
> +RDEPENDS:perl-module-tap-parser-iteratorfactory +=3D "perl-module-file-b=
asename"
> +RDEPENDS:perl-module-tap-parser-iteratorfactory +=3D "perl-module-tap-ob=
ject"
>  RDEPENDS:perl-module-tap-parser-multiplexer +=3D "perl-module-base"
>  RDEPENDS:perl-module-tap-parser-multiplexer +=3D "perl-module-constant"
>  RDEPENDS:perl-module-tap-parser-multiplexer +=3D "perl-module-errno"
>  RDEPENDS:perl-module-tap-parser-multiplexer +=3D "perl-module-io-select"
> -RDEPENDS:perl-module-tap-parser-multiplexer +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-multiplexer +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-tap-parser +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-grammar"
> -RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-iterator"
> -RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-iteratorfac=
tory"
> -RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-result"
> -RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-resultfacto=
ry"
> -RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-source"
> -RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-sourcehandl=
er-executable"
> -RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-sourcehandl=
er-file"
> -RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-sourcehandl=
er-handle"
> -RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-sourcehandl=
er-perl"
> -RDEPENDS:perl-module-tap-parser +=3D "perl-module-tap-parser-sourcehandl=
er-rawtap"
> -RDEPENDS:perl-module-tap-parser +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-tap-parser-multiplexer +=3D "perl-module-tap-object=
"
> +RDEPENDS:perl-module-tap-parser-result +=3D "perl-module-base"
> +RDEPENDS:perl-module-tap-parser-result +=3D "perl-module-tap-object"
>  RDEPENDS:perl-module-tap-parser-result-bailout +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-result-bailout +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-result-bailout +=3D "perl-module-warning=
s"
> +RDEPENDS:perl-module-tap-parser-result-bailout +=3D "perl-module-tap-par=
ser-result"
>  RDEPENDS:perl-module-tap-parser-result-comment +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-result-comment +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-result-comment +=3D "perl-module-warning=
s"
> +RDEPENDS:perl-module-tap-parser-result-comment +=3D "perl-module-tap-par=
ser-result"
> +RDEPENDS:perl-module-tap-parser-result-plan +=3D "perl-module-base"
> +RDEPENDS:perl-module-tap-parser-result-plan +=3D "perl-module-tap-parser=
-result"
> +RDEPENDS:perl-module-tap-parser-result-pragma +=3D "perl-module-base"
> +RDEPENDS:perl-module-tap-parser-result-pragma +=3D "perl-module-tap-pars=
er-result"
> +RDEPENDS:perl-module-tap-parser-result-test +=3D "perl-module-base"
> +RDEPENDS:perl-module-tap-parser-result-test +=3D "perl-module-tap-parser=
-result"
> +RDEPENDS:perl-module-tap-parser-result-unknown +=3D "perl-module-base"
> +RDEPENDS:perl-module-tap-parser-result-unknown +=3D "perl-module-tap-par=
ser-result"
> +RDEPENDS:perl-module-tap-parser-result-version +=3D "perl-module-base"
> +RDEPENDS:perl-module-tap-parser-result-version +=3D "perl-module-tap-par=
ser-result"
> +RDEPENDS:perl-module-tap-parser-result-yaml +=3D "perl-module-base"
> +RDEPENDS:perl-module-tap-parser-result-yaml +=3D "perl-module-tap-parser=
-result"
>  RDEPENDS:perl-module-tap-parser-resultfactory +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-resultfactory +=3D "perl-module-strict"
> +RDEPENDS:perl-module-tap-parser-resultfactory +=3D "perl-module-carp"
> +RDEPENDS:perl-module-tap-parser-resultfactory +=3D "perl-module-tap-obje=
ct"
>  RDEPENDS:perl-module-tap-parser-resultfactory +=3D "perl-module-tap-pars=
er-result-bailout"
>  RDEPENDS:perl-module-tap-parser-resultfactory +=3D "perl-module-tap-pars=
er-result-comment"
>  RDEPENDS:perl-module-tap-parser-resultfactory +=3D "perl-module-tap-pars=
er-result-plan"
> @@ -1815,203 +1506,179 @@ RDEPENDS:perl-module-tap-parser-resultfactory +=
=3D "perl-module-tap-parser-result-
>  RDEPENDS:perl-module-tap-parser-resultfactory +=3D "perl-module-tap-pars=
er-result-unknown"
>  RDEPENDS:perl-module-tap-parser-resultfactory +=3D "perl-module-tap-pars=
er-result-version"
>  RDEPENDS:perl-module-tap-parser-resultfactory +=3D "perl-module-tap-pars=
er-result-yaml"
> -RDEPENDS:perl-module-tap-parser-resultfactory +=3D "perl-module-warnings=
"
> -RDEPENDS:perl-module-tap-parser-result +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-result +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-result +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-tap-parser-result-plan +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-result-plan +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-result-plan +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-tap-parser-result-pragma +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-result-pragma +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-result-pragma +=3D "perl-module-warnings=
"
> -RDEPENDS:perl-module-tap-parser-result-test +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-result-test +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-result-test +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-tap-parser-result-unknown +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-result-unknown +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-result-unknown +=3D "perl-module-warning=
s"
> -RDEPENDS:perl-module-tap-parser-result-version +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-result-version +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-result-version +=3D "perl-module-warning=
s"
> -RDEPENDS:perl-module-tap-parser-result-yaml +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-result-yaml +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-result-yaml +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-tap-parser-scheduler-job +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-scheduler-job +=3D "perl-module-warnings=
"
> -RDEPENDS:perl-module-tap-parser-scheduler +=3D "perl-module-strict"
> +RDEPENDS:perl-module-tap-parser-scheduler +=3D "perl-module-carp"
>  RDEPENDS:perl-module-tap-parser-scheduler +=3D "perl-module-tap-parser-s=
cheduler-job"
>  RDEPENDS:perl-module-tap-parser-scheduler +=3D "perl-module-tap-parser-s=
cheduler-spinner"
> -RDEPENDS:perl-module-tap-parser-scheduler +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-tap-parser-scheduler-spinner +=3D "perl-module-stri=
ct"
> -RDEPENDS:perl-module-tap-parser-scheduler-spinner +=3D "perl-module-warn=
ings"
> +RDEPENDS:perl-module-tap-parser-scheduler-job +=3D "perl-module-carp"
> +RDEPENDS:perl-module-tap-parser-scheduler-spinner +=3D "perl-module-carp=
"
> +RDEPENDS:perl-module-tap-parser-source +=3D "perl-module-base"
> +RDEPENDS:perl-module-tap-parser-source +=3D "perl-module-constant"
> +RDEPENDS:perl-module-tap-parser-source +=3D "perl-module-file-basename"
> +RDEPENDS:perl-module-tap-parser-source +=3D "perl-module-tap-object"
> +RDEPENDS:perl-module-tap-parser-sourcehandler +=3D "perl-module-base"
> +RDEPENDS:perl-module-tap-parser-sourcehandler +=3D "perl-module-tap-obje=
ct"
> +RDEPENDS:perl-module-tap-parser-sourcehandler +=3D "perl-module-tap-pars=
er-iterator"
>  RDEPENDS:perl-module-tap-parser-sourcehandler-executable +=3D "perl-modu=
le-base"
>  RDEPENDS:perl-module-tap-parser-sourcehandler-executable +=3D "perl-modu=
le-constant"
> -RDEPENDS:perl-module-tap-parser-sourcehandler-executable +=3D "perl-modu=
le-strict"
> -RDEPENDS:perl-module-tap-parser-sourcehandler-executable +=3D "perl-modu=
le-tap-parser-iteratorfactory"
> +RDEPENDS:perl-module-tap-parser-sourcehandler-executable +=3D "perl-modu=
le-file-spec"
>  RDEPENDS:perl-module-tap-parser-sourcehandler-executable +=3D "perl-modu=
le-tap-parser-iterator-process"
> -RDEPENDS:perl-module-tap-parser-sourcehandler-executable +=3D "perl-modu=
le-warnings"
> +RDEPENDS:perl-module-tap-parser-sourcehandler-executable +=3D "perl-modu=
le-tap-parser-iteratorfactory"
> +RDEPENDS:perl-module-tap-parser-sourcehandler-executable +=3D "perl-modu=
le-tap-parser-sourcehandler"
>  RDEPENDS:perl-module-tap-parser-sourcehandler-file +=3D "perl-module-bas=
e"
>  RDEPENDS:perl-module-tap-parser-sourcehandler-file +=3D "perl-module-con=
stant"
> -RDEPENDS:perl-module-tap-parser-sourcehandler-file +=3D "perl-module-str=
ict"
> -RDEPENDS:perl-module-tap-parser-sourcehandler-file +=3D "perl-module-tap=
-parser-iteratorfactory"
>  RDEPENDS:perl-module-tap-parser-sourcehandler-file +=3D "perl-module-tap=
-parser-iterator-stream"
> -RDEPENDS:perl-module-tap-parser-sourcehandler-file +=3D "perl-module-war=
nings"
> +RDEPENDS:perl-module-tap-parser-sourcehandler-file +=3D "perl-module-tap=
-parser-iteratorfactory"
> +RDEPENDS:perl-module-tap-parser-sourcehandler-file +=3D "perl-module-tap=
-parser-sourcehandler"
>  RDEPENDS:perl-module-tap-parser-sourcehandler-handle +=3D "perl-module-b=
ase"
>  RDEPENDS:perl-module-tap-parser-sourcehandler-handle +=3D "perl-module-c=
onstant"
> -RDEPENDS:perl-module-tap-parser-sourcehandler-handle +=3D "perl-module-s=
trict"
> -RDEPENDS:perl-module-tap-parser-sourcehandler-handle +=3D "perl-module-t=
ap-parser-iteratorfactory"
>  RDEPENDS:perl-module-tap-parser-sourcehandler-handle +=3D "perl-module-t=
ap-parser-iterator-stream"
> -RDEPENDS:perl-module-tap-parser-sourcehandler-handle +=3D "perl-module-w=
arnings"
> -RDEPENDS:perl-module-tap-parser-sourcehandler +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-sourcehandler +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-sourcehandler +=3D "perl-module-tap-pars=
er-iterator"
> -RDEPENDS:perl-module-tap-parser-sourcehandler +=3D "perl-module-warnings=
"
> +RDEPENDS:perl-module-tap-parser-sourcehandler-handle +=3D "perl-module-t=
ap-parser-iteratorfactory"
> +RDEPENDS:perl-module-tap-parser-sourcehandler-handle +=3D "perl-module-t=
ap-parser-sourcehandler"
>  RDEPENDS:perl-module-tap-parser-sourcehandler-perl +=3D "perl-module-bas=
e"
> -RDEPENDS:perl-module-tap-parser-sourcehandler-perl +=3D "perl-module-con=
fig"
>  RDEPENDS:perl-module-tap-parser-sourcehandler-perl +=3D "perl-module-con=
stant"
> -RDEPENDS:perl-module-tap-parser-sourcehandler-perl +=3D "perl-module-str=
ict"
> -RDEPENDS:perl-module-tap-parser-sourcehandler-perl +=3D "perl-module-tap=
-parser-iteratorfactory"
>  RDEPENDS:perl-module-tap-parser-sourcehandler-perl +=3D "perl-module-tap=
-parser-iterator-process"
> +RDEPENDS:perl-module-tap-parser-sourcehandler-perl +=3D "perl-module-tap=
-parser-iteratorfactory"
> +RDEPENDS:perl-module-tap-parser-sourcehandler-perl +=3D "perl-module-tap=
-parser-sourcehandler-executable"
>  RDEPENDS:perl-module-tap-parser-sourcehandler-perl +=3D "perl-module-tex=
t-parsewords"
> -RDEPENDS:perl-module-tap-parser-sourcehandler-perl +=3D "perl-module-war=
nings"
>  RDEPENDS:perl-module-tap-parser-sourcehandler-rawtap +=3D "perl-module-b=
ase"
> -RDEPENDS:perl-module-tap-parser-sourcehandler-rawtap +=3D "perl-module-s=
trict"
>  RDEPENDS:perl-module-tap-parser-sourcehandler-rawtap +=3D "perl-module-t=
ap-parser-iterator-array"
>  RDEPENDS:perl-module-tap-parser-sourcehandler-rawtap +=3D "perl-module-t=
ap-parser-iteratorfactory"
> -RDEPENDS:perl-module-tap-parser-sourcehandler-rawtap +=3D "perl-module-w=
arnings"
> -RDEPENDS:perl-module-tap-parser-source +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-source +=3D "perl-module-constant"
> -RDEPENDS:perl-module-tap-parser-source +=3D "perl-module-file-basename"
> -RDEPENDS:perl-module-tap-parser-source +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-source +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-tap-parser-sourcehandler-rawtap +=3D "perl-module-t=
ap-parser-sourcehandler"
>  RDEPENDS:perl-module-tap-parser-yamlish-reader +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-yamlish-reader +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-yamlish-reader +=3D "perl-module-warning=
s"
> +RDEPENDS:perl-module-tap-parser-yamlish-reader +=3D "perl-module-tap-obj=
ect"
>  RDEPENDS:perl-module-tap-parser-yamlish-writer +=3D "perl-module-base"
> -RDEPENDS:perl-module-tap-parser-yamlish-writer +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tap-parser-yamlish-writer +=3D "perl-module-warning=
s"
> +RDEPENDS:perl-module-tap-parser-yamlish-writer +=3D "perl-module-tap-obj=
ect"
> +RDEPENDS:perl-module-term-ansicolor +=3D "perl-module-carp"
>  RDEPENDS:perl-module-term-ansicolor +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-term-ansicolor +=3D "perl-module-strict"
> -RDEPENDS:perl-module-term-ansicolor +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-term-cap +=3D "perl-module-strict"
> -RDEPENDS:perl-module-term-cap +=3D "perl-module-vars"
> +RDEPENDS:perl-module-term-cap +=3D "perl-module-carp"
>  RDEPENDS:perl-module-term-complete +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-term-complete +=3D "perl-module-strict"
> -RDEPENDS:perl-module-term-readline +=3D "perl-module-strict"
>  RDEPENDS:perl-module-term-readline +=3D "perl-module-term-cap"
> +RDEPENDS:perl-module-term-table +=3D "perl-module-carp"
> +RDEPENDS:perl-module-term-table +=3D "perl-module-list-util"
> +RDEPENDS:perl-module-term-table +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-term-table +=3D "perl-module-term-table-cell"
> +RDEPENDS:perl-module-term-table +=3D "perl-module-term-table-hashbase"
> +RDEPENDS:perl-module-term-table +=3D "perl-module-term-table-util"
>  RDEPENDS:perl-module-term-table-cell +=3D "perl-module-list-util"
> -RDEPENDS:perl-module-term-table-cell +=3D "perl-module-strict"
>  RDEPENDS:perl-module-term-table-cell +=3D "perl-module-term-table-hashba=
se"
>  RDEPENDS:perl-module-term-table-cell +=3D "perl-module-term-table-linebr=
eak"
>  RDEPENDS:perl-module-term-table-cell +=3D "perl-module-term-table-util"
> -RDEPENDS:perl-module-term-table-cell +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-term-table-cellstack +=3D "perl-module-list-util"
> -RDEPENDS:perl-module-term-table-cellstack +=3D "perl-module-strict"
>  RDEPENDS:perl-module-term-table-cellstack +=3D "perl-module-term-table-h=
ashbase"
> -RDEPENDS:perl-module-term-table-cellstack +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-term-table-hashbase +=3D "perl-module-strict"
> -RDEPENDS:perl-module-term-table-hashbase +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-term-table-linebreak +=3D "perl-module-strict"
> +RDEPENDS:perl-module-term-table-hashbase +=3D "perl-module-carp"
> +RDEPENDS:perl-module-term-table-linebreak +=3D "perl-module-carp"
> +RDEPENDS:perl-module-term-table-linebreak +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-term-table-linebreak +=3D "perl-module-term-table-h=
ashbase"
>  RDEPENDS:perl-module-term-table-linebreak +=3D "perl-module-term-table-u=
til"
> -RDEPENDS:perl-module-term-table-linebreak +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-term-table +=3D "perl-module-list-util"
> -RDEPENDS:perl-module-term-table +=3D "perl-module-strict"
> -RDEPENDS:perl-module-term-table +=3D "perl-module-term-table-cell"
> -RDEPENDS:perl-module-term-table +=3D "perl-module-term-table-hashbase"
> -RDEPENDS:perl-module-term-table +=3D "perl-module-term-table-util"
> -RDEPENDS:perl-module-term-table +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-term-table-spacer +=3D "perl-module-strict"
> -RDEPENDS:perl-module-term-table-spacer +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-term-table-util +=3D "perl-module-base"
> -RDEPENDS:perl-module-term-table-util +=3D "perl-module-config"
> -RDEPENDS:perl-module-term-table-util +=3D "perl-module-strict"
> -RDEPENDS:perl-module-term-table-util +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-api-breakage +=3D "perl-module-strict"
> +RDEPENDS:perl-module-term-table-util +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-term-table-util +=3D "perl-module-list-util"
> +RDEPENDS:perl-module-test +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test +=3D "perl-module-file-temp"
> +RDEPENDS:perl-module-test-builder +=3D "perl-module-data-dumper"
> +RDEPENDS:perl-module-test-builder +=3D "perl-module-overload"
> +RDEPENDS:perl-module-test-builder +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test-builder +=3D "perl-module-test-builder-formatt=
er"
> +RDEPENDS:perl-module-test-builder +=3D "perl-module-test-builder-tododia=
g"
> +RDEPENDS:perl-module-test-builder +=3D "perl-module-test2-api"
> +RDEPENDS:perl-module-test-builder +=3D "perl-module-test2-event-subtest"
> +RDEPENDS:perl-module-test-builder +=3D "perl-module-test2-hub-subtest"
> +RDEPENDS:perl-module-test-builder +=3D "perl-module-test2-ipc"
> +RDEPENDS:perl-module-test-builder +=3D "perl-module-test2-ipc-driver-fil=
es"
> +RDEPENDS:perl-module-test-builder +=3D "perl-module-test2-util"
> +RDEPENDS:perl-module-test-builder-formatter +=3D "perl-module-test2-form=
atter-tap"
> +RDEPENDS:perl-module-test-builder-formatter +=3D "perl-module-test2-util=
-hashbase"
> +RDEPENDS:perl-module-test-builder-module +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test-builder-module +=3D "perl-module-test-builder"
> +RDEPENDS:perl-module-test-builder-tester +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test-builder-tester +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test-builder-tester +=3D "perl-module-symbol"
> +RDEPENDS:perl-module-test-builder-tester +=3D "perl-module-test-builder"
> +RDEPENDS:perl-module-test-builder-tester-color +=3D "perl-module-test-bu=
ilder-tester"
> +RDEPENDS:perl-module-test-builder-tododiag +=3D "perl-module-test2-event=
-diag"
> +RDEPENDS:perl-module-test-harness +=3D "perl-module-base"
> +RDEPENDS:perl-module-test-harness +=3D "perl-module-constant"
> +RDEPENDS:perl-module-test-harness +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test-harness +=3D "perl-module-tap-harness"
> +RDEPENDS:perl-module-test-harness +=3D "perl-module-tap-parser-aggregato=
r"
> +RDEPENDS:perl-module-test-harness +=3D "perl-module-tap-parser-source"
> +RDEPENDS:perl-module-test-harness +=3D "perl-module-tap-parser-sourcehan=
dler-perl"
> +RDEPENDS:perl-module-test-harness +=3D "perl-module-text-parsewords"
> +RDEPENDS:perl-module-test-more +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test-more +=3D "perl-module-test-builder-module"
> +RDEPENDS:perl-module-test-simple +=3D "perl-module-test-builder-module"
> +RDEPENDS:perl-module-test-tester +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test-tester +=3D "perl-module-test-builder"
> +RDEPENDS:perl-module-test-tester +=3D "perl-module-test-tester-captureru=
nner"
> +RDEPENDS:perl-module-test-tester +=3D "perl-module-test-tester-delegate"
> +RDEPENDS:perl-module-test-tester-capture +=3D "perl-module-test-builder"
> +RDEPENDS:perl-module-test-tester-capturerunner +=3D "perl-module-exporte=
r"
> +RDEPENDS:perl-module-test-tester-capturerunner +=3D "perl-module-test-te=
ster-capture"
> +RDEPENDS:perl-module-test-tester-delegate +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-api-context"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-api-interceptresu=
lt"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-bail"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-diag"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-exception"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-note"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-ok"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-plan"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-skip"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-subtest"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-waiting"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-eventfacet-trace"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-hub-interceptor"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-hub-interceptor-t=
erminator"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-hub-subtest"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-util"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-util-trace"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-time-hires"
> +RDEPENDS:perl-module-test2-api-breakage +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-test2-api-breakage +=3D "perl-module-test2-util"
> -RDEPENDS:perl-module-test2-api-breakage +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-api-context +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-api-context +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-api-context +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-test2-api-context +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-api-context +=3D "perl-module-test2-eventface=
t-trace"
>  RDEPENDS:perl-module-test2-api-context +=3D "perl-module-test2-util"
>  RDEPENDS:perl-module-test2-api-context +=3D "perl-module-test2-util-exte=
rnalmeta"
>  RDEPENDS:perl-module-test2-api-context +=3D "perl-module-test2-util-hash=
base"
> -RDEPENDS:perl-module-test2-api-context +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-api-instance +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-api-instance +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-api-instance +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-test2-api-instance +=3D "perl-module-test2-api-stac=
k"
>  RDEPENDS:perl-module-test2-api-instance +=3D "perl-module-test2-eventfac=
et-trace"
>  RDEPENDS:perl-module-test2-api-instance +=3D "perl-module-test2-util"
>  RDEPENDS:perl-module-test2-api-instance +=3D "perl-module-test2-util-has=
hbase"
> -RDEPENDS:perl-module-test2-api-instance +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-test2-api-interceptresult +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-api-interceptresult +=3D "perl-module-scalar-=
util"
> +RDEPENDS:perl-module-test2-api-interceptresult +=3D "perl-module-storabl=
e"
> +RDEPENDS:perl-module-test2-api-interceptresult +=3D "perl-module-test2-a=
pi-interceptresult-event"
> +RDEPENDS:perl-module-test2-api-interceptresult +=3D "perl-module-test2-a=
pi-interceptresult-hub"
> +RDEPENDS:perl-module-test2-api-interceptresult +=3D "perl-module-test2-a=
pi-interceptresult-squasher"
> +RDEPENDS:perl-module-test2-api-interceptresult +=3D "perl-module-test2-u=
til"
> +RDEPENDS:perl-module-test2-api-interceptresult-event +=3D "perl-module-c=
arp"
>  RDEPENDS:perl-module-test2-api-interceptresult-event +=3D "perl-module-l=
ist-util"
> +RDEPENDS:perl-module-test2-api-interceptresult-event +=3D "perl-module-s=
calar-util"
>  RDEPENDS:perl-module-test2-api-interceptresult-event +=3D "perl-module-s=
torable"
> -RDEPENDS:perl-module-test2-api-interceptresult-event +=3D "perl-module-s=
trict"
>  RDEPENDS:perl-module-test2-api-interceptresult-event +=3D "perl-module-t=
est2-api-interceptresult-facet"
>  RDEPENDS:perl-module-test2-api-interceptresult-event +=3D "perl-module-t=
est2-api-interceptresult-hub"
>  RDEPENDS:perl-module-test2-api-interceptresult-event +=3D "perl-module-t=
est2-util"
>  RDEPENDS:perl-module-test2-api-interceptresult-event +=3D "perl-module-t=
est2-util-hashbase"
> -RDEPENDS:perl-module-test2-api-interceptresult-event +=3D "perl-module-w=
arnings"
> -RDEPENDS:perl-module-test2-api-interceptresult-facet +=3D "perl-module-s=
trict"
>  RDEPENDS:perl-module-test2-api-interceptresult-facet +=3D "perl-module-t=
est2-eventfacet"
> -RDEPENDS:perl-module-test2-api-interceptresult-facet +=3D "perl-module-w=
arnings"
> -RDEPENDS:perl-module-test2-api-interceptresult-hub +=3D "perl-module-str=
ict"
> +RDEPENDS:perl-module-test2-api-interceptresult-hub +=3D "perl-module-tes=
t2-hub"
>  RDEPENDS:perl-module-test2-api-interceptresult-hub +=3D "perl-module-tes=
t2-util-hashbase"
> -RDEPENDS:perl-module-test2-api-interceptresult-hub +=3D "perl-module-war=
nings"
> -RDEPENDS:perl-module-test2-api-interceptresult +=3D "perl-module-storabl=
e"
> -RDEPENDS:perl-module-test2-api-interceptresult +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-api-interceptresult +=3D "perl-module-test2-a=
pi-interceptresult-event"
> -RDEPENDS:perl-module-test2-api-interceptresult +=3D "perl-module-test2-a=
pi-interceptresult-hub"
> -RDEPENDS:perl-module-test2-api-interceptresult +=3D "perl-module-test2-a=
pi-interceptresult-squasher"
> -RDEPENDS:perl-module-test2-api-interceptresult +=3D "perl-module-test2-u=
til"
> -RDEPENDS:perl-module-test2-api-interceptresult +=3D "perl-module-warning=
s"
> +RDEPENDS:perl-module-test2-api-interceptresult-squasher +=3D "perl-modul=
e-carp"
>  RDEPENDS:perl-module-test2-api-interceptresult-squasher +=3D "perl-modul=
e-list-util"
> -RDEPENDS:perl-module-test2-api-interceptresult-squasher +=3D "perl-modul=
e-strict"
>  RDEPENDS:perl-module-test2-api-interceptresult-squasher +=3D "perl-modul=
e-test2-util-hashbase"
> -RDEPENDS:perl-module-test2-api-interceptresult-squasher +=3D "perl-modul=
e-warnings"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-api-context"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-api-interceptresu=
lt"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-bail"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-diag"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-exception"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-eventfacet-trace"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-note"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-ok"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-plan"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-skip"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-subtest"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-waiting"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-hub-interceptor"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-hub-interceptor-t=
erminator"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-hub-subtest"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-util"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-util-trace"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-time-hires"
> -RDEPENDS:perl-module-test2-api +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-api-stack +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-api-stack +=3D "perl-module-carp"
>  RDEPENDS:perl-module-test2-api-stack +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-api-stack +=3D "perl-module-test2-hub"
> -RDEPENDS:perl-module-test2-api-stack +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-asyncsubtest-event-attach +=3D "perl-module-b=
ase"
> -RDEPENDS:perl-module-test2-asyncsubtest-event-attach +=3D "perl-module-s=
trict"
> -RDEPENDS:perl-module-test2-asyncsubtest-event-attach +=3D "perl-module-t=
est2-event-exception"
> -RDEPENDS:perl-module-test2-asyncsubtest-event-attach +=3D "perl-module-t=
est2-util-hashbase"
> -RDEPENDS:perl-module-test2-asyncsubtest-event-attach +=3D "perl-module-w=
arnings"
> -RDEPENDS:perl-module-test2-asyncsubtest-event-detach +=3D "perl-module-b=
ase"
> -RDEPENDS:perl-module-test2-asyncsubtest-event-detach +=3D "perl-module-s=
trict"
> -RDEPENDS:perl-module-test2-asyncsubtest-event-detach +=3D "perl-module-t=
est2-event-exception"
> -RDEPENDS:perl-module-test2-asyncsubtest-event-detach +=3D "perl-module-t=
est2-util-hashbase"
> -RDEPENDS:perl-module-test2-asyncsubtest-event-detach +=3D "perl-module-w=
arnings"
> -RDEPENDS:perl-module-test2-asyncsubtest-formatter +=3D "perl-module-stri=
ct"
> -RDEPENDS:perl-module-test2-asyncsubtest-formatter +=3D "perl-module-warn=
ings"
> -RDEPENDS:perl-module-test2-asyncsubtest-hub +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-asyncsubtest-hub +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-asyncsubtest-hub +=3D "perl-module-test2-util=
"
> -RDEPENDS:perl-module-test2-asyncsubtest-hub +=3D "perl-module-test2-util=
-hashbase"
> -RDEPENDS:perl-module-test2-asyncsubtest-hub +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-test2-asyncsubtest +=3D "perl-module-carp"
>  RDEPENDS:perl-module-test2-asyncsubtest +=3D "perl-module-list-util"
> -RDEPENDS:perl-module-test2-asyncsubtest +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-asyncsubtest +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-test2-asyncsubtest +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-asyncsubtest +=3D "perl-module-test2-api-cont=
ext"
>  RDEPENDS:perl-module-test2-asyncsubtest +=3D "perl-module-test2-asyncsub=
test-event-attach"
> @@ -2023,239 +1690,178 @@ RDEPENDS:perl-module-test2-asyncsubtest +=3D "p=
erl-module-test2-util-guard"
>  RDEPENDS:perl-module-test2-asyncsubtest +=3D "perl-module-test2-util-has=
hbase"
>  RDEPENDS:perl-module-test2-asyncsubtest +=3D "perl-module-test2-util-tra=
ce"
>  RDEPENDS:perl-module-test2-asyncsubtest +=3D "perl-module-time-hires"
> -RDEPENDS:perl-module-test2-asyncsubtest +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-bundle-extended +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-asyncsubtest-event-attach +=3D "perl-module-b=
ase"
> +RDEPENDS:perl-module-test2-asyncsubtest-event-attach +=3D "perl-module-t=
est2-event"
> +RDEPENDS:perl-module-test2-asyncsubtest-event-attach +=3D "perl-module-t=
est2-event-exception"
> +RDEPENDS:perl-module-test2-asyncsubtest-event-attach +=3D "perl-module-t=
est2-util-hashbase"
> +RDEPENDS:perl-module-test2-asyncsubtest-event-detach +=3D "perl-module-b=
ase"
> +RDEPENDS:perl-module-test2-asyncsubtest-event-detach +=3D "perl-module-t=
est2-event"
> +RDEPENDS:perl-module-test2-asyncsubtest-event-detach +=3D "perl-module-t=
est2-event-exception"
> +RDEPENDS:perl-module-test2-asyncsubtest-event-detach +=3D "perl-module-t=
est2-util-hashbase"
> +RDEPENDS:perl-module-test2-asyncsubtest-hub +=3D "perl-module-base"
> +RDEPENDS:perl-module-test2-asyncsubtest-hub +=3D "perl-module-test2-hub-=
subtest"
> +RDEPENDS:perl-module-test2-asyncsubtest-hub +=3D "perl-module-test2-util=
"
> +RDEPENDS:perl-module-test2-asyncsubtest-hub +=3D "perl-module-test2-util=
-hashbase"
>  RDEPENDS:perl-module-test2-bundle-extended +=3D "perl-module-test2-v0"
> -RDEPENDS:perl-module-test2-bundle-extended +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-bundle-more +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-bundle-more +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-bundle-more +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-test2-bundle-more +=3D "perl-module-test2-plugin-ex=
itsummary"
>  RDEPENDS:perl-module-test2-bundle-more +=3D "perl-module-test2-tools-bas=
ic"
>  RDEPENDS:perl-module-test2-bundle-more +=3D "perl-module-test2-tools-cla=
ss"
>  RDEPENDS:perl-module-test2-bundle-more +=3D "perl-module-test2-tools-cla=
ssiccompare"
>  RDEPENDS:perl-module-test2-bundle-more +=3D "perl-module-test2-tools-sub=
test"
> -RDEPENDS:perl-module-test2-bundle-more +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-bundle +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-bundle +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-bundle-simple +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-bundle-simple +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-bundle-simple +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-test2-bundle-simple +=3D "perl-module-test2-plugin-=
exitsummary"
>  RDEPENDS:perl-module-test2-bundle-simple +=3D "perl-module-test2-tools-b=
asic"
> -RDEPENDS:perl-module-test2-bundle-simple +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-base"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-array=
"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-base"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-custo=
m"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-deepr=
ef"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-hash"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-patte=
rn"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-ref"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-regex=
"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-scala=
r"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-strin=
g"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-undef=
"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-wildc=
ard"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-util"
> +RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-util-ref"
>  RDEPENDS:perl-module-test2-compare-array +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-array +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-array +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-array +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-compare-array +=3D "perl-module-test2-compare=
-base"
>  RDEPENDS:perl-module-test2-compare-array +=3D "perl-module-test2-util-ha=
shbase"
> -RDEPENDS:perl-module-test2-compare-array +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-bag +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-bag +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-bag +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-bag +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-compare-bag +=3D "perl-module-test2-compare-b=
ase"
>  RDEPENDS:perl-module-test2-compare-bag +=3D "perl-module-test2-util-hash=
base"
> -RDEPENDS:perl-module-test2-compare-bag +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-compare-base +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-base +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-base +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-test2-compare-base +=3D "perl-module-test2-compare-=
delta"
>  RDEPENDS:perl-module-test2-compare-base +=3D "perl-module-test2-util-has=
hbase"
>  RDEPENDS:perl-module-test2-compare-base +=3D "perl-module-test2-util-ref=
"
>  RDEPENDS:perl-module-test2-compare-base +=3D "perl-module-test2-util-sub=
"
> -RDEPENDS:perl-module-test2-compare-base +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-bool +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-bool +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-bool +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-bool +=3D "perl-module-test2-compare-=
base"
>  RDEPENDS:perl-module-test2-compare-bool +=3D "perl-module-test2-compare-=
negatable"
>  RDEPENDS:perl-module-test2-compare-bool +=3D "perl-module-test2-util-has=
hbase"
> -RDEPENDS:perl-module-test2-compare-bool +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-custom +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-custom +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-custom +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-custom +=3D "perl-module-test2-compar=
e-base"
>  RDEPENDS:perl-module-test2-compare-custom +=3D "perl-module-test2-util-h=
ashbase"
> -RDEPENDS:perl-module-test2-compare-custom +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-deepref +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-deepref +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-deepref +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-deepref +=3D "perl-module-scalar-util=
"
> +RDEPENDS:perl-module-test2-compare-deepref +=3D "perl-module-test2-compa=
re-base"
>  RDEPENDS:perl-module-test2-compare-deepref +=3D "perl-module-test2-util-=
hashbase"
>  RDEPENDS:perl-module-test2-compare-deepref +=3D "perl-module-test2-util-=
ref"
> -RDEPENDS:perl-module-test2-compare-deepref +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-compare-delta +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-delta +=3D "perl-module-carp"
>  RDEPENDS:perl-module-test2-compare-delta +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-compare-delta +=3D "perl-module-test2-eventfa=
cet-info-table"
>  RDEPENDS:perl-module-test2-compare-delta +=3D "perl-module-test2-util-ha=
shbase"
>  RDEPENDS:perl-module-test2-compare-delta +=3D "perl-module-test2-util-re=
f"
>  RDEPENDS:perl-module-test2-compare-delta +=3D "perl-module-test2-util-ta=
ble"
> -RDEPENDS:perl-module-test2-compare-delta +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-compare-eventmeta +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-eventmeta +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-compare-eventmeta +=3D "perl-module-test2-uti=
l-hashbase"
> -RDEPENDS:perl-module-test2-compare-eventmeta +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-event +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-event +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-event +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-test2-compare-event +=3D "perl-module-test2-compare=
-eventmeta"
> +RDEPENDS:perl-module-test2-compare-event +=3D "perl-module-test2-compare=
-object"
>  RDEPENDS:perl-module-test2-compare-event +=3D "perl-module-test2-util-ha=
shbase"
> -RDEPENDS:perl-module-test2-compare-event +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-test2-compare-eventmeta +=3D "perl-module-base"
> +RDEPENDS:perl-module-test2-compare-eventmeta +=3D "perl-module-test2-com=
pare-meta"
> +RDEPENDS:perl-module-test2-compare-eventmeta +=3D "perl-module-test2-uti=
l-hashbase"
>  RDEPENDS:perl-module-test2-compare-float +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-float +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-float +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-float +=3D "perl-module-test2-compare=
-base"
>  RDEPENDS:perl-module-test2-compare-float +=3D "perl-module-test2-compare=
-negatable"
>  RDEPENDS:perl-module-test2-compare-float +=3D "perl-module-test2-util-ha=
shbase"
> -RDEPENDS:perl-module-test2-compare-float +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-hash +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-hash +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-hash +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-hash +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-compare-hash +=3D "perl-module-test2-compare-=
base"
>  RDEPENDS:perl-module-test2-compare-hash +=3D "perl-module-test2-util-has=
hbase"
> -RDEPENDS:perl-module-test2-compare-hash +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-isa +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-isa +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-isa +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-isa +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-compare-isa +=3D "perl-module-test2-compare-b=
ase"
>  RDEPENDS:perl-module-test2-compare-isa +=3D "perl-module-test2-compare-n=
egatable"
>  RDEPENDS:perl-module-test2-compare-isa +=3D "perl-module-test2-util-hash=
base"
> -RDEPENDS:perl-module-test2-compare-isa +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-meta +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-meta +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-meta +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-meta +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-compare-meta +=3D "perl-module-test2-compare-=
base"
>  RDEPENDS:perl-module-test2-compare-meta +=3D "perl-module-test2-compare-=
delta"
>  RDEPENDS:perl-module-test2-compare-meta +=3D "perl-module-test2-compare-=
isa"
>  RDEPENDS:perl-module-test2-compare-meta +=3D "perl-module-test2-util-has=
hbase"
> -RDEPENDS:perl-module-test2-compare-meta +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-negatable +=3D "perl-module-overload"
> -RDEPENDS:perl-module-test2-compare-negatable +=3D "perl-module-strict"
>  RDEPENDS:perl-module-test2-compare-negatable +=3D "perl-module-test2-uti=
l-hashbase"
> -RDEPENDS:perl-module-test2-compare-negatable +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-number +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-number +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-number +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-number +=3D "perl-module-test2-compar=
e-base"
>  RDEPENDS:perl-module-test2-compare-number +=3D "perl-module-test2-compar=
e-negatable"
>  RDEPENDS:perl-module-test2-compare-number +=3D "perl-module-test2-util-h=
ashbase"
> -RDEPENDS:perl-module-test2-compare-number +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-object +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-object +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-object +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-object +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-compare-object +=3D "perl-module-test2-compar=
e-base"
>  RDEPENDS:perl-module-test2-compare-object +=3D "perl-module-test2-compar=
e-meta"
>  RDEPENDS:perl-module-test2-compare-object +=3D "perl-module-test2-util"
>  RDEPENDS:perl-module-test2-compare-object +=3D "perl-module-test2-util-h=
ashbase"
> -RDEPENDS:perl-module-test2-compare-object +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-orderedsubset +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-orderedsubset +=3D "perl-module-stric=
t"
> +RDEPENDS:perl-module-test2-compare-orderedsubset +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-orderedsubset +=3D "perl-module-scala=
r-util"
> +RDEPENDS:perl-module-test2-compare-orderedsubset +=3D "perl-module-test2=
-compare-base"
>  RDEPENDS:perl-module-test2-compare-orderedsubset +=3D "perl-module-test2=
-util-hashbase"
> -RDEPENDS:perl-module-test2-compare-orderedsubset +=3D "perl-module-warni=
ngs"
>  RDEPENDS:perl-module-test2-compare-pattern +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-pattern +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-pattern +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-pattern +=3D "perl-module-test2-compa=
re-base"
>  RDEPENDS:perl-module-test2-compare-pattern +=3D "perl-module-test2-compa=
re-negatable"
>  RDEPENDS:perl-module-test2-compare-pattern +=3D "perl-module-test2-util-=
hashbase"
> -RDEPENDS:perl-module-test2-compare-pattern +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-compare +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-array=
"
> -RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-base"
> -RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-custo=
m"
> -RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-deepr=
ef"
> -RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-hash"
> -RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-patte=
rn"
> -RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-ref"
> -RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-regex=
"
> -RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-scala=
r"
> -RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-strin=
g"
> -RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-undef=
"
> -RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-compare-wildc=
ard"
> -RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-util"
> -RDEPENDS:perl-module-test2-compare +=3D "perl-module-test2-util-ref"
> -RDEPENDS:perl-module-test2-compare +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-ref +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-ref +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-ref +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-ref +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-compare-ref +=3D "perl-module-test2-compare-b=
ase"
>  RDEPENDS:perl-module-test2-compare-ref +=3D "perl-module-test2-util-hash=
base"
>  RDEPENDS:perl-module-test2-compare-ref +=3D "perl-module-test2-util-ref"
> -RDEPENDS:perl-module-test2-compare-ref +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-regex +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-regex +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-regex +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-regex +=3D "perl-module-test2-compare=
-base"
>  RDEPENDS:perl-module-test2-compare-regex +=3D "perl-module-test2-util-ha=
shbase"
>  RDEPENDS:perl-module-test2-compare-regex +=3D "perl-module-test2-util-re=
f"
> -RDEPENDS:perl-module-test2-compare-regex +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-scalar +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-scalar +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-scalar +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-scalar +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-compare-scalar +=3D "perl-module-test2-compar=
e-base"
>  RDEPENDS:perl-module-test2-compare-scalar +=3D "perl-module-test2-util-h=
ashbase"
> -RDEPENDS:perl-module-test2-compare-scalar +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-set +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-set +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-set +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-set +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-compare-set +=3D "perl-module-test2-compare-b=
ase"
>  RDEPENDS:perl-module-test2-compare-set +=3D "perl-module-test2-compare-d=
elta"
>  RDEPENDS:perl-module-test2-compare-set +=3D "perl-module-test2-util-hash=
base"
> -RDEPENDS:perl-module-test2-compare-set +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-string +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-string +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-string +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-string +=3D "perl-module-test2-compar=
e-base"
>  RDEPENDS:perl-module-test2-compare-string +=3D "perl-module-test2-compar=
e-negatable"
>  RDEPENDS:perl-module-test2-compare-string +=3D "perl-module-test2-util-h=
ashbase"
> -RDEPENDS:perl-module-test2-compare-string +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-undef +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-undef +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-undef +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-undef +=3D "perl-module-test2-compare=
-base"
>  RDEPENDS:perl-module-test2-compare-undef +=3D "perl-module-test2-compare=
-negatable"
>  RDEPENDS:perl-module-test2-compare-undef +=3D "perl-module-test2-util-ha=
shbase"
> -RDEPENDS:perl-module-test2-compare-undef +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-compare-wildcard +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-compare-wildcard +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-compare-wildcard +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-compare-wildcard +=3D "perl-module-test2-comp=
are-base"
>  RDEPENDS:perl-module-test2-compare-wildcard +=3D "perl-module-test2-util=
-hashbase"
> -RDEPENDS:perl-module-test2-compare-wildcard +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-event-bail +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-event-bail +=3D "perl-module-test2-util-hashb=
ase"
> -RDEPENDS:perl-module-test2-event-bail +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-event-diag +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-event-diag +=3D "perl-module-test2-util-hashb=
ase"
> -RDEPENDS:perl-module-test2-event-diag +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-event-encoding +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-event-encoding +=3D "perl-module-test2-util-h=
ashbase"
> -RDEPENDS:perl-module-test2-event-encoding +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-event-exception +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-event-exception +=3D "perl-module-test2-util-=
hashbase"
> -RDEPENDS:perl-module-test2-event-exception +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-eventfacet-about +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-eventfacet-about +=3D "perl-module-test2-util=
-hashbase"
> -RDEPENDS:perl-module-test2-eventfacet-about +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-eventfacet-amnesty +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-eventfacet-amnesty +=3D "perl-module-test2-ut=
il-hashbase"
> -RDEPENDS:perl-module-test2-eventfacet-amnesty +=3D "perl-module-warnings=
"
> -RDEPENDS:perl-module-test2-eventfacet-assert +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-eventfacet-assert +=3D "perl-module-test2-uti=
l-hashbase"
> -RDEPENDS:perl-module-test2-eventfacet-assert +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-eventfacet-control +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-eventfacet-control +=3D "perl-module-test2-ut=
il-hashbase"
> -RDEPENDS:perl-module-test2-eventfacet-control +=3D "perl-module-warnings=
"
> -RDEPENDS:perl-module-test2-eventfacet-error +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-eventfacet-error +=3D "perl-module-test2-util=
-hashbase"
> -RDEPENDS:perl-module-test2-eventfacet-error +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-eventfacet-hub +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-eventfacet-hub +=3D "perl-module-test2-util-h=
ashbase"
> -RDEPENDS:perl-module-test2-eventfacet-hub +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-eventfacet-info +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-eventfacet-info +=3D "perl-module-test2-util-=
hashbase"
> -RDEPENDS:perl-module-test2-eventfacet-info +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-eventfacet-info-table +=3D "perl-module-stric=
t"
> -RDEPENDS:perl-module-test2-eventfacet-info-table +=3D "perl-module-test2=
-util-hashbase"
> -RDEPENDS:perl-module-test2-eventfacet-info-table +=3D "perl-module-warni=
ngs"
> -RDEPENDS:perl-module-test2-eventfacet-meta +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-eventfacet-meta +=3D "perl-module-vars"
> -RDEPENDS:perl-module-test2-eventfacet-meta +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-eventfacet-parent +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-eventfacet-parent +=3D "perl-module-test2-uti=
l-hashbase"
> -RDEPENDS:perl-module-test2-eventfacet-parent +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-eventfacet +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-eventfacet +=3D "perl-module-test2-util-hashb=
ase"
> -RDEPENDS:perl-module-test2-eventfacet +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-eventfacet-plan +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-eventfacet-plan +=3D "perl-module-test2-util-=
hashbase"
> -RDEPENDS:perl-module-test2-eventfacet-plan +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-eventfacet-render +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-eventfacet-render +=3D "perl-module-test2-uti=
l-hashbase"
> -RDEPENDS:perl-module-test2-eventfacet-render +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-eventfacet-trace +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-eventfacet-trace +=3D "perl-module-test2-util=
"
> -RDEPENDS:perl-module-test2-eventfacet-trace +=3D "perl-module-test2-util=
-hashbase"
> -RDEPENDS:perl-module-test2-eventfacet-trace +=3D "perl-module-time-hires=
"
> -RDEPENDS:perl-module-test2-eventfacet-trace +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-event-fail +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-event-fail +=3D "perl-module-test2-event"
> -RDEPENDS:perl-module-test2-event-fail +=3D "perl-module-test2-eventfacet=
-info"
> -RDEPENDS:perl-module-test2-event-fail +=3D "perl-module-test2-util-hashb=
ase"
> -RDEPENDS:perl-module-test2-event-fail +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-event-generic +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-event-generic +=3D "perl-module-test2-util-ha=
shbase"
> -RDEPENDS:perl-module-test2-event-generic +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-event-note +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-event-note +=3D "perl-module-test2-util-hashb=
ase"
> -RDEPENDS:perl-module-test2-event-note +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-event-ok +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-event-ok +=3D "perl-module-test2-util-hashbas=
e"
> -RDEPENDS:perl-module-test2-event-ok +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-event-pass +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-event-pass +=3D "perl-module-test2-event"
> -RDEPENDS:perl-module-test2-event-pass +=3D "perl-module-test2-eventfacet=
-info"
> -RDEPENDS:perl-module-test2-event-pass +=3D "perl-module-test2-util-hashb=
ase"
> -RDEPENDS:perl-module-test2-event-pass +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-event +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-event +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-event +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-test2-event +=3D "perl-module-test2-eventfacet-abou=
t"
>  RDEPENDS:perl-module-test2-event +=3D "perl-module-test2-eventfacet-amne=
sty"
>  RDEPENDS:perl-module-test2-event +=3D "perl-module-test2-eventfacet-asse=
rt"
> @@ -2271,202 +1877,191 @@ RDEPENDS:perl-module-test2-event +=3D "perl-mod=
ule-test2-util"
>  RDEPENDS:perl-module-test2-event +=3D "perl-module-test2-util-externalme=
ta"
>  RDEPENDS:perl-module-test2-event +=3D "perl-module-test2-util-hashbase"
>  RDEPENDS:perl-module-test2-event +=3D "perl-module-test2-util-trace"
> -RDEPENDS:perl-module-test2-event +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-event-plan +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-event-bail +=3D "perl-module-test2-event"
> +RDEPENDS:perl-module-test2-event-bail +=3D "perl-module-test2-util-hashb=
ase"
> +RDEPENDS:perl-module-test2-event-diag +=3D "perl-module-test2-event"
> +RDEPENDS:perl-module-test2-event-diag +=3D "perl-module-test2-util-hashb=
ase"
> +RDEPENDS:perl-module-test2-event-encoding +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-event-encoding +=3D "perl-module-test2-event"
> +RDEPENDS:perl-module-test2-event-encoding +=3D "perl-module-test2-util-h=
ashbase"
> +RDEPENDS:perl-module-test2-event-exception +=3D "perl-module-test2-event=
"
> +RDEPENDS:perl-module-test2-event-exception +=3D "perl-module-test2-util-=
hashbase"
> +RDEPENDS:perl-module-test2-event-fail +=3D "perl-module-test2-event"
> +RDEPENDS:perl-module-test2-event-fail +=3D "perl-module-test2-eventfacet=
-info"
> +RDEPENDS:perl-module-test2-event-fail +=3D "perl-module-test2-util-hashb=
ase"
> +RDEPENDS:perl-module-test2-event-generic +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-event-generic +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-event-generic +=3D "perl-module-test2-event"
> +RDEPENDS:perl-module-test2-event-generic +=3D "perl-module-test2-util-ha=
shbase"
> +RDEPENDS:perl-module-test2-event-note +=3D "perl-module-test2-event"
> +RDEPENDS:perl-module-test2-event-note +=3D "perl-module-test2-util-hashb=
ase"
> +RDEPENDS:perl-module-test2-event-ok +=3D "perl-module-test2-event"
> +RDEPENDS:perl-module-test2-event-ok +=3D "perl-module-test2-util-hashbas=
e"
> +RDEPENDS:perl-module-test2-event-pass +=3D "perl-module-test2-event"
> +RDEPENDS:perl-module-test2-event-pass +=3D "perl-module-test2-eventfacet=
-info"
> +RDEPENDS:perl-module-test2-event-pass +=3D "perl-module-test2-util-hashb=
ase"
> +RDEPENDS:perl-module-test2-event-plan +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-event-plan +=3D "perl-module-test2-event"
>  RDEPENDS:perl-module-test2-event-plan +=3D "perl-module-test2-util-hashb=
ase"
> -RDEPENDS:perl-module-test2-event-plan +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-event-skip +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-event-skip +=3D "perl-module-test2-event-ok"
>  RDEPENDS:perl-module-test2-event-skip +=3D "perl-module-test2-util-hashb=
ase"
> -RDEPENDS:perl-module-test2-event-skip +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-event-subtest +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-event-subtest +=3D "perl-module-test2-event-o=
k"
>  RDEPENDS:perl-module-test2-event-subtest +=3D "perl-module-test2-util-ha=
shbase"
> -RDEPENDS:perl-module-test2-event-subtest +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-event-tap-version +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-event-tap-version +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-event-tap-version +=3D "perl-module-test2-eve=
nt"
>  RDEPENDS:perl-module-test2-event-tap-version +=3D "perl-module-test2-uti=
l-hashbase"
> -RDEPENDS:perl-module-test2-event-tap-version +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-event-v2 +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-event-v2 +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-event-v2 +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-event-v2 +=3D "perl-module-test2-event"
>  RDEPENDS:perl-module-test2-event-v2 +=3D "perl-module-test2-util-facets2=
legacy"
>  RDEPENDS:perl-module-test2-event-v2 +=3D "perl-module-test2-util-hashbas=
e"
> -RDEPENDS:perl-module-test2-event-v2 +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-event-waiting +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-event-waiting +=3D "perl-module-test2-event"
>  RDEPENDS:perl-module-test2-event-waiting +=3D "perl-module-test2-util-ha=
shbase"
> -RDEPENDS:perl-module-test2-event-waiting +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-formatter +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-eventfacet +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-eventfacet +=3D "perl-module-test2-util-hashb=
ase"
> +RDEPENDS:perl-module-test2-eventfacet-about +=3D "perl-module-test2-even=
tfacet"
> +RDEPENDS:perl-module-test2-eventfacet-about +=3D "perl-module-test2-util=
-hashbase"
> +RDEPENDS:perl-module-test2-eventfacet-amnesty +=3D "perl-module-test2-ev=
entfacet"
> +RDEPENDS:perl-module-test2-eventfacet-amnesty +=3D "perl-module-test2-ut=
il-hashbase"
> +RDEPENDS:perl-module-test2-eventfacet-assert +=3D "perl-module-test2-eve=
ntfacet"
> +RDEPENDS:perl-module-test2-eventfacet-assert +=3D "perl-module-test2-uti=
l-hashbase"
> +RDEPENDS:perl-module-test2-eventfacet-control +=3D "perl-module-test2-ev=
entfacet"
> +RDEPENDS:perl-module-test2-eventfacet-control +=3D "perl-module-test2-ut=
il-hashbase"
> +RDEPENDS:perl-module-test2-eventfacet-error +=3D "perl-module-test2-even=
tfacet"
> +RDEPENDS:perl-module-test2-eventfacet-error +=3D "perl-module-test2-util=
-hashbase"
> +RDEPENDS:perl-module-test2-eventfacet-hub +=3D "perl-module-test2-eventf=
acet"
> +RDEPENDS:perl-module-test2-eventfacet-hub +=3D "perl-module-test2-util-h=
ashbase"
> +RDEPENDS:perl-module-test2-eventfacet-info +=3D "perl-module-test2-event=
facet"
> +RDEPENDS:perl-module-test2-eventfacet-info +=3D "perl-module-test2-util-=
hashbase"
> +RDEPENDS:perl-module-test2-eventfacet-info-table +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-eventfacet-info-table +=3D "perl-module-test2=
-util-hashbase"
> +RDEPENDS:perl-module-test2-eventfacet-meta +=3D "perl-module-test2-event=
facet"
> +RDEPENDS:perl-module-test2-eventfacet-parent +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-eventfacet-parent +=3D "perl-module-test2-eve=
ntfacet"
> +RDEPENDS:perl-module-test2-eventfacet-parent +=3D "perl-module-test2-uti=
l-hashbase"
> +RDEPENDS:perl-module-test2-eventfacet-plan +=3D "perl-module-test2-event=
facet"
> +RDEPENDS:perl-module-test2-eventfacet-plan +=3D "perl-module-test2-util-=
hashbase"
> +RDEPENDS:perl-module-test2-eventfacet-render +=3D "perl-module-test2-eve=
ntfacet"
> +RDEPENDS:perl-module-test2-eventfacet-render +=3D "perl-module-test2-uti=
l-hashbase"
> +RDEPENDS:perl-module-test2-eventfacet-trace +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-eventfacet-trace +=3D "perl-module-test2-even=
tfacet"
> +RDEPENDS:perl-module-test2-eventfacet-trace +=3D "perl-module-test2-util=
"
> +RDEPENDS:perl-module-test2-eventfacet-trace +=3D "perl-module-test2-util=
-hashbase"
> +RDEPENDS:perl-module-test2-eventfacet-trace +=3D "perl-module-time-hires=
"
>  RDEPENDS:perl-module-test2-formatter +=3D "perl-module-test2-api"
> -RDEPENDS:perl-module-test2-formatter +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-formatter-tap +=3D "perl-module-data-dumper"
> -RDEPENDS:perl-module-test2-formatter-tap +=3D "perl-module-strict"
>  RDEPENDS:perl-module-test2-formatter-tap +=3D "perl-module-test2-api"
> +RDEPENDS:perl-module-test2-formatter-tap +=3D "perl-module-test2-formatt=
er"
>  RDEPENDS:perl-module-test2-formatter-tap +=3D "perl-module-test2-util"
>  RDEPENDS:perl-module-test2-formatter-tap +=3D "perl-module-test2-util-ha=
shbase"
> -RDEPENDS:perl-module-test2-formatter-tap +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-hub-interceptor +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-hub-interceptor +=3D "perl-module-test2-hub-i=
nterceptor-terminator"
> -RDEPENDS:perl-module-test2-hub-interceptor +=3D "perl-module-test2-util-=
hashbase"
> -RDEPENDS:perl-module-test2-hub-interceptor +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-hub-interceptor-terminator +=3D "perl-module-=
strict"
> -RDEPENDS:perl-module-test2-hub-interceptor-terminator +=3D "perl-module-=
warnings"
> +RDEPENDS:perl-module-test2-handle +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-handle +=3D "perl-module-test2-util"
> +RDEPENDS:perl-module-test2-handle +=3D "perl-module-test2-util-hashbase"
> +RDEPENDS:perl-module-test2-hub +=3D "perl-module-carp"
>  RDEPENDS:perl-module-test2-hub +=3D "perl-module-list-util"
> -RDEPENDS:perl-module-test2-hub +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-hub +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-test2-hub +=3D "perl-module-test2-util"
>  RDEPENDS:perl-module-test2-hub +=3D "perl-module-test2-util-externalmeta=
"
>  RDEPENDS:perl-module-test2-hub +=3D "perl-module-test2-util-hashbase"
> -RDEPENDS:perl-module-test2-hub +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-hub-subtest +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-hub-interceptor +=3D "perl-module-test2-hub"
> +RDEPENDS:perl-module-test2-hub-interceptor +=3D "perl-module-test2-hub-i=
nterceptor-terminator"
> +RDEPENDS:perl-module-test2-hub-interceptor +=3D "perl-module-test2-util-=
hashbase"
> +RDEPENDS:perl-module-test2-hub-subtest +=3D "perl-module-test2-hub"
>  RDEPENDS:perl-module-test2-hub-subtest +=3D "perl-module-test2-util"
>  RDEPENDS:perl-module-test2-hub-subtest +=3D "perl-module-test2-util-hash=
base"
> -RDEPENDS:perl-module-test2-hub-subtest +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-test2-ipc +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-ipc +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test2-ipc +=3D "perl-module-test2-api"
> +RDEPENDS:perl-module-test2-ipc +=3D "perl-module-test2-api-instance"
> +RDEPENDS:perl-module-test2-ipc +=3D "perl-module-test2-ipc-driver-files"
> +RDEPENDS:perl-module-test2-ipc +=3D "perl-module-test2-util"
> +RDEPENDS:perl-module-test2-ipc-driver +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-ipc-driver +=3D "perl-module-test2-api"
> +RDEPENDS:perl-module-test2-ipc-driver +=3D "perl-module-test2-util-hashb=
ase"
>  RDEPENDS:perl-module-test2-ipc-driver-files +=3D "perl-module-data-dumpe=
r"
> +RDEPENDS:perl-module-test2-ipc-driver-files +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-test2-ipc-driver-files +=3D "perl-module-file-temp"
>  RDEPENDS:perl-module-test2-ipc-driver-files +=3D "perl-module-json-pp"
>  RDEPENDS:perl-module-test2-ipc-driver-files +=3D "perl-module-posix"
> +RDEPENDS:perl-module-test2-ipc-driver-files +=3D "perl-module-scalar-uti=
l"
>  RDEPENDS:perl-module-test2-ipc-driver-files +=3D "perl-module-storable"
> -RDEPENDS:perl-module-test2-ipc-driver-files +=3D "perl-module-strict"
>  RDEPENDS:perl-module-test2-ipc-driver-files +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-ipc-driver-files +=3D "perl-module-test2-even=
t-waiting"
> +RDEPENDS:perl-module-test2-ipc-driver-files +=3D "perl-module-test2-ipc-=
driver"
>  RDEPENDS:perl-module-test2-ipc-driver-files +=3D "perl-module-test2-util=
"
>  RDEPENDS:perl-module-test2-ipc-driver-files +=3D "perl-module-test2-util=
-hashbase"
> -RDEPENDS:perl-module-test2-ipc-driver-files +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-ipc-driver +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-ipc-driver +=3D "perl-module-test2-api"
> -RDEPENDS:perl-module-test2-ipc-driver +=3D "perl-module-test2-util-hashb=
ase"
> -RDEPENDS:perl-module-test2-ipc-driver +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-ipc +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-ipc +=3D "perl-module-test2-api"
> -RDEPENDS:perl-module-test2-ipc +=3D "perl-module-test2-api-instance"
> -RDEPENDS:perl-module-test2-ipc +=3D "perl-module-test2-ipc-driver-files"
> -RDEPENDS:perl-module-test2-ipc +=3D "perl-module-test2-util"
> -RDEPENDS:perl-module-test2-ipc +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-manual-anatomy-api +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-manual-anatomy-api +=3D "perl-module-warnings=
"
> -RDEPENDS:perl-module-test2-manual-anatomy-context +=3D "perl-module-stri=
ct"
> -RDEPENDS:perl-module-test2-manual-anatomy-context +=3D "perl-module-warn=
ings"
> -RDEPENDS:perl-module-test2-manual-anatomy-endtoend +=3D "perl-module-str=
ict"
> -RDEPENDS:perl-module-test2-manual-anatomy-endtoend +=3D "perl-module-war=
nings"
> -RDEPENDS:perl-module-test2-manual-anatomy-event +=3D "perl-module-strict=
"
> -RDEPENDS:perl-module-test2-manual-anatomy-event +=3D "perl-module-warnin=
gs"
> -RDEPENDS:perl-module-test2-manual-anatomy-hubs +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-manual-anatomy-hubs +=3D "perl-module-warning=
s"
> -RDEPENDS:perl-module-test2-manual-anatomy-ipc +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-manual-anatomy-ipc +=3D "perl-module-warnings=
"
> -RDEPENDS:perl-module-test2-manual-anatomy +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-manual-anatomy +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-manual-anatomy-utilities +=3D "perl-module-st=
rict"
> -RDEPENDS:perl-module-test2-manual-anatomy-utilities +=3D "perl-module-wa=
rnings"
> -RDEPENDS:perl-module-test2-manual-concurrency +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-manual-concurrency +=3D "perl-module-warnings=
"
> -RDEPENDS:perl-module-test2-manual +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-manual +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-manual-testing-introduction +=3D "perl-module=
-strict"
> -RDEPENDS:perl-module-test2-manual-testing-introduction +=3D "perl-module=
-warnings"
> -RDEPENDS:perl-module-test2-manual-testing-migrating +=3D "perl-module-st=
rict"
> -RDEPENDS:perl-module-test2-manual-testing-migrating +=3D "perl-module-wa=
rnings"
> -RDEPENDS:perl-module-test2-manual-testing +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-manual-testing +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-manual-testing-planning +=3D "perl-module-str=
ict"
> -RDEPENDS:perl-module-test2-manual-testing-planning +=3D "perl-module-war=
nings"
> -RDEPENDS:perl-module-test2-manual-testing-todo +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-manual-testing-todo +=3D "perl-module-warning=
s"
> -RDEPENDS:perl-module-test2-manual-tooling-nesting +=3D "perl-module-stri=
ct"
> -RDEPENDS:perl-module-test2-manual-tooling-nesting +=3D "perl-module-warn=
ings"
> -RDEPENDS:perl-module-test2-manual-tooling +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-manual-tooling +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-manual-tooling-subtest +=3D "perl-module-stri=
ct"
> -RDEPENDS:perl-module-test2-manual-tooling-subtest +=3D "perl-module-warn=
ings"
> -RDEPENDS:perl-module-test2-manual-tooling-testing +=3D "perl-module-stri=
ct"
> -RDEPENDS:perl-module-test2-manual-tooling-testing +=3D "perl-module-warn=
ings"
> -RDEPENDS:perl-module-test2-mock +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-ipc-driver-files +=3D "perl-module-test2-util=
-sig"
> +RDEPENDS:perl-module-test2-mock +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-mock +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-test2-mock +=3D "perl-module-test2-util"
>  RDEPENDS:perl-module-test2-mock +=3D "perl-module-test2-util-hashbase"
>  RDEPENDS:perl-module-test2-mock +=3D "perl-module-test2-util-stash"
>  RDEPENDS:perl-module-test2-mock +=3D "perl-module-test2-util-sub"
> -RDEPENDS:perl-module-test2-mock +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2 +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2 +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-plugin-bailonfail +=3D "perl-module-strict"
>  RDEPENDS:perl-module-test2-plugin-bailonfail +=3D "perl-module-test2-api=
"
> -RDEPENDS:perl-module-test2-plugin-bailonfail +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-plugin-dieonfail +=3D "perl-module-strict"
>  RDEPENDS:perl-module-test2-plugin-dieonfail +=3D "perl-module-test2-api"
> -RDEPENDS:perl-module-test2-plugin-dieonfail +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-plugin-exitsummary +=3D "perl-module-strict"
>  RDEPENDS:perl-module-test2-plugin-exitsummary +=3D "perl-module-test2-ap=
i"
> -RDEPENDS:perl-module-test2-plugin-exitsummary +=3D "perl-module-warnings=
"
> -RDEPENDS:perl-module-test2-plugin +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-plugin +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-plugin-srand +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-plugin-srand +=3D "perl-module-carp"
>  RDEPENDS:perl-module-test2-plugin-srand +=3D "perl-module-test2-api"
> -RDEPENDS:perl-module-test2-plugin-srand +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-plugin-times +=3D "perl-module-strict"
>  RDEPENDS:perl-module-test2-plugin-times +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-plugin-times +=3D "perl-module-test2-util-tim=
es"
>  RDEPENDS:perl-module-test2-plugin-times +=3D "perl-module-time-hires"
> -RDEPENDS:perl-module-test2-plugin-times +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-plugin-utf8 +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-plugin-utf8 +=3D "perl-module-carp"
>  RDEPENDS:perl-module-test2-plugin-utf8 +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-plugin-utf8 +=3D "perl-module-utf8"
> -RDEPENDS:perl-module-test2-plugin-utf8 +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-test2-require +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-require +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-require-authortesting +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-require-authortesting +=3D "perl-module-stric=
t"
> -RDEPENDS:perl-module-test2-require-authortesting +=3D "perl-module-warni=
ngs"
> +RDEPENDS:perl-module-test2-require-authortesting +=3D "perl-module-test2=
-require"
>  RDEPENDS:perl-module-test2-require-automatedtesting +=3D "perl-module-ba=
se"
> -RDEPENDS:perl-module-test2-require-automatedtesting +=3D "perl-module-st=
rict"
> -RDEPENDS:perl-module-test2-require-automatedtesting +=3D "perl-module-wa=
rnings"
> +RDEPENDS:perl-module-test2-require-automatedtesting +=3D "perl-module-te=
st2-require"
>  RDEPENDS:perl-module-test2-require-envvar +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-require-envvar +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-require-envvar +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-test2-require-envvar +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-require-envvar +=3D "perl-module-test2-requir=
e"
>  RDEPENDS:perl-module-test2-require-extendedtesting +=3D "perl-module-bas=
e"
> -RDEPENDS:perl-module-test2-require-extendedtesting +=3D "perl-module-str=
ict"
> -RDEPENDS:perl-module-test2-require-extendedtesting +=3D "perl-module-war=
nings"
> +RDEPENDS:perl-module-test2-require-extendedtesting +=3D "perl-module-tes=
t2-require"
>  RDEPENDS:perl-module-test2-require-fork +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-require-fork +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-require-fork +=3D "perl-module-test2-require"
>  RDEPENDS:perl-module-test2-require-fork +=3D "perl-module-test2-util"
> -RDEPENDS:perl-module-test2-require-fork +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-require-module +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-require-module +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-require-module +=3D "perl-module-test2-requir=
e"
>  RDEPENDS:perl-module-test2-require-module +=3D "perl-module-test2-util"
> -RDEPENDS:perl-module-test2-require-module +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-require-noninteractivetesting +=3D "perl-modu=
le-base"
> -RDEPENDS:perl-module-test2-require-noninteractivetesting +=3D "perl-modu=
le-strict"
> -RDEPENDS:perl-module-test2-require-noninteractivetesting +=3D "perl-modu=
le-warnings"
> -RDEPENDS:perl-module-test2-require +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-require +=3D "perl-module-test2-api"
> -RDEPENDS:perl-module-test2-require +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-test2-require-noninteractivetesting +=3D "perl-modu=
le-test2-require"
>  RDEPENDS:perl-module-test2-require-perl +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-require-perl +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-require-perl +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-require-perl +=3D "perl-module-test2-require"
>  RDEPENDS:perl-module-test2-require-perl +=3D "perl-module-test2-util"
> -RDEPENDS:perl-module-test2-require-perl +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-require-realfork +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-require-realfork +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-require-realfork +=3D "perl-module-test2-requ=
ire"
>  RDEPENDS:perl-module-test2-require-realfork +=3D "perl-module-test2-util=
"
> -RDEPENDS:perl-module-test2-require-realfork +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-require-releasetesting +=3D "perl-module-base=
"
> -RDEPENDS:perl-module-test2-require-releasetesting +=3D "perl-module-stri=
ct"
> -RDEPENDS:perl-module-test2-require-releasetesting +=3D "perl-module-warn=
ings"
> -RDEPENDS:perl-module-test2-require-threads +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-require-threads +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-require-releasetesting +=3D "perl-module-test=
2-require"
> +RDEPENDS:perl-module-test2-require-threads +=3D "perl-module-test2-requi=
re"
>  RDEPENDS:perl-module-test2-require-threads +=3D "perl-module-test2-util"
> -RDEPENDS:perl-module-test2-require-threads +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-suite +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-suite +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-test2-todo +=3D "perl-module-carp"
>  RDEPENDS:perl-module-test2-todo +=3D "perl-module-overload"
> -RDEPENDS:perl-module-test2-todo +=3D "perl-module-strict"
>  RDEPENDS:perl-module-test2-todo +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-todo +=3D "perl-module-test2-util-hashbase"
> -RDEPENDS:perl-module-test2-todo +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-tools-asyncsubtest +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-tools-asyncsubtest +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-tools-asyncsubtest +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-tools-asyncsubtest +=3D "perl-module-exporter=
"
>  RDEPENDS:perl-module-test2-tools-asyncsubtest +=3D "perl-module-test2-ap=
i"
>  RDEPENDS:perl-module-test2-tools-asyncsubtest +=3D "perl-module-test2-as=
yncsubtest"
>  RDEPENDS:perl-module-test2-tools-asyncsubtest +=3D "perl-module-test2-ip=
c"
> -RDEPENDS:perl-module-test2-tools-asyncsubtest +=3D "perl-module-warnings=
"
>  RDEPENDS:perl-module-test2-tools-basic +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-tools-basic +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-tools-basic +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-tools-basic +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-test2-tools-basic +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-tools-basic +=3D "perl-module-test2-todo"
> -RDEPENDS:perl-module-test2-tools-basic +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-test2-tools-class +=3D "perl-module-base"
> +RDEPENDS:perl-module-test2-tools-class +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test2-tools-class +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-tools-class +=3D "perl-module-test2-api"
> +RDEPENDS:perl-module-test2-tools-class +=3D "perl-module-test2-util-ref"
>  RDEPENDS:perl-module-test2-tools-classiccompare +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-tools-classiccompare +=3D "perl-module-strict=
"
> +RDEPENDS:perl-module-test2-tools-classiccompare +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-tools-classiccompare +=3D "perl-module-export=
er"
> +RDEPENDS:perl-module-test2-tools-classiccompare +=3D "perl-module-scalar=
-util"
>  RDEPENDS:perl-module-test2-tools-classiccompare +=3D "perl-module-test2-=
api"
>  RDEPENDS:perl-module-test2-tools-classiccompare +=3D "perl-module-test2-=
compare"
>  RDEPENDS:perl-module-test2-tools-classiccompare +=3D "perl-module-test2-=
compare-array"
> @@ -2488,15 +2083,11 @@ RDEPENDS:perl-module-test2-tools-classiccompare +=
=3D "perl-module-test2-compare-un
>  RDEPENDS:perl-module-test2-tools-classiccompare +=3D "perl-module-test2-=
compare-wildcard"
>  RDEPENDS:perl-module-test2-tools-classiccompare +=3D "perl-module-test2-=
util-ref"
>  RDEPENDS:perl-module-test2-tools-classiccompare +=3D "perl-module-test2-=
util-table"
> -RDEPENDS:perl-module-test2-tools-classiccompare +=3D "perl-module-warnin=
gs"
> -RDEPENDS:perl-module-test2-tools-class +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-tools-class +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-tools-class +=3D "perl-module-test2-api"
> -RDEPENDS:perl-module-test2-tools-class +=3D "perl-module-test2-util-ref"
> -RDEPENDS:perl-module-test2-tools-class +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-tools-compare +=3D "perl-module-base"
> +RDEPENDS:perl-module-test2-tools-compare +=3D "perl-module-carp"
>  RDEPENDS:perl-module-test2-tools-compare +=3D "perl-module-data-dumper"
> -RDEPENDS:perl-module-test2-tools-compare +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-tools-compare +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test2-tools-compare +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-test2-tools-compare +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-tools-compare +=3D "perl-module-test2-compare=
"
>  RDEPENDS:perl-module-test2-tools-compare +=3D "perl-module-test2-compare=
-array"
> @@ -2522,59 +2113,55 @@ RDEPENDS:perl-module-test2-tools-compare +=3D "pe=
rl-module-test2-compare-undef"
>  RDEPENDS:perl-module-test2-tools-compare +=3D "perl-module-test2-compare=
-wildcard"
>  RDEPENDS:perl-module-test2-tools-compare +=3D "perl-module-test2-util"
>  RDEPENDS:perl-module-test2-tools-compare +=3D "perl-module-test2-util-re=
f"
> -RDEPENDS:perl-module-test2-tools-compare +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-tools-defer +=3D "perl-module-base"
> +RDEPENDS:perl-module-test2-tools-defer +=3D "perl-module-carp"
>  RDEPENDS:perl-module-test2-tools-defer +=3D "perl-module-data-dumper"
> -RDEPENDS:perl-module-test2-tools-defer +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-tools-defer +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-test2-tools-defer +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-tools-defer +=3D "perl-module-test2-util"
> -RDEPENDS:perl-module-test2-tools-defer +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-tools-encoding +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-tools-encoding +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-tools-encoding +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-tools-encoding +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-test2-tools-encoding +=3D "perl-module-test2-api"
> -RDEPENDS:perl-module-test2-tools-encoding +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-tools-event +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-tools-event +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-tools-event +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-test2-tools-event +=3D "perl-module-test2-util"
> -RDEPENDS:perl-module-test2-tools-event +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-tools-exception +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-tools-exception +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-tools-exception +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-tools-exception +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-test2-tools-exception +=3D "perl-module-test2-api"
> -RDEPENDS:perl-module-test2-tools-exception +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-tools-exports +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-tools-exports +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-tools-exports +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-tools-exports +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-test2-tools-exports +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-tools-exports +=3D "perl-module-test2-util-st=
ash"
> -RDEPENDS:perl-module-test2-tools-exports +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-tools-gentemp +=3D "perl-module-base"
> +RDEPENDS:perl-module-test2-tools-gentemp +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test2-tools-gentemp +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-test2-tools-gentemp +=3D "perl-module-file-temp"
> -RDEPENDS:perl-module-test2-tools-gentemp +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-tools-gentemp +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-tools-grab +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-tools-grab +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-tools-grab +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-test2-tools-grab +=3D "perl-module-test2-eventfacet=
-trace"
>  RDEPENDS:perl-module-test2-tools-grab +=3D "perl-module-test2-util-grabb=
er"
> -RDEPENDS:perl-module-test2-tools-grab +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-tools-mock +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-tools-mock +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-tools-mock +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-tools-mock +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test2-tools-mock +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-test2-tools-mock +=3D "perl-module-test2-mock"
>  RDEPENDS:perl-module-test2-tools-mock +=3D "perl-module-test2-util"
>  RDEPENDS:perl-module-test2-tools-mock +=3D "perl-module-test2-util-sub"
> -RDEPENDS:perl-module-test2-tools-mock +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-tools +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-tools +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-test2-tools-ref +=3D "perl-module-base"
> +RDEPENDS:perl-module-test2-tools-ref +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test2-tools-ref +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-tools-ref +=3D "perl-module-test2-api"
> +RDEPENDS:perl-module-test2-tools-ref +=3D "perl-module-test2-util-ref"
>  RDEPENDS:perl-module-test2-tools-refcount +=3D "perl-module-b"
>  RDEPENDS:perl-module-test2-tools-refcount +=3D "perl-module-base"
>  RDEPENDS:perl-module-test2-tools-refcount +=3D "perl-module-constant"
> -RDEPENDS:perl-module-test2-tools-refcount +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-tools-refcount +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test2-tools-refcount +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-test2-tools-refcount +=3D "perl-module-test2-api"
> -RDEPENDS:perl-module-test2-tools-refcount +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-tools-ref +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-tools-ref +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-tools-ref +=3D "perl-module-test2-api"
> -RDEPENDS:perl-module-test2-tools-ref +=3D "perl-module-test2-util-ref"
> -RDEPENDS:perl-module-test2-tools-ref +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-tools-spec +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-tools-spec +=3D "perl-module-carp"
>  RDEPENDS:perl-module-test2-tools-spec +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-tools-spec +=3D "perl-module-test2-tools-mock=
"
>  RDEPENDS:perl-module-test2-tools-spec +=3D "perl-module-test2-util-impor=
ter"
> @@ -2582,17 +2169,13 @@ RDEPENDS:perl-module-test2-tools-spec +=3D "perl-=
module-test2-workflow"
>  RDEPENDS:perl-module-test2-tools-spec +=3D "perl-module-test2-workflow-r=
unner"
>  RDEPENDS:perl-module-test2-tools-spec +=3D "perl-module-test2-workflow-t=
ask-action"
>  RDEPENDS:perl-module-test2-tools-spec +=3D "perl-module-test2-workflow-t=
ask-group"
> -RDEPENDS:perl-module-test2-tools-spec +=3D "perl-module-vars"
> -RDEPENDS:perl-module-test2-tools-spec +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-tools-subtest +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-tools-subtest +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-tools-subtest +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-test2-tools-subtest +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-tools-subtest +=3D "perl-module-test2-util"
> -RDEPENDS:perl-module-test2-tools-subtest +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-tools-target +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-tools-target +=3D "perl-module-carp"
>  RDEPENDS:perl-module-test2-tools-target +=3D "perl-module-test2-util"
> -RDEPENDS:perl-module-test2-tools-target +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-tools-tester +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-tools-tester +=3D "perl-module-carp"
>  RDEPENDS:perl-module-test2-tools-tester +=3D "perl-module-test2-eventfac=
et-about"
>  RDEPENDS:perl-module-test2-tools-tester +=3D "perl-module-test2-eventfac=
et-amnesty"
>  RDEPENDS:perl-module-test2-tools-tester +=3D "perl-module-test2-eventfac=
et-assert"
> @@ -2608,72 +2191,60 @@ RDEPENDS:perl-module-test2-tools-tester +=3D "per=
l-module-test2-eventfacet-render"
>  RDEPENDS:perl-module-test2-tools-tester +=3D "perl-module-test2-eventfac=
et-trace"
>  RDEPENDS:perl-module-test2-tools-tester +=3D "perl-module-test2-util-imp=
orter"
>  RDEPENDS:perl-module-test2-tools-tester +=3D "perl-module-test2-util-ref=
"
> -RDEPENDS:perl-module-test2-tools-tester +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-tools-tiny +=3D "perl-module-data-dumper"
> -RDEPENDS:perl-module-test2-tools-tiny +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-tools-tiny +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test2-tools-tiny +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-test2-tools-tiny +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-tools-tiny +=3D "perl-module-test2-hub-interc=
eptor"
>  RDEPENDS:perl-module-test2-tools-tiny +=3D "perl-module-test2-hub-interc=
eptor-terminator"
>  RDEPENDS:perl-module-test2-tools-tiny +=3D "perl-module-test2-util"
> -RDEPENDS:perl-module-test2-tools-tiny +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-tools-warnings +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-tools-warnings +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-tools-warnings +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-tools-warnings +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-test2-tools-warnings +=3D "perl-module-test2-api"
> -RDEPENDS:perl-module-test2-tools-warnings +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-util-externalmeta +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-util-externalmeta +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-util-facets2legacy +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-util-facets2legacy +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-util-facets2legacy +=3D "perl-module-warnings=
"
> -RDEPENDS:perl-module-test2-util-grabber +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-util +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-util +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test2-util +=3D "perl-module-test2-util-sig"
> +RDEPENDS:perl-module-test2-util-externalmeta +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-util-externalmeta +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test2-util-facets2legacy +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-util-facets2legacy +=3D "perl-module-exporter=
"
> +RDEPENDS:perl-module-test2-util-facets2legacy +=3D "perl-module-scalar-u=
til"
>  RDEPENDS:perl-module-test2-util-grabber +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-util-grabber +=3D "perl-module-test2-eventfac=
et-trace"
>  RDEPENDS:perl-module-test2-util-grabber +=3D "perl-module-test2-hub-inte=
rceptor"
>  RDEPENDS:perl-module-test2-util-grabber +=3D "perl-module-test2-util-has=
hbase"
> -RDEPENDS:perl-module-test2-util-grabber +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-util-guard +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-util-guard +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-util-hashbase +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-util-hashbase +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-util-importer +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-util-importer +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-util +=3D "perl-module-config"
> -RDEPENDS:perl-module-test2-util +=3D "perl-module-posix"
> -RDEPENDS:perl-module-test2-util +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-util +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-test2-util-guard +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-util-hashbase +=3D "perl-module-carp"
>  RDEPENDS:perl-module-test2-util-ref +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-util-ref +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-util-ref +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-test2-util-ref +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test2-util-ref +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-util-sig +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test2-util-sig +=3D "perl-module-posix"
> +RDEPENDS:perl-module-test2-util-sig +=3D "perl-module-test2-util"
>  RDEPENDS:perl-module-test2-util-stash +=3D "perl-module-b"
>  RDEPENDS:perl-module-test2-util-stash +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-util-stash +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-util-stash +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-test2-util-stash +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-util-stash +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-test2-util-sub +=3D "perl-module-b"
>  RDEPENDS:perl-module-test2-util-sub +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-util-sub +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-util-sub +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-util-table-cell +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-util-table-cell +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-util-table-cell +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-util-table-linebreak +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-util-table-linebreak +=3D "perl-module-strict=
"
> -RDEPENDS:perl-module-test2-util-table-linebreak +=3D "perl-module-warnin=
gs"
> +RDEPENDS:perl-module-test2-util-sub +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-util-sub +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-test2-util-table +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-util-table +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-util-table +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-util-table +=3D "perl-module-term-table"
>  RDEPENDS:perl-module-test2-util-table +=3D "perl-module-test2-util-impor=
ter"
> -RDEPENDS:perl-module-test2-util-table +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-util-term +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-util-table-cell +=3D "perl-module-base"
> +RDEPENDS:perl-module-test2-util-table-cell +=3D "perl-module-term-table-=
cell"
> +RDEPENDS:perl-module-test2-util-table-linebreak +=3D "perl-module-base"
> +RDEPENDS:perl-module-test2-util-table-linebreak +=3D "perl-module-term-t=
able-linebreak"
>  RDEPENDS:perl-module-test2-util-term +=3D "perl-module-term-table-util"
>  RDEPENDS:perl-module-test2-util-term +=3D "perl-module-test2-util-import=
er"
> -RDEPENDS:perl-module-test2-util-term +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-test2-util-times +=3D "perl-module-base"
> +RDEPENDS:perl-module-test2-util-times +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-test2-util-times +=3D "perl-module-list-util"
> -RDEPENDS:perl-module-test2-util-times +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-util-times +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-util-trace +=3D "perl-module-strict"
>  RDEPENDS:perl-module-test2-util-trace +=3D "perl-module-test2-eventfacet=
-trace"
> -RDEPENDS:perl-module-test2-util-trace +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-v0 +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-v0 +=3D "perl-module-carp"
>  RDEPENDS:perl-module-test2-v0 +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-v0 +=3D "perl-module-test2-plugin-exitsummary=
"
>  RDEPENDS:perl-module-test2-v0 +=3D "perl-module-test2-plugin-srand"
> @@ -2693,235 +2264,170 @@ RDEPENDS:perl-module-test2-v0 +=3D "perl-module=
-test2-tools-refcount"
>  RDEPENDS:perl-module-test2-v0 +=3D "perl-module-test2-tools-target"
>  RDEPENDS:perl-module-test2-v0 +=3D "perl-module-test2-tools-warnings"
>  RDEPENDS:perl-module-test2-v0 +=3D "perl-module-test2-util-importer"
> -RDEPENDS:perl-module-test2-v0 +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-test2-v1 +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-v1 +=3D "perl-module-test2-plugin-exitsummary=
"
> +RDEPENDS:perl-module-test2-v1 +=3D "perl-module-test2-plugin-srand"
> +RDEPENDS:perl-module-test2-v1 +=3D "perl-module-test2-plugin-utf8"
> +RDEPENDS:perl-module-test2-v1 +=3D "perl-module-test2-tools-target"
> +RDEPENDS:perl-module-test2-v1 +=3D "perl-module-test2-v1-base"
> +RDEPENDS:perl-module-test2-v1 +=3D "perl-module-test2-v1-handle"
> +RDEPENDS:perl-module-test2-v1-base +=3D "perl-module-test2-api"
> +RDEPENDS:perl-module-test2-v1-base +=3D "perl-module-test2-tools-basic"
> +RDEPENDS:perl-module-test2-v1-base +=3D "perl-module-test2-tools-class"
> +RDEPENDS:perl-module-test2-v1-base +=3D "perl-module-test2-tools-classic=
compare"
> +RDEPENDS:perl-module-test2-v1-base +=3D "perl-module-test2-tools-compare=
"
> +RDEPENDS:perl-module-test2-v1-base +=3D "perl-module-test2-tools-defer"
> +RDEPENDS:perl-module-test2-v1-base +=3D "perl-module-test2-tools-encodin=
g"
> +RDEPENDS:perl-module-test2-v1-base +=3D "perl-module-test2-tools-event"
> +RDEPENDS:perl-module-test2-v1-base +=3D "perl-module-test2-tools-excepti=
on"
> +RDEPENDS:perl-module-test2-v1-base +=3D "perl-module-test2-tools-exports=
"
> +RDEPENDS:perl-module-test2-v1-base +=3D "perl-module-test2-tools-mock"
> +RDEPENDS:perl-module-test2-v1-base +=3D "perl-module-test2-tools-ref"
> +RDEPENDS:perl-module-test2-v1-base +=3D "perl-module-test2-tools-refcoun=
t"
> +RDEPENDS:perl-module-test2-v1-base +=3D "perl-module-test2-tools-warning=
s"
> +RDEPENDS:perl-module-test2-v1-base +=3D "perl-module-test2-util-importer=
"
> +RDEPENDS:perl-module-test2-v1-handle +=3D "perl-module-parent"
> +RDEPENDS:perl-module-test2-v1-handle +=3D "perl-module-test2-handle"
> +RDEPENDS:perl-module-test2-workflow +=3D "perl-module-base"
> +RDEPENDS:perl-module-test2-workflow +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-test2-workflow +=3D "perl-module-scalar-util"
> +RDEPENDS:perl-module-test2-workflow +=3D "perl-module-test2-api"
> +RDEPENDS:perl-module-test2-workflow +=3D "perl-module-test2-workflow-bui=
ld"
> +RDEPENDS:perl-module-test2-workflow +=3D "perl-module-test2-workflow-tas=
k-group"
> +RDEPENDS:perl-module-test2-workflow-blockbase +=3D "perl-module-carp"
>  RDEPENDS:perl-module-test2-workflow-blockbase +=3D "perl-module-list-uti=
l"
> -RDEPENDS:perl-module-test2-workflow-blockbase +=3D "perl-module-strict"
>  RDEPENDS:perl-module-test2-workflow-blockbase +=3D "perl-module-test2-ut=
il-hashbase"
>  RDEPENDS:perl-module-test2-workflow-blockbase +=3D "perl-module-test2-ut=
il-sub"
>  RDEPENDS:perl-module-test2-workflow-blockbase +=3D "perl-module-test2-ut=
il-trace"
> -RDEPENDS:perl-module-test2-workflow-blockbase +=3D "perl-module-warnings=
"
>  RDEPENDS:perl-module-test2-workflow-build +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-workflow-build +=3D "perl-module-strict"
>  RDEPENDS:perl-module-test2-workflow-build +=3D "perl-module-test2-util-h=
ashbase"
> +RDEPENDS:perl-module-test2-workflow-build +=3D "perl-module-test2-workfl=
ow-task"
>  RDEPENDS:perl-module-test2-workflow-build +=3D "perl-module-test2-workfl=
ow-task-group"
> -RDEPENDS:perl-module-test2-workflow-build +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-workflow +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-workflow +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-workflow +=3D "perl-module-test2-api"
> -RDEPENDS:perl-module-test2-workflow +=3D "perl-module-test2-workflow-bui=
ld"
> -RDEPENDS:perl-module-test2-workflow +=3D "perl-module-test2-workflow-tas=
k-group"
> -RDEPENDS:perl-module-test2-workflow +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-test2-workflow-runner +=3D "perl-module-carp"
>  RDEPENDS:perl-module-test2-workflow-runner +=3D "perl-module-list-util"
>  RDEPENDS:perl-module-test2-workflow-runner +=3D "perl-module-overload"
> -RDEPENDS:perl-module-test2-workflow-runner +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-workflow-runner +=3D "perl-module-scalar-util=
"
>  RDEPENDS:perl-module-test2-workflow-runner +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-workflow-runner +=3D "perl-module-test2-async=
subtest"
>  RDEPENDS:perl-module-test2-workflow-runner +=3D "perl-module-test2-todo"
>  RDEPENDS:perl-module-test2-workflow-runner +=3D "perl-module-test2-util"
>  RDEPENDS:perl-module-test2-workflow-runner +=3D "perl-module-test2-util-=
hashbase"
>  RDEPENDS:perl-module-test2-workflow-runner +=3D "perl-module-time-hires"
> -RDEPENDS:perl-module-test2-workflow-runner +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test2-workflow-task-action +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-workflow-task-action +=3D "perl-module-strict=
"
> -RDEPENDS:perl-module-test2-workflow-task-action +=3D "perl-module-test2-=
util-hashbase"
> -RDEPENDS:perl-module-test2-workflow-task-action +=3D "perl-module-warnin=
gs"
> -RDEPENDS:perl-module-test2-workflow-task-group +=3D "perl-module-base"
> -RDEPENDS:perl-module-test2-workflow-task-group +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test2-workflow-task-group +=3D "perl-module-test2-u=
til-hashbase"
> -RDEPENDS:perl-module-test2-workflow-task-group +=3D "perl-module-test2-w=
orkflow-task-action"
> -RDEPENDS:perl-module-test2-workflow-task-group +=3D "perl-module-warning=
s"
>  RDEPENDS:perl-module-test2-workflow-task +=3D "perl-module-base"
> +RDEPENDS:perl-module-test2-workflow-task +=3D "perl-module-carp"
>  RDEPENDS:perl-module-test2-workflow-task +=3D "perl-module-list-util"
> -RDEPENDS:perl-module-test2-workflow-task +=3D "perl-module-strict"
> +RDEPENDS:perl-module-test2-workflow-task +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-test2-workflow-task +=3D "perl-module-test2-api"
>  RDEPENDS:perl-module-test2-workflow-task +=3D "perl-module-test2-event-e=
xception"
>  RDEPENDS:perl-module-test2-workflow-task +=3D "perl-module-test2-util-ha=
shbase"
> -RDEPENDS:perl-module-test2-workflow-task +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test-builder-formatter +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test-builder-formatter +=3D "perl-module-test2-util=
-hashbase"
> -RDEPENDS:perl-module-test-builder-formatter +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test-builder-module +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-test-builder-module +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test-builder-module +=3D "perl-module-test-builder"
> -RDEPENDS:perl-module-test-builder +=3D "perl-module-data-dumper"
> -RDEPENDS:perl-module-test-builder +=3D "perl-module-overload"
> -RDEPENDS:perl-module-test-builder +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test-builder +=3D "perl-module-test2-api"
> -RDEPENDS:perl-module-test-builder +=3D "perl-module-test2-event-subtest"
> -RDEPENDS:perl-module-test-builder +=3D "perl-module-test2-hub-subtest"
> -RDEPENDS:perl-module-test-builder +=3D "perl-module-test2-ipc"
> -RDEPENDS:perl-module-test-builder +=3D "perl-module-test2-ipc-driver-fil=
es"
> -RDEPENDS:perl-module-test-builder +=3D "perl-module-test2-util"
> -RDEPENDS:perl-module-test-builder +=3D "perl-module-test-builder-formatt=
er"
> -RDEPENDS:perl-module-test-builder +=3D "perl-module-test-builder-tododia=
g"
> -RDEPENDS:perl-module-test-builder +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test-builder-tester-color +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test-builder-tester-color +=3D "perl-module-test-bu=
ilder-tester"
> -RDEPENDS:perl-module-test-builder-tester +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-test-builder-tester +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test-builder-tester +=3D "perl-module-test-builder"
> -RDEPENDS:perl-module-test-builder-tododiag +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test-builder-tododiag +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test-harness +=3D "perl-module-base"
> -RDEPENDS:perl-module-test-harness +=3D "perl-module-config"
> -RDEPENDS:perl-module-test-harness +=3D "perl-module-constant"
> -RDEPENDS:perl-module-test-harness +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test-harness +=3D "perl-module-tap-harness"
> -RDEPENDS:perl-module-test-harness +=3D "perl-module-tap-parser-aggregato=
r"
> -RDEPENDS:perl-module-test-harness +=3D "perl-module-tap-parser-source"
> -RDEPENDS:perl-module-test-harness +=3D "perl-module-tap-parser-sourcehan=
dler-perl"
> -RDEPENDS:perl-module-test-harness +=3D "perl-module-text-parsewords"
> -RDEPENDS:perl-module-test-harness +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test-more +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test-more +=3D "perl-module-test-builder-module"
> -RDEPENDS:perl-module-test-more +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-test +=3D "perl-module-file-temp"
> -RDEPENDS:perl-module-test +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test-simple +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test-simple +=3D "perl-module-test-builder-module"
> -RDEPENDS:perl-module-test-tester-capture +=3D "perl-module-config"
> -RDEPENDS:perl-module-test-tester-capture +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test-tester-capture +=3D "perl-module-test-builder"
> -RDEPENDS:perl-module-test-tester-capture +=3D "perl-module-vars"
> -RDEPENDS:perl-module-test-tester-capturerunner +=3D "perl-module-exporte=
r"
> -RDEPENDS:perl-module-test-tester-capturerunner +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test-tester-capturerunner +=3D "perl-module-test-te=
ster-capture"
> -RDEPENDS:perl-module-test-tester-delegate +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test-tester-delegate +=3D "perl-module-vars"
> -RDEPENDS:perl-module-test-tester-delegate +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-test-tester +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-test-tester +=3D "perl-module-strict"
> -RDEPENDS:perl-module-test-tester +=3D "perl-module-test-builder"
> -RDEPENDS:perl-module-test-tester +=3D "perl-module-test-tester-captureru=
nner"
> -RDEPENDS:perl-module-test-tester +=3D "perl-module-test-tester-delegate"
> -RDEPENDS:perl-module-test-tester +=3D "perl-module-vars"
> +RDEPENDS:perl-module-test2-workflow-task +=3D "perl-module-test2-workflo=
w-blockbase"
> +RDEPENDS:perl-module-test2-workflow-task-action +=3D "perl-module-base"
> +RDEPENDS:perl-module-test2-workflow-task-action +=3D "perl-module-test2-=
util-hashbase"
> +RDEPENDS:perl-module-test2-workflow-task-action +=3D "perl-module-test2-=
workflow-task"
> +RDEPENDS:perl-module-test2-workflow-task-group +=3D "perl-module-base"
> +RDEPENDS:perl-module-test2-workflow-task-group +=3D "perl-module-carp"
> +RDEPENDS:perl-module-test2-workflow-task-group +=3D "perl-module-test2-u=
til-hashbase"
> +RDEPENDS:perl-module-test2-workflow-task-group +=3D "perl-module-test2-w=
orkflow-task"
> +RDEPENDS:perl-module-test2-workflow-task-group +=3D "perl-module-test2-w=
orkflow-task-action"
>  RDEPENDS:perl-module-text-abbrev +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-text-balanced +=3D "perl-module-carp"
>  RDEPENDS:perl-module-text-balanced +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-text-balanced +=3D "perl-module-overload"
> -RDEPENDS:perl-module-text-balanced +=3D "perl-module-strict"
> -RDEPENDS:perl-module-text-balanced +=3D "perl-module-vars"
> +RDEPENDS:perl-module-text-parsewords +=3D "perl-module-carp"
>  RDEPENDS:perl-module-text-parsewords +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-text-parsewords +=3D "perl-module-strict"
> -RDEPENDS:perl-module-text-parsewords +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-text-tabs +=3D "perl-module-strict"
> +RDEPENDS:perl-module-text-tabs +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-text-wrap +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-text-wrap +=3D "perl-module-re"
> -RDEPENDS:perl-module-text-wrap +=3D "perl-module-strict"
>  RDEPENDS:perl-module-text-wrap +=3D "perl-module-text-tabs"
> -RDEPENDS:perl-module-text-wrap +=3D "perl-module-warnings-register"
> -RDEPENDS:perl-module-thread +=3D "perl-module-config"
>  RDEPENDS:perl-module-thread +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-thread +=3D "perl-module-strict"
>  RDEPENDS:perl-module-thread +=3D "perl-module-threads"
>  RDEPENDS:perl-module-thread +=3D "perl-module-threads-shared"
> -RDEPENDS:perl-module-thread +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-thread-queue +=3D "perl-module-strict"
> +RDEPENDS:perl-module-thread-queue +=3D "perl-module-carp"
> +RDEPENDS:perl-module-thread-queue +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-thread-queue +=3D "perl-module-threads-shared"
> -RDEPENDS:perl-module-thread-queue +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-thread-semaphore +=3D "perl-module-strict"
> +RDEPENDS:perl-module-thread-semaphore +=3D "perl-module-carp"
> +RDEPENDS:perl-module-thread-semaphore +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-thread-semaphore +=3D "perl-module-threads-shared"
> -RDEPENDS:perl-module-thread-semaphore +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-threads +=3D "perl-module-config"
> +RDEPENDS:perl-module-threads +=3D "perl-module-carp"
>  RDEPENDS:perl-module-threads +=3D "perl-module-overload"
> -RDEPENDS:perl-module-threads +=3D "perl-module-strict"
> -RDEPENDS:perl-module-threads +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-threads +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-threads-shared +=3D "perl-module-config"
> -RDEPENDS:perl-module-threads-shared +=3D "perl-module-strict"
> -RDEPENDS:perl-module-threads-shared +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-threads-shared +=3D "perl-module-carp"
> +RDEPENDS:perl-module-threads-shared +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-threads-shared +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-tie-array +=3D "perl-module-strict"
> +RDEPENDS:perl-module-tie-array +=3D "perl-module-carp"
> +RDEPENDS:perl-module-tie-file +=3D "perl-module-carp"
>  RDEPENDS:perl-module-tie-file +=3D "perl-module-constant"
>  RDEPENDS:perl-module-tie-file +=3D "perl-module-fcntl"
>  RDEPENDS:perl-module-tie-file +=3D "perl-module-posix"
> -RDEPENDS:perl-module-tie-file +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tie-file +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-tie-handle +=3D "perl-module-carp"
>  RDEPENDS:perl-module-tie-handle +=3D "perl-module-tie-stdhandle"
> -RDEPENDS:perl-module-tie-handle +=3D "perl-module-warnings-register"
> -RDEPENDS:perl-module-tie-hash-namedcapture +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tie-hash +=3D "perl-module-warnings-register"
> -RDEPENDS:perl-module-tie-memoize +=3D "perl-module-strict"
> +RDEPENDS:perl-module-tie-hash +=3D "perl-module-carp"
>  RDEPENDS:perl-module-tie-memoize +=3D "perl-module-tie-hash"
> -RDEPENDS:perl-module-tie-refhash +=3D "perl-module-config"
> -RDEPENDS:perl-module-tie-refhash +=3D "perl-module-overload"
> -RDEPENDS:perl-module-tie-refhash +=3D "perl-module-strict"
> +RDEPENDS:perl-module-tie-refhash +=3D "perl-module-carp"
> +RDEPENDS:perl-module-tie-refhash +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-tie-refhash +=3D "perl-module-tie-hash"
> -RDEPENDS:perl-module-tie-scalar +=3D "perl-module-warnings-register"
> -RDEPENDS:perl-module-tie-stdhandle +=3D "perl-module-strict"
> +RDEPENDS:perl-module-tie-scalar +=3D "perl-module-carp"
>  RDEPENDS:perl-module-tie-stdhandle +=3D "perl-module-tie-handle"
> +RDEPENDS:perl-module-tie-substrhash +=3D "perl-module-carp"
>  RDEPENDS:perl-module-tie-substrhash +=3D "perl-module-integer"
> -RDEPENDS:perl-module-tie-substrhash +=3D "perl-module-strict"
> -RDEPENDS:perl-module-tie-substrhash +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-time-gmtime +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-time-gmtime +=3D "perl-module-parent"
> +RDEPENDS:perl-module-time-gmtime +=3D "perl-module-time-tm"
> +RDEPENDS:perl-module-time-hires +=3D "perl-module-carp"
>  RDEPENDS:perl-module-time-hires +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-time-hires +=3D "perl-module-strict"
>  RDEPENDS:perl-module-time-hires +=3D "perl-module-xsloader"
> -RDEPENDS:perl-module-time-local +=3D "perl-module-config"
> +RDEPENDS:perl-module-time-local +=3D "perl-module-carp"
>  RDEPENDS:perl-module-time-local +=3D "perl-module-constant"
>  RDEPENDS:perl-module-time-local +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-time-local +=3D "perl-module-parent"
> -RDEPENDS:perl-module-time-local +=3D "perl-module-strict"
>  RDEPENDS:perl-module-time-localtime +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-time-localtime +=3D "perl-module-parent"
> +RDEPENDS:perl-module-time-localtime +=3D "perl-module-time-tm"
> +RDEPENDS:perl-module-time-piece +=3D "perl-module-carp"
>  RDEPENDS:perl-module-time-piece +=3D "perl-module-constant"
>  RDEPENDS:perl-module-time-piece +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-time-piece +=3D "perl-module-integer"
>  RDEPENDS:perl-module-time-piece +=3D "perl-module-overload"
> -RDEPENDS:perl-module-time-piece +=3D "perl-module-strict"
> +RDEPENDS:perl-module-time-piece +=3D "perl-module-scalar-util"
>  RDEPENDS:perl-module-time-piece +=3D "perl-module-time-local"
>  RDEPENDS:perl-module-time-piece +=3D "perl-module-time-seconds"
>  RDEPENDS:perl-module-time-piece +=3D "perl-module-xsloader"
>  RDEPENDS:perl-module-time-seconds +=3D "perl-module-constant"
>  RDEPENDS:perl-module-time-seconds +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-time-seconds +=3D "perl-module-overload"
> -RDEPENDS:perl-module-time-seconds +=3D "perl-module-strict"
>  RDEPENDS:perl-module-time-tm +=3D "perl-module-class-struct"
> -RDEPENDS:perl-module-unicode-collate-cjk-big5 +=3D "perl-module-strict"
> -RDEPENDS:perl-module-unicode-collate-cjk-big5 +=3D "perl-module-warnings=
"
> -RDEPENDS:perl-module-unicode-collate-cjk-gb2312 +=3D "perl-module-strict=
"
> -RDEPENDS:perl-module-unicode-collate-cjk-gb2312 +=3D "perl-module-warnin=
gs"
> -RDEPENDS:perl-module-unicode-collate-cjk-jisx0208 +=3D "perl-module-stri=
ct"
> -RDEPENDS:perl-module-unicode-collate-cjk-jisx0208 +=3D "perl-module-warn=
ings"
> -RDEPENDS:perl-module-unicode-collate-cjk-korean +=3D "perl-module-strict=
"
> -RDEPENDS:perl-module-unicode-collate-cjk-korean +=3D "perl-module-warnin=
gs"
> -RDEPENDS:perl-module-unicode-collate-cjk-pinyin +=3D "perl-module-strict=
"
> -RDEPENDS:perl-module-unicode-collate-cjk-pinyin +=3D "perl-module-warnin=
gs"
> -RDEPENDS:perl-module-unicode-collate-cjk-stroke +=3D "perl-module-strict=
"
> -RDEPENDS:perl-module-unicode-collate-cjk-stroke +=3D "perl-module-warnin=
gs"
> -RDEPENDS:perl-module-unicode-collate-cjk-zhuyin +=3D "perl-module-strict=
"
> -RDEPENDS:perl-module-unicode-collate-cjk-zhuyin +=3D "perl-module-warnin=
gs"
> -RDEPENDS:perl-module-unicode-collate-locale +=3D "perl-module-base"
> -RDEPENDS:perl-module-unicode-collate-locale +=3D "perl-module-strict"
> -RDEPENDS:perl-module-unicode-collate-locale +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-unicode-collate +=3D "perl-module-carp"
>  RDEPENDS:perl-module-unicode-collate +=3D "perl-module-constant"
> -RDEPENDS:perl-module-unicode-collate +=3D "perl-module-strict"
> -RDEPENDS:perl-module-unicode-collate +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-unicode-collate +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-unicode-collate +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-unicode-collate-locale +=3D "perl-module-base"
> +RDEPENDS:perl-module-unicode-collate-locale +=3D "perl-module-carp"
> +RDEPENDS:perl-module-unicode-collate-locale +=3D "perl-module-unicode-co=
llate"
> +RDEPENDS:perl-module-unicode-collate-locale-ja +=3D "perl-module-unicode=
-collate-cjk-jisx0208"
> +RDEPENDS:perl-module-unicode-collate-locale-ko +=3D "perl-module-unicode=
-collate-cjk-korean"
> +RDEPENDS:perl-module-unicode-collate-locale-zh-big5 +=3D "perl-module-un=
icode-collate-cjk-big5"
> +RDEPENDS:perl-module-unicode-collate-locale-zh-gb +=3D "perl-module-unic=
ode-collate-cjk-gb2312"
> +RDEPENDS:perl-module-unicode-collate-locale-zh-pin +=3D "perl-module-uni=
code-collate-cjk-pinyin"
> +RDEPENDS:perl-module-unicode-collate-locale-zh-strk +=3D "perl-module-un=
icode-collate-cjk-stroke"
> +RDEPENDS:perl-module-unicode-collate-locale-zh-zhu +=3D "perl-module-uni=
code-collate-cjk-zhuyin"
>  RDEPENDS:perl-module-unicode-normalize +=3D "perl-module-bytes"
> +RDEPENDS:perl-module-unicode-normalize +=3D "perl-module-carp"
>  RDEPENDS:perl-module-unicode-normalize +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-unicode-normalize +=3D "perl-module-strict"
> -RDEPENDS:perl-module-unicode-normalize +=3D "perl-module-warnings"
>  RDEPENDS:perl-module-unicode-normalize +=3D "perl-module-xsloader"
> +RDEPENDS:perl-module-unicode-ucd +=3D "perl-module-carp"
>  RDEPENDS:perl-module-unicode-ucd +=3D "perl-module-charnames"
>  RDEPENDS:perl-module-unicode-ucd +=3D "perl-module-exporter"
>  RDEPENDS:perl-module-unicode-ucd +=3D "perl-module-feature"
> +RDEPENDS:perl-module-unicode-ucd +=3D "perl-module-file-spec"
>  RDEPENDS:perl-module-unicode-ucd +=3D "perl-module-if"
>  RDEPENDS:perl-module-unicode-ucd +=3D "perl-module-integer"
>  RDEPENDS:perl-module-unicode-ucd +=3D "perl-module-re"
> -RDEPENDS:perl-module-unicode-ucd +=3D "perl-module-strict"
>  RDEPENDS:perl-module-unicode-ucd +=3D "perl-module-unicode-normalize"
> -RDEPENDS:perl-module-unicode-ucd +=3D "perl-module-warnings"
> +RDEPENDS:perl-module-unicore +=3D "perl-module-integer"
>  RDEPENDS:perl-module-user-grent +=3D "perl-module-class-struct"
>  RDEPENDS:perl-module-user-grent +=3D "perl-module-exporter"
> +RDEPENDS:perl-module-user-pwent +=3D "perl-module-carp"
>  RDEPENDS:perl-module-user-pwent +=3D "perl-module-class-struct"
> -RDEPENDS:perl-module-user-pwent +=3D "perl-module-config"
>  RDEPENDS:perl-module-user-pwent +=3D "perl-module-exporter"
> -RDEPENDS:perl-module-utf8 +=3D "perl-module-strict"
> -RDEPENDS:perl-module-utf8 +=3D "perl-module-warnings"
> -RDEPENDS:perl-module-version +=3D "perl-module-strict"
>  RDEPENDS:perl-module-version +=3D "perl-module-version-regex"
> -RDEPENDS:perl-module-version +=3D "perl-module-warnings-register"
> -RDEPENDS:perl-module-version-regex +=3D "perl-module-strict"
> -RDEPENDS:perl-module-xsloader +=3D "perl-module-dynaloader"
> -RDEPENDS:perl-module-xsloader +=3D "perl-module-strict"
> +RDEPENDS:perl-module-xsloader +=3D "perl-module-carp"
> diff --git a/meta/recipes-devtools/perl/perl_5.44.0.bb b/meta/recipes-dev=
tools/perl/perl_5.44.0.bb
> index 5b6b31bf79..61c50e3342 100644
> --- a/meta/recipes-devtools/perl/perl_5.44.0.bb
> +++ b/meta/recipes-devtools/perl/perl_5.44.0.bb
> @@ -387,49 +387,83 @@ BBCLASSEXTEND =3D "native nativesdk"
>
>  SSTATE_SCAN_FILES +=3D "*.pm *.pod *.h *.pl *.sh"
>
> -do_create_rdepends_inc() {
> -    cd ${WORKDIR}
> -    cat <<'EOPREAMBLE' > ${WORKDIR}/perl-rdepends.inc
> +# Regenerate files/perl-rdepends.txt from the split module packages. Wri=
tten
> +# with the help of an AI tool (Claude Code).
> +python do_create_rdepends_inc() {
> +    import oe.package
>
> +    preamble =3D """
>  # Some additional dependencies that the above doesn't manage to figure o=
ut
> -RDEPENDS:${PN}-module-file-path +=3D "${PN}-module-file-spec"
> -RDEPENDS:${PN}-module-file-spec +=3D "${PN}-module-file-spec-unix"
> -RDEPENDS:${PN}-module-file-spec +=3D "${PN}-module-constant"
> -RDEPENDS:${PN}-module-scalar-util +=3D "${PN}-module-list-util"
> -RDEPENDS:${PN}-module-file-temp +=3D "${PN}-module-scalar-util"
> -RDEPENDS:${PN}-module-file-temp +=3D "${PN}-module-file-spec"
> -RDEPENDS:${PN}-module-io-file +=3D "${PN}-module-symbol"
> -RDEPENDS:${PN}-module-io-file +=3D "${PN}-module-carp"
> -RDEPENDS:${PN}-module-math-bigint +=3D "${PN}-module-math-bigint-calc"
> -RDEPENDS:${PN}-module-test-builder +=3D "${PN}-module-list-util"
> -RDEPENDS:${PN}-module-test-builder +=3D "${PN}-module-scalar-util"
> -RDEPENDS:${PN}-module-test-builder-formatter +=3D "${PN}-module-test2-fo=
rmatter-tap"
> -RDEPENDS:${PN}-module-test2-api +=3D "${PN}-module-test2-event-fail"
> -RDEPENDS:${PN}-module-test2-api +=3D "${PN}-module-test2-event-pass"
> -RDEPENDS:${PN}-module-test2-api +=3D "${PN}-module-test2-event-v2"
> -RDEPENDS:${PN}-module-test2-formatter-tap +=3D "${PN}-module-test2-forma=
tter"
> -RDEPENDS:${PN}-module-thread-queue +=3D "${PN}-module-attributes"
> -RDEPENDS:${PN}-module-overload +=3D "${PN}-module-overloading"
> -
> -# Generated depends list beyond this line
> -EOPREAMBLE
> -    test -e packages-split.new && rm -rf packages-split.new
> -    cp -r packages-split packages-split.new && cd packages-split.new
> -    find . -name \*.pm | xargs sed -i '/^=3Dhead/,/^=3Dcut/d'
> -    egrep -r "^\s*(\<use .*|\<require .*);?" perl-module-* --include=3D"=
*.pm" | \
> -    sed "s/\/.*\.pm: */ +=3D /g;s/[\"\']//g;s/;.*/\"/g;s/+=3D .*\(requir=
e\|use\)\> */+=3D \"perl-module-/g;s/CPANPLUS::.*/cpanplus/g;s/CPAN::.*/cpa=
n/g;s/::/-/g;s/ [^+\"].*//g;s/_/-/g;s/\.pl\"$/\"/;s/\"\?\$/\"/;s/(//;s/)//;=
" | tr [:upper:] [:lower:] | \
> -    awk '{if ($3 !=3D "\x22"$1"\x22"){ print $0}}'| \
> -    grep -v -e "\-vms\-" -e module-5 -e module-v5 -e "^$" -e "\\$" -e yo=
ur -e tk -e autoperl -e html -e http -e parse-cpan -e perl-ostype -e ndbm-f=
ile -e module-mac -e fcgi -e lwp -e dbd -e dbix | \
> -    sort -u | \
> -    sed 's/^/RDEPENDS:/;s/perl-module-/${PN}-module-/g;s/module-\(module=
-\)/\1/g;s/\(module-load\)-conditional/\1/g;s/encode-configlocal/&-pm/;' | =
\
> -    egrep -wv 'module-devel-mat-dumper|module-net-ssleay|module-pluggabl=
e|module-io-compress-xz|module-io-compress-zstd' | \
> -    egrep -wv '=3D>|module-a|module-apache.?|module-apr|module-authen-sa=
sl|module-b-asmdata|module-convert-ebcdic|module-devel-size|module-digest-p=
erl-md5|module-dumpvalue|module-extutils-constant-aaargh56hash|module-extut=
ils-xssymset|module-file-bsdglob|module-for|module-it|module-io-socket-inet=
6|module-io-socket-ssl|module-io-string|module-ipc-system-simple|module-lex=
ical|module-local-lib|metadata|module-modperl-util|module-pluggable-object|=
module-test-builder-io-scalar|module-text-unidecode|module-unicore|module-w=
in32|objects\sload|syscall.ph|systeminfo.ph|%s' | \
> -    egrep -wv '=3D>|module-algorithm-diff|module-carp|module-c<extutils-=
mm-unix>|module-l<extutils-mm-unix>|module-encode-hanextra|module-extutils-=
makemaker-version-regex|module-file-spec|module-io-compress-lzma|module-io-=
uncompress-unxz|module-locale-maketext-lexicon|module-log-agent|module-meta=
-notation|module-net-localcfg|module-net-ping-external|module-b-deparse|mod=
ule-scalar-util|module-some-module|module-symbol|module-uri|module-win32api=
-file' > ${WORKDIR}/perl-rdepends.generated
> -    cat ${WORKDIR}/perl-rdepends.inc ${WORKDIR}/perl-rdepends.generated =
> ${THISDIR}/files/perl-rdepends.txt
> +RDEPENDS:perl-module-file-spec +=3D "perl-module-file-spec-unix"
> +RDEPENDS:perl-module-file-spec +=3D "perl-module-constant"
> +RDEPENDS:perl-module-math-bigint +=3D "perl-module-math-bigint-calc"
> +RDEPENDS:perl-module-test-builder +=3D "perl-module-list-util"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-fail"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-pass"
> +RDEPENDS:perl-module-test2-api +=3D "perl-module-test2-event-v2"
> +RDEPENDS:perl-module-thread-queue +=3D "perl-module-attributes"
> +RDEPENDS:perl-module-overload +=3D "perl-module-overloading"
> +RDEPENDS:perl-module-app-cpan +=3D "perl-module-cwd"
> +RDEPENDS:perl-module-extutils-constant-xs +=3D "perl-module-extutils-con=
stant"
> +RDEPENDS:perl-module-extutils-mm-any +=3D "perl-module-autosplit"
> +RDEPENDS:perl-module-math-bigrat +=3D "perl-module-math-bigint"
> +RDEPENDS:perl-module-sys-syslog +=3D "perl-module-sys-hostname"
> +
> +# Generated depends list beyond this line (bitbake perl -c create_rdepen=
ds_inc)
> +"""
> +
> +    # Indented requires in perl's modules are mostly lazy loads needed a=
t
> +    # runtime, so report them too
> +    env =3D dict(os.environ, PERL_REQ_INDENTED_REQUIRE=3D"1")
> +    pkgdest =3D d.getVar("PKGDEST")
> +    libdir =3D d.expand("${libdir}/perl5/${PV}")
> +
> +    files =3D {}
> +    for pkg in sorted(os.listdir(pkgdest)):
> +        if pkg !=3D "perl" and not pkg.startswith("perl-module-"):
> +            continue
> +        files[pkg] =3D sorted(os.path.join(root, f)
> +                            for root, dirs, fs in os.walk(os.path.join(p=
kgdest, pkg))
> +                            for f in fs if f.endswith((".pm", ".pl"))
> +                            and not os.path.islink(os.path.join(root, f)=
))
> +
> +    # Module providers: first from the file path, which also covers file=
s
> +    # without a matching "package" statement, then from perl.prov
> +    providers =3D {}
> +    for pkg, paths in files.items():
> +        for path in paths:
> +            if path.endswith(".pm"):
> +                parts =3D os.path.relpath(path, os.path.join(pkgdest, pk=
g) + libdir).split("/")
> +                if parts[0].endswith("-linux"):
> +                    parts =3D parts[1:]
> +                providers.setdefault("perl(%s)" % "::".join(parts)[:-3],=
 pkg)
> +    for pkg, paths in files.items():
> +        for dep in oe.package.perl_generator(d, "perl.prov", [p for p in=
 paths if p.endswith(".pm")]):
> +            providers.setdefault(dep, pkg)
> +
> +    rdepends =3D set()
> +    unresolved =3D set()
> +    for pkg, paths in files.items():
> +        if pkg =3D=3D "perl":
> +            continue
> +        for dep in oe.package.perl_requires(d, paths, env):
> +            provider =3D providers.get(dep)
> +            if provider is None:
> +                # Not shipped by perl, e.g. optional CPAN modules
> +                unresolved.add(dep)
> +            elif provider not in (pkg, "perl"):
> +                rdepends.add((pkg, provider))
> +    bb.note("Modules required but not shipped by perl: %s" % " ".join(so=
rted(unresolved)))
> +
> +    with open(os.path.join(d.getVar("THISDIR"), "files", "perl-rdepends.=
txt"), "w") as f:
> +        f.write(preamble)
> +        for pkg, provider in sorted(rdepends):
> +            f.write('RDEPENDS:%s +=3D "%s"\n' % (pkg, provider))
>  }
> +do_create_rdepends_inc[depends] +=3D "perl-generators-native:do_populate=
_sysroot"
>
>  # bitbake perl -c create_rdepends_inc
> -addtask do_create_rdepends_inc
> +addtask do_create_rdepends_inc after do_package
>
>  SYSROOT_PREPROCESS_FUNCS +=3D "perl_sysroot_create_wrapper"
>
> --
> 2.47.3
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#251639): https://lists.openembedded.org/g/openembedde=
d-core/message/251639
> Mute This Topic: https://lists.openembedded.org/mt/122519489/3617156
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [ma=
rtin.jansa@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
