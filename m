Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98626.1797337167149296341
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:19:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=MemWbcDv;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 019D5C08CAC
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:19:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4AE9C60080;
	Tue, 15 Dec 2026 12:19:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A16B1103C1B9F;
	Tue, 15 Dec 2026 13:19:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797337159; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Ef6WbFRPjcy3o+GRt8G5QDDDpASZyQy0pCBcQOS32bg=;
	b=MemWbcDvVp4XRouLTDRn6YQ0RVinIzeSC1fR+KefAsQmiXWGVEnXnWtSHsDs7h4lx0/Qeq
	wFf+mwZIByx0DjYieo42y0o5rOtBjJlmBSLW10GOLvMHdHKBkgxVae9EA0GrC782Sc732R
	pbANyh71U74O6jtenDuXiBcKf69fXndbw4EaHL6hx8HQbY1JvrcgPH81DhNiI9VQ7Vfg26
	qArVPJ3oaq3pXDrgtlVdvfZhSjAt3jgxL73IjPXoS0yUDmTa6lMZwsHykMCks8sJJ30/6U
	swKN3aOzHWxsr/p2cF7j3QVx3kCptSiKlqyX5ERLJibR/SsQyLqNNsmO4WlnUw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 13:19:17 +0100
Message-Id: <DNLAUJI4IQGB.186UAC768HPMO@bootlin.com>
Cc: "Michal Sieron" <michal.sieron@nokia.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <michalwsieron@gmail.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH 2/2] oe/utils: Clear TARGET_VENDOR in
 make_arch_independent
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261214-allarch-case-v1-0-c06accef7177@nokia.com>
 <20261214-allarch-case-v1-2-c06accef7177@nokia.com>
In-Reply-To: <20261214-allarch-case-v1-2-c06accef7177@nokia.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:19:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252879

On Mon Dec 14, 2026 at 12:42 PM CET, Michal Sieron via openembedded-core wr=
ote:
> With this stamp dirs for allarch recipes are vendor independent,
> the same way ${TMPDIR}/sysroots-components/all is.
>
> Fixes [YOCTO #16556]
>
> Signed-off-by: Michal Sieron <michal.sieron@nokia.com>
> ---

Hi Michal,

Thanks for your patches. Yet, I believe the fix is introducing another
issue:

ERROR: lib32-libcxx-23.1.7-r0 do_compile: Execution of '/srv/pokybuild/yoct=
o-worker/qemux86-world/build/build/tmp/work/x86-pokymllib32-linux/lib32-lib=
cxx/23.1.7/temp/run.do_compile.1505390' failed with exit code 1
...
| [1777/1845] : && /srv/pokybuild/yocto-worker/qemux86-world/build/build/tm=
p/work/x86-pokymllib32-linux/lib32-libcxx/23.1.7/recipe-sysroot-native/usr/=
bin/i686-pokymllib32-linux/i686-pokymllib32-linux-clang++ --sysroot=3D/srv/=
pokybuild/yocto-worker/qemux86-world/build/build/tmp/work/x86-pokymllib32-l=
inux/lib32-libcxx/23.1.7/lib32-recipe-sysroot -fPIC -m32  -D_TIME_BITS=3D64=
 -D_FILE_OFFSET_BITS=3D64 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=
=3D2 -Wformat -Wformat-security -Werror=3Dformat-security  --sysroot=3D/srv=
/pokybuild/yocto-worker/qemux86-world/build/build/tmp/work/x86-pokymllib32-=
linux/lib32-libcxx/23.1.7/lib32-recipe-sysroot  -O2 -g   -ffile-prefix-map=
=3D/srv/pokybuild/yocto-worker/qemux86-world/build/build/tmp/work-shared/ll=
vm-project-source-23.1.7-r0/sources/llvm-project-23.1.7.src=3D/usr/src/debu=
g/lib32-libcxx/23.1.7  -ffile-prefix-map=3D/srv/pokybuild/yocto-worker/qemu=
x86-world/build/build/tmp/work/x86-pokymllib32-linux/lib32-libcxx/23.1.7/bu=
ild=3D/usr/src/debug/lib32-libcxx/23.1.7  -ffile-prefix-map=3D/srv/pokybuil=
d/yocto-worker/qemux86-world/build/build/tmp/work/x86-pokymllib32-linux/lib=
32-libcxx/23.1.7/lib32-recipe-sysroot=3D  -ffile-prefix-map=3D/srv/pokybuil=
d/yocto-worker/qemux86-world/build/build/tmp/work/x86-pokymllib32-linux/lib=
32-libcxx/23.1.7/recipe-sysroot-native=3D  -pipe -fvisibility-inlines-hidde=
n -Werror=3Ddate-time -Werror=3Dunguarded-availability-new -Wall -Wextra -W=
no-unused-parameter -Wwrite-strings -Wcast-qual -Wmissing-field-initializer=
s -Wimplicit-fallthrough -Wcovered-switch-default -Wno-noexcept-type -Wnon-=
virtual-dtor -Wdelete-non-virtual-dtor -Wno-comment -Wstring-conversion -Wn=
o-pass-failed -fdiagnostics-color -ffunction-sections -fdata-sections -Xcla=
ng -fno-pch-timestamp  -O2 -g -DNDEBUG  -shared -Wl,-O1 -Wl,--hash-style=3D=
gnu -Wl,--as-needed -Wl,-z,relro,-z,now -Wl,-z,defs -Wl,-z,nodelete -Wl,-so=
name,libc++abi.so.1 -o lib/libc++abi.so.1.0 libcxxabi/src/CMakeFiles/cxxabi=
_shared_objects.dir/cxa_aux_runtime.cpp.o libcxxabi/src/CMakeFiles/cxxabi_s=
hared_objects.dir/cxa_default_handlers.cpp.o libcxxabi/src/CMakeFiles/cxxab=
i_shared_objects.dir/cxa_demangle.cpp.o libcxxabi/src/CMakeFiles/cxxabi_sha=
red_objects.dir/cxa_exception_storage.cpp.o libcxxabi/src/CMakeFiles/cxxabi=
_shared_objects.dir/cxa_guard.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_=
objects.dir/cxa_handlers.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_objec=
ts.dir/cxa_vector.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/=
cxa_virtual.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/stdlib=
_exception.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/stdlib_=
stdexcept.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/stdlib_t=
ypeinfo.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/abort_mess=
age.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/fallback_mallo=
c.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/private_typeinfo=
.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/stdlib_new_delete=
.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/cxa_exception.cpp=
.o libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/cxa_personality.cpp.o=
 libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/cxa_thread_atexit.cpp.o=
   && :
| FAILED: [code=3D1] lib/libc++abi.so.1.0
| : && /srv/pokybuild/yocto-worker/qemux86-world/build/build/tmp/work/x86-p=
okymllib32-linux/lib32-libcxx/23.1.7/recipe-sysroot-native/usr/bin/i686-pok=
ymllib32-linux/i686-pokymllib32-linux-clang++ --sysroot=3D/srv/pokybuild/yo=
cto-worker/qemux86-world/build/build/tmp/work/x86-pokymllib32-linux/lib32-l=
ibcxx/23.1.7/lib32-recipe-sysroot -fPIC -m32  -D_TIME_BITS=3D64 -D_FILE_OFF=
SET_BITS=3D64 -fstack-protector-strong  -O2 -D_FORTIFY_SOURCE=3D2 -Wformat =
-Wformat-security -Werror=3Dformat-security  --sysroot=3D/srv/pokybuild/yoc=
to-worker/qemux86-world/build/build/tmp/work/x86-pokymllib32-linux/lib32-li=
bcxx/23.1.7/lib32-recipe-sysroot  -O2 -g   -ffile-prefix-map=3D/srv/pokybui=
ld/yocto-worker/qemux86-world/build/build/tmp/work-shared/llvm-project-sour=
ce-23.1.7-r0/sources/llvm-project-23.1.7.src=3D/usr/src/debug/lib32-libcxx/=
23.1.7  -ffile-prefix-map=3D/srv/pokybuild/yocto-worker/qemux86-world/build=
/build/tmp/work/x86-pokymllib32-linux/lib32-libcxx/23.1.7/build=3D/usr/src/=
debug/lib32-libcxx/23.1.7  -ffile-prefix-map=3D/srv/pokybuild/yocto-worker/=
qemux86-world/build/build/tmp/work/x86-pokymllib32-linux/lib32-libcxx/23.1.=
7/lib32-recipe-sysroot=3D  -ffile-prefix-map=3D/srv/pokybuild/yocto-worker/=
qemux86-world/build/build/tmp/work/x86-pokymllib32-linux/lib32-libcxx/23.1.=
7/recipe-sysroot-native=3D  -pipe -fvisibility-inlines-hidden -Werror=3Ddat=
e-time -Werror=3Dunguarded-availability-new -Wall -Wextra -Wno-unused-param=
eter -Wwrite-strings -Wcast-qual -Wmissing-field-initializers -Wimplicit-fa=
llthrough -Wcovered-switch-default -Wno-noexcept-type -Wnon-virtual-dtor -W=
delete-non-virtual-dtor -Wno-comment -Wstring-conversion -Wno-pass-failed -=
fdiagnostics-color -ffunction-sections -fdata-sections -Xclang -fno-pch-tim=
estamp  -O2 -g -DNDEBUG  -shared -Wl,-O1 -Wl,--hash-style=3Dgnu -Wl,--as-ne=
eded -Wl,-z,relro,-z,now -Wl,-z,defs -Wl,-z,nodelete -Wl,-soname,libc++abi.=
so.1 -o lib/libc++abi.so.1.0 libcxxabi/src/CMakeFiles/cxxabi_shared_objects=
.dir/cxa_aux_runtime.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_objects.d=
ir/cxa_default_handlers.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_object=
s.dir/cxa_demangle.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir=
/cxa_exception_storage.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_objects=
.dir/cxa_guard.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/cxa=
_handlers.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/cxa_vect=
or.cpp.o libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/cxa_virtual.cpp=
.o libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/stdlib_exception.cpp.=
o libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/stdlib_stdexcept.cpp.o=
 libcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/stdlib_typeinfo.cpp.o l=
ibcxxabi/src/CMakeFiles/cxxabi_shared_objects.dir/abort_message.cpp.o libcx=
xabi/src/CMakeFiles/cxxabi_shared_objects.dir/fallback_malloc.cpp.o libcxxa=
bi/src/CMakeFiles/cxxabi_shared_objects.dir/private_typeinfo.cpp.o libcxxab=
i/src/CMakeFiles/cxxabi_shared_objects.dir/stdlib_new_delete.cpp.o libcxxab=
i/src/CMakeFiles/cxxabi_shared_objects.dir/cxa_exception.cpp.o libcxxabi/sr=
c/CMakeFiles/cxxabi_shared_objects.dir/cxa_personality.cpp.o libcxxabi/src/=
CMakeFiles/cxxabi_shared_objects.dir/cxa_thread_atexit.cpp.o   && :
| /srv/pokybuild/yocto-worker/qemux86-world/build/build/tmp/work/x86-pokyml=
lib32-linux/lib32-libcxx/23.1.7/recipe-sysroot-native/usr/bin/i686-pokymlli=
b32-linux/i686-pokymllib32-linux-ld: cannot find crtbeginS.o: No such file =
or directory
| /srv/pokybuild/yocto-worker/qemux86-world/build/build/tmp/work/x86-pokyml=
lib32-linux/lib32-libcxx/23.1.7/recipe-sysroot-native/usr/bin/i686-pokymlli=
b32-linux/i686-pokymllib32-linux-ld: cannot find -lstdc++: No such file or =
directory
| /srv/pokybuild/yocto-worker/qemux86-world/build/build/tmp/work/x86-pokyml=
lib32-linux/lib32-libcxx/23.1.7/recipe-sysroot-native/usr/bin/i686-pokymlli=
b32-linux/i686-pokymllib32-linux-ld: cannot find -lgcc: No such file or dir=
ectory
| i686-pokymllib32-linux-clang++: error: linker command failed with exit co=
de 1 (use -v to see invocation)

https://autobuilder.yoctoproject.org/valkyrie/#/builders/59/builds/5223

It's even worse than that, as I can see some bad interaction with the
sstate-cache while building locally: building with an empty sstate-cache
will show the above error, but building with a cache populated by a
previous build without this patch will retrieve the data from the cache
and lead to a successful build.

Can you have a look at the issue?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

