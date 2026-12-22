Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.64364.1797903823088000017
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 17:43:43 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@qualcomm.com header.s=qcppdkim1 header.b=fnvgNa3W;
 dkim=fail reason="dkim: body hash did not verify" header.i=@oss.qualcomm.com header.s=google header.b=VSQrvg0A;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: zijun.hu@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0k9XG3663847
	for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 01:43:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=HkUTNK0+1X0MkMTGHeFUXg
	0WgZX5SLh/I8uKKB4awY0=; b=fnvgNa3WOxPEM3ER53gSapegzBPsjM0wxP5tB1
	hQQS1N1LHgRHKKVcaLpXlmEqY9sOvhnmzsR+lUSuYOWgjZCfetiLgYrzwgwzEHEy
	b4wxnEp22tdfeU0W9z55T5mGFrkpLFUyTLVTZFwhU8t4EhL3FZXzMa/Uc8iTsUZy
	5uzLaOOxuG5h21wVmt+tMOlLYkDrXozT1shwkLh+RCpcITPJKMBuLAp77aW+tsp5
	EjUiHoBsB8fcbdpOe4c+fgUYn/FEnQBHKHXha/cRaRu7l+X5xP8JreiTCKKwlPON
	7TsTR+IELOyNPbjQ+oQlFdUG4qjdgAmcJ2lQWssjNrDalaIA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xk84f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 01:43:41 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-313c7315becso25604eec.2
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 17:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797903820; x=1798508620; darn=lists.openembedded.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HkUTNK0+1X0MkMTGHeFUXg0WgZX5SLh/I8uKKB4awY0=;
        b=VSQrvg0AhEcPXdIpj+FErYIVY4WamqgplUT+wGdLL+sWDgkHDnJE80Hy5dRNvywHQ+
         2jWuO3BRCUDwcbvlTxNI5gnwQ6QZAZqe2DNa7/pXf80d8CMkUXWb+D5J6qnk5Kj0Jnov
         6Biwp3nf+w+EzYfQZ26MChqC05tF3XpZC+gT+V+GWedGvg/Lh39ioG0+xCQimdNKBp2e
         Lw0BtTDIubian0PF74qx4y7wXg6N00sfB7bAjjnMAI222uvnfM7gYGb+rIFglExa7iwH
         SUP+sXfhSlu8CYOdMRb43Qc/grSMDS/1kkqPwuPbHhIbg/H88th3DXkbG4bo/NsN4bzI
         2lkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797903820; x=1798508620;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HkUTNK0+1X0MkMTGHeFUXg0WgZX5SLh/I8uKKB4awY0=;
        b=naJ25FPWgRzAcOOPIiFra3/sByDeSibB8UqM540tK4TeMYo1rPPDXL9jMVhOaqtEng
         zgMYztahlEwivmWEF722atXmiYb1S0I5K6hQKcIY/IhP2Ta97Xt1HiBS+Xwh+2xAKqKm
         BoBbeoEB9a+kXNLVPLto0oDWoI3WjnJgeOOF9d4X41nlqCb2NVRwkx9rqUF1rwJE8+NA
         7vgIOdXpEoqte1AvT2gnX20qVxsPy4fTVeW2c+sQePFc/Z/rHV965w2uCNDGycy+L+H4
         hVLhTNBKNVxtYSmzmo2B/lwMrkQAzBqbSWGkBdSglKm6jGhjIoJ8a9yoh4ltz7mNGssE
         AoLA==
X-Gm-Message-State: AB4q+uF4kXMQ/xqMYMn/1CglvSemQ0pYkgyQXJW3H8cZNH+9hQ7LtfTu
	jR6nffLIY6VOk/zn47gWEwpYpoCEaXi48vsqT9ZqiSRdw3mHZLtwIfsJbENuzhFgTrHWbuAWJIR
	mrlCmU2nOvhHBdAZUkLagkhWaMaNjXoAGOC9P1WVovWxANlpk4QS9a7lCYL6peKbGjUthxan+ek
	DUjWGhDhY=
X-Gm-Gg: AZFdTZe48LG/SmwjAB5gE7BdkOTr4aj5Tu59kXRQVhKseVhyADrGnW6wLb0BcMfLUQs
	o5HMHj8x1+a3DZIjdTKHkTz7AYkjsuKc+F4l8mqM/M8dppnouTKtlhKmDfrh83skq6jDwGXHAB3
	dyIn863v1syBi3DcRSkgjrxWskPCIlV7agW05j9200S4loPsTnZqn5Zya6hdY0b2ToB2B0uMhQd
	RppAnS38ehNmn1k7ePTAkUp9kaUkRZ/JCoKnMFeGouqo+tkSfxGEXjNOu+tUGwqRww7r73sXEve
	1D2xHPFm5cBni2WBA8d5FOB3T9Y8URdKoOhx1PFbZOWvRyhkJAYKF0WcaHki1UzkUWyBtb9XCgC
	cYY2PMWJY0rAj78sGF1CmUS9CdGsv3vWA2B8qLgn00BD0qDa2H7Pt1DUFy1brW0PoT0D1SScncw
	B2XdX7NzV7hx4ZIYv4FFoIV+19OJc8uw0=
X-Received: by 2002:a05:7300:4349:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-38b181d06b8mr832525eec.1.1797903819948;
        Mon, 21 Dec 2026 17:43:39 -0800 (PST)
X-Received: by 2002:a05:7300:4349:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-38b181d06b8mr832462eec.1.1797903819093;
        Mon, 21 Dec 2026 17:43:39 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a39374bsm28950464eec.25.2026.12.21.17.43.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:43:38 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 17:43:34 -0800
Subject: [PATCH] bluez5: backport test-runner arm64 support
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-bluez5-test-runner-arm64-v1-1-b7bcb5ca4bd7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMXVKWsC/yXMQQ6CQAxA0auQrm3CVGCCVzEuAAvU6GjaGWMg3
 J1Rl2/x/wrGKmxwKlZQfovJM2S4QwHD3IWJUa7ZQCU1jshhf0+81BjZImoKgRU7fTQVkm/JH51
 vx5og5y/lUT6/9fnyt6X+xkP8/mDbdsm93Vp8AAAA
X-Change-ID: 20261221-bluez5-test-runner-arm64-279273179f52
To: openembedded-core@lists.openembedded.org
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b29d5cd cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9vOCcN6cuBZZ316KTKkA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: _IA9vC4JMU5p_WUVTO53hEGvedHqi_Sx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfX9MdcVm67IxhU
 i8LTDvrTvFfg7x4nUtZ4eRANzo7HN5G6IKHAnbHQI6HJvdXjDJm+JlLCO91SYLdm30kAa0Oi5o+
 jANN2TD+l2jlRAJfsFr7T8osrSKGI9lvEkB/sWfzxdnOvztRZNPL88vAsrBdDnbrEnowvkDRbnX
 yUerWRKQEJx/fUlT5y79Y16I5m1QhMNy8KByQCNFgkvG8q3mUFblFgnbHWtVCib32kYJWPWttFA
 Y/gndzgREWZEXxQK0UN7yd8fci18eOZJSWa7DK6t4pXiDTtLf7EKBxg0pHyMHdR4rr13NjHwSNU
 2o5j+tt1VOX7EKWIGs7n6U4uTdmANDz40QEzbATL9qjhjM4V5O5TeiPN31OJwQX3t93GdttpjsT
 ww+ek3m6qvlMHTxDB9DK+Se8OFbe5ClcCJoGO3KpI+wUvvw/b9+ors7lSTuf7v8+7JMbsk1vRf5
 /kzUs6BkMDv588idqRQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfX4kcQtHmlOyWp
 6QVKV0XVeEZuoWUzyeOsyrxDInhSHggTL73YYCH1W50XMIZwI4s6+5fsuwh/MwSj+wWg6NE4bn1
 Y7zEMPjoLAOw0vhwnpqY2Rxv4/9mQXg=
X-Proofpoint-GUID: _IA9vC4JMU5p_WUVTO53hEGvedHqi_Sx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220006
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0031df01.pphosted.com id 6BM0k9XG3663847
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 01:43:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253544

To test BT in KVM on arm64 host with a clearer console, for example:

  btproxy -u
  test-runner -u -d/dev/null -k /path/to/Image -- /usr/bin/bluetoothctl

backport the following changes from the BlueZ repository:

commit 8615375f6eed ("tools/test-runner: Add arm64 support with QEMU")
commit 6cb0ee8817aa ("tools/test-runner: Add optional log path to -d for =
QEMU")

Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 meta/recipes-connectivity/bluez5/bluez5.inc        |   2 +
 ...s-test-runner-Add-arm64-support-with-QEMU.patch | 293 +++++++++++++
 ...unner-Add-optional-log-path-to-d-for-QEMU.patch | 465 +++++++++++++++=
++++++
 3 files changed, 760 insertions(+)

diff --git a/meta/recipes-connectivity/bluez5/bluez5.inc b/meta/recipes-c=
onnectivity/bluez5/bluez5.inc
index e5c4bb12537d..627a5408187d 100644
--- a/meta/recipes-connectivity/bluez5/bluez5.inc
+++ b/meta/recipes-connectivity/bluez5/bluez5.inc
@@ -59,16 +59,18 @@ PACKAGECONFIG[mesh] =3D "--enable-mesh --enable-exter=
nal-ell,--disable-mesh, json-
 PACKAGECONFIG[btpclient] =3D "--enable-btpclient --enable-external-ell,-=
-disable-btpclient, ell"
 PACKAGECONFIG[udev] =3D "--enable-udev,--disable-udev,udev"
 PACKAGECONFIG[manpages] =3D "--enable-manpages,--disable-manpages,python=
3-docutils-native"
=20
 SRC_URI =3D "${KERNELORG_MIRROR}/linux/bluetooth/bluez-${PV}.tar.xz \
            file://init \
            file://run-ptest \
            file://0001-avdtp-Fix-use-after-free-in-connection_lost.patch=
 \
+           file://0001-tools-test-runner-Add-arm64-support-with-QEMU.pat=
ch \
+           file://0002-tools-test-runner-Add-optional-log-path-to-d-for-=
QEMU.patch \
            "
 S =3D "${UNPACKDIR}/bluez-${PV}"
=20
 CVE_PRODUCT =3D "bluez"
=20
 inherit autotools pkgconfig systemd update-rc.d ptest gobject-introspect=
ion-data
=20
 EXTRA_OECONF =3D "\
diff --git a/meta/recipes-connectivity/bluez5/bluez5/0001-tools-test-runn=
er-Add-arm64-support-with-QEMU.patch b/meta/recipes-connectivity/bluez5/b=
luez5/0001-tools-test-runner-Add-arm64-support-with-QEMU.patch
new file mode 100644
index 000000000000..883be67e4791
--- /dev/null
+++ b/meta/recipes-connectivity/bluez5/bluez5/0001-tools-test-runner-Add-=
arm64-support-with-QEMU.patch
@@ -0,0 +1,293 @@
+From 8615375f6eede93db308bd530dcae3ca1093d693 Mon Sep 17 00:00:00 2001
+From: Zijun Hu <zijun.hu@oss.qualcomm.com>
+Date: Thu, 3 Dec 2026 04:09:43 -0800
+Subject: [PATCH] tools/test-runner: Add arm64 support with QEMU
+
+Add arm64 support by:
+- Using qemu-system-aarch64 with the virt machine to boot an arm64
+  guest kernel
+- Passing -cpu max or host, as the default virt CPU is 32-bit
+- Using earlycon and leaving out the x86-only options
+- Warning when /dev/kvm is not accessible, as QEMU then falls back
+  to TCG
+- Documenting that test-runner must be built for an architecture
+  compatible with both the host and the guest kernel
+
+Assisted-by: Claude:claude-opus-5-5
+
+Upstream-Status: Backport [https://git.kernel.org/pub/scm/bluetooth/blue=
z.git/commit/?id=3D8615375f6eede93db308bd530dcae3ca1093d693]
+Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
+---
+ doc/test-runner.rst | 18 ++++++++++-------
+ tools/test-runner.c | 49 ++++++++++++++++++++++++++++++++++++++-------
+ 2 files changed, 53 insertions(+), 14 deletions(-)
+
+diff --git a/doc/test-runner.rst b/doc/test-runner.rst
+index b5876e4f5108..35dee021d8a0 100644
+--- a/doc/test-runner.rst
++++ b/doc/test-runner.rst
+@@ -21,34 +21,38 @@ OPTIONS
+ :-m/--monitor: Start btmon
+ :-l/--emulator[=3Dnum]: Start btvirt
+ :-A/-audio[=3Dpath]: Start audio server
+ :-u/--unix[=3Dpath]: Provide serial device
+ :-U/--usb=3D<qemu_args>: Provide USB device
+ :-P/--pcie=3D<qemu_args>: Provide PCIe device
+ :-q/--qemu=3D<path>: QEMU binary
+ :-H/--qemu-host-cpu: Use host CPU (requires KVM support)
+-:-k/--kernel=3D<image>: Kernel image (bzImage) or User Mode Linux binar=
y
++:-k/--kernel=3D<image>: Kernel image or source tree path:
++
++    | x86: bzImage or User Mode Linux binary
++    | arm64: Image, Image.gz, vmlinuz.efi, uImage
+ :-F/--virtiofs[=3D<path>]: Path to virtiofsd, or no to disable virtio-f=
s
+ :-T/--time-travel: Run a User Mode Linux kernel on simulated time, with
+     btvirt as time travel calendar (default if the kernel supports it)
+ :-R/--real-time: Run a User Mode Linux kernel on real time
+ :-o/--option=3D<opt>: Additional argument passed to QEMU, or kernel
+     parameter with User Mode Linux
+ :-h/--help: Show help options
+=20
+ ARCHITECTURE
+ =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+=20
+-**test-runner(1)** is both the launcher and the guest ``init``.  When r=
un
+-normally it builds a QEMU command line and starts QEMU, replacing itsel=
f
+-with it unless it has to stay around to clean up after a ``virtiofsd`` =
or
+-a passed-through PCIe device.  The same binary is re-executed inside th=
e
+-guest as PID 1, where it sets up the sandbox and runs the requested
+-command::
++**test-runner(1)** is both the launcher and the guest ``init``, so it m=
ust
++be built for an architecture compatible with both the host and the gues=
t
++kernel, and fails otherwise.  When run normally it builds a QEMU comman=
d
++line and starts QEMU, replacing itself with it unless it has to stay
++around to clean up after a ``virtiofsd`` or a passed-through PCIe devic=
e.
++The same binary is re-executed inside the guest as PID 1, where it sets
++up the sandbox and runs the requested command::
+=20
+     =E2=94=8C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=90
+     =E2=94=82 test-runner (launcher)                                 =E2=
=94=82
+     =E2=94=82   =E2=94=9C virtiofsd (optional)  =E2=86=90=E2=94=80=E2=94=
=80=E2=94=80 vhost-user =E2=94=80=E2=94=80=E2=94=80=E2=94=90         =E2=94=
=82
+     =E2=94=82   =E2=94=94 qemu                                     =E2=94=
=82         =E2=94=82
+     =E2=94=82      =E2=94=8C=E2=94=80=E2=94=80=E2=94=80=E2=94=80 guest =
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=B4=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=90  =E2=94=82
+     =E2=94=82      =E2=94=82 kernel (bzImage), init=3Dtest-runner      =
     =E2=94=82  =E2=94=82
+     =E2=94=82      =E2=94=82   =E2=94=9C prepare_sandbox()             =
           =E2=94=82  =E2=94=82
+diff --git a/tools/test-runner.c b/tools/test-runner.c
+index fcf9621c3505..3c3c21269984 100644
+--- a/tools/test-runner.c
++++ b/tools/test-runner.c
+@@ -128,20 +128,25 @@ static void strv_cleanup(struct strv *s)
+=20
+ 	for (i =3D 0; i < s->i; ++i)
+ 		free(s->strv[i]);
+=20
+ 	memset(s, 0, sizeof(*s));
+ }
+=20
+ static const char *qemu_table[] =3D {
++#if defined(__aarch64__)
++	"qemu-system-aarch64",
++	"/usr/bin/qemu-system-aarch64",
++#else
+ 	"qemu-system-x86_64",
+ 	"qemu-system-i386",
+ 	"/usr/bin/qemu-system-x86_64",
+ 	"/usr/bin/qemu-system-i386",
++#endif
+ 	NULL
+ };
+=20
+ static const char *find_qemu(void)
+ {
+ 	int i;
+=20
+ 	for (i =3D 0; qemu_table[i]; i++) {
+@@ -150,21 +155,26 @@ static const char *find_qemu(void)
+ 		if (!stat(qemu_table[i], &st))
+ 			return qemu_table[i];
+ 	}
+=20
+ 	return NULL;
+ }
+=20
+ static const char *kernel_table[] =3D {
++#if defined(__aarch64__)
++	"Image",
++	"arch/arm64/boot/Image",
++#else
+ 	"bzImage",
+ 	"arch/x86/boot/bzImage",
+ 	"vmlinux",
+ 	"arch/x86/boot/vmlinux",
+ 	"linux",
++#endif
+ 	NULL
+ };
+=20
+ /* A User Mode Linux kernel is an executable with the .uml.setup.init
+  * section, through which it registers its command line options.
+  */
+ static bool is_uml_kernel(const char *path)
+ {
+@@ -420,16 +430,19 @@ static char *const qemu_envp[] =3D {
+=20
+ static void check_virtualization(void)
+ {
+ #ifdef HAVE_GET_CPUID
+ 	unsigned int eax, ebx, ecx, edx;
+=20
+ 	if (__get_cpuid(1, &eax, &ebx, &ecx, &edx) && (ecx & (1 << 5)))
+ 		printf("Found support for Virtual Machine eXtensions\n");
++#elif defined(__aarch64__)
++	if (access("/dev/kvm", R_OK | W_OK) < 0)
++		fprintf(stderr, "No access to /dev/kvm, falling back to TCG\n");
+ #endif
+ }
+=20
+ #define PCI_DEVICES_PATH "/sys/bus/pci/devices"
+=20
+ static char pcie_bdf[16];
+ static char pcie_driver[64];
+=20
+@@ -894,16 +907,18 @@ static void qemu_signal(int sig)
+ 	if (qemu_pid > 0)
+ 		kill(qemu_pid, sig);
+ }
+=20
+ static int start_qemu(void)
+ {
+ 	char cwd[PATH_MAX/2], initcmd[PATH_MAX], testargs[PATH_MAX];
+ 	const char *fscmdline;
++	const char *earlycon;
++	const char *noacpi;
+ 	char cmdline[CMDLINE_MAX];
+ 	char *argv_strv[EXTRA_OPT_MAX + 64];
+ 	struct strv _cleanup_(strv_cleanup) argv =3D { argv_strv,
+ 							ARRAY_SIZE(argv_strv) };
+ 	struct rootfs _cleanup_(rootfs_cleanup) rootfs =3D {{0}};
+ 	int i, pos, status =3D 0;
+ 	pid_t pid;
+=20
+@@ -933,54 +948,71 @@ static int start_qemu(void)
+ 	}
+=20
+ 	if (!virtiofsd)
+ 		fscmdline =3D "rootfstype=3D9p "
+ 				"rootflags=3Dtrans=3Dvirtio,version=3D9p2000.u";
+ 	else
+ 		fscmdline =3D "rootfstype=3Dvirtiofs root=3D/dev/root";
+=20
++#if defined(__aarch64__)
++	earlycon =3D "earlycon";
++	noacpi =3D "";
++#else
++	earlycon =3D "earlyprintk=3Dserial";
++	/* PCIe passthrough requires ACPI and APIC for device enumeration
++	 * and MSI interrupts.
++	 */
++	noacpi =3D pcie_dev ? "" : "acpi=3Doff pci=3Dnoacpi noapic";
++#endif
++
+ 	snprintf(cmdline, sizeof(cmdline),
+-				"console=3Dhvc0 earlyprintk=3Dserial "
++				"console=3Dhvc0 %s "
+ 				"no_hash_pointers=3D1 %s %s quiet ro init=3D%s "
+ 				"TESTHOME=3D%s TESTDBUS=3D%u TESTDAEMON=3D%u "
+ 				"TESTDBUSSESSION=3D%u XDG_RUNTIME_DIR=3D/run/user/0 "
+ 				"TESTMONITOR=3D%u TESTEMULATOR=3D%u TESTDEVS=3D%d "
+ 				"TESTAUTO=3D%u TESTAUDIO=3D'%s' TESTARGS=3D\'%s\'",
++				earlycon,
+ 				fscmdline,
+-				/* PCIe passthrough requires ACPI and APIC for
+-				 * device enumeration and MSI interrupts.
+-				 */
+-				pcie_dev ? "" : "acpi=3Doff pci=3Dnoacpi noapic",
++				noacpi,
+ 				initcmd, cwd, start_dbus, start_daemon,
+ 				start_dbus_session,
+ 				start_monitor, num_emulator, num_devs,
+ 				run_auto, audio_server ? audio_server : "",
+ 				testargs);
+=20
+ 	/* Make sure qemu_binary is not null */
+ 	if (!qemu_binary) {
+ 		fprintf(stderr, "No QEMU binary is set\n");
+ 		return EXIT_FAILURE;
+ 	}
+=20
+ 	strv_append(&argv, "%s", qemu_binary);
+ 	strv_concat(&argv, qemu_argv);
+=20
++#if defined(__aarch64__)
++	strv_append(&argv, "-machine");
++	strv_append(&argv, "virt,gic-version=3Dmax,accel=3Dkvm:tcg");
++
++	strv_append(&argv, "-cpu");
++	strv_append(&argv, qemu_host_cpu ? "host" : "max");
++#else
+ 	/* Interrupt remapping is required to pass through a device using
+ 	 * MSI-X, which in turn needs the split irqchip.
+ 	 */
+ 	strv_append(&argv, "-machine");
+ 	strv_append(&argv, "type=3Dq35,accel=3Dkvm:tcg%s",
+ 			pcie_dev ? ",kernel-irqchip=3Dsplit" : "");
+=20
+ 	if (qemu_host_cpu) {
+ 		strv_append(&argv, "-cpu");
+ 		strv_append(&argv, "host");
+ 	}
++#endif
+=20
+ 	strv_append(&argv, "-kernel");
+ 	strv_append(&argv, "%s", kernel_image);
+ 	strv_append(&argv, "-append");
+ 	strv_append(&argv, "%s", cmdline);
+=20
+ 	coverage_setup(&argv, cwd);
+=20
+@@ -994,18 +1026,20 @@ static int start_qemu(void)
+ 	if (usb_dev) {
+ 		strv_append(&argv, "-device");
+ 		strv_append(&argv, "qemu-xhci");
+ 		strv_append(&argv, "-device");
+ 		strv_append(&argv, "%s", usb_dev);
+ 	}
+=20
+ 	if (pcie_dev) {
++#if !defined(__aarch64__)
+ 		strv_append(&argv, "-device");
+ 		strv_append(&argv, "intel-iommu,intremap=3Don");
++#endif
+ 		strv_append(&argv, "-device");
+ 		strv_append(&argv, "%s", pcie_dev);
+ 	}
+=20
+ 	if (!rootfs_setup(&rootfs, &argv))
+ 		return EXIT_FAILURE;
+=20
+ 	for (i =3D 0; i < num_extra_opts; ++i)
+@@ -2195,18 +2229,19 @@ static void usage(void)
+ 		"\t-m, --monitor          Start btmon\n"
+ 		"\t-l, --emulator[=3Dnum]   Start btvirt\n"
+ 		"\t-A, --audio[=3Dpath]     Start audio server\n"
+ 		"\t-u, --unix[=3Dpath]      Provide serial device\n"
+ 		"\t-U, --usb <qemu_args>  Provide USB device\n"
+ 		"\t-P, --pcie <qemu_args> Provide PCIe device\n"
+ 		"\t-q, --qemu <path>      QEMU binary\n"
+ 		"\t-H, --qemu-host-cpu    Use host CPU (requires KVM support)\n"
+-		"\t-k, --kernel <image>   Kernel bzImage, User Mode Linux\n"
+-		"\t                       binary or source tree path\n"
++		"\t-k, --kernel <image>   Kernel image or source tree path,\n"
++		"\t                       x86: bzImage or User Mode Linux\n"
++		"\t                       arm64: Image, Image.gz, vmlinuz.efi, uImage=
\n"
+ 		"\t-F, --virtiofs[=3D<path>]  Virtiofsd path or 'no'\n"
+ 		"\t-T, --time-travel      Run User Mode Linux on simulated\n"
+ 		"\t                       time, with btvirt as calendar\n"
+ 		"\t                       (default if supported)\n"
+ 		"\t-R, --real-time        Run User Mode Linux on real time\n"
+ 		"\t-o, --option <opt>     Additional argument passed to QEMU,\n"
+ 		"\t                       or kernel parameter with User\n"
+ 		"\t                       Mode Linux\n"
+--=20
+2.34.1
+
diff --git a/meta/recipes-connectivity/bluez5/bluez5/0002-tools-test-runn=
er-Add-optional-log-path-to-d-for-QEMU.patch b/meta/recipes-connectivity/=
bluez5/bluez5/0002-tools-test-runner-Add-optional-log-path-to-d-for-QEMU.=
patch
new file mode 100644
index 000000000000..14b627fa677e
--- /dev/null
+++ b/meta/recipes-connectivity/bluez5/bluez5/0002-tools-test-runner-Add-=
optional-log-path-to-d-for-QEMU.patch
@@ -0,0 +1,465 @@
+From 6cb0ee8817aa643c4d8b3798f4e72b45286c5b4d Mon Sep 17 00:00:00 2001
+From: Zijun Hu <zijun.hu@oss.qualcomm.com>
+Date: Thu, 17 Dec 2026 18:43:17 -0800
+Subject: [PATCH] tools/test-runner: Add optional log path to -d for QEMU
+
+Issue:
+When running:
+
+  tools/test-runner -u -d -k /path/to/bzImage -- client/bluetoothctl
+
+bluetoothd debug level logs flood the console and bury the
+bluetoothctl output the user is interested in. For example, this
+causes difficulty finding a specific device in the scan results.
+
+Why:
+test-runner always starts bluetoothd with "--nodetach -d": -d
+enables bluetoothd's debug level logs, and --nodetach sends them to
+stderr on the console, where they mix with the bluetoothctl output.
+
+Fix by:
+Make test-runner's -d take an optional log path, -d[log_path]. If
+given, redirect bluetoothd's stdout and stderr to the host file
+through a virtio-serial port.
+
+Plain -d keeps the current behavior. With QEMU, use -d<log_path> to
+redirect the logs to a host file or -d/dev/null to discard them:
+
+  tools/test-runner -u -d/tmp/vm_btd.log -k /path/to/bzImage \
+      -- client/bluetoothctl
+
+Advantages:
+- Keeps the full bluetoothd logs for later analysis
+
+Assisted-by: Codex:gpt-5
+
+Upstream-Status: Backport [https://git.kernel.org/pub/scm/bluetooth/blue=
z.git/commit/?id=3D6cb0ee8817aa643c4d8b3798f4e72b45286c5b4d]
+Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
+---
+ doc/test-runner.rst |  17 ++++++-
+ tools/test-runner.c | 116 +++++++++++++++++++++++++++++++++++++++++---
+ 2 files changed, 125 insertions(+), 8 deletions(-)
+
+diff --git a/doc/test-runner.rst b/doc/test-runner.rst
+index 7ffcff72a2a5..4a6782dd5964 100644
+--- a/doc/test-runner.rst
++++ b/doc/test-runner.rst
+@@ -12,17 +12,18 @@ it launches a virtual machine using qemu(1) with the=
 host filesystem mounted
+ read-only inside the guest.
+=20
+ OPTIONS
+ =3D=3D=3D=3D=3D=3D=3D
+=20
+ :-a:--auto: Find tests and run them
+ :-b/--dbus: Start D-Bus system daemon
+ :-s/--dbus-session: Start D-Bus session daemon
+-:-d/--daemon: Start bluetoothd
++:-d/--daemon[=3Dlog_path]: Start bluetoothd, optionally save its logs
++    to a host file with QEMU
+ :-m/--monitor: Start btmon
+ :-l/--emulator[=3Dnum]: Start btvirt
+ :-A/-audio[=3Dpath]: Start audio server
+ :-u/--unix[=3Dpath]: Provide serial device
+ :-U/--usb=3D<qemu_args>: Provide USB device
+ :-P/--pcie=3D<qemu_args>: Provide PCIe device
+ :-q/--qemu=3D<path>: QEMU binary
+ :-H/--qemu-host-cpu: Use host CPU (requires KVM support)
+@@ -150,17 +151,17 @@ When ``-k`` is a User Mode Linux (UML) binary, rec=
ognized by its
+ with the host filesystem mounted as root through hostfs, and powers it =
off
+ at the end since rebooting UML starts it again. The kernel needs
+ ``CONFIG_HOSTFS``, and ``CONFIG_VIRTIO_UML`` for virtio devices.
+=20
+ ``-o`` then adds kernel parameters, which is how UML attaches devices s=
erved
+ from the host, e.g. ``virtio_uml.device=3D<socket>:40`` for a virtio
+ Bluetooth controller, or joins an external simulated clock with
+ ``time-travel=3Dext:<socket>``. See `virtio.rst <virtio.rst>`_. ``-u``,
+-``-U``, ``-P``, ``-q`` and ``-H`` need QEMU.
++``-U``, ``-P``, ``-q``, ``-H`` and ``-d<log_path>`` need QEMU.
+=20
+ If the kernel has ``CONFIG_UML_TIME_TRAVEL_SUPPORT``, test-runner start=
s
+ **btvirt(1)** ``--time`` as time travel calendar and runs the guest on =
its
+ simulated clock: time only advances when the guest waits, so it skips i=
dle
+ time and timeouts take no real time, while the guest sees the same timi=
ngs
+ on every run. ``-R`` runs the guest on real time instead, and ``-T`` fa=
ils if
+ the kernel has no time travel support. A ``time-travel`` kernel paramet=
er
+ given with ``-o``, e.g. to join the calendar of other guests, replaces =
the
+@@ -360,16 +361,28 @@ Running bluetoothctl with emulated controller and =
audio support
+ Running shell with host controller using btproxy
+ ------------------------------------------------
+=20
+ .. code-block::
+=20
+ 	$ tools/btproxy -u [1]
+ 	$ tools/test-runner -u -d -k /pathto/bzImage -- /bin/bash [2]
+=20
++Running bluetoothctl with a clearer console
++--------------------------------------------
++
++To get a clearer bluetoothctl console, use ``-d<log_path>`` to redirect
++bluetoothd logs to a host file, or ``-d/dev/null`` to discard them:
++
++.. code-block::
++
++	$ tools/btproxy -u [1]
++	$ tools/test-runner -u -d/tmp/vm_btd.log -k /path/to/bzImage \
++		-- client/bluetoothctl [2]
++
+ Running shell with host controller USB-passthrough
+ --------------------------------------------------
+=20
+ In addition the above kernel config option the following is required:
+=20
+ .. code-block::
+=20
+ 	CONFIG_USB=3Dy
+diff --git a/tools/test-runner.c b/tools/test-runner.c
+index 1af9fa700d81..0fe5828cd461 100644
+--- a/tools/test-runner.c
++++ b/tools/test-runner.c
+@@ -50,16 +50,20 @@
+ #endif
+=20
+ #define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
+=20
+ #define _cleanup_(f) __attribute__((cleanup(f)))
+=20
+ #define CMDLINE_MAX (2048 * 10)
+ #define EXTRA_OPT_MAX 64
++#define DAEMON_LOG_VPORT_NAME "bluetoothd.log"
++
++static bool daemon_log;
++static const char *daemon_log_path;
+=20
+ static const char *own_binary;
+ static char **test_argv;
+ static int test_argc;
+=20
+ static bool run_auto =3D false;
+ static bool start_dbus =3D false;
+ static bool start_dbus_session;
+@@ -963,23 +967,25 @@ static int start_qemu(void)
+ 	 */
+ 	noacpi =3D pcie_dev ? "" : "acpi=3Doff pci=3Dnoacpi noapic";
+ #endif
+=20
+ 	snprintf(cmdline, sizeof(cmdline),
+ 				"console=3Dhvc0 %s "
+ 				"no_hash_pointers=3D1 %s %s quiet ro init=3D%s "
+ 				"TESTHOME=3D%s TESTDBUS=3D%u TESTDAEMON=3D%u "
++				"DAEMONLOG=3D%u "
+ 				"TESTDBUSSESSION=3D%u XDG_RUNTIME_DIR=3D/run/user/0 "
+ 				"TESTMONITOR=3D%u TESTEMULATOR=3D%u TESTDEVS=3D%d "
+ 				"TESTAUTO=3D%u TESTAUDIO=3D'%s' TESTARGS=3D\'%s\'",
+ 				earlycon,
+ 				fscmdline,
+ 				noacpi,
+ 				initcmd, cwd, start_dbus, start_daemon,
++				daemon_log,
+ 				start_dbus_session,
+ 				start_monitor, num_emulator, num_devs,
+ 				run_auto, audio_server ? audio_server : "",
+ 				testargs);
+=20
+ 	/* Make sure qemu_binary is not null */
+ 	if (!qemu_binary) {
+ 		fprintf(stderr, "No QEMU binary is set\n");
+@@ -1018,16 +1024,25 @@ static int start_qemu(void)
+=20
+ 	for (i =3D 0; i < num_devs; i++) {
+ 		strv_append(&argv, "-chardev");
+ 		strv_append(&argv, "socket,path=3D%s,id=3Dbt%d", device_path, i);
+ 		strv_append(&argv, "-device");
+ 		strv_append(&argv, "virtconsole,chardev=3Dbt%d,name=3Dbt.%d", i, i);
+ 	}
+=20
++	if (daemon_log) {
++		strv_append(&argv, "-chardev");
++		strv_append(&argv, "file,id=3Dbluetoothd-log,path=3D%s",
++			    daemon_log_path);
++		strv_append(&argv, "-device");
++		strv_append(&argv, "virtserialport,chardev=3Dbluetoothd-log,"
++						"name=3D" DAEMON_LOG_VPORT_NAME);
++	}
++
+ 	if (usb_dev) {
+ 		strv_append(&argv, "-device");
+ 		strv_append(&argv, "qemu-xhci");
+ 		strv_append(&argv, "-device");
+ 		strv_append(&argv, "%s", usb_dev);
+ 	}
+=20
+ 	if (pcie_dev) {
+@@ -1575,16 +1590,65 @@ static pid_t start_dbus_daemon(bool session)
+ static const char *daemon_table[] =3D {
+ 	"bluetoothd",
+ 	"src/bluetoothd",
+ 	"/usr/sbin/bluetoothd",
+ 	"/usr/libexec/bluetooth/bluetoothd",
+ 	NULL
+ };
+=20
++/* Find the virtio port by name */
++static int open_vport_by_name(const char *port_name)
++{
++	/* Allow 32 bytes for the path and 256 for d_name. */
++	char name_path[32 + 256];
++	ssize_t name_len, len;
++	struct dirent *entry;
++	int name_fd;
++	DIR *dir;
++
++	dir =3D opendir("/sys/class/virtio-ports");
++	if (!dir)
++		return -1;
++
++	name_len =3D strlen(port_name);
++
++	while ((entry =3D readdir(dir))) {
++		if (strncmp(entry->d_name, "vport", 5))
++			continue;
++
++		snprintf(name_path, sizeof(name_path),
++			 "/sys/class/virtio-ports/%s/name", entry->d_name);
++
++		name_fd =3D open(name_path, O_RDONLY);
++		if (name_fd < 0)
++			continue;
++
++		len =3D read(name_fd, name_path, sizeof(name_path));
++		close(name_fd);
++
++		if (len < name_len)
++			continue;
++
++		if (strncmp(name_path, port_name, name_len))
++			continue;
++
++		snprintf(name_path, sizeof(name_path), "/dev/%s",
++			 entry->d_name);
++
++		closedir(dir);
++		return open(name_path, O_WRONLY);
++	}
++
++	closedir(dir);
++	errno =3D ENOENT;
++
++	return -1;
++}
++
+ static pid_t start_bluetooth_daemon(const char *home)
+ {
+ 	const char *daemon =3D NULL;
+ 	char *argv[6], *envp[2];
+ 	pid_t pid;
+ 	struct stat st;
+ 	int i;
+=20
+@@ -1626,16 +1690,36 @@ static pid_t start_bluetooth_daemon(const char *=
home)
+=20
+ 	pid =3D fork();
+ 	if (pid < 0) {
+ 		perror("Failed to fork new process");
+ 		return -1;
+ 	}
+=20
+ 	if (pid =3D=3D 0) {
++		if (daemon_log) {
++			int log_fd;
++
++			log_fd =3D open_vport_by_name(DAEMON_LOG_VPORT_NAME);
++			if (log_fd < 0) {
++				perror("Failed to open daemon log vport");
++				_exit(EXIT_FAILURE);
++			}
++
++			if (dup2(log_fd, STDOUT_FILENO) < 0 ||
++			    dup2(log_fd, STDERR_FILENO) < 0) {
++				perror("Failed to redirect daemon log");
++				_exit(EXIT_FAILURE);
++			}
++
++			if (log_fd !=3D STDOUT_FILENO &&
++			    log_fd !=3D STDERR_FILENO)
++				close(log_fd);
++		}
++
+ 		execve(argv[0], argv, envp);
+ 		exit(EXIT_SUCCESS);
+ 	}
+=20
+ 	printf("Bluetooth daemon process %d created\n", pid);
+=20
+ 	return pid;
+ }
+@@ -2112,16 +2196,17 @@ start_next:
+=20
+ 	if (serial_fd >=3D 0)
+ 		close(serial_fd);
+ }
+=20
+ static void run_tests(void)
+ {
+ 	char cmdline[CMDLINE_MAX], *ptr, *cmds, *home =3D NULL;
++	char *testargs_key;
+ 	FILE *fp;
+=20
+ 	fp =3D fopen("/proc/cmdline", "re");
+ 	if (!fp) {
+ 		fprintf(stderr, "Failed to open kernel command line\n");
+ 		return;
+ 	}
+=20
+@@ -2134,16 +2219,17 @@ static void run_tests(void)
+ 	}
+=20
+ 	ptr =3D strstr(cmdline, "TESTARGS=3D");
+ 	if (!ptr) {
+ 		fprintf(stderr, "No test command section found\n");
+ 		return;
+ 	}
+=20
++	testargs_key =3D ptr;
+ 	cmds =3D ptr + 10;
+ 	ptr =3D strchr(cmds, '\'');
+ 	if (!ptr) {
+ 		fprintf(stderr, "Malformed test command section\n");
+ 		return;
+ 	}
+=20
+ 	*ptr =3D '\0';
+@@ -2173,16 +2259,21 @@ static void run_tests(void)
+ 	}
+=20
+ 	ptr =3D strstr(cmdline, "TESTDAEMON=3D1");
+ 	if (ptr) {
+ 		printf("bluetoothd requested\n");
+ 		start_daemon =3D true;
+ 	}
+=20
++	/* Ignore potential DAEMONLOG=3D1 in the test command */
++	ptr =3D strstr(cmdline, "DAEMONLOG=3D1");
++	if (ptr && ptr < testargs_key)
++		daemon_log =3D true;
++
+ 	ptr =3D strstr(cmdline, "TESTMONITOR=3D1");
+ 	if (ptr) {
+ 		printf("Monitor requested\n");
+ 		start_monitor =3D true;
+ 	}
+=20
+ 	ptr =3D strstr(cmdline, "TESTEMULATOR=3D");
+ 	if (ptr) {
+@@ -2220,17 +2311,17 @@ static void usage(void)
+ {
+ 	printf("test-runner - Automated test execution utility\n"
+ 		"Usage:\n");
+ 	printf("\ttest-runner [options] [--] <command> [args]\n");
+ 	printf("Options:\n"
+ 		"\t-a, --all,--auto       Find tests and run them\n"
+ 		"\t-b, --dbus             Start D-Bus system daemon\n"
+ 		"\t-s, --dbus-session     Start D-Bus session daemon\n"
+-		"\t-d, --daemon           Start bluetoothd\n"
++		"\t-d, --daemon[=3Dlog_path] Start bluetoothd and log to a host file\=
n"
+ 		"\t-m, --monitor          Start btmon\n"
+ 		"\t-l, --emulator[=3Dnum]   Start btvirt\n"
+ 		"\t-A, --audio[=3Dpath]     Start audio server\n"
+ 		"\t-u, --unix[=3Dpath]      Provide serial device\n"
+ 		"\t-U, --usb <qemu_args>  Provide USB device\n"
+ 		"\t-P, --pcie <qemu_args> Provide PCIe device\n"
+ 		"\t-q, --qemu <path>      QEMU binary\n"
+ 		"\t-H, --qemu-host-cpu    Use host CPU (requires KVM support)\n"
+@@ -2249,17 +2340,17 @@ static void usage(void)
+ }
+=20
+ static const struct option main_options[] =3D {
+ 	{ "all",     no_argument,       NULL, 'a' },
+ 	{ "auto",    no_argument,       NULL, 'a' },
+ 	{ "dbus",    no_argument,       NULL, 'b' },
+ 	{ "dbus-session", no_argument,  NULL, 's' },
+ 	{ "unix",    optional_argument, NULL, 'u' },
+-	{ "daemon",  no_argument,       NULL, 'd' },
++	{ "daemon",  optional_argument, NULL, 'd' },
+ 	{ "emulator", no_argument,      NULL, 'l' },
+ 	{ "monitor", no_argument,       NULL, 'm' },
+ 	{ "qemu",    required_argument, NULL, 'q' },
+ 	{ "qemu-host-cpu", no_argument, NULL, 'H' },
+ 	{ "kernel",  required_argument, NULL, 'k' },
+ 	{ "audio",   optional_argument, NULL, 'A' },
+ 	{ "usb",     required_argument, NULL, 'U' },
+ 	{ "pcie",    required_argument, NULL, 'P' },
+@@ -2290,17 +2381,17 @@ int main(int argc, char *argv[])
+ 			reboot(RB_AUTOBOOT);
+ 		return EXIT_SUCCESS;
+ 	}
+=20
+ 	for (;;) {
+ 		int opt;
+=20
+ 		opt =3D getopt_long(argc, argv,
+-				"au::bdsl::mq:Hk:A::U:P:o:F::TRvh",
++				"au::bd::sl::mq:Hk:A::U:P:o:F::TRvh",
+ 				main_options, NULL);
+ 		if (opt < 0)
+ 			break;
+=20
+ 		switch (opt) {
+ 		case 'a':
+ 			run_auto =3D true;
+ 			break;
+@@ -2313,16 +2404,29 @@ int main(int argc, char *argv[])
+ 			start_dbus =3D true;
+ 			break;
+ 		case 's':
+ 			start_dbus_session =3D true;
+ 			break;
+ 		case 'd':
+ 			start_dbus =3D true;
+ 			start_daemon =3D true;
++			if (optarg) {
++				/* Commas separate QEMU chardev options. */
++				if (strchr(optarg, ',')) {
++					fprintf(stderr, "Unexpected ',' in "
++							"daemon log path "
++							"'%s'\n", optarg);
++					return EXIT_FAILURE;
++				}
++
++				daemon_log_path =3D optarg;
++				daemon_log =3D true;
++			}
++
+ 			break;
+ 		case 'l':
+ 			num_emulator =3D optarg ? atoi(optarg) : 1;
+ 			break;
+ 		case 'm':
+ 			start_monitor =3D true;
+ 			break;
+ 		case 'q':
+@@ -2399,19 +2503,19 @@ int main(int argc, char *argv[])
+ 		fprintf(stderr, "No kernel image found\n");
+ 		return EXIT_FAILURE;
+ 	}
+=20
+ 	kernel_image =3D kernel_path;
+=20
+ 	if (is_uml_kernel(kernel_image)) {
+ 		if (num_devs || usb_dev || pcie_dev || qemu_binary ||
+-							qemu_host_cpu) {
+-			fprintf(stderr, "-u, -U, -P, -q and -H need QEMU, not "
+-						"User Mode Linux\n");
++		    qemu_host_cpu || daemon_log) {
++			fprintf(stderr, "-u, -U, -P, -q, -H and -d<log_path> "
++					"need QEMU, not User Mode Linux\n");
+ 			return EXIT_FAILURE;
+ 		}
+=20
+ 		if (time_travel && !uml_has_time_travel()) {
+ 			if (time_travel > 0) {
+ 				fprintf(stderr, "%s has no time travel support "
+ 					"(CONFIG_UML_TIME_TRAVEL_SUPPORT)\n",
+ 					kernel_image);
+--=20
+2.34.1
+

---
base-commit: def7a72e6c33688619f567049194f6808b5849c8
change-id: 20261221-bluez5-test-runner-arm64-279273179f52

Best regards,
-- =20
Zijun Hu <zijun.hu@oss.qualcomm.com>

