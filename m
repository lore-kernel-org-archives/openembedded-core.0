Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1507.1797377987677288355
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=o8IarU0b;
 spf=pass (domain: smile.fr, ip: 209.85.128.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc28257948so13131815e9.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377986; x=1797982786; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pZDLYUc1HbXLL4tSW6moUvvCw3c8a6fPgWssD15W99s=;
        b=o8IarU0bfQ9inv2KJPCiMRD/Qkau/m8nVGnIrBdrgvKKfDND6mF2sZZEanp/ipTMls
         vozTbKWQvbjqamvggIxR31G/K+fLv1RyJ9VH1UbaRjJjlbrufr65zXN1NiRM5dO0uH8R
         Hpz8gIfBASgc5jQRDuwj/QIodQkrKOu4rioR17UzJ4+l6q/ls68jZDmloSgrfspn4KsE
         EKNllDgTdKtML1mPUZ16+39YzZ6TCCNBm5ulQC9Q67nilHMy7mlNRnsFDTir4u1CnpIV
         TvaAZi20qwDBvtC3bRVqCwVMrNofwR9iMB5lIUWDMiwkUfAXBj4A1RCE4LzCxBMG8z8y
         Bc/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377986; x=1797982786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pZDLYUc1HbXLL4tSW6moUvvCw3c8a6fPgWssD15W99s=;
        b=pVVA7sAQ28c3fe+1t98E+CeX65QDWX4x6IJ9eE6zmpv4Rahvu6+dpLBkcl12H+Krst
         uCkLtFVoUBJkMmdftiRmYbKNybPghXgidp4K6Dtgqwuj53tTS32A8a1cJiuS0cSCEjXZ
         3HGJ5WSdRIgTiCKqXjZZ9obvl+fm1YmT2xTBWNhpAn9MRD5d5a09NIsgyYRV6YSt6eCw
         T4LuhlAzcsAhM9FZRK7TeuBr8kcWJGP8DFnODCW6Hy2gtG7vOxrpKsiDRB5SAOWFDS5N
         2KoLGcyn8+bbyxwQYpg1aVt+y2JFyIdddtCrh/baJ1CjzsyFtqMjE8qaNY+4sd6pZ8ZC
         JIQg==
X-Gm-Message-State: AB4q+uEGjvtYysDttLSzJgN4ipoeikRGBs2153sKdPClv33wXEdLCeW2
	MAgiUw0jQ63fAeLL0qxxZDRvS97DxmWLCx9BXCTOblpvwASHpvBNZHJb2jXzLcBGnX+qENM33s0
	YHNatXrQ=
X-Gm-Gg: AZFdTZe5jkVFkTM6lxtwJJ3c58DHP3S49LdgU6Lwl4cx5VBwfuUckkejmNW0mH+5aZ1
	JuZmlykPVMezAsqrc1Dbh8sYCSwRyLC8aP9xTkhYreOV4Imyi6tS2944Sx2+Y6Uf5/WZ06jxwh7
	nK9IgowES5jDSFVwwDXSMgr4Fu8ESzj8sSqWQd6/tpd6RgplA5e4dSK+052gXPMGAFMEn2V5FLp
	XfifuaejvKKG0Y6RzTjuHteeDpahysk4ZaNIdSz23xsx/E9nAd9oCWglcnRpiRc5vFaLh4r9eg+
	B4VfeUHb21SoEroODP4ryCc/ky5n5UIl/eAdFlMBYOX2rz/5842BOLunvqq0Fej+SHs13TP9g9h
	eTE4JFSnGr8KpPBRsbppKTUMFCm6UCOJFXQMTJ1iv0wsXsgh502hZrIglH2jJB9aB71z1OWZiiU
	9vM+cstpmNvZHRwybXUWGp2QG82OuRIn2fuC96ZeSceS9/cQPIBkZaj+pZZdPHpd0Yz/bHRAOF0
	n2aqU0y+waoyN/ZWJJs8RmmUy/VAjdigQnOr+1Xz8qnjikUp4SDbN/Y1soV5EShbjVAydUIGU03
	TwuvbqOkVQ7nrF/uzvD6uq3ezlnoHAYHvHqmKe6O4jD061Fur5k/C+ytJpmGm+NDGNg0zd1BUwe
	p0iGMoFYrpGokb8QfJa6ZaRQyn6v/F60akKor7ptszZqFPgJxAQ==
X-Received: by 2002:a05:600c:8b85:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bd92d2d2c9mr13161945e9.8.1797377986099;
        Tue, 15 Dec 2026 15:39:46 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.45
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:45 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 20/78] grub: fix CVE-2026-97876
Date: Wed, 16 Dec 2026 00:38:15 +0100
Message-ID: <74d5229d13fb2e5e6d38fb7228d12ea249c9b3c7.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252977
Content-Type: text/plain; charset="utf-8"

From: Devansh Patel <devanshp@cisco.com>

This patch applies the upstream GRUB master backport for
CVE-2026-97876. The upstream fix commit is referenced in [1],
and the public CVE advisory is referenced in [2].

Validated with bitbake grub grub-efi for qemux86-64.

[1] https://gitlab.freedesktop.org/gnu-grub/grub/-/commit/26beaa3b2720fefdc4d04c1ae209b776fe6848d6
[2] https://www.openwall.com/lists/oss-security/2026/09/13/5

Signed-off-by: Devansh Patel <devanshp@cisco.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../grub/files/CVE-2026-97876.patch           | 237 ++++++++++++++++++
 meta/recipes-bsp/grub/grub2.inc               |   1 +
 2 files changed, 238 insertions(+)
 create mode 100644 meta/recipes-bsp/grub/files/CVE-2026-97876.patch

diff --git a/meta/recipes-bsp/grub/files/CVE-2026-97876.patch b/meta/recipes-bsp/grub/files/CVE-2026-97876.patch
new file mode 100644
index 00000000000..bbe251aaab6
--- /dev/null
+++ b/meta/recipes-bsp/grub/files/CVE-2026-97876.patch
@@ -0,0 +1,237 @@
+From 6e77df4f6579eaf8ae6b494ff87cf78d6164d346 Mon Sep 17 00:00:00 2001
+From: Andrew Hamilton <adhamilt@gmail.com>
+Date: Tue, 15 Sep 2026 17:49:10 -0500
+Subject: [PATCH] term/serial: Reject caller-supplied port addresses under
+ lockdown
+
+The serial command is available in lockdown mode and the port option
+accepts a raw port address or a raw mmio base address. This can be
+misused to allow an attacker to write to local memory and do things
+including disabling / bypassing secure boot as long as the
+console is available or an unsigned GRUB configuration is under
+the attacker's control.
+
+Update the serial logic to only accept a raw address in lockdown when
+a port is already registered at it, which means the platform described
+that UART: grub_ns8250_init() for the legacy com<N> ports,
+grub_pciserial_init() for an enumerated PCI device, or an ACPI SPCR
+UART once "auto" has parsed the table. Names that are not addresses
+are untouched, so "auto", efi<N> from grub_efiserial_init() - the
+route on arm64, which has neither ns8250 nor SPCR support - and
+lookups by registered name all keep working.
+
+Behavior without lockdown (no secure boot) is unchanged.
+
+CVE: CVE-2026-97876
+Upstream-Status: Backport [https://gitlab.freedesktop.org/gnu-grub/grub/-/commit/26beaa3b2720fefdc4d04c1ae209b776fe6848d6]
+
+Backport Changes:
+- The exact cherry-pick conflicts because GRUB 2.12 and 2.14 lack
+  the PL011 backend, introduced by upstream commit
+  fcff8f881bca5ce747fded03d624b9ba81a06f1c after these releases.
+  Omit grub-core/term/pl011.c, include/grub/pl011.h and the
+  PL011-only caller hunk in grub-core/term/serial.c.
+- Preserve all remaining upstream source/header changes unchanged.
+
+Assisted-by: Claude:Opus-5
+
+Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
+Suggested-by: Benjamin Herrenschmidt <benh@kernel.crashing.org>
+Reviewed-by: Leo Sandoval <lsandova@redhat.com>
+Part-of: <https://gitlab.freedesktop.org/gnu-grub/grub/-/merge_requests/266>
+Signed-off-by: Devansh Patel <devanshp@cisco.com>
+---
+ grub-core/term/ns8250-spcr.c |  6 +++--
+ grub-core/term/ns8250.c      | 27 ++++++++++++++++---
+ grub-core/term/serial.c      | 50 ++++++++++++++++++++++++++++++++----
+ include/grub/serial.h        |  8 ++++--
+ 4 files changed, 78 insertions(+), 13 deletions(-)
+
+diff --git a/grub-core/term/ns8250-spcr.c b/grub-core/term/ns8250-spcr.c
+index d52b52c..ae20b07 100644
+--- a/grub-core/term/ns8250-spcr.c
++++ b/grub-core/term/ns8250-spcr.c
+@@ -78,9 +78,11 @@ grub_ns8250_spcr_init (void)
+   switch (spcr->base_addr.space_id)
+     {
++      /* The address comes from the platform's own ACPI table, so it is trusted. */
+       case GRUB_ACPI_GENADDR_MEM_SPACE:
+         return grub_serial_ns8250_add_mmio (spcr->base_addr.addr,
+-                                            spcr->base_addr.access_size, &config);
++                                            spcr->base_addr.access_size, &config,
++                                            true);
+       case GRUB_ACPI_GENADDR_IO_SPACE:
+-        return grub_serial_ns8250_add_port (spcr->base_addr.addr, &config);
++        return grub_serial_ns8250_add_port (spcr->base_addr.addr, &config, true);
+       default:
+         return NULL;
+diff --git a/grub-core/term/ns8250.c b/grub-core/term/ns8250.c
+index 23e8e09..014bb04 100644
+--- a/grub-core/term/ns8250.c
++++ b/grub-core/term/ns8250.c
+@@ -348,5 +348,6 @@ grub_ns8250_hw_get_port (const unsigned int unit)
+ 
+ struct grub_serial_port *
+-grub_serial_ns8250_add_port (grub_port_t port, struct grub_serial_config *config)
++grub_serial_ns8250_add_port (grub_port_t port, struct grub_serial_config *config,
++			     bool trusted)
+ {
+   struct grub_serial_port *p;
+@@ -364,6 +365,11 @@ grub_serial_ns8250_add_port (grub_port_t port, struct grub_serial_config *config
+       }
+ 
++  /*
++   * use_mmio and port share a union with the private data of every other back
++   * end, so they only mean anything on a port this driver registered.
++   */
+   FOR_SERIAL_PORTS (p)
+-    if (p->use_mmio == false && p->port == port)
++    if (p->driver == &grub_ns8250_driver
++	&& p->use_mmio == false && p->port == port)
+       {
+         if (config != NULL)
+@@ -372,4 +378,8 @@ grub_serial_ns8250_add_port (grub_port_t port, struct grub_serial_config *config
+       }
+ 
++  /* No port is registered here, so going on means probing the address. */
++  if (grub_serial_reject_untrusted_address (trusted) == true)
++    return NULL;
++
+   grub_outb (0x5a, port + UART_SR);
+   if (grub_inb (port + UART_SR) != 0x5a)
+@@ -403,5 +413,5 @@ grub_serial_ns8250_add_port (grub_port_t port, struct grub_serial_config *config
+ struct grub_serial_port *
+ grub_serial_ns8250_add_mmio (grub_addr_t addr, unsigned int acc_size,
+-                             struct grub_serial_config *config)
++                             struct grub_serial_config *config, bool trusted)
+ {
+   struct grub_serial_port *p;
+@@ -416,6 +426,11 @@ grub_serial_ns8250_add_mmio (grub_addr_t addr, unsigned int acc_size,
+       }
+ 
++  /*
++   * use_mmio and mmio share a union with the private data of every other back
++   * end, so they only mean anything on a port this driver registered.
++   */
+   FOR_SERIAL_PORTS (p)
+-    if (p->use_mmio == true && p->mmio.base == addr)
++    if (p->driver == &grub_ns8250_driver
++	&& p->use_mmio == true && p->mmio.base == addr)
+       {
+         if (config != NULL)
+@@ -424,4 +439,8 @@ grub_serial_ns8250_add_mmio (grub_addr_t addr, unsigned int acc_size,
+       }
+ 
++  /* No port is registered here, so going on means programming the address. */
++  if (grub_serial_reject_untrusted_address (trusted) == true)
++    return NULL;
++
+   p = grub_malloc (sizeof (*p));
+   if (p == NULL)
+diff --git a/grub-core/term/serial.c b/grub-core/term/serial.c
+index 8260dcb..57039dd 100644
+--- a/grub-core/term/serial.c
++++ b/grub-core/term/serial.c
+@@ -29,4 +29,5 @@
+ #include <grub/i18n.h>
+ #include <grub/list.h>
++#include <grub/lockdown.h>
+ #ifdef GRUB_MACHINE_MIPS_LOONGSON
+ #include <grub/machine/kernel.h>
+@@ -141,4 +142,28 @@ static struct grub_term_output grub_serial_term_output =
+ 
+ 
++/*
++ * An address that no port is registered at cannot be honored while lockdown
++ * is enforced: the probe and programming sequences in the ns8250 and pl011
++ * back ends write to fixed offsets from it with no way to tell a UART from
++ * ordinary memory, so an address taken from an unauthenticated configuration
++ * is a write primitive against whatever it points at.
++ *
++ * A back end calls this once its own lookup has found no port already
++ * registered at the address, that is, at the point where it would otherwise
++ * touch the hardware. TRUSTED is true when the address came from a platform
++ * description -- grub_ns8250_init(), an ACPI SPCR table, PCI enumeration --
++ * rather than from the caller.
++ */
++bool
++grub_serial_reject_untrusted_address (bool trusted)
++{
++  if (trusted == true || grub_is_lockdown () != GRUB_LOCKDOWN_ENABLED)
++    return false;
++
++  grub_error (GRUB_ERR_ACCESS_DENIED,
++	      N_("serial port address is not permitted when lockdown is enforced"));
++  return true;
++}
++
+ struct grub_serial_port *
+ grub_serial_find (const char *name)
+@@ -155,4 +180,10 @@ grub_serial_find (const char *name)
+       return port;
+ 
++  /*
++   * Everything below this point builds a port from an address the caller
++   * gave us, so the back ends are told the address is untrusted: under
++   * lockdown they hand back a port only if one is already registered at that
++   * address, which means the platform described that UART.
++   */
+ #if (defined(__mips__) || defined (__i386__) || defined (__x86_64__)) && !defined(GRUB_MACHINE_EMU) && !defined(GRUB_MACHINE_ARC)
+   if (grub_strncmp (name, "port", sizeof ("port") - 1) == 0
+@@ -160,5 +191,5 @@ grub_serial_find (const char *name)
+     {
+       port = grub_serial_ns8250_add_port (grub_strtoul (&name[sizeof ("port") - 1],
+-							0, 16), NULL);
++							0, 16), NULL, false);
+       if (port != NULL)
+         return port;
+@@ -206,5 +237,5 @@ grub_serial_find (const char *name)
+           }
+ 
+-      port = grub_serial_ns8250_add_mmio (addr, acc_size, NULL);
++      port = grub_serial_ns8250_add_mmio (addr, acc_size, NULL, false);
+       if (port != NULL)
+         return port;
+@@ -276,7 +307,16 @@ grub_cmd_serial (grub_extcmd_context_t ctxt, int argc, char **args)
+   port = grub_serial_find (name);
+   if (!port)
+-    return grub_error (GRUB_ERR_BAD_ARGUMENT,
+-		       N_("serial port `%s' isn't found"),
+-		       name);
++    {
++      /*
++       * A back end that refused the port has already said why; keep that
++       * rather than reporting a misleading "isn't found".
++       */
++      if (grub_errno == GRUB_ERR_ACCESS_DENIED)
++	return grub_errno;
++
++      return grub_error (GRUB_ERR_BAD_ARGUMENT,
++			 N_("serial port `%s' isn't found"),
++			 name);
++    }
+ 
+   config = port->config;
+diff --git a/include/grub/serial.h b/include/grub/serial.h
+index d7e0635..096209a 100644
+--- a/include/grub/serial.h
++++ b/include/grub/serial.h
+@@ -189,12 +189,16 @@ grub_serial_config_defaults (struct grub_serial_port *port)
+ }
+ 
++bool grub_serial_reject_untrusted_address (bool trusted);
++
+ #if defined(__mips__) || defined (__i386__) || defined (__x86_64__)
+ void grub_ns8250_init (void);
+ struct grub_serial_port *grub_ns8250_spcr_init (void);
+ struct grub_serial_port *grub_serial_ns8250_add_port (grub_port_t port,
+-						      struct grub_serial_config *config);
++						      struct grub_serial_config *config,
++						      bool trusted);
+ struct grub_serial_port *grub_serial_ns8250_add_mmio (grub_addr_t addr,
+ 						      unsigned int acc_size,
+-						      struct grub_serial_config *config);
++						      struct grub_serial_config *config,
++						      bool trusted);
+ #endif
+ #ifdef GRUB_MACHINE_IEEE1275
diff --git a/meta/recipes-bsp/grub/grub2.inc b/meta/recipes-bsp/grub/grub2.inc
index 466c772e5bf..3297f4ab66f 100644
--- a/meta/recipes-bsp/grub/grub2.inc
+++ b/meta/recipes-bsp/grub/grub2.inc
@@ -19,6 +19,7 @@ SRC_URI = "${GNU_MIRROR}/grub/grub-${PV}.tar.gz \
            file://0003-grub.d-10_linux.in-add-oe-s-kernel-name.patch \
            file://0001-Revert-configure-Check-linker-for-image-base-support.patch \
            file://0002-Revert-configure-Print-a-more-helpful-error-if-autoc.patch \
+           file://CVE-2026-97876.patch \
 "
 
 SRC_URI[sha256sum] = "d0415fbb3e739237064e173743a6e5f60c33a81ec02a069cc9152d80efff4967"
