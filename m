Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1639.1797528106775281828
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 09:21:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=v+uBmyGb;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9FA2C1A1B03;
	Thu, 17 Dec 2026 17:21:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7157960439;
	Thu, 17 Dec 2026 17:21:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EEAD5103C1FA4;
	Thu, 17 Dec 2026 18:21:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797528099; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=/fBas5nJcCeoDnzfLTXKcAEcYMmqbO0tW25JvLTSiXY=;
	b=v+uBmyGbu0YwG/LtA5xIfCPaQFT8iRol1d3O6l6pWwZGMlV0WPhhV3Ln65FS/6op/Hf3sd
	inGNq2qkAAg33hO6km6Zcu4YzdrzN/35ELXItuamYLYGi2r4vynjSFE2WjdUeKOdayVsqK
	LY7LgHHvp3Zte/q3rQUxVf/b5MtQvGCDldFBcTa3J2hbWcFbYpOo1dJjhCWgocR3unbuLH
	DGBYx9UOOapa1PnrfOgA6jNzQsbGjKIRysxHQbbKZKNri9YbvKj3HtqudLVU34DcVnVC9F
	cW1Msq2dT6mWnSwZ96tCoN8K2Ko110RRvgPN2CABpDxoZUXScN8nEPogjKQ2TQ==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 18:21:36 +0100
Message-Id: <DNN6J3TDXK7E.1Q0I17H6I6H8Q@bootlin.com>
To: <ddrake@baylibre.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH] mesa: add torx PACKAGECONFIG
Cc: "Venkatasainath Ravikanti" <venkatasainath.ravikanti@windriver.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261216160405.105509-1-ddrake@baylibre.com>
In-Reply-To: <20261216160405.105509-1-ddrake@baylibre.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 17:21:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253228

On Wed Dec 16, 2026 at 5:04 PM CET, Daniel Drake via openembedded-core wrot=
e:
> Add a PACKAGECONFIG option for torx, Mesa's ExecuTorch backend that runs
> supported PyTorch ML models on NPU drivers. This requires executorch whic=
h
> is provided by meta-python-ai.
>
> Two packages are created:
> 1. libtorx - this is the ExecuTorch backend used by apps to run
>    precompiled models.
> 2. python3-torx - this contains the tools needed to export models for
>    Torx, usually done on a powerful host rather than on an embedded
>    device. It requires some components that are not currently packaged in
>    Yocto such as torchao.
>
> Signed-off-by: Daniel Drake <ddrake@baylibre.com>
> ---

Hi Daniel,

Thanks for your patch. It looks like this is adding circular
dependencies, shown when building core-image-sato or other images:

Initialising tasks...ERROR: 1992 unbuildable tasks were found.
These are usually caused by circular dependencies and any circular dependen=
cy chains found will be printed below. Increase the debug level to see a li=
st of unbuildable tasks.

Identifying dependency loops (this may take a short while)...

ERROR:
Dependency loop #1 found:
  Task /srv/pokybuild/yocto-worker/genericx86-64/build/layers/openembedded-=
core/meta/recipes-graphics/mesa/mesa-tools-native.bb:do_populate_sysroot (d=
ependent Tasks ['mesa-tools-native.bb:do_install', 'mesa.bb:do_populate_sys=
root', 'python3_3.15.3.bb:do_populate_sysroot'])
  Task /srv/pokybuild/yocto-worker/genericx86-64/build/layers/openembedded-=
core/meta/recipes-graphics/mesa/mesa.bb:do_prepare_recipe_sysroot (dependen=
t Tasks ['bison_3.8.2.bb:do_populate_sysroot', 'xrandr_1.5.4.bb:do_populate=
_sysroot', 'glslang_1.4.363.0.bb:do_populate_sysroot', 'gcc-cross_16.2.bb:d=
o_populate_sysroot', 'mesa-tools-native.bb:do_populate_sysroot', 'vulkan-lo=
ader_1.4.363.0.bb:do_populate_sysroot', 'python3-pyyaml_6.0.4.bb:do_populat=
e_sysroot', 'expat_2.11.0.bb:do_populate_sysroot', 'wayland_1.26.0.bb:do_po=
pulate_sysroot', 'python3-mako_1.4.3.bb:do_populate_sysroot', 'ninja_1.13.2=
.bb:do_populate_sysroot', 'wayland_1.26.0.bb:do_populate_sysroot', 'libxdam=
age_1.1.7.bb:do_populate_sysroot', 'meson_1.12.1.bb:do_populate_sysroot', '=
vulkan-headers_1.4.363.0.bb:do_populate_sysroot', 'pseudo_git.bb:do_populat=
e_sysroot', 'qemu-native_11.1.4.bb:do_populate_sysroot', 'mesa.bb:do_fetch'=
, 'llvm_git.bb:do_populate_sysroot', 'libxext_1.3.7.bb:do_populate_sysroot'=
, 'libxshmfence_1.3.3.bb:do_populate_sysroot', 'flex_2.7.18.bb:do_populate_=
sysroot', 'libdrm_2.4.134.bb:do_populate_sysroot', 'libxxf86vm_1.1.7.bb:do_=
populate_sysroot', 'python3_3.15.3.bb:do_populate_sysroot', 'glibc_2.44.bb:=
do_populate_sysroot', 'venus-protocol_1.1.3.bb:do_populate_sysroot', 'xorgp=
roto_2026.1.bb:do_populate_sysroot', 'elfutils_0.197.bb:do_populate_sysroot=
', 'llvm_git.bb:do_populate_sysroot', 'wayland-protocols_1.50.bb:do_populat=
e_sysroot', 'gcc-runtime_16.2.bb:do_populate_sysroot', 'zlib_1.4.bb:do_popu=
late_sysroot', 'libx11_1.8.14.bb:do_populate_sysroot', 'pkgconf_3.0.11.bb:d=
o_populate_sysroot', 'gettext_1.0.bb:do_populate_sysroot', 'libxfixes_6.0.2=
.bb:do_populate_sysroot'])
  Task /srv/pokybuild/yocto-worker/genericx86-64/build/layers/openembedded-=
core/meta/recipes-graphics/mesa/mesa.bb:do_configure (dependent Tasks ['mes=
a.bb:do_write_config', 'mesa.bb:do_patch', 'mesa.bb:do_deploy_source_date_e=
poch', 'mesa.bb:do_rust_create_wrappers', 'mesa.bb:do_prepare_recipe_sysroo=
t', 'mesa.bb:do_rust_gen_targets'])
  Task /srv/pokybuild/yocto-worker/genericx86-64/build/layers/openembedded-=
core/meta/recipes-graphics/mesa/mesa.bb:do_compile (dependent Tasks ['mesa.=
bb:do_configure'])
  Task /srv/pokybuild/yocto-worker/genericx86-64/build/layers/openembedded-=
core/meta/recipes-graphics/mesa/mesa.bb:do_install (dependent Tasks ['pseud=
o_git.bb:do_populate_sysroot', 'mesa.bb:do_compile'])
  Task /srv/pokybuild/yocto-worker/genericx86-64/build/layers/openembedded-=
core/meta/recipes-graphics/mesa/mesa.bb:do_populate_sysroot (dependent Task=
s ['mesa.bb:do_install', 'binutils-cross_2.47.bb:do_populate_sysroot'])

Dependency loop #2 found:
  Task /srv/pokybuild/yocto-worker/genericx86-64/build/layers/openembedded-=
core/meta/recipes-graphics/mesa/mesa-tools-native.bb:do_populate_sysroot (d=
ependent Tasks ['mesa-tools-native.bb:do_install', 'mesa.bb:do_populate_sys=
root', 'python3_3.15.3.bb:do_populate_sysroot'])
  Task /srv/pokybuild/yocto-worker/genericx86-64/build/layers/openembedded-=
core/meta/recipes-graphics/mesa/mesa.bb:do_prepare_recipe_sysroot (dependen=
t Tasks ['bison_3.8.2.bb:do_populate_sysroot', 'xrandr_1.5.4.bb:do_populate=
_sysroot', 'glslang_1.4.363.0.bb:do_populate_sysroot', 'gcc-cross_16.2.bb:d=
o_populate_sysroot', 'mesa-tools-native.bb:do_populate_sysroot', 'vulkan-lo=
ader_1.4.363.0.bb:do_populate_sysroot', 'python3-pyyaml_6.0.4.bb:do_populat=
e_sysroot', 'expat_2.11.0.bb:do_populate_sysroot', 'wayland_1.26.0.bb:do_po=
pulate_sysroot', 'python3-mako_1.4.3.bb:do_populate_sysroot', 'ninja_1.13.2=
.bb:do_populate_sysroot', 'wayland_1.26.0.bb:do_populate_sysroot', 'libxdam=
age_1.1.7.bb:do_populate_sysroot', 'meson_1.12.1.bb:do_populate_sysroot', '=
vulkan-headers_1.4.363.0.bb:do_populate_sysroot', 'pseudo_git.bb:do_populat=
e_sysroot', 'qemu-native_11.1.4.bb:do_populate_sysroot', 'mesa.bb:do_fetch'=
, 'llvm_git.bb:do_populate_sysroot', 'libxext_1.3.7.bb:do_populate_sysroot'=
, 'libxshmfence_1.3.3.bb:do_populate_sysroot', 'flex_2.7.18.bb:do_populate_=
sysroot', 'libdrm_2.4.134.bb:do_populate_sysroot', 'libxxf86vm_1.1.7.bb:do_=
populate_sysroot', 'python3_3.15.3.bb:do_populate_sysroot', 'glibc_2.44.bb:=
do_populate_sysroot', 'venus-protocol_1.1.3.bb:do_populate_sysroot', 'xorgp=
roto_2026.1.bb:do_populate_sysroot', 'elfutils_0.197.bb:do_populate_sysroot=
', 'llvm_git.bb:do_populate_sysroot', 'wayland-protocols_1.50.bb:do_populat=
e_sysroot', 'gcc-runtime_16.2.bb:do_populate_sysroot', 'zlib_1.4.bb:do_popu=
late_sysroot', 'libx11_1.8.14.bb:do_populate_sysroot', 'pkgconf_3.0.11.bb:d=
o_populate_sysroot', 'gettext_1.0.bb:do_populate_sysroot', 'libxfixes_6.0.2=
.bb:do_populate_sysroot'])
  Task /srv/pokybuild/yocto-worker/genericx86-64/build/layers/openembedded-=
core/meta/recipes-graphics/mesa/mesa.bb:do_rust_create_wrappers (dependent =
Tasks ['mesa.bb:do_patch', 'mesa.bb:do_prepare_recipe_sysroot'])
  Task /srv/pokybuild/yocto-worker/genericx86-64/build/layers/openembedded-=
core/meta/recipes-graphics/mesa/mesa.bb:do_configure (dependent Tasks ['mes=
a.bb:do_write_config', 'mesa.bb:do_patch', 'mesa.bb:do_deploy_source_date_e=
poch', 'mesa.bb:do_rust_create_wrappers', 'mesa.bb:do_prepare_recipe_sysroo=
t', 'mesa.bb:do_rust_gen_targets'])
  Task /srv/pokybuild/yocto-worker/genericx86-64/build/layers/openembedded-=
core/meta/recipes-graphics/mesa/mesa.bb:do_compile (dependent Tasks ['mesa.=
bb:do_configure'])
  Task /srv/pokybuild/yocto-worker/genericx86-64/build/layers/openembedded-=
core/meta/recipes-graphics/mesa/mesa.bb:do_install (dependent Tasks ['pseud=
o_git.bb:do_populate_sysroot', 'mesa.bb:do_compile'])
  Task /srv/pokybuild/yocto-worker/genericx86-64/build/layers/openembedded-=
core/meta/recipes-graphics/mesa/mesa.bb:do_populate_sysroot (dependent Task=
s ['mesa.bb:do_install', 'binutils-cross_2.47.bb:do_populate_sysroot'])

https://autobuilder.yoctoproject.org/valkyrie/#/builders/4/builds/5252

Can you have a look at the issue?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

