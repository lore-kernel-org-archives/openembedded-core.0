Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7789.1798021515815337979
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 02:25:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KLzzVwXe;
 spf=pass (domain: gmail.com, ip: 209.85.219.49, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92110499585so17880206d6.0
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 02:25:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798021515; cv=none;
        d=google.com; s=arc-20260327;
        b=F56H1SLDHHJ1MbordjHCFb3yBdtrSt9dnDgrjKGvuoViu15k2HYzKRoOvR/ctm++LE
         27Luel8N33nf7ZFspKO3NGGdnIjCqR0XixtqNOT5xo6OoI1cQ4l8f5S2PxZ7WPNsmYm+
         nKGp9Sy5D/B+v4jEUWEOhC5RbP7Wt0YTXeG9G+PnM/rurTIX8gGyXFc8yeUx92O3vikV
         o37wEJkqe35nKknlM8RPak0FZ9PBdnUgT4K1r3ubd8j2UbInY3t/NpdeG5A+6twSUKk4
         2KOs0h8RpzAX3jvy0W90izBuZn/6CweUuE7xpyE7zgF7NMBH5no4w4CM3HMymsglWcfq
         E5dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5EcX2vVFyDvWL37UC6BSU6K+HOyYdmP5hc6wEJ8hgI0=;
        fh=TEcLDYk5vr7YbndxZDoRR1eENl33JoF/7Lb6zg34cdw=;
        b=H5AuxlWrGSsZhrrsDwYuSJHIILc6QFBrBuEsNHUey/TIkm/F+jrwDaRt0b6/nmpvJ1
         WHx0lXE4Uz1pLTPrt26Uc2nFWJSyD8mglire9CH34cc8l3F7ogrWfFVPnYd0phcQ7URR
         SbA1Nzy8R39/RoEWpqnqNHpB+47SnfNL+hgKeYNsVvCjqomRf/eRKjkIgyyOx+YGgLp2
         fDYJ/otb/SqfZm88Ua/RSkW2zbEFwJL0JOxK2forP3ewhtD2IpHF7+YRJeomCRxzAz6e
         3Anjfk01+S58D3iI5hoLcOJBKatm+m6Le7ga2VIi2yLAXCqW/DiUJShbvXd4X66X+9BN
         48ew==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021515; x=1798626315; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5EcX2vVFyDvWL37UC6BSU6K+HOyYdmP5hc6wEJ8hgI0=;
        b=KLzzVwXe0WL32IlLUeTdO5OYjNM4XMLFam/SauY4k0/tEZv3eptXu/UBysMfFd/fVI
         1mUJJ18hb5Jkd8vFWtxUz+uBFFb/7tV2/yLBZ5NidQrjF6GXYSQMRVvxR2WS+iIOh/mH
         DAZZ9li2aykX/12iMhT5OTuMQ9e4XunoHWfkw3kvWIn3mniIHoLUORecbJIjk1yBgXBG
         VvkX/d9Uya6eUfnyiNvtwrS0RndMorzvgM2uAfAPamXrGZnAKQGR/jrxUKMDRZtPS3Bh
         PKH+0fDeeXpVUL8mE5OMb76QqYsAK+a+ZnJ7rG2Cbe1yMEEynejOi9umpnYZzghJNm2J
         8M4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021515; x=1798626315;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5EcX2vVFyDvWL37UC6BSU6K+HOyYdmP5hc6wEJ8hgI0=;
        b=mJIetPKn3m5dggXSAMoi3nd1H7va/0JZbRranRfRH7YD3NRJ6Et7DHfNfGTOnYPiHq
         fmmOM5g65siijROOosJjXBXOLdOhDMVBXLXDBSOeRAbLmChTnzh+To1ezxPhtuBO4rUT
         vA5nCf1R2tWt493VfpGJKQCoQvb7JDJgImvJ+qoV7CRXyY9Ufo4bliPaeGZ75y3SHxbx
         cEODggXAbJ6LYL/Q4TJwi3DfN/OfpIxngomX5N3urydva6h8pti0/p2VQ+LPOIyGTS89
         Qktzztg40Qk9tgTpMoDYA+cEOsg6aYN1OFuuHpqcd8G17zylo+8jsbGhrwMm5t/WaJKm
         QCFA==
X-Gm-Message-State: AB4q+uH9nTmELpZR1D5B4bKO0uv174BpG7B/526wHceljoOS62qgtqMM
	+0LLKqirTBQLh8LS5FoszZDQ2X+ycIXGfwujgzoWhN2uRWW8RaIhWp4ia8/Uw8N5QZtpTinWQAk
	RNKEfUAYf7OD3aazj98xVvL0WEdMdpfo3SNgx
X-Gm-Gg: AZFdTZf57YNItbnM/JKIfLTkALLcGUIk+Ao/ccwQiJNz2uoZ9YXT4zcn9fdQH5FopVM
	tNFJTRTMqzvX78GC/eGp37FEWXS2KdDSwIPoVyFZdXteeSOPP8Q3x36Vwe9j121BHNakQfW9/mw
	NVVhcjf+swFFHyh8fS9/SKGOH7yXeHmu85IO9r1C+eDdnralKJlRd1ebC3i+MVWwLm/5823sxFq
	R2hL+F/rh1bwiCAUrGI7RRtcEJ12bLdKfQga6WK35utoJQ1ZBFnXe94Vy1x98lsY7FA21fAYSUm
	MvI7EagzTCwbp2s5Q0FhxvoruPOu7vnYx9VA3K7ITeomZ/cGs4d+ttxlH13wHs+7MwrnI2gtWcl
	CxpazZVOfppp1G/XY9dLmVmKJINrxnguMefzC2VwHi47wMnJpdnvS6uJqjaTvFxH919pUy4Giz2
	3qTPYhIJ+MVQJuhCo=
X-Received: by 2002:a05:6214:8309:10b0:924:97ff:b26c with SMTP id
 6a1803df08f44-9249fdedee9mr62480216d6.50.1798021514722; Wed, 23 Dec 2026
 02:25:14 -0800 (PST)
MIME-Version: 1.0
References: <20261221-bluez5-test-runner-arm64-v1-1-b7bcb5ca4bd7@oss.qualcomm.com>
In-Reply-To: <20261221-bluez5-test-runner-arm64-v1-1-b7bcb5ca4bd7@oss.qualcomm.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 23 Dec 2026 11:25:03 +0100
X-Gm-Features: Aa3M54oud2cP7FiExU5mB7WLrq8bQRIOFxh8Azsm_Dq9Q1bhvfZs945TY0kD9x4
Message-ID: <CANNYZj-cQHSZznBmEf6Qx6BLpG5V-KezEDWvtXx9x5ODx=uF=Q@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] bluez5: backport test-runner arm64 support
To: zijun.hu@oss.qualcomm.com
Cc: openembedded-core@lists.openembedded.org, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Zijun Hu <zijun_hu@icloud.com>
Content-Type: multipart/alternative; boundary="000000000000af04ed06634a8195"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 10:25:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253589

--000000000000af04ed06634a8195
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Does this need to be in oe-core? Why? It's a specific testing scenario that
Yocto isn't using, and any downstream users can carry in a bbappend until
new bluez is out.

Alex

On Tue, 22 Dec 2026 at 02:43, Zijun Hu via openembedded-core <zijun.hu=3D
oss.qualcomm.com@lists.openembedded.org> wrote:

> To test BT in KVM on arm64 host with a clearer console, for example:
>
>   btproxy -u
>   test-runner -u -d/dev/null -k /path/to/Image -- /usr/bin/bluetoothctl
>
> backport the following changes from the BlueZ repository:
>
> commit 8615375f6eed ("tools/test-runner: Add arm64 support with QEMU")
> commit 6cb0ee8817aa ("tools/test-runner: Add optional log path to -d for
> QEMU")
>
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> ---
>  meta/recipes-connectivity/bluez5/bluez5.inc        |   2 +
>  ...s-test-runner-Add-arm64-support-with-QEMU.patch | 293 +++++++++++++
>  ...unner-Add-optional-log-path-to-d-for-QEMU.patch | 465
> +++++++++++++++++++++
>  3 files changed, 760 insertions(+)
>
> diff --git a/meta/recipes-connectivity/bluez5/bluez5.inc
> b/meta/recipes-connectivity/bluez5/bluez5.inc
> index e5c4bb12537d..627a5408187d 100644
> --- a/meta/recipes-connectivity/bluez5/bluez5.inc
> +++ b/meta/recipes-connectivity/bluez5/bluez5.inc
> @@ -59,16 +59,18 @@ PACKAGECONFIG[mesh] =3D "--enable-mesh
> --enable-external-ell,--disable-mesh, json-
>  PACKAGECONFIG[btpclient] =3D "--enable-btpclient
> --enable-external-ell,--disable-btpclient, ell"
>  PACKAGECONFIG[udev] =3D "--enable-udev,--disable-udev,udev"
>  PACKAGECONFIG[manpages] =3D
> "--enable-manpages,--disable-manpages,python3-docutils-native"
>
>  SRC_URI =3D "${KERNELORG_MIRROR}/linux/bluetooth/bluez-${PV}.tar.xz \
>             file://init \
>             file://run-ptest \
>             file://0001-avdtp-Fix-use-after-free-in-connection_lost.patch=
 \
> +
>  file://0001-tools-test-runner-Add-arm64-support-with-QEMU.patch \
> +
>  file://0002-tools-test-runner-Add-optional-log-path-to-d-for-QEMU.patch =
\
>             "
>  S =3D "${UNPACKDIR}/bluez-${PV}"
>
>  CVE_PRODUCT =3D "bluez"
>
>  inherit autotools pkgconfig systemd update-rc.d ptest
> gobject-introspection-data
>
>  EXTRA_OECONF =3D "\
> diff --git
> a/meta/recipes-connectivity/bluez5/bluez5/0001-tools-test-runner-Add-arm6=
4-support-with-QEMU.patch
> b/meta/recipes-connectivity/bluez5/bluez5/0001-tools-test-runner-Add-arm6=
4-support-with-QEMU.patch
> new file mode 100644
> index 000000000000..883be67e4791
> --- /dev/null
> +++
> b/meta/recipes-connectivity/bluez5/bluez5/0001-tools-test-runner-Add-arm6=
4-support-with-QEMU.patch
> @@ -0,0 +1,293 @@
> +From 8615375f6eede93db308bd530dcae3ca1093d693 Mon Sep 17 00:00:00 2001
> +From: Zijun Hu <zijun.hu@oss.qualcomm.com>
> +Date: Thu, 3 Dec 2026 04:09:43 -0800
> +Subject: [PATCH] tools/test-runner: Add arm64 support with QEMU
> +
> +Add arm64 support by:
> +- Using qemu-system-aarch64 with the virt machine to boot an arm64
> +  guest kernel
> +- Passing -cpu max or host, as the default virt CPU is 32-bit
> +- Using earlycon and leaving out the x86-only options
> +- Warning when /dev/kvm is not accessible, as QEMU then falls back
> +  to TCG
> +- Documenting that test-runner must be built for an architecture
> +  compatible with both the host and the guest kernel
> +
> +Assisted-by: Claude:claude-opus-5-5
> +
> +Upstream-Status: Backport [
> https://git.kernel.org/pub/scm/bluetooth/bluez.git/commit/?id=3D8615375f6=
eede93db308bd530dcae3ca1093d693
> ]
> +Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> +---
> + doc/test-runner.rst | 18 ++++++++++-------
> + tools/test-runner.c | 49 ++++++++++++++++++++++++++++++++++++++-------
> + 2 files changed, 53 insertions(+), 14 deletions(-)
> +
> +diff --git a/doc/test-runner.rst b/doc/test-runner.rst
> +index b5876e4f5108..35dee021d8a0 100644
> +--- a/doc/test-runner.rst
> ++++ b/doc/test-runner.rst
> +@@ -21,34 +21,38 @@ OPTIONS
> + :-m/--monitor: Start btmon
> + :-l/--emulator[=3Dnum]: Start btvirt
> + :-A/-audio[=3Dpath]: Start audio server
> + :-u/--unix[=3Dpath]: Provide serial device
> + :-U/--usb=3D<qemu_args>: Provide USB device
> + :-P/--pcie=3D<qemu_args>: Provide PCIe device
> + :-q/--qemu=3D<path>: QEMU binary
> + :-H/--qemu-host-cpu: Use host CPU (requires KVM support)
> +-:-k/--kernel=3D<image>: Kernel image (bzImage) or User Mode Linux binar=
y
> ++:-k/--kernel=3D<image>: Kernel image or source tree path:
> ++
> ++    | x86: bzImage or User Mode Linux binary
> ++    | arm64: Image, Image.gz, vmlinuz.efi, uImage
> + :-F/--virtiofs[=3D<path>]: Path to virtiofsd, or no to disable virtio-f=
s
> + :-T/--time-travel: Run a User Mode Linux kernel on simulated time, with
> +     btvirt as time travel calendar (default if the kernel supports it)
> + :-R/--real-time: Run a User Mode Linux kernel on real time
> + :-o/--option=3D<opt>: Additional argument passed to QEMU, or kernel
> +     parameter with User Mode Linux
> + :-h/--help: Show help options
> +
> + ARCHITECTURE
> + =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +-**test-runner(1)** is both the launcher and the guest ``init``.  When r=
un
> +-normally it builds a QEMU command line and starts QEMU, replacing itsel=
f
> +-with it unless it has to stay around to clean up after a ``virtiofsd`` =
or
> +-a passed-through PCIe device.  The same binary is re-executed inside th=
e
> +-guest as PID 1, where it sets up the sandbox and runs the requested
> +-command::
> ++**test-runner(1)** is both the launcher and the guest ``init``, so it
> must
> ++be built for an architecture compatible with both the host and the gues=
t
> ++kernel, and fails otherwise.  When run normally it builds a QEMU comman=
d
> ++line and starts QEMU, replacing itself with it unless it has to stay
> ++around to clean up after a ``virtiofsd`` or a passed-through PCIe devic=
e.
> ++The same binary is re-executed inside the guest as PID 1, where it sets
> ++up the sandbox and runs the requested command::
> +
> +     =E2=94=8C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=90
> +     =E2=94=82 test-runner (launcher)                                 =
=E2=94=82
> +     =E2=94=82   =E2=94=9C virtiofsd (optional)  =E2=86=90=E2=94=80=E2=
=94=80=E2=94=80 vhost-user =E2=94=80=E2=94=80=E2=94=80=E2=94=90         =E2=
=94=82
> +     =E2=94=82   =E2=94=94 qemu                                     =E2=
=94=82         =E2=94=82
> +     =E2=94=82      =E2=94=8C=E2=94=80=E2=94=80=E2=94=80=E2=94=80 guest =
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=B4=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=90  =E2=94=82
> +     =E2=94=82      =E2=94=82 kernel (bzImage), init=3Dtest-runner      =
     =E2=94=82  =E2=94=82
> +     =E2=94=82      =E2=94=82   =E2=94=9C prepare_sandbox()             =
           =E2=94=82  =E2=94=82
> +diff --git a/tools/test-runner.c b/tools/test-runner.c
> +index fcf9621c3505..3c3c21269984 100644
> +--- a/tools/test-runner.c
> ++++ b/tools/test-runner.c
> +@@ -128,20 +128,25 @@ static void strv_cleanup(struct strv *s)
> +
> +       for (i =3D 0; i < s->i; ++i)
> +               free(s->strv[i]);
> +
> +       memset(s, 0, sizeof(*s));
> + }
> +
> + static const char *qemu_table[] =3D {
> ++#if defined(__aarch64__)
> ++      "qemu-system-aarch64",
> ++      "/usr/bin/qemu-system-aarch64",
> ++#else
> +       "qemu-system-x86_64",
> +       "qemu-system-i386",
> +       "/usr/bin/qemu-system-x86_64",
> +       "/usr/bin/qemu-system-i386",
> ++#endif
> +       NULL
> + };
> +
> + static const char *find_qemu(void)
> + {
> +       int i;
> +
> +       for (i =3D 0; qemu_table[i]; i++) {
> +@@ -150,21 +155,26 @@ static const char *find_qemu(void)
> +               if (!stat(qemu_table[i], &st))
> +                       return qemu_table[i];
> +       }
> +
> +       return NULL;
> + }
> +
> + static const char *kernel_table[] =3D {
> ++#if defined(__aarch64__)
> ++      "Image",
> ++      "arch/arm64/boot/Image",
> ++#else
> +       "bzImage",
> +       "arch/x86/boot/bzImage",
> +       "vmlinux",
> +       "arch/x86/boot/vmlinux",
> +       "linux",
> ++#endif
> +       NULL
> + };
> +
> + /* A User Mode Linux kernel is an executable with the .uml.setup.init
> +  * section, through which it registers its command line options.
> +  */
> + static bool is_uml_kernel(const char *path)
> + {
> +@@ -420,16 +430,19 @@ static char *const qemu_envp[] =3D {
> +
> + static void check_virtualization(void)
> + {
> + #ifdef HAVE_GET_CPUID
> +       unsigned int eax, ebx, ecx, edx;
> +
> +       if (__get_cpuid(1, &eax, &ebx, &ecx, &edx) && (ecx & (1 << 5)))
> +               printf("Found support for Virtual Machine eXtensions\n");
> ++#elif defined(__aarch64__)
> ++      if (access("/dev/kvm", R_OK | W_OK) < 0)
> ++              fprintf(stderr, "No access to /dev/kvm, falling back to
> TCG\n");
> + #endif
> + }
> +
> + #define PCI_DEVICES_PATH "/sys/bus/pci/devices"
> +
> + static char pcie_bdf[16];
> + static char pcie_driver[64];
> +
> +@@ -894,16 +907,18 @@ static void qemu_signal(int sig)
> +       if (qemu_pid > 0)
> +               kill(qemu_pid, sig);
> + }
> +
> + static int start_qemu(void)
> + {
> +       char cwd[PATH_MAX/2], initcmd[PATH_MAX], testargs[PATH_MAX];
> +       const char *fscmdline;
> ++      const char *earlycon;
> ++      const char *noacpi;
> +       char cmdline[CMDLINE_MAX];
> +       char *argv_strv[EXTRA_OPT_MAX + 64];
> +       struct strv _cleanup_(strv_cleanup) argv =3D { argv_strv,
> +
>  ARRAY_SIZE(argv_strv) };
> +       struct rootfs _cleanup_(rootfs_cleanup) rootfs =3D {{0}};
> +       int i, pos, status =3D 0;
> +       pid_t pid;
> +
> +@@ -933,54 +948,71 @@ static int start_qemu(void)
> +       }
> +
> +       if (!virtiofsd)
> +               fscmdline =3D "rootfstype=3D9p "
> +                               "rootflags=3Dtrans=3Dvirtio,version=3D9p2=
000.u";
> +       else
> +               fscmdline =3D "rootfstype=3Dvirtiofs root=3D/dev/root";
> +
> ++#if defined(__aarch64__)
> ++      earlycon =3D "earlycon";
> ++      noacpi =3D "";
> ++#else
> ++      earlycon =3D "earlyprintk=3Dserial";
> ++      /* PCIe passthrough requires ACPI and APIC for device enumeration
> ++       * and MSI interrupts.
> ++       */
> ++      noacpi =3D pcie_dev ? "" : "acpi=3Doff pci=3Dnoacpi noapic";
> ++#endif
> ++
> +       snprintf(cmdline, sizeof(cmdline),
> +-                              "console=3Dhvc0 earlyprintk=3Dserial "
> ++                              "console=3Dhvc0 %s "
> +                               "no_hash_pointers=3D1 %s %s quiet ro init=
=3D%s
> "
> +                               "TESTHOME=3D%s TESTDBUS=3D%u TESTDAEMON=
=3D%u "
> +                               "TESTDBUSSESSION=3D%u
> XDG_RUNTIME_DIR=3D/run/user/0 "
> +                               "TESTMONITOR=3D%u TESTEMULATOR=3D%u
> TESTDEVS=3D%d "
> +                               "TESTAUTO=3D%u TESTAUDIO=3D'%s'
> TESTARGS=3D\'%s\'",
> ++                              earlycon,
> +                               fscmdline,
> +-                              /* PCIe passthrough requires ACPI and API=
C
> for
> +-                               * device enumeration and MSI interrupts.
> +-                               */
> +-                              pcie_dev ? "" : "acpi=3Doff pci=3Dnoacpi
> noapic",
> ++                              noacpi,
> +                               initcmd, cwd, start_dbus, start_daemon,
> +                               start_dbus_session,
> +                               start_monitor, num_emulator, num_devs,
> +                               run_auto, audio_server ? audio_server : "=
",
> +                               testargs);
> +
> +       /* Make sure qemu_binary is not null */
> +       if (!qemu_binary) {
> +               fprintf(stderr, "No QEMU binary is set\n");
> +               return EXIT_FAILURE;
> +       }
> +
> +       strv_append(&argv, "%s", qemu_binary);
> +       strv_concat(&argv, qemu_argv);
> +
> ++#if defined(__aarch64__)
> ++      strv_append(&argv, "-machine");
> ++      strv_append(&argv, "virt,gic-version=3Dmax,accel=3Dkvm:tcg");
> ++
> ++      strv_append(&argv, "-cpu");
> ++      strv_append(&argv, qemu_host_cpu ? "host" : "max");
> ++#else
> +       /* Interrupt remapping is required to pass through a device using
> +        * MSI-X, which in turn needs the split irqchip.
> +        */
> +       strv_append(&argv, "-machine");
> +       strv_append(&argv, "type=3Dq35,accel=3Dkvm:tcg%s",
> +                       pcie_dev ? ",kernel-irqchip=3Dsplit" : "");
> +
> +       if (qemu_host_cpu) {
> +               strv_append(&argv, "-cpu");
> +               strv_append(&argv, "host");
> +       }
> ++#endif
> +
> +       strv_append(&argv, "-kernel");
> +       strv_append(&argv, "%s", kernel_image);
> +       strv_append(&argv, "-append");
> +       strv_append(&argv, "%s", cmdline);
> +
> +       coverage_setup(&argv, cwd);
> +
> +@@ -994,18 +1026,20 @@ static int start_qemu(void)
> +       if (usb_dev) {
> +               strv_append(&argv, "-device");
> +               strv_append(&argv, "qemu-xhci");
> +               strv_append(&argv, "-device");
> +               strv_append(&argv, "%s", usb_dev);
> +       }
> +
> +       if (pcie_dev) {
> ++#if !defined(__aarch64__)
> +               strv_append(&argv, "-device");
> +               strv_append(&argv, "intel-iommu,intremap=3Don");
> ++#endif
> +               strv_append(&argv, "-device");
> +               strv_append(&argv, "%s", pcie_dev);
> +       }
> +
> +       if (!rootfs_setup(&rootfs, &argv))
> +               return EXIT_FAILURE;
> +
> +       for (i =3D 0; i < num_extra_opts; ++i)
> +@@ -2195,18 +2229,19 @@ static void usage(void)
> +               "\t-m, --monitor          Start btmon\n"
> +               "\t-l, --emulator[=3Dnum]   Start btvirt\n"
> +               "\t-A, --audio[=3Dpath]     Start audio server\n"
> +               "\t-u, --unix[=3Dpath]      Provide serial device\n"
> +               "\t-U, --usb <qemu_args>  Provide USB device\n"
> +               "\t-P, --pcie <qemu_args> Provide PCIe device\n"
> +               "\t-q, --qemu <path>      QEMU binary\n"
> +               "\t-H, --qemu-host-cpu    Use host CPU (requires KVM
> support)\n"
> +-              "\t-k, --kernel <image>   Kernel bzImage, User Mode
> Linux\n"
> +-              "\t                       binary or source tree path\n"
> ++              "\t-k, --kernel <image>   Kernel image or source tree
> path,\n"
> ++              "\t                       x86: bzImage or User Mode
> Linux\n"
> ++              "\t                       arm64: Image, Image.gz,
> vmlinuz.efi, uImage\n"
> +               "\t-F, --virtiofs[=3D<path>]  Virtiofsd path or 'no'\n"
> +               "\t-T, --time-travel      Run User Mode Linux on
> simulated\n"
> +               "\t                       time, with btvirt as calendar\n=
"
> +               "\t                       (default if supported)\n"
> +               "\t-R, --real-time        Run User Mode Linux on real
> time\n"
> +               "\t-o, --option <opt>     Additional argument passed to
> QEMU,\n"
> +               "\t                       or kernel parameter with User\n=
"
> +               "\t                       Mode Linux\n"
> +--
> +2.34.1
> +
> diff --git
> a/meta/recipes-connectivity/bluez5/bluez5/0002-tools-test-runner-Add-opti=
onal-log-path-to-d-for-QEMU.patch
> b/meta/recipes-connectivity/bluez5/bluez5/0002-tools-test-runner-Add-opti=
onal-log-path-to-d-for-QEMU.patch
> new file mode 100644
> index 000000000000..14b627fa677e
> --- /dev/null
> +++
> b/meta/recipes-connectivity/bluez5/bluez5/0002-tools-test-runner-Add-opti=
onal-log-path-to-d-for-QEMU.patch
> @@ -0,0 +1,465 @@
> +From 6cb0ee8817aa643c4d8b3798f4e72b45286c5b4d Mon Sep 17 00:00:00 2001
> +From: Zijun Hu <zijun.hu@oss.qualcomm.com>
> +Date: Thu, 17 Dec 2026 18:43:17 -0800
> +Subject: [PATCH] tools/test-runner: Add optional log path to -d for QEMU
> +
> +Issue:
> +When running:
> +
> +  tools/test-runner -u -d -k /path/to/bzImage -- client/bluetoothctl
> +
> +bluetoothd debug level logs flood the console and bury the
> +bluetoothctl output the user is interested in. For example, this
> +causes difficulty finding a specific device in the scan results.
> +
> +Why:
> +test-runner always starts bluetoothd with "--nodetach -d": -d
> +enables bluetoothd's debug level logs, and --nodetach sends them to
> +stderr on the console, where they mix with the bluetoothctl output.
> +
> +Fix by:
> +Make test-runner's -d take an optional log path, -d[log_path]. If
> +given, redirect bluetoothd's stdout and stderr to the host file
> +through a virtio-serial port.
> +
> +Plain -d keeps the current behavior. With QEMU, use -d<log_path> to
> +redirect the logs to a host file or -d/dev/null to discard them:
> +
> +  tools/test-runner -u -d/tmp/vm_btd.log -k /path/to/bzImage \
> +      -- client/bluetoothctl
> +
> +Advantages:
> +- Keeps the full bluetoothd logs for later analysis
> +
> +Assisted-by: Codex:gpt-5
> +
> +Upstream-Status: Backport [
> https://git.kernel.org/pub/scm/bluetooth/bluez.git/commit/?id=3D6cb0ee881=
7aa643c4d8b3798f4e72b45286c5b4d
> ]
> +Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> +---
> + doc/test-runner.rst |  17 ++++++-
> + tools/test-runner.c | 116 +++++++++++++++++++++++++++++++++++++++++---
> + 2 files changed, 125 insertions(+), 8 deletions(-)
> +
> +diff --git a/doc/test-runner.rst b/doc/test-runner.rst
> +index 7ffcff72a2a5..4a6782dd5964 100644
> +--- a/doc/test-runner.rst
> ++++ b/doc/test-runner.rst
> +@@ -12,17 +12,18 @@ it launches a virtual machine using qemu(1) with the
> host filesystem mounted
> + read-only inside the guest.
> +
> + OPTIONS
> + =3D=3D=3D=3D=3D=3D=3D
> +
> + :-a:--auto: Find tests and run them
> + :-b/--dbus: Start D-Bus system daemon
> + :-s/--dbus-session: Start D-Bus session daemon
> +-:-d/--daemon: Start bluetoothd
> ++:-d/--daemon[=3Dlog_path]: Start bluetoothd, optionally save its logs
> ++    to a host file with QEMU
> + :-m/--monitor: Start btmon
> + :-l/--emulator[=3Dnum]: Start btvirt
> + :-A/-audio[=3Dpath]: Start audio server
> + :-u/--unix[=3Dpath]: Provide serial device
> + :-U/--usb=3D<qemu_args>: Provide USB device
> + :-P/--pcie=3D<qemu_args>: Provide PCIe device
> + :-q/--qemu=3D<path>: QEMU binary
> + :-H/--qemu-host-cpu: Use host CPU (requires KVM support)
> +@@ -150,17 +151,17 @@ When ``-k`` is a User Mode Linux (UML) binary,
> recognized by its
> + with the host filesystem mounted as root through hostfs, and powers it
> off
> + at the end since rebooting UML starts it again. The kernel needs
> + ``CONFIG_HOSTFS``, and ``CONFIG_VIRTIO_UML`` for virtio devices.
> +
> + ``-o`` then adds kernel parameters, which is how UML attaches devices
> served
> + from the host, e.g. ``virtio_uml.device=3D<socket>:40`` for a virtio
> + Bluetooth controller, or joins an external simulated clock with
> + ``time-travel=3Dext:<socket>``. See `virtio.rst <virtio.rst>`_. ``-u``,
> +-``-U``, ``-P``, ``-q`` and ``-H`` need QEMU.
> ++``-U``, ``-P``, ``-q``, ``-H`` and ``-d<log_path>`` need QEMU.
> +
> + If the kernel has ``CONFIG_UML_TIME_TRAVEL_SUPPORT``, test-runner start=
s
> + **btvirt(1)** ``--time`` as time travel calendar and runs the guest on
> its
> + simulated clock: time only advances when the guest waits, so it skips
> idle
> + time and timeouts take no real time, while the guest sees the same
> timings
> + on every run. ``-R`` runs the guest on real time instead, and ``-T``
> fails if
> + the kernel has no time travel support. A ``time-travel`` kernel paramet=
er
> + given with ``-o``, e.g. to join the calendar of other guests, replaces
> the
> +@@ -360,16 +361,28 @@ Running bluetoothctl with emulated controller and
> audio support
> + Running shell with host controller using btproxy
> + ------------------------------------------------
> +
> + .. code-block::
> +
> +       $ tools/btproxy -u [1]
> +       $ tools/test-runner -u -d -k /pathto/bzImage -- /bin/bash [2]
> +
> ++Running bluetoothctl with a clearer console
> ++--------------------------------------------
> ++
> ++To get a clearer bluetoothctl console, use ``-d<log_path>`` to redirect
> ++bluetoothd logs to a host file, or ``-d/dev/null`` to discard them:
> ++
> ++.. code-block::
> ++
> ++      $ tools/btproxy -u [1]
> ++      $ tools/test-runner -u -d/tmp/vm_btd.log -k /path/to/bzImage \
> ++              -- client/bluetoothctl [2]
> ++
> + Running shell with host controller USB-passthrough
> + --------------------------------------------------
> +
> + In addition the above kernel config option the following is required:
> +
> + .. code-block::
> +
> +       CONFIG_USB=3Dy
> +diff --git a/tools/test-runner.c b/tools/test-runner.c
> +index 1af9fa700d81..0fe5828cd461 100644
> +--- a/tools/test-runner.c
> ++++ b/tools/test-runner.c
> +@@ -50,16 +50,20 @@
> + #endif
> +
> + #define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
> +
> + #define _cleanup_(f) __attribute__((cleanup(f)))
> +
> + #define CMDLINE_MAX (2048 * 10)
> + #define EXTRA_OPT_MAX 64
> ++#define DAEMON_LOG_VPORT_NAME "bluetoothd.log"
> ++
> ++static bool daemon_log;
> ++static const char *daemon_log_path;
> +
> + static const char *own_binary;
> + static char **test_argv;
> + static int test_argc;
> +
> + static bool run_auto =3D false;
> + static bool start_dbus =3D false;
> + static bool start_dbus_session;
> +@@ -963,23 +967,25 @@ static int start_qemu(void)
> +        */
> +       noacpi =3D pcie_dev ? "" : "acpi=3Doff pci=3Dnoacpi noapic";
> + #endif
> +
> +       snprintf(cmdline, sizeof(cmdline),
> +                               "console=3Dhvc0 %s "
> +                               "no_hash_pointers=3D1 %s %s quiet ro init=
=3D%s
> "
> +                               "TESTHOME=3D%s TESTDBUS=3D%u TESTDAEMON=
=3D%u "
> ++                              "DAEMONLOG=3D%u "
> +                               "TESTDBUSSESSION=3D%u
> XDG_RUNTIME_DIR=3D/run/user/0 "
> +                               "TESTMONITOR=3D%u TESTEMULATOR=3D%u
> TESTDEVS=3D%d "
> +                               "TESTAUTO=3D%u TESTAUDIO=3D'%s'
> TESTARGS=3D\'%s\'",
> +                               earlycon,
> +                               fscmdline,
> +                               noacpi,
> +                               initcmd, cwd, start_dbus, start_daemon,
> ++                              daemon_log,
> +                               start_dbus_session,
> +                               start_monitor, num_emulator, num_devs,
> +                               run_auto, audio_server ? audio_server : "=
",
> +                               testargs);
> +
> +       /* Make sure qemu_binary is not null */
> +       if (!qemu_binary) {
> +               fprintf(stderr, "No QEMU binary is set\n");
> +@@ -1018,16 +1024,25 @@ static int start_qemu(void)
> +
> +       for (i =3D 0; i < num_devs; i++) {
> +               strv_append(&argv, "-chardev");
> +               strv_append(&argv, "socket,path=3D%s,id=3Dbt%d", device_p=
ath,
> i);
> +               strv_append(&argv, "-device");
> +               strv_append(&argv, "virtconsole,chardev=3Dbt%d,name=3Dbt.=
%d",
> i, i);
> +       }
> +
> ++      if (daemon_log) {
> ++              strv_append(&argv, "-chardev");
> ++              strv_append(&argv, "file,id=3Dbluetoothd-log,path=3D%s",
> ++                          daemon_log_path);
> ++              strv_append(&argv, "-device");
> ++              strv_append(&argv, "virtserialport,chardev=3Dbluetoothd-l=
og,"
> ++                                              "name=3D"
> DAEMON_LOG_VPORT_NAME);
> ++      }
> ++
> +       if (usb_dev) {
> +               strv_append(&argv, "-device");
> +               strv_append(&argv, "qemu-xhci");
> +               strv_append(&argv, "-device");
> +               strv_append(&argv, "%s", usb_dev);
> +       }
> +
> +       if (pcie_dev) {
> +@@ -1575,16 +1590,65 @@ static pid_t start_dbus_daemon(bool session)
> + static const char *daemon_table[] =3D {
> +       "bluetoothd",
> +       "src/bluetoothd",
> +       "/usr/sbin/bluetoothd",
> +       "/usr/libexec/bluetooth/bluetoothd",
> +       NULL
> + };
> +
> ++/* Find the virtio port by name */
> ++static int open_vport_by_name(const char *port_name)
> ++{
> ++      /* Allow 32 bytes for the path and 256 for d_name. */
> ++      char name_path[32 + 256];
> ++      ssize_t name_len, len;
> ++      struct dirent *entry;
> ++      int name_fd;
> ++      DIR *dir;
> ++
> ++      dir =3D opendir("/sys/class/virtio-ports");
> ++      if (!dir)
> ++              return -1;
> ++
> ++      name_len =3D strlen(port_name);
> ++
> ++      while ((entry =3D readdir(dir))) {
> ++              if (strncmp(entry->d_name, "vport", 5))
> ++                      continue;
> ++
> ++              snprintf(name_path, sizeof(name_path),
> ++                       "/sys/class/virtio-ports/%s/name", entry->d_name=
);
> ++
> ++              name_fd =3D open(name_path, O_RDONLY);
> ++              if (name_fd < 0)
> ++                      continue;
> ++
> ++              len =3D read(name_fd, name_path, sizeof(name_path));
> ++              close(name_fd);
> ++
> ++              if (len < name_len)
> ++                      continue;
> ++
> ++              if (strncmp(name_path, port_name, name_len))
> ++                      continue;
> ++
> ++              snprintf(name_path, sizeof(name_path), "/dev/%s",
> ++                       entry->d_name);
> ++
> ++              closedir(dir);
> ++              return open(name_path, O_WRONLY);
> ++      }
> ++
> ++      closedir(dir);
> ++      errno =3D ENOENT;
> ++
> ++      return -1;
> ++}
> ++
> + static pid_t start_bluetooth_daemon(const char *home)
> + {
> +       const char *daemon =3D NULL;
> +       char *argv[6], *envp[2];
> +       pid_t pid;
> +       struct stat st;
> +       int i;
> +
> +@@ -1626,16 +1690,36 @@ static pid_t start_bluetooth_daemon(const char
> *home)
> +
> +       pid =3D fork();
> +       if (pid < 0) {
> +               perror("Failed to fork new process");
> +               return -1;
> +       }
> +
> +       if (pid =3D=3D 0) {
> ++              if (daemon_log) {
> ++                      int log_fd;
> ++
> ++                      log_fd =3D open_vport_by_name(DAEMON_LOG_VPORT_NA=
ME);
> ++                      if (log_fd < 0) {
> ++                              perror("Failed to open daemon log vport")=
;
> ++                              _exit(EXIT_FAILURE);
> ++                      }
> ++
> ++                      if (dup2(log_fd, STDOUT_FILENO) < 0 ||
> ++                          dup2(log_fd, STDERR_FILENO) < 0) {
> ++                              perror("Failed to redirect daemon log");
> ++                              _exit(EXIT_FAILURE);
> ++                      }
> ++
> ++                      if (log_fd !=3D STDOUT_FILENO &&
> ++                          log_fd !=3D STDERR_FILENO)
> ++                              close(log_fd);
> ++              }
> ++
> +               execve(argv[0], argv, envp);
> +               exit(EXIT_SUCCESS);
> +       }
> +
> +       printf("Bluetooth daemon process %d created\n", pid);
> +
> +       return pid;
> + }
> +@@ -2112,16 +2196,17 @@ start_next:
> +
> +       if (serial_fd >=3D 0)
> +               close(serial_fd);
> + }
> +
> + static void run_tests(void)
> + {
> +       char cmdline[CMDLINE_MAX], *ptr, *cmds, *home =3D NULL;
> ++      char *testargs_key;
> +       FILE *fp;
> +
> +       fp =3D fopen("/proc/cmdline", "re");
> +       if (!fp) {
> +               fprintf(stderr, "Failed to open kernel command line\n");
> +               return;
> +       }
> +
> +@@ -2134,16 +2219,17 @@ static void run_tests(void)
> +       }
> +
> +       ptr =3D strstr(cmdline, "TESTARGS=3D");
> +       if (!ptr) {
> +               fprintf(stderr, "No test command section found\n");
> +               return;
> +       }
> +
> ++      testargs_key =3D ptr;
> +       cmds =3D ptr + 10;
> +       ptr =3D strchr(cmds, '\'');
> +       if (!ptr) {
> +               fprintf(stderr, "Malformed test command section\n");
> +               return;
> +       }
> +
> +       *ptr =3D '\0';
> +@@ -2173,16 +2259,21 @@ static void run_tests(void)
> +       }
> +
> +       ptr =3D strstr(cmdline, "TESTDAEMON=3D1");
> +       if (ptr) {
> +               printf("bluetoothd requested\n");
> +               start_daemon =3D true;
> +       }
> +
> ++      /* Ignore potential DAEMONLOG=3D1 in the test command */
> ++      ptr =3D strstr(cmdline, "DAEMONLOG=3D1");
> ++      if (ptr && ptr < testargs_key)
> ++              daemon_log =3D true;
> ++
> +       ptr =3D strstr(cmdline, "TESTMONITOR=3D1");
> +       if (ptr) {
> +               printf("Monitor requested\n");
> +               start_monitor =3D true;
> +       }
> +
> +       ptr =3D strstr(cmdline, "TESTEMULATOR=3D");
> +       if (ptr) {
> +@@ -2220,17 +2311,17 @@ static void usage(void)
> + {
> +       printf("test-runner - Automated test execution utility\n"
> +               "Usage:\n");
> +       printf("\ttest-runner [options] [--] <command> [args]\n");
> +       printf("Options:\n"
> +               "\t-a, --all,--auto       Find tests and run them\n"
> +               "\t-b, --dbus             Start D-Bus system daemon\n"
> +               "\t-s, --dbus-session     Start D-Bus session daemon\n"
> +-              "\t-d, --daemon           Start bluetoothd\n"
> ++              "\t-d, --daemon[=3Dlog_path] Start bluetoothd and log to =
a
> host file\n"
> +               "\t-m, --monitor          Start btmon\n"
> +               "\t-l, --emulator[=3Dnum]   Start btvirt\n"
> +               "\t-A, --audio[=3Dpath]     Start audio server\n"
> +               "\t-u, --unix[=3Dpath]      Provide serial device\n"
> +               "\t-U, --usb <qemu_args>  Provide USB device\n"
> +               "\t-P, --pcie <qemu_args> Provide PCIe device\n"
> +               "\t-q, --qemu <path>      QEMU binary\n"
> +               "\t-H, --qemu-host-cpu    Use host CPU (requires KVM
> support)\n"
> +@@ -2249,17 +2340,17 @@ static void usage(void)
> + }
> +
> + static const struct option main_options[] =3D {
> +       { "all",     no_argument,       NULL, 'a' },
> +       { "auto",    no_argument,       NULL, 'a' },
> +       { "dbus",    no_argument,       NULL, 'b' },
> +       { "dbus-session", no_argument,  NULL, 's' },
> +       { "unix",    optional_argument, NULL, 'u' },
> +-      { "daemon",  no_argument,       NULL, 'd' },
> ++      { "daemon",  optional_argument, NULL, 'd' },
> +       { "emulator", no_argument,      NULL, 'l' },
> +       { "monitor", no_argument,       NULL, 'm' },
> +       { "qemu",    required_argument, NULL, 'q' },
> +       { "qemu-host-cpu", no_argument, NULL, 'H' },
> +       { "kernel",  required_argument, NULL, 'k' },
> +       { "audio",   optional_argument, NULL, 'A' },
> +       { "usb",     required_argument, NULL, 'U' },
> +       { "pcie",    required_argument, NULL, 'P' },
> +@@ -2290,17 +2381,17 @@ int main(int argc, char *argv[])
> +                       reboot(RB_AUTOBOOT);
> +               return EXIT_SUCCESS;
> +       }
> +
> +       for (;;) {
> +               int opt;
> +
> +               opt =3D getopt_long(argc, argv,
> +-                              "au::bdsl::mq:Hk:A::U:P:o:F::TRvh",
> ++                              "au::bd::sl::mq:Hk:A::U:P:o:F::TRvh",
> +                               main_options, NULL);
> +               if (opt < 0)
> +                       break;
> +
> +               switch (opt) {
> +               case 'a':
> +                       run_auto =3D true;
> +                       break;
> +@@ -2313,16 +2404,29 @@ int main(int argc, char *argv[])
> +                       start_dbus =3D true;
> +                       break;
> +               case 's':
> +                       start_dbus_session =3D true;
> +                       break;
> +               case 'd':
> +                       start_dbus =3D true;
> +                       start_daemon =3D true;
> ++                      if (optarg) {
> ++                              /* Commas separate QEMU chardev options. =
*/
> ++                              if (strchr(optarg, ',')) {
> ++                                      fprintf(stderr, "Unexpected ',' i=
n
> "
> ++                                                      "daemon log path =
"
> ++                                                      "'%s'\n", optarg)=
;
> ++                                      return EXIT_FAILURE;
> ++                              }
> ++
> ++                              daemon_log_path =3D optarg;
> ++                              daemon_log =3D true;
> ++                      }
> ++
> +                       break;
> +               case 'l':
> +                       num_emulator =3D optarg ? atoi(optarg) : 1;
> +                       break;
> +               case 'm':
> +                       start_monitor =3D true;
> +                       break;
> +               case 'q':
> +@@ -2399,19 +2503,19 @@ int main(int argc, char *argv[])
> +               fprintf(stderr, "No kernel image found\n");
> +               return EXIT_FAILURE;
> +       }
> +
> +       kernel_image =3D kernel_path;
> +
> +       if (is_uml_kernel(kernel_image)) {
> +               if (num_devs || usb_dev || pcie_dev || qemu_binary ||
> +-                                                      qemu_host_cpu) {
> +-                      fprintf(stderr, "-u, -U, -P, -q and -H need QEMU,
> not "
> +-                                              "User Mode Linux\n");
> ++                  qemu_host_cpu || daemon_log) {
> ++                      fprintf(stderr, "-u, -U, -P, -q, -H and
> -d<log_path> "
> ++                                      "need QEMU, not User Mode
> Linux\n");
> +                       return EXIT_FAILURE;
> +               }
> +
> +               if (time_travel && !uml_has_time_travel()) {
> +                       if (time_travel > 0) {
> +                               fprintf(stderr, "%s has no time travel
> support "
> +
>  "(CONFIG_UML_TIME_TRAVEL_SUPPORT)\n",
> +                                       kernel_image);
> +--
> +2.34.1
> +
>
> ---
> base-commit: def7a72e6c33688619f567049194f6808b5849c8
> change-id: 20261221-bluez5-test-runner-arm64-279273179f52
>
> Best regards,
> --
> Zijun Hu <zijun.hu@oss.qualcomm.com>
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253544):
> https://lists.openembedded.org/g/openembedded-core/message/253544
> Mute This Topic: https://lists.openembedded.org/mt/122891598/1686489
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> alex.kanavin@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--000000000000af04ed06634a8195
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Does this need to be in oe-core? Why? It&#39;s a spec=
ific testing scenario that Yocto isn&#39;t using, and any downstream users =
can carry in a bbappend until new bluez is out.</div><div><br></div><div>Al=
ex</div></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">On Tue, 22 Dec 2026 at 02:43, Zijun Hu via op=
enembedded-core &lt;<a href=3D"http://zijun.hu">zijun.hu</a>=3D<a href=3D"m=
ailto:oss.qualcomm.com@lists.openembedded.org">oss.qualcomm.com@lists.opene=
mbedded.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex">To test BT in KVM on arm64 host with a clearer console, for exam=
ple:<br>
<br>
=C2=A0 btproxy -u<br>
=C2=A0 test-runner -u -d/dev/null -k /path/to/Image -- /usr/bin/bluetoothct=
l<br>
<br>
backport the following changes from the BlueZ repository:<br>
<br>
commit 8615375f6eed (&quot;tools/test-runner: Add arm64 support with QEMU&q=
uot;)<br>
commit 6cb0ee8817aa (&quot;tools/test-runner: Add optional log path to -d f=
or QEMU&quot;)<br>
<br>
Signed-off-by: Zijun Hu &lt;<a href=3D"mailto:zijun.hu@oss.qualcomm.com" ta=
rget=3D"_blank">zijun.hu@oss.qualcomm.com</a>&gt;<br>
---<br>
=C2=A0meta/recipes-connectivity/bluez5/bluez5.inc=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 |=C2=A0 =C2=A02 +<br>
=C2=A0...s-test-runner-Add-arm64-support-with-QEMU.patch | 293 ++++++++++++=
+<br>
=C2=A0...unner-Add-optional-log-path-to-d-for-QEMU.patch | 465 ++++++++++++=
+++++++++<br>
=C2=A03 files changed, 760 insertions(+)<br>
<br>
diff --git a/meta/recipes-connectivity/bluez5/bluez5.inc b/meta/recipes-con=
nectivity/bluez5/bluez5.inc<br>
index e5c4bb12537d..627a5408187d 100644<br>
--- a/meta/recipes-connectivity/bluez5/bluez5.inc<br>
+++ b/meta/recipes-connectivity/bluez5/bluez5.inc<br>
@@ -59,16 +59,18 @@ PACKAGECONFIG[mesh] =3D &quot;--enable-mesh --enable-ex=
ternal-ell,--disable-mesh, json-<br>
=C2=A0PACKAGECONFIG[btpclient] =3D &quot;--enable-btpclient --enable-extern=
al-ell,--disable-btpclient, ell&quot;<br>
=C2=A0PACKAGECONFIG[udev] =3D &quot;--enable-udev,--disable-udev,udev&quot;=
<br>
=C2=A0PACKAGECONFIG[manpages] =3D &quot;--enable-manpages,--disable-manpage=
s,python3-docutils-native&quot;<br>
<br>
=C2=A0SRC_URI =3D &quot;${KERNELORG_MIRROR}/linux/bluetooth/bluez-${PV}.tar=
.xz \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://init \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://run-ptest \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://0001-avdtp-Fix-use-after-f=
ree-in-connection_lost.patch \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://0001-tools-test-runner-Add=
-arm64-support-with-QEMU.patch \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://0002-tools-test-runner-Add=
-optional-log-path-to-d-for-QEMU.patch \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;<br>
=C2=A0S =3D &quot;${UNPACKDIR}/bluez-${PV}&quot;<br>
<br>
=C2=A0CVE_PRODUCT =3D &quot;bluez&quot;<br>
<br>
=C2=A0inherit autotools pkgconfig systemd update-rc.d ptest gobject-introsp=
ection-data<br>
<br>
=C2=A0EXTRA_OECONF =3D &quot;\<br>
diff --git a/meta/recipes-connectivity/bluez5/bluez5/0001-tools-test-runner=
-Add-arm64-support-with-QEMU.patch b/meta/recipes-connectivity/bluez5/bluez=
5/0001-tools-test-runner-Add-arm64-support-with-QEMU.patch<br>
new file mode 100644<br>
index 000000000000..883be67e4791<br>
--- /dev/null<br>
+++ b/meta/recipes-connectivity/bluez5/bluez5/0001-tools-test-runner-Add-ar=
m64-support-with-QEMU.patch<br>
@@ -0,0 +1,293 @@<br>
+From 8615375f6eede93db308bd530dcae3ca1093d693 Mon Sep 17 00:00:00 2001<br>
+From: Zijun Hu &lt;<a href=3D"mailto:zijun.hu@oss.qualcomm.com" target=3D"=
_blank">zijun.hu@oss.qualcomm.com</a>&gt;<br>
+Date: Thu, 3 Dec 2026 04:09:43 -0800<br>
+Subject: [PATCH] tools/test-runner: Add arm64 support with QEMU<br>
+<br>
+Add arm64 support by:<br>
+- Using qemu-system-aarch64 with the virt machine to boot an arm64<br>
+=C2=A0 guest kernel<br>
+- Passing -cpu max or host, as the default virt CPU is 32-bit<br>
+- Using earlycon and leaving out the x86-only options<br>
+- Warning when /dev/kvm is not accessible, as QEMU then falls back<br>
+=C2=A0 to TCG<br>
+- Documenting that test-runner must be built for an architecture<br>
+=C2=A0 compatible with both the host and the guest kernel<br>
+<br>
+Assisted-by: Claude:claude-opus-5-5<br>
+<br>
+Upstream-Status: Backport [<a href=3D"https://git.kernel.org/pub/scm/bluet=
ooth/bluez.git/commit/?id=3D8615375f6eede93db308bd530dcae3ca1093d693" rel=
=3D"noreferrer" target=3D"_blank">https://git.kernel.org/pub/scm/bluetooth/=
bluez.git/commit/?id=3D8615375f6eede93db308bd530dcae3ca1093d693</a>]<br>
+Signed-off-by: Zijun Hu &lt;<a href=3D"mailto:zijun.hu@oss.qualcomm.com" t=
arget=3D"_blank">zijun.hu@oss.qualcomm.com</a>&gt;<br>
+---<br>
+ doc/test-runner.rst | 18 ++++++++++-------<br>
+ tools/test-runner.c | 49 ++++++++++++++++++++++++++++++++++++++-------<br=
>
+ 2 files changed, 53 insertions(+), 14 deletions(-)<br>
+<br>
+diff --git a/doc/test-runner.rst b/doc/test-runner.rst<br>
+index b5876e4f5108..35dee021d8a0 100644<br>
+--- a/doc/test-runner.rst<br>
++++ b/doc/test-runner.rst<br>
+@@ -21,34 +21,38 @@ OPTIONS<br>
+ :-m/--monitor: Start btmon<br>
+ :-l/--emulator[=3Dnum]: Start btvirt<br>
+ :-A/-audio[=3Dpath]: Start audio server<br>
+ :-u/--unix[=3Dpath]: Provide serial device<br>
+ :-U/--usb=3D&lt;qemu_args&gt;: Provide USB device<br>
+ :-P/--pcie=3D&lt;qemu_args&gt;: Provide PCIe device<br>
+ :-q/--qemu=3D&lt;path&gt;: QEMU binary<br>
+ :-H/--qemu-host-cpu: Use host CPU (requires KVM support)<br>
+-:-k/--kernel=3D&lt;image&gt;: Kernel image (bzImage) or User Mode Linux b=
inary<br>
++:-k/--kernel=3D&lt;image&gt;: Kernel image or source tree path:<br>
++<br>
++=C2=A0 =C2=A0 | x86: bzImage or User Mode Linux binary<br>
++=C2=A0 =C2=A0 | arm64: Image, Image.gz, vmlinuz.efi, uImage<br>
+ :-F/--virtiofs[=3D&lt;path&gt;]: Path to virtiofsd, or no to disable virt=
io-fs<br>
+ :-T/--time-travel: Run a User Mode Linux kernel on simulated time, with<b=
r>
+=C2=A0 =C2=A0 =C2=A0btvirt as time travel calendar (default if the kernel =
supports it)<br>
+ :-R/--real-time: Run a User Mode Linux kernel on real time<br>
+ :-o/--option=3D&lt;opt&gt;: Additional argument passed to QEMU, or kernel=
<br>
+=C2=A0 =C2=A0 =C2=A0parameter with User Mode Linux<br>
+ :-h/--help: Show help options<br>
+ <br>
+ ARCHITECTURE<br>
+ =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<br>
+ <br>
+-**test-runner(1)** is both the launcher and the guest ``init``.=C2=A0 Whe=
n run<br>
+-normally it builds a QEMU command line and starts QEMU, replacing itself<=
br>
+-with it unless it has to stay around to clean up after a ``virtiofsd`` or=
<br>
+-a passed-through PCIe device.=C2=A0 The same binary is re-executed inside=
 the<br>
+-guest as PID 1, where it sets up the sandbox and runs the requested<br>
+-command::<br>
++**test-runner(1)** is both the launcher and the guest ``init``, so it mus=
t<br>
++be built for an architecture compatible with both the host and the guest<=
br>
++kernel, and fails otherwise.=C2=A0 When run normally it builds a QEMU com=
mand<br>
++line and starts QEMU, replacing itself with it unless it has to stay<br>
++around to clean up after a ``virtiofsd`` or a passed-through PCIe device.=
<br>
++The same binary is re-executed inside the guest as PID 1, where it sets<b=
r>
++up the sandbox and runs the requested command::<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0=E2=94=8C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=90<br>
+=C2=A0 =C2=A0 =C2=A0=E2=94=82 test-runner (launcher)=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0=E2=94=82<br>
+=C2=A0 =C2=A0 =C2=A0=E2=94=82=C2=A0 =C2=A0=E2=94=9C virtiofsd (optional)=
=C2=A0 =E2=86=90=E2=94=80=E2=94=80=E2=94=80 vhost-user =E2=94=80=E2=94=80=
=E2=94=80=E2=94=90=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=E2=94=82<br>
+=C2=A0 =C2=A0 =C2=A0=E2=94=82=C2=A0 =C2=A0=E2=94=94 qemu=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=E2=94=82=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0=E2=94=82<br>
+=C2=A0 =C2=A0 =C2=A0=E2=94=82=C2=A0 =C2=A0 =C2=A0 =E2=94=8C=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80 guest =E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=B4=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=90=C2=A0 =E2=94=82<br>
+=C2=A0 =C2=A0 =C2=A0=E2=94=82=C2=A0 =C2=A0 =C2=A0 =E2=94=82 kernel (bzImag=
e), init=3Dtest-runner=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=E2=94=82=C2=
=A0 =E2=94=82<br>
+=C2=A0 =C2=A0 =C2=A0=E2=94=82=C2=A0 =C2=A0 =C2=A0 =E2=94=82=C2=A0 =C2=A0=
=E2=94=9C prepare_sandbox()=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =E2=94=82=C2=A0 =E2=94=82<br>
+diff --git a/tools/test-runner.c b/tools/test-runner.c<br>
+index fcf9621c3505..3c3c21269984 100644<br>
+--- a/tools/test-runner.c<br>
++++ b/tools/test-runner.c<br>
+@@ -128,20 +128,25 @@ static void strv_cleanup(struct strv *s)<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt; s-&gt;i; ++i)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0free(s-&gt;strv[i])=
;<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0memset(s, 0, sizeof(*s));<br>
+ }<br>
+ <br>
+ static const char *qemu_table[] =3D {<br>
++#if defined(__aarch64__)<br>
++=C2=A0 =C2=A0 =C2=A0 &quot;qemu-system-aarch64&quot;,<br>
++=C2=A0 =C2=A0 =C2=A0 &quot;/usr/bin/qemu-system-aarch64&quot;,<br>
++#else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;qemu-system-x86_64&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;qemu-system-i386&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;/usr/bin/qemu-system-x86_64&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;/usr/bin/qemu-system-i386&quot;,<br>
++#endif<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0NULL<br>
+ };<br>
+ <br>
+ static const char *find_qemu(void)<br>
+ {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0int i;<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; qemu_table[i]; i++) {<br>
+@@ -150,21 +155,26 @@ static const char *find_qemu(void)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!stat(qemu_tabl=
e[i], &amp;st))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0return qemu_table[i];<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return NULL;<br>
+ }<br>
+ <br>
+ static const char *kernel_table[] =3D {<br>
++#if defined(__aarch64__)<br>
++=C2=A0 =C2=A0 =C2=A0 &quot;Image&quot;,<br>
++=C2=A0 =C2=A0 =C2=A0 &quot;arch/arm64/boot/Image&quot;,<br>
++#else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;bzImage&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;arch/x86/boot/bzImage&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;vmlinux&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;arch/x86/boot/vmlinux&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;linux&quot;,<br>
++#endif<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0NULL<br>
+ };<br>
+ <br>
+ /* A User Mode Linux kernel is an executable with the .uml.setup.init<br>
+=C2=A0 * section, through which it registers its command line options.<br>
+=C2=A0 */<br>
+ static bool is_uml_kernel(const char *path)<br>
+ {<br>
+@@ -420,16 +430,19 @@ static char *const qemu_envp[] =3D {<br>
+ <br>
+ static void check_virtualization(void)<br>
+ {<br>
+ #ifdef HAVE_GET_CPUID<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned int eax, ebx, ecx, edx;<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (__get_cpuid(1, &amp;eax, &amp;ebx, &amp;ecx=
, &amp;edx) &amp;&amp; (ecx &amp; (1 &lt;&lt; 5)))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0printf(&quot;Found =
support for Virtual Machine eXtensions\n&quot;);<br>
++#elif defined(__aarch64__)<br>
++=C2=A0 =C2=A0 =C2=A0 if (access(&quot;/dev/kvm&quot;, R_OK | W_OK) &lt; 0=
)<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fprintf(stderr, &quot;No=
 access to /dev/kvm, falling back to TCG\n&quot;);<br>
+ #endif<br>
+ }<br>
+ <br>
+ #define PCI_DEVICES_PATH &quot;/sys/bus/pci/devices&quot;<br>
+ <br>
+ static char pcie_bdf[16];<br>
+ static char pcie_driver[64];<br>
+ <br>
+@@ -894,16 +907,18 @@ static void qemu_signal(int sig)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (qemu_pid &gt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0kill(qemu_pid, sig)=
;<br>
+ }<br>
+ <br>
+ static int start_qemu(void)<br>
+ {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0char cwd[PATH_MAX/2], initcmd[PATH_MAX], testar=
gs[PATH_MAX];<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0const char *fscmdline;<br>
++=C2=A0 =C2=A0 =C2=A0 const char *earlycon;<br>
++=C2=A0 =C2=A0 =C2=A0 const char *noacpi;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0char cmdline[CMDLINE_MAX];<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0char *argv_strv[EXTRA_OPT_MAX + 64];<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct strv _cleanup_(strv_cleanup) argv =3D { =
argv_strv,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ARRAY_SIZE(argv_strv) };<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct rootfs _cleanup_(rootfs_cleanup) rootfs =
=3D {{0}};<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0int i, pos, status =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0pid_t pid;<br>
+ <br>
+@@ -933,54 +948,71 @@ static int start_qemu(void)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!virtiofsd)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fscmdline =3D &quot=
;rootfstype=3D9p &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;rootflags=3Dtrans=3Dvirtio,vers=
ion=3D9p2000.u&quot;;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fscmdline =3D &quot=
;rootfstype=3Dvirtiofs root=3D/dev/root&quot;;<br>
+ <br>
++#if defined(__aarch64__)<br>
++=C2=A0 =C2=A0 =C2=A0 earlycon =3D &quot;earlycon&quot;;<br>
++=C2=A0 =C2=A0 =C2=A0 noacpi =3D &quot;&quot;;<br>
++#else<br>
++=C2=A0 =C2=A0 =C2=A0 earlycon =3D &quot;earlyprintk=3Dserial&quot;;<br>
++=C2=A0 =C2=A0 =C2=A0 /* PCIe passthrough requires ACPI and APIC for devic=
e enumeration<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0* and MSI interrupts.<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
++=C2=A0 =C2=A0 =C2=A0 noacpi =3D pcie_dev ? &quot;&quot; : &quot;acpi=3Dof=
f pci=3Dnoacpi noapic&quot;;<br>
++#endif<br>
++<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0snprintf(cmdline, sizeof(cmdline),<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;console=3Dhvc0 earlyprintk=3Dserial &=
quot;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;console=3Dhvc0 %s &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;no_hash_pointers=3D1 %s %s quie=
t ro init=3D%s &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;TESTHOME=3D%s TESTDBUS=3D%u TES=
TDAEMON=3D%u &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;TESTDBUSSESSION=3D%u XDG_RUNTIM=
E_DIR=3D/run/user/0 &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;TESTMONITOR=3D%u TESTEMULATOR=
=3D%u TESTDEVS=3D%d &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;TESTAUTO=3D%u TESTAUDIO=3D&#39;=
%s&#39; TESTARGS=3D\&#39;%s\&#39;&quot;,<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 earlycon,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fscmdline,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* PCIe passthrough requires ACPI and APIC =
for<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* device enumeration and MSI interrup=
ts.<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pcie_dev ? &quot;&quot; : &quot;acpi=3Doff =
pci=3Dnoacpi noapic&quot;,<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 noacpi,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0initcmd, cwd, start_dbus, start_daemo=
n,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0start_dbus_session,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0start_monitor, num_emulator, num_devs=
,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0run_auto, audio_server ? audio_server=
 : &quot;&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0testargs);<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Make sure qemu_binary is not null */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!qemu_binary) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fprintf(stderr, &qu=
ot;No QEMU binary is set\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return EXIT_FAILURE=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;argv, &quot;%s&quot;, qemu_bin=
ary);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0strv_concat(&amp;argv, qemu_argv);<br>
+ <br>
++#if defined(__aarch64__)<br>
++=C2=A0 =C2=A0 =C2=A0 strv_append(&amp;argv, &quot;-machine&quot;);<br>
++=C2=A0 =C2=A0 =C2=A0 strv_append(&amp;argv, &quot;virt,gic-version=3Dmax,=
accel=3Dkvm:tcg&quot;);<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 strv_append(&amp;argv, &quot;-cpu&quot;);<br>
++=C2=A0 =C2=A0 =C2=A0 strv_append(&amp;argv, qemu_host_cpu ? &quot;host&qu=
ot; : &quot;max&quot;);<br>
++#else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Interrupt remapping is required to pass thro=
ugh a device using<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * MSI-X, which in turn needs the split irqchip=
.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;argv, &quot;-machine&quot;);<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;argv, &quot;type=3Dq35,accel=
=3Dkvm:tcg%s&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0pcie_dev ? &quot;,kernel-irqchip=3Dsplit&quot; : &quot;&quot;);<b=
r>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (qemu_host_cpu) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;-cpu&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;host&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
++#endif<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;argv, &quot;-kernel&quot;);<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;argv, &quot;%s&quot;, kernel_i=
mage);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;argv, &quot;-append&quot;);<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;argv, &quot;%s&quot;, cmdline)=
;<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0coverage_setup(&amp;argv, cwd);<br>
+ <br>
+@@ -994,18 +1026,20 @@ static int start_qemu(void)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (usb_dev) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;-device&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;qemu-xhci&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;-device&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;%s&quot;, usb_dev);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (pcie_dev) {<br>
++#if !defined(__aarch64__)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;-device&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;intel-iommu,intremap=3Don&quot;);<br>
++#endif<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;-device&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;%s&quot;, pcie_dev);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!rootfs_setup(&amp;rootfs, &amp;argv))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return EXIT_FAILURE=
;<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt; num_extra_opts; ++i)<br>
+@@ -2195,18 +2229,19 @@ static void usage(void)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-m, --monit=
or=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Start btmon\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-l, --emula=
tor[=3Dnum]=C2=A0 =C2=A0Start btvirt\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-A, --audio=
[=3Dpath]=C2=A0 =C2=A0 =C2=A0Start audio server\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-u, --unix[=
=3Dpath]=C2=A0 =C2=A0 =C2=A0 Provide serial device\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-U, --usb &=
lt;qemu_args&gt;=C2=A0 Provide USB device\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-P, --pcie =
&lt;qemu_args&gt; Provide PCIe device\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-q, --qemu =
&lt;path&gt;=C2=A0 =C2=A0 =C2=A0 QEMU binary\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-H, --qemu-=
host-cpu=C2=A0 =C2=A0 Use host CPU (requires KVM support)\n&quot;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;\t-k, --kernel &lt=
;image&gt;=C2=A0 =C2=A0Kernel bzImage, User Mode Linux\n&quot;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;\t=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0binary=
 or source tree path\n&quot;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;\t-k, --kernel &lt=
;image&gt;=C2=A0 =C2=A0Kernel image or source tree path,\n&quot;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;\t=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0x86: b=
zImage or User Mode Linux\n&quot;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;\t=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0arm64:=
 Image, Image.gz, vmlinuz.efi, uImage\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-F, --virti=
ofs[=3D&lt;path&gt;]=C2=A0 Virtiofsd path or &#39;no&#39;\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-T, --time-=
travel=C2=A0 =C2=A0 =C2=A0 Run User Mode Linux on simulated\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ti=
me, with btvirt as calendar\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(d=
efault if supported)\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-R, --real-=
time=C2=A0 =C2=A0 =C2=A0 =C2=A0 Run User Mode Linux on real time\n&quot;<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-o, --optio=
n &lt;opt&gt;=C2=A0 =C2=A0 =C2=A0Additional argument passed to QEMU,\n&quot=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0or=
 kernel parameter with User\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Mo=
de Linux\n&quot;<br>
+-- <br>
+2.34.1<br>
+<br>
diff --git a/meta/recipes-connectivity/bluez5/bluez5/0002-tools-test-runner=
-Add-optional-log-path-to-d-for-QEMU.patch b/meta/recipes-connectivity/blue=
z5/bluez5/0002-tools-test-runner-Add-optional-log-path-to-d-for-QEMU.patch<=
br>
new file mode 100644<br>
index 000000000000..14b627fa677e<br>
--- /dev/null<br>
+++ b/meta/recipes-connectivity/bluez5/bluez5/0002-tools-test-runner-Add-op=
tional-log-path-to-d-for-QEMU.patch<br>
@@ -0,0 +1,465 @@<br>
+From 6cb0ee8817aa643c4d8b3798f4e72b45286c5b4d Mon Sep 17 00:00:00 2001<br>
+From: Zijun Hu &lt;<a href=3D"mailto:zijun.hu@oss.qualcomm.com" target=3D"=
_blank">zijun.hu@oss.qualcomm.com</a>&gt;<br>
+Date: Thu, 17 Dec 2026 18:43:17 -0800<br>
+Subject: [PATCH] tools/test-runner: Add optional log path to -d for QEMU<b=
r>
+<br>
+Issue:<br>
+When running:<br>
+<br>
+=C2=A0 tools/test-runner -u -d -k /path/to/bzImage -- client/bluetoothctl<=
br>
+<br>
+bluetoothd debug level logs flood the console and bury the<br>
+bluetoothctl output the user is interested in. For example, this<br>
+causes difficulty finding a specific device in the scan results.<br>
+<br>
+Why:<br>
+test-runner always starts bluetoothd with &quot;--nodetach -d&quot;: -d<br=
>
+enables bluetoothd&#39;s debug level logs, and --nodetach sends them to<br=
>
+stderr on the console, where they mix with the bluetoothctl output.<br>
+<br>
+Fix by:<br>
+Make test-runner&#39;s -d take an optional log path, -d[log_path]. If<br>
+given, redirect bluetoothd&#39;s stdout and stderr to the host file<br>
+through a virtio-serial port.<br>
+<br>
+Plain -d keeps the current behavior. With QEMU, use -d&lt;log_path&gt; to<=
br>
+redirect the logs to a host file or -d/dev/null to discard them:<br>
+<br>
+=C2=A0 tools/test-runner -u -d/tmp/vm_btd.log -k /path/to/bzImage \<br>
+=C2=A0 =C2=A0 =C2=A0 -- client/bluetoothctl<br>
+<br>
+Advantages:<br>
+- Keeps the full bluetoothd logs for later analysis<br>
+<br>
+Assisted-by: Codex:gpt-5<br>
+<br>
+Upstream-Status: Backport [<a href=3D"https://git.kernel.org/pub/scm/bluet=
ooth/bluez.git/commit/?id=3D6cb0ee8817aa643c4d8b3798f4e72b45286c5b4d" rel=
=3D"noreferrer" target=3D"_blank">https://git.kernel.org/pub/scm/bluetooth/=
bluez.git/commit/?id=3D6cb0ee8817aa643c4d8b3798f4e72b45286c5b4d</a>]<br>
+Signed-off-by: Zijun Hu &lt;<a href=3D"mailto:zijun.hu@oss.qualcomm.com" t=
arget=3D"_blank">zijun.hu@oss.qualcomm.com</a>&gt;<br>
+---<br>
+ doc/test-runner.rst |=C2=A0 17 ++++++-<br>
+ tools/test-runner.c | 116 +++++++++++++++++++++++++++++++++++++++++---<br=
>
+ 2 files changed, 125 insertions(+), 8 deletions(-)<br>
+<br>
+diff --git a/doc/test-runner.rst b/doc/test-runner.rst<br>
+index 7ffcff72a2a5..4a6782dd5964 100644<br>
+--- a/doc/test-runner.rst<br>
++++ b/doc/test-runner.rst<br>
+@@ -12,17 +12,18 @@ it launches a virtual machine using qemu(1) with the h=
ost filesystem mounted<br>
+ read-only inside the guest.<br>
+ <br>
+ OPTIONS<br>
+ =3D=3D=3D=3D=3D=3D=3D<br>
+ <br>
+ :-a:--auto: Find tests and run them<br>
+ :-b/--dbus: Start D-Bus system daemon<br>
+ :-s/--dbus-session: Start D-Bus session daemon<br>
+-:-d/--daemon: Start bluetoothd<br>
++:-d/--daemon[=3Dlog_path]: Start bluetoothd, optionally save its logs<br>
++=C2=A0 =C2=A0 to a host file with QEMU<br>
+ :-m/--monitor: Start btmon<br>
+ :-l/--emulator[=3Dnum]: Start btvirt<br>
+ :-A/-audio[=3Dpath]: Start audio server<br>
+ :-u/--unix[=3Dpath]: Provide serial device<br>
+ :-U/--usb=3D&lt;qemu_args&gt;: Provide USB device<br>
+ :-P/--pcie=3D&lt;qemu_args&gt;: Provide PCIe device<br>
+ :-q/--qemu=3D&lt;path&gt;: QEMU binary<br>
+ :-H/--qemu-host-cpu: Use host CPU (requires KVM support)<br>
+@@ -150,17 +151,17 @@ When ``-k`` is a User Mode Linux (UML) binary, recog=
nized by its<br>
+ with the host filesystem mounted as root through hostfs, and powers it of=
f<br>
+ at the end since rebooting UML starts it again. The kernel needs<br>
+ ``CONFIG_HOSTFS``, and ``CONFIG_VIRTIO_UML`` for virtio devices.<br>
+ <br>
+ ``-o`` then adds kernel parameters, which is how UML attaches devices ser=
ved<br>
+ from the host, e.g. ``virtio_uml.device=3D&lt;socket&gt;:40`` for a virti=
o<br>
+ Bluetooth controller, or joins an external simulated clock with<br>
+ ``time-travel=3Dext:&lt;socket&gt;``. See `virtio.rst &lt;virtio.rst&gt;`=
_. ``-u``,<br>
+-``-U``, ``-P``, ``-q`` and ``-H`` need QEMU.<br>
++``-U``, ``-P``, ``-q``, ``-H`` and ``-d&lt;log_path&gt;`` need QEMU.<br>
+ <br>
+ If the kernel has ``CONFIG_UML_TIME_TRAVEL_SUPPORT``, test-runner starts<=
br>
+ **btvirt(1)** ``--time`` as time travel calendar and runs the guest on it=
s<br>
+ simulated clock: time only advances when the guest waits, so it skips idl=
e<br>
+ time and timeouts take no real time, while the guest sees the same timing=
s<br>
+ on every run. ``-R`` runs the guest on real time instead, and ``-T`` fail=
s if<br>
+ the kernel has no time travel support. A ``time-travel`` kernel parameter=
<br>
+ given with ``-o``, e.g. to join the calendar of other guests, replaces th=
e<br>
+@@ -360,16 +361,28 @@ Running bluetoothctl with emulated controller and au=
dio support<br>
+ Running shell with host controller using btproxy<br>
+ ------------------------------------------------<br>
+ <br>
+ .. code-block::<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0$ tools/btproxy -u [1]<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0$ tools/test-runner -u -d -k /pathto/bzImage --=
 /bin/bash [2]<br>
+ <br>
++Running bluetoothctl with a clearer console<br>
++--------------------------------------------<br>
++<br>
++To get a clearer bluetoothctl console, use ``-d&lt;log_path&gt;`` to redi=
rect<br>
++bluetoothd logs to a host file, or ``-d/dev/null`` to discard them:<br>
++<br>
++.. code-block::<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 $ tools/btproxy -u [1]<br>
++=C2=A0 =C2=A0 =C2=A0 $ tools/test-runner -u -d/tmp/vm_btd.log -k /path/to=
/bzImage \<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 -- client/bluetoothctl [=
2]<br>
++<br>
+ Running shell with host controller USB-passthrough<br>
+ --------------------------------------------------<br>
+ <br>
+ In addition the above kernel config option the following is required:<br>
+ <br>
+ .. code-block::<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0CONFIG_USB=3Dy<br>
+diff --git a/tools/test-runner.c b/tools/test-runner.c<br>
+index 1af9fa700d81..0fe5828cd461 100644<br>
+--- a/tools/test-runner.c<br>
++++ b/tools/test-runner.c<br>
+@@ -50,16 +50,20 @@<br>
+ #endif<br>
+ <br>
+ #define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))<br>
+ <br>
+ #define _cleanup_(f) __attribute__((cleanup(f)))<br>
+ <br>
+ #define CMDLINE_MAX (2048 * 10)<br>
+ #define EXTRA_OPT_MAX 64<br>
++#define DAEMON_LOG_VPORT_NAME &quot;bluetoothd.log&quot;<br>
++<br>
++static bool daemon_log;<br>
++static const char *daemon_log_path;<br>
+ <br>
+ static const char *own_binary;<br>
+ static char **test_argv;<br>
+ static int test_argc;<br>
+ <br>
+ static bool run_auto =3D false;<br>
+ static bool start_dbus =3D false;<br>
+ static bool start_dbus_session;<br>
+@@ -963,23 +967,25 @@ static int start_qemu(void)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0noacpi =3D pcie_dev ? &quot;&quot; : &quot;acpi=
=3Doff pci=3Dnoacpi noapic&quot;;<br>
+ #endif<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0snprintf(cmdline, sizeof(cmdline),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;console=3Dhvc0 %s &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;no_hash_pointers=3D1 %s %s quie=
t ro init=3D%s &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;TESTHOME=3D%s TESTDBUS=3D%u TES=
TDAEMON=3D%u &quot;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;DAEMONLOG=3D%u &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;TESTDBUSSESSION=3D%u XDG_RUNTIM=
E_DIR=3D/run/user/0 &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;TESTMONITOR=3D%u TESTEMULATOR=
=3D%u TESTDEVS=3D%d &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;TESTAUTO=3D%u TESTAUDIO=3D&#39;=
%s&#39; TESTARGS=3D\&#39;%s\&#39;&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0earlycon,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fscmdline,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0noacpi,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0initcmd, cwd, start_dbus, start_daemo=
n,<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 daemon_log,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0start_dbus_session,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0start_monitor, num_emulator, num_devs=
,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0run_auto, audio_server ? audio_server=
 : &quot;&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0testargs);<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Make sure qemu_binary is not null */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!qemu_binary) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fprintf(stderr, &qu=
ot;No QEMU binary is set\n&quot;);<br>
+@@ -1018,16 +1024,25 @@ static int start_qemu(void)<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt; num_devs; i++) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;-chardev&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;socket,path=3D%s,id=3Dbt%d&quot;, device_path, i);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;-device&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;virtconsole,chardev=3Dbt%d,name=3Dbt.%d&quot;, i, i);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
++=C2=A0 =C2=A0 =C2=A0 if (daemon_log) {<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 strv_append(&amp;argv, &=
quot;-chardev&quot;);<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 strv_append(&amp;argv, &=
quot;file,id=3Dbluetoothd-log,path=3D%s&quot;,<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 daemon_log_path);<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 strv_append(&amp;argv, &=
quot;-device&quot;);<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 strv_append(&amp;argv, &=
quot;virtserialport,chardev=3Dbluetoothd-log,&quot;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 &quot;name=3D&quot; DAEMON_LOG_VPORT_NAME);<br>
++=C2=A0 =C2=A0 =C2=A0 }<br>
++<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (usb_dev) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;-device&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;qemu-xhci&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;-device&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strv_append(&amp;ar=
gv, &quot;%s&quot;, usb_dev);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (pcie_dev) {<br>
+@@ -1575,16 +1590,65 @@ static pid_t start_dbus_daemon(bool session)<br>
+ static const char *daemon_table[] =3D {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;bluetoothd&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;src/bluetoothd&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;/usr/sbin/bluetoothd&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;/usr/libexec/bluetooth/bluetoothd&quot;,<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0NULL<br>
+ };<br>
+ <br>
++/* Find the virtio port by name */<br>
++static int open_vport_by_name(const char *port_name)<br>
++{<br>
++=C2=A0 =C2=A0 =C2=A0 /* Allow 32 bytes for the path and 256 for d_name. *=
/<br>
++=C2=A0 =C2=A0 =C2=A0 char name_path[32 + 256];<br>
++=C2=A0 =C2=A0 =C2=A0 ssize_t name_len, len;<br>
++=C2=A0 =C2=A0 =C2=A0 struct dirent *entry;<br>
++=C2=A0 =C2=A0 =C2=A0 int name_fd;<br>
++=C2=A0 =C2=A0 =C2=A0 DIR *dir;<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 dir =3D opendir(&quot;/sys/class/virtio-ports&quot;)=
;<br>
++=C2=A0 =C2=A0 =C2=A0 if (!dir)<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -1;<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 name_len =3D strlen(port_name);<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 while ((entry =3D readdir(dir))) {<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (strncmp(entry-&gt;d_=
name, &quot;vport&quot;, 5))<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 continue;<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 snprintf(name_path, size=
of(name_path),<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;/sys/class/virtio-ports/%s/name&quot;, entry-&gt;d_name);<b=
r>
++<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 name_fd =3D open(name_pa=
th, O_RDONLY);<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (name_fd &lt; 0)<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 continue;<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 len =3D read(name_fd, na=
me_path, sizeof(name_path));<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 close(name_fd);<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (len &lt; name_len)<b=
r>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 continue;<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (strncmp(name_path, p=
ort_name, name_len))<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 continue;<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 snprintf(name_path, size=
of(name_path), &quot;/dev/%s&quot;,<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0entry-&gt;d_name);<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 closedir(dir);<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return open(name_path, O=
_WRONLY);<br>
++=C2=A0 =C2=A0 =C2=A0 }<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 closedir(dir);<br>
++=C2=A0 =C2=A0 =C2=A0 errno =3D ENOENT;<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 return -1;<br>
++}<br>
++<br>
+ static pid_t start_bluetooth_daemon(const char *home)<br>
+ {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0const char *daemon =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0char *argv[6], *envp[2];<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0pid_t pid;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct stat st;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0int i;<br>
+ <br>
+@@ -1626,16 +1690,36 @@ static pid_t start_bluetooth_daemon(const char *ho=
me)<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0pid =3D fork();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (pid &lt; 0) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0perror(&quot;Failed=
 to fork new process&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (pid =3D=3D 0) {<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (daemon_log) {<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 int log_fd;<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 log_fd =3D open_vport_by_name(DAEMON_LOG_VPORT_NAME);<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 if (log_fd &lt; 0) {<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 perror(&quot;Failed to open daemon log vpor=
t&quot;);<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 _exit(EXIT_FAILURE);<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 }<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 if (dup2(log_fd, STDOUT_FILENO) &lt; 0 ||<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 dup2(log_fd, STDERR_FILENO) &lt; 0) {<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 perror(&quot;Failed to redirect daemon log&=
quot;);<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 _exit(EXIT_FAILURE);<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 }<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 if (log_fd !=3D STDOUT_FILENO &amp;&amp;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 log_fd !=3D STDERR_FILENO)<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 close(log_fd);<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
++<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0execve(argv[0], arg=
v, envp);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0exit(EXIT_SUCCESS);=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0printf(&quot;Bluetooth daemon process %d create=
d\n&quot;, pid);<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return pid;<br>
+ }<br>
+@@ -2112,16 +2196,17 @@ start_next:<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (serial_fd &gt;=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0close(serial_fd);<b=
r>
+ }<br>
+ <br>
+ static void run_tests(void)<br>
+ {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0char cmdline[CMDLINE_MAX], *ptr, *cmds, *home =
=3D NULL;<br>
++=C2=A0 =C2=A0 =C2=A0 char *testargs_key;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0FILE *fp;<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0fp =3D fopen(&quot;/proc/cmdline&quot;, &quot;r=
e&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!fp) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fprintf(stderr, &qu=
ot;Failed to open kernel command line\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+@@ -2134,16 +2219,17 @@ static void run_tests(void)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ptr =3D strstr(cmdline, &quot;TESTARGS=3D&quot;=
);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!ptr) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fprintf(stderr, &qu=
ot;No test command section found\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
++=C2=A0 =C2=A0 =C2=A0 testargs_key =3D ptr;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0cmds =3D ptr + 10;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ptr =3D strchr(cmds, &#39;\&#39;&#39;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!ptr) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fprintf(stderr, &qu=
ot;Malformed test command section\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0*ptr =3D &#39;\0&#39;;<br>
+@@ -2173,16 +2259,21 @@ static void run_tests(void)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ptr =3D strstr(cmdline, &quot;TESTDAEMON=3D1&qu=
ot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ptr) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0printf(&quot;blueto=
othd requested\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0start_daemon =3D tr=
ue;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
++=C2=A0 =C2=A0 =C2=A0 /* Ignore potential DAEMONLOG=3D1 in the test comman=
d */<br>
++=C2=A0 =C2=A0 =C2=A0 ptr =3D strstr(cmdline, &quot;DAEMONLOG=3D1&quot;);<=
br>
++=C2=A0 =C2=A0 =C2=A0 if (ptr &amp;&amp; ptr &lt; testargs_key)<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 daemon_log =3D true;<br>
++<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ptr =3D strstr(cmdline, &quot;TESTMONITOR=3D1&q=
uot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ptr) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0printf(&quot;Monito=
r requested\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0start_monitor =3D t=
rue;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ptr =3D strstr(cmdline, &quot;TESTEMULATOR=3D&q=
uot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ptr) {<br>
+@@ -2220,17 +2311,17 @@ static void usage(void)<br>
+ {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0printf(&quot;test-runner - Automated test execu=
tion utility\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;Usage:\n&quot=
;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0printf(&quot;\ttest-runner [options] [--] &lt;c=
ommand&gt; [args]\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0printf(&quot;Options:\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-a, --all,-=
-auto=C2=A0 =C2=A0 =C2=A0 =C2=A0Find tests and run them\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-b, --dbus=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Start D-Bus system daemon\n=
&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-s, --dbus-=
session=C2=A0 =C2=A0 =C2=A0Start D-Bus session daemon\n&quot;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;\t-d, --daemon=C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Start bluetoothd\n&quot;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;\t-d, --daemon[=3D=
log_path] Start bluetoothd and log to a host file\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-m, --monit=
or=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Start btmon\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-l, --emula=
tor[=3Dnum]=C2=A0 =C2=A0Start btvirt\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-A, --audio=
[=3Dpath]=C2=A0 =C2=A0 =C2=A0Start audio server\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-u, --unix[=
=3Dpath]=C2=A0 =C2=A0 =C2=A0 Provide serial device\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-U, --usb &=
lt;qemu_args&gt;=C2=A0 Provide USB device\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-P, --pcie =
&lt;qemu_args&gt; Provide PCIe device\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-q, --qemu =
&lt;path&gt;=C2=A0 =C2=A0 =C2=A0 QEMU binary\n&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\t-H, --qemu-=
host-cpu=C2=A0 =C2=A0 Use host CPU (requires KVM support)\n&quot;<br>
+@@ -2249,17 +2340,17 @@ static void usage(void)<br>
+ }<br>
+ <br>
+ static const struct option main_options[] =3D {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{ &quot;all&quot;,=C2=A0 =C2=A0 =C2=A0no_argume=
nt,=C2=A0 =C2=A0 =C2=A0 =C2=A0NULL, &#39;a&#39; },<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{ &quot;auto&quot;,=C2=A0 =C2=A0 no_argument,=
=C2=A0 =C2=A0 =C2=A0 =C2=A0NULL, &#39;a&#39; },<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{ &quot;dbus&quot;,=C2=A0 =C2=A0 no_argument,=
=C2=A0 =C2=A0 =C2=A0 =C2=A0NULL, &#39;b&#39; },<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{ &quot;dbus-session&quot;, no_argument,=C2=A0 =
NULL, &#39;s&#39; },<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{ &quot;unix&quot;,=C2=A0 =C2=A0 optional_argum=
ent, NULL, &#39;u&#39; },<br>
+-=C2=A0 =C2=A0 =C2=A0 { &quot;daemon&quot;,=C2=A0 no_argument,=C2=A0 =C2=
=A0 =C2=A0 =C2=A0NULL, &#39;d&#39; },<br>
++=C2=A0 =C2=A0 =C2=A0 { &quot;daemon&quot;,=C2=A0 optional_argument, NULL,=
 &#39;d&#39; },<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{ &quot;emulator&quot;, no_argument,=C2=A0 =C2=
=A0 =C2=A0 NULL, &#39;l&#39; },<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{ &quot;monitor&quot;, no_argument,=C2=A0 =C2=
=A0 =C2=A0 =C2=A0NULL, &#39;m&#39; },<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{ &quot;qemu&quot;,=C2=A0 =C2=A0 required_argum=
ent, NULL, &#39;q&#39; },<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{ &quot;qemu-host-cpu&quot;, no_argument, NULL,=
 &#39;H&#39; },<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{ &quot;kernel&quot;,=C2=A0 required_argument, =
NULL, &#39;k&#39; },<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{ &quot;audio&quot;,=C2=A0 =C2=A0optional_argum=
ent, NULL, &#39;A&#39; },<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{ &quot;usb&quot;,=C2=A0 =C2=A0 =C2=A0required_=
argument, NULL, &#39;U&#39; },<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{ &quot;pcie&quot;,=C2=A0 =C2=A0 required_argum=
ent, NULL, &#39;P&#39; },<br>
+@@ -2290,17 +2381,17 @@ int main(int argc, char *argv[])<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0reboot(RB_AUTOBOOT);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return EXIT_SUCCESS=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0for (;;) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int opt;<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0opt =3D getopt_long=
(argc, argv,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;au::bdsl::mq:Hk:A::U:P:o:F::TRvh&quot=
;,<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;au::bd::sl::mq:Hk:A::U:P:o:F::TRvh&qu=
ot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0main_options, NULL);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (opt &lt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0break;<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0switch (opt) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case &#39;a&#39;:<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0run_auto =3D true;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0break;<br>
+@@ -2313,16 +2404,29 @@ int main(int argc, char *argv[])<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0start_dbus =3D true;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case &#39;s&#39;:<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0start_dbus_session =3D true;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case &#39;d&#39;:<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0start_dbus =3D true;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0start_daemon =3D true;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 if (optarg) {<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Commas separate QEMU chardev options. */=
<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (strchr(optarg, &#39;,&#39;)) {<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fprintf(stderr,=
 &quot;Unexpected &#39;,&#39; in &quot;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;daemon log path &quot;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;&#39;%s&#39;\n&quot;, optar=
g);<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return EXIT_FAI=
LURE;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 daemon_log_path =3D optarg;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 daemon_log =3D true;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 }<br>
++<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case &#39;l&#39;:<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0num_emulator =3D optarg ? atoi(optarg) : 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case &#39;m&#39;:<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0start_monitor =3D true;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case &#39;q&#39;:<b=
r>
+@@ -2399,19 +2503,19 @@ int main(int argc, char *argv[])<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fprintf(stderr, &qu=
ot;No kernel image found\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return EXIT_FAILURE=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0kernel_image =3D kernel_path;<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (is_uml_kernel(kernel_image)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (num_devs || usb=
_dev || pcie_dev || qemu_binary ||<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu_host_cpu) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 fprintf(stderr, &quot;-u, -U, -P, -q and -H need QEMU, not &quot;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 &quot;User Mode Linux\n&quot;);<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 qemu_host_=
cpu || daemon_log) {<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 fprintf(stderr, &quot;-u, -U, -P, -q, -H and -d&lt;log_path&gt; &quot;<=
br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;need QEMU=
, not User Mode Linux\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0return EXIT_FAILURE;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (time_travel &am=
p;&amp; !uml_has_time_travel()) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0if (time_travel &gt; 0) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fprintf(stderr, &quot;%s has no time =
travel support &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;(CO=
NFIG_UML_TIME_TRAVEL_SUPPORT)\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0kernel_im=
age);<br>
+-- <br>
+2.34.1<br>
+<br>
<br>
---<br>
base-commit: def7a72e6c33688619f567049194f6808b5849c8<br>
change-id: 20261221-bluez5-test-runner-arm64-279273179f52<br>
<br>
Best regards,<br>
--=C2=A0 <br>
Zijun Hu &lt;<a href=3D"mailto:zijun.hu@oss.qualcomm.com" target=3D"_blank"=
>zijun.hu@oss.qualcomm.com</a>&gt;<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#253544): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/253544" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/253544</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122891598/168=
6489" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122891598/1686489</a><br>
Group Owner: <a href=3D"mailto:openembedded-core%2Bowner@lists.openembedded=
.org" target=3D"_blank">openembedded-core+owner@lists.openembedded.org</a><=
br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-core/=
unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/=
g/openembedded-core/unsub</a> [<a href=3D"mailto:alex.kanavin@gmail.com" ta=
rget=3D"_blank">alex.kanavin@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div>

--000000000000af04ed06634a8195--
