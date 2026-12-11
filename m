Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20527.1797019514195968232
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 12:05:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=BD5Lt69e;
 spf=pass (domain: gmail.com, ip: 209.85.221.177, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f16faa8f51so269528e0c.2
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 12:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797019513; x=1797624313; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kRARDqAWCUN2X4+pYMaokgkABFeH7VJJGsbGGLf0U/g=;
        b=BD5Lt69ekTfHxvI/IH0nBNRq3RsxBdwU02esGxmID5ygFb2/LJQwnH3QiH37hZk/xI
         94CdmaJArTOIs4Ei+mg0vPY5gDXNKtww2XIU+QHR4xEs3fviBxLGwgBK3gXKcDyZgcBs
         AWeNUvHWKDR+uoRhFs1Sj3rzcZi8UtkalVAvXjWox9nNXmgDNXq8bcx93I06Z3fhicsT
         /KHlspNoFT53i82AengUEOMPCYb2nw6LiTkwsTI0bnxPyR+uCS6Hr8I+e5RwjiZXLZ2b
         mo096wNPa+Drw/XXwe17oeKheudPyB82OzYIjVdP9tdhE94Mv2JwP/7n/CqQPHjJ2ZzI
         rRpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797019513; x=1797624313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kRARDqAWCUN2X4+pYMaokgkABFeH7VJJGsbGGLf0U/g=;
        b=En1NzRNYy/TKlhNDi8/Ax46RpsTF1SbYEpbK9bYd8YVMioHOGJ7wNZpHvz7pFSbF6Z
         5Vpf6bzYqLN9GfocBsAbw8m0+rB7/8Qk74QEIJ1pfMRN3B2yRVEut8xUmpfnfwoZAruV
         /siUO8LJcEjEHM639aqB6gJfvBz3njJzZaZVMAFjz71MsT6/SqPwt0hfJDCbbqVCERCQ
         EOoQkNkAT2U+A5ivABIoxlVb568zAsI3bG9ZpX2Ab+mCJumioK0z/45zpGg+q76LZvX0
         QrbnbtK+7siNR2WizgTj2TJavOXPKXZseKQ9shKIpjHML73gM5GPVzj0eOERmsFdIhmx
         ScKQ==
X-Gm-Message-State: AB4q+uEBCvqJKk/PQf/e+8KHDVCkshvT/kZk0wuqb+3vUSwm7B+GcTh2
	XaRJEyIEHjIbb8y0UeGkBA0PE7DBhz4mXpMkPATOOVhF9QAgePfwtNqGu0XHfrBDw9U=
X-Gm-Gg: AZFdTZdayY/dTpxQg8cy8BEOwYBcsw1QwRT5FwlagE7KTxpHvMujnTDSR76CwuE6uS9
	Oe9wIbjpSPrQsiz+RY5aI5bCKJUaJiGIGxrl9d0Ugx/gIt0N87vmiMnbFW+n92NLFl4suwvpsMV
	TSo4FISzxE+Zv7Qh9X/8G5qFCoFOdxTiTg6WuArm6rNJktBuCCR9KtsvllW1A21kh4n10JcWwz3
	30oYMlKPL7Jh0ToUmCi/GYEe36qt4zPCb2ruQF4AHIAGirhNK8UlVL/bormDF3D/ackp7BEu48c
	rbtMTIfRwqp0aAArP2JdIUSYiu2W+zK1vst5hYMnKjGI0S0PrVmXCFbLlon72K+VH7yi2vxeExl
	q+wWG7GMLzI8/yd/aUxNPOU3cc5J5ttdxnDxFolRqHORfTEc4cbzvWOKlUK3iDvYxEz3sZeH6mf
	75Zq3QTgW1K71dSb8wlqO+S+d5doxQULOzgOoOOYlZOx+Nx6G71Sa9OsSKd4ygxX7qlNoo7xxIJ
	itVuqq3E5RaXchjwY4vOcO2Id8Y+Lmdy1f81Ka0EwANj5GgmRRYp49lurOdbxqsPgPnBhAODDg2
	kDkPHmTI9SeutpjNt1Rwm5gQLcZQ4ZAz22oueZaB54SyzWGu6qZAbLvx+FDEDYci/FNx/vQJmuT
	E5PQy08YvoxdRKcH8HywaBa1Hs7Xr7YXdJXgc3TF1Zjn6TH/Bu2YQd32DN6CUvFeuIG+IBrklxe
	wd74oTVW8aF33ri4ssxs1bziKgG54+jzOws1dTPj9TGJU=
X-Received: by 2002:a05:6122:d1d:b0:5f0:424d:6a72 with SMTP id 71dfb90a1353d-5f0676861eamr3855805e0c.21.1797019512341;
        Fri, 11 Dec 2026 12:05:12 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17c3d2b2csm138911e0c.1.2026.12.11.12.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:05:11 -0800 (PST)
From: bruce.ashfield@gmail.com
To: richard.purdie@linuxfoundation.org
Cc: openembedded-core@lists.openembedded.org
Subject: [poky][scarthgap][PATCH 02/02] yocto-bsps: update to v6.6.164
Date: Fri, 11 Dec 2026 15:05:07 -0500
Message-ID: <20261211200507.2876217-3-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211200507.2876217-1-bruce.ashfield@gmail.com>
References: <20261211200507.2876217-1-bruce.ashfield@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 20:05:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252681
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

Updating linux-yocto/6.6 to the latest korg -stable release that comprises
the following commits:

    5988c32aec6c8 Linux 6.6.164
    6248cdd52271c cpufreq: intel_pstate: Use dedicated lock in set_power_ctl_ee_state()
    8242aa3adf285 drm/gud: fix potential divide error due to optimisation
    735f3aaac67b2 drm/amd/display: Saturate refresh rates in v1/v2 FreeSync infopackets
    c4563a841faef direct-io: remove IOCB_NOWAIT support
    042903c6f2914 nvme: stop asynchronous event work before ANA teardown
    cd5fb387aa72a rcu/nocb: Avoid unsequenced accesses to jiffies in show_rcu_nocb_state()
    24c33bbd11c6f net: prevent receive header offset overflow during decapsulation
    f34db44be47c0 scsi: target: iscsi: reject invalid size Extended CDB AHS
    edf1ba76d7f41 mptcp: Avoid unsequenced accesses to jiffies in mptcp_reset_tout_timer()
    9faf232dbc0f5 md: initialize 'active_io' while allocating mddev
    f0130d1f54856 xfrm: interface: drop non-IP packets before pskb_inet_may_pull()
    c728831812d81 ext4: fix OOB memmove in ext4_xattr_set_entry
    62d7974b55568 KEYS: Use kfree_sensitive() in keyctl_pkey_e_d_s()
    1032dc003a4e9 KEYS: trusted: Update static calls before init
    dfe8003510f50 KEYS: serialise key instantiation against keyctl_chown_key()
    bfbe12182d991 KEYS: Fix userspace buffer overflow in keyctl_pkey_e_d_s()
    f9c2d92f10f72 KEYS: Fix crash on big_key read
    2d221cf6b3ee9 KEYS: Fix asym key overflow in keyctl_pkey_verify()
    b542951f567d5 ALSA: oss: Fix deadlock at unregistering (again)
    8419b1f64d4d3 ALSA: fireworks: Abort the transaction on a bus reset
    4f6e46570d235 ALSA: firewire-lib: Abort the FCP transaction on a bus reset
    7d2f4c1b2dd96 usb: gadget: f_uac1_legacy: fix double close of the ALSA devices
    aeeff09016b9b i915/vma: use kfree_rcu to make sure vma are freed after a rcu grace period
    d94f241b4cf25 vhost/net: Fix receive queue test in busy poll
    6def8a7ddd65f wifi: rtw89: modify active scan rule for 6GHz band
    ae5bce65c68ec ipv6: Flush exception route while replacing nexthop.
    77a5b57f93857 ipv6: Remove FIB6_EXCEPTION_BUCKET_FLUSHED.
    5b3542c6ff498 ipv6: Prevent rt6_insert_exception() for dying fib6_info.
    3c849a7a313d8 fs: don't silently unmount busy mounts
    755f0e111f172 wifi: ath11k: modify the calculation of the average signal strength in station mode
    fbecf22c8abe4 wifi: ath11k: fix ack signal strength calculation
    ca0c7381bd8cc net/sched: codel: bound the dropping loop per dequeue call
    37c32a91cd096 media: cec: disable delayed work before freeing an interrupted transmit
    d785d79a1a197 netpoll: fix a use-after-free on shutdown path
    f09053527a054 wifi: mac80211: validate extension-frame layout before RX
    d5056f6de1e52 tracing: Ignore .function on the function trace event
    648eaf667c1b7 tracing: Do not allow user events to add a system name
    7ba002d83e553 tracing: Avoid undefined shifts for zero histogram map size
    183ce32e4df81 tracing/filters: Treat zero-length dynamic strings as empty
    3897e5cbbc0a8 tracing/filters: Handle out-of-range CPU for OP_NE in cpumask comparison
    11e161251c8f9 tracing/filters: Fix MATCH_END_ONLY regex matching for fixed-size strings
    bb17f6a4f70a3 tracing/filters: Check for missing operand after operator in parse_pred()
    6cd1d1ac8a836 tracing/user_events: Don't free an event that a dynamic event still references
    862d51dee9854 tracing/osnoise: Don't start a kthread in timerlat user-space mode
    6490a07e07066 smb: client: fix times assignments in cifs_posix_to_fattr()
    94e749aa41a04 smb: client: fix negative timestamps being read from smb
    ce1411700946f scsi: target: iscsi: Check for existing sessions only after authentication
    52517c20ec225 scsi: target: Fix NULL pointer dereference in target_dev_alua_lu_gp_store()
    266f98ff818bb scsi: target: Fix NULL pointer dereference in core_alua_do_port_transition()
    0ea666bfc0606 scsi: target: core: Parse APTPL res_type and res_scope as hex
    313a52587691c nvmet: zns: return the namespace lookup error for Identify
    1d52322340c5d nvmet: use overflow-safe range checks in the file backend
    16fcd0acb393a nvmet: handle short reads and writes in the file backend
    dc91da78087df nvmet-tcp: only wait for in-capsule data for inline SGLs
    bf8973c51a0a9 nvmet-fc: reject duplicate queue IDs on Create Connection
    43e0a25276c63 nvme: reject invalid reconnect_delay sysfs values
    4937eda7ea3af nvme-tcp: require the R2T offset to match the data sent
    b0e4ad172dd3e nvme-loop: release the target request when SG setup fails
    062367fbd28d7 nvme-auth: use the parsed offset for the DH-CHAP key
    cd4a59124fd4c net: stmmac: re-enable on-chip parity checkers for XGMAC ASP 0x2
    4bcdea8c56232 net: stmmac: honour Rx checksum errors in the AF_XDP zero-copy path
    a16b00ad93c1e net: stmmac: dwmac1000: don't discard frames with only a checksum error
    a33c65cbe2cc7 net: microchip: encx24j600: Avoid unsequenced accesses to jiffies in encx24j600_tx()
    64404b65a5ffa net: gianfar: clear the pending Rx skb when freeing the Rx ring
    61d906b69737a net: e1000: fix warning in iounmap on probe failure
    af5154b735d38 net: bridge: fix skb leak of reinjected link-local frames
    b23c3f2a3c541 xfs: wait for direct I/O before swapping extents
    97fdde935029a xfs: break layouts before swapping extents
    1b1126be177c6 zonefs: ignore RLIMIT_FSIZE above LLONG_MAX in zonefs_write_check_limits()
    090bf8f8d8a9a xarray: fix index jumping backwards in xas_find()
    83ad2d2442929 x86/mce: Do not treat cache hierarchy errors as memory errors
    4323d1f53786c x86/apic/msi: Fix MSI interrupt affinity configuration
    4715e26783559 watchdog: npcm: fix sleeping clock call in restart handler
    2fc4da3bb12e5 vgacon: Fall back to the dummy console if mapping VGA memory fails
    584d33cbb5e97 tcp: Fix the SO_REUSEPORT bind cache admitting a conflicting socket
    07f4aff52ff8b spi: Fix runtime PM imbalance on pump transfer message error
    ab3d2732e653c selinux: check MAP_SHARED_VALIDATE mappings as shared
    818d588609e29 sctp: do not free a new asoc peeled off while sendmsg slept
    35e7976be6c12 ocfs2: serialize inode journal access with shutdown
    7bf1802ec5f9a ocfs2: advance locking_state through the live cursor
    fc950ac7ed9c2 ocfs2/dlmfs: keep the superblock alive during lock work
    b86c37ada17ae parisc: irq: Trace hardirq state in do_cpu_irq_mask()
    c32d7d070c9a6 parisc: Fix register corruption in 32-bit dynamic ftrace
    8f6e01d65fc54 scsi: sd_zbc: Cap zone report count by buffer size
    dd7fa84449747 scsi: rdac: Keep the error status when controller lookup fails
    21482ac7a787d scsi: mpi3mr: Validate reply frame size bounds
    60ec88dca07e9 s390/dcssblk: Initialize device semaphore before sysfs registration
    2bc32dddf763d s390/appldata: Fix error handling in appldata_generic_handler()
    3f5d63473c4f3 powerpc32/modules: Reserve a PLT entry for ftrace_regs_caller
    f2991898d276f powerpc/xmon: Avoid unsequenced accesses to tsk in show_task()
    340fcf4256162 powerpc/eeh: NUL-terminate force recovery input
    61b96700ecbbc RDMA/srpt: widen the indirect RDMA context counters
    bda7eb4891c60 RDMA/srpt: reject zero-length buffer descriptors
    dd931bbc8a5bb RDMA/srpt: bound the indirect descriptor table to the IU
    98b50482fa3fd RDMA/siw: Fix use-after-free in siw_mem_id2obj()
    0b13c011583d8 RDMA/mlx5: Fix DevX umem page size truncation for pages >= 4G
    b8c2213000be4 qca_spi: Avoid unsequenced accesses to jiffies in qcaspi_netdev_tx_timeout()
    ba98532e1c25a PPC32: Fix hard_irq_disable to follow tracing and lockdep state
    9f6583f59db2a mm/migrate: move NR_FILE_THPS on cross-node migration
    0e232fc482aec mm/filemap: stop fault-around when the walk steps back
    9458e7e954272 mm/damon/core: reset watermark wait state on each iteration
    43f167f790109 KVM: PPC: Book3S HV: XICS: Update irq_type for cleanup to work
    345c3aa87595f KVM: PPC: Book3S HV: XICS: Avoid NULL ptr deref in kvmppc_xive_cleanup_vcpu()
    88ea794432732 KVM: PPC: Book3S HV: Take SRCU read lock around kvmppc_h_page_init() call
    744527bcb637f KVM: PPC: Book3S HV: Ensure that calls to idr_alloc are synchronized
    71498dc5074fb KVM: PPC: Book3S HV: Disable preemption around host-side HPT lock users
    16c43561b4050 KVM: PPC: Book3S HV: Avoid spurious interrupts caused by LPCR_MER bit
    88c2055bbd88a ipvs: validate cport in received sync records
    dd32ac24c91b3 ipvs: reject FTP control ports as data ports
    8cb23a852e66f ipvs: ftp: skip conntrack templates in ip_vs_ftp_out
    f888d4fc09444 net/tls: serialize context removal in tls_device_down()
    6c906835d3d10 mac802154: llsec: reject secured frames with security level 0
    718d614ffd319 ip6mr: prevent info-leak in ip6mr_cache_report()
    d6d6abe7ce0f8 Input: xpad - add support to Hori Real Arcade Pro 4
    577a9ffdb685b Input: trackpoint - add new TP JYT_NDT device variant id 7
    87a8c7bf20628 Input: goodix - reject a bak_ref length that cannot hold the checksum
    c57f4a4698c65 Input: da7280 - do not advertise FF_GAIN
    681d73fb0fc10 Input: cyapa - fix runtime PM leak in cyapa_update_rt_suspend_scanrate()
    ef677b306e27e hwmon: (w83792d) Fix incorrect struct cast in show_temp1() and store_temp1()
    f8e80535dd229 hwmon: (w83791d) Fix incorrect struct cast in show_temp1() and store_temp1()
    008edf6e5b87d hwmon: (sht3x) Fix overflow when writing alert limits
    6d7ffbb55add5 hwmon: (nct6775) Fix tolerance bitmask when reading REG_FAN_MODE
    b939649a67c06 hwmon: (nct6775) Fix swapped temperature tolerance register writes
    65c613bea6148 hwmon: (nct6775) Fix incorrect struct cast in beep callbacks
    772908b56677b hwmon: (dell-smm) Reject out-of-range pwm values
    09b93700f8179 hwmon: (ads7871) Add error handle from spi_setup()
    85322fcaff7e7 iavf: fix ASQ command buffer leak on init failure
    30fbec9f41753 ieee802154: require CAP_NET_ADMIN for SIOCSIFADDR
    57f01e2af4901 gpio: virtio: compute the line names size in a size_t
    ffa1ccb668bfa gpio: virtio: bound the line names block by its configured size
    82b37e3629c87 gpio: ljca: Validate the pin index of interrupt events
    7e7b5ba62758d fuse: skip dcache instantiation for readdirplus names with embedded NUL
    cab0e6fdd4d6f fuse: limit name size in listxattr
    ac9bf7f0a6181 fuse: fix possible UAF in fuse_direntplus_link()
    f8de0251c8ffc fbdev: vfb: Validate framebuffer geometry and memory size
    8d68c50f0a3f0 fbdev: valkyriefb: keep the framebuffer mapping size fixed
    fe475b74f2d2e fbdev: sstfb: Error out if pixclock equals zero
    ba111912ee063 fbdev: smscufx: keep the usb_device alive while ufx_data is in use
    5f96fb9eecd9a fbdev: smscufx: don't free registered framebuffer on probe error
    1493db5fa4ce9 fbdev: smscufx: allocate the size advertised in smem_len
    2287773d387f1 fbdev: radeonfb: reject a zero pixclock in radeonfb_check_var()
    43b0fe91570cf fbdev: macmodes: compare the pixel clock of each candidate mode
    4d2f05bcdefea fbdev: fm2fb: Fix iomem access
    e21d39103d28c fscrypt: Initialize ->ci_master_key before publication
    9fdfbe9359ae2 EDAC/i5000: Fix slot number passed to determine_mtr()
    439f0efe29fd5 dma: swiotlb: Serialize restricted DMA pool initialization
    5484fb8735563 dma: swiotlb: Properly tear down the default pool on exit
    1397eaf029481 dma-coherent: serialize reserved memory pool initialization
    c4c519455e50a cpufreq: CPPC: Set CPPC Enable register in cpu_init()
    cd2cc8bd70122 Bluetooth: MGMT: Fix runtime config status opcode
    109b77e82171f Bluetooth: hci_qca: clear qca_memdump when discarding dump packets
    217c549a61cb4 blk-iocost: Fix overflow in donation weight calculation
    c9a6bd7bcd392 ata: libata-scsi: fix the INC_512 bit test for SECURITY PROTOCOL IN/OUT
    d7bbd82ac4a5f ASoC: wm8962: Fix broken headset button caused by wrong guard constant
    d4ce2a90cc8d6 ASoC: qcom: q6dsp-lpass-clocks: Set driver data before registering clocks
    fb1959f1456f3 ASoC: qcom: q6asm-dai: reject compress rings larger than the DMA buffer
    572339d7134cb ASoC: qcom: q6apm-dai: reject compress rings larger than the DMA buffer
    04ce1d1cb557a ASoC: qcom: audioreach: only disconnect the route a mixer control owns
    ec1dc85b54672 arm64: kexec: use a typed entry to fix kCFI oops
    c678b35bb2128 ARC: io: work around GCC PR127718 in __raw_write{w,l}()
    ae529bda97bab ALSA: pcm: oss: Restore params flag after failed reconfiguration
    275be8edf9a8b drm/vmwgfx: close TOCTOU on guest_memory_bo in surface reference ioctl
    aaa1261097030 drm/vmwgfx: validate command body sizes before parsing
    959b208b31441 drm/vmwgfx: return an error when a shared GB surface has no backup buffer
    014058594eec4 drm/vmwgfx: log missing primary planes only once
    a8e6d34c09302 drm/vmwgfx: fix NULL pointer dereference in vmw_validation_bo_fence()
    3826768897dac drm/vmwgfx: do not hand the embedded sg_table to the PRIME core
    6f7f2083f441b drm/vmwgfx: bound MKSSTAT lengths before rounding to pages
    cb13536597a98 drm/vmwgfx: avoid underflow when stripping short GuestInfo replies
    0f7dab232bf07 drm/vc4: Start shader code at varying offsets in its BO
    e0ad47e4ae411 drm/vc4: Fix off-by-one in the shader record BO handle check
    4f26271aa04ae drm/vc4: Clear the slice caches before resetting a stalled GPU
    e63814116e0b9 drm/vc4: Check for a validated shader before reading its thread mode
    69a7b5ce3d7a8 drm/amdkfd: check CRIU SVM priv data bounds before allocating
    1201e9f25c07e drm/amdgpu: only unregister the ATPX handler if we registered it
    8eeaee8af39b8 drm/amdgpu: Fix VCE buffer size check for DPB and input surface
    3bc1bcc00cac7 drm/amdgpu: enable MGCG/FGCG/PERF_CLK for GC 11.0.2
    212abaecd3ca7 drm/amd/display: Fix logger leak on perf trace allocation failure
    dcbb6683c3487 drm/amdgpu/gfx_v9_0: Add gfxoff quirk for Lenovo Picasso 318F
    71e893f31f181 drm/amd/pm: send smu8 sclk level indices, not the level mask
    d5a8c95432727 drm/radeon: only unregister the ATPX handler if we registered it
    0744067b9fb6f drm/radeon: Bound GPIO I2C table entry count from VBIOS
    7e934b25bc27b drm/nouveau: do not return early from a synchronous VM_BIND
    e3527ad7533ec drm/meson: encoder_dsi: load ENCL gamma table while ENCL is disabled
    94d9527a7d6b8 drm/gud: avoid divide error in gud_stats_debugfs
    4975d13a34871 bpf, sockmap: Clear the redirect target after the stream parser runs
    1ec40ee2ebc56 gpio: mvebu: validate ngpios before use
    3efbcb212f10f gpio: davinci: use controller-specific MMIO for BINTEN
    918547469ddd7 tg3: Fix heap overflow in unbuffered NVRAM write path
    1bf45d0c2d931 tg3: Skip management FW version when APE firmware is not ready
    c459fae426da8 tg3: Don't fail probe if 31-bit coherent DMA mask is unsupported
    faaf07b17abb0 net: dpaa2-eth: fix objtool warning and logic bug
    a77a82a8a5594 bpf, sockmap: Hold the psock of the work in sk_psock_backlog()
    ba5cffbc2b117 bpf: Keep the MAC header in bpf_skb_change_tail()
    0bf982d428a8b bpf: Fail loads from a network header that was not set
    66e95cf1b206e bpf: Clear the data that bpf_msg_push_data() adds
    670b074e5a6c8 bpf: Zero bpf_list_head in copies of map values
    d788f4201562e bpf: Require CAP_PERFMON for dumps of xlated insns
    0c394e7a130c7 bpf: don't skip other information if xlated_prog_insns is skipped
    15cea999a6110 bpf: Fix reads past an enum in prints of BTF data
    c6d81feeddebe bpf: Add the symbol of a prog before its id
    55c4157736d28 bpf: Do not allow bpf_d_path() by an id of another BTF
    4c53d1b89644b tcp: Don't clear saddr before ->put_port().
    22d4aa2b850ef ipv6: mcast: do not pass uninitialized bytes to dev_mc_add()
    102d39722bd34 ipv4: fix conntrack defrag forwarding after ip_frag_reinit()
    b0609caaae5d8 net: systemport: accumulate the DIM packet and byte counters
    4edcbf74b9350 net: systemport: restart DIM from the default profile on start
    9d89ce5600135 net: bcmgenet: reset the Rx discard count with the ring
    104e2cb1eb985 net: bcmgenet: accumulate the DIM packet and byte counters
    219c2a0d08600 net: bcmgenet: keep DIM from getting stuck after close or suspend
    ffab8e64c7d1b net: bcmgenet: use napi_complete_done return value
    f16cc17c1bfed linux/dim: move useful macros to .h file
    89f250b521bac net: dsa: b53: fix mirror port encoding on BCM5325 and BCM5365
    a639ef53d0601 net: dsa: b53: use the correct override register 2 Gbps bit
    11056ed3e124b net: dsa: b53: fix the SRAB grant timeout check
    2de94141ce13f net: dsa: b53: initialize the jumbo frame size register offset
    1db06fd4757e0 ftrace: Fix lost recursion records in ftrace_record_recursion()
    22107a5f717aa net: sock_reuseport: Check program type on the migration path
    9d897f449323f jbd2: set JBD2_LOADED under j_state_lock
    a185f0645b022 btrfs: fix delayed inode count leak after failure to delete inode ref
    77cf28d823959 btrfs: unfold transaction abort at __btrfs_update_delayed_inode()
    0f7bc3b2cab82 btrfs: do not utilize goto to implement delayed inode ref deletion
    5a45810bf6ea3 btrfs: abort transaction on failure to update inode after hole punching
    f62adcc50e4eb ASoC: SOF: control: reject out-of-range enum values
    a8da2b929a209 ASoC: fsl_easrc: fix context ownership on repeated hw_params
    d2f41139f27cf ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params
    524417ed73424 btrfs: wait for a grace period before freeing a new device
    47c3f206020e7 btrfs: send: fix invalid access to inline extents in clone_range()
    af0d3ce314a3e tun: flush uc and mc addresses in TUNSETLINK
    8a31193a8d2a7 chardev: GPIO common access methods: repair non-kernel-doc comment
    0495640d7ffd9 s390/cert_store: Only allow the kernel to create cert_store_key keys
    c4c3037763f61 tools: gpio: Return success after monitoring requested events
    9d10976f6de45 tools: gpio: Preserve device listing errors in lsgpio
    67319eb5d673a tools: gpio-hammer: Accept the maximum number of line offsets
    e7e2e0e8374e4 tools/bootconfig: Use the registered global tracing parameter names
    fdd2f7a2844f0 ALSA: hda: intel: Release i915 power also when delayed probe fails
    146ca8d4b56e5 ice: allow reading the last byte of the NVM and Shadow RAM regions
    49ef78d1bf0c5 ice: use global queue index in TC to-queue offload
    9f4c78053fe58 net/mlx5: E-Switch, skip vport change work for disabled vports
    956b26fda7814 net: do not run out of frags in alloc_skb_with_frags()
    8f86ef4831ed8 riscv: efi: Map runtime MMIO with device attributes
    cb92c7b7fac33 net: qrtr: ns: keep notifying local servers after a failed send
    75770e67b51f4 net: qrtr: ns: Ignore ENODEV failures in ns
    b4e6c82f8770a scsi: ufs-mediatek: Restore the M-PHY power state when va09 disable fails
    ded75446814fa net/mlx5: DR, Fix out-of-bounds write when sync to HW fails
    cded972e7264a net/mlx5e: Release FIB event work flows before dropping RTNL
    287289246fd86 net: marvell: prestera: disable port before changing its MAC mode
    cc36e227db3cf ipv6, calipso: fix data-race in calipso_cache_add() bucketsize check
    f8f9bba14f0cc ALSA: pcm: Fix potential ABBA deadlock at snd_pcm_action_nonatomic()
    e684a0810e749 ALSA: pcm: Use guard() for locking
    0f2c9eec722b5 ALSA: pcm: Use CLASS() for fdget()/fdput()
    0fcbf9cff93b3 ALSA: pcm: Use automatic cleanup of kfree()
    00d30f061880f Bluetooth: MSFT: Only enable the advertisement filter with monitors
    ff9e9783c8d89 Bluetooth: MSFT: Record the filter state on Command Disallowed
    9ab57facab4c9 usb: cdns3: report endpoint reset timeout
    c2a9a3658eb57 HID: letsketch: skip string descriptors the firmware does not implement
    b117a6e2e0b41 HID: sensor-hub: Remove clients before stopping hardware
    9f5b4895ac0fe HID: sensor: custom: Register enable attribute after misc device
    9a329b0d81f77 HID: sensor: custom: Serialize misc device reads
    79399a654b9e2 HID: sensor: custom: Fix state lifetime during removal
    b3fb85f614a37 HID: hid-sensor-custom: Convert comma to semicolon
    446feb00f266d HID: hid-sensor-custom: Convert to platform remove callback returning void
    3c00070067b04 dmaengine: rcar-dmac: Add missing dma_descriptor_unmap()
    96df7ea5e7f00 dmaengine: rcar-dmac: Fix PM usage counter imbalance
    1f3128e060685 dmaengine: idxd: Free the minor number when cdev setup fails
    1293a781d7b70 dmaengine: stm32-mdma: Fix runtime PM reference leak in pm_suspend
    be7676f0afe95 net: bcm4908_enet: order the TX ring index accesses
    e196bf4a580e4 net: bcm4908_enet: publish the buffer address before OWN
    80f1fd1fce24e net: bcm4908_enet: unmap RX buffers on stop with their mapped size
    a5e04ff2644bf net: bcm4908_enet: unmap the buffer of a dropped RX frame
    e6efb3e4b2f17 net: bcm4908_enet: release the TX ring on stop
    7b512bb6c6a92 net: bcm4908_enet: drop a TX frame whose DMA mapping failed
    54b83e34b4b56 net: bcm4908_enet: fix the TX ring wrap
    b17256e344e10 cxgb4: allocate the full ethtool filter location array
    a7e1e3ccc469a HID: sensor: custom: Disable sensor before hub close on removal
    81753c19f320b HID: sensor: custom: Set owner for misc device
    85b0387437e1a HID: sensor-hub: Synchronize callback removal with raw events
    0c94dca692ff4 Bluetooth: hci_core: Don't fail removing a monitor unknown to the controller
    fed007aab0191 Bluetooth: MSFT: Free the response of the monitor commands
    a2bb892b246af Bluetooth: hci_core: Hold hdev->lock when removing advertisement monitors
    a56546fd4706c Bluetooth: MSFT: Protect the event prefix with hdev->lock
    6a8c5585a4bbd Bluetooth: mgmt: Fix mesh transmission locking and lifetime
    8107d506e7d79 Bluetooth: L2CAP: Don't use uninitialized EFS in l2cap_parse_conf_rsp()
    9a63dbec0ac22 Bluetooth: mgmt: Reject zero multi advertising rotation duration
    e90566740ace8 s390/cert_store: Initialize ism array in query_diag320_subcodes()
    1f2fd3fd2b740 s390/cert_store: Fix out-of-bounds read in pr_dbf_vce()
    b97ade9ff7fde s390/cert_store: Fix max_vcxe_length output in pr_dbf_vcssb()
    4b37cc1463926 s390/cert_store: Validate hash length in check_certificate_valid()
    8f1d1aa4a0e97 s390/cert_store: Do not search the process keyrings for the cert_store keyring
    0eba1bb38e813 s390/cert_store: Fix keyring refcount handling in get_user_session_keyring()
    ad099c7334ec6 s390/cert_store: Fix error handling of get_user_session_keyring()
    2b40c1b84cd1d s390/cert_store: Remove unnecessary static specifier in create_cs_keyring()
    4fdc863c0093a s390/cert_store: Fix potential use-after-free caused by find_cs_keyring()
    9d0ce01a00ff8 s390/cert_store: Fix cs_keyring reference leak in fill_cs_keyring()
    7d71d0e07f7d7 s390/cert_store: Check key_lookup() return code in invalidate_keyring_keys()
    041126db7ac13 Bluetooth: hci_event: Validate sent command length in LE Set Ext Adv Enable
    cdd5d8481e0b7 Bluetooth: SMP: Don't create the BR/EDR channel while unregistered
    27bd9f23f7c55 Bluetooth: SMP: Check smp_data before using SMP_DEV()
    8cc94f3e103be Bluetooth: SMP: Serialize link key updates from smp_notify_keys()
    2b7453e5806aa Bluetooth: hci_event: Fix not using key encryption size when its known
    aff36b8ca70be Bluetooth: hci_sync: Hold hdev->lock in hci_schedule_adv_instance_sync()
    1bfe139b4d7b3 Bluetooth: hci_core: Take req_sync lock in hci_power_on()
    8716ac963e836 Bluetooth: mgmt: Fix read_index_list() buffer overflow
    bc6c5434c44c0 phy: rockchip: snps-pcie3: Raise the SRAM init timeout
    7ee10974db840 scsi: ch: Remove the minor from ch_index_idr after device_destroy()
    6e1a524d2ee5f scsi: ch: Make ch_sysfs_class constant
    93935631979c0 ksmbd: sign the last response of a compound that ends early
    1b61591bef894 phy: ti-pipe3: Fix clock leaks in init/exit error paths
    41834af8a0639 phy: ti-pipe3: Fix EPROBE_DEFER handling for clock resources
    aa824ab1cbb6d phy: ti: pipe3: Fix clock resource leak on probe errors
    0ffa69ea15f83 phy: ti-pipe3: Fix ignored clock enable return value in init
    24ec5d87eb628 phy: ingenic: fix unbalanced regulator disable in exit
    0859b213ebb49 selftests: drivers/s390x: Select uvdevice tests using the target architecture
    1fa830800eee0 irqchip/gic-v4: Use a separate lockdep class for vPE doorbell IRQs
    67851d6daee81 reset: scmi: Set the device for the reset controller
    3e7ec6653afc6 irqchip/gic-v4: Unwind what its_alloc_vcpu_irqs() allocated on failure
    f09ae23fa1566 irqchip/gic-v4: Clear the domain and fwnode pointers after freeing them
    bf5b69414a3f0 memory: tegra: Shut down Tegra210 EMC timers before teardown
    931ad6773ebde soundwire: qcom: disable the interrupt before gating the clock
    3a1758cb75109 firmware: arm_scmi: Unregister notifier on enable failure
    8a3293e1128a1 HID: vivaldi: avoid redundant feature report reads per usage
    32ee86aea0cd5 HID: vivaldi: Extract feature report value directly in vivaldi_feature_mapping()
    fa1560321df48 firmware: smccc: Provide stubs for HAVE_ARM_SMCCC_DISCOVERY=n
    0f98a8093ff47 Revert "wifi: ath10k: Stop unanswered temperature reads"
    304be3f1d340e iio: inv_sensors: do not compute period estimation when updating odr
    88dca552632de iio: inv_sensors: fix estimated value larger than interrupt timestamp
    9699c9b589df5 iio: inv_sensors: prevent timestamps going back in time in transitions
    5abb44561556b iio: inv_sensors: improve period measurement by using a longer delay
    581bd0c1cb9fb iio: inv_sensors: better timestamp alignment when using watermark
    0ef2478b9d881 iio: inv_sensors: convert to kernel types
    4c7106230d6a4 iio: common: fix spelling mistakes in comments
    ee20711460e01 iio: invensense: Prevent possible integer overflow while multiplication
    7d37b740a314f mm: fix uprobe pte be overwritten when expanding vma
    caef878ddd5a9 ipvs: honor the overload state and do not enter it forever
    5667945759d8c ipvs: read flags and seqs in master atomically
    ad5aa362426a8 usb: typec: qcom-pmic-typec: drain cc_debounce_dwork if port_start() fails
    dbdcb2e6cb5f4 usb: typec: qcom-pmic-typec: disable cc_debounce_dwork on stop
    abdd626883398 usb: typec: qcom-pmic: fix use-after-free on late probe errors
    77377176ff79e SUNRPC: Don't retry using the same source port if connection failed
    037674f68e36c iio: humidity: hid-sensor-humidity: Use per-instance callbacks
    9947c08f1717e iio: imu: inv_icm42600: fix parsing of all FIFO frames for odr change
    d059c682164ce w1: w1_therm: lock the list of slaves for the bulk read
    c0c500be3eb9d usb: dwc3: xilinx: re-assert resets on ZynqMP init error paths
    c66b91187b72a usb: dwc3: Always deassert xilinx resets
    45344fc6e382e usb: typec: ucsi: acpi: Assume UCSI 1.0 on HP ZBook 8 G2i 14
    eb927eb59b846 serial: rda: free the interrupt on shutdown
    9fbd231a9e9e8 serial: rda: Use port lock wrappers
    8ff5340ed7674 dm snapshot: fix discard_granularity unit in snapshot_io_hints
    e60bf2d8e29fc dm-verity: don't restart or panic on errors during system shutdown
    0485e5fb68c86 smb: client: hold server ref while queueing reconnect work
    5fa237f3c3b6a ovl: bump the impure dir version when linking a file with origin
    38867fdb17322 ovl: fix leak of lowerdata redirect on ovl_get_inode() failure
    3627ce071b2d3 ovl: do not read the flags of a put upper dentry in lookup
    7e7576ba37bd9 Revert "ALSA: hda/realtek: Fix silent speaker on Higole F9B"
    bbaa666421652 mm: list_lru: fix UAF for memory cgroup
    edb71bf09cc4e ACPI: PM: Avoid initializing power management for absent devices
    977efe6d1d66e iio: temperature: hid-sensor-temperature: Use per-instance callbacks
    408b096f12250 iio: adc: ad7923: add the AD7927 to the SPI ID table
    82534a177f979 dm: fail a REQ_PREFLUSH bio with data when its preflush fails
    a72171b00b4bc dm: fix use-after-free when dm_get_device() widens the open mode
    ecbe46c092391 dm cache: validate the discard block size before narrowing
    9b32302f779c7 smb: client: validate descriptor headers before query result allocation
    e3fc84adbce9c smb/client: Prevent error pointer dereference
    825293d1b8602 nvme-tcp: fix usage of page_frag_cache
    feb5e7e1f7043 usb: gadget: u_serial: pin ports while TTYs are installed
    405ca17201224 selftests: net: reuseport_bpf_numa: include stdbool.h
    bef9198a023b7 tracing/probes: Enable newly appended probe when target event is enabled
    3f94937ab200e cpufreq: Fix updates of cached resolved frequency and index
    9f23afe15d0f8 cpufreq: Avoid redundant target() calls for unchanged limits
    163d3d717963a cpufreq: Introduce policy->boost_supported flag
    c2a24afd9ab8f pNFS: avoid repeatedly cancelling I/O for the same lseg
    cee02d0688571 cpufreq: Improve suspend-resume synchronization
    f623a73781878 netfilter: nf_dup: preserve guard across NFQUEUE reinjection
    6c98cbb217ffc kprobes: Switch ftrace ops when adding probe with post_handler
    24f749e05fcc9 kprobes: Validate re-registration earlier in register_kretprobe()
    b462b61eaef00 kprobes: Fix error return and slot leak in __register_kprobe()
    882ede6f7e33e kprobes: Adopt guard() and scoped_guard()
    fe45ff407eaea tracing/probes: Fix BTF bitfield parsing and out-of-bounds buffer write
    4a25e753d0037 Bluetooth: L2CAP: Only accept LE responses to outstanding requests
    f3bc527a98353 mm/page_alloc: remove the zone_spans_pfn() check from get_pfnblock_bitmap_bitidx()
    c3e16982367f3 mm/page_alloc: don't undo another isolation in alloc_contig_range
    cb07369d009a8 mm/mempolicy: read the zoneref slot once in mempolicy_slab_node()
    641e9ca6cab62 mm/page_alloc: retry alloc_contig_pages() when the zonelist is rebuilt
    1e7a85fb21db1 mm/hugetlb: retry the pool walk when the zonelist is rebuilt
    0940bccbca83c mm/page_alloc: retry allocations that raced with a zonelist rebuild
    48cdbd1a3d02b mm/mmzone: read each zoneref slot once when filtering by nodemask
    1d93fd9973b85 gpio: mvebu: fix sleeping-while-atomic in mvebu_gpio_level_irq_mask()
    fd92bf6c85e15 gpio: mvebu: name regmaps to fix debugfs collisions
    666a3c9e71105 wifi: mac80211_hwsim: ignore non-generic netlink releases
    d64ced33849a8 ksmbd: skip metadata-only opens in sharing checks
    b00acea58a204 sched/core: Do not touch SMT siblings that have not joined the core yet
    50ae3749a1945 s390/dasd: Re-initialize RCD buffer with "V1.0" before every start
    e9207f13d9e93 hwmon: (nct6775) Handle dual use registers
    2b8f5e12fc06c arm64: suspend: Only track cpuidle context for idle tasks
    2f130e8496396 arm64: suspend: rely on daif helpers to handle PMR
    5a4216fff1813 tcp: free saved_syn after an RCU grace period
    46c97e507582e KEYS: Protect pkey method checks against type removal
    327a70c1b6b8e keys: keyctl_pkey: replace BUG with return -EOPNOTSUPP
    0f21b82b97302 mtd: core: avoid double-free of OTP NVMEM device
    6ab135d9948c9 ALSA: seq: Don't leak the extension cell pointer in the bounce payload
    fa4bcf678db50 rds: tcp: unregister sysctl before tearing down listen socket
    d96e199482758 KEYS: Expand key->{datalen,quotalen} to unsigned int
    2248fd7f1dd14 iio: proximity: sx9360: fix sampling frequency write and available range
    4856bd8d32c2a ipv6: Remove IPV6_ADDRFORM.
    49c7a2ac9f830 tools/bootconfig: Close only opened braces in compact output
    b44eb56e89b35 Bluetooth: btusb: fix use-after-free in force_poll_sync
    b5c7115bc47df comedi: comedi_bond: Fix leak of opened device references
    a8a3df1923eba media: verisilicon: Fix kernel panic due to __initconst misuse
    a8605870f4150 ksmbd: refuse to read a handle that is not open for reading
    19dd3461ee0ee ksmbd: pin parent dentries in SMB2 CREATE ACL path
    1565386a90074 net: wait for in-flight device unregistrations before netns dismantle
    78ad20cba52bd xprtrdma: serialize unmap_sync with xprt_disconnect
    9e9ae62104338 nfsd: fix possible badness in FREE_STATEID
    0033c55207f39 xfrm: Don't clobber inner headers when already set
    60474de5aaa30 tracing/probes: Reject array count on non-dereference string sources
    2e3161fba85cd tracing/probes: Fix user-space dereference string array store type
    5c0d72f5c7caa tracing/probes: Fix missing BTF kind checks in char pointer/array helpers
    86eadff7a0800 sched/uclamp: Reject clamp values above SCHED_CAPACITY_SCALE
    10fd1568682fb sched/deadline: Fix spurious -EPERM for migration-disabled tasks
    79da4bce57461 watchdog: npcm: fix clock prepare leak when setting timeout on a running watchdog
    a89f54fe6d9b2 watchdog: npcm: Remove unnecessary NULL check before clk_prepare_enable/clk_disable_unprepare
    b150ecb2f3a67 spi: tegra210-quad: Track DMA mapping state
    fe8b6c219766f tpm: flush timeout work outside buffer_mutex to avoid deadlock
    398dde24ef298 fs/splice: clamp an over-reported write_iter result
    a542079dd5d43 gtp: free the skb after handling an echo response
    32c750f003d2c vsock/virtio: clear vqs[] to avoid a UAF on a failed PM restore
    6fbb53b6e50c7 errseq: don't let errseq_check_and_advance() hide later errors
    7e8c40f028ab8 errseq: eliminate special limitation for macro MAX_ERRNO
    a430ae226731e mmc: sunxi: fix clock and runtime PM leaks on probe failure
    1860438778782 mmc: sunxi: Use devm_mmc_alloc_host() helper
    fe51be07ddb38 mmc: omap: synchronize clock timer before disabling fclk
    d093cfc4c052f ALSA: hda: Fix [codec] ID matching in patch files for IDs with bit 31 set
    0908f5d239bf6 mmc: jz4740: Remove the host before resetting the controller
    bf499d99d4fe7 iio: imu: inv_mpu6050: fix swapped accel and gyro startup times
    18b3b64e6a6c8 iio: proximity: sx9500: ignore event config writes that don't change state
    53c1ab9ec28c9 iio: common: scmi_sensors: fix truncating 64-bit divisions
    01f370893b7db Bluetooth: hci_core: Fix not checking skb length on hci_scodata_packet
    7a69a41083b73 tcp: Set unhashed_state in inet_twsk_hashdance_schedule().
    e2d53d290e07d tcp: Do not allow buggy transitions between ehash and lhash2.
    7c22ed6992c95 serial: sh-sci: Check that the DMA cookie is valid
    65ba1c83e4afa wifi: mt76: mt7915: clear wcid mask under mutex after RCU pointer clear
    f590f79959d99 dm: fix infinite loop in dm_blk_do_report_zones()
    aa274607237a0 sched/core: Fix cpuset_mutex double unlock in __sched_setscheduler()
    b8e6893726d7a net: gro: do not undo remote checksum offload on merged packets
    897fc9de56549 tcp: do not coalesce segments after FIN
    f43d40cc56659 net/smc: fix link group ownership in handshake abort
    161ebf5bbbeb3 mm/page_alloc: snapshot the preferred zone against shrink rebuilds
    6b4d69800adf7 mm, page_alloc: pass zone pointer to trace_reclaim_retry_zone
    d8b05d3ff672d mm: improve code consistency with zonelist_* helper functions
    bd22cf656d220 net: ipv6: keep room for the mac header in dst_dev_overhead()
    7bbeea79d4b4b perf/bpf: Don't call bpf_overflow_handler() for tracing events
    d33c7e9d21600 perf/bpf: Mark perf_event_set_bpf_handler() and perf_event_free_bpf_handler() as inline too
    13ea0d91e2c70 perf/bpf: Change the !CONFIG_BPF_SYSCALL stubs to static inlines
    2501ee3b97118 perf/bpf: Allow a BPF program to suppress all sample side effects
    f619b57a685f9 perf/bpf: Remove unneeded uses_default_overflow_handler()
    7c35f6b9fb02e perf/bpf: Call BPF handler directly, not through overflow machinery
    8560adecac4e5 perf/bpf: Remove #ifdef CONFIG_BPF_SYSCALL from struct perf_event members
    829d9e6505cdd perf/bpf: Create bpf_overflow_handler() stub for !CONFIG_BPF_SYSCALL
    1aea4aa5bc178 perf/bpf: Reorder bpf_overflow_handler() ahead of __perf_event_overflow()
    08ce6d6cb3b37 bootconfig: Trim unquoted values at end of file
    150ffe5293dc5 fs/stat.c: avoid harmless garbage value problem in vfs_statx_path()
    78da9537783ae cpufreq: Preserve global boost state on failed updates
    e54cfea054603 Bluetooth: btintel: Check if controller is ISO capable on btintel_classify_pkt_type
    1817fedcffe0e perf/x86/amd/uncore: Avoid PMU registration if counters are unavailable
    f3a42ac413961 powerpc/watchdog: disable watchdog when watchdog_thresh=0
    6f728db8dde78 tcp: fix NULL pointer dereference when restarting a Fast Open listener
    8b020d84fea9e nvme: fix deadlock on nvme_subsystems_lock in nvme_init_subsystem()
    2cc9588e105c3 sctp: fix skb_over_panic when adding addresses with a pending delete of another family
    7565e4b3fb581 blk-mq: take quiesce_lock when removing a queue from the tag set
    11c0a08ab4dc3 fou: reserve headroom before pushing the encap header
    a1b22d3480630 iio: trigger: Return an error when the trigger has no free irq
    455970bea4fb4 iio: trigger: free the trigger ID after device_del()
    dd726dd13b23d iio: temperature: mlx90614: Fix dual channel probe condition check
    b2db8a24142d8 iio: proximity: sx9324: fix out-of-bounds read of scan period table
    7c170ac348cdd iio: magnetometer: mmc35240: leave cache-only mode before the cache sync
    ffc222842d237 iio: light: vcnl4035: Fix reversed ALS mode bit
    0e03c19005d6e iio: light: tsl2591: don't divide by zero
    f03dc3dc9383f iio: imu: kmx61: reject duplicate event disable
    c707f4b3bf833 iio: imu: inv_mpu6050: fix magnetometer scale of Y and Z axes
    7a83a83c26835 iio: humidity: am2315: fix negative temperature decoding
    3a3a9dc8b8693 iio: hid-sensors: fix fractional part for unit exponents -7 and -8
    2f3d0495062ed iio: hid-sensor: Fix scale for magnetic north heading
    36ab3582f0ff4 iio: gyro: bmg160: reject duplicate event disable
    85767a6d232ea iio: dac: mcp4725: Update the cached DAC value only on success
    4515580a89ce7 iio: atlas-ezo: Fix humidity channel read support
    83ff6cabe5af1 iio: afe: rescale: expose offset if rescaler or source has one
    d8f04a9756bad iio: accel: kxsd9: Fix potential use-after-free on removal
    f3def9c4b5dbe dt-bindings: iio: adc: Add syscon property for multi-SCU SoCs
    d8d449c882481 USB: serial: io_edgeport: serialise MCR accesses
    ab77f46cafd4b USB: serial: io_edgeport: fix potential use-after-free on disconnect
    f7cd36b9493e9 USB: serial: io_edgeport: fix potential fifo corruption
    89ef6546ece87 USB: serial: io_edgeport: move initial termios update to open()
    91e13c2ba8c32 USB: serial: io_edgeport: fix potential NULL-deref at open
    b396aaf41a4b3 USB: serial: io_edgeport: fix potential close() use-after-free
    50a3759f65fd3 USB: serial: io_edgeport: fix NULL-deref on early status
    0cc2f37ecf4cd USB: serial: upd78f0730: fix NULL-deref on hangup
    da9ddfdf5b23e USB: serial: sierra: validate URB length in instat callback
    fa473020c6fb1 USB: serial: garmin_gps: validate packet data length in nat_receive()
    f947ada904134 drm/amdgpu: fix the error handling of amdgpu_vm_init_entities()
    dd5c1938caede w1: w1_therm: leave the slaves of other families alone
    b3cabe48b9d2f w1: use the bus mutex for the "rw" file
    031d87c1dd930 w1: remove the master's files before taking its locks
    46fd3aafe62af w1: netlink: drop the slave after the bus is unlocked
    d8e87c9245b05 w1: ds28e04: use the bus mutex to talk on the bus
    ba04054999b4c w1: ds2805: use the bus mutex to talk on the bus
    4eaf1e0e66884 w1: ds2482: set the strong pull-up with its byte
    9a38892bb0969 w1: don't hold list_mutex while a slave is torn down
    c52b696c2097a usb: dwc3: xilinx: fix system suspend and resume PHY handling
    3e71631481c6e usb: dwc3: gadget: Wait for End Transfer completion on ep disable
    a603fac532dfd usb: dwc3: gadget: Track a timed out End Transfer
    f957f075af672 usb: dwc3: gadget: Reset endpoint flags on controller start
    9aef3aebd8bf1 usb: dwc3: gadget: Reject requests to a disabled endpoint
    24fcc4d4c4a59 usb: dwc3: gadget: Recover from End Transfer timeout
    1aa8272a3dcfd usb: dwc3: gadget: Issue no-op Start Transfer only for stream endpoints
    a5b4fc6a9d975 usb: dwc3: gadget: Clear delayed stop on End Transfer completion
    def89e0f27b16 usb: gadget: u_serial: fix NULL deref in gs_close() after failed open
    a6126471b9bc6 usb: gadget: f_ncm: restart the TX timer if the TX freelist is empty
    02024a4a53eb5 usb: gadget: f_midi: fix UAF race during IN request handling
    e4f56b3f1edf4 usb: gadget: f_mass_storage: take filesem in nofua store to fix backing-file UAF
    e2434cb70d19d usb: xhci: disable the correct slot on alloc_dev failure
    0049e585c1802 usb: typec: ucsi: Set ucsi->connector before enabling notifications
    08f8ee53333f6 usb: usbtest: prevent divide by zero in simple_io() with zero length
    f8eb4d093d496 usb: uas: ignore UAS for ASMT135x bridges (174c:55aa)
    7fcd2f8b2004d usb: typec: nb7vpq904m: Set client data in probe to avoid crash on remove
    0c1868a665328 usb: typec: mux: fsa4480: Keep the USB 2.0 switch on in DP-only modes
    d8b7f9f180bd4 USB: serial: oti6858: fix the teardown order in close
    d6d8ef5e3e15b USB: serial: garmin_gps: fix deadlock on reset request
    a633a135d70dd usb: pci-quirks: always assert xHCI OS ownership
    4c382d43fb717 USB: cdc-acm: fix NULL-deref on hangup
    98305cbc15a6a tty: fix misapplied compat_ptr() in tty_compat_ioctl()
    6b84b0af6d533 serial: samsung: put the previous baud clock
    d9915e9bff9c7 serial: samsung: don't leak the tty on an RX IRQ
    cbf3bcd96c7e8 serial: 8250_lpss: don't divide by 0 above 6.25 Mbaud
    92d1cb8bc2443 misc: vmw_vmci: wait for callbacks in event unsubscribe
    6328918103ff2 misc: ibmvmc: initialize HMC state before device registration
    208d28cfa8775 misc: bcm-vk: fix DMA allocation memory leak
    05f46a023d8be iio: hid-sensors: fix a division by zero
    12de3f9771fa8 iio: addac: ad74413r: fix the values of set_multiple
    ef75c572f749a comedi: vmk80xx: report failed transfers of the K8061
    4d5f84d202fc4 comedi: ni_tio: Fix overflow of the clock period
    0fbc3e505923a comedi: ni_660x: don't poll without a DMA channel
    9ade247f0118b comedi: addi_apci_1500: fix clearing of the gate enable
    52d776ec26fef vt: serialise the producers of the flip buffer
    a5799985f8875 dm-thin: fix parsing of feature arguments
    a0ae10276ffc6 dm-thin: fix leak if __set_snapshot_details fails
    7810af34b5c14 dm-thin: fix data corruption if discard races with regular I/O
    a3022863639bc dm-raid: bound array_position before indexing failed_devices
    0d2e3d8667024 dm-integrity: don't attempt to commit journal on disabled device
    7644a9a35ad94 dm-integrity: don't recalculate with HMAC because of a dirty bitmap
    a81dcf322a99f dm-crypt: defer async write submission to write thread
    a2ac5c0ea9e5a dm-cache: fix ending a cursor that never began
    bd8bea4746cdd dm-cache: fix NULL pointer dereference on open failure
    da41ec2b3da68 dm zoned: do not reclaim a random zone into another random zone
    29ac1cc05a740 dm zoned: back off when reclaim cannot make progress
    324d9deb8ed0f dm snapshot: fix discard writing into the next COW chunk
    bcaf6785e4848 dm snapshot: split discards on chunk boundaries
    e2c1484bf51c4 dm persistent data: don't leak bufio buffer if find_leaf fails
    0d2b70ec203cf dm persistent data: don't ignore writeback errors
    28727c2dee789 dm persistent data: test return value of node_copy
    5785aaf23e773 dm-sysfs: fix misbehavior if kobject_init_and_add fails
    41a6e6737d124 dm thin: avoid wrapping no_space_timeout
    231ad19105abd dm mpath: cap queue_if_no_path_timeout_secs
    a37cf65374257 dm mpath: fix buffer overflow in parse_hw_handler()
    ca7beb5f0e1d2 dm crypt: fix use of uninitialized percpu_counter in ctr error path
    363aaa9d7f4f2 dm cache: reject kcopyd client destory if it setup failed
    9373f7ab39b4f dm log userspace: drop the device reference on error
    cac32b5b6e3e3 smb: client: skip NULL channel in __cifs_put_smb_ses()
    7ae6dc570b8fd smb: client: hold the inode across cifs_oplock_break()
    adb03600422f1 smb: client: flush deferred handles of other names before a hard link open
    037938b69e11e smb: client: fix out-of-bounds read in dfs_parse_target_referral()
    1edd651a1cc81 smb: client: don't block dying tasks waiting for writeback on fsync
    b7c0cfb995397 smb: client: don't block dying tasks waiting for writeback on close
    8268876ceb186 smb: client: compare owner and group SIDs using their encoded lengths
    9ac86d61b9783 smb: client: bound invalid NTLMSSP signature diagnostic
    02ed85297cc93 ovl: return EIO if the lowerdata is missing
    a771e6f39195d ovl: report the requested redirect_dir mode in conflicting options
    f9098c7b41a21 ovl: reject different lower idmaps on the same fs
    525ad8f8f2de5 ovl: do not always clear absolute_redirect
    96bc38cb4c4d3 gpio: sodaville: fix use-after-free bug when registering the irqchip
    5f0396b36fca5 gpio: rockchip: Fix debounce arithmetic for GPIO v2
    7e670ef05b892 gpio: brcmstb: fix UAF after IRQ domain setup failure
    ae17f2f381663 wifi: mac80211: bound pending OCB station allocations
    893935ac5b8b5 wifi: mac80211: bound pending IBSS station allocations
    cc3d265c1a75e wifi: mac80211: restore dormant links when link updates fail
    91b9b46f9c3a9 wifi: mac80211: recheck the OCB station limit before insertion
    4c82d68766579 wifi: mac80211: recheck the IBSS station limit before insertion
    b2d855fbbad43 wifi: mac80211: recheck injected headers after removing FCS
    1585483c19590 wifi: mac80211: drain link readers before stopping removed links
    57f8594ba74c4 wifi: mac80211: fix use-after-free when MLO link setup is rolled back
    c8c78b59d0436 wifi: cfg80211: don't truncate the merged MBSSID profile length
    226c82b4388bc wifi: cfg80211: preserve mesh A-MSDU lengths when adding mesh headers
    4187d3972ae02 wifi: cfg80211: release rejected nontransmitted BSS reference
    1b45485972947 wifi: ath9k_htc: do not start ANI before the first channel is set
    121f62008f21e tracing/probes: Check enabled and busy state before unlinking sibling probes
    116541a9b1273 tracing/eprobe: Disallow attaching eprobes to fprobe events
    96a912677fbca tracing/eprobe: Fix 1-byte signed field fetch in get_event_field()
    7d659162a379c sctp: reset stored flag for each association
    5ba2458867ded sctp: report the partially delivered MID in PARTIAL_DELIVERY_ABORTED
    346618f85a1be sctp: fix I-FORWARD-TSN handling of fragments on other streams
    22d7fc0952b63 sctp: fix ASCONF address change on single-homed hosts
    da77318f42421 sctp: avoid requeueing pending control chunks
    d243004d133ec sctp: abort unordered partial delivery when its message is skipped
    2cce3d07b8df7 s390/dasd: Don't trust userspace-supplied result field in format check
    09386b32a3954 s390/dasd: Fix wrong free and refcount leak in build_check_tcw error path
    839093ccb8728 hwmon: (max31760) Report 0 RPM before the first fan speed measurement
    50aa2e84989fe hwmon: (max31760) Leave standby mode at probe
    ac54bafc33e6d hwmon: (max31760) Fix the local temperature limit registers
    e0e961a0db82b hwmon: (scmi) Check channel config allocation
    aac00200eb0bb hwmon: (sy7636a) fix negative temperatures
    0bdc040a9bea1 hwmon: (pmbus/mp2975) Get vout fault limits dynamically
    1f1345c8874da hwmon: (aht10) Fix update_interval overflow on 64-bit
    33603538ab706 xen/pvcalls: destroy the per-socket workqueue on release
    9a325fc133f7f xen/pvcalls: unwind pvcalls_new_active_socket() step by step
    0f427cffd243e xen/privcmd: fix double free when an irqfd is shut down twice
    37161cd769feb xen/gntdev: fix deadlock between map ioctl and mmap
    3141a15a82fa0 x86/mm: Ensure write visibility during LDT installation
    17082dc79b179 tpm: eventlog: check the payload size before reading tag events
    adbce3bb8557f tpm: acpi: Fix memory leak at tpm_read_log_acpi() error path
    99001a3915ab8 timekeeping: Read getboottime64() offsets under the sequence counter
    d08a60c7f3c3d SUNRPC: Fix TCP-with-TLS transport class identification
    19073ba3c801e software node: only let the owner release a managed node
    139e8a1d4773c cpufreq: Cache post-resolution target frequency in __resolve_freq()
    076d978bbbf93 cpufreq: intel_pstate: Clear last written P-state value on suspend
    7e9cb64b1503c cpufreq: acpi-cpufreq: fix P-state index mismatch in extract_io()
    dfeeaf680b590 arm64: ptrace: don't warn on missing siginfo in a group-stop
    fc034e8b4c1d8 arm64: errata: Add Cortex-A715/A720 AMU core counter workaround
    5e60eb6fbb1b7 fs/proc: fix the write length returned by proc_sys_call_handler()
    42e9d3fa500a1 fs/adfs: bound directory entry name length in adfs_fplus_getnext()
    5eb609e808c09 crypto: essiv - fix use-after-free in AEAD path
    838e018db8fa9 crypto: caam - reject overlong RSA CRT parameters
    5778b84930823 Bluetooth: L2CAP: Keep recvmsg from resuming a closed channel
    d32f5e105d20e Bluetooth: hci_qca: fix use-after-free in ibs debugfs files
    dd3a28a35474c ASoC: SOF: ipc4-topology: Fix pin format leak in process widget setup
    2d3c496be617d PM: runtime: Update last_busy in rpm_resume() for active devices
    5a910978e9939 perf/core: Do not resurrect cpuctx->cgrp after last cgroup event exit
    ca43fcd2cb82c openvswitch: advance by the real header length in get_ipv6_ext_hdrs()
    1c664fb50bd6a NFSv4: Prevent indefinite waits for out-of-order OPEN stateids
    ad19153d3d298 net/sched: act_ife: require a full Ethernet header on egress
    5495aa5d807d1 net/sched: act_ife: encode configured zero metadata values
    ca46887135ae9 net/sched: sch_teql: reject qdiscs from another network namespace
    ac7d3126fd568 netfilter: flowtable: extend ct timeout of offloaded GRE flows
    543a0b02db3d9 netfilter: xt_recent: do not call remove_proc_entry() under recent_lock
    2e422d149ff23 hv_netvsc: Stop PPI parsing on invalid metadata
    740da20112a1b ipvs: fix protocol data lifetime during namespace teardown
    cc07e307ede64 ipvs: Defer application parent freeing until after RCU readers
    9786acefdf74a ipv6: reject routes without an inet6_dev
    1af25db693f05 ipv6: fix cached route reuse for control messages
    59afafb6c86e6 ipv4: fib_trie: prevent speculative out-of-bounds child access
    1622d2f8a20ed ipv4: keep XFRM headers out of corked skb lengths
    bf0a807623a3c mptcp: reject DATA_ACKs against a reversed send interval
    76df1294df147 seg6: validate state in netfilter continuations
    f97ded97a8cd9 tls: only install push_pending_record for a TX context
    e8fb4d42bbd2a tsacct: Keep task begin times stable across suspend
    5f4ab8f39d112 net: mana: report RX checksum offload for IPv6
    b8fb9f6a16102 net: leave O_NONBLOCK to the sendmsg and recvmsg syscalls
    390b225654acd net: dsa: microchip: initialize the IRQ access mutex
    a7c23c1b9575f net: bridge: use one headroom snapshot for ND replies
    cf6ad65412481 net/smc: fix lgr/lnk lifetime vs diag reader race
    b204c1bfbf003 net/rds: Do not unpin a page after a failed atomic pin
    3469bf02f5f11 net/mlx5e: SHAMPO, Disable end padding when relaxed ordering is supported
    0e81f8309ba86 mctp: accept MSG_CMSG_COMPAT in recvmsg
    47e083c1ae2fe macsec: reject frames that decapsulate into runt Ethernet frames
    2e7cb79d4d842 net: dst_metadata: fix memcmp overread in skb_metadata_dst_cmp
    8eb741b7953ca mm/page_alloc: detect zonelist rebuilds from memory hot-add
    9a541d826c5df mm/page_alloc: keep the pagesets of an empty zone
    d09037b124b09 mm/memory_hotplug: resize zones under their seqlock
    955a01f5d46d7 mm/mmzone: read the zoneref slot once in zonelist_zone()
    e4635bc138420 splice, net: avoid MSG_MORE when the bvec array fills
    d550d1cc2ba12 aio: don't let exit_aio() return before complete() is done
    e19018e8ecbd8 eventpoll: wake the next waiter when a woken waiter is killed
    caeb6d12d3c39 mmc: meson-gx: name the limit of the CMD_CFG timeout field
    7f2ffb9f35846 mmc: meson-gx: report the longest busy wait the controller can do
    6ceadb0f595fc mmc: meson-gx: honour the busy timeout for R1b commands
    1a24e39626c79 mmc: meson-gx: report busy from DAT0 alone
    6182bfdb1216c mmc: sdhci-esdhc-imx: map unsupported driver type to Type B
    80022070ea428 mmc: mmci: fix DMA channel leak when mmc_add_host() fails
    e87fade8c7a2a tracing/selftests: Fix false bashism in kprobe_non_uniq_symbol.tc
    7e55116f3c25c ALSA: usb-audio: Drop capture packets with bogus actual_length
    329eef464612f ALSA: caiaq: Kill EP1 URB before unregistering the input device
    b5da92d77c08e bootconfig: Allow keys with the maximum supported depth
    102c4bc025226 KEYS: Verify the key identity in __key_unlink_begin
    4993c0c3e5ce4 KEYS: Reject descriptions larger than KEY_MAX_DESC_SIZE
    7c5373522eef4 tracing/eprobe: Install the trigger for every instance that enables the eprobe
    11a55a7b87522 io_uring/io-wq: apply the current cpuset to new workers
    2c7c84a57f091 tun: clear stale skb->protocol of NAPI frags skbs
    7617568226d8d PM: runtime: Only queue an idle check for RPM-linked suppliers (part 2)
    7874e8471afdd apparmor: advertise that sctp is being mediated
    b73b136cd4529 apparmor: fix check SCTP bind, and connect permission checks
    b8d9b9a41e558 eth: bnxt: don't leak buffers when XDP agg buffer allocation fails
    e37ffc435b0db netdev-genl: ignore NETDEV_UNREGISTER rebroadcasts
    69e83b404854c apparmor: check connect permission for SCTP
    376bb8fc7ae8c apparmor: fix table_size() integer overflow on 32 bit
    669c967f476c8 blk-iocost: publish hweights as one atomic value
    de41d89cae22e blk-mq: don't trust the cookie in blk_mq_poll()
    f43a3ff46ee09 ice: E822: keep Tx timestamps disabled during offset calibration
    14d40b41ef3ce tls: Honor O_NONBLOCK in tls_sw_splice_read()
    7ab5db4fa630e block: don't enter reclaim under rq_qos_mutex
    6385cc2247ace blk-throttle: make blkio.reset_stats reset I/O counts
    8d89258a68707 blk-throttle: pass the I/O counts of a dead group on
    367ac32b74212 nfp: flower: fix use-after-free in neighbour update work
    26d9e64dc2956 ksmbd: return complete and aligned stream information
    2df3fdfd42829 tls: keep TX and RX hardware offload on the same device
    2a07799a8891f net: lan966x: don't disable hardirqs in fdma tx clear path
    50c6e595a53c1 ceph: fix writeback_count leak when a bounce page allocation fails
    76092760d5ffb ceph: wait for pending fscache write in write_folio_nounlock()
    46903d7386cb6 ALSA: ump: Drain sequencer callbacks before freeing their client
    c0785cd8f98d9 maple_tree: fix maple_range_64 crashes in RCU mode
    0217e46d512a3 zram: fix short reads from block_state
    9cdadbc13bfe3 net/mlx5e: IPsec, Fix out-of-bounds comparison of neighbour keys
    56ce00adc5e51 sctp: reject forged cookie peer_addr with unknown address family
    c2ab671c9cc6f perf lock contention: Filter events before creating lock_stat
    63f20e8518ea0 selftests/proc: proc-pid-vm: fix unused variable warning on non-x86
    321407e00f238 ksmbd: fix fd_limit accounting across durable reconnects
    75a187c742fdd ksmbd: fix durable reconnects for root shares
    eb170bde1497a ksmbd: cache the resolved share path for durable reconnects
    d0d4ac659b932 ksmbd: disconnect on invalid encryption transform flags
    43bf0c8ec44fd ksmbd: fix iface_list use-after-free during server reset
    4288a24bb4a8d exfat: fix used_clusters accounting during cluster allocation
    7fa020804fbea net: stmmac: Track the TX DMA threshold per queue
    8b1be09f248c7 ip6mr: clear skb->cb[] in reg_vif_xmit()
    859ea798463db net: phy: marvell: keep WOL_EIE across interrupt reconfiguration
    f640f3f57b098 net: bcmasp: fix network filter lookup and wake filter pair allocation
    8c2d54b73d073 xsk: freeze deferred pool teardown without blocking unregister
    d6c9dc8375b16 net: phy: qca83xx: read resolved QCA8337 link status
    7132a01fa67fd RDMA/mlx5: Validate priority in STEERING_ANCHOR_CREATE handler
    b1cbbfce2b97b ALSA: aloop: Keep shared timer callbacks alive through close
    b90def88ef4aa ALSA: jack: Pin the module while debugfs files are open
    d5cfd8dc3d636 netfilter: flowtable: reset transport header after nf_flow_encap_pop()
    0bb4eac3c626a gpiolib: clear the event clock flags when a line is released
    f984b3c61be11 bpf: Zero-extend the index in inlined bpf_get_func_arg()
    70be0d7feab30 bpf: Follow the head if an skb is written from a slice
    305c3e38bc52b bpf: Let bpf_dynptr_write() mark a global function
    dab7b56291017 bpf, cpumap: Hold the device of frames in the queue
    59ac1962f58e5 bpf: Keep the symbols of a program until it has ended
    797b82f67b346 bpf: Don't let an extension reach further into the context than its target
    c3ee973861f93 bpf: Assume no bounds for a writable tp with tail calls
    46cea00cf17af bpf: Assume no bounds for buffers behind a tail call
    801075caff12d bpf: Look at all 64 bits of a BPF_JSET mask on 32-bit
    40ebd81edbe9f bpf: Reject sleepable programs for task_vma iterator
    07dd884ca00c8 bpf: Use the frame mem type in devmap egress XDP
    2e65e40f5ac80 bpf: Claim the per-CPU send_signal irq_work before filling it
    3255317d7cf29 btrfs: update the inode item when removing a free space inode
    810c45c62f93c btrfs: drop the extent maps of the written part of a failed ordered extent
    b8ff4f57f0150 ALSA: hda/realtek: Fix hiss/crackle on Lenovo Xiaoxin 14 GT (17aa:3912)
    a37bb2f9d3da1 pinctrl: stm32: Fix the unit of the hwspinlock timeout
    98b3b802934c1 tcp: use the echoed source route in cookie_v4_check()
    594a323eb87a3 ublk: use global index for reported zones
    1938f8daa7157 ASoC: rockchip: fix device node reference leak in rk3288_hdmi_analog
    6d31664952c4b ASoC: rt5645: Shut down the button timer on removal
    de22ea0874f32 irqchip/mst-intc: Validate the DT interrupt range
    465363c8c4ce8 rxrpc: Fix sendmsg length
    f28d5dc6a11c5 rxrpc: Fix aborting in rxperf test server
    283d500cc93d1 veth: clear rx queue hint in veth_xmit
    8bbd13895d6a8 iommufd: Keep reserved IOVA ranges when a replace within one IOAS fails
    c9a7b502bee91 Bluetooth: hci_event: Fix LE link drop on remote features command status
    8cb6363146a68 Bluetooth: hci_sync: fix mesh adv timeout units
    e41126505350d Bluetooth: btmtk: Validate the firmware layout before parsing it
    b8cb2328161ad ALSA: pcm: Protect delay DMA sync in forward and rewind, too
    f9b1e780a2198 perf symbol: Add missing symsrc__destroy() for libbfd
    3357d38a3ffd0 perf symbol: Fix symbol loading from libbfd
    6104b7c12a99c fs/ntfs3: do not mark frame pages uptodate on read error
    d6b01aeb26c3f ALSA: pcm: Protect delay DMA sync against concurrent HW_FREE
    3adce69cc57ee platform/x86/amd/pmc: clear devm-managed pointers on remove to prevent stale reuse
    0fe5e5da2d077 ALSA: hda: intel: Don't free card in the probe work
    b6630c3749db1 wifi: ath12k: avoid IDR mutation during pending mgmt TX cleanup
    8e2de9f4a5bb8 btrfs: fix off-by-one end offset check in report_setget_bounds()
    3a89935e44cfb btrfs: roll back sprout setup after device add failure
    59c63fcd64231 drm/panfrost: Fix PM refcnt and autosuspend issues at device probe/remove
    85b3df9fba753 ALSA: control_led: Fix deadlock between sysfs writes and card disconnect
    981b41a85952e seq_buf: Do not print an empty line from an overflowed seq_buf_do_printk()
    1fec89214680d mailbox: arm_mhu_db: Remove redundant mbox_controller_unregister() on probe failure
    fc9433abdf193 mailbox: qcom-ipcc: Remove redundant mbox_controller_unregister() on probe failure
    0c9f3135af8c1 dmaengine: ste_dma40: Preserve the LCPA I/O address space
    8eef2b58340e2 RDMA/core: Clear driver_udata before destroying objects in rdma_core
    43e91e18f748c RDMA/rtrs-clt: Fix recv repost to satisfy ib_drain_rq
    2d20e2d40da43 fs/resctrl: Ensure default group reports tasks on monitor-only systems
    b06db69fbae32 PCI/P2PDMA: Do not tear down the allocate attribute on registration failure
    5890aacebeb01 wifi: mac80211: limit injected HT/VHT MCSes
    91a841a322d23 wifi: nl80211: reject zero RNR/MBSSID elements
    450ea8eca5827 ASoC: mediatek: mt8188: Constrain UL8 FE to its back end's capabilities
    acbd278f39807 ALSA: hda: Don't free card at probe error in vga_switcheroo handler
    6c1accbb1c3eb ALSA: hda: Use linked list for jack table
    3c83dda9172a3 ALSA: pcmtest: Fix leak at probe error
    dfd8793f0ce24 net: stmmac: fix TX coalesce race and div-by-zero in XDP/legacy path
    653f14944a409 fs/ntfs3: check return values in indx_delete_entry()
    d05f71745f502 drm/amd/display: copy function name into dcn_optc_lock_unlock_state trace event
    beaf115477394 drm/amd/display: copy function name into dcn_fpu trace event
    b61dc75be9c90 drm/amd/display: declare amdgpu_dm_atomic_state_template as an event class
    b4f623e4d1794 wifi: mt76: mt7996: disable the RX NAPIs before the DMA cleanup
    969b47417d08f wifi: mt76: mt7996: validate TLV length in mt7996_mcu_ie_countdown()
    828ac89a82986 wifi: mt76: mt7921: honour FIF_FCSFAIL instead of hardcoding drop_err
    4eeaca2afad8f proc: report SIGEV_NONE in /proc/pid/timers if target task has died
    0bf17a170b1b3 selftests/cgroup: test_zswap: fix implicit unsigned promotion bug in test_no_kmem_bypass
    197eea231e1b5 dmaengine: ste_dma40: Recover coalesced cyclic callbacks
    4e50b6663a17a dmaengine: ste_dma40: Fix cyclic transfer residue
    bb58a03ae9264 drm/msm/a6xx: check pm_runtime_resume_and_get during resume
    844becb6f7713 dlm: validate node weights before building member array
    11e41ee1083eb drm/msm/a5xx: don't read the GPMU registers on GPUs without a GPMU
    aeb86a85bc630 soc: qcom: pmic_glink: Avoid losing early rpmsg probe
    9f4355d05824a iommu/arm-smmu-v3: Don't rb_erase() a never-inserted stream node
    b8d0916bbf21d scsi: scsi_debug: Advance the write pointer over the data written
    9f3c5682f5068 scsi: scsi_debug: Do not write a partial physical block to a zoned device
    a9a779f81ea2e scsi: scsi_debug: Report the residual of a write
    5ec1dfe09c88b scsi: scsi_debug: Enforce physical block alignment of zoned writes
    b5f66e51712cc scsi: scsi_debug: Avoid 32-bit overflow in WRITE SCATTERED offsets
    4173dc38c567e bpf: Roll back freplace link state when bpf_arch_text_poke() fails
    d1e85049d5d31 iommu/arm-smmu-v3: Ensure L2 tables are visible before L1 ptrs
    9188293d1f20e mm/memory_hotplug: fix missing rollback in __add_pages()
    0b24be19a7ad9 rtc: ftrtc010: use devm clock APIs to fix use-after-disable in remove
    bc519d9522696 s390/ism: Zerorize dmb at allocation
    dc5cead70c93b ALSA: usb-audio: Fix UAC2 mixer unit request handling
    e9fde12b00f4d powerpc/interrupt: Use early_radix_enabled() in NMI real-mode guard
    1224a42169d4c cgroup/cpuset: Run SCHED_DEADLINE shrink test on valid partition root only
    b8084e867b61d perf build: Clean libperf-gtk.so in 'make clean'
    acaf61c443108 perf test code-reading: Fix duplicate kernel maps and machine leak
    26abecae3cd28 RDMA/mlx5: Set QP event handler before firmware QPC insertion
    f39d4d5b55d56 RDMA/mlx5: Fix mlx5_ib_dev_res_init() failure when XRC cap is absent
    a3974eca15e33 RDMA/vmw_pvrdma: Pin QP and SRQ rings writable to match device DMA write access
    79b9ece790f71 netfilter: nfnetlink: Fix for interrupted hook dumps
    d6f8312a6b2dd tools/nolibc: fix FD_SET(), FD_CLR() and FD_ISSET() on 64-bit
    6bab94142d27c x86/fpu: Fix potential underflow in xstate_calculate_size()
    4b0ba7454808e ACPI: PCC: Free channel on OpRegion deactivation
    0fe72fdd87116 sysctl: unregister tables before freeing bitmap
    9fcabd8290fce bpf: Fix uninit read for helper mem args on partially spilled slots
    5a44b2cf31f37 bpf: Fix uninit read for non-fetch atomics on partially spilled slots
    bf70598853c0f bpf: Don't converge a loop on an iterator that was created anew
    2df656fc9ea4a ASoC: mediatek: mt8188: fix clk leak on error in audsys_clk_register
    deeaa0b2e586b bpf: Look at frame 0 when telling async callback entries apart
    601a5749fe416 bpf: Keep target extended until its last freplace link detaches
    200ae6a996e8a serial: sh-sci: Unregister UART on sysfs setup failure
    1b0a71fdfc203 serial: txx9: Drop noop probe function and dangerous remove callback
    fe51ffbd53850 crypto: qat - hold cfg->lock when accessing config sections
    46df52003fe1d wifi: rtl8xxxu: preserve RX requests across recoverable transfer errors
    5621ad4100d5d wifi: rtl8xxxu: unwind incomplete receive startup
    7ebef5c55f20a mm/gup: honour FOLL_PIN in NOMMU __get_user_pages_locked()
    44a94de6930ac i3c: mipi-i3c-hci: Process multiple IBIs per interrupt
    245169fbbd60f bpftool: Compute map size of light skeletons at runtime
    399a196433d04 cxl/region: Unregister the pmem region when the bridge is unbound
    582f070d1d039 kernfs: don't repeat or skip an entry when readdir resumes
    2abc3d0e5df87 md/raid5: reject a per-device size smaller than one chunk
    98fa13f682d84 ASoC: rt1015: make control calibration failures observable
    69ccf1b4ea659 cxl/port: Bound switch decoder target array access by nr_targets
    7889021bbe890 cxl/hdm: Restore commit_end when decoder enumeration fails
    649116de967be cxl/hdm: Make switch decoder target parsing endian-safe
    f5bcee8166a88 mtd: spi-nor: spansion: Remove s25fs256s0
    bfdd7a4e89c68 libbpf: fix log level propagation for light skeleton loaders
    6d09985468cf6 PM: runtime: Only queue an idle check for RPM-linked suppliers
    25689deb833c5 ACPI: glue: Rearrange acpi_bind_one() to avoid breakage
    107ab49604c7c ACPI: glue: Carry out companion lookup under bus_type_sem
    f37e07685473b ACPI: glue: Rework the success message in acpi_device_notify()
    074a8dab0c02e ACPI: glue: Reduce debug noise from acpi_device_notify()
    fd9ae5bee2555 crypto: mxs-dcp - handle zero-length skcipher requests
    2521ec2e248d3 crypto: inside-secure - Zeroize temporary arrays on stack with sensitive data
    b9e281e07335a sit: charge ip_tunnel_prl_entry allocations to memcg
    2be55bf6d3b9d arm64: dts: qcom: sm7225-fairphone-fp4: Disable PMK8350 PON
    e357c5dc00c9a wifi: ath12k: fix truncated TX buffer DMA address in MSDU ext descriptor
    94973d983ff56 dmaengine: zynqmp_dma: Free sw_desc_pool on desc_pool_v alloc failure
    00f6960d2fc07 dmaengine: zynqmp_dma: Fix PM rollback on sw_desc_pool alloc failure
    473463805abf4 ASoC: sta32x: make power restoration transactional
    b73b2edcb94ed ACPI: APEI: GHES: Validate memory error section length before payload access
    a9fb3af70294a wifi: mac80211: fix IEEE80211_TX_CTL_REQ_TX_STATUS mixup
    b39d77ade014c wifi: ath11k: fix NULL dereference in ahb remove when QMI init incomplete
    e49511495c0d0 RDMA/hns: Fix missing CQE when UD QP use different SL
    24dd8b03d5e88 fuse: don't bump attr_version for async direct read completion
    4a68b0df1d1ff cxl/test: Map mock device nodes to an online node
    aa5d41718cf61 perf jitdump: Free event in jit_repipe_code_move()
    747bb96ba221b gpio: pcf857x: implement get_direction()
    8a849a8b11154 libbpf: Avoid overflow in BTF.ext bounds check
    dc39842b6352c perf evsel: Restrict incremental open error unwind
    cf9e8e1ae9043 mm/page_alloc: avoid direct reclaim and compaction for costly __GFP_NORETRY allocations
    ab88e683705ef khugepaged: fix readahead lock inversion in collapse_file()
    bf0144774d2be mm/userfaultfd: wake all waiters on unregister
    d055da46ddd85 can: skb: make echo skb freeing safe in any IRQ context
    2a7387e8a6bb7 xfs: refuse a pNFS LAYOUTCOMMIT of a range without blocks
    cc652bb834f57 ksmbd: let the owner read and change the DACL when no ACE names it
    10b63a5dcdf02 fs: don't fail __d_obtain_alias() for unlinked inodes
    6ccc653c7e95f apparmor: fix profile leak when a policy load fails
    34b31a7e1c6a5 ALSA: ua101: Bound packet copies by the PCM buffer size
    fe4a5332c9310 mm/hugetlb: don't clear the resv_map of a VMA whose lock is held
    8b5fdc6cbd4e4 hwmon: (coretemp) Return -ENODATA for invalid temperature readings
    b507428ce3261 power: supply: qcom_smbx: set the charge enable after software control
    5c081bb57d948 power: supply: Correct multiple typos in comments
    1cd287a88850c panic: flatten nmi_panic control flow
    cadf767755767 mm/page_counter: avoid integer overflow in effective_protection()
    48486a45aa88b mm/page_counter: move calculating protection values to page_counter
    2d6f756a44eb1 crypto: omap-des - fix crypto engine cleanup
    a57ede27ce519 fs: make sure to call fsnotify_inoderemove() only once when inode is dead
    69d12ae0e4fc7 KVM: x86/xen: Enforce 4-byte alignment of vcpu_info registration
    9c33352fa3332 KVM: VMX: Formally define KVM's "0xdead" exit reason used for failed VM-Enter
    262476fc52963 x86/cpuid: Mark CPUID function 0x23 as being indexed
    97a8b396ad6a1 rxrpc: Fix lack of short-send handling in rxrpc_kernel_send_data()
    7f9e7f36bfe7b smb: client: reject short SESSION_SETUP responses
    7860255af9cb6 smb: client: reclaim credits for decrypted reads with no matching mid
    c23553aec88db mm: khugepaged: fix folio is used after pte_unmap_unlock()
    b78e0f8de3181 media: marvell: mcam: stop DMA and cancel s_bh_work before freeing DMA buffers
    d6e6d717b92b9 ksmbd: deny access for an empty DACL instead of granting the request
    86ec3c240420f coredump: prevent TIF_NOTIFY_SIGNAL from interrupting coredumps
    f6b75104b7252 Xen/gnttab: improve error handling in gnttab_dma_{alloc,free}_pages()
    9faa060ab43bd ALSA: aw2-alsa: select SND_PCM
    08e4561c67300 KEYS: do not let an unmatched key decide the search result
    30e2f4c744072 docs, kprobes: Fix bracket
    32961f9c23449 tracing: skip boot kprobe setup when no events were requested
    11efd5b53c1a5 nsh: limit recursion in nsh_gso_segment()
    c8f9f69a8992e net: phy: c45: select BASE-T1 type for the forced speed
    2432e8c41baba net/mlx5e: IPsec, don't match upper proto selectors in crypto offload TX
    3d2654aab25d9 net: usb: cdc_ncm: don't underflow the NDP room check
    a162927b17a07 amt: use ipv6_hdr() in amt_mldv1_leave_handler()
    9bdff69ca8ac8 tcp: Pass req->rsk_listener to inet_csk_reqsk_queue_drop() in tcp_check_req().
    222618878c33a net/mlx5: Lag, Return error when enabling MPESW without LAG support
    7cca0ca57f0fd igmp: use the joined device when leaving a multicast group
    3acecfcc72f80 tls: fix async encryption race on weakly ordered architectures
    b164fc265b98a tun: disallow setting IEEE 802.15.4 and 6LoWPAN link types via TUNSETLINK
    f37a395adf099 net: ena: avoid RX copybreak for multi-descriptor packets
    71f656cf0b63f net: ena: Keep the RX buffer mapped if skb allocation fails
    08c94680d20ae amt: tear down every amt device on an unregistering lower
    672ef3cebc6a8 tcp: Drop any segments if DEFER_CONNECT is set.
    1bfb041b33463 ASoC: max98090: keep the MIC boost across mic input power-up
    25f24044f60e5 xen/grant-table: annotate on-stack work in gnttab_unmap_refs_sync()
    1b1271fbbeaa5 drm/bridge: sii902x: validate I2S data lane values
    e06afd55963d9 udp: check frag_list IP family before using skb_segment_list()
    c931839f24501 net: stmmac: count XDP_PASS frames in rx_packets on the XSK zero-copy path
    811dd8045a614 net: gro: compare skb->protocol in gro_list_prepare()
    d7732bfbd49ce udp: do not use a cross-family sk_rx_dst in early demux
    332aa70def21d fou: gue: check IP version of held packets for direct IP encapsulation
    ea66652c27ffa net/mlx5e: Serialize TC and IPsec offload exclusion counters
    df65ecc732689 ptp: kvm: x86: Leak clock_pair page if changing its encryption fails
    6942cfa5ffe12 ipv4: route: don't blackhole in-use routes when retiring fnhe routes
    e9d148768bae2 net/mlx5: macsec: Don't remove fs_id when adding a rule fails
    b95d6948fa198 tun: delete the flow entries of the moved queue on detach
    c3e562c7fee3a bonding: fix slave_cnt leak on XDP enslave failure
    92239b24eb658 ovl: release the upperdir/workdir in-use locks before the umount sync
    6308bdc2c6e42 wifi: mac80211: mesh: don't linearize SKBs unnecessarily
    b042ddb3c158a ipvlan: make outbound skb headers writable
    aa7540564eb65 net: require a full socket in sock_confirm_neigh()
    94319944b8d90 net: protect negative destination advice with RCU
    d4dc6591271d8 net/mlx5: Lag, free steering resources on LAG destroy failure
    65e0300955dad team: fix promisc/allmulti leak in team_port_add error path
    6901038ea6712 team: Add matching error label for failed action
    3e2fb5ff92d06 ipv6: ignore link state in gateway check
    788897f261726 af_unix: Remove gc_in_progress check in unix_peek_fpl().
    83c6e80c8d7bf i40e: xsk: fix multi-buffer XDP_PASS skb construction
    14c7b4925ce2e ublk: publish a new device by its id only once it is set up
    4fe5ffec09150 ublk: Limit dev_id/ub_number values
    8c706b2fea283 SUNRPC: Balance queue accounting when relocating a task
    c4eaf43200ad7 SUNRPC: Balance switch queue length on transport removal
    206c7d1efea2c SUNRPC: preserve transport security policy when cloning clients
    a5ddde22b8640 SUNRPC: preserve timeout policy when cloning clients
    588ceeeace34e SUNRPC: wake poll waiters when an empty pipe is unlinked
    f4770d9e51760 NFS: restore directory index when resuming readdir
    8b7a299ce1f49 NFS: Fix inverted cross-directory rename check
    335cf33db262d NFSv4.1: retain MDS I/O until both thresholds are met
    9b1337d9e39b1 ASoC: soc-core: copy the DAI link names into the card
    5ee0f7eccb7b1 gpiolib: of: return -ENOENT from of_gpio_count() stub
    ace82c940ef83 tracing/probes: bound symstr stores to reserved length
    d153627294d50 ata: libata-scsi: set the field pointer when rejecting CDL
    659dd87d71329 ata: libata-scsi: pass the whole mode page to the MODE SELECT handlers
    40cd4c4a2ed69 ata: libata-scsi: fix MODE SELECT field pointer for block descriptor length
    ff315cd0d2045 ata: libata-scsi: fix MODE SELECT field pointer for unsupported subpages
    e85da012c979b ata: libata-scsi: reject MODE SELECT mode pages with a wrong SPF bit
    479df7269bc40 ata: libata-scsi: do not accept subpage code FFh in MODE SELECT
    35fb2ecb1ded4 ata: libata-scsi: fix MODE SELECT handling of data after the mode page
    fad291378e23f ipv6: Check the Home Address option again before its address is used
    995b3e5443d30 calipso: do not charge request socket options to the listener
    acbfdb4ce5f45 net/mlx5e: Add missing Ethernet multicast octets to vport_rx_bytes sum
    69583e1f66edf net/mlx5e: IPoIB, Fix QPN lookup race
    ab56d8f643962 Bluetooth: reject invalid LE supervision timeout relationships
    96de32b5d3823 cpufreq: Serialize global boost updates
    4afa182a09584 cpufreq: Force sync policy boost with global boost on sysfs update
    3be091d0c1f97 cpufreq: staticize cpufreq_boost_trigger_state()
    891b67818f689 cpufreq: make cpufreq_boost_enabled() return bool
    1405b00110bbc perf/x86/amd/uncore: Avoid context migration from non-owners
    47242b11922f1 perf/x86/amd/uncore: Move discovery and registration
    5562ac44356e5 locking/osq: Fix unlink queue corruption
    4724a8d72e882 locking/osq: Switch osq_wait_next()/atomic_cmpxchg() ordering
    cdc75dd1062ef locking/osq_lock: Clarify osq_wait_next() calling convention
    2e85950ab91ef net/mlx5e: TC, Fix double free of branch in failure
    1a9f5cff3d80e tcp: bound snd_cwnd_clamp to TCP_MAX_SND_CWND
    b7f6e0ac1ac8b sched/pelt: Fix u32 truncation of the PELT period count
    3cbdedb53a3e7 statx: don't leak STATX_ATTR_CHANGE_MONOTONIC in stx_attributes_mask
    c611a0cc7a882 vfs: preserve subsecond timestamps at filesystem time limits
    bffc45c49c6a3 initrd: flush deferred fput() before mounting root
    7997f9ac0e02a init: flush async file closing
    7b42b06db3ac4 MIPS: SB1250: Validate and update IRQ affinity
    41b419c10d334 MIPS: Alchemy: Save the Ethernet address before reusing PROM memory
    305cf396743d0 MIPS: Avoid dead code/data elimination when using recordmcount
    26ead4342b380 tcp: ipv6: free ireq->ipv6_opt after an RCU grace period
    351365a2d33f5 netfilter: nat: zero newrange before filling it in
    1233f65821c4a netfilter: nf_tables: fix memleak when rule deletion fails with hardware offload
    4675eaf033c62 netfilter: nf_conntrack_sip: fix OOB read in ct_sip_parse_transport()
    feed7b89e674e netfilter: x_tables: check target name before accessing verdict
    c987cfe1e5afd netfilter: bridge: use DEBUG_NET_WARN_ON_ONCE in nf_ct_bridge_refrag()
    a43bb30dabe23 tcp: initialize send sequence numbers before deferring TFO
    366f28b0e2202 net: bridge: disable MRP ports before the FDB flush in del_nbp()
    f61edf0ae96e7 ip6mr: Serialize multicast router socket ownership
    85ffe448b3a6e bonding: 3ad: don't set BOND_LINK_FAIL on a slave that is not up
    7902e69125521 net: 8139cp: keep Rx masked while NAPI is scheduled
    bffe21722f53a ALSA: hda: cs35l56: Stop cs_dsp before calling cs_dsp_power_down()
    0adfd0ef267fb ALSA: hda/core: Stop capability walk on empty capability header
    b8db507191245 drm/nouveau: Fix CE channel creation on pre-Kepler GPUs
    d53af19390984 drm/nouveau/fifo: map Kepler video engine contexts non-privileged
    042b3919a1cba spi: cadence-quadspi: Fix race between DMA completion and transfer start
    d971fc8f986a3 Bluetooth: Fix not updating of hdev->commands[] after reset
    06fb0ca081bda net: dsa: b53: restore the NSP IMP port 2 Gbps mode
    fdc919acb43b4 net: dsa: b53: Force flow control for BCM5301X CPU port(s)
    0e4e1e19e795d net: ethernet: bgmac: preserve forced 2.5 Gbps link speed
    6c1f14fd0b259 Bluetooth: L2CAP: Clear request identifiers on incoming LE connections
    a1b1226912d6c ASoC: wm_adsp: Prevent negative string length in wm_adsp_control_add()
    4a58ed19cf703 ACPI: scan: Do not hold physical_node_lock across device_offline() and device_online()
    c04275e531f8a ACPI: scan: Print the offline failure message in acpi_bus_offline()
    b6540078731fd firmware: cs_dsp: Fix memory leak on cs_dsp_power_up() error path
    a13748406e162 drm/amd/pm: track BACO state in the SMU v11 ArmD3 sequence
    758f8b65e4bf0 ipv4: Call rt_add_uncached_list() if !do_cache in ip_route_input_slow().
    8468023d0476b PM: runtime: Fix check_flush_dependency warning from pm_runtime_remove
    baa2e3416b1bb net: skbuff: reject zero MPLS TTL before decrementing
    bb781f1f054c9 tcp: Fix dup-ack detection on non-SACK bidirectional data transfer.
    4922262f46a69 net: ethernet: ti: am65-cpts: adjust perout genf following ptp changes
    800f5aef12c80 nvmet-rdma: disconnect a queue on device removal
    847137387cc75 nvme: fix various comment typos
    e5761f57c03d2 nvmet-rdma: queue the release work under the mutex
    a60d8f957c0ff nvmet-rdma: take a device off the list last
    ca613748fcaa8 nvmet-tcp: limit the connections accepted per work run
    38e5324b72852 nvmet-rdma: disconnect only established queues
    6bcef1f17b5ff net: ethernet: mediatek: preserve sibling PPE bindings
    1f70aa8973581 net: dsa: b53: Enable IGMP and MLD control packet CPU copies
    3549a8e635fb6 tcp: wait for TIME_WAIT teardown before freeing per-netns ehash
    85027d4e4173a null_blk: don't finish zones to set them read-only or offline
    d93ab33ebf8ad null_blk: fix opening closed zones at the active zone limit
    ba01741bd7303 vsock: reject negative tv_usec in SO_VM_SOCKETS_CONNECT_TIMEOUT
    ef6ab986dbaf1 block: partitions: reject GPT entries with starting_lba > ending_lba
    b22f364d85646 virtio-blk: Fix zone append sector reporting in batched completion
    be5c0615f16d1 ext2: only flush DIRSYNC directories on every change
    23fda631988fa vhost-vdpa: initialize state before publishing cdev
    d5d4c43778e5b vhost: reject backend enable without a kick file
    e21818570f8ff vhost-scsi: reject delayed virtqueue setup
    f384a8d01ddc3 vhost-scsi: validate event queue descriptor direction
    e25a0f9e438f8 soreuseport: annotate data-races around reuse->socks[] and num_socks
    75115458097dd ksmbd: require NUL-terminated EA names
    47683f11ba132 ksmbd: implement error handling for STATUS_INFO_LENGTH_MISMATCH in smb server
    0d9518ff32c61 Bluetooth: validate retained LE Set CIG Parameters command length
    0c88eb367e640 Bluetooth: validate retained LE Create CIS command length
    5a7b608abd719 Bluetooth: hci_core: Initialize advertising RPA work only once
    14e19844d97c2 Bluetooth: hci_sync: Copy the resolving-list IRK under RCU
    b73341e6e074a Bluetooth: hci_core: Keep link-key filtering inside RCU
    6e15b021aa008 Bluetooth: MGMT: Return RFKILLED for Set Powered on a blocked controller
    3d4655aedc02b Bluetooth: mgmt: reply to cancelled mgmt commands instead of silently dropping
    00ed567dc3258 Bluetooth: hci_sync: Protect resolving-list lookups
    4ed9cf7e5d839 Bluetooth: hci_event: Clear explicit connect state on LE connection
    ee336545dea7c Bluetooth: btintel: fix buffer over-read in fw payload
    c2ecd8b534bea Bluetooth: hci_core: Fix queuing rx_work while workqueue is drained
    e6fa2dd521495 Bluetooth: Add vendor-specific packet classification for ISO data
    410f1f7b461e8 Bluetooth: btintel: Add support for BlazarI
    b1edf9f853a1d Bluetooth: hci_core: Initialize LTK before publication
    04d6e9750e98a Bluetooth: hci_core: Initialize link key before publication
    547572e6c356d Bluetooth: hci_core: Initialize IRK before publication
    b581cf6a819ea ASoC: meson: axg-fifo: request the irq with the clock enabled
    9df6f50a9c981 net/iucv: take a private, writable frame before rewriting it in place
    aca9b9c857d29 gpio: mpc8xxx: Fix potential use-after-free of IRQ domain
    d2bbc25726648 gpio: mpc8xxx: use a helper variable to store the address of pdev->dev
    45f0e950e36b3 gpio: mpc8xxx: Add wake on GPIO support
    2e9ea3228b8d8 gpio: mpc8xxx: Convert to platform remove callback returning void
    b7934bd2aaab7 net: sparx5/lan969x: release the in-flight slot of a stale TX skb
    1d1a9ae5c8a9c regulator: qcom_spmi: don't take a sleeping lock in the SAW IPI
    e6db5a35702fc regulator: qcom_spmi: Drop unnecessary of_find_property() call
    6c641b7c646be virtio_blk: Reset device on probe error paths after DRIVER_OK
    20ac43088b446 vhost-vdpa: drop the parent's vq callback before the call fd is released
    ea0c62eea878e irqbypass: Take ownership of producer/consumer token tracking
    f236ba3e8520e vhost: reject invalid IOTLB update permissions
    5be2fa585ba19 vdpa: fix double free of the reply skb in vdpa_nl_cmd_dev_config_get_doit()
    44981b84668d0 vhost-scsi: do not relock event vq mutex on send_evt fallback
    52b7e6980c274 vhost-scsi: preserve event ordering
    3bcc8f5e0c41f vdpa_sim: serialize IOTLB updates with dataplane access
    180b4e075b5c6 sfc: ptp: avoid racing PPS timestamp updates
    7f796b614add0 sfc: ptp: serialize host and MC synchronization transactions
    cb355b6cafde1 sfc: ptp: drop the stale frequency reset in efx_ptp_start()
    d3e2b55f78d64 drm/panel: visionox-r66451: Wait longer after the panel reset
    ecd6bb599e76e drm/panel: visionox-r66451: Send the brightness value MSB first
    a1a93df90ee69 net: lan966x: don't free XDP buffers in fdma tx clear with budget 0
    ded7f558459ea net: stmmac: copy XDP metadata in AF_XDP zero-copy RX
    8133a52220540 net: stmmac: drop split frames on AF_XDP zero-copy RX
    5bdac1093a541 net: stmmac: Set dma_sync_size to zero for discarded frames
    dd13f34c2b9ef ata: libata-eh: Retry non-NCQ commands when their sense data asks for it
    d2a0b00146a7e ata: libata-sata: allow re-enabling NCQ with the same queue_depth
    98f8a0efbb38e tcp: do not let tcp_collapse() drive sk_forward_alloc negative
    7efb41dc897b9 net/mlx5: macsec: free struct mlx5_fs_id after an RCU grace period
    1a0cc60e1219b bpf: lwt: Free the skb when bpf_xmit() fails to expand the headroom
    c34532cb73bdc spi: acpi: only look up the IRQ of confirmed SPI devices
    59d332113a6f2 spi: Fix ACPI SPI resources using relative path
    961f58e10e147 bpf: Check the offset in bpf_skb_generic_{push,pop}()
    c99f21e0bebc3 bpf: Move the transport header with the moved headers
    3f4e856aebcab bpf: Require BPF_LWT_REROUTE when an lwt_in prog changes the protocol
    6786f1367c7c9 bpf: Reset skb->cb after an lwt prog pushes an IP header
    0061318fbd470 ipv4: Convert ip_route_input_noref() to dscp_t.
    75fa9579e71e2 ipv4: Unmask upper DSCP bits in input route lookup
    b0f84f36a731d bpf: Don't leave a stale MAC header in bpf_lwt_push_ip_encap()
    03448b1df98f6 bpf: Move the MAC header in bpf_lwt_seg6_adjust_srh()
    0895d29abb17a bpf: Don't look for the SRH again in the End.BPF helpers
    7d3cdbed0e179 bpf: Limit the SRH length in bpf_lwt_seg6_adjust_srh()
    8e8b7fcb698fd bpf: Reject non-IPv6 packets in BPF_LWT_ENCAP_SEG6
    323f90576c540 bpf: Don't let bpf_skb_adjust_room() raise gso_size to GSO_BY_FRAGS
    54c811d789523 bpf, cgroup: Keep the skb network offset signed
    cfa5b0c47354f bpf: Require prog fd or capability for cgroup detach
    7e281fe598ca4 spi: pic32-sqi: fail transfer when the BD ring is exhausted
    c55bd6621bced tipc: reject attaching bearer of different media to the same occupied device
    6d399bf4ba1b8 scsi: target: Validate REGISTER AND MOVE TransportID length
    ca43eacbb238c ptp: vclock: serialize extended samples with counter updates
    cb4fba9dd7126 ptp: vclock: propagate physical clock sampling errors
    c49e66d00844d ptp: unwind partially completed virtual clock creation
    fe594a83f76fb ptp: drain virtual clock sysfs operations before unregistering children
    48044a1132e7d net: ethernet: mtk_wed: setup WDMA_RING_TX(0) for non-DBDC MT7986
    e3619d1fb4780 net: ethernet: mtk_wed: introduce versioning utility routines
    9ccc279dde6a7 net: ethernet: mtk_wed: free up rings during detach
    0ba179aafe69c net: ethernet: mtk_wed: fix reset condition for rx wdma
    ef4bc10e148e9 btrfs: zoned: fix double free of bitmaps on clone failure
    5b76329e2e3d6 btrfs: scrub: fix lost wakeup and hang when cancelling a scrub that is finishing
    a9937b92ba311 btrfs: verity: propagate orphan insertion errors when enabling verity
    a8ab1da2eedc9 gpio: omap: Propagate runtime PM failures in probe and request
    938038b0577a0 seg6: fix transport header for inner IPv4 with IP options
    194c7c39b3d9f wifi: ath10k: Stop unanswered temperature reads
    ab2df30df2f44 9p: do not store the create fid on special files
    56df68067b4f1 9p: fall back to the normal open path for non-regular files
    25056b986f5fb scsi: aha1542: Remove unneeded scsi_dma_unmap() call
    254c1c19c3db7 scsi: aic7xxx: Fix REQUEST SENSE allocation length on big-endian hosts
    fa84b4d87df0a wifi: ath9k_htc: start ANI when an AP interface begins to beacon
    30c0ce4304e8c batman-adv: avoid WARN_ON for orig_ifinfo allocation failure
    b75c03a86bb8d xfrm: zero-initialise km_event in the replay-notify path
    ad996fb4273c7 9p: skip intermediate directory entry name copy in p9dirent_read()
    1a284763224ff fs/9p: rework qid2ino logic
    3d6378314e545 fs/9p: switch vfsmount to use v9fs_get_new_inode
    7daca4e6a161e staging: media: atomisp: use array3_size() for overflow-safe allocation
    12abeda01a69c Input: destroy force-feedback device on input unregistration
    010c849242308 net: sfp: add quirk for Lantech 8330-265D
    74be8dfc9c18f io_uring/sqpoll: do the return-to-userspace work in the SQPOLL thread
    d4d95aee8f79f io_uring: fix task_work add use-after-free with SQPOLL
    716dd7f06d1ce io_uring/sqpoll: Increase task_work submission batch size
    024b89c14d7ce io_uring/sqpoll: zero sqd->thread on tctx errors
    945e2a4d3007f io_uring: don't touch sqd->thread off tw add
    2219ef285c939 io_uring/sqpoll: ensure task state is TASK_RUNNING when running task_work
    0668b1942574f io_uring: signal SQPOLL task_work with TWA_SIGNAL_NO_IPI
    827f1b712caba io_uring/sqpoll: ensure that normal task_work is also run timely
    cf667a4133fe5 io_uring/sqpoll: early exit thread if task_context wasn't allocated
    8e81b9aedecc1 io_uring/sqpoll: use the correct check for pending task_work
    5aad6a6f74f2b io_uring: wake SQPOLL task when task_work is added to an empty queue
    245bf04308696 io_uring/sqpoll: manage task_work privately
    b3c4fb37ce43e io_uring: pass in counter to handle_tw_list() rather than return it
    0291e4605fcd4 io_uring: cleanup handle_tw_list() calling convention
    888f0940d1af9 io_uring/rsrc: keep the old file when a file update fails
    ceec3bb1095db io_uring/timeout: don't rearm a multishot timeout on cancel
    5d627c5ab1a4e io_uring/rw: fail soft links on IOPOLL short or error IO
    16783b0bce349 io_uring: fail soft links on negative IOU_COMPLETE results
    8a7027e237001 io_uring: enable toggle of iowait usage when waiting on CQEs
    244e9be193328 udf: validate vat20->lengthHeader and VAT inode size in udf_load_vat()
    ed60d2b018226 udf: validate VAT inode size for old VAT format
    6231451bff59a mm/ksm: fix userfaultfd protection during merge and unmerge
    e9ef4f544aa18 virtio_net: check RX buffer length before DMA sync
    1ea91c419e2c4 fs: aio: reject partial mremap to avoid Null-pointer-dereference error
    7fa96b37b6ddc bpf: Specify access type of bpf_sysctl_get_name args
    c3940469c4981 bpf: Fix verifier assumptions of bpf_d_path's output buffer
    5065522d2f88a irqchip/sifive-plic: Avoid signed shift in interrupt enable mask
    1843ba8b672e1 mm: page_alloc: remove ALLOC_NON_BLOCK from ALLOC_RESERVES
    86967032e290a bpf: Drop inet_conn_established from lsm sleepable hooks
    6772f2d842d65 bpf: Fix memory access flags in helper prototypes
    552b2fb2601e4 drm/amdgpu: Check cs flags.
    d2d432ebf4fe7 mm/khugepaged: preserve dirty bits when collapsing PTE-mapped THPs
    1b586e4c5aeb0 netfilter: nft_ct: move custom expectation support to helper
    d242b4fe94cf3 netfilter: nft_ct: expectation timeouts are passed in milliseconds

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
---
 .../recipes-kernel/linux/linux-yocto_6.6.bbappend    | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/meta-yocto-bsp/recipes-kernel/linux/linux-yocto_6.6.bbappend b/meta-yocto-bsp/recipes-kernel/linux/linux-yocto_6.6.bbappend
index e36886aea0..c7e7707cc5 100644
--- a/meta-yocto-bsp/recipes-kernel/linux/linux-yocto_6.6.bbappend
+++ b/meta-yocto-bsp/recipes-kernel/linux/linux-yocto_6.6.bbappend
@@ -12,10 +12,10 @@ KMACHINE:genericx86 ?= "common-pc"
 KMACHINE:genericx86-64 ?= "common-pc-64"
 KMACHINE:beaglebone-yocto ?= "beaglebone"
 
-SRCREV_machine:genericx86 ?= "3ad693476cb4cc113480e15b2ae7da1e432b5262"
-SRCREV_machine:genericx86-64 ?= "3ad693476cb4cc113480e15b2ae7da1e432b5262"
-SRCREV_machine:beaglebone-yocto ?= "8919dd56bc1ff6df60d7fec34b03ea95857a3148"
+SRCREV_machine:genericx86 ?= "563acb42acd3c80b646a57aab9f541b37523e0f5"
+SRCREV_machine:genericx86-64 ?= "563acb42acd3c80b646a57aab9f541b37523e0f5"
+SRCREV_machine:beaglebone-yocto ?= "6538a93a9e0ea88701c355a768868d716fd0fc91"
 
-LINUX_VERSION:genericx86 = "6.6.162"
-LINUX_VERSION:genericx86-64 = "6.6.162"
-LINUX_VERSION:beaglebone-yocto = "6.6.162"
+LINUX_VERSION:genericx86 = "6.6.164"
+LINUX_VERSION:genericx86-64 = "6.6.164"
+LINUX_VERSION:beaglebone-yocto = "6.6.164"
-- 
2.43.0

