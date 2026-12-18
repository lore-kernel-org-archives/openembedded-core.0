Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13668.1797610837048977575
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 08:20:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=K13/w3ac;
 spf=pass (domain: gmail.com, ip: 209.85.208.177, mailfrom: martin.jansa@gmail.com)
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b471f641e1so21867551fa.1
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 08:20:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797610835; cv=none;
        d=google.com; s=arc-20260327;
        b=XwR7h2vMdFRGbq1XfEI01/hf+KrOkbW5qN8zPBBzVSLj5iKda4cisZ+3nxacT4Bh2/
         zsgRszYvcgcorVxzB9sNKzZIa+0C+otB3kBcQs+3++6DRboHjxvv60qHcCk4DxEia/u4
         otrK31tGSZ/M6i06ad4x3Y7OetkRP5cKIMsBs0JraZyWlcjaByEMZpYj0D3koOoUaOre
         vPFyCxUW+tRXOj2oaA5Ai2GcNaLD6qKvHkJCheVlDhcz98QYU3vN4wqDXMw6g/Nd9zK4
         8hJllARCZYXis6fw3n6hW2F3S8ivwX7U3Rf+GyA2O8+ng/ntKSiSG/TwvX7nP5LZIG/C
         ZLRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ibs0x6tkaQjjZaA0U0v9vYPSRjTag5j9Z2HiZIPTYMI=;
        fh=rAf0IMP6Si+R5ogjNbtBJmH3GuY11iG0rxq8BBv5iY0=;
        b=MDwvfGCrvbaj75sz3mw4NfoVW1dSxwB6QVy54cfd479hwerw9qifOFDgd82yidQdQb
         sDa9NK21EgyUt6WaghiwhDumPsTLzvNAix54DYmCVzTIARkBpM8SYb79Ac3rvscNhHI6
         ZcTeV5ZnYL1BkjfT+4F1CEXsK7ZqhedDMVgYDWATjqiT3PxIiy0OW5emf1mLIUDu+4BQ
         G3/eRjJ6WPm3oSEV9WQXGcy4ipAG1JymwBjvcB3zeteSWBwMBYjByKTjRYuykvsmeiFz
         Z8QFEQxe2M4zp2ca3ofCZf+4y+1ptZxNfV1gu/Bo0dNoZV4vWZRm4DYE6jF9QH35VKAT
         ixVg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797610835; x=1798215635; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ibs0x6tkaQjjZaA0U0v9vYPSRjTag5j9Z2HiZIPTYMI=;
        b=K13/w3acRl7eZWIf1xBNsKPrGxZw5c98K5SPQepAF6YeTlmtganTm7tPdkFOCxgLqE
         4lluVPZ5YNJjkRQSfLgi9k6Eat9A4ZhLfAxMJu626vhr9FV93Nr/9z8DxXpzQ52fOCxG
         dLkcBDKS87rEGEdhEIHVJSg0dkIIwG/il+0pD/y8AP29EZxA4Wd+b37pkgEIraULckM+
         JW3p4ZLDEQBa1u/sjVz9wKz3PPi31jC6D54HAXLTJtORJV55KsNLGVvQejpdNCmRtWDP
         PvKaA0tKORI0/DCYcOhYuSfCtVLZguEUqYQ6AQ1ba4Uo4jv5SHnorfB/h9fasv2ciKko
         F/qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610835; x=1798215635;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ibs0x6tkaQjjZaA0U0v9vYPSRjTag5j9Z2HiZIPTYMI=;
        b=vpNiDY7ngZ/Q6F+hiDmNw+HGG4GxH2F99Qwgra/n92dTUqnteu14wtO3cPrxGAqABR
         z2gI8F3DVHcz7GFXbEFywYGU0JVeACy+G9zM4ylDeBJTMhYacbe71mA8O4gRQXLfZOk2
         AbCkkg9GDHSUxLbrmnYglwmWQednGI1JP41lT3evcYIKYX09+dz+YfNByEBkz3N2dFqr
         p/arvadE/kbmkA+MTHJp98DPV6Wq5wHRNWgT25kXolaZ4PS/f6htSxar6rCC04jNCU8K
         3S75vMCYvNg9N51XRcGyKrkWBrYnqwNRGV7SWqBQajTkcZdvCpudrIWCou4L9Pob0fMC
         WpZA==
X-Gm-Message-State: AB4q+uHhdwgPnb348nmsUlfYCOXhNeAag0jAXDosYnSdPkRgORVwrYdF
	u8+nAbznuZTUhhgzjnPSrOs6sbZ5JsBe+IQlathOH2lnGiuLxrpZoBt7HbDvBFgoFhL/F1mBjP3
	fTdUtEhQxIY+NXzNoret/TnzWHe2z+iY=
X-Gm-Gg: AZFdTZf3JHk8dQF2rqe/jyoLJVKsZRstBNrpLvSOb1ftOiCS51Rk4bnVXeHYaKnRC3D
	pTwUtb//2xO418mlbh/gfCgPFwlYpVNhy7jl48UKINs3LeyedoRT/eil0oRIVaBoxSxC6LsyDSE
	Hen8hVuwVFaSBYPo5T08UBc5i8GITWbNcy3eilYSUjeFzplMHQRp1POo+Z7Yh1ZfuaheNIBOtoQ
	OHWMP7xm71nELzHkPs+/30eWjQLbuEtxlJNNczP2HqmXlIf5yyQ5o/CpBUrerYcbMBQoZSUMLCf
	1I3tUxk0sn33RkVMBhpGFbb4VArivVesEf0DPgVfiuUQ3LwWQEv5ySG7Bi0pV0Ce6ki53iJAIF0
	xvNIzW7F+kqWCLXmqoGcXiTN8U4EPd2fPzO3NInxDx5MGJt/4YlbwfDdcM8KV5U9h7SMostfHZ1
	AHVEp5i6SZod59BqFHC/4kFFa/fvlBW+f18EDG1tQ=
X-Received: by 2002:a05:651c:1586:b0:3bc:dcd8:2aad with SMTP id
 38308e7fff4ca-3bcdcd83985mr7436191fa.8.1797610834557; Fri, 18 Dec 2026
 08:20:34 -0800 (PST)
MIME-Version: 1.0
References: <20261218161922.3168764-1-richard.purdie@linuxfoundation.org>
In-Reply-To: <20261218161922.3168764-1-richard.purdie@linuxfoundation.org>
From: Martin Jansa <martin.jansa@gmail.com>
Date: Fri, 18 Dec 2026 17:20:19 +0100
X-Gm-Features: Aa3M54oLIv7fvIy5UdJ2pV-972qPuZ1JCDR81uhCLPSYrXIvk3_J9_JpeoiDEJM
Message-ID: <CA+chaQeaLgwQa9H20eb5m1_hEJHQd5XNEv+7SQYyroB63Ke6Ug@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] classes/lib: Use named fields to access
 BB_TASKDEPDATA instead of indexes
To: richard.purdie@linuxfoundation.org
Cc: openembedded-core@lists.openembedded.org, Your Name <you@example.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 16:20:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253322

Something went wrong with the authorship:
From: Your Name <you@example.com>

On Fri, Dec 18, 2026 at 5:19=E2=80=AFPM Richard Purdie via openembedded-cor=
e
<richard.purdie=3Dlinuxfoundation.org@lists.openembedded.org> wrote:
>
> From: Your Name <you@example.com>
>
> We updted BB_TASKDEPDATA to have named fields a while ago. Switch to usin=
g
> them for all accesses as BitBike will drop support for the indexes soon.
>
> This makes the code much more readable.
>
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> ---
>  meta/classes-global/insane.bbclass           |  2 +-
>  meta/classes-global/package.bbclass          |  6 +-
>  meta/classes-global/package_pkgdata.bbclass  | 36 ++++++------
>  meta/classes-global/staging.bbclass          | 58 ++++++++++----------
>  meta/classes-recipe/cross.bbclass            |  4 +-
>  meta/classes-recipe/license_image.bbclass    |  4 +-
>  meta/classes-recipe/native.bbclass           |  4 +-
>  meta/classes-recipe/populate_sdk_ext.bbclass |  6 +-
>  meta/lib/oe/copy_buildsystem.py              |  2 +-
>  meta/lib/oe/package_manager/__init__.py      | 12 ++--
>  10 files changed, 67 insertions(+), 67 deletions(-)
>
> diff --git a/meta/classes-global/insane.bbclass b/meta/classes-global/ins=
ane.bbclass
> index e4227280346..dfde40bab9b 100644
> --- a/meta/classes-global/insane.bbclass
> +++ b/meta/classes-global/insane.bbclass
> @@ -1286,7 +1286,7 @@ python do_package_qa () {
>      taskdepdata =3D d.getVar("BB_TASKDEPDATA", False)
>      taskdeps =3D set()
>      for dep in taskdepdata:
> -        taskdeps.add(taskdepdata[dep][0])
> +        taskdeps.add(taskdepdata[dep].pn)
>
>      for package in packages:
>          skip =3D set((d.getVar('INSANE_SKIP') or "").split() +
> diff --git a/meta/classes-global/package.bbclass b/meta/classes-global/pa=
ckage.bbclass
> index 4f5b28c2f34..2b92d86c6a0 100644
> --- a/meta/classes-global/package.bbclass
> +++ b/meta/classes-global/package.bbclass
> @@ -255,8 +255,8 @@ python package_get_auto_pr() {
>          if d.getVar("BB_RUNTASK") !=3D "do_package":
>              taskdepdata =3D d.getVar("BB_TASKDEPDATA", False)
>              for dep in taskdepdata:
> -                if taskdepdata[dep][1] =3D=3D "do_package" and taskdepda=
ta[dep][0] =3D=3D pn:
> -                    return taskdepdata[dep][6]
> +                if taskdepdata[dep].taskname =3D=3D "do_package" and tas=
kdepdata[dep].pn =3D=3D pn:
> +                    return taskdepdata[dep].unihash
>          return None
>
>      # Support per recipe PRSERV_HOST
> @@ -283,7 +283,7 @@ python package_get_auto_pr() {
>          bb.warn('Task %s requested do_package unihash, but it was not av=
ailable.' % d.getVar('BB_RUNTASK'))
>          #taskdepdata =3D d.getVar("BB_TASKDEPDATA", False)
>          #for dep in taskdepdata:
> -        #    bb.warn('%s:%s =3D %s' % (taskdepdata[dep][0], taskdepdata[=
dep][1], taskdepdata[dep][6]))
> +        #    bb.warn('%s:%s =3D %s' % (taskdepdata[dep].pn, taskdepdata[=
dep].taskname, taskdepdata[dep].unihash))
>          return
>
>      if d.getVar('PRSERV_LOCKDOWN'):
> diff --git a/meta/classes-global/package_pkgdata.bbclass b/meta/classes-g=
lobal/package_pkgdata.bbclass
> index d2eb8249370..daccfe50ef0 100644
> --- a/meta/classes-global/package_pkgdata.bbclass
> +++ b/meta/classes-global/package_pkgdata.bbclass
> @@ -56,7 +56,7 @@ python package_prepare_pkgdata() {
>      configuredeps =3D []
>      for dep in taskdepdata:
>          data =3D taskdepdata[dep]
> -        if data[1] =3D=3D mytaskname and data[0] =3D=3D pn:
> +        if data.taskname =3D=3D mytaskname and data.pn =3D=3D pn:
>              start =3D dep
>              break
>      if start is None:
> @@ -80,32 +80,32 @@ python package_prepare_pkgdata() {
>      # If start is an sstate task (like do_package) we need to add in its=
 direct dependencies
>      # else the code below won't recurse into them.
>      for dep in set(start):
> -        for dep2 in setscenedeps[dep][3]:
> +        for dep2 in setscenedeps[dep].deps:
>              start.add(dep2)
>          start.remove(dep)
>
>      # Create collapsed do_populate_sysroot -> do_populate_sysroot tree
>      for dep in taskdepdata:
>          data =3D setscenedeps[dep]
> -        if data[1] not in sstatetasks:
> +        if data.taskname not in sstatetasks:
>              for dep2 in setscenedeps:
>                  data2 =3D setscenedeps[dep2]
> -                if dep in data2[3]:
> -                    data2[3].update(setscenedeps[dep][3])
> -                    data2[3].remove(dep)
> +                if dep in data2.deps:
> +                    data2.deps.update(setscenedeps[dep].deps)
> +                    data2.deps.remove(dep)
>              if dep in start:
> -                start.update(setscenedeps[dep][3])
> +                start.update(setscenedeps[dep].deps)
>                  start.remove(dep)
>              del setscenedeps[dep]
>
>      # Remove circular references
>      for dep in setscenedeps:
> -        if dep in setscenedeps[dep][3]:
> -            setscenedeps[dep][3].remove(dep)
> +        if dep in setscenedeps[dep].deps:
> +            setscenedeps[dep].deps.remove(dep)
>
>      # Direct dependencies should be present and can be depended upon
>      for dep in set(start):
> -        if setscenedeps[dep][1] =3D=3D "do_packagedata":
> +        if setscenedeps[dep].taskname =3D=3D "do_packagedata":
>              if dep not in configuredeps:
>                  configuredeps.append(dep)
>
> @@ -118,23 +118,23 @@ python package_prepare_pkgdata() {
>          new =3D []
>          for dep in next:
>              data =3D setscenedeps[dep]
> -            for datadep in data[3]:
> +            for datadep in data.deps:
>                  if datadep in done:
>                      continue
>                  taskdeps =3D {}
> -                taskdeps[dep] =3D setscenedeps[dep][:2]
> -                taskdeps[datadep] =3D setscenedeps[datadep][:2]
> +                taskdeps[dep] =3D (setscenedeps[dep].pn, setscenedeps[de=
p].taskname)
> +                taskdeps[datadep] =3D (setscenedeps[datadep].pn, setscen=
edeps[datadep].taskname)
>                  retval =3D setscene_depvalid(datadep, taskdeps, [], d, m=
sgbuf)
>                  done.append(datadep)
>                  new.append(datadep)
>                  if retval:
>                      msgbuf.append("Skipping setscene dependency %s" % da=
tadep)
>                      continue
> -                if datadep not in configuredeps and setscenedeps[datadep=
][1] =3D=3D "do_packagedata":
> +                if datadep not in configuredeps and setscenedeps[datadep=
].taskname =3D=3D "do_packagedata":
>                      configuredeps.append(datadep)
> -                    msgbuf.append("Adding dependency on %s" % setscenede=
ps[datadep][0])
> +                    msgbuf.append("Adding dependency on %s" % setscenede=
ps[datadep].pn)
>                  else:
> -                    msgbuf.append("Following dependency on %s" % setscen=
edeps[datadep][0])
> +                    msgbuf.append("Following dependency on %s" % setscen=
edeps[datadep].pn)
>          next =3D new
>
>      # This logging is too verbose for day to day use sadly
> @@ -148,10 +148,10 @@ python package_prepare_pkgdata() {
>      msg_adding =3D []
>
>      for dep in configuredeps:
> -        c =3D setscenedeps[dep][0]
> +        c =3D setscenedeps[dep].pn
>          msg_adding.append(c)
>
> -        manifest, d2 =3D oe.sstatesig.find_sstate_manifest(c, setscenede=
ps[dep][2], "packagedata", d, multilibs)
> +        manifest, d2 =3D oe.sstatesig.find_sstate_manifest(c, setscenede=
ps[dep].fn, "packagedata", d, multilibs)
>          destsysroot =3D pkgdatadir
>
>          if manifest:
> diff --git a/meta/classes-global/staging.bbclass b/meta/classes-global/st=
aging.bbclass
> index 7b7abce8448..00998ac14c3 100644
> --- a/meta/classes-global/staging.bbclass
> +++ b/meta/classes-global/staging.bbclass
> @@ -296,10 +296,10 @@ python extend_recipe_sysroot() {
>      owntaskdeps =3D []
>      for dep in taskdepdata:
>          data =3D taskdepdata[dep]
> -        if data[1] =3D=3D mytaskname and data[0] =3D=3D pn:
> +        if data.taskname =3D=3D mytaskname and data.pn =3D=3D pn:
>              start =3D dep
> -        elif data[0] =3D=3D pn:
> -            owntaskdeps.append(data[1])
> +        elif data.pn =3D=3D pn:
> +            owntaskdeps.append(data.taskname)
>      if start is None:
>          bb.fatal("Couldn't find ourself in BB_TASKDEPDATA?")
>
> @@ -322,8 +322,8 @@ python extend_recipe_sysroot() {
>      def print_dep_tree(deptree):
>          data =3D ""
>          for dep in deptree:
> -            deps =3D "    " + "\n    ".join(deptree[dep][3]) + "\n"
> -            data =3D data + "%s:\n  %s\n  %s\n%s  %s\n  %s\n" % (deptree=
[dep][0], deptree[dep][1], deptree[dep][2], deps, deptree[dep][4], deptree[=
dep][5])
> +            deps =3D "    " + "\n    ".join(deptree[dep].deps) + "\n"
> +            data =3D data + "%s:\n  %s\n  %s\n%s  %s\n  %s\n" % (deptree=
[dep].pn, deptree[dep].taskname, deptree[dep].fn, deps, deptree[dep].provid=
es, deptree[dep].taskhash)
>          return data
>
>      #bb.note("Full dep tree is:\n%s" % print_dep_tree(taskdepdata))
> @@ -333,7 +333,7 @@ python extend_recipe_sysroot() {
>      # If start is an sstate task (like do_package) we need to add in its=
 direct dependencies
>      # else the code below won't recurse into them.
>      for dep in set(start):
> -        for dep2 in setscenedeps[dep][3]:
> +        for dep2 in setscenedeps[dep].deps:
>              start.add(dep2)
>          start.remove(dep)
>
> @@ -342,28 +342,28 @@ python extend_recipe_sysroot() {
>      # Create collapsed do_populate_sysroot -> do_populate_sysroot tree
>      for dep in taskdepdata:
>          data =3D setscenedeps[dep]
> -        if data[1] not in sstatetasks:
> +        if data.taskname not in sstatetasks:
>              for dep2 in setscenedeps:
>                  data2 =3D setscenedeps[dep2]
> -                if dep in data2[3]:
> -                    data2[3].update(setscenedeps[dep][3])
> -                    data2[3].remove(dep)
> +                if dep in data2.deps:
> +                    data2.deps.update(setscenedeps[dep].deps)
> +                    data2.deps.remove(dep)
>              if dep in start:
> -                start.update(setscenedeps[dep][3])
> +                start.update(setscenedeps[dep].deps)
>                  start.remove(dep)
>              del setscenedeps[dep]
>
>      # Remove circular references
>      for dep in setscenedeps:
> -        if dep in setscenedeps[dep][3]:
> -            setscenedeps[dep][3].remove(dep)
> +        if dep in setscenedeps[dep].deps:
> +            setscenedeps[dep].deps.remove(dep)
>
>      #bb.note("Computed dep tree is:\n%s" % print_dep_tree(setscenedeps))
>      #bb.note(" start is %s" % str(start))
>
>      # Direct dependencies should be present and can be depended upon
>      for dep in sorted(set(start)):
> -        if setscenedeps[dep][1] =3D=3D "do_populate_sysroot":
> +        if setscenedeps[dep].taskname =3D=3D "do_populate_sysroot":
>              if dep not in configuredeps:
>                  configuredeps.append(dep)
>      bb.note("Direct dependencies are %s" % str(configuredeps))
> @@ -378,23 +378,23 @@ python extend_recipe_sysroot() {
>          new =3D []
>          for dep in next:
>              data =3D setscenedeps[dep]
> -            for datadep in data[3]:
> +            for datadep in data.deps:
>                  if datadep in done:
>                      continue
>                  taskdeps =3D {}
> -                taskdeps[dep] =3D setscenedeps[dep][:2]
> -                taskdeps[datadep] =3D setscenedeps[datadep][:2]
> +                taskdeps[dep] =3D (setscenedeps[dep].pn, setscenedeps[de=
p].taskname)
> +                taskdeps[datadep] =3D (setscenedeps[datadep].pn, setscen=
edeps[datadep].taskname)
>                  retval =3D setscene_depvalid(datadep, taskdeps, [], d, m=
sgbuf)
>                  if retval:
>                      msgbuf.append("Skipping setscene dependency %s for i=
nstallation into the sysroot" % datadep)
>                      continue
>                  done.append(datadep)
>                  new.append(datadep)
> -                if datadep not in configuredeps and setscenedeps[datadep=
][1] =3D=3D "do_populate_sysroot":
> +                if datadep not in configuredeps and setscenedeps[datadep=
].taskname =3D=3D "do_populate_sysroot":
>                      configuredeps.append(datadep)
> -                    msgbuf.append("Adding dependency on %s" % setscenede=
ps[datadep][0])
> +                    msgbuf.append("Adding dependency on %s" % setscenede=
ps[datadep].pn)
>                  else:
> -                    msgbuf.append("Following dependency on %s" % setscen=
edeps[datadep][0])
> +                    msgbuf.append("Following dependency on %s" % setscen=
edeps[datadep].pn)
>          next =3D new
>
>      # This logging is too verbose for day to day use sadly
> @@ -451,7 +451,7 @@ python extend_recipe_sysroot() {
>
>      installed =3D []
>      for dep in configuredeps:
> -        c =3D setscenedeps[dep][0]
> +        c =3D setscenedeps[dep].pn
>          if mytaskname in ["do_sdk_depends", "do_populate_sdk_ext"] and c=
.endswith(("-initial", "-initial-native")):
>              bb.note("Skipping initial setscene dependency %s for install=
ation into the sysroot" % c)
>              continue
> @@ -499,10 +499,10 @@ python extend_recipe_sysroot() {
>
>      # Handle all removals first since files may move between recipes
>      for dep in configuredeps:
> -        c =3D setscenedeps[dep][0]
> +        c =3D setscenedeps[dep].pn
>          if c not in installed:
>              continue
> -        taskhash =3D setscenedeps[dep][5]
> +        taskhash =3D setscenedeps[dep].taskhash
>          taskmanifest =3D depdir + "/" + c + "." + taskhash
>
>          if os.path.exists(depdir + "/" + c):
> @@ -521,10 +521,10 @@ python extend_recipe_sysroot() {
>      binfiles =3D {}
>      # Now handle installs
>      for dep in sorted(configuredeps):
> -        c =3D setscenedeps[dep][0]
> +        c =3D setscenedeps[dep].pn
>          if c not in installed:
>              continue
> -        taskhash =3D setscenedeps[dep][5]
> +        taskhash =3D setscenedeps[dep].taskhash
>          taskmanifest =3D depdir + "/" + c + "." + taskhash
>
>          if os.path.exists(depdir + "/" + c):
> @@ -537,7 +537,7 @@ python extend_recipe_sysroot() {
>
>          os.symlink(c + "." + taskhash, depdir + "/" + c)
>
> -        manifest, d2 =3D oe.sstatesig.find_sstate_manifest(c, setscenede=
ps[dep][2], "populate_sysroot", d, multilibs)
> +        manifest, d2 =3D oe.sstatesig.find_sstate_manifest(c, setscenede=
ps[dep].fn, "populate_sysroot", d, multilibs)
>          if d2 is not d:
>              # If we don't do this, the recipe sysroot will be placed in =
the wrong WORKDIR for multilibs
>              # We need a consistent WORKDIR for the image
> @@ -632,7 +632,7 @@ python extend_recipe_sysroot() {
>          bb.note("Running postinst {}, output:\n{}".format(p, subprocess.=
check_output([p], stderr=3Dsubprocess.STDOUT)))
>
>      for dep in manifests:
> -        c =3D setscenedeps[dep][0]
> +        c =3D setscenedeps[dep].pn
>          os.symlink(manifests[dep], depdir + "/" + c + ".complete")
>
>      with open(taskindex, "w") as f:
> @@ -694,8 +694,8 @@ python target_add_sysroot_deps () {
>      taskdepdata =3D d.getVar("BB_TASKDEPDATA", False)
>      deps =3D {}
>      for dep in taskdepdata.values():
> -        if dep[1] =3D=3D "do_populate_sysroot" and not dep[0].endswith((=
"-native", "-initial")) and "-cross-" not in dep[0] and dep[0] !=3D pn:
> -            deps[dep[0]] =3D dep[6]
> +        if dep.taskname =3D=3D "do_populate_sysroot" and not dep.pn.ends=
with(("-native", "-initial")) and "-cross-" not in dep.pn and dep.pn !=3D p=
n:
> +            deps[dep.pn] =3D dep.unihash
>
>      d.setVar("HASHEQUIV_EXTRA_SIGDATA", "\n".join("%s: %s" % (k, deps[k]=
) for k in sorted(deps.keys())))
>  }
> diff --git a/meta/classes-recipe/cross.bbclass b/meta/classes-recipe/cros=
s.bbclass
> index 1cd6053fafd..7eff0c75e13 100644
> --- a/meta/classes-recipe/cross.bbclass
> +++ b/meta/classes-recipe/cross.bbclass
> @@ -131,8 +131,8 @@ python cross_add_do_populate_sysroot_deps () {
>      taskdepdata =3D d.getVar("BB_TASKDEPDATA", False)
>      pn =3D d.getVar("PN")
>      deps =3D {
> -        dep[0]:dep[6] for dep in taskdepdata.values() if
> -            dep[1] =3D=3D current_task and dep[0] !=3D pn
> +        dep.pn:dep.unihash for dep in taskdepdata.values() if
> +            dep.taskname =3D=3D current_task and dep.pn !=3D pn
>      }
>
>      d.setVar("HASHEQUIV_EXTRA_SIGDATA", "\n".join("%s: %s" % (k, deps[k]=
) for k in sorted(deps.keys())))
> diff --git a/meta/classes-recipe/license_image.bbclass b/meta/classes-rec=
ipe/license_image.bbclass
> index f34c397a860..d96ae589a68 100644
> --- a/meta/classes-recipe/license_image.bbclass
> +++ b/meta/classes-recipe/license_image.bbclass
> @@ -320,9 +320,9 @@ def get_deployed_dependencies(d):
>      # Get all the dependencies for the current task (rootfs).
>      taskdata =3D d.getVar("BB_TASKDEPDATA", False)
>      pn =3D d.getVar("PN")
> -    depends =3D list(set([dep[0] for dep
> +    depends =3D list(set([dep.pn for dep
>                      in list(taskdata.values())
> -                    if not dep[0].endswith("-native") and not dep[0] =3D=
=3D pn]))
> +                    if not dep.pn.endswith("-native") and not dep.pn =3D=
=3D pn]))
>
>      # To verify what was deployed it checks the rootfs dependencies agai=
nst
>      # the SSTATE_MANIFESTS for "deploy" task.
> diff --git a/meta/classes-recipe/native.bbclass b/meta/classes-recipe/nat=
ive.bbclass
> index 4e7f9fc74ec..f8399582d78 100644
> --- a/meta/classes-recipe/native.bbclass
> +++ b/meta/classes-recipe/native.bbclass
> @@ -204,8 +204,8 @@ python native_add_do_populate_sysroot_deps () {
>      taskdepdata =3D d.getVar("BB_TASKDEPDATA", False)
>      pn =3D d.getVar("PN")
>      deps =3D {
> -        dep[0]:dep[6] for dep in taskdepdata.values() if
> -            dep[1] =3D=3D current_task and dep[0] !=3D pn
> +        dep.pn:dep.unihash for dep in taskdepdata.values() if
> +            dep.taskname =3D=3D current_task and dep.pn !=3D pn
>      }
>
>      d.setVar("HASHEQUIV_EXTRA_SIGDATA", "\n".join("%s: %s" % (k, deps[k]=
) for k in sorted(deps.keys())))
> diff --git a/meta/classes-recipe/populate_sdk_ext.bbclass b/meta/classes-=
recipe/populate_sdk_ext.bbclass
> index 37facde7706..1b7864096f8 100644
> --- a/meta/classes-recipe/populate_sdk_ext.bbclass
> +++ b/meta/classes-recipe/populate_sdk_ext.bbclass
> @@ -55,9 +55,9 @@ def get_sdk_install_targets(d, images_only=3DFalse):
>          tasklist =3D bb.build.tasksbetween('do_image_complete', 'do_buil=
d', d)
>          tasklist.remove('do_build')
>          for v in depd.values():
> -            if v[1] in tasklist:
> -                if v[0] not in sdk_install_targets:
> -                    sdk_install_targets +=3D ' {}'.format(v[0])
> +            if v.taskname in tasklist:
> +                if v.pn not in sdk_install_targets:
> +                    sdk_install_targets +=3D ' {}'.format(v.pn)
>
>      if not images_only:
>          if bb.utils.to_boolean(d.getVar('SDK_INCLUDE_PKGDATA'), False):
> diff --git a/meta/lib/oe/copy_buildsystem.py b/meta/lib/oe/copy_buildsyst=
em.py
> index 5a0f5f058ba..d320d59439f 100644
> --- a/meta/lib/oe/copy_buildsystem.py
> +++ b/meta/lib/oe/copy_buildsystem.py
> @@ -176,7 +176,7 @@ class BuildSystem(object):
>  def generate_locked_sigs(sigfile, d):
>      bb.utils.mkdirhier(os.path.dirname(sigfile))
>      depd =3D d.getVar('BB_TASKDEPDATA', False)
> -    tasks =3D ['%s:%s' % (v[2], v[1]) for v in depd.values()]
> +    tasks =3D ['%s:%s' % (v.fn, v.taskname) for v in depd.values()]
>      bb.parse.siggen.dump_lockedsigs(sigfile, tasks)
>
>  def prune_lockedsigs(excluded_tasks, excluded_targets, lockedsigs, onlyn=
ative, pruned_output):
> diff --git a/meta/lib/oe/package_manager/__init__.py b/meta/lib/oe/packag=
e_manager/__init__.py
> index 605ca6fead7..02fda6aeb52 100644
> --- a/meta/lib/oe/package_manager/__init__.py
> +++ b/meta/lib/oe/package_manager/__init__.py
> @@ -505,7 +505,7 @@ def create_packages_dir(d, subrepo_dir, deploydir, ta=
skname, filterbydependencie
>      start =3D None
>      for dep in taskdepdata:
>          data =3D taskdepdata[dep]
> -        if data[1] =3D=3D mytaskname and data[0] =3D=3D pn:
> +        if data.taskname =3D=3D mytaskname and data.pn =3D=3D pn:
>              start =3D dep
>              break
>      if start is None:
> @@ -521,8 +521,8 @@ def create_packages_dir(d, subrepo_dir, deploydir, ta=
skname, filterbydependencie
>      while start:
>          next =3D []
>          for dep2 in start:
> -            for dep in taskdepdata[dep2][3]:
> -                if include_self or taskdepdata[dep][0] !=3D pn:
> +            for dep in taskdepdata[dep2].deps:
> +                if include_self or taskdepdata[dep].pn !=3D pn:
>                      if "do_" + taskname in dep:
>                          pkgdeps.add(dep)
>                  elif dep not in seen:
> @@ -531,10 +531,10 @@ def create_packages_dir(d, subrepo_dir, deploydir, =
taskname, filterbydependencie
>          start =3D next
>
>      for dep in pkgdeps:
> -        c =3D taskdepdata[dep][0]
> -        manifest, d2 =3D oe.sstatesig.find_sstate_manifest(c, taskdepdat=
a[dep][2], taskname, d, multilibs)
> +        c =3D taskdepdata[dep].pn
> +        manifest, d2 =3D oe.sstatesig.find_sstate_manifest(c, taskdepdat=
a[dep].fn, taskname, d, multilibs)
>          if not manifest:
> -            bb.fatal("No manifest generated from: %s in %s" % (c, taskde=
pdata[dep][2]))
> +            bb.fatal("No manifest generated from: %s in %s" % (c, taskde=
pdata[dep].fn))
>          if not os.path.exists(manifest):
>              continue
>          with open(manifest, "r") as f:
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253321): https://lists.openembedded.org/g/openembedde=
d-core/message/253321
> Mute This Topic: https://lists.openembedded.org/mt/122826559/3617156
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [ma=
rtin.jansa@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
