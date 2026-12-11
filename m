Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20526.1797019513778142986
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 12:05:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YJu1wJBt;
 spf=pass (domain: gmail.com, ip: 209.85.222.43, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-98301b325c4so429233241.1
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 12:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797019513; x=1797624313; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d4MvO+XfGf4zmC2ELFRiZYXArcKLo0+N/JhmYenhzQE=;
        b=YJu1wJBt6HlMERFpTm2Th+zqZH0F0ab+IfAV19Pr74m0U1aoJnY6egGofZezgTlFGV
         uxtEgasEFhYkK/b8ZfqHA+oG7pnmkn1ZtbpYBUmYWJcG+gkaBckNflYG320wEbJc9h8k
         3pnpx4jkMnjJ+hJzDoRJBfGBFEQxwvHSElmeREsRMmZDIdGTucnEwZNxndj2BEpuOVnl
         0kMz4bNZM0nQLiMb5fnZGQlFy3bnHivZp3YmzhC8/TRyeT9fTuLxeU6eakKgY0aKwG0j
         w/9RtVu3R59dw+bD5nQ90YzW8v/99gEkLQ5BKhGguoDv7jgYj3Gu+xsYPaKFIHTtF+ZF
         3uzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797019513; x=1797624313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d4MvO+XfGf4zmC2ELFRiZYXArcKLo0+N/JhmYenhzQE=;
        b=V0wuKafy6z5uqSAf+bTqRG+cKjiLWCBKg6bsHF99EOK/K3YSLMJLGf6jRenrjeJVJk
         zTXInwMRLbCxZ6bSFBLgoflEfq2H/eFH/3A5vrewSrwlEaWoPGN8YqLt4JCnS5CzJ7RF
         lCqBWRANymxkeF89rHiVgW6aDLbxkvRM0dm3g05EDDIG3Cta9sYFGSDjnOR4ki6QF8IR
         e2YZ6DV6lDUERthUO+9b4LnRBVnC0EqtWXCoUePJBfKMvUuvbzr5R3gTdoq3MeE5BHJY
         oGwDCLiujv4X6o4iLbKK/t1+tjfrT1ePhMAihcTsugZ3zBEmZY0kEr0Uf4b9s5oCivBp
         l0ew==
X-Gm-Message-State: AB4q+uEN4YHbg51sM8ZXe0fHn+Z6emvgAdoBReeUUeIw3uAfCaycyp1Q
	cFFEiJUTvg7QPPwlMHhAQafL9foZqgGy1bMrvfq0oaPCD0gLklmKt7hvKp/jWTsjEyw=
X-Gm-Gg: AZFdTZf0OXg9zSul1NElmc+iRYOoIW4n5lvfNHgk+ePcY30rkPbx2JrDmEMMHq70QDU
	dyZ3KF/7w4yU2OgfdpNMIhmDS5pd1D29MH72E9ATPQLvidvLKI23HMFQMoOviIrOUMnPrGRAcIm
	dh/tqct2NXc8+Bd537kxAymduZQeU90V9jG76d88Rg2vsduJ2fMq+tLb1F9kAL65qU/Ze5lyv9B
	sAPoTdDKST/TazuQnxny2tAJSIBOFqf+89Us6xJ9d9viOd4IasiAwzTZ+iykecbNL70AKwDPYze
	jujFtRXRAoGPts6m/33/4Swrb3WzBDIAzzSo/5L5ATV2NKF8BGIprJkL/sLW+dNPCrRudI9FvVd
	FRhwJpG+/Z21TOP1zwXW5L3X33GiscGUtlXb9wtvKkdykT5B8K7HowEUHGD01SrjGDQjun6FL9z
	JWDOvgH3+Vb+rKf8HrEIOY3tEMVR6A1lF0dvtbF6+kU71xvtbcj6c/9ic4CT6rAfLCAwQWL/lHq
	Rfb1FGs/AvXDCVhUbDor3CvLL26ly5dgCnayF5TxH+J2DPEmVlmCZNsrnOT203l54lctbsheR3H
	J3UmKsSkbUHDfxIVOd0VukKu5sq4xF7zlaaLbkDRTytOSdNl/cxgWeM3WR7ORpT6FDvVCRe/35n
	/WtbIzo1QlBOwnOHEnxbt7HccTx8LcMfWz8T6VSf3eJoqgf7P15O9AjXFiiWGWQXtBiSUHNMjzd
	w7cqnHQX0EDxF5TVfN3uXVvaOstwq54QAy2FoatwDKUGY=
X-Received: by 2002:a05:6122:3483:b0:5f0:4a0e:d285 with SMTP id 71dfb90a1353d-5f067672065mr3376087e0c.14.1797019511121;
        Fri, 11 Dec 2026 12:05:11 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17c3d2b2csm138911e0c.1.2026.12.11.12.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:05:09 -0800 (PST)
From: bruce.ashfield@gmail.com
To: richard.purdie@linuxfoundation.org
Cc: openembedded-core@lists.openembedded.org
Subject: [poky][scarthgap][PATCH 01/02] linux-yocto/6.6: update to v6.6.164
Date: Fri, 11 Dec 2026 15:05:06 -0500
Message-ID: <20261211200507.2876217-2-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211200507.2876217-1-bruce.ashfield@gmail.com>
References: <20261211200507.2876217-1-bruce.ashfield@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 20:05:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252680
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
    e2bb30811e063 Linux 6.6.163
    6cd55cc7f6c18 Input: matrix_keypad - propagate error code from matrix_keypad_build_keymap()
    54af20221c220 RDMA/rxe: Flush delayed SKBs while releasing RXE resources
    26e880136a617 clk: samsung: Revert "clk: Use device_get_match_data()"
    210fe6d7aa20a kconfig: initialize sym->curr.tri to 'no' for all symbol types again
    660dd897cc05b bpftool: Fix wrong free call in do_show_link
    7094f9f6cf0cc wifi: mt76: mt7996: fix mt7996_mcu_all_sta_info_event struct packing
    5a9441e41306c wifi: mt76: mt7996: fix alignment of sta info event
    4f55aab31b643 cpufreq/amd-pstate-ut: Don't check for highest perf matching on prefcore
    30026092223c1 printk: Fix LOG_CPU_MAX_BUF_SHIFT when BASE_SMALL is enabled
    5156e14d600a3 nvmet: do not return 'reserved' for empty TSAS values
    7710dc49ae10d apparmor: avoid potential double free when remapping DFA tables
    2627b4456a305 net: bcmgenet: if UMAC was suspended in SW_RESET, restore it to SW_RESET
    94f83b28bac6d net: bcmgenet: stop Tx NAPI before disabling the queues
    2912f5c21ede0 remoteproc: imx_dsp_rproc: Only reset carveout memory at RPROC_OFFLINE state
    8060a3ae8cbd5 smb: align durable reconnect v2 context to 8 byte boundary
    c31c8a0e01371 irqchip/gic-v3-its: Fix over allocation in itt_alloc_pool()
    bbee8e29285ed net: lwtunnel: Drop skb metadata before LWT encapsulation
    8392df9e06f9d nvmet-auth: reject incomplete DHCHAP messages
    08fac23b51e9c kernfs: avoid READ_ONCE() on a kgid_t in kernfs_new_node()
    d75d4b07049b1 PCI/sysfs: Decouple acpi_index from the optional device name element
    e5241710c3773 vdpa_sim: disable page faults around vringh_need_notify_iotlb()
    5e30a8fd207b3 RDMA/erdma: Use IRQ-safe XArray helpers for QP and CQ tables
    9015af4ecd459 libbpf: fix cross-endian build with newer libbpf
    19efeba54142e rtc: ds1685: do not sleep in the power-off handler
    4cca7fe91383f rtc: ds1685: arm the wake-up alarm at power-off only if an alarm is set
    2bafa437948a9 fs_pin: do not trust the pin after a spurious wakeup in pin_kill()
    887bec558a74e block: introduce init_wait_func()
    380cf54244154 block: remove redundant explicit memory barrier from rq_qos waiter and waker
    41e644f89e556 ucount: read the parent ucounts before dropping the rlimit count
    4ba3cc31493f5 splice: retry tee() instead of returning 0 when it races
    11dd5b46c9958 watch_queue: keep info_id separate from rcu_head
    6e1cc21faa81a tun: drop batched packets while the device is down
    92e09e0a575ae netlink: check sk_rcvbuf before charging the dump skb
    5cedf00688a29 openvswitch: use eth_type_trans_careful() in internal_dev_recv()
    824ff2475fc6f net: use eth_type_trans_careful() in __dev_forward_skb2()
    f1c5d916e08af selftests/bpf: cover short IPv4/IPv6 inputs with adjust_room
    be5fff188ef31 loopback: use eth_type_trans_careful()
    f450c2298a2fa net: add eth_type_trans_careful()
    b6bdafd96b74a tcp: avoid double destroy in tcp_abort() of an unaccepted child
    e86b4724bb4d0 net: bgmac: fix TX DMA unmapping and slot cleanup
    a34902e04a381 gro: do not GRO GSO packets with inconsistent payload
    7b2b3f09c51dc eth: bnxt: hand XDP frags over to the copybreak skb
    0770a144e6a69 bnxt_en: Add XDP Metadata support
    a7483cb7fff5a eth: bnxt: free XDP frags when xdp_do_redirect() fails
    5684dbdb9f3d2 bnxt_en: Change bnxt_rx_xdp function prototype
    b8d7ef64ffecd apparmor: Fix namespace reference leak in __aa_find_or_create_ns()
    56ad6b6c08459 apparmor: convert duplicated dfa transitions to match_char()
    b1a3e925e4fec apparmor: add support for 2^24 states to the dfa state machine.
    e529ba349dee8 apparmor: allow restricting unprivileged change_profile
    ec6e8f1e774c7 apparmor: advertise availability of exended perms
    ef3d166f79ec2 apparmor: report a label allocation failure as -ENOMEM
    b6b1cd46feb66 selftests: net: txtimestamp: fix out-of-bounds read in raw UDP checksum
    310b79760a901 rnbd-srv: publish the sess_dev at the end of OPEN
    d8cb9e9ba95dc rnbd-srv: fix use-after-free on two CLOSE messages
    4062767ee2066 block/rnbd-srv: drop the sess_dev kobject unlocked
    93deb589f2422 block/rnbd-srv: don't free the device on a sysfs error
    c49d12d90c06b drbd: take req_lock to skip the initial sync as peer
    c6c0f71eb8b8d drbd: stop the start_resync timer of a dying device
    e95b0cb0825c2 block: partitions/mac: compute the sectors in 64 bits
    a6f435cba9508 blk-mq: exit the hctxs of a queue under tag_list_lock
    713076f1466c7 blk-mq: quiesce a queue that joins a quiesced tag set
    05cef7a6e7170 blk-mq: don't forget a timer the driver has restarted
    a41beacd62449 blk-mq: don't bring back flags of a completed request
    a9c34e0d21ef6 block: Allow using bio_attempt_back_merge() internally
    07c0002942664 blk-mq: keep sharing tags fairly after a queue update
    a1babfa5627cc block: don't lose the status of a failed flush request
    8f5c60c3a04e0 block: fix use-after-free of the disk in sync_bdevs()
    95d264a933408 xattr: always invoke cap_convert_nscap() for security.capability writes
    a1f993db18fa7 fork: Let nobody keep a task that may not come to life
    16163e359467e rtc: s35390a: Read 24-hour mode on access
    4186c61250248 rtc: s35390a: fix typo in comment
    dbd9ddd4cfc9c rtc: s35390a: use u8 instead of char for register buffer
    fd18e3e66178e rtc: s35390a: drop needless struct s35390a::rtc member
    d3b334c355aab rtc: s35390a: Fix alarm not disabling
    8c689ce551a84 rtc: s35390a: Add missing newline to dev_err
    e9bb19cc98c66 net: mctp: free reassembly head skb when key_add fails on SOM
    2f05e0dadef43 net: mctp: mctp_fraq_queue should take ownership of passed skb
    9a48b7fd82d22 net: bridge: netlink: do not clear the vlan info dump error
    f3af04365478a net: bridge: use atomic ops to read/change p->flags (III)
    1239f7c35758f bridge: add bridge_flags_bit enum
    675d57ae828b6 bridge: Add internal flags for neigh_forward_grat
    04258fe1fd53c bridge: No DEV_PATH_BR_VLAN_UNTAG_HW for dsa foreign
    11d54e081223b ice: set in_use only after preparing Tx timestamp index
    e52a4c4030db8 net: dcb: initialize PFC value before calling getpfccfg
    2008bf574d144 net: bcmgenet: restore the Tx coalescing setting when the rings are rebuilt
    c14988edf9ca6 net: bcmgenet: recover from a failed resume
    a6bace50c3785 net: bcmgenet: revise suspend/resume
    ff1312d4ff8ab net: bcmgenet: introduce bcmgenet_[r|t]dma_disable
    3fc8bd6352566 net: bcmgenet: consolidate dma initialization
    ef47079033e84 net: bcmgenet: remove dma_ctrl argument
    291a540566035 blk-iolatency: flush enable_work after going offline
    e1a5a4500286a blk-cgroup: don't free a blkg with its punt work queued
    a9e3df76cea9a blk-cgroup: fix root io.stat byte counts on 32-bit
    bf11ef4b5710e blk-throttle: don't truncate the cgroup v1 iops limits
    24177b0909ed4 nvmet: don't clear sq->ctrl for a Connect with sqsize 0
    924393942038e nvmet-rdma: fix double puts after a failed RDMA WRITE
    a5f483eea879c nvmet-rdma: disable interrupts under rsp_wr_wait_lock
    ca587fb6b0549 nvmet-rdma: flush nvmet-wq on module exit
    9bd1ee9869deb nvme-loop: don't BUG() if a scan runs beside a reset
    9a7ad8e2d260d nvmet-tcp: don't read a removed port at Connect time
    3898c1e40a37d nvmet-tcp: stop listening when a port is removed
    a3bcb3d2df08c nvmet-auth: take only AUTH_Negotiate for a negotiation
    a0f0e4f859191 nvmet: don't truncate the length of big discards
    a8c26fcf7b0f2 nvmet: ignore discard return value
    3b9cdd7a7f628 kdb: unify CMD_BUFLEN definition into kdb_private.h
    929e8db88a87e nvmet: use the enabled transport when disabling a port
    340630d372cde nvmet: make TCP sectype settable via configfs
    9ad225c2562ba nvme: add TCP TSAS definitions
    b0675c0608867 nvmet: protect nvmet_ports_list with nvmet_config_sem
    c07e6802f75e1 nvmet: prevent double-free after metadata SGL allocation failure
    5336409f33786 nvmet: zns: reject a NUMD whose byte count wraps
    fd155ac18eff7 ASoC: xilinx: formatter_pcm: Fix read-modify-write of AUD_CTRL in hw_params
    c1a14ec8ba5d2 net/mlx4: always create the eth and ib auxiliary devices
    5dd99faf54c2b bpf: Fix out-of-bounds btf->types write for split BTF
    8c62055cbde9e usbnet: fix EVENT_RX_PAUSED race in usbnet_skb_return()
    e67dd3898bccb net: dsa: mv88e6xxx: fix 6351 family statistics snapshot
    242d67e369ec0 devlink: region: fix snapshot id leak on kernel-allocated ids
    766750d37800e net: lan966x: release the in-flight slot of a stale TX skb
    615cbbd542b6e perf mmap: Preserve the consumed cursor in forward mode
    42b074996f72a perf mmap: Use the head selected by read_init
    b722548631234 x86_energy_perf_policy: Cleanup: Check fseek() in VM path
    4e2b4353a1793 x86_energy_perf_policy: Fix optarg keyword matching
    395854c19d84d net: lan966x: do not warn on MAC entries that are not port destined
    e32fbfc5ad788 net: lan966x: do not inject uninitialised bytes past skb->len
    8278c52cceeaf net: xps: bound the cleanup loop by the old map's num_tc
    1463513cd7d1f net/rds: do not initialize transports after rds_init() failed
    cdf9abd7ddf48 rds:Simplify the allocation of slab caches
    e797c9a33afe7 net/rds: do not fail init when CONFIG_SYSCTL=n
    e3c95c73023c2 net: tun: hold napi_mutex when deleting NAPI in tun_detach_all()
    3ec96788d4a10 ALSA: usb-audio: Add correct datainterval in the quirks-table for Microbook II
    b3460261c913b ALSA: pcmtest: Honor the enable parameter
    03d1f23cf7b9d net: usb: cdc_mbim: don't enable BHs in tx_fixup under netpoll
    2b85b062519ef net: usb: cdc_ncm: don't enable BHs in tx_fixup under netpoll
    a2ba0bf93500c net: atlantic: Unregister before clearing RXNFC rules
    770d7adc1afbf gtp: hold RCU in gtp_genl_send_echo_req()
    0dfaa6748ee69 pppoe: drop discovery frames with no MAC header
    0b45ca14891a4 tipc: fix refcount panic in tipc_rcv() when receiving shared skb
    d129e4e44eb20 clk: cdce925: Size the PLL child name buffer for any int
    83a3c232a22bb clk: lmk04832: Handle reset GPIO lookup errors
    4750f99810516 ipmr: clear skb->cb[] in reg_vif_xmit()
    d3052891e369a net: stmmac: fix rx checksum offload with extended descriptors
    728e8a8b545fd net/sched: taprio: unwind the netdevice notifier if register_qdisc() fails
    c661617d95772 net/sched: act_api: inherit filter offload flags only on new actions
    daf745582c486 net/sched: gred: keep the qdisc lock while updating the table
    a4e2ea70609ae ASoC: codecs: es*: Modify the registers related to ALC RECOVERY
    fea2de22695b7 ASoC: codecs: wsa883x: disable runtime PM on unbind
    d17423cfa49bb ASoC: codecs: wsa884x: disable runtime PM on unbind
    6b3fc0d0b1bc7 thermal: Fix CPU mask truncation in power limit trace event
    c0eda10bffa00 block: advance iterator after copy-in for SG_DXFER_TO_FROM_DEV
    cefb535515d3f libceph: reject bad connect_seq in msgr1 READY reply
    38095a75a5d5c ceph: don't keep a mon_addr string that failed to parse
    a6b751f04e338 ceph: fix off-by-one NUL termination in decode_encrypted_symlink()
    9caf730f8e5dd ceph: fix page vector leak on encrypted netfs read EIO path
    3cfde62bf8ee2 ceph: mark the superblock active after mounting
    ee1065cbe3593 ceph: remove unused field `i_cap_migration_resv`
    fa2d6733d8d4f netlink: fix out-of-bounds bitmap access clearing stale mc groups
    198cad424a85d ALSA: pcmtest: Reject invalid fill_mode values
    5f62a47b7bb0e tools/cgroup: sum shrinker object counts across NUMA nodes
    7cf7f6d19c02e ALSA: us122l: mark hwdep mappings VM_MIXEDMAP
    78c0f2764b3de scripts/gdb: fix radix tree lookup pointer handling
    6b5a5de69b906 scripts/gdb/radix-tree: add lx-radix-tree-command
    b92c35a6d121f profiling: fix sampling step on 64-bit big-endian systems
    c7200b4f304a4 kernel/reboot: avoid potential deadlocks during suspension
    7b08bcd4451f5 bpf: Use memmove() to load bytes from an skb and an xdp_buff
    e54eece54464c bpf: Propagate btf_add_type() errors in btf_check_all_metas()
    2566d90d6e3dd scsi: elx: libefc: Fix resource leak in efcport_init() error path
    5ca63981668e3 net/sched: etf: initialise the sock_exterr_skb before filling it
    202c9cb213052 tls: avoid field-spanning write when copying crypto info
    f19aa93e7b988 net: tls: Pass union tls_crypto_context pointer to memzero_explicit
    f773b7225710d selftests/net: tcp_mmap: remove unused -k option and keepflag
    2c77e6b5c5a76 net/rds: keep the connected peer's scope id apart from the bound one
    8eb6b1391f711 net/rds: include the scope id in the sendmsg connection cache check
    90fddb8d4d060 net: fix frag_list leak in skb_segment_list() error path
    047105875066b net: sparx5/lan969x: do not read past skb->len when injecting a frame
    2651bbd0e17a2 ALSA: sh: aica: Fix spu_memset() stride
    a0d70dee2422d cgroup/cpuset: check effective mems for a movable-only configuration
    7d3c75c19a22b regulator: irq: freeze deferred hardware access during suspend
    cb1b0c19131cd regulator: irq_helper: replace use of system_wq with system_dfl_wq
    715ce043569dc cpuidle: haltpoll: Only define guest_halt_poll_ns tracepoint when used
    19bf9d622688b ASoC: amd: raven: Fix memory leak in acp3x_dma_close()
    dd49d0aa0c31b ksmbd: select CRYPTO_AES
    1fd8ae7a0832d ACPICA: Initialize parser_state.aml_end in acpi_install_method()
    4de99588da937 nsproxy: Fix cred leak in the error path of prepare_nsset()
    3f906d5432d4c signal: skip blocked signals in dequeue_synchronous_signal()
    3ef08f892bd19 eventpoll: propagate wakeup source creation failure in ep_modify()
    7f33a4c36f659 proc/kcore: advance the vmalloc retry by the last copy, not the total
    fbc877157401f ASoC: wm8994: follow AIF clock source changes in MCLK gating
    2a4c7cdbaf162 tipc: fix use-after-free of broadcast reception link at node release
    2730a816267ec ata: libata-core: Ignore forced transfer modes the host does not support
    81a535f1b4c2d net: shrink the payload-only part of skb dataref to one bit
    c3db434d28113 veth: schedule the peer's NAPI after XDP_TX when only GRO is enabled
    1b0793606a248 net: sparx5/lan969x: do not clobber the PSFP cycle timer update period
    5b5897c33d0f7 virtio-net: fix frag overflow in big packets receive
    4e9ec23592e79 ionic: free port_info when probe fails after the port is set up
    248f5c9236630 ionic: fix port_info use-after-free on firmware recovery
    cdd0837de3afb nvme-fabrics: clear the poll map if no poll queues are mapped
    c1acde4e174a8 nvme-fabrics: limit each queue type to the number of online CPUs
    8bf33026231ed nvme-fabrics: reset io_queues before computing the queue mapping
    456ece16be40d perf c2c: Fix memory leaks on output fields
    b68e3dee7f9b2 sh: Select BINFMT_FLAT_NO_DATA_START_OFFSET for !MMU
    05edbe1460e8a sh: Emulate one-byte cmpxchg
    192ed9e0491a9 ASoC: samsung: midas_wm1811: run FLL1 at the AIF1 configured rate when idle
    9318963a37498 ASoC: samsung: Use snd_soc_substream_to_rtd() for accessing private_data
    6bcea532f1068 ASoC: wm8994: fix MCLK index used for setting MCLK rate
    e7311d91565da ASoC: wm8994: don't lose the AIF clock ratio when staying at 32kHz SYSCLK
    e82ce0074134d ASoC: wm8994: fix MCLK gating for AIF clocks sourced from MCLK2
    475a746a7a2ca selftests: ALSA: pcmtest: Compare all captured bytes in ni_capture
    df6e58a2b9d52 gtp: hold RCU for the device lookup when adding a PDP context
    52ed58cc517ca gtp: set a valid genl command in PDP context get and dump replies
    43d414006ca3f selftests: ALSA: pcmtest: Make room for the longest fill pattern
    a840896dfff56 selftests: ALSA: pcmtest: Check the frame count of each transfer
    c2882ce44f994 platform/x86: ibm_rtl: Fix potential OOB read at signature search
    b5337113fde65 Drivers: hv: vmbus: Check ACPI companion before use
    5ba99da09a5b3 ocfs2: initialize status waiters before publishing them
    6b6c3f0a67487 ocfs2: reserve xattr value tree metadata only once
    c958691798e31 net: skbuff: don't copy alloc_cpu in skb header copies
    2448daed7207e ksmbd: reject FILE_ATTRIBUTE_TEMPORARY on directories
    c3234ac719af9 ksmbd: reject foreign RPC pipe handles on IPC$ read and write
    5f49ba2f78de7 smb/server: fix trailing period in generated short names
    8fd03eb0f9586 ksmbd: Correct typos in multiple comments across various files
    df0faab49774d ksmbd: report IPv4 and IPv6 addresses independently in iface query
    b868318991c72 smb: move some duplicate definitions to common/smb2pdu.h
    8343f6228cc4f smb: move create_durable_rsp_v2 to common/smb2pdu.h
    cbea0416d582f smb: move create_durable_handle_reconnect_v2 to common/smb2pdu.h
    83bbf482b3faa smb: move create_durable_req_v2 to common/smb2pdu.h
    cad93a05a7259 smb: move smb_sockaddr_in and smb_sockaddr_in6 to common/smb2pdu.h
    ce2829c1055db cifs: Update description about ACL permissions
    a94791b319b43 ksmbd: fix invalid Next offset in interface info replies
    ddb4896d10268 ksmbd: fix unlocked IPv6 addr_list walk in fsctl_query_iface_info_ioctl()
    c31d0b03aeb18 ksmbd: fix link speed query in fsctl_query_iface_info_ioctl()
    44897b0912a00 ibmveth: wait for the RX poll to return before freeing the RX queue
    982237f281052 ibmveth: wait for in-flight transmits in ibmveth_close()
    1d29a8e8e6ea8 ibmveth: return the error when set_channels cannot add TX queues
    fc96f9a04f8cf ibmveth: fix netpoll races with RX replenish
    a4ec6def54630 team: reject CAN, IEEE 802.15.4 and 6LoWPAN devices in team_port_add
    9aaebc798b138 ipv6: Hold RCU when emitting route hardware flags notification
    4c9e990dc841d platform/x86: gpd pocket fan: Cancel work before releasing GPIOs
    56d3d7269b7cb ipv6: account route exceptions to the netns of their dst
    333dc11fdaebd net: axienet: release every RX buffer in axienet_dma_bd_release()
    ba98118f6d71c bridge: mcast: Delete empty MDB entry when port group creation fails
    f261722d0c338 net: bcmasp: account for offload header in TX short packet padding
    4cc3c63a8747a net: bcmasp: fix OF node reference leak for phy_dn
    57c32d7640b26 net: bcmasp: validate minimum RX packet size in bcmasp_rx_poll()
    e44e5f427318c net: bcmasp: unmap previous DMA mappings on TX map failure
    3d53e78465916 net: hix5hd2: serialize timeout recovery with interface teardown
    f8f7ec1ccc2e2 octeontx2: Fix use-after-free of qos node in delete path
    09bb42ce72497 tls: device: protect async RX resync state during device-down
    bd2e8296521cc tcp: tcp_metrics: use the socket netns, not the dst device netns
    24343205f96d4 net: openvswitch: drop IP fragments on SCTP set action
    6d181b2b1d70f net: openvswitch: skip IPv4 later fragments on TCP/UDP set actions
    d51b9229bc5b9 vhost: vringh: use get_user()/put_user() for IOTLB 16-bit accesses
    7a329558ed26f dt-bindings: clock: mediatek: Add MT8516 fallbacks
    712448f9497e7 ASoC: cs42l56: Remove the ADC Mute Switch control
    ce1e3cb202fd2 timers: Clear pending_map on CPU hotplug
    46c1983bcae5a rtc: class: Make the time32 hctosys limit configurable
    e8ab00f9c5d27 rtc: mpfs: Fix alarm register word order
    bd381c46ef1e2 net: stmmac: avoid duplicate XSK TX completions
    2efba6b10bcd4 mptcp: options: dss: avoid printing uninit csum
    cae29e8e4891f mptcp: options: mpc: avoid printing uninit data
    84bede5db6dca net: stmmac: xgmac: do not treat TBU as a TX event
    39f76146caad3 RDMA/mlx5: Fix CQ resize destination index mask
    713558512bd62 net/sched: act_api: reject duplicate actions in a batch
    d94c6be1c0c7d cgroup/cpuset: use mems_allowed_seq when checking a policy nodemask
    5ba4bb6e3f3b2 block, bfq: initialize active lists for all actuators
    50e96965800a0 ALSA: aloop: Keep the timer source alive until card release
    3b39db0b5368d pNFS/flexfiles: make pg_init retry loops killable
    2c98bee680bef nfsv4/pnfs: use the MDS authflavor for data server connections
    69518e80c1549 ALSA: pcm: Protect channel-map reads against runtime detach
    d80f03e41802c ALSA: pcm: Remove channel-map controls before freeing substreams
    add182e88ecab ALSA: pcmtest: Pin the module while pattern files are open
    1d8311859e892 nios2: ksyms: Declare __mulsi3 export
    079813024cf2e netfilter: xt_dccp: handle reserved options as single-byte
    782c1e63ab4e4 netfilter: flowtable: use the vlan id, not the full tci, in the tuple key
    5ecd8e001f17c ipvs: fix more races around the overload flag
    3468d5cb0cbfd netfilter: nf_conntrack: avoid truncating IPv6 nexthdr offset
    1f43860809a78 octeontx2-af: Fix CQ enable state tracking after AQ writes
    ee00f1fa2ecfe ALSA: oss: Keep emulation modules loaded until object teardown
    3f93e4a7e6607 ALSA: pcm: Protect the unregister notifier traversal
    ebd5237a591ac selftests/bpf: Run the cpumask map insert tests only for the test task
    f46128a9979e6 dt-bindings: vendor-prefixes: Add Sensylink
    66c674942ab41 RDMA/usnic: Bound buffer size to sizeof(buf) in flowinfo_read()
    6b3dc360387a3 RDMA/rxe: Clear pkt->qp before the early drop exits in rxe_rcv()
    f51f8a525824f ASoC: tlv320aic32x4: Fix definition of TAS2505 HP Driver Gain Volume control
    1bc6e8aedfa11 ASoC: tlv320aic32x4: clean up driver code formatting and logging
    7d03a14f8c707 ASoC: tlv320aic32x4: move regmap_config into i2c and spi drivers
    64e4a2bafc42e ASoC: tlv320aic32x4-spi: Simplify probe()
    7511877c521e7 ASoC: tlv320aic32x4-i2c: Simplify probe()
    5b8e01f7b0250 ASoC: codec: tlv320aic32x4: Add enum aic32x4_type to aic32x4_probe()
    efce920ddd698 ASoC: codecs: sta350: Fix definition of limiter threshold controls
    22170f9dc998a ASoC: codecs: sta32x: Fix definition of limiter threshold controls
    8cbef88025d52 RDMA/srp: Avoid reading uninitialized has_port on srp_parse_in() failure
    adaa4a2de7de9 RDMA/core: Reject LAG selection when source MAC lookup fails
    3c81be1d8bce3 RDMA/core: Free unpublished port statistics after initial-read failure
    078e6eefa8704 RDMA/core: Preserve the selected source GID on failed AH modification
    69290e721115f power: supply: gpio-charger: Report discharging without input power
    36c82dad6468b usb: gadget: dummy_hcd: prevent unbind via sysfs
    a53a51b9d5099 usb: gadget: dummy_hcd: fix SuperSpeed ep0 maxpacket
    c12ec6e1c9f6c bpf: Use memmove() to store bytes in an xdp_buff
    dda1ab80b6ac9 bpf: Use memmove() to store bytes in an skb
    4588284c6c257 bpf: Use the socket of a sk_lookup test run under RCU
    59c5926aa0155 bpf: Craft non-linear skbs in BPF_PROG_TEST_RUN
    1dec3ddb885df bpf: Reorder bpf_prog_test_run_skb initialization
    47e7b481b6351 bpf: Refactor cleanup of bpf_prog_test_run_skb
    35cc781f381eb bpf: fix cgroup_skb prog test run direct packet access
    fe0a053e40c03 bpf: Don't take a program with a target program for an iterator
    ac2c7f3130c5a netfilter: nft_compat: restrict raw table targets/matches
    5fb36c9db2348 selftests: netfilter: fix return value in zone subtest
    c0d2f46b233ac selftests: netfilter: conntrack_vrf.sh: prefer socat, not iperf3
    0d89ba1b06420 selftests: netfilter: conntrack_vrf.sh: move to lib.sh infra
    3a2494170b4f2 netfilter: conntrack: fix unlikely UaF in gc worker
    610bd48f5cca2 power: supply: qcom_battmgr: report full batteries
    d8fc1e57bbc16 bpf: Don't take an extension for a writable raw tracepoint program
    d7a76b9b80734 bpf: Don't take an extension for an iterator program
    b57c15624cb92 bpf: Don't bind a program to a netdev that goes away
    2190de7333369 bpf: Fix stale offload->prog pointer after realloc
    4b6487fc895e7 bpf: Bound the nesting that the BTF show code follows
    1e49688900d8b bpf: Clear sk_refcnt of a clone before its storage is linked
    926cf2d4e276d bpf: Update the SRH state if End.B6 fails late
    8befa1caf9e36 bpf: Pull the inner header for End.DT6 in End.BPF
    01e927630f66a bpf: Validate the SRH which End.DT6 uncovers in End.BPF
    e1b668adaa02c bpf: Read the probe of a perf event under event_mutex
    d51deb4962a57 bpf: Add show_fdinfo for perf_event
    5954fb6901ebb bpf: Add support to retrieve ref_ctr_offset for uprobe perf link
    919fe7f3c8ef3 bpf: Don't let bpf_skb_adjust_room() use up the MSS
    2254f1d78b7e7 bpf: Make bpf_skb_adjust_room metadata-safe
    6d0f9e4d3b1fc net: Helper to move packet data and metadata after skb_push/pull
    4dc2d7e394735 power: supply: qcom_battmgr: report the USB type from USB_ADAP_TYPE
    141c45e045cd3 bpf: Fix verifier WARN on narrow read of bpf_tcp_sock u64 fields
    cc3f5eec9009b gre: keep the UDP tunnel GSO type when completing GRO
    aab6d76802cf1 calipso: update payload_len when removing the CALIPSO option
    6bcabe79596da ASoC: codecs: sta350: Fix definition of Ch2 and Ch3 Volume Bypass controls
    efae6811cee7f ASoC: codecs: sta32x: Fix definition of Ch2 and Ch3 Volume Bypass controls
    5c99e589e3254 ASoC: codecs: tlv320adc3xxx: Fix definition of AGC Target Level control
    9c840ade1630a ASoC: codecs: da732x: Fix definition of ADC2 EQ Overall Volume control
    2fa9016110fbe ARC: Strip libgcc debug information when generating BTF
    69f84882ebf8f ALSA: 6fire: take stream_mutex in the Digital Thru control
    ff881a3b77903 usbnet: fix smp_processor_id() use in preemptible context
    3343fc0c5d3e6 ima: reject a kexec buffer whose declared size exceeds the buffer
    10260fc23c566 blk-iocost: account zone append completions in latency stats
    5f45e89b80a71 blk-iocost: charge zone appends as writes
    b9e2b0610e8fe bpftool: Fix inverted tracefs validation when scanning /proc/mounts
    bf660aedd4aef HID: wacom: fix wacom_intuos_irq NULL pen_input deref
    2b045d1563e1f ALSA: vmaster: Protect follower lookup and setup
    a8d3c34c8e873 selftests/bpf: Unmount the bpffs that cgroup_hierarchical_stats mounted
    45fccb3b0ec07 selftests/bpf: Keep the bpffs of cgroup_hierarchical_stats private
    e1fbaccdf945b net: use the full socket in sk_mc_loop()
    5ac9a4c7329fd bnx2x: fix header length calculation for encapsulated TSO
    182f2e4e1aa0c net: usb: lan78xx: reject invalid EEPROM write requests
    54ac400341e33 macsec: prevent AES-GCM nonce reuse after packet number wrap
    e99b04f0a3290 selftests/bpf: Fix prog_tests framework subtest count checks
    b716389e51137 tracing: Print a signed histogram key as signed
    6176fa6b14c1a net/smc: hold a reference on net_device returned by pnet_find_base_ndev()
    9c28c925cba5c tracing: Avoid BTF lookup in atomic context
    7b7dbc45557bc tracing: Clamp the printed end of a histogram bucket at U64_MAX
    19b982bcb2cf8 tracing: Only report the stacktrace modifier on a real field
    55a97d8fce847 tracing: Print the bucket size as unsigned
    12b8922423e74 ASoC: mediatek: mt8195: Fix ETDM probe error handling
    79ef1fba9369e ASoC: mediatek: mt8195: Fix HDMI TX startup error handling
    810de83a009f3 ASoC: mediatek: mt8195: Fix ETDM startup error handling
    300da6b015593 ASoC: mediatek: mt8195: Fix ETDM MCLK error handling
    1b59725823c32 ASoC: mediatek: mt8195: Propagate IRQ lookup errors
    cfb2d78510d00 ASoC: mediatek: mt8195: Fix runtime resume error handling
    53456e583243e ASoC: mediatek: mt8195: Check paired MEMIF clock enable in FE trigger
    3fcb487c3ac27 ASoC: mediatek: mt8195: Fix FE startup error handling
    5d57447dcb0e3 ASoC: mediatek: mt8195: Fix paired memif clock error handling
    434696d7984cf ASoC: mediatek: mt8195: Fix main clock error handling
    8c7bbdabe9165 ASoC: mediatek: mt8195: Fix timing system clock error handling
    2393ae557b0f4 ASoC: mediatek: mt8195: Fix register access clock error handling
    e3e6f885c208e ASoC: mediatek: mt8195: Fix tuner clock error handling
    61f8ec171945f ASoC: soc-component: Fix return type of snd_soc_pcm_component_pointer()
    ef60278ffeb99 ASoC: soc-ac97: Fix error handling in snd_soc_new_ac97_component()
    311d35e8ad462 ASoC: ops: Fix return value in snd_soc_limit_volume()
    1508fca246d81 ASoC: soc-link: Correct stream stop operations in snd_soc_link_trigger
    2e789563417f6 ASoC: remove unused substream in macro soc_link_mark_pop
    6662f1688738a spi: tegra114: initialize native chip selects inactive
    1b32eda05a861 selftests: keep the build status from wrapping to success
    f08932a649ec6 ASoC: qcom: sdm845: Disable the quaternary MI2S bit clock on shutdown
    c7b29f95889cc ASoC: qcom: sdm845: set quaternary MI2S codec DAI to I2S format
    6d4eedb1f9731 ASoC: qcom: sdm845: add handling of secondary MI2S clock
    7b344f952ddb4 ASoC: Intel: avs: Prevent module info underflow
    446031ffd929c ASoC: Intel: avs: Unprepare a stream when recovery occurs
    28ad87521ea76 ASoC: Intel: avs: Store pointer to link_stream in dma_data
    0e6fbb1349e03 ASoC: Intel: avs: Store pointer to adev in DAI dma_data
    d1c8a6afd1b13 ASoC: Intel: avs: Remove redundancy around DAI shutdown
    594a3f3753067 ASoC: Intel: avs: Relocate HDA BE DAI specific operations
    13deda66e8686 ASoC: Intel: avs: Switch to new stream-format interface
    a85eafdb8e814 ALSA: hda: Upgrade stream-format infrastructure
    bb23eec7e395f ALSA: pcm: Introduce MSBITS subformat interface
    0cd25d3168836 ASoC: intel: avs: convert not to use asoc_xxx()
    20188e40f9f7a RDMA/irdma: Fix FRWR IRDMAQPSQ_PBLADDR field population
    90d0bb03edf63 IB/rdmavt: Fix error unwind path for qp_priv_init() in rvt_create_qp()
    46c0c8fe5d2d6 kselftest/arm64: signal: copy each test binary only once
    d27b48f61f9c7 ALSA: core: Serialize snd_refcount put and sync
    1f975628041d5 selftests/bpf: Create the vxlan devices of test_tunnel with their MAC
    6254266300b9f selftests/ftrace: Avoid unlink error on first run
    d62748818061f RDMA/rxe: bound the WQE opcode before indexing rxe_wr_opcode_info[]
    81d2d03b3c606 RDMA/rxe: Fix out-of-range unsigned-to-signed conversion for RDMA message in 2GiB size
    e04100461ab81 RDMA/rxe: Hold netdev reference for transmit skbs
    f19f0b9270b56 RDMA/rxe: Let destroy qp succeed with stuck packet
    095d079df93fc RDMA/rxe: Make rxe_loopback match rxe_send behavior
    1706290f1a8de RDMA/rxe: validate inline sge_offset in finish_packet() before indexing inline_data[]
    92ef85e25134b RDMA/rxe: reject IB_WR_REG_MR from user QPs in rxe_reg_fast_mr()
    267e168ef9b4f RDMA/rxe: refuse to destroy a QP with type 2 MWs still bound
    945a413d47ac6 spi: omap2-mcspi: handle DMA setup failures
    9a2bbd61c5860 spi: omap2-mcspi: Use new spi_xfer_is_dma_mapped() helper
    8d1211e48f234 spi: Introduce internal spi_xfer_is_dma_mapped() helper
    bf052a1fb6507 ALSA: pcm: Add refcount for races between drain and unlink
    43b4b873ed5c3 ALSA: Add simple refcount helper functions
    fd1880d6bd6b7 irqchip/gic: Fix UBSAN shift-out-of-bounds in GIC helpers
    eeca1b491e627 irqchip/gic(v3): Replace gic_irq() with irqd_to_hwirq()
    7f03423ddb4c4 irqchip/gic-v3-its: Don't free the tables of an enabled ITS
    8016f8ba37950 irqchip/gic-v3-its: Don't free a vPE table shared with another ITS
    3094be7c92b34 irqchip/gic-v3-its: Share ITS tables with a non-trusted hypervisor
    a913540354e2f irqchip/gic-v3-its: Clear vpt_page after freeing the pending table
    d34caa0fd3b9e rxrpc: Revert "rxrpc: rxperf: Fix missing decoding of terminal magic cookie"
    4d1be774ce780 IB/IPoIB: Cancel normal flush work on device stop
    5a85f9f696f75 net: axienet: free outstanding TX buffers in axienet_dma_bd_release()
    8d807b0cae276 ata: libahci: re-enable FBS after error handling on a port multiplier
    e0b4031206f8f dt-bindings: vendor-prefixes: add Ambarella
    99b3d3340e5c2 scsi: hisi_sas: Fix incorrect delay values from magic-number cleanup
    c3876462996fb scsi: libsas: Fix out-of-bounds memcpy() in sas_ssp_task_response()
    01f516b535e89 net/mlx5e: use skb_share_check() in the loopback selftest hook
    2afdf145d40fd net: stmmac: selftests: use skb_share_check() in the loopback receive hook
    78c9756deeec5 net: selftests: use skb_share_check() in the loopback receive hook
    db3a20d94b2c0 Bluetooth: MSFT: Serialize handle map cleanup with event processing
    d7d871eb50b86 Bluetooth: btintel: Zero version data before parsing TLVs
    14d651c5c830a Bluetooth: btintel: propagate version TLV parsing errors
    354f5439fb5fb Bluetooth: hci_sync: Protect IRK identity reads with RCU
    7b6680b21010c Bluetooth: 6lowpan: Drain RCU readers on registration failure
    6ff38c6cc6945 Bluetooth: msft: Lock failed probe cleanup against feature readers
    6f11e3ee73f27 Bluetooth: MGMT: Reject quality report requests during unregister
    d56da3d8c5be6 Bluetooth: ISO: Hold the listener during disconnect notification
    a5fabcd656b2a Bluetooth: hci_sync: Serialize devcoredump reset during device open
    06901a982fa11 Bluetooth: hci_core: Keep RCU protection through LTK filtering
    5f0253c3d1ca9 Bluetooth: Add missing newline to bt_dev_{err,warn}_ratelimited()
    74f6eebd5d505 Bluetooth: 6LoWPAN: Use RCU-safe device list removal
    51d25890b1bcf Bluetooth: MGMT: Fix leaking instance on Add Extended Advertising Parameters
    cdbddfbe663b2 Bluetooth: MGMT: Fix pending state of instances added without HCI traffic
    41494c00aa342 Bluetooth: btusb: Preserve event and ACL packet ordering
    8e59888df7d76 Bluetooth: btusb: Make btusb_recv_{event,acl}() take struct hci_dev *
    bd817236f9ddc Bluetooth: L2CAP: hold chan in l2cap_ecred_conn_rsp()
    72b32e2dc8a14 Bluetooth: L2CAP: hold l2cap_conn::lock in l2cap_connect_cfm()
    88d3c244c01f0 Bluetooth: L2CAP: take chan->lock for l2cap_chan_add/ready/del
    5a83335b53b4e PCI: Fix out-of-bounds MMIO read in nvme_disable_and_flr()
    c1af5f58f7804 ARM: 9519/1: dma-mapping: Fix wrong free function in __iommu_alloc_simple() error path
    16e4d5d387398 ARM: 9492/1: alignment: fix LSR #32 and ASR #32 offset decoding
    2851d1a3ebb9c ARM: 9486/1: set !LPAE MAX_PHYSMEM_BITS to 32 and remove supersection mappings
    f175dabbac2e9 rpmsg: virtio: fix error handling in TX buffer wait
    d475e33fb8aaf rpmsg: virtio: EPOLLOUT support
    7d0d1920a5c37 rpmsg: virtio: Remove uncallable offchannel functions
    dac4035a96b61 rpmsg: mtk: release channel OF node on device teardown
    7d0660a1d7cf0 ASoC: codecs: wm8510: Fix definition of ADC Inversion Switch control
    6a981809374f8 ASoC: codecs: wm8750: Fix definition of ALC Capture NG Type control
    8bf9595a42351 ASoC: codecs: wm5100: Fix definition of EQ3 Band 1 Volume control
    83d6284ab6b06 ASoC: codecs: wm8737: Fix definition of zero cross switches
    0f3b6d9c7ab32 ASoC: codecs: wm_hubs: Fix definition of MIXINR to MIXOUTR volume control
    9f33f6d86efb2 ASoC: codecs: wm8955: Fix definition of Treble Cutoff control
    02c233078a314 ASoC: codecs: wm8994: Fix definition of WM8958 noise gate hold time controls
    941dfb5737907 ASoC: codecs: wm8985: Fix definition of ADC 128x Oversampling control
    70a2312f36543 ASoC: codecs: wm8983: Fix definition of ADC 128x Oversampling control
    c613f94c0a35a ASoC: codecs: wm8991: Fix definition of LOMIX AINLMUX Bypass Volume control
    950671d6f7c60 ASoC: codecs: wm8991: Fix definition of right input PGA controls
    e868f4c87ec8a ASoC: codecs: wm8990: Fix definition of LOMIX AINLMUX Bypass Volume control
    d2773a8255944 ASoC: codecs: wm8990: Fix definition of right input PGA controls
    0533140ba5460 serial: pmac_zilog: report received breaks
    6b12f73fc281c serial: ma35d1: Do not force-enable an unselected console
    52f53f5dddfa8 platform/x86: hp-bioscfg: fix oops on short integer attribute buffer
    23246a5c27ca4 platform/x86: hp-bioscfg: validate SPM state returned by firmware
    3b86a595ba3c2 platform/x86: hp-bioscfg: fix off-by-one in password length check
    00f5db92d9e94 ALSA: pcm: Unlink substreams before releasing them
    f3c1a310f48a4 wifi: cfg80211: track SSID regardless of country data
    4f7c8b9de7e32 ipvs: fix buffer overflow when sending sync messages
    19158a4a8b847 module: Fix uninitialized count read of unloaded taint tracking record
    817ec93354f2c thermal: ti-soc-thermal: Fix the return value in ti_bandgap_get_sensor_data() kernel-doc
    e2fac28fea493 tools/thermal/tmon: Fix string truncation warning in optarg copy
    d21e20b3a2537 thermal/drivers/sprd: validate the sensor id from the device tree
    cdd662f8002f6 ALSA: usb-audio: Use fixed control index for us16x08 mixer elements
    5027de87bee94 ALSA: vmaster: Serialize hook registration with control callbacks
    5fffa55484b09 ALSA: line6: Use kzalloc() for PCM buffer allocation
    de8f94a5cf0d3 ALSA: jack: Fix kctl free at error in snd_jack_kctl_new()
    10e2212d7739e ALSA: pcm: Fix driver_tstamp value reporting
    0a6b9398588bc ocfs2: validate chunk and block counts of the local quota file
    69dd04f8b7384 ocfs2: fix possible deadlock between nfs_sync_rwlock and fs_reclaim
    3a6df319db221 ocfs2: retain all security xattrs during inode creation
    84018d80b72c9 lib: validate in-memory LZ4 chunk length
    25adebae5027d sh: sh7785lcr: Register the PCA9564 controller as I2C bus 0
    2cc9b78a4551b ASoC: atmel-i2s: use optional API for gclk
    149ce0cb037c2 ASoC: atmel-i2s: use optional API for muxclk
    152ff809d0960 ASoC: atmel-i2s: fix MCK generator error handling
    926c8c22463ce ASoC: intel: atom: Fix .shutdown() being skipped on rollback
    c53afee87aa43 ASoC: Intel: atom: Use scoped_guard() for scoped locking
    75f0faf06be4f ASoC: intel: atom: Use __free(kfree) for stream pointer
    6e86a3df7db06 ASoC: imx-pcm-rpmsg: Fix imx_rpmsg_pcm_close() being skipped on rollback
    643475eaded19 ASoC: atmel: atmel-pcm-pdc: Fix atmel_pcm_close() being skipped on rollback
    d0d0cbbbb24e6 ASoC: amd: yc: Fix acp6x_pdm_dma_close() being skipped on rollback
    dd5c95e9ae090 ASoC: amd: vangogh: Fix acp5x_dma_close() being skipped on rollback
    caa5b4f97feb9 ASoC: amd: renoir: Fix acp_pdm_dma_close() being skipped on rollback
    934576b6339a5 ASoC: amd: raven: Fix acp3x_dma_close() being skipped on rollback
    7e2e831279e43 ASoC: amd: ps: Fix acp63_sdw_dma_close() being skipped on rollback
    68f6576b25adb ASoC: amd: ps: Fix acp63_pdm_dma_close() being skipped on rollback
    b0c3f398572a9 ASoC: amd: acp: Fix .close() being skipped on rollback
    e04868b5fa994 firmware: cs_dsp: clear dsp->running on the cs_dsp_run() error path
    75849948cf440 nvme: pass partition flags to passthrough checks
    e980903adec43 nvmet-auth: reject undersized AUTH_SEND payloads
    0b373291c7b56 nvmet-fc: don't drop the last assoc reference in nvmet_fc_delete_ctrl()
    33dc48ce392a9 nvme-tcp: store and use the caller's network namespace
    d050959855dcc nvme-tcp: fix selinux denied when calling sock_sendmsg
    8043315cc395d nvme: tcp: split controller bringup handling
    838eb0a75fd1f s390/uprobes: Fix off-by-one bug in emulated PER handling
    59de2c13ca96b clk: qcom: rcg2: Clear force enable after rate failure
    8db8b3a826f9c clk: qcom: rcg2: Propagate force-enable status errors
    2eed5d462fb9d clk: qcom: rcg2: Initialize shared floor clock state
    26ad080944c0a clk: qcom: mmcc-msm8960: Configure PLL15 only on APQ8064
    b88e374d3a717 clk: Use device_get_match_data()
    85aae5230f47b clk: qcom: mmcc-sdm660: Fix MDSS AHB clock HWCG register offset
    0bc24305844bc clk: qcom: mmcc-msm8996: Fix FD AHB clock register offset
    a31cb754def97 bus: arm-cci: Drop cci-control-port node reference in __cci_ace_get_port()
    5660ddb1146c2 bus: arm-cci: Drop CPU node reference in cci_ace_init_ports()
    8009a6156608a char: scx200_gpio: check cdev_add() return value
    4183df28a3564 thermal/drivers/ti-soc-thermal: Cancel pending alert work on remove
    f73fd5263b3b9 comedi: pcmuio: validate the IRQs supplied by userspace
    3aae32f60ab78 comedi: pcmmio: validate the IRQ supplied by userspace
    a8a44344cd7c0 comedi: dmm32at: validate the IRQ supplied by userspace
    f0d80649f670d comedi: dt2814: validate the IRQ supplied by userspace
    200a88e25f86d comedi: ni_atmio16d: validate the IRQ supplied by userspace
    ea42b58d5cb24 comedi: comedi_parport: validate the IRQ supplied by userspace
    d4f1a8c57374a net: alacritech: fix dma_free_coherent() in error path
    ae8a0556e82bf serial: max310x: don't power down the port mid-transmission on close
    e585d95bbf9d4 serial: max310x: fix RS485 delays being programmed as bit-times
    091017851eb44 serial: max310x: centralize the RS485 transceiver programming
    24d6827a97feb serial: max310x: fix breaks not reaching the wire in RS485 mode
    f9d89d205073b serial: max310x: use common power function for all variants
    28672a51d4863 serial: max310x: use common detect function for all variants
    0b99264e837fc serial: max310x: simplify probe() and remove() error handling
    379ba3d7fc6c5 serial: max310x: remove holes in struct max310x_devtype
    d3e6887d80801 serial: max310x: remove trailing whitespaces
    148346218dd75 serial: max310x: don't clobber the TX break bit in set_termios
    c417a09f12eea tcp_cubic: fix divide by zero and endless loop on bad module params
    69590da1bcc79 tcp_hybla: fix divide by zero on rtt0 == 0
    28f0d41c58b83 tcp_bic: fix divide by zero on max_increment == 0
    8342d7b11e98c wifi: mwifiex: append hotfix number to firmware version string
    e6db7cc16c833 wifi: mac80211: reserve MME tailroom for protected beacons
    0c2cef7180c25 wifi: mac80211: fix encryption tailroom
    ad6eea849473c RDMA/efa: Fix race between admin command timeout and completion
    9df68097f91bf RDMA/siw: Enforce IB_ACCESS_REMOTE_READ for read responses
    75c1e60e83ed7 clocksource/drivers/timer-mediatek: Fix random crash at boot
    c400cb3db04b2 calipso: hash the cache key, not the option start, in calipso_cache_add()
    f85197b7ad4dc PCI: qcom: Honor IOMMU provider's #iommu-cells in qcom_pcie_config_sid_1_9_0()
    b4449d6b58b8a ALSA: rawmidi: Drain input work before freeing the runtime
    56990033d1839 fbdev: gxt4500: Release WC setup on probe failure
    fbd0970689ff7 platform/olpc: Reserve space for a string terminator
    e2045dc44bce1 platform/x86: intel_telemetry: initialize default trace verbosity
    e5102d0cfc506 platform/x86: msi-ec: Report valid charge thresholds when unset
    a20e8d8d935d4 platform/x86: asus-wmi: validate custom fan curves on enable
    7531379fcdb4c ALSA: jack: Remove debugfs before freeing unregistered jacks
    b5750c34b31d0 mm/hmm/test: reject overflowing page counts
    8187ac6443b0d wifi: ath12k: avoid IDR mutation during vif mgmt TX cleanup
    21ab62392c5ca wifi: ath11k: avoid IDR mutation during vif mgmt TX cleanup
    621823bb69b19 wifi: ath11k: avoid IDR mutation during pending mgmt TX cleanup
    463712c7a2ce5 wifi: ath10k: avoid IDR mutation during TX cleanup
    cc96bcb848b23 rcutorture: Fix divide-by-zero with fwd_progress_div=1
    8016b9882cc9c ASoC: codecs: rt5659: propagate GPIO errors
    47daa6bffab43 nfs: set gencount on protocol-specific remove
    870f9c0597826 mtd: rawnand: pl353: fix clk reference leak in pl35x_nfc_setup_interface()
    0e8825e48a9d0 power: supply: generic-adc-battery: Propagate charged GPIO errors
    703f66bea87e7 btrfs: defrag: fix check to see if next extent can be defragged too
    405f796ba5afd btrfs: qgroup: fix swapped blocks existence check when tracing after COW
    63e12ec435704 btrfs: qgroup: do not treat "ret > 0" as error when deleting a qgroup
    faf8b7c4c55f1 btrfs: fix incomplete iteration over fs state when logging messages
    99954ef3d3411 btrfs: zoned: fix double list add in btrfs_load_block_group_zone_info
    ece924917ba5d btrfs: fix dangling nodes in tree-mod-log after error in btrfs_tree_mod_log_insert_root()
    3a9f228389344 btrfs: fix off by one super block end offset calculation when writing super blocks
    4bd53a335becc btrfs: refactor read_key_bytes() to remove the dest_folio parameter
    6e87dd702e9a4 btrfs: convert read_key_bytes() to take a folio
    be741943856d4 block: honor IOCB_NOWAIT in the block device buffered read path
    6d6239c59c38a block: use iomap_dirty_folio for block devices
    0bbf2ded5d31e ACPI: PCI: pci_link: clear driver_data before free
    09fa98b24d2c1 drm/panfrost: Explicitly enable MMU interrupts at device init
    351cfefe875b7 dm-snapshot: make the chunk list sorted by the chunk number
    a5375b68d0058 bpftool: Fix out-of-bounds read in kprobe_multi link info dump
    5b50136c93a4a RDMA/mlx5: Cancel software CQ notifications before teardown
    64187559cef23 RDMA/mlx5: Support driver APIs pre_destroy_cq and post_destroy_cq
    a4a0df67a9363 RDMA/mlx5: Cancel deferred page-fault EQ work before teardown
    99bdcc49501ab mailbox: qcom-ipcc: remove stray disable_irq_wake() call
    8232b65510e67 mailbox: arm_mhuv2: time out if the receiver never comes up
    12be344f3b8d1 mailbox: ti-msgmgr: Read exact number of trailing message bytes
    15e85e98f4e8e mailbox: pcc: Free the channel before unmapping the shared memory
    f5bb1677f78ce xhci: dbc: lock the minor IDR on registration failure
    b360f859a805a kbuild: Mark the initcall ordering recipe as recursive
    55d117bd418a6 bpf: test_run: Fix false -EBADMSG after skb leaves CHECKSUM_COMPLETE
    0cd19668a0e2a ALSA: hda: Add NULL check for the driver pointer at unsol event work
    f20c2be564ac3 clang-tools: Import os for broken pipe handling
    381e1666b6678 PCI/P2PDMA: Gate the host bridge whitelist warning on verbose
    578dbf5e06459 PCI/P2PDMA: Safely terminate ACS redirect lists
    3451fc8daee11 rtc: abx80x: properly handle shared IRQs
    9742791975387 rtc: abx80x: add mutex protection for register writes
    933bbedb58799 rtc: abx80x: fix error check after i2c_smbus_read in read_alarm()
    03601a06c46b6 nvmem: layouts: onie-tlv: fix device_node reference leak in error path
    10a382ff5b93e nvmem: layouts: sl28vpd: fix device_node reference leak in error path
    812f57843c113 wifi: mac80211: use link address as TA for non-MLO 4-addr station on MLD AP
    49504114816f4 wifi: cfg80211: reg: protect regdb pointer with RCU
    89efb34358a82 net: rtnl: introduce rcu_replace_pointer_rtnl
    2c459f8b6974d wifi: cfg80211: fix header kernel-doc typos
    7e3eb73868d80 wifi: mac80211: fix mbssid/rnr allocation in beacon data
    898669b9c4252 wifi: mac80211: remove redundant null check in ieee80211_assign_beacon()
    3549ab93f995d wifi: mac80211: init radiotap iter after length checks
    1b6a45aa4eb9c wifi: mac80211: kill wake_txqs_tasklet on unregistration
    e088596b0c07c wifi: mac80211: mesh: use hlist_add_head_rcu()
    573977da0b251 wifi: mac80211: clear fragment cache entry 'is_protected'
    1eea26e1d4217 wifi: ath6kl: don't take RTNL in del_virtual_intf
    663a79c4c9f72 ALSA: hda: intel: Cancel delayed work at shutdown, too
    2656b43dd1528 ALSA: line6: Fix potential OOB write in line6_capture_copy()
    579252a6f5448 ALSA: line6: Reject too small max packet sizes
    939dee7c52c9d ALSA: caiaq: Fix races at MIDI URB and trigger accesses
    833302bc33bc1 x86/PVH: don't truncate initrd address/size
    0a7b8adbf0bea xen/blkback: Prevent missed completion when draining I/O
    d6addefa6e59b xen/pcifront: Fix PCI device reference leak in AER handling
    8eb47a24ce29d cpufreq: qcom-cpufreq-hw: fix device node refcount leak in phandle parsing
    e6ace32104268 nilfs2: reject non-regular inodes in dsync recovery
    91f2e36c5f709 crypto: talitos - init tasklets before requesting IRQs
    e6708d882f0d2 crypto: talitos - Use platform_get_irq() to retrieve interrupt
    f84966f2fa1d4 crypto: talitos - use devm_platform_ioremap_resource()
    3efc85c1b2fe5 crypto: talitos - allocate channels with main struct
    1b7d8ca6e1427 ALSA: hda: Avoid non-operational GPU warning at regular device removal
    4b55678885165 ALSA: info: Fix memory leak at card removal
    2d9b9ade7c7c7 ALSA: info: Use guard() for locking
    13beed3b6e981 ALSA: seq: Fix missing direction and ump_group handling in 32bit compat ioctl
    55daa7bdc9155 ALSA: seq: core: Use automatic cleanup of kfree()
    cc27f8fcf2189 ALSA: core: Add missing barriers for power_ref vs card->shutdown
    b2d9462581e15 ALSA: core: Remove superfluous CONFIG_PM
    3718aab22b770 ALSA: usb-audio: Fix invalid UAC2/3 mixer unit matrix evaluation
    e757886ec720b ALSA: usb-audio: Check mixer matrix size for UAC2/3 at parsing
    1ccbd9f6eda18 ALSA: hda: Fix potential UAF for gating jack
    2a0e59401533c PCI/sysfs: Handle a malformed _DSM result in acpi_attr_is_visible()
    9038eff5178ef PCI/sysfs: Stop reporting _DSM failures as -EPERM
    37d66ac5e219d ASoC: mediatek: mt8188: Handle constraint return value in FE startup
    eb05b1c7566cb ASoC: mediatek: common: Handle constraint return value in FE startup
    2de3f2090d5cf drm/amd/display: use right type for amdgpu_dc_performance event entries
    7eaca59272a2d drm/amd/display: fix vready offset assignment in dcn_optc_lock_unlock_state
    0a92c8b218778 drm/amd/display: remove duplicated prev_p_state_change_support assignment
    c714e3a1b81c9 drm/amd/display: assign missing trace entry in amdgpu_dm_dc_clocks_state
    a685a08aa47fc checkkconfigsymbols.py: Parse Git status output line by line
    d8e94e401f508 kobject: Fix the kobj_set_name reference in kset_register() kernel-doc
    510356a4fd9e9 ASoC: rockchip: rockchip_i2s: Handle runtime PM resume failures in set_fmt
    59ae7ce4e3ada wifi: mt76: mt7996: fix PLE free page and AC queue register offsets
    e6948eced891d wifi: mt76: feed the station RSSI average from the chain signals
    99da6147dcb3d wifi: mt76: mt7615: validate MCU response lengths
    68345277578b6 wifi: mt76: mt7615: read MT7663 temperature from the correct offset
    881063c29779c wifi: mt76: fix wcid->pktid corruption in mt76_wcid_cleanup()
    bd48f04389653 wifi: mt76: mt7603: don't drop short frames looped back on PS entry
    52250a6c65544 wifi: mt76: mt7615: usb: fix source overread in mt7663u_copy
    f9fe8710c2d1f wifi: mt76: usb: fix source overread in mt76u_copy
    0690351e2cd3a wifi: mt76: mt76x02: validate RX padding before use
    caa6cabdc6058 wifi: mt76: fix wcid teardown ordering in mt76_reset_device()
    75319c45a6969 wifi: mt76: fix unlocked wcid check in mt76_tx_status_skb_add()
    bb2784805f89e wifi: mt76: mt7921: fix the lock inversion in suspend and resume
    ebb54789b5b31 wifi: mt76: mt7921: check drv_pmctrl return in the PCIe reset path
    5c11bf6707964 wifi: mt76: mt7921: fix lock inversion between dev->mutex and iflist_mtx
    f8ab8c0643bde wifi: mt76: mt7915: guard firmware memory dump write on disabled memdump
    d90e83f92cf1c wifi: mt76: mt7915: unregister thermal cooling device on hwmon failure
    6f46b94ea1d08 wifi: mt76: Use PTR_ERR_OR_ZERO() to simplify code
    e94ef03f2adfe wifi: mt76: mt7996: validate firmware event lengths before parsing
    453456ca8126d wifi: mt76: mt7996: switch to mcu command for TX GI report
    bccfba643872b wifi: mt76: mt7996: Add mcu commands for getting sta tx statistic
    2533a5a8fdbf5 wifi: mt76: connac: add more unified event IDs
    d0a65c54d4f42 wifi: mt76: mt7915: check default EEPROM firmware size before copying
    ed843d61387ef pinctrl: sprd: free maps on DT map failure
    3162ef5394307 gen_init_cpio: stop parsing on lines with a missing argument list
    60eb727355fc9 ALSA: caiaq: Allow zero-length packet handling for EP1
    98e8a9f2963cf PCI/AER: Fix struct pci_dev reference leak in aer_process_err_devices()
    ffbb6ccbbf8aa PCI/AER: Forward RCH downstream port-detected errors to the CXL.mem dev handler
    abb6d65435990 ocfs2: reject inconsistent xattr bucket during defrag
    13745a6cc1f82 ocfs2: allow xattr bucket entries to span multiple blocks
    e9d5879484c34 init/main: fix false-positive kernel panic on environment variable overwrite
    8847ccd38b699 init/main: fix off-by-one in argv_init cleanup
    4b8bb35011bf4 selftests/epoll: fix race condition in multi-waiter wakeup tests
    1ad15ef839a9a ocfs2: fix deadlock in inline-data truncate transactions
    b61715a9b231e checkpatch: skip CamelCase cache for --no-tree without root
    5f391ea18c845 nilfs2: fix link count underflow when removing corrupted directory
    a023bbcaf07db spi: spi-sun4i: sun4i_spi_handler(): fix race condition between transfer completion and RX FIFO interrupt
    28827eafd539c spi: spi-sun4i: sun4i_spi_transfer_one(): fix setting of clock rate
    22eb1a66bf986 spi: sun4i: use 'time_left' variable with wait_for_completion_timeout()
    cd941b77affbf spi: spi-sun4i: sun4i_spi_fill_fifo(): always apply A10 FIFO fill level workaround
    58f9c58514e09 spi: spi-sun4i: sun4i_spi_transfer_one(): fix transfers for SUN4I_FIFO_DEPTH
    9df71f8e5b74a dt-bindings: dma: dma40: Restore disabled-channels
    9ede7cd36327f efi/riscv: libstub: Don't set image_size in handle_kernel_image()
    0bb9a789c1736 efi/libstub: Fix error unwind freeing fdt in allocate_new_fdt_and_exit_boot()
    83e174036e04c sh: defconfig: Enable the current M66592 UDC symbol
    865bbf95ced67 sh: uaccess: Require offsettable operands for 64-bit user access
    e3a7b1229b368 riscv: fix RVG_SYSTEM_CSR_MASK width mask
    ead315a34b00c ipv4: reserve one IP ID per segment for UDP GSO packets
    55e3310f81a16 inet: implement lockless IP_MTU_DISCOVER
    42f9edd977679 inet: implement lockless IP_MULTICAST_TTL
    7a83d3fa83d8c ipv4: fix IP ID reuse in ip_select_ident_segs()
    fa2b1de8e9122 arm64: dts: allwinner: sun50i-h6: Add missing IOMMU for video engine
    09934dca72309 arm64: dts: allwinner: sun50i-h6: Add missing SRAM region for video engine
    1896f9ee17ca1 pNFS/flexfiles: don't reset to MDS for v4 error when previous layout forbid it
    e796fb9dd509c pNFS/flexfiles: don't read through MDS when previous layout forbid it
    4c2371a8d5a8d pNFS/flexfiles: honor FF_FLAGS_NO_IO_THRU_MDS over the mdsthreshold hint
    32b818e6dec58 dmaengine: ste_dma40: Validate memcpy configuration
    1fe11c2f399e3 dmaengine: ste_dma40: Validate fixed physical channel indexes
    3d118d33c99dc dmaengine: ste_dma40: Fix V4B event group mapping
    fbd2eef9cb662 dmaengine: ste_dma40: Fix event group bounds
    7db984d67028b dmaengine: ste_dma40: Fix logical channel bounds check
    92cf4c5934d1e dmaengine: ste_dma40: Reject direction changes after allocation
    ace79e5c4e3c6 dmaengine: ste_dma40: Validate DMA specifier length
    a19402f134c38 dmaengine: ste_dma40: Validate disabled channel indexes
    d23c160c9d42e dmaengine: ste_dma40: Fix memcpy channel parsing
    05a0623a6e0d5 dmaengine: ste_dma40: turn d40_base phy_chans into a flexible array
    556222211958e dmaengine: ste_dma40: Put the LCPA SRAM node
    0ea9545499e30 dmaengine: ste_dma40: Fix probe LCLA free
    ba5a1b83e2bba dmaengine: ste_dma40: Fix LCLA allocation order
    cde17b5b6259a dmaengine: ste_dma40: Fix probe IRQ leak
    bbb06d1c01c0a dmaengine: ste_dma40: Return IRQ_NONE when no interrupt is pending
    57541b12a83c1 dmaengine: ste_dma40: Handle runtime PM resume errors
    369bef80458a5 dmaengine: ste_dma40: Remove redundant pm_runtime_mark_last_busy() calls
    4239ce1441b35 dmaengine: ste_dma40: Check runtime PM in IRQ
    bce4ca8d800cd dmaengine: ste_dma40: Fix probe runtime PM disable
    1a3f9638dc6b7 dmaengine: ste_dma40: Fix failed start cleanup
    0ad129da0fdec dmaengine: ste_dma40: Fix physical cyclic capability
    1f0aa8ec63d2a drm/msm/a6xx: fix use-after-free of OPP in a6xx_pm_resume
    79b4b5b71dc69 floppy: unregister platform device on add_disk failure
    bb991f72fe83c floppy: avoid NULL deref in reset_interrupt when cont is cleared
    dd46bca4fc685 floppy: flush pending work before releasing resources on init failure
    f73e551d4023f NFS: filelayout: calculate dense stripe width in 64 bits
    b87f614077163 SUNRPC: treat every client-side TLS error alert as fatal
    7443282c69c79 SUNRPC: reject a client-side TLS alert record that is not two octets
    5ce0e7125e909 dmaengine: plx_dma: fix NULL pointer deref in plx_dma_isr()
    60c88a0a5b1be dmaengine: ioat: disable relaxed ordering before registering the device
    238f6e457c929 Revert "wifi: mac80211: do not use old MBSSID elements"
    289894a1eb2ee wifi: carl9170: NUL terminate string in debugfs
    23ab124f0b643 wifi: b43legacy: debugfs: NUL terminate string in debugfs
    494ac73985380 wifi: b43: don't pass unterminated string to sscanf()
    e4a36a15eba5f wifi: cfg80211: allow zero HE OBSS PD offsets
    f97275160f955 cpufreq: sti: avoid NULL dereference in dev_err()
    6b178156c2cdf cpufreq: tegra194: fix double-pointer error in get_cpu_ndiv
    9027908d1e962 cpufreq: sparc-us2e: fix frequency table index copy-paste error
    4a9516a9e42aa perf/marvell: cn10k_tad: Publish the OF module alias
    380ffcd74d1ca ASoC: mt6359-accdet: manage private workqueues with devres
    727814e456011 arm64: dts: rockchip: disable unused i2s0 on rk3399-firefly
    b4ec632f852fa arm64: dts: rockchip: fix analog headphone output on rk3399-firefly
    83623ded145f1 arm64: dts: rockchip: Rename rk3566 and rk3568 HDMI audio cards
    c085c6e57f94b arm64: dts: rockchip: Prepare RK356x SoC dtsi files for per-variant OPPs
    8d735dcee205c arm64: dts: rockchip: Update CPU OPP voltages in RK356x SoC dtsi
    788447a6d3867 arm64: dts: rockchip: Update GPU OPP voltages in RK356x SoC dtsi
    1900538e3174b arm64: dts: rockchip: Add GPU OPP voltage ranges to RK356x SoC dtsi
    d7def4f72b026 arm64: dts: rockchip: Add cache information to the SoC dtsi for RK356x
    aaf4f53fe024a ARM: dts: ux500: Use AB8505 charger compatible
    52866d016ae42 arm64: dts: rockchip: Rename rk3328 HDMI audio card
    c9159ba36c2bf ASoC: rt722-sdca: always cancel jack work on remove
    2938c1946dbae ASoC: rt712-sdca: always cancel jack work on remove
    7fe543ff31296 ASoC: rt711-sdca: always cancel jack work on remove
    fa28e29f2f287 ASoC: rt711-sdw: always cancel jack work on remove
    c075668d8b8ff ASoC: rt5682-sdw: always cancel jack work on remove
    ebf78c8d31090 power: supply: ab8500_fg: Avoid reserved AB8505 CCConf bit
    ec134549d4bd5 power: supply: ab8500_fg: Finalize current measurements
    0b9e8631d683b power: supply: ab8500_charger: Recover inactive AB8505 charger
    5e77f0d80a35a power: supply: ab8500_charger: Retry AB8505 USB detection
    f87ca36274045 power: supply: ab8500_charger: Skip absent AB8505 main charger
    65b9be2bcef4a power: supply: ab8500_charger: Handle detection errors
    3d296d156cac0 power: supply: ab8500_charger: Respect AB8505 register layout
    8c0a64346a240 power: supply: ab8500_charger: Decode AB8505 USB status
    d346da08f0895 power: supply: ab8500_charger: Fix AC charger re-enable
    a0e10513e0010 power: supply: ab8500: Preserve battery termination current
    2934c093aa299 power: supply: ab8500_btemp: Fix event temperature reporting
    d7a5dff9676b9 selftests/alsa: Do not take another control's event as our own
    f7747bc605217 spi: bcm63xx-hsspi: Disable runtime PM on remove
    80e2d515fae9d spi: fsl: unmap immr_spi_cs on remove
    a6981f858df1a spi: fsl: switch to managed controller allocation
    3cf7467060a5b perf/cxl: Clear stale overflow status before using a counter
    22a39d9933d14 perf/cxl: Don't log through pmu.dev in the overflow interrupt handler
    ec429da2bdbd2 perf/cxl: Validate the hardware-reported counter width
    9125fc73f3620 perf/cxl: Unfreeze counters after handling an overflow interrupt
    a7b90cc9f98ae perf/cxl: Don't share the overflow interrupt, and keep it pinned
    7a46d07fb2d64 cxl/pci: Add the PMUs after configuring events
    a1c02fb62774c perf/cxl: Accept an overflow interrupt on MSI message number 0
    a10ce4dedf369 perf/cxl: Fix the counter overflow delta fixup
    c5acd7fb28369 perf/cxl: Clear stale event fields before reprogramming a counter
    075d151d5987b bitfield: Add FIELD_MODIFY() helper
    431e925deaa66 perf/cxl: Program the requested event group on configurable counters
    51e6d3d6bd16e .gitignore: drop Module.markers
    bfe2dbf01ee27 dt-bindings: power: supply: ab8500: Add AB8505 charger
    dac011ce415de dt-bindings: media: sun4i-a10-video-engine: Fix IOMMU count for H6
    69350aa392fb9 clk: imx: composite-93: return timeout from gate enable
    557a619e9f9e4 md/raid5: drain released_stripes before destroying the cache
    3b3b14a11548b md: take reconfig_mutex when enabling PPL on an inactive array
    a290b85e2b8ee scsi: st: Record the tape position after a successful MTLOAD
    9faac42b61201 scsi: st: Restore changed drive settings after reset also for MTLOAD and MTRETEN
    a4253844efbca scsi: scsi_debug: Refuse a negative physblk_exp
    305da62cfefd0 phy: HiSilicon: Fix error handling in hi3670_pcie_allclk_ctrl()
    3409b5da65dd3 drm/msm/dpu: compute the CRTC bandwidth from the state being checked
    62db3f17eb9fb drm/msm/dpu: handle perf mode in _dpu_core_perf_crtc_update_bus()
    c6bad8ebe87c9 drm/msm/dpu: drop core_clk_rate overrides from _dpu_core_perf_calc_crtc
    d2420fbca15b3 drm/msm/dpu: make fix_core_ab_vote consistent with fix_core_ib_vote
    00e52514838e3 drm/msm/dpu: change ib values to u32
    08b66f7888569 drm/msm/dpu: extract bandwidth aggregation function
    2fc5c45527aae drm/msm/dpu: disable the slave encoder before the master
    e5374390d0435 drm/msm/dp: don't report link training success after a reinit
    21d1bdb784ef1 soc/tegra: flowctrl: Release OF node reference on error
    21f91d2eb90da arm64: dts: amlogic: meson-sm1-odroid-hc4: run the SPI NOR at 40 MHz
    2151cbd1bf14c arm64: dts: amlogic: meson-sm1-odroid-hc4: mux the SPI NOR HOLD# and WP# pins
    6667519459421 ASoC: dwc: Use OF match data again for StarFive JH7110
    c860a8f9bec1a isofs: return long Joliet names whole
    31b01179e463e clocksource/drivers/dbx500-prcmu: Check timer register mapping
    6642f05c37c2e hwrng: intel - return -ENOMEM when ioremap() fails
    4eed8709eceea ALSA: ump: Avoid dereference with max_src_size=0
    3ad6d0290e418 rtc: ftrtc010: fix integer overflow in time calculation
    2d89199301ae9 hwrng: intel - return -ENOMEM when kmalloc_obj() fails
    9dbf9076f4f3a crypto: tcrypt - Avoid reading req->base after submission
    b336949680ece crypto: atmel - handle authenc requests without plaintext
    22050deecab9a platform/chrome: cros_ec_typec: Validate SVID and mode counts in discovery data
    02f73f2baa237 nvdimm/pmem: Release gendisk on probe failure
    9484194532a97 drm/tegra: Drop reference on postfence
    9ae83f464666d drm/tegra: Don't pass an ERR_PTR to drm_syncobj_replace_fence()
    589e6e93d878a drm/tegra: Fix syncobj_in wait return value check
    fa33ef066cc26 pinctrl: mediatek: mt7629: fix the 2.4 GHz Wi-Fi pin mode array
    09f55df01d1d4 cpufreq: amd-pstate: Propagate cppc_set_auto_sel() errors on mode change
    76c34d07f515f cpufreq: amd-pstate: Restore previous mode when changing driver mode fails
    76af254474c9b cpufreq/amd-pstate: Export symbols for changing modes
    d326f26d82682 cpufreq: amd-pstate: remove global header file
    603ec4989118f cpufreq: amd-pstate: Add quirk for the pstate CPPC capabilities missing
    6212f2ee18061 cpufreq: amd-pstate: Unify computation of {max,min,nominal,lowest_nonlinear}_freq
    880221822c11c cpufreq: amd-pstate: Update amd-pstate preferred core ranking dynamically
    5c4a219db5fa1 debugfs: make debugfs_create_str() read-only
    f32bcc15dd0dd misc: enclosure: fix UAF on device_register() failure
    c38c88038c139 amt: pull the AMT header behind the transport header in amt_parse_type()
    bbc1987204ea8 seg6: fix HMAC validation when an extension header precedes the SRH
    c2eb9c6fde15f ipv6: sr: restruct ifdefines
    b5934aea7cf60 ARM: vexpress: fix device_node refcount leak in vexpress_smp_dt_prepare_cpus()
    97fd04ded688c ARM: vexpress: fix device_node refcount leak in vexpress_flags_set()
    3880bd1c4618e rtc: ftrtc010: fix clock resource leak on probe failure
    73988db22d1df rtc: ftrtc010: drop needless struct ftrtc010_rtc::rtc_dev member
    319fcfdf00572 drm/imx/lcdc: avoid duplicate clk_per enable
    4887d98622f14 OPP: Fix the return value in dev_pm_opp_get_of_node() kernel-doc
    58549a03c72ac staging: sm750fb: free cmap on framebuffer release
    e6576aa8f34d7 drm/msm/mdp5: drop cursor pipe for msm8x76
    6c879200a4872 dt-bindings: display/msm: hdmi: Correct name of disallowed supplies
    3b0bacd1c0355 drm/msm: Properly handle msm_ioremap() without name
    74d28237a78e0 ice: skip stats handling for channel VSIs on rebuild
    d1314a548b90b ARM: mvebu: fix Cortex-A9 errata selection for Armada 38x
    5cb52ab7dc942 x86/hibernate: Ignore page-zero RAM in E820 checksum
    3f955618f80f0 dt-bindings: vendor-prefixes: Add Sophos
    cb2ade6d785cf dt-bindings: vendor-prefixes: add milkv/sophgo
    a6f9fbbdcfea1 tools/nolibc: check for overflow in malloc()
    bd8086059b24f tools/nolibc: stop rounding malloc() sizes up to 4096 bytes
    5d6493c342f74 rtc: bd70528: properly enable wakeup
    af1e362c1643e RDMA/irdma: Do not move a fresh RoCE QP to ERROR on RESET
    5b07c97a24997 kconfig: tests: Provide defconfig outfile for savedefconfig
    676e7ae9600d1 pinctrl: stm32: Fix clock reference leak in stm32_pctl_probe()
    2d00d87638a2e RDMA/hfi1: quiesce SDMA asynchronous cleanup on exit
    2d02d52df90b2 RDMA/hfi1: shut down the trap timer before unregistering
    e6bd039515dbf RDMA/siw: Fix length of first chunk in siw_try_1seg()
    71e667a909f19 RDMA/rtrs-clt: Validate peer-supplied IO completion msg_id
    b9e5ee94ed2e0 selftests/timers: clocksource-switch: Fix unchecked open()/read()
    9628e3fbe9680 vfio/cdx: prevent read-only region mappings from becoming writable
    7aaac9b7fb576 vfio/fsl-mc: prevent read-only region mappings from becoming writable
    0cd753aefee70 vfio/platform: prevent read-only region mappings from becoming writable
    52f8a6c787c64 RDMA/rtrs-clt: Don't WARN on unexpected info-response opcode
    ab073021ce1ec time: Prevent time64_to_tm() day truncation on 32-bit
    806eb9ea6cd6f RDMA/cxgb4: Do not allow userspace to write the status page
    79f2620e5c1af RDMA/cxgb4: use dma_mmap_coherent() for mapping non-contiguous memory
    b5427ca525b85 RDMA/mlx4: Do not allow the user to write to the clock page
    c52cd5d1d64f6 RDMA/mad: Reject receive completions shorter than GRH
    d6a09d4aa3a01 RDMA/rtrs-clt: Reject invalid queue_depth from the peer
    abfde1965a611 RDMA/nldev: Fix NULL deref in dumps of objects abandoned by DRIVER_FAILURE
    8ee03afe72314 clk: si5351: fail prepare when PLL reset times out
    2cbce67e1ce97 clk: ti: adpll: unregister OF clock provider on remove
    ae817ef1690ca IB/mad: fix UAF and double-free in RMPP receive reassembly
    be62be7a40e64 media: venus: Drop session events without an instance
    d93cb72b3cb39 RDMA/bnxt_re: Fix the PD and DPI table size
    e30b2f07581ea RDMA/bnxt_re: Initialize wqe.flags in bnxt_re_post_srq_recv()
    a82077712572a RDMA/bnxt_re: Validate SRQ max_sge at create time
    9c2efa35e1411 RDMA/bnxt_re: Detect wrong sge_len passed for inline
    290b12771eebf RDMA/bnxt_re: Fix integer overflow in send payload size computation
    a7e415922c463 swim3: Fix FDEJECT ioctl for exclusive open
    0d170f3c7b43c swim: Fix FDEJECT ioctl for exclusive open
    f1f6873adb8db swim: Return -EROFS when opened with BLK_OPEN_WRITE flag
    f8952772d4121 PCI/IOV: Read VF config values that need not match PF
    b7967438ea67f arm64: dts: imx8ulp-evk: fix reserved memory node names for remoteproc
    5a5a9c05d72e7 IB/isert: Don't share drop_cmd_list across concurrent connection teardowns
    5130c610180ad RDMA/mlx5: Restore mr->pi_mr after temporary stack-local assignment
    e784ee49dffa8 fs/ntfs3: fix slab-out-of-bounds write in attr_insert_range()
    e8f19aced62ce soc: ti: k3-ringacc: Fix DMA ring initialization kernel-doc
    32b947dbf1667 soc: ti: k3-ringacc: Correct ring API kernel-doc
    e8674c2930e26 perf vendor events intel: Fix snowridgex umask encoding.
    4b6b4f153dbb9 perf vendor events intel: Fix skylakex umask encoding.
    ab7a212d9be90 ASoC: mediatek: mt8192-mt6359: Fix error handling in MTKAIF calibration
    2bf2a0e93c51c ASoC: mediatek: mt8192: Propagate errors in I2S DAI DAPM event handlers
    907ca00ea6bf3 ASoC: mediatek: mt8192: Handle component name prefix
    b88a0a9580f8a ASoC: mediatek: mt8192: Propagate errors in TDM DAI DAPM event handlers
    598f240f35cc7 ASoC: mediatek: mt8192: Propagate mt8192_afe_gpio_request() errors in ADDA DAI
    953b20aaa3584 ASoC: mediatek: mt8192: Handle regcache_sync() failure in runtime resume
    1e76273943398 ASoC: mediatek: mt8192: check return values in mt8192_afe_gpio_init()
    840f8e839951d ASoC: mediatek: mt8192: Propagate errors in mt8192_afe_gpio_request()
    61ccb528f80b0 ASoC: mediatek: mt8192: mt8192-afe-gpio: Use guard() for mutex locks
    47151e0563411 ASoC: mediatek: mt8192: switch to devm_clk_get_optional()
    0b459ae266ccd ASoC: mediatek: mt8192: fix MCK clock error handling
    1298c13a7435b ASoC: mediatek: mt8192: fix error handling in APLL enable functions
    d947f8240de0c ASoC: mediatek: mt8192: fix AFE clock error handling
    6c3bf19a5f25b ASoC: mediatek: mt8192: fix APLL mux error handling
    ffcd949085383 spi: rspi: Fix DMA mode when the DMA controller is built as a module
    d40efd160440e spi: rspi: Get rid of unused struct rspi_plat_data
    31688ec073bc7 ALSA: caiaq: Fix the Kore controller key map
    b4b80e68b6840 ALSA: caiaq: Serialize access to the EP1 command buffer
    126b44d317e4a iio: dac: ad5758: Fix the offset calculation
    99986a0c62982 iio: dac: ad5758: Reject out-of-range raw values
    7f9717aa84479 iio: dac: ad5758: Fix alignment for DMA safety
    dbb397ec3a882 staging: iio: adc: ad7816: Protect sysfs attributes with mutex
    14c36f8df87a2 staging: iio: adc: ad7816: Serialize SPI operations
    467d1a7d61f7e staging: iio: adc: ad7816: Sort headers alphabetically
    9b86162ae18d5 drm/exynos/fimd: fix register offset type in fimd_trigger()
    0100e4e0498cb ALSA: via82xx: use helper to activate DXS controls
    68ffcedb44dcf ALSA: oxygen: use helper to activate the SPDIF PCM control
    6e137d3629a44 ALSA: oxygen: Use guard() for mutex locks
    40600faa6707c ASoC: amd: acp-es8336: Use an owned codec device reference
    e147bdda7834e RDMA/mlx5: Initialize QP/RQ/SQ resource refcount before publishing it
    8ab9d62245133 RDMA/mlx5: Set RQ event handler for raw-packet QP
    b8a8d8877181c RDMA/mlx5: Set SRQ event handler before xarray insertion
    9d4cbcabe94b3 RDMA/mlx5: Set WQ event handler before firmware RQ insertion
    15b14c77c1cd7 RDMA/hns: Pin CQ buffer writable to match device DMA write access
    1a0d8644ce2d6 wifi: mac80211: Fix a race when expiring a mesh path
    39b38064cfaeb iommu/vt-d: Fix IQE handling to cover all descriptors in submission range
    dc768a3a0befa arm64: dts: qcom: sm8150: Use SM8150_CX for the SDHC power domain
    07ae5838b2d5f PCI: aardvark: Disable PHY on probe failures
    e1c65c83be4db ARM: dts: gemini: Use a level-high interrupt for TVE200
    c1df97d3b4c3c netfilter: synproxy: fix reset of ct seqadj when reopening a connection
    099382cbeecf2 drm/msm/a6xx: Fix secondary rail vote in ARC votes
    3cec62d1cfc41 m68k: apollo: Fix interrupt setup
    8d82b1251c5f7 bitmap: bitmap_parselist(): don't wrap around on a huge group size
    f963853c59ccf bitmap: bitmap_parselist(): reject trailing characters after group size
    9098ed6d2e173 bitmap: bitmap_parse(): reject non-hex character before 8 digits
    d4a6200fac068 lib/bitmap: split-out string-related operations to a separate files
    205e5450348aa bitmap: Remove dead code, i.e. bitmap_copy_le()
    e04fa7f9daedc MIPS: Only check -msym32 when need-compiler
    d456f4b0af9fc MIPS: Octeon: size the swiotlb for a modular OHCI platform driver
    82198e81e10df dt-bindings: vendor-prefixes: Add Retroid Pocket
    1e457e9057d73 dt-bindings: vendor-prefixes: Add Retronix Technology Inc.
    d23c1d0f7fe65 dt-bindings: vendor-prefixes: Add LeEco
    3a1cbb9eb08f7 ARM: dts: qcom: msm8974: add MDSS reset
    ffd15d9adb923 ARM: dts: qcom: msm8974: Sort header includes alphabetically
    e97997fecf630 ARM: dts: qcom: msm8974: Use the header with DSI phy clock IDs
    2839480f302e7 dt-bindings: display/msm/dsi-phy: Add header with exposed clock IDs
    360d026819920 arm64: dts: qcom: lemans-ride-common: fix SerDes PHY regulator supplies
    25cc86f0dfaf7 hfs/hfsplus: serialize B-tree close against folio release
    84e5face4c8f8 arm64: dts: qcom: sdm845-lg: fix sdcard pinctrl nodes
    117554606dfad dt-bindings: vendor-prefixes: Add Chip Wealth Technology
    bfdcae6f6ef71 ASoC: mediatek: mt8183: Fix APLL enable error handling
    15dafba0a6dac ASoC: mediatek: mt8183: Fix clock handling in mux disable path
    cc9b86a93f5d1 ASoC: mediatek: mt8183: Fix wrong clock cleanup on clk_set_parent() failure
    8220e49daff39 ACPI: PCC: Preserve shared memory signature in OpRegion handler
    89413c0c97f87 ACPI: PCC: Simplify PCC shared memory region handling
    20522d5197733 ACPICA: Fix PCC OperationRegion command offsets
    87e2ba8317c0c ACPICA: Fix memory leak in acpi_ds_create_field()
    05a7ba9f6668b writeback: size foreign flushes by target wb dirty pages
    f791e81b0811c mtd: block: prevent reclaim I/O during request processing
    c9ee359cb1ef1 perf c2c: Fix documented default coalesce fields
    73556f10e366b dt-bindings: vendor-prefixes: Add General Mobile
    366922b28c204 powerpc/ftrace: Don't restore r13 during ftrace_regs_caller
    1b44c34755e46 iio: accel: bma220: publish the SPI driver ACPI alias
    b167b5060e3df ASoC: mediatek: mt8188: mt8188-afe-pcm: Handle runtime resume errors
    c4fbf363ea0d2 ASoC: mediatek: mt8188: mt8188-afe-clk: Handle clock enable errors
    3944e16b54d09 ASoC: mediatek: mt8188: mt8188-afe-clk: Propagate regmap update errors
    d6f07fbe9382b ASoC: mediatek: mt8188: mt8188-afe-clk: Handle tuner clock enable errors
    03636c07046ac ASoC: rt5665: return cache sync errors from resume
    c9ebc99f5ebe6 ASoC: rt5660: return cache sync errors from resume
    27e7870d66a03 ASoC: rt5659: return cache sync errors from resume
    ead7d55028d6f ASoC: rt5616: return cache sync errors from resume
    6d4aebf61dc08 ASoC: rt1308: return cache sync errors from resume
    1fdce40065bca ASoC: rt1305: return cache sync errors from resume
    4502c39314ef5 ASoC: rt1016: return cache sync errors from resume
    14aae200f8028 ASoC: rt1011: return cache sync errors from resume
    4293eee27d951 ASoC: nau8540: return cache sync errors from resume
    331dd0872a3bb ASoC: es8316: return cache sync errors from resume
    344d9391ce540 ASoC: ak4642: return cache sync errors from resume
    2e583849b55dd ASoC: adau17x1: return cache sync errors from resume
    badf11a87b4f9 ASoC: fsl_asrc: check the second front-end DMA channel
    6bfa7e3b2a0f5 NFS: use TCP for MOUNT when xprtsec= selects TLS
    4d99d10884ab2 perf mem: Fix size tracking for mem_lvl's in perf_script__meminfo_scnprintf()
    312aca9a8a214 ASoC: fsl_asrc: use regmap_write_bits to update clock source registers
    9c5aa1cf451c0 kconfig: warn about malformed KCONFIG_PROBABILITY values
    bc43754058272 mfd: da9150: Balance IRQ wake on teardown
    c6481666349b2 mfd: intel_quark_i2c_gpio: Manage the fixed-rate clock
    7f191134ba6fb mfd: rk8xx: Register poweroff handler in atomic phase
    5f804358ab882 ext2: drain in-flight DIO before buffered write fallback
    8253583857bbc bpftool: Fix CPU IDs in per-CPU map output
    858ebffc62187 bpftool: Using the right format specifiers
    20514c74932b7 bpftool: Generated shadow variables for struct_ops maps.
    3a0a17156ebbb bpftool: Add support to display uprobe_multi links
    a5fd2178511b6 tools/nolibc: fix WIFSIGNALED() for status 0
    1eb1d60085450 clk: qcom: dispcc-sm8450: Fix disp_cc_mdss_mdp_clk_src ops
    a954a3aafd449 dt-bindings: vendor-prefixes: add Free Mobile
    adf4b7d30a3d8 dt-bindings: Add vendor prefixes
    d3156724b2f2d serial: sifive: fix off-by-one in console port bounds check
    c630c2631d4c8 media: i2c: ov5648: Fix a data race on state->streaming
    3e763675271a1 swim: Don't search beyond the first data mark
    504285224519b swim: Fix buffer overflow
    aad10304fa9fe swim: Don't use the mark register to read data
    3c6c4afa12c3e swim: Check error register during sector read
    8b082a2741699 swim: Simplify return value initialization
    8b24d2068a04f swim: Check for CRC errors
    4f842d6f12e93 swim: Handle FIFO timeout error
    ff52c95bcb8f8 swim: Recalibrate when drive is probed
    2242036eec4c4 swim: Don't start motor until medium is present
    c6ad27f764d61 swim: Configure parameter memory
    97b3b44b6ca38 swim: Perform ISM/IWM mode switching according to specs
    3a5c5c7eab9d8 swim: Don't disable drive after every sector
    f8a6d5561942f swim: Enable the drive when probing
    59024058d1ef6 swim: Select appropriate drive once only
    f66b2cc108b98 swim: Assert strobe with stable outputs
    39d752171624b RDMA/mlx5: Guard steering anchor resource destruction on create error
    8b011913fe67c crypto: ccp - kill v5 IRQ tasklet during teardown
    f57da76e4548b crypto: ccp - kill v3 IRQ tasklet during teardown
    74db7cfb9cdcb crypto: hisilicon/hpre - remove dma_free_coherent on NULL req->dst in ECDH
    3617fb8271f1f hwrng: starfive - propagate clock and reset errors
    8c4d2eea412e3 RDMA/siw: Fix qp use-after-free in siw_get_base_qp()
    3fc8a963210fc RDMA/mlx5: Fix RQ resource reference leak in mlx5_ib_wq_event()
    864f0d260c186 RDMA/cxgb4: Fix skb reference leak in rx_pkt()
    1b62e77307b37 RDMA/cxgb4: Fix neigh reference leak in rx_pkt()
    a43bf4fac3bc2 wifi: rtl8xxxu: free RX skb when URB submission fails
    37ee806cbf33b ASoC: amd: acp-es8336: Switch to use acpi_bus_get_primary_device()
    c1f1221ed6ed1 ata: pata_parport: fix parport attach idr_alloc for
    73515120c00f9 RDMA/irdma: Use kvzalloc for lvl2 leafmem allocation
    1a88eb82d4eee arm64: dts: ti: k3-am62-verdin: fix main_gpio0/main_gpio1 line names size
    713a06dd3fed3 arm64: dts: ti: verdin-am62: add support for Verdin USB1 interface
    e1130701fc7f5 regulator: mp886x: fix pontential division by zero
    20ae53738225b regulator: mp886x: check get_voltage_sel() return value
    6c2a9bbe69b1a leds: flash: Prevent using uninitialized variable in flash_fault_show()
    457824f0a0ebf RDMA/irdma: Fix erroneous -ENOMEM for large MR registration
    f6c0f756e5417 RDMA/core: Fix partial copy of IPv6 flow_lbl in LAG hash skb
    f05bdf821a45d leds: lm3692x: Fix regulator/gpio leak and wrong enabled state on last write failure
    dbec907b4a13b perf build: Check the version of the compiler that is used
    75d2c161856cf leds: pca9532: Check i2c_smbus_read_byte_data() return value
    0df77d7735033 leds: lp8860: Fix device_node leak in lp8860_probe()
    952b578343f45 KMSAN: fix memset() when using fortify-source, again
    b1e677c18ba6c pstore: reject persistent RAM zones too small for the buffer header
    7148d58404ff9 pstore: don't leave an ERR_PTR in the ramoops zone pointer
    c8d9d1a769706 dt-bindings: vendor-prefixes: add vendor prefix for Nexperia B.V.
    028e4202663bb pmdomain: imx: Propagate SCU provider registration failures
    f737853873c85 fs/ntfs3: validate $SDH entry size in ntfs_insert_security
    bfb7f7493c172 fs/ntfs3: validate EA entry layout against ef->size in ntfs_read_ea
    c8dcde8dd4f93 fs/ntfs3: fix valid_size not being updated in attr_allocate_frame()
    aa9e9261daec2 fs/ntfs3: check INDEX_ROOT resident size before use in ntfs_read_mft()
    fb1d7de474f88 pinctrl: fix PINCTRL_SPPCTL=m
    ad74f678b76e9 bpf, lsm: Reject writes into the BPF LSM program context
    99a5ab4c722d6 clk: starfive: jh7110: reject oscillator lookup errors
    b3e1a7a33c0b5 clk: versatile: clk-icst: Fix node reference leak in of_syscon_icst_setup()
    7ef028bf8fb79 clk: raspberrypi: Handle cpufreq device registration failure
    ae711701d9aeb dt-bindings: vendor-prefixes: add ESS Technology
    6ad380d7d4142 ACPI: HMAT: preserve hmat_adist_nb notifier block
    170951a26445e spi: mxic: fix ps_clk leak in runtime resume
    d1ad6ce71c6d0 ACPI: CPPC: Validate the _CPC package header
    7b0cbff7c7e12 RDMA/uverbs: Drop restrack ref on ib_init_ucontext() failure in GET_CONTEXT
    96d3ffcad6095 RDMA/restrack: Don't set RESTRACK_DD mark after a failed xa_insert()
    c584028193121 interconnect: qcom: use 64-bit SMD RPM bus votes
    8531a3462c0f5 interconnect: qcom: icc-rpm: Handle icc_link_create() failures
    cdbdd1a56892a interconnect: exynos: Remove the PM QoS request on unbind
    a74e2ed6867c5 crypto: atmel-sha - reject initialization without a device
    76309cbe017eb crypto: qat - fix active_devs leak on crypto alg registration failure
    87973f62ea87f kconfig: fix extra output from savedefconfig on out-of-range defaults
    392181afa5af5 kconfig: default to zero if int/hex symbol lacks default property
    21b255b3326aa kconfig: remove unneeded symbol_empty variable
    62b95f9bb8038 PCI: dra7xx: Fix clock enable leak on probe failure
    19d117bbf7dce PCI: dra7xx: Remove device links to PHY
    54b23f108a503 rcu: fix shrink budget underflow in lazy_rcu_shrink_scan
    0bfe30f12f470 rcu/nocb: Remove unnecessary WakeOvfIsDeferred wake path
    9223f8e1a1c31 Revert "rcu/nocb: Fix rcuog wake-up from offline softirq"
    dc959016233cd rcu: Remove swake_up_one_online() bandaid
    a5b0de2da050f rcu/nocb: Check rdp_gp->nocb_timer in __call_rcu_nocb_wake()
    f8dab660a239e ata: sata_dwc_460ex: Don't enable interrupt if libATA core registration fails
    a73e358809d76 drm/amd/pm: bound SCLK FCW range entries to the table size
    0cfe495b5cf02 clk: milbeaut: Return divider update timeouts
    7f6d4bf912a69 clk: si521xx: correct the SI52147 OF output enable map
    a11f75a0b24b7 md/raid5: setup_conf: Fix null-ptr-def in error handling path
    50485f1be262c md/raid5: don't BUG() on an inconsistent reshape state from the superblock
    bd722d5849f7c md: reject v0.90 arrays with too many devices
    5c38283db7924 md/raid10: fix missing wakeup in wait_barrier_nolock
    0d7a0fed2e93e staging: iio: adc: ad7816: Fix DMA safety issues in SPI transfers
    c1cc0aaa7276a scsi: pm8001: Fix SATA FIS offset in struct hw_event_resp
    f44676799c8e2 pinctrl: stm32: Drop the nonexistent CONFIG_MACH_STM32MP25 from the STM32MP257 default
    cbb662798e821 pinctrl: stm32: Allow compile as module for stm32mp257
    9b2b5fb0c9497 pinctrl: stm32: Declare stm32_pmx_get_mode() as static
    b877b56f72350 cxl/hdm: Reject switch decoder interleave ways that overflow targets
    3bae7720150c9 ACPI: tables: handle failed initrd override mappings
    a731129e3ac22 arm64: dts: mediatek: mt8173: Fix MFG_ASYNC power domain clock
    bb336877e582e mm/gup_test: report actual pinned bytes
    ee7dc8b4d4f59 mm/gup_test: safely calculate GUP batch size
    5440610813b37 mm/gup_test: reject wrapped user ranges
    c0c73f63c47ee ntfs3: fix out-of-bounds read in ntfs_read_mft()
    8146f118b6d3f wifi: rtw88: sdio: zero the padding added to a TX transfer
    455aa6839f086 loadpin: Fix stale KEXEC_VERIFY_SIG reference in documentation
    444fae731e26d dmaengine: mv_xor: kill tasklet on channel add error path
    0834899b97879 remoteproc: core: Set trace buffer name for diagnostics
    5ae72049b58bd media: i2c: ar0521: remove duplicate media entity cleanup
    c7a4a6dd57094 RDMA/uverbs: Make CQ handle mandatory for WQ creation
    036a24afc6bd1 RDMA/rxe: Use validated num_sge in local buffer
    8b55fedf6da4c memory: emif: fix device_node reference leak on np_ddr
    a324b5a7f48dd memory: emif: Convert to platform remove callback returning void
    27486bef30559 phy: cadence: Sierra: Do not modify register when getting parent clock
    8becf1b605752 phy: hisilicon: hi3670: Fix OF node and device reference leaks
    638aa25952604 firmware: imx: dsp: fix mailbox channel leak on kasprintf failure
    d7b2899be9b8d wifi: wfx: fix use-after-free of the cooling work on device removal
    5ea85986d1cc6 wifi: mac80211: don't reset the TXQ scheduling round number
    f3b648981182c wifi: mac80211: Fix the return value in mesh_path_add() kernel-doc
    09b5d55f9f6f4 arm64: pi: Run the source checker on the libfdt objects under C=2
    d5c1b86f08e11 microblaze: Pass -m{big,little}-endian through KBUILD_CPPFLAGS
    cdb23ff6ad9b4 microblaze: uaccess: Zero out destination on failed get_user()
    7c090b6dc70d7 fs/ntfs3: zero frame pages on read error
    18a63addc0d22 ntfs: Do not kmap page cache pages for compression
    e1f0579544f91 ntfs3: Remove calls to set/clear the error flag
    09db51fb604da fs/ntfs3: update ctime only on successful setxattr
    7c9a86ea4ca7d fs/ntfs3: take run_lock when freeing offs_folio in ni_decompress_file
    ab4169e2fad1f ntfs3: Convert attr_wof_frame_info() to use a folio
    93773d7903c0a regulator: qcom-rpmh: Fix the return value in rpmh_regulator_vrm_get_optimum_mode() kernel-doc
    bdb3143e5ff99 regulator: Unify "negative error number" terminology in comments
    1c83870c44b7d regulator: fixed: add support for under-voltage IRQ
    54b12629fa8d8 perf header: Fix potential memory corruption in cpu_cache_level__read
    55831666a36df ACPI: video: Fix backlight unregistration ordering
    6964319a70577 ALSA: control: Fix virtual master creation reference in kernel-doc
    77e38b3147007 virtio: synchronize callbacks after device reset
    41e5dd225c47a gfs2: Fix the return value in gfs2_get_link() kernel-doc
    9b0f99b5e51be ata: libata-scsi: Fix ata_scsi_hotplug() reference in kernel-doc
    098c17d9566a4 spi: Fix the return value in spi_new_ancillary_device() kernel-doc
    c4fc9869585cd clk: s2mps11: Propagate OF provider registration failures
    ae1d55c508b2b clk: rs9: Add clock index range check to rs9_of_clk_get()
    c0e20b872845e clk: mediatek: reset: Fix device registration kernel-doc
    3258cf2508f93 clk: mediatek: reset: Remove unused mtk_register_reset_controller()
    05b57a9a54a03 clk: mediatek: reset: Return regmap's error code
    913129a8f92dc x86/svm: Avoid sign extension of SVM_EVTINJ_VALID in 64-bit expressions
    49875586d435b ARM: dts: imx7-tqma7: correctly specify PMIC voltage constraints
    717b6cb4a4245 bpf: Fix program BTF use-after-free in sleepable programs
    4d43cd56a2204 HID: i2c-hid: Unfollow the panel on shutdown
    c9750f5dec50a ARM: dts: stm32: Drop bias-disable from STM32MP15xx DHCOM SoM sdmmc1_b4_pins_a
    43e0c277932ee cpuidle: teo: Do not return a disabled idle state
    63332543236d4 ARM: dts: stm32: lxa-tac: change stdout-path baud rate from 9600 to 115200
    05d6d5d20b713 ARM: dts: stm32: lxa-mc1: change stdout-path baud rate from 9600 to 115200
    deb069f37e85c cpuidle: menu: Do not return a disabled idle state
    d2ab6294b7491 cpuidle: menu: Remove single state handling
    11b8deb5f9834 cpuidle: menu: Remove incorrect unlikely() annotation
    78664930f0623 firewire: core: remove unused link field in fw_packet structure
    607098a76dc12 firewire: cdev: Fix FW_CDEV_IOC_CREATE_ISO_CONTEXT references in kernel-doc
    ed1d41d9bce39 ACPI: glue: Fix up and adjust acpi_unbind_one()
    f71ffad8d4e34 gfs2: Fix journaled truncate range end offset
    d99c2919f361f memory: exynos5422-dmc: handle clock enable failures
    e4f4ed956733a crypto: qat - avoid OOB read when stripping RSA leading zeros
    5004e8274ed05 crypto: amlogic - Fix DMA memory leak in cipher error path
    653c1af2b3ea5 ip_tunnel: use WRITE_ONCE in ip_tunnel_encap_setup
    b0c39808158b4 sit: fix UAF in ipip6_tunnel_del_prl()
    ed9a1396f2eb9 regulator: ab8500: Propagate mode enable read errors
    3c27fea76466e regulator: ab8500: Test dedicated enable bits only
    be65218354ed1 regulator: ab8500: Treat cut 1.0 VAUX3 as fixed
    53fcd4e30650c regulator: ab8500: Handle AB8505 VINTCORE selector 7
    cff769e10f28e regulator: ab8500: Add AB8505 VAUX3 3.05 V setting
    6362a2fa26f26 regulator: ab8500: Remove stale expand_register kernel-doc entry
    36b8b00036f21 regulator: ab8500: Fix AB8505 VANA voltage selectors
    16c29bfaf3dc3 PCI: endpoint: pci-epf-vntb: Serialize virtual PCI bus scan
    d6c73829940f5 dmaengine: dw-axi-dmac: Fix CH_CFG2 channel priority position
    88d77de359f7d dmaengine: dw-axi-dmac: Fix LLI dump out-of-bounds access
    9e4fa069c167a dmaengine: dw-axi-dmac: Fix AXI burst length encoding
    f37949c22c0fc dmaengine: fsl_raid: zero CF descriptor pool allocations
    1433ba7e8873e usb: gadget: f_mass_storage: ignore class requests while inactive
    c46e25c4e67a2 usb: gadget: composite: avoid warning on aborted delayed status
    a3cfca5cab087 firmware: arm_scmi: Don't reuse raw xfers with async_done still armed
    71d011d9bf51b firmware: arm_scmi: Protect xfer->async_done with xfer->lock
    0eba0d952b19c dmaengine: sprd: use clk_bulk API to fix clock imbalance
    96d59496e6dd5 usb: musb: da8xx: depopulate OF children on probe failure
    03e5a35c3a573 usb: musb: da8xx: depopulate OF children on remove
    2ae4b79ee5802 usb-storage: alauda: fix out-of-bounds zone index
    da375f848ee8f usb-storage: alauda: check the return value of alauda_read_map()
    f00540c8bb28b usb-storage: alauda: do not do DMA from the stack
    36414aa103f7c USB: pci-quirks: Release EHCI device reference
    29e530803b347 USB: usbmon: fix null-ptr-deref in mon_bus_remove() when mon_bus_init() fails
    45a74baf980c8 usb: image: microtek: stop SG processing after transfer errors
    c7e190db621e2 RDMA/hns: Fix GID capacity loss in 64K system
    7375034d723cb PCI: xgene: Use managed clock for PCIe controller
    b36132b1a22b8 kernfs: fix up the unlocked attribute reads on the creation paths
    eed54a0c8a8ed efi/libstub: Fix efi_set_event_at() parameter documentation
    76947e0c0da38 iio: imu: adis16400: Check return value of spi_setup()
    2e815206e5f42 iio: accel: kionix-kx022a: Fix IPOL macro name
    72c5c15bdd8c6 scsi: mpi3mr: Fix use-after-free of the firmware event workqueue
    0b12f9f74c1b4 scsi: mpi3mr: Fix out-of-bounds read in PCIe topology change events
    60b25364d7e43 scsi: mpi3mr: Fix buffer overflow in the BSG target device map
    9abe823d7583d scsi: mpi3mr: Fix out-of-bounds phy array access on link change
    ba1f0fbee3e5e scsi: mpi3mr: Fix out-of-bounds read of event data
    46ecc6f4065b6 scsi: mpi3mr: Rename log data save helper to reflect threaded/BH context
    3ae5634369a18 scsi: mpi3mr: Fix device loss during enclosure reboot due to zero link speed
    2666f439b6eb4 scsi: mpi3mr: Event processing debug improvement
    973c244db4a16 scsi: mpi3mr: Fix out-of-bounds read in SAS topology change events
    58ddfc3339038 scsi: mpi3mr: Fix target device reference leak in device removal handshake
    c7f00fe701877 scsi: mpi3mr: Fix out-of-bounds bitmap access during device removal
    5b0fab6a892c9 scsi: mpi3mr: Fix out-of-bounds sense buffer access
    b61161cb54885 scsi: mpi3mr: Fix out-of-bounds reply frame access
    415e38d80d19e scsi: mpi3mr: Fix buffer overflow when caching log data
    2148e6f9336d0 scsi: mpi3mr: Fix target device reference leak in BSG task management
    63d89da5c0616 scsi: mpi3mr: Fix I/O block counter leak on admin request post failure
    f3a91cbe8f199 scsi: mpi3mr: Fix out-of-bounds read when copying BSG MPI requests
    f9fa6757a55a5 scsi: mpi3mr: Fix buffer overflow in BSG passthrough request copy
    50d34f60749bb power: supply: bq2515x: Propagate charge-enable read errors
    ab7c2cc8dd105 power: supply: bq24190_charger: use the wake irq API
    32b74c97f3349 PM: sleep: wakeirq: Introduce device-managed variant of dev_pm_set_wake_irq()
    2e40a517917c9 PM: wakeup: implement devm_device_init_wakeup() helper
    739b5e5996147 power: supply: mp2629: Use the full batt_impedance_compensation name in the ABI document
    8c4846555de10 selftests: net: csum: filter packets by source address and port
    c9622bb145c50 selftests: net: csum: Clean up recv_verify_packet_ipv6
    9e4cfbde2134f wifi: ath12k: Free allocated external IRQs on request_irq() failure
    004a114d6ec91 wifi: ath12k: allocate dummy net_device dynamically
    bd86ad6ec7f67 wifi: ath12k: refactor multiple MSI vector implementation
    5a29db004bc28 wifi: ath12k: Free allocated CE IRQs on request_irq() failure
    aed00688ecb67 wifi: ath11k: fix locking problem in ath11k_dp_rx_tid_del_func()
    6410a9f28c88a wifi: ath11k: modify null check logic in ath11k_ce_rx_post_pipe()
    c46dccf4ebd43 ACPI: utils: Adjust message printing macros for ACPI objects
    a46fa5192a934 ACPI: scan: Stop calling acpi_bus_init_power() early
    8a81336d1c01f ACPI: PCI: Introduce acpi_dev_get_pci_dev()
    ec60e929c79b7 ACPI: PM: Drop parent state update from acpi_device_get_power()
    d53e37857e88f ACPI: button: Add lid_init_state quirk for Razer Blade Stealth 13 (Early 2020) RZ09-0310
    e7f082c65b662 dmaengine: zynqmp_dma: drop redundant label
    763c58e14dada dmaengine: xilinx_dma: Move descriptors to done list based on completion bit
    c3c4f82953851 dmaengine: xilinx_dma: Fix MCDMA descriptor fields based on DMA direction
    1c8698b6031b9 dmaengine: dw-axi-dmac: convert clock handling to clk_bulk API
    f299ca9944ae5 dmaengine: zynqmp_dma: Fix chan probe/remove error handling
    ad867f751bfb5 dmaengine: zynqmp_dma: Add support for AMD Versal Gen 2 DMA IP
    9b36a546db8f4 dmaengine: img-mdc: Fix runtime PM usage counter leak
    38cc03a9d7577 dmaengine: mediatek: hsdma: fix runtime PM leak on init failure
    388543f737b64 dmaengine: at_hdmac: Fix use-after-free by proper tasklet cleanup
    23225f80c2129 dmaengine: sun6i-dma: Fix use-after-free in error handling paths
    93e524cbf4ff4 mtd: spinand: Fix spinand_manufacturer_ops kernel-doc
    56ec4bf26b1d6 EDAC/i10nm: Fix Granite Rapids ADXL MC mapping
    a84360e2866e6 pwm: lp3943: fix NULL pointer dereference for an unconfigured channel
    bbff3e76256d1 pwm: lp3943: Drop usage of pwm_[gs]et_chip_data()
    6a48107d2c45e ASoC: mediatek: mt6797: fix wrong unwind order and error code in enable_clock
    08a6fd099a734 ASoC: mediatek: mt8186: Fix MCK error handling
    96911bdb56ce2 ASoC: mediatek: mt8186: Fix APLL enable error handling
    37b517e9d4cdd ASoC: mediatek: mt8186: Fix AFE clock error handling
    d6ab3ee3d64ac ASoC: mediatek: mt8186: Fix clock handling in mux disable path
    0eac0ed573451 ASoC: mediatek: mt8186: Fix APLL mux setting error handling
    a6285b4074886 mac80211: tx: Use info->flags in ieee80211_tx_h_select_key()
    de3c731d3e4d0 pwm: mtk-disp: Fix period readback
    a38711f3dbfff virtio_ccw: always take irq_lock in the classic interrupt handler
    0c1bbd28c01fb virtio_ccw: fix synchronize_cbs() after interrupt fallback
    7ed7cbdb9faeb ASoC: es8326: report resume restore errors
    a7949a340ebf9 ASoC: codecs: ES8326: Minimize the pop noise
    0a02112f6dfa1 ASoC: codecs: ES8326: Solve error interruption issue
    67abc932c1a9d ASoC: codecs: ES8326: fix the capture noise issue
    5f01e1777f24b ASoC: codecs: ES8326: Minimize the pop noise on headphone
    0c32a53313a25 ASoC: codecs: ES8326: Improving the THD+N performance
    02870a64ee725 ASoC: codecs: ES8326: Changing initialisation and broadcasting
    6c6985a977758 irqchip/gic-v3-its: Don't WARN on LPI free allocation failure
    722dbb4fbea67 drivers/base/node: fix UAF on device_register() failure
    be8eaadd49939 gpio: crystalcove: add missing MODULE_ALIAS()
    9d3e682c2e4a9 RDMA/irdma: Preserve fast-registration IOVA on 32-bit
    51971df532ffe remoteproc: imx_rproc: Allow mappings ending at region boundary
    d19ae6b2220dd spi: mtk-nor: fix runtime PM usage count leak in probe error path
    74cf6dfe833a1 efi/cper: Read only validated fields in cper_mem_err_pack()
    248e7b033f537 ACPI: extlog: Validate elog record length before walking sections
    d82e697c19b15 efi/cper: Reject an error status block length that wraps a u32
    2962cc94d4465 efi/cper: Reject CPER records with an out-of-range error_data_length
    100d2d16923ca regulator: mp886x: fix vsel_mask
    623f3cfb9086d memory: brcmstb_dpfe: validate firmware section sizes
    5cefedb694291 wifi: mac80211: fix swapped fq_overlimit/fq_overmemory in aqm debugfs
    27adcebae626b crypto: asymmetric_keys - fix OOB read in pefile_parse_binary
    df64376ab636d hwrng: cctrng - Fix runtime PM usage counter leak
    a71e6d16282a3 wifi: wfx: fix possible device hang during init
    715f5326841ab wifi: mac80211: drop encap offload frames with a tainted key
    9d0637c3cf46a wifi: mac80211: don't send encap offload frames unencrypted
    64df5c8dc076e wifi: mac80211: fix key selection for encap offload frames
    2bcf9b1a107ff wifi: mac80211: fix unauthorised port check for encap offload
    5313cc1531391 selftests/clone3: tighten CLONE_CLEAR_SIGHAND conflict test
    5b4d2a6963f75 clk: Use the generic OF phandle parsing in only one place
    1df577baf57d4 dmaengine: fsl_raid: avoid free_q underflow in free_chan_resources
    2821ef3877a11 dmaengine: fsl_raid: don't invoke client callback under desc_lock
    f417262f78ed4 PCI: endpoint: pci-epf-vntb: Pass PF/VF number when BAR programming
    d437bf7a36647 bpftool: Set BPF_F_XDP_DEV_BOUND_ONLY flag non-destructively
    dcb3fe533e014 x86/crash: Reserve elfcorehdr for CONFIG_NR_CPUS, not CONFIG_NR_CPUS_DEFAULT
    414a27a0f36fb remoteproc: imx_dsp: Acquire runtime PM before adding carveouts
    eac92ebbe22f3 remoteproc: imx_dsp_rproc: Drop extra space
    7e4f9275b1c34 remoteproc: imx_dsp_rproc: Add support of recovery and coredump process
    dddfdd527a4f0 dlm: validate lock modes in recovery messages
    ca49646be365b wifi: rtw88: debugfs: don't vzalloc(0) when rsvd_page is read unconfigured
    1f036845b3f6b soundwire: intel: initialise quirk_mask before reading it
    27cbad56ff996 microblaze: prevent ptrace writes to MSR and pt_mode
    ee785852501e9 microblaze: CCF: fix refcount leak
    eb35793520eef clk: fix self-consuming provider module pinning
    1b9ddd8ebe16c staging: octeon: schedule the TX cleanup tasklet every 1024th packet
    c27f33cd92e76 staging: rtl8723bs: disable SDIO function on block size failure
    09e34ccfcf14b staging: rtl8723bs: remove unused private debug counters
    b5f996fc73f9d staging: rtl8723bs: move rtw_recv_indicatepkt to rtw_recv.c
    16a08aa51cc59 staging: rtl8723bs: remove wrapper rtw_init_recv_timer
    b8860f49ace90 staging: rtl8723bs: remove return from void function
    e819214848253 staging: rtl8723bs: change remaining printk to proper api
    7047303fc743f platform/chrome: cros_ec_proto: Fix deferred response
    36e7f2598831b soc: qcom: apr: clean up failed service registrations
    d994c30866d55 spi: omap2-mcspi: Remove unbalanced pm_runtime_put_sync() calls
    ca77631b0e5bb pwm: renesas-tpu: Fix runtime PM reference leak
    1112e5dffc701 pwm: renesas: Drop usage of pwm_[gs]et_chip_data()
    b304bd5233be1 ASoC: wcd-mbhc-v2: Fix incorrect properties names and typos
    a701bf273feca lsm: don't call security_backing_file_free() multiple times
    af43b5d8e66bc remoteproc: xlnx: Initialize mailbox work before requesting channels
    9800129b40fbd arm64: dts: qcom: sdm845-sony-xperia-tama: Fix Bluetooth UART pinctrl
    3af8734b6af67 remoteproc: qcom_q6v5_adsp: Fix double jiffies conversion in adsp_start()
    b8424d34a4e30 perf jitdump: Validate unwinding sizes against record payload
    3fae2903600dc perf jitdump: Validate sym string NUL-termination in code load
    ebc02752898d1 perf jitdump: Validate debug entries on native (non-swap) path
    9e7d177ba5001 perf jitdump: Use dirname() return value in jit_open()
    8e62f44254b95 perf: replace strcpy() with strncpy() in util/jitdump.c
    4edbc4f543d6f perf jitdump: Fix funlockfile on unlocked stream in jit_open() error path
    46beb262aea56 perf jitdump: Check snprintf return before computing header size
    1d4cc5bda23fb perf jitdump: Bounds-check debug entry byte-swap loop
    2babaca5df594 perf jitdump: Prevent integer underflow in debug info size calculation
    1b842c63be835 perf jitdump: Validate code_size against total_size in code load
    2ac0f84cf98dd perf jitdump: Fix debug_data and unwinding_data leaks
    f7e174e9f0ddb perf jitdump: Fix extended header read that always fails
    50ed87ef41dc7 kexec_file: stop the top-down search before it underflows
    1335cdfb232b9 ARM: dts: helios4: fix spi1 location
    6c4147a70624c ARM: dts: helios4: fix vbus-supply for USB2 PHY
    8f3441847902b ARM: dts: armada-388-helios4: fix vmmc property name
    212fc5f3a2fde ARM: dts: armada-395-gp: drop unsupported SDHCI clock-frequency
    d5afad7a8382d ARM: dts: armada-385-clearfog-gtr: fix vmmc property name
    e4ce154b9c318 ARM: dts: helios4: fix lm75 supply name
    266ecc3822298 ata: pata_parport: Fix use-after-free in new_device_store
    45fd274d50e13 iio: temperature: tmp117: fix calibbias cache update on I2C write failure
    178839d2d0d22 dt-bindings: iio: light: ltr501: Add missing ltr303 compatible
    84559885176ce dt-bindings: iio: light: ltr501: Sort compatible enum array
    1f750fba9e12a iio: humidity: hts221: report available values via read_avail()
    8ab45057c316a spi: sh-msiof: propagate setup runtime-PM errors
    f981153ea49ab spi: sh-msiof: SITMDR1/SIRMDR1 bitfield conversion
    1d349aa916bd6 regulator: fixed: reject incompatible platform devices
    16d8fd7b881ac bpftool: Fix spurious batch file read error
    e6d5818f23ccf drm: of: Fix drm_of_get_data_lanes_count_ep() return value documentation
    abaa826a54269 drm/omap: dsi: avoid sending bta sync all the time in writes
    f126d6421cac2 drm/panfrost: Prevent division by 0
    20990dfb79261 accel/qaic: reject BO sizes that overflow page count
    cf0775ebe0df4 drm/komeda: Fix bits parsing of GLB_CORE_ID
    adc82687b37d5 x86/microcode/AMD: Move the no-revision fixup to get_patch_level()
    a5813e325c0b8 xfs: add a flag to convert unwritten extents without allocating blocks
    aa4343d9b5388 ocfs2: validate move extents against a stable EOF
    0ec64d6830aef comedi: dt2811: fix shift-out-of-bounds in IRQ check
    e4a9298361c79 comedi: addi_apci_3xxx: fix subdevice count underallocation
    de6d220595da3 netfilter: flowtable: ensure sufficient headroom in xmit path
    7643b5e6aabda mm/migrate: snapshot the source nid before the misplaced migration
    e9d1ef4cade7b ovl: inherit FMODE_NONOTIFY when reading directory layers
    88910e2a8c690 vhost/vsock: size receive SKBs from declared payload
    afe4a3251ff84 vsock/virtio: Rename virtio_vsock_skb_rx_put()
    5633058e1a98e vsock/virtio: Move length check to callers of virtio_vsock_skb_rx_put()
    d2abebe215bdd nvme: wait for SRCU readers before splicing the namespace list
    8d2bc9fea74e4 srcu: Add list_splice_init_srcu()
    dbf385cd1cd06 srcu: Add NUM_ACTIVE_SRCU_POLL_OLDSTATE
    96fab2b7867eb mm/cma: accept memory of CMA areas reserved at a fixed address
    5e09340badaf9 mm/shmem: fix accounting of swapin-error markers
    cb8f6eef819a2 mm/mmu_notifier: finish non-blocking interval invalidation on error
    0f7b96fcae6be mm: document mmu_notifier_invalidate_range_start_nonblock()
    8502b4341eb5a arm64: suspend: Save and restore TPIDR2_EL0 across CPU suspend
    85809ba7ea058 arm64: Fix cleared E0POE bit after cpu_suspend()/resume()
    d33ba56574851 nvmet: reject keep-alive timeouts that would overflow
    6a48a981158ab drm/i915/display: Add enabled pipe planes into state for selective fetch
    ecc5ee1575c02 mm/shmem: make shmem_file() check the file's inode
    c3fa2252d436e mm/filemap: finish fault cleanup before dropping the fault lock
    efced9865d3e7 mm: make lock_folio_maybe_drop_mmap() VMA lock aware
    bd2eef06c2daa drm/amdkfd: use the queue's process info for the WPTR BO eviction fence
    2b81ec95d370c ASoC: qcom: q6apm: clear g_apm on driver removal
    492195b9fb0b0 ALSA: hda/realtek: Fix internal speakers on Acer Aspire AL16-31P
    5723c205fca90 fork: take mmap_lock before copying mm_struct
    8e2f27af10a19 mm/rmap: handle device-exclusive entries in folio_referenced_one()
    eb07306b576b6 hwrng: virtio - prevent use-after-free after a failed restore
    ddf7dc7ec51ba hwrng: virtio - Remove usage of the deprecated ida_simple_xx() API
    bb15bbc8ca03a mm/filemap: read mapping->a_ops->free_folio under i_lock
    3eda44ae97875 drm/amd/display: Drop clock requirements on DCN32 when no displays are active
    6f15e64dcecbd virtio_blk: use synchronous quiesce in virtblk_freeze_priv()
    470e6bfb505eb hwmon: (aquacomputer_d5next) reject short status reports
    54f911b9c1958 apparmor: fix query_data() output overlapping the lookup key
    0fffb7718b79b mm/userfaultfd: compare exact registration modes before skipping
    53d92abd2be74 quota: initialize dquot cache before mounting rootfs
    e35095d881cc3 vhost-scsi: zero misaligned I/O bounce pages
    af8cc4f265a99 vhost-scsi: Reduce mem use by moving upages to per queue
    43c90883b254a mm/mremap: use pudp_huge_get_and_clear() when moving huge PUDs
    8b7eebc64b4e0 mm/memory: reject remote COW faults on PFN mappings
    695712b078f97 mm: call wp_page_copy() under the VMA lock
    2a04b1bb30d29 mm/mempolicy: apply bind policies against the scoped allocation zone
    09a1457501cb9 drm/i915/psr: Clear selective fetch area when duplicating plane state
    bbe903084b7df mm/vma: don't leak the charge for stack growth
    74b84d84f346f nvme: unregister when pr_register() is given a zero new key
    ff9e4a98f6e85 drm/amdgpu: don't walk the CS chunks when allocating them failed
    085447306d54a hwmon: (tmp108) Fix initial conversion delay and wait until ready
    e6b1039590fa9 hwmon: (coretemp) Fix 32-bit jiffies wraparound in show_temp()
    f65c0864ae81a fbdev: kyro: Release WC setup on registration failure
    6f359acec945d fbdev: kyro: Use devm_ioremap_wc() for screen mem
    9534505856fa8 fbdev: kyro: Use devm_ioremap() for mmio registers
    977cdfa30dc50 Bluetooth: btmtk: Remove the resetting step before downloading the fw
    7ee3e18a8131d Bluetooth: btmtk: Remove resetting mt7921 before downloading the fw
    df588ea0cf5dc mm/huge_memory: fix truncate racing with PMD zapping
    8886c9c5e0085 mm/hugetlb: fix mremap deadlock when PMD sharing is possible
    d05e6e0f7f047 mm/hugetlb: disable PMD sharing for UFFD missing mode
    d21e723479d96 mm/khugepaged: flush deferred unmaps before dropping a failed folio
    56df5e2ffc79a l2tp: snapshot sequencing state when building transmit headers
    784e18324c10c KVM: arm64: vgic-its: Don't map an LPI from more than one event
    866d4ed390687 scsi: target: Fix LUN/device R/W and total command stats
    1ff3d3c6df9c1 scsi: target: Fix demo-mode dynamic ACL dev-entry UAF vs LUN teardown
    6bd025bbf87d5 scsi: target: Move I/O path stats to per CPU
    23f50b2fbf48f mm/vma: avoid spurious write locks when mm->mm_lock_seq overflows
    8e332d59d7120 ksmbd: do not read past the DACL in the access denied debug message
    193df46dfdcb5 btrfs: raid56: do not verify the content if there is no data checksum
    777465d908044 drm/amd/pm: populate unique ID for smu 13.0.7
    67bef2d73a9c4 drm/amd/display: Signal PQ EOTF in FreeSync infopacket for DP HDR
    413f4b597dd61 drm/amd/display: Send PQ bit in AMD VSIF
    20b146af32e18 drm/msm/hdmi: Handle msm_hdmi_power_on() errors during .atomic_pre_enable()
    54084b6bc6256 ovl: look up the index by the decoded origin
    20e999e568288 hugetlbfs: enforce F_SEAL_EXEC in setattr
    2484805d73814 drm/amd/display: set allow_freesync before validating a new stream
    631a5bff7f3bd drm/amdgpu: cancel idle work in hw_init failure paths for vcn/uvd/vce/jpeg
    6f74596ac56e3 mm: page_alloc: do not give all non-blocking requests reserve access
    e8c2484e270cf mm/mremap: recheck PUDs under the page table lock
    9ef5a23cad676 mm/mremap: fix moving PUD leaves
    696c3c983cd17 hwmon: (sht15) Stop deferred work before releasing its resources
    1354384dc1585 tools: linux/types.h: Add 128-bit integer types for arm64 UAPI structures
    0322b67d77189 ALSA: pcm: Prevent O_APPEND open on OSS streams
    43de0543e90e4 ALSA: pcm: Optimize cpu_latency_qos_*() calls
    2bb821de61527 ocfs2: cache the mount context for dentry lock callbacks
    b0069694b2287 ocfs2: constify struct ocfs2_lock_res_ops
    fc7675944ae78 mptcp: pm: kernel: use RCU to free endpoint listeners
    cf888ce290b79 can: dev: can_dropped_invalid_skb: drop CAN XL frames on non-CAN XL devices
    79f8cae5775dc alpha: select SYSCTL_EXCEPTION_TRACE
    d8db249281cc1 ocfs2/cluster: hold a reference on the heartbeat thread
    2970a56311e4b inet: frags: bound the wmem charge of the socket completing a reassembly
    432053808c377 selftests/core: fix unshare_test with large fs.nr_open
    591ec92bb69fc selftests:core: test coverage for dup_fd() failure handling in unshare_fd()
    df01c2be39545 mm/ksm: mark migration stores with WRITE_ONCE()
    5027839fd02b1 drm/amdgpu: drop the gang leader reference when freeing gang jobs
    08fca75304941 hwmon: (pmbus) Check return value from pmbus_thermal_add_sensor()
    0881926073e31 drm/amdgpu: finish GPU recovery callbacks before restarting schedulers
    80ce365e71263 mm/vma: fix expansion of VMA_MIXEDMAP_BIT VMAs
    81c20b3e92083 xfs: don't skip free extents of the longest length in a whole-AG FITRIM
    d524abf8d9e79 f2fs: fix to fetch ino via ino_of_node() under cache lock
    4bbe0324ed925 mm/memory-tiers: unregister empty tiers outside memory_tier_lock
    628e3fb65f8be ovl: inherit FMODE_NONOTIFY when opening directory realfiles
    3de15855d5d86 libceph: initialize CRUSH choose argument weights
    233605707409b f2fs: fix to update superblock crc in sanity_check_area_boundary()
    dd5d1e7f7090d mm/userfaultfd: wake waiters when registration modes are removed
    f14e717c3fa9b mm/userfaultfd: write-lock the VMA before waking waiters when unregistering
    a48632160cdb8 nilfs2: validate directory position after llseek in readdir
    1483a35ee8dee wifi: mt76: mt7996: fix PCI device reference leak in mt7996_pci_init_hif2()
    ab4efbf1f0d64 proc: don't let an entry below /proc/<pid>/net be a mountpoint
    36d4abe4f6ba5 ALSA: compress: fix buffer leak on failed SET_PARAMS
    6479a6201fab9 ocfs2/heartbeat: serialize concurrent writes to a region's dev attribute
    4bdb2a0ccd2aa btrfs: prevent deleting the wrong subvolume by ID
    959c37c0a6608 mm/memcontrol: fix stuck FLUSHING_CACHED_CHARGE bit on isolated cpus
    adec7583abe29 fbcon: Rebuild rotated font buffer on font change
    5c6eb62ce3c5d PCI/AER: Fix memory leak in aer_recover_work_func() when pci_dev is missing
    2ba095b699813 selftests/mm: include kselftest.h in vm_util.h
    bbeae2eb4df84 ksmbd: enforce the read-only share flag when creating a stream
    d25821a954382 mm/ksm: fix use of a freed anon_vma at swap-in
    9e3b6a97af534 ksmbd: revert fsids on durable reconnect and replay failure
    93ae5935761c4 9p/xen: drain response work after unbinding IRQ
    c6cda7406ae80 mm/hugetlb: fix endless write fault on a leftover uffd bit
    b3a7ab213d05f inet: frags: limit the truesize of a reassembly queue
    0e46b23d4258c KVM: nSVM: Check validity of vmcs01 save area copied from SMRAM on RSM
    8d7e5fade0a95 assoc_array: keep gc's cleanup out of the live tree on allocation failure
    340df15985151 assoc_array: don't chain a new shortcut onto an existing one
    f8773cd400b65 assoc_array: choose between splitting a node and a shortcut without gotos
    fe29b5016156b assoc_array: move shortcut creation into a function of its own
    090d6d7dde9c5 assoc_array: move node splitting into a function of its own
    13c5c855cd036 assoc_array: fill the segment cache in one place
    c5b7e1faf81a6 assoc_array: move in-place insertion into a function of its own
    ec1eace949008 assoc_array: don't lose objects when a root shortcut is split at level 4
    268f2e407f0ce assoc_array: don't lose objects when a shortcut is split on a word boundary
    dff4904667b06 f2fs: Fix not used variable 'index'
    4e5dd47b3e28d ASoC: amd: yc: Add DMI quirk for HP OmniBook 3 Laptop 16-by0xxx
    0b6af063358bf media: sti: delta: use unaligned accessors for MJPEG SOF fields
    62bc5f7c76b39 ata: libata: Do not leave ata_host_stop() registered when activation fails
    83b82439b2dbb lib/cmdline: fix get_options() count and overflow with large ranges
    eface42f3da0a lib/tests: extend cmdline KUnit with next_arg() tests
    556a0138d66d8 drm/amdkfd: stop restore retries on device unplug
    ccdf2728fdd35 power: supply: qcom_battmgr: Notify charger supplies of online changes
    b09cd4b858248 platform/x86/amd/pmf: Add AMDI0112 ACPI ID
    bcdb5c876e9ca fbdev: nvidia: Release write-combining handle on probe failure
    06f5b0e1b51c2 power: supply: core: Honor supplied-from with CONFIG_OF=y
    08f958b76f836 power: supply: core: get rid of of_node
    c5ad594c1c70f power: supply: core: use power_supply_for_each_psy()
    a72d4aa4dc96c power: supply: core: introduce power_supply_for_each_psy()
    bb7eeb186d5f0 power: supply: core: add power_supply_for_each_device()
    7bcbc1d5d594e power: supply: core: make power_supply_class constant
    14386c172074a power: supply: core: remove opencoded string_lower()
    ee83044cc4c34 Input: xpad - add GameSir Nova Lite support
    cbbd490793f48 wifi: mt76: mt7615: restore DBDC state after ext PHY failure
    24d077323adb0 ata: libahci: Free the IRQs when activating a multi-IRQ host fails
    3cace9d39d944 ata: ahci: print the lpm policy on boot
    93f7485e3b8c7 power: supply: ltc2941: Fix of_node reference leak in ltc294x_i2c_probe()
    13ead1e799f71 ALSA: usb-audio: Add mic resolution quirk for Logitech Webcam C200
    0e0b03f9f1948 ALSA: usb-audio: add volume quirks for MS LifeChat LX-3000
    bbbaf9da62e91 ALSA: usb-audio: rename QUIRK_FLAG_MIXER_MIN_MUTE to QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE
    c3a52ae8d5c2d dcache: report a Tasks-RCU quiescent state in dentry_kill()
    2b9798d740570 crypto: omap-sham - fix crypto engine cleanup
    fa1d3d70ef9f4 virtio_fs: read the vring size under virtio_fs_mutex in ->get_tree
    668874bfb4b78 iommufd/iova_bitmap: Ensure that iova_bitmap_set() handles the full IOVA
    aabe9695bc5c7 ALSA: aloop: Update the PCM Slave controls for a matching playback
    373b733bfb35a ALSA: aloop: Don't constrain playback params in notify mode
    8cf54910d1929 ALSA: aloop: Use guard() for mutex locks
    2f2860b537c9a mm/vma: avoid broken uffd merge on mremap
    9dde888b22606 f2fs: release a removed xattr node in roll-forward recovery
    5f9e4f8e74404 clk: nuvoton: ma35d1: Add missing WDT/WWDT parent clocks
    6fe8bba28006c dt-bindings: clock: ma35d1: Add missing WDT/WWDT parent clocks
    90873e11272b6 dt-bindings: clock: ma35d1: Drop CLK_MAX_IDX define
    f7bacfd76587f clk: nuvoton: ma35d1: Keep the clock count in the driver
    353ab217e6048 PCI: dwc: Set DMA_BYPASS bit in outbound IATU CTRL2 register
    58ba5e82d41e8 mm/mremap: correctly uncharge accountable VMAs in error path
    166291e638e0f dax: fix wrong error code returned from dax_dedupe_file_range_compare()
    c52f0c48765b2 posix-timers: Report zero remaining time for disarmed SIGEV_NONE timers
    55c62091ac6fc ACPI: APEI: accumulate the queued flag across error sections
    3fca8ffafc823 gpiolib: cdev: don't set GPIOD_FLAG_IS_OUT
    10b08fbfb17c8 media: serial_ir: Fix race condition where timer can be re-armed
    dff8ce6ff2b8a iomap: don't mark unwritten parts of a folio uptodate
    f73a86bd42e6d media: qcom: camss: vfe-17x: Fix write master selection for RDI lines
    01a4f8fea320b PCI: cadence: Preserve all error codes in cdns_plat_pcie_probe()
    7fb9d9bce94da PCI: cadence: Store the core controller in platform drvdata
    b4dfd3bb91a34 signalfd: don't dequeue the forced fatal signals
    cf8e485c3e76c ocfs2: fix array out of bound access in __ocfs2_find_path()
    ae7a6bec54dea ocfs2: fix oob in __ocfs2_find_path
    c58db6d7e4ac6 f2fs: fix defragment writeback range truncation on 32-bit
    d6737d14e65ae f2fs: fix to adjust appropirate defragment pg_end
    9f9055c235830 ceph: validate MDS reply fragtree split array length
    aec97087a7c14 LoongArch: Fix one-shot limitation for perf hardware breakpoints
    4b6a980bf6999 fs: don't lose inodes that another LRU walker is isolating
    85b18d50afca5 mm/page_isolation: fix UBSAN shift-out-of-bounds warning
    495f2e25d3c13 ASoC: hdac_hda: Restore the codec device type on unbind
    c8f03d884b4ce ASoC: hdac_hda: Allocate the private data at codec driver bind
    3d05f99ba9488 media: qcom: camss: vfe: Fix VFE reset while another line is streaming
    ba86182160f6b media: qcom: camss: Propagate vfe_reset error up the callstack
    66ea8b741ee9a media: qcom: camss: Move vfe_disable into a common routine where applicable
    dbc16179d4238 fuse: don't drop destination page cache on a zero byte copy reply
    8080ead91855d amdkfd: Fix memory availability double accounting of kfd pinned objects
    ab033b56d1259 arm64: dts: freescale: imx8mp-verdin-yavia: fix external GPIOs
    b3144f1e81435 fs: rotate inodes whose page cache could not be dropped
    a8a4d1d89dfc9 power: supply: bq27xxx: Ensure poll work is cancelled on remove
    5b52f663f191f gpio: pca953x: Handle direction register read errors in IRQ paths
    a8a752792c80a gpio: pca953x: Utilise temporary variable for struct gpio_chip
    699a9bddf7ee0 tpm: tpm2_probe: propagate transport errors
    2c91f282563c2 Revert "Input: matrix_keypad - force switch rows to input mode"
    0e9f379bed6be Input: matrix_keypad - remove support for clustered interrupt
    56b309623f18f Input: matrix_keypad - switch to using managed resources
    5e04732c2611c Input: matrix_keypad - consolidate handling of clustered interrupt
    e2de50e8dd06c Input: matrix_keypad - avoid repeatedly converting GPIO to IRQ
    ff1129567aeed Input: matrix_keypad - convert to platform remove callback returning void
    d787978b15b9b drm/amdgpu: reset SI ASIC on MacBookPros with VRAM at 0
    56d62ae84f56b hwmon: (acpi_power_meter) Fix 18.45 TW bug
    0717c00e7b6b4 nvmem: rockchip-otp: Serialize reads
    d38269397b826 nvmem: rockchip-otp: alloc clks with main struct
    459f107441052 ALSA: emux: Stop voices before freeing zones in all cases
    86f9b391d5290 ALSA: emux: simplify snd_sf_list.callback handling
    002e400fce7a7 ALSA: emux: centralize & improve patch info validation
    2bb44dd14f889 ALSA: emu10k1: prune vestiges of SNDRV_SFNT_SAMPLE_{BIDIR,REVERSE}_LOOP support
    033d351aef32d drm/amdgpu: reject CS chunks too large for kvmalloc()
    8dba022274641 drm/amdgpu: Use (v)memdup_array_user in amdgpu_cs_pass1
    7c2e3a553fd47 mm/mlock: use a long for the page count in mlock_fixup()
    20000d5c335d3 xen/gntdev: Fix gntdev_dmabuf ref leak in dmabuf_exp_wait_released()
    e2a93169ee00c fbcon: Retry rotated font allocation after failure
    abcbf39ce6979 platform/x86: asus-wmi: fix TUF keyboard power state shutdown naming
    c51f736d6402f platform/x86: Use device_show_string() helper for sysfs attributes
    3bf0616adc00c driver core: Add device_show_string() helper for sysfs attributes
    565f1289963ac KVM: arm64: vgic: Stop the target vcpu when disabling LPIs
    d08e4c84102e3 ALSA: hda/hdmi: clamp num_cvts against cvt_nids[] in hdmi_read_pin_conn
    1f9da9df213fa ALSA: emux: Fix UAF of soundfont zones at note-on
    7126e5b47e877 ALSA: synth: Use guard() for spin locks
    28d9498bc2cb9 ALSA: emux: Use standard print API
    fd8ee91659cab ALSA: emux: fix validation of snd_emux.num_ports
    a1ad28e587da4 ALSA: emux: prune unused parameter from snd_soundfont_load_guspatch()
    2e47c7d093080 leds: ktd2692: Pass context to regulator cleanup
    28c5f3b374a4a block: amiflop: synchronize flush timer before track flush
    ae29ed93288e8 fuse: don't launder folios of a bad inode
    19b5f85576ef1 wifi: mt76: move the channel survey when the channel changes
    e07a8f692cffd scsi: ufs: core: Add a helper for clearing hba->outstanding_reqs
    4dd9b48ee2eb2 f2fs: fix to use bio_in_atomic() in f2fs_read_end_io()
    b43ce79e7080f block: introduce bio_in_atomic()
    daf5987d2c48d f2fs: bound the SIT/NAT bitmaps by the checkpoint pack
    9eb168ad47c80 serial: 8250_exar: store the GPIO platform device in struct exar8250
    e13e2159a2c6a serial: exar: fix checkpach warnings
    d734ff7e761d4 serial: exar: add optional board_init function
    ee2b5207d8679 serial: 8250_exar: Clear interrupts before registering handler
    ed9009e8465af mptcp: fix subflow bitfield misuse
    1ac98794dd94d wifi: brcmfmac: cfg80211: Report port_authorized for 4-way HS offload
    4934445ffd6b1 IB/hfi1: Shutdown self-rearming timers before freeing
    8366142279ab3 nilfs2: force clear dirty state when restoring from the shadow map
    f56f23b99d67b drm/amdkfd: fix doorbell allocation race creating duplicate allocations
    4dce929e502ee ASoC: qcom: q6apm-dai: wrap the position of a full ring to 0
    f326b1699c553 dm-bufio: fix non-working memory limit
    bfc006db64aaa PCI: rockchip: Drive at 2.5 GT/s, error other speeds
    5939c5d11cd21 serial: sc16is7xx: fix data corruption due to unexpected xon/xoff
    360f806a1e8db irqchip/imx-intmux: Fix runtime PM teardown on remove
    27dcabed1ac51 irqchip/imx-intmux: Convert to platform_driver::remove_new() callback
    c34c445cabf5a irqchip/atmel-aic[5]: Disable interrupts in the irq_pm_shutdown() callbacks
    50de3e241b0ff mptcp: fix MP_CAPABLE token migration when cloning reqsk
    defac975e1fbd mm/memory: constrain generic_access_phys() to page boundary
    325a2aeeaa042 mm/page_table_check: skip zero pages
    ac87235dd0355 virtiofs: validate fixed-output response length
    1ace67b90b32e virtiofs: add FUSE protocol validation
    6a86d615be2d1 serial: sc16is7xx: declare MCR and IER as volatile registers
    3c0f1ce5045ac serial: sc16is7xx: add comments for lock requirements
    36ff11914ae55 serial: sc16is7xx: declare SPR/TLR/XOFF2 register as volatile
    3c818534db37f f2fs: disallow mmap write and data-modifying fallocate on atomic files
    f94b9f08c2ca8 f2fs: atomic: fix to forbid dio in atomic_file
    aa947bee7f429 mm: memcontrol: raise MEMCG_MAX for charges that fail without reclaiming
    1ea206fa88c23 f2fs: remove mappedtodisk flag usage in mmap write path
    d61d48d0c3633 f2fs: convert f2fs_read_single_page() to use folio
    1f6e843aca4e4 f2fs: convert f2fs_mpage_readpages() to use folio
    a86fb8659476d ALSA: mpu401: shut down timer before freeing MPU
    310a1412c7d62 s390/pci: Add error cleanup in zpci_directed_irq_init()
    e43f63fce2a9e fbdev: core: Initialize modelist in framebuffer_alloc()
    56fe8d942d7d5 media: rockchip: rga: quiesce IRQ before releasing m2m state
    203badcdb713c media: rockchip: rga: use clk_bulk api
    f8f2aa545c027 KVM: arm64: Move IN_GUEST_MODE ahead of state being loaded
    1c78ad240e746 mm: disallow ioremap'ing ordinary RAM in generic_access_phys()
    347fa14371468 platform/x86: asus-wmi: Serialize WMI method evaluations with a mutex
    b2557e09a7363 mailbox: altera: shut down RX polling timer on channel teardown
    19fbb9e447e39 ALSA: hda/hdmi: clamp sad_count in ELD proc write handler
    e52d8f1d3579c mfd: twl-core: Unregister the auxiliary platform device on unbind
    5438ba3283d4d mfd: twl-core: Use i2c_check_functionality as boolean value
    e9f848a5ef046 drm/amd/pm:restate all customized OD features on every table upload for smu 13.0.0/smu 14.0.2
    9b862bcedc1bf f2fs: return -EIO for a lost inode block after cp_error
    b5b0c4e309618 mm/mglru: fix ineffective memory protection for non-kswapd reclaim
    b96112151dced ALSA: line6: Handle period elapsed calls outside the locks
    cc2048bee420e ALSA: line6: Use guard() for spin locks
    1903e23b86ab9 init: fix early boot crash with bare hostname parameter
    8e48996997507 init/version.c: Replace strlcpy with strscpy
    60ff42833491a ata: sata_inic162x: remove dangerous broken driver
    57e17b552ef30 KVM: arm64: Fix MMFR0 TGRAN advertisement for pVMs
    1da57667eb842 drm/msm/dsi: Fix VM leak in dsi_tx_buf_alloc_6g()
    79d0154244a12 ASoC: stm: stm32_i2s: request IRQ after regmap initialization
    a3c5523e05274 ASoC: stm: stm32_i2s: Drop redundant error messages
    06f43647ba1e3 nilfs2: ignore non-fatal signals during synchronous log write wait
    9140c91baeb8d nilfs2: correct return value kernel-doc descriptions for the rest
    29f85073013a7 dmaengine: qcom: bam_dma: free interrupt before the clock in error path
    bc3d92bfb6891 dmaengine: qcom: bam_dma: Defer IRQ trigger type to device tree
    84d3dffcc2ac6 hwmon: (tmp108) Fix jiffies wraparound in conversion-ready check
    d1458fb4b8866 udf: validate the device specification EA before using it
    d80b9edae6a09 mm/page-writeback: avoid 32-bit overflow in dirty threshold shares
    fba3e939ed5cb drm/nouveau: disable the fence uevent work instead of just cancelling it
    d587c7867976d drm/nouveau/pci: use config-space MSI rearm on MCP79/MCP7A (NVAC)
    4bfabd08e8410 wifi: rtw88: widen the ATIM window while an AP interface is up
    a2f8a13a31820 wifi: rtw88: usb: only let the frames a dozing station needs use the after-DTIM queue
    7749af899a188 wifi: rtw88: usb: bound what the driver feeds the after-DTIM queue
    31aa0c4f82763 wifi: rtw88: usb: route bmc frames via the high queue only for DTIM delivery
    b816ebeb649ce apparmor: check accept index + 1 is in bounds
    7732a43ef8d91 coresight/etm4: fix missing disable active config
    91b7d6abf9679 ipmr: only copy pktinfo to cache reports
    e05241810c50b ipmr: prevent info-leak in pmr_cache_report()
    6769efa0e45c6 mm/madvise: fix data loss from MADV_FREE on a KSM page
    6377319ad353a nvme-auth: fail when the controller does not authenticate itself
    5ad5dcb527957 nvme-auth: add flag for bi-directional auth
    e84f4e0aa8e0d spi: cadence-xspi: reject SDMA transfers larger than the requested length
    37639e667dd60 mm/shmem: honour F_SEAL_EXEC when an ACL is set
    110caa7cbaf67 mm/page_vma_mapped: continue past nonmatching huge PMDs
    437541c22e967 ceph: fix longname buffer overflow in ceph_fname_to_usr()
    277602482dfdd ipmr, ip6mr: validate packets injected into the register vif on xmit
    bd834e8d3219c ipmr: Call ipmr_fib_lookup() under RCU.
    c5f76b0d06d8a mm/hugetlb: unmap the page where the other VMA maps it
    9b6f91aa3846e ALSA: usb-audio: Bound packet copies by the PCM buffer size
    15187ba9c3954 KVM: arm64: Validate the host vCPU's VM before reading it under pKVM
    30fb8c91a47b0 usb: xhci: Fix bounce buffer overflow
    612f7ce7898bd fs/ntfs3: validate the EA value length in ntfs_read_ea()
    6233b4879c0a7 ALSA: compress: reject buffer geometry change on gapless next_track
    b635312438e2e ALSA: compress_offload: Use automatic cleanup of kfree()
    be48a2b125365 mm/madvise: atomically clear the young bit on THP MADV_COLD
    1cf920ef0ba00 bnxt_en: don't leave an XDP program installed when the open fails
    dc4486e79b8fb nvme: make the DH-HMAC-CHAP secret attributes readable by root only
    92da281bded81 sctp: re-point retained control chunks on association migration
    4b72a7b4f4399 sctp: hold shkey across socket migration
    906bd29c833c0 usb: typec: ucsi: ccg: Validate altmode index in GET_CURRENT_CAM response
    0690b2e80e9ca crypto: ecc - Handle exceptional points in Shamir multiplication
    3a05f8579fc0a misc: fastrpc: fix double-free in fastrpc_map_attach() error path
    ef5eae8c92db4 misc: fastrpc: Rename phys to dma_addr for clarity
    441ad574bd2bc ext4: fix ABBA deadlock in ext4_rmdir()
    bf715e76e43b0 ext4: Move CONFIG_UNICODE defguards into the code flow
    3604332e0ccde drm/panel: Fix build error on !CONFIG_OF
    e1a7b56719364 hte: tegra194-test: shut down timer before GPIO release
    2ca6231260ec8 staging: media: av7110: fix sp8870 initialization failure state
    c7a641e03fabe media: i2c: ov5647: fix power cleanup on remove
    e931dd9307017 platform/x86: int3472: Fix uninitialised variable warning
    e041ccd92535f drm/panel: ebbg-ft8719: Set prepare_prev_first
    d45dc3f5c4b69 panel/ebbg-ft8719: Use refcounted allocation in place of devm_kzalloc()
    3995e641ff599 drm/panel: Add new helpers for refcounted panel allocatons
    eccd981e94006 media: redrat3: Error path leaves device in transmitting state
    3b55c1a892104 iio: light: ltr501: Power down chip if request irq fails
    3d6731f52ecfc f2fs: fix to check continuousness in f2fs_sync_meta_pages() correctly
    4f15dc6d83b27 media: ene_ir: Ensure teardown is done in the correct order
    171d9cb79c1da powerpc/pseries/iommu: Add TCEs for 16GB pages when RAM is pre-mapped
    01cbc458da4d0 m68k: Fix seccomp filtering on ColdFire and 68000
    1cd10799e5c27 m68k: Fix task info flags handling for 68000
    7a81c9cf915cc gfs2: reject invalid inode sizes
    e8629cc287b5d hwmon: (tmp102) Fix jiffies wraparound in conversion-ready check
    c09e733f939f0 USB: quirks: add USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE for GameSir G7 SE
    c7e06ff5cd229 usb: core: Add quirk for 255-bytes initial config read
    9cc83c00b9b4f ocfs2: restrict OCFS2_INVALID_SLOT suballoc slot to system inodes
    f0e2afffa1bf3 ALSA: usb-audio: Protect Roland control activation
    8b6db8bbd5553 power: supply: qcom_smbx: validate battery float voltage
    ec6a217244adc KVM: arm64: timers: Compute an offset-applied CVAL from the current count
    2129f6902e7cc iio: adc: ad7192: reject devices without match data
    32efed14b7cf9 iio: adc: ad7192: Revert "properly check spi_get_device_match_data()"
    b31fd31886b8f arm64: dts: qcom: ipq9574: Wire up USB3 PHY PIPE clock to GCC
    9671566fe1229 media: microchip-isc: fix SBGGR10 Bayer pattern
    cd79b0350945d media: microchip-isc: fix ISC_PFG_CFG0_BPS macro name typo
    3cb3761682ce2 iio: light: isl29028: fix runtime PM reference leak on error paths
    93cf338f5a492 arm64: dts: ti: k3-am625-sk-common: Set eMMC clock pin as OUTPUT
    a35cb68107ce6 media: microchip-isc: fix WB offset and gain register field masking
    7257d3082da0a media: microchip-isc: store the unshifted PFE_CFG0 BPS value
    cad1c7c2a8552 PCI: endpoint: pci-epf-vntb: Manage virtual NTB and PCI bus lifetime
    39e9208b062fc soc: qcom: pmic_glink: Fix device access from worker during suspend
    67ff6f7ff6f28 wifi: mac80211: queue frames while off-channel
    137b3756c3200 wifi: mac80211: update outdated comment
    9f0de13b7dea3 wifi: rtw89: cap firmware section_num before parsing
    6b5fb97871bec wifi: rtw89: fw: consider checksum length of security data
    61131f866c8ad iio: adc: ti-ads1100: Fix incorrect reading when datarate changed in single mode
    e8844d82bc6f6 media: meson-ir-tx: Ensure rc_free_device() is called on unbind
    06bb64784c700 media: meson-ir-tx: Simplify and improve using dev_err_probe()
    225a8cd1c8c3f media: meson-ir-tx: Convert to use devm_rc_register_device()
    97e039577cbcc Bluetooth: hci_sync: pause advertising for the scan address update
    c92003e46cd81 alpha: load the MMU context when switch_mm() switches the current task
    26b9820c438db blk-mq: end the request if getting a keyslot fails
    1bd74f856eea7 lib/crypto: mips: Disable Octeon SHA code on little-endian kernels
    13ca299f04726 batman-adv: tt: don't drop local events queued during TVLV update
    02c5b60fd4b64 batman-adv: tt: only update flags for TT events
    4b44181fe598b batman-adv: tt: ignore ROAM flag of received ADD changes
    bbc3742b16d18 batman-adv: tt: send ROAM_ADV on each roamed back client
    045c0ff38474c batman-adv: tt: clear ROAM flag when re-adding a pending local client
    20a6d118a662e batman-adv: tt: only transmit local ROAM flag together with DEL
    54f1e9545f64a batman-adv: stop originator purge worker before freeing TT
    d6109a7ae30d8 batman-adv: tpmeter: fix u32 truncation of reported bytes
    94bac24b04a89 batman-adv: Close OGM aggregation before transmission
    33dfc4ba05ce7 batman-adv: Limit number of aggregated packets directly
    53a4a20124015 crypto: algif_skcipher - rewind rounded output bytes
    033a1e4f56c29 powerpc/bpf: fix buffer overflow in JIT for large BPF programs
    dd6cae2c90584 udf: Make sure there's enough space for LVID implementation use field
    44ec27ecff65d udf: Avoid invalid LVID used on mount
    c01e5bd5a6ad6 iommu/amd: Force device table to maximum size
    c0ee298e90e82 f2fs: allow pinning empty compressed files
    7000891d025ba f2fs: force out-place update for all writes on compressed file
    b1c5d64a0f668 genirq/kexec: Do not take the bus lock of an interrupt chip on the crash path
    c0849369a0c71 perf cs-etm: fix a compilation issue in cs_etm_decoder__set_tid()
    97313de58cfd8 ata: libata-scsi: reject data-in commands with a data-out buffer
    b6ebfbdf543c2 can: raw, isotp: copy socket options outside of lock_sock()
    7447a5bfa71c9 mm/damon/core: move static variable last_nr_regions to damon_ctx
    84fda30c3ba3d vxlan: Stop rejecting dynamic FDB entries with a nexthop ID
    999ffb0632de6 powerpc/pseries/iommu: Restore CONFIG_IOMMU_API dependency
    b604427257498 microblaze: restore the ABI argument home area below pt_regs (PTO)
    c1fafdf7ca618 arm64: sdei: Preserve the interrupted context's exception registers
    5514b9e5743ad arm64: sdei: Run the event handler on the kernel vectors
    595c6d7d3cf3c ceph: clamp the inline data length in ceph_fill_inline_data()
    af23b302ffe57 can: protect the receive lists with a per-device lock
    de3e876a2081b can: replace ARPHRD_CAN type checks with can_get_ml_priv()
    d322b56551bc7 ata: libata-pmp: disable the SEMB port on Marvell 88SM9705
    aeaa2aaeb84ef x86/boot: Fix off-by-one error in sme_clear_pgd()
    56dddd2c024dd arm64: kexec_file: Fix elf_headers memory leak in retry loop
    2e1f2c2e75bf7 iommu/amd: Skip non-IVMD entries when parsing IVRS memory definitions
    fb2ffcaeb78cb x86/nmi: Ignore negative NMI handler durations
    f051bd8d80284 perf/core: Don't send SIGTRAP after exec removed the event
    00619bd6f64b0 nvmet: bound the traddr and trsvcid configfs writes
    03e6bcf49a504 MIPS: sgi-ip32: Leave MACE PCI control alone in config accesses
    067ffe8440697 MIPS: sgi-ip32: Mask MACE PCI interrupts in CRIME only
    763004a45e316 MIPS: mm: Fix the cache error vector jump for XKPHYS kernels
    82c92d7772d58 udf: don't use eloc after the end of the unallocated space table
    8321a49232358 udf: fix preallocation discarding before an empty allocation extent
    3ed23daf54595 udf: check the unallocated space table when it is loaded
    ed79c0538e1e4 udf: don't let the extent type hide an exhausted free-space table extent
    50fc6899f1d66 drm/etnaviv: Flush the tile status cache through both the PE and BLT
    8a518090d06da net: ethernet: ti: am65-cpsw-nuss: Enable timestamping of unicast PTP packets
    449c7cb63175f net: count last skb of each sk_backlog pass in __release_sock()
    a16adc69aa7a6 net/smc: don't spin in smc_rx_recvmsg() while a pipe holds spliced data
    401e65a425ffc ext2: preserve IOMAP_F_DIRTY for extending direct writes
    812873e093ab6 ALSA: usx2y: Guard the playback copy
    0fd6e89b6f1f1 ALSA: usx2y: Require a buffer of two URBs
    9caf28f7a675d ALSA: caiaq: free the EP4 URB when input setup fails
    ed4d8c52b322e ALSA: line6: Reject capture buffers smaller than two packets
    669477e0c7584 ALSA: usx2y: Refuse a retried DSP load after a failure
    8d2cca2909057 ALSA: bcd2000: Fix use-after-free of MIDI URBs on file close
    9802a09dd3f86 ALSA: cs46xx: Handle SCB creation failures before dereferencing
    ea8c65be22ea5 ALSA: hda/realtek: Enable bass speakers on Alienware m17 R3
    0761923862fb8 ALSA: ump: Fix dropped data bytes at UMP System message conversion
    4d81a0a292953 drm/nouveau/nvkm: clear use.enabled when subdev init fails
    aa38ce732fcf4 nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for KIOXIA XG10d
    bfcefa665475d arm64: mm: validate /dev/mem mmap ranges without overflow
    b58fda1c5f04d nvmet: don't return memory contents beyond valid data when reading ANA log page
    8d6ea1f633055 drm/amdgpu: don't drop the gang dependency fence twice
    fd504de3f482f drm/amdgpu: Only enable HDMI audio if display supports it
    1ef3c576f5529 drm/amdgpu: Fix duplicate dependency fence releases
    c6b6fff80c98b drm/amd/display: Don't select zero V_TOTAL_MIN/MAX on seamless boot
    ce411b0e7ca0f drm/amd/display: Avoid closing unowned DDC pins
    f1934344577e6 drm/amdgpu: publish IH enabled before PSP programs IH_RB_CNTL
    895c70a32cc38 drm/amdgpu: clear RB_OVERFLOW bit when enabling interrupts for navi10_ih
    4ec2fa9f4e096 drm/amdgpu: keep the CS user fence BO in GTT
    c60f89396ccd7 drm/amdgpu: parse CS IBs at the BO offset their VA mapping starts at
    b465cec8c8de5 mptcp: do not use Fast Open on MP_JOIN subflows
    93c181f2d0e08 net: reject a negative TCP header offset in qdisc_pkt_len_segs_init()
    4697611292458 net/sched: clamp skb->queue_mapping before indexing the tx queue
    cd813c50c9d5b ipv6: fix device binding after failed datagram connect
    07067f250a267 mm/ksm: reset the unstable trees of all nodes
    119bb87a630d2 mm: fix unmap_mapping_range() beyond 4 GiB on 32-bit
    87e71f7808952 mm/mmu_notifier: set ->mm only after mmgrab()
    28aa2e9f4ab62 mm/mmu_gather: fix flushing ranges with 4 GiB or larger
    6e97f285bc3f9 mm/gup: check for overflow when converting nr_pages to bytes in GUP-fast
    32717a0763b21 mm/gup: fix out-of-bounds write for nr_pages == 0 in GUP-fast
    81c273c3f855d can: peak_usb: pcan_usb_fd_decode_buf(): accept short uCAN end-of-list records
    5715bdda4e192 can: dev: can_fill_info(): don't wake up controller if interface is down
    e3185f6cc6390 can: proc: skip stats calculation after reset in can_stat_update()
    5ba608c0f5ae6 can: proc: reset pkg_stats atomics individually
    c3bc4eacb4c34 can: isotp: check the return values of can_rx_register() in isotp_bind()
    6208aa6094a10 can: dev: can_put_echo_skb(): free skb on invalid echo index
    fd694b29503e9 can: isotp: check the frame type, not just the length
    47d8d3c507e0c xfs: fix recovery of partial attr removals
    d892672cb91a8 xfs: clamp the pNFS layout range to the maximum file size
    ade881e5fd44b xfs: cap the block count of xfs_iomap_write_direct() at one extent
    8fe6dbadbdb48 xfs: clamp a pNFS LAYOUTCOMMIT extent before computing its end
    12fc4f754c4ca xfs: mark the inode preallocated for pNFS write layouts past EOF
    a7ce8d4be59e3 blk-iocost: account flush sequence latency only once
    19976befd1f5c xfs: fix wrong compat fields in xfs_ioctl32_bstat_copyin()
    9738d10387cd6 block: Return the soft block size for compat BLKBSZGET
    579e6bce7f83a inotify: do not coalesce rename events
    84856994037a1 vduse: fix VA/PA confusion in the coherent page fault path
    da6dc4866a52c drm/bridge: nwl-dsi: Limit LCDIF specific sync override
    b75fa77aa1587 drm/bridge: nwl-dsi: Cleanup endpoint mux control selection
    e2207e39fbfce vdpa/snet: Don't discard the DPU error in snet_send_ctrl_msg()
    d16eda7b2832d iommu/virtio: Reset device before deleting virtqueues on probe failure
    706fb83f29428 net/sched: sch_qfq: prevent aggregate self-replacement
    0c9778449bb8b xfs: fix temporary cursor leak in btree shift corruption paths
    5c3f1f070478f x86/init: Initialize wall clock in get_rtc_noop()
    83ffb1dda5dc2 ocfs2: wait for filecheck kobject release after a failed add
    ed62362be4da1 ocfs2/cluster: unlink socket containers before releasing resources
    53d34ac869849 ocfs2: stop recovery before shutting down local allocators
    e3c7c28a73ad0 ocfs2/dlm: serialize migration MLE cleanup on failure
    89f0674a7718c ocfs2: keep locking_state within the cluster connection lifetime
    7eb287241cb89 fat: hold truncate_lock in fat_write_failed()
    32af6e623796b ocfs2: do not read the entry array of an empty xattr block
    b813e2771f1a5 ocfs2: do not index before the entry array when dividing an empty bucket
    2146debe33d00 ocfs2: do not read the entry array of an empty xattr bucket
    f3e86037f2ac3 ocfs2: find the xattr entry again after converting a block to a bucket
    10976cdcd6107 ocfs2: find the xattr entry again after defragmenting a bucket
    7b1579eee9e75 openrisc: export __mulsi3 for modules
    16062b71048d8 mm: memcontrol: fix NULL pointer deref and UAF from high_work_func() on dying memcg
    e80b056f5a95e mm/migrate: untag addresses when querying page nodes
    21f2f55bd40f2 mm: make swapoff interruptible when unusing mms/shmem
    5d1cef68112ba mm/ksm: keep soft-dirty when merging a page
    a9bfda4871d64 mm/hugetlb: fix mremap move length truncation
    a2aaaa6d8e60f ASoC: qcom: q6apm: Guard callbacks until probe data is ready
    9ee80a31c4185 Bluetooth: hci_sync: re-enable legacy advertising on resume
    87bd6507186c6 KVM: x86: Unconditionally reset MMU context when emulating INIT
    d358a3e5b7d11 KVM: x86/mmu: Cap number of parent PTEs per SP at 1000 (the arbitrary rmap limit)
    78c9a691e11de KVM: nVMX: Process each host MSR entry at most once when unwinding failed VM-Entry
    e74913838f4b9 KVM: x86: Conditionally resched when restarting REP string emulation
    0b869cd9fef56 KVM: x86/mmu: Conditionally resched when retrying gPTE walk on A/D update failure
    1536e4cf958fd hwmon: (aquacomputer_d5next) Avoid truncating scaled sensor readings
    cd409c63a9506 hwmon: (coretemp) Check for NULL platform device in hotplug callbacks
    f70491920a1a1 hwmon: (pmbus) Fix return value check from thermal zone registration
    12d12cebaa017 hwmon: (pmbus) Release devres allocated memory after devm_thermal_of_zone_register error
    d61429651e0c4 hwmon: (pmbus/q54sj108a2) Add missing NULL pointer check
    d112d6e815ca4 hwmon: (peci/dimmtemp) Fix devres leak and UAF on concurrent unbind
    b408cd91c8317 hwmon: (nct6683) Fix incorrect struct cast in show_pwm() and store_pwm()
    0783b1fd85be4 hwmon: (lm87) Fix drvdata type confusion in vrm_show() and vrm_store()
    c53280e6870b1 hwmon: (hp-wmi-sensors) Fix unbounded loops in scale_numeric_sensor()
    1a8b6ab9ca4de hwmon: (hp-wmi-sensors) Avoid global struct mutation
    09740ad133320 hwmon: (asus_wmi_sensors) Avoid global struct mutation
    b92cd68fb2e1f hwmon: (aquacomputer_d5next) Check maxcollection when probing AQUAERO devices
    6ffa5658eeddf hwmon: (corsair-cpro) Cache fan target only after a successful command
    594bbaa6d2eb3 veth: keep carrier off when resizing channels with a down peer
    30dd49251ec49 vringh: reject empty / undersized indirect descriptor tables
    75b77789e89ee vringh: bound top-level re-entry into indirect tables
    9e13e8eac7913 vhost-vdpa: fix pinned page leak in vhost_vdpa_pa_map() error path
    a24de32a63d3f drm/v3d: Initialize timedout_batches when running a CSD job
    9e6bd2b08df46 ext2: preserve completed DIO bytes when buffered fallback fails
    1b995b2ac9d8a mm/filemap: don't lose a folio lock wakeup to a signal
    7da9895d3b6c8 mm/memfd: make f_pos accesses atomic
    60454f64ab304 mm/mglru: don't use stack pointers when walking PUD and PMD tables
    9f7764dedab46 mm/shmem: fix truncation of files containing only swapin-error markers
    96ab17618c875 mm/shmem: discard whole new large folios on fallocate rollback
    4a1c8a9704651 mm/shmem: preserve data in clean folios when splitting fails
    65c71c823b8ce mm/shmem: stop retrying folios that cannot be split
    5ae51009a5a01 tmpfs: preserve explicitly disabled quota limits
    473c522e8230a tmpfs: keep the quota soft limits of an unused id
    580e7e86e1309 mm/mempolicy: charge shared policy nodes
    95d5a1e0cb15d ksmbd: grant a POSIX ACL group entry only to the group's members
    be8ef80bbdb91 net: atl1c: drop oversized RX frames instead of panicking
    d475d5e19d67c drm/i915/gem: Reset err for each fence entry
    bb6f4069b436b ksmbd: require DELETE access for delete-on-close opens
    2caaca53a181b bpf: Fix skb_pull() BUG in __bpf_redirect_neigh()
    8fb646220d483 ALSA: hwdep: Serialize DSP load requests
    61362cfa989db ALSA: usx2y: Initialize idle URBs before submitting streams
    ba9a21ab9a6bf ALSA: us122l: Fix NULL dereference at hwdep open and release
    10dfcb5f0f989 ALSA: us122l: Add missing NULL check in usb_stream_hwdep_mmap()
    344a998475ef9 drm/loongson: Handle buffer mapping failures when clearing a BO
    683aa6e8d8dfd drm/loongson: Fix double free on BO initialization failure
    33f95d3dacd17 drm/loongson: Fix framebuffer selection in async cursor updates
    35999afd3f5af scsi: target: tcmu: Fix divide-by-zero in data_pages_per_blk store
    a5ebdf5b5a210 scsi: target: Verify the iSCSI ISID is null-terminated
    6b656f642bcbf scsi: bsg: Report synchronous data copyback failures
    f56c6e48673e3 btrfs: sysfs: restore NOFS context on early return in btrfs_sysfs_add_block_group_type()
    25357a42cabb4 sctp: account for chunk padding in sctp_init_cause()
    0b4ff12883dde drm/vc4: hdmi: enable scrambling before the TMDS clock starts
    7ef54a0b4b91e drm/vc4: hdmi: always cancel the scrambling work synchronously
    6cf361f77b4b3 ipv6: raw: fix use-after-free in rawv6_send_hdrinc()
    b85831846efb5 net: jme: keep RX MAC clock enabled for WoL
    396658b1b15c4 batman-adv: fix skb leak when hard_iface is being released
    66a16179c47ea batman-adv: dat: initialize orig_node of unfilled candidate slots
    528cca4452d4a 9p: don't decrement a server-owned zero nlink
    5574c6dbf2425 9p/xen: validate the response size from the backend
    e272a7cde2f8e scsi: aic7xxx: Use default settings on the SGI O2 onboard controllers
    261f8430f7bfc wifi: mac80211: reinstate IEEE80211_TX_CTL_AMPDU flag in ieee80211_tx_prep_agg()
    5dc3cdaee6c6c drm/vc4: Publish the output fence outside of job_lock
    51c2e4ba3f931 wifi: cfg80211: fix out-of-bounds read in valid_rule()
    e4deeded5cd41 wifi: rsi: Skip TX aggregation setup for non-QoS frames
    af40bd9aa14a2 wifi: mac80211: reload TDLS header pointer after skb_linearize()
    d07a8465cd50a drm/drm_crtc: ensure dma_fence_ops remain valid during device unbind
    505e5d5bf1248 xfrm: espintcp: reorder operations within espintcp_init_sk
    54bfe04a3c0a9 xfrm: interface: validate the IP header on xmit
    20257ac733d86 9p: fix caches_show() out-of-bounds write
    de316ee7344b8 9p/xen: fix refcount leak in p9_xen_response() on wrong tag
    42eef160f8249 9p/trans_virtio: reject mount tags longer than NAME_MAX at probe
    de8314052f753 xfrm: retry inexact policy lookup after node reinsertion
    32e8908882a50 tg3: Invert restart quirk logic to restrict SNP power-down bypass
    fde3829d270cd ipmr: drop packets with unknown ingress VIF
    6ffc21a70e2ed posix-timers: Accept NULL clock_getres() output in stubs
    b48196d9ec5b8 scsi: handle out-of-range SG_SET_TIMEOUT values
    a59c6ed53ffcc scsi: ufs: bsg: Reject UIC commands with a non-zero result byte
    c38969789590a scsi: ufs: bsg: Validate request_len before accessing request
    061c94c40c21a f2fs: don't use truncate_inode_pages_final() on live inodes
    544f2976ad192 gpio: pca953x: Preserve wakeup accounting on parent IRQ failure
    4139e84bea831 rds: fix out-of-bounds conn_path walks via handshake exthdrs
    c7eae95a197b7 tracing: Add the bucket size to expr_field_str()
    68f3839411193 Bluetooth: selftest: Pin module for selftest debugfs file operations
    7aa075f5576ab mfd: ab8500: Fix child device leaks on probe failure
    5bab3beacb28f smb: client: fix OOB read in the SMB_FIND_FILE_UNIX name scan
    17dbeb34fa4d0 mm/memcontrol: fix data-race on reading jiffies_64
    3dad2a9c46753 NFSv4/pnfs: Free the netid when draining a data-server address list
    38c433a0ec83a media: mediatek: jpeg: Avoid context access after job finish
    2ff4522baa9b7 iio: pressure: dps310: fix CFG_REG bit definitions
    466bcaaf30d0a hwmon: (lm70) Fix rounding of negative temperatures
    a7702fd687aa8 media: adv748x: Fix endpoint reference leaks on probe failure
    f116e45974630 media: require two-byte Cypress type 04 records
    b3f2949c80911 efi/libstub: arm64: Don't use the platform register x18
    639dd04c5c8e8 media: uvcvideo: Force UVC version for Avermedia GC515
    b58adabc7233a media: uvcvideo: Add autosuspend quirk for AVerMedia Live Gamer HD 2
    1c66637e07265 pwm: tiehrpwm: Clear period on disable to allow reconfiguration
    fc3779e2eb7f7 spi: bcm-qspi: reject oversized dummy bytes in mspi exec_mem_op
    b55a8a037bed0 jbd2: don't advance j_fc_off before the buffer is recorded
    2be336707e13b wifi: mt76: mt792x: fix negative errno truncation in offload capability
    f9def674193e7 s390/vmcp: Initialize full session info to zero
    6c7ec305c8c49 nfsd: fix NULL dereference in nfsd4_free_layout_stateid()
    576b0fe7ad66d net: bgmac: enable interrupts only after NAPI is ready
    02def76d9efdd mtd: rawnand: ndfc: use devm_platform_ioremap_resource()
    b7c9f632df869 mtd: rawnand: ndfc: fix gcc uninitialized var
    d85229bfb82d4 mtd: rawnand: ndfc: add CONFIG_OF dependency
    5d13586b018ba mtd: rawnand: ndfc: use ioread32be/iowrite32be and allow COMPILE_TEST
    1297309848ef1 xfs: always report scrub errors in tracepoints
    a38a762bf95d1 mm/damon/core: remove unreachable damos charge_{target,addr}_from
    7d0574bb58fcf mm/damon/core: filter out damos address filter-split failed region
    ceb38f33d05b2 mm/damon/core: skip applying scheme if region split for quota fails
    ff3527bd35030 raid6: add missing vzeroupper to AVX2 code
    7a336f8218dbe smb: client: reject FIND data areas that run past the received response
    3619d3f206ae6 xfs: bound da-node entry count against the correct geometry
    c0fe7cd6bcd1e xfs: reject absurdly large xattr value lengths in xchk_xattr_actor
    4432d5c1528f0 xfs: rescan the AGs if incore delalloc counter is negative
    705d1ea0123db xfs: fix buffer overflow in corrupt inline attr structure
    89d5b6d4127a0 xfs: allow softlimit with no hardlimit in quota scrub
    7471690013003 vxlan: Remove generic .ndo_get_stats64
    1e65893bbc0ef net: core: Implement dstats-type stats collections
    9d337d2e325af net: get stats64 if device if driver is configured
    cd320aa1731f5 pppoe: delete session hash entries by pointer match
    9404c38f8fd11 writeback: keep cleanup_offline_cgwb()'s scan out of syncs
    e7cbd1a5a4565 ACPI: CPPC: Accept requests to retain immutable autonomous selection
    2a3cc60b2967f ACPI: CPPC: Propagate errors from cross-CPU FFH calls
    de2295ca3bd51 ACPI: CPPC: Validate FFH register fields before hardware access
    829ac3838afbf wifi: rtw88: TX report with long timeout for non-PCIE devices
    1119ae66230e4 raid6: add missing vzeroupper to AVX-512 code
    c654d4c46a82b xor: add missing vzeroupper to AVX code
    054901c3a5c0c fsverity: Explicitly require FMODE_READ to retrieve hashes
    f248bb5d5ff92 io_uring/rsrc: hold uring_lock across index-alloc put_user
    f102794ec3e88 io_uring/poll: don't poll a writer for urgent data
    e03df20256a78 io_uring/poll: don't poll a writer for a read side hangup
    f206ca81adf22 io_uring/poll: cancel all matching requests in one pass
    58829d86cf3ca io_uring/sqpoll: don't set IO_SQ_THREAD_SHOULD_STOP on thread exit
    c41de83f67f2d io_uring/sqpoll: don't attach to a thread that is canceling
    f2219bb2f4027 io_uring/cancel: drop sqd->lock while SQPOLL waits
    dee3c364ddf67 net: free_netdev: exit earlier if dummy
    074fe99ae4548 mlxsw: Initialize register query payloads
    44a3caddc5534 PCI: Skip Target Speed quirk on clamped ports with no link
    abb28e7908b15 hwmon: (coretemp) Fix handling of isolated SMT siblings
    b568509ac80da serial: amba-pl011: keep transmitter enabled when disabling RS485
    78364d72959d3 ksmbd: look up stream size by exact xattr name
    61790fb05f9b7 HID: prodikeys: validate fixed-format MIDI reports
    8b00c583ef983 HID: hid-prodikeys: remove struct pk_device
    95150eecb21e6 KVM: x86: Clear hardware HLT state when userspace makes a vCPU not-halted
    08cb539fdd19e KVM: nSVM: Reject KVM_SET_NESTED_STATE if L1 has EFER.LMA=1 && EFER.LME=0
    c464f488241da rxrpc: Fix return in rxrpc_recvmsg_data() for service calls
    ba9e41dd82b5f afs: Fix afs to abort the rxrpc call on send error
    f3cb478d231ca NFSD: Map flex file layout IDs through the request's user namespace
    ca38592af9a53 NFSD: Complete a cld upcall when copying its reply fails
    23961f907e16d NFSD: Complete a cld upcall when the daemon closes the pipe
    b2a051f04fb49 NFSD: Move the cld upcall message out of the caller's stack frame
    a01a30650eaf2 nfsd: don't offer flexfiles layouts when NFSv3 isn't being served
    4232b03065752 NFSv4/flexfiles: fail I/O to the data server once a lock is lost
    06fb617e029fe nfs: convert to using new filelock helpers
    c89e3605e9d3d smb: client: bound POSIX lock data area by response length
    f79519c21e0f5 NFSv4/pnfs: bound the CB_NOTIFY_DEVICEID array count before allocating
    1c43eee6a22da xfs: improve dirent bounds checking in scrub and repair
    d4a0973e1e3da xfs: check for buffer overruns when examining local/remote xattr entries
    cb6df4e56561f smb: client: validate SMB1 EA list bounds before parsing
    44804c3829861 smb: client: fix OOB read of the resume name sent in TRANS2_FIND_NEXT2
    84e2e9e1167ea smb: server: size directory name conversion buffer correctly
    9aaf87d1c5a58 xfs: fix buffer overruns in xfs_ioc_attr_list
    2e8630114a297 smb: client: hold server info until cifsd exits
    909bc56471f03 Bluetooth: L2CAP: Ignore connection responses with wrong ident
    db4a4ce799c3a Bluetooth: L2CAP: Only accept connection responses to outstanding requests
    8174e111d6d14 Bluetooth: L2CAP: Reject signalling responses in invalid states
    e2ab52b61e798 nvmet-rdma: fix out-of-bounds write in nvmet_rdma_map_sgl_inline()
    052a62de6e467 net: limit priority VLAN untag depth
    7219ab069818c backing-file: always end a queued write
    210cb53b0365b ALSA: x86: hdmi: fix chmap array missing terminator entry
    b878e2b7445a2 rxrpc: Fix update of call->tx_pending without holding lock
    ba80cf4a8baa5 smb: client: validate the data area in SMB2_read()
    490193222445e apparmor: on failed load ensure profile files are removed before parent
    155d6ed5b6d2b ocfs2: read the xattr entry hash before defragmenting the bucket
    a9399228bbc87 mtd: rawnand: pl353: Fix debug prints
    d3716bfa069f7 wifi: brcmfmac: map msgbuf RX packet IDs bidirectional
    f06b161110384 ALSA: hda/realtek: Fix audio after Windows reboot on ASUS Q423SA
    7b2e9b808ec4a init/bootconfig: pass init arguments in documented order
    bb869e3a742d8 fs: skip copy_file_range write limits when there is no data
    bf8d84f78fb8e splice: avoid stale f_pos writeback on error
    243f73973d286 aio: fix NULL deref when a fault races ring truncation
    1d0514f58613e apparmor: remove fs entries created by a failed policy load
    a5613e956e032 tcp: fix reordering addition overflow in MTU probing
    fe11c2ef56767 net/packet: check TX_RING fragments before memory accounting
    d8bc7adff2869 apparmor: fix refcount leak in aa_get_newest_profile()
    08c28d356eb10 tcp: check congestion control restriction first
    4cb4db33ccea2 blk-iocost: abort weight transfer on invalid donation weights
    f49d140326bc3 mount: refuse setns() with a shared fs_struct again
    d83b59b4f40fc fsverity: Be more careful with return value of ->get_verity_descriptor()
    5073e10eb2bdc kgdb: Fix buffer overflow in the qRcmd packet handler
    bdbcd426cedab kgdb: Fix buffer overflow in the 'M' and 'X' packet handlers
    17e89acda5850 kgdb: Fix buffer overflow in the 'm' packet handler
    bfac75f0339b7 nvmet: Free the old negotiation state when restarting authentication
    d761553e52e2a nvmet: Finish the blk plug when integrity allocation fails
    f5e4a58a9ff7a nvmet-fc: Tear down the association when the admin queue allocation fails
    bb1fec7acd3cb nvmet-auth: fix error handling on CHALLENGE failure
    d4b53489bcb74 nvmet-fc: only send read data for successful commands
    2409f47284ff7 nvmet-rdma: reject short connection requests
    3ca238522d9d7 ppp: fix stale pointer access after pskb_may_pull in ppp_ccp_peek
    c5995b213036d ASoC: hdac_hda: Keep runtime PM state in sync across codec remove/probe
    7112dbc55d46a ntfs3: fix mapping pairs bounds check for alignment
    986ec1c317d15 fs/ntfs3: bound DeleteAttribute asize against rec->used in do_action
    becddb2e2b856 fs/ntfs3: bound CreateAttribute asize against record_size in do_action
    b157822864a39 net: hisilicon: hisi_femac: Stop the receiver before releasing the RX ring
    a8ba54055731a macvlan: fix passthru promiscuity accounting while down
    fed8f95c6ecca drm/amdkfd: evict the queues only once for CRIU PROCESS_INFO
    7f51881b0bb6a drm/amdkfd: validate SRAT subtables before parsing
    436c89a46b451 drm/amd/display: take a runtime PM reference only when a CRTC turns on
    5d4b0896f954d cpufreq: stats: Fix potential out-of-bounds access in deferred reset
    79eff2bf7bd40 LoongArch: Fix perf hardware breakpoint failure via installation
    44346dd182cfa LoongArch: Only send SIGTRAP signal if necessary in do_watch()
    11d8fb6c8ffbf LoongArch: Fix architectural naming typo for CSR_FWPS_SKIP
    f2c3cf6c6ea44 LoongArch: Fix bitmask corruption in update_bp_registers()
    653ec7722a71f LoongArch: Remove redundant call in update_bp_registers()
    6744cee394142 LoongArch: Use pa_to_nid()/nid_to_addrbase() rather than hard-code
    16a05a17d4ec4 ASoC: hdac_hda: Balance the runtime PM disable in codec remove
    c9f6ca20d2cf7 ixgbe: reserve TX timestamp after skb preparation
    ecf162478713c ALSA: hda: Reject codec reset on ASoC (ext_ops) buses
    2e9d353801f64 loop: check for read-write open mode on LOOP_SET_STATUS in lo_compat_ioctl()
    b2521918521c6 xsk: restore UMEM flags after failed pool assignment
    fd447cac40c4c tcp: limit tcp_tso_rtt_log to a valid shift count
    f5f4abdbea54f dt-bindings: clock: ma35d1: Document the missing crystal inputs
    fc4eb478ad937 ipmr: fully initialize the synthetic IP header in ipmr_get_route()
    e7d2c477cffbf bonding: fix out-of-bounds read of arp_ip_target
    eb13f958159f4 net: usb: pegasus: check rx pkt_len against the received length
    39be15d0c1463 ASoC: qcom: qdsp6: q6afe: fix clk vote response type mismatch
    b69c4acf01c46 ceph: validate encoded xattr name lengths
    44abd92f5f879 ceph: bound name skips in ceph_mdsmap_decode() by the message end
    cff53880d9513 ceph: validate fscrypt auth blob length
    952e68dd4e76c ceph: don't fail write_begin with -EAGAIN after flushing old snapc
    1249c83d8c261 ceph: clamp MDS reply result code to the errno range
    6e1de78661794 libceph: fix out-of-bounds reads from repeated CRUSH bucket entries
    254214600efb0 ceph: fix 32-bit overflow in readdir reply count check
    619eddf8a5e4e ceph: Fix mds session leak in __open_export_target_session()
    d2a4bb3820169 ceph: Fix xattr buffer leak in __send_cap()
    dc59983d1a4c8 ceph: fix integer overflow in the snap trace bounds check
    8edc65bd79aeb libceph: reject an initial monmap with no monitors
    88ceddba900a9 libceph: reject mismatched CRUSH weight-set sizes
    6cc35e1c15d17 libceph: Fix multiple unsafe decodes in ceph_oloc_decode()
    e2ee7eb32de39 libceph: Fix unsafe decode in ceph_redirect_decode()
    62ebf5eaebf22 libceph: only set read_from_replica on read requests
    62912da82e00a ceph: require the dentry lease record to cover struct ceph_mds_reply_lease
    a2d198f691e6a ceph: reject mdsmaps that claim more than CEPH_MAX_MDS ranks
    dd60dde0feaa5 ceph: fix out-of-bounds read in ceph_netfs_issue_op_inline()
    cf6933757f7ae ceph: avoid pending truncate during nonblocking cap acquire
    1ea13eea4a48f time/namespace: Fix overflow when converting absolute deadlines
    a27ba0f71ae97 timers/itimer: Keep a nonzero value at CPU timer expiry
    cf37254ec2543 fbdev: atmel_lcdfb: fix list_first_entry() on possibly empty modelist in probe
    355ddf1882b6d mm: multi-gen LRU: fix NULL lruvec->pgdat deref with memcg disabled on cmdline
    fd4d112f27c0e riscv: mm: exclude invalid THP PMDs from page table check
    2c7352110fd43 mm/madvise: add cond_resched() in THP branch of madvise_cold_or_pageout_pte_range()
    50460b405a57e ocfs2/cluster: remove zero-address nodes from IP tree on teardown
    984a220005697 ocfs2: snapshot the dentry name while tracing file release
    d4f7ac8e8ffa3 compat: avoid double rounding in times()
    75a68ffa50c03 scsi: ufs: core: Remove an always-false WARN_ONCE()
    6f3a770275640 scsi: libiscsi_tcp: Prevent R2T range check overflow
    cbe8f8d68a907 scsi: ufs: core: Clear stale UIC result byte before peer DME retries
    a7b428766a3e5 scsi: ufs: bsg: Clear the reply buffer before use
    c161498d36e5f scsi: ufs: bsg: Complete the job on error
    ffd2025aa0544 veth: fix stale peer max_mtu on XDP program replacement
    1f60c3bde8f27 cgroup: don't kill migrated processes through their exiting threads
    b0067a1703199 timekeeping: Update offsets on sequence counter retry in ktime_get_update_offsets_now()
    5ca4fd63b7adb posix-cpu-timers: Fix pid refcount leak in do_cpu_nanosleep() signal path
    d5ab688a93cb3 spi: zynq-qspi: fix address buffer corruption and support 4-byte address
    f1546cbcc66fa i2c: mt7621: fix copying uninitialized kernel stack with reduced page_len
    ea0fbd5d0d0f5 ASoC: tlv320aic32x4: Prevent division by zero in divider callbacks
    da5b1f467e21b parisc: eisa_enumerator: Fix out-of-bounds reads of the EEPROM buffer
    1d62a4bd9ca37 tpm: fix zero-length read discarding the pending response
    023113932477a tpm: tpm_nsc: stop using the cleanup callback as dev.release
    773350afb14c3 tpm: tpm_nsc: fix NULL pointer dereference on init failure
    c4e5888e79628 i2c: designware: queue only one read command for block reads
    390e4fb6353ad i2c: acpi: Fix adapter reference leak in i2c_acpi_new_device_by_fwnode()
    20fef6cd188b1 ucount: take the rlimit reference before checking the limit
    48e427501a655 exportfs: Release the get_name() directory file synchronously
    8daaf9b435239 tipc: fix broadcast sender hang on last acker departure
    c8391d2e89b80 net: wwan: iosm: validate msg_head before indexing msg_ring
    224b6699bd131 nvmet: take subsys->lock while force-reconnecting in nvmet_subsys_attr_qid_max_store()
    2de0f1ddef224 sh: maple: Use the matching IRQ cookie when invoking free_irq()
    ec53f2a4561fd writeback: clear old wb dirty state after inode switches
    913e42c7666f7 writeback: reset dirtied_when when switching wbs
    8b0fb577174dc Documentation: hyperv: Update documentation for sending VMBus packets
    12b7f67a5e588 ocfs2/cluster: initialize heartbeat regions before publishing them
    2f820ba3133a7 ocfs2: deal with legacy signed xattr name hash values
    686dda74d279f ocfs2: use the stored hash when checking xattr bucket collision
    95a127374009e ocfs2: deal with legacy signed dir index name hash values
    1e23c37bfc56b ocfs2: reserve value tree metadata when moving an xattr into the inode
    c877e33cc6577 ocfs2: reserve metadata for a new xattr block and its value tree
    58563bacdef31 alpha: determine tininess after rounding in the FP emulation
    abc850f1a205e net/smc: queue the copied chunk when smc_tx_sendmsg() faults
    68510f02a72bc net: unix: reject negative max_dgram_qlen values
    6a847c72dca79 net/rds: ib: don't enable IRQs in rds_ib_conn_free()
    750383bfe58c5 fbdev: bitblit: Fix glyph clipping when fbcon pans
    c73dfcd44b48b ipv6: do not restart DAD for a dead ifaddr
    53adaeb51c3ff ipv6: initialize temporary ifaddr before publication
    6b38d86161a2e ipv6: serialize address publication with device teardown
    cbcc4e9a51b55 ipv6: remove ifaddr from hash during ifdown list cleanup
    1bd29b2c2ad5f drm/amd/display: Fix swap in median3() for DSC rate control
    e6a6c23d6634a drm/amdgpu: reject ANONONLY userptrs that span multiple VMAs
    8f2d0b3610fb2 drm/amd/display: don't WARN when removing an unallocated MST payload
    f8410a5a166a4 drm/amdgpu: reset VI ASIC on Apple boards with VRAM at 0
    0b90727e33c46 drm/amdgpu: reset CIK ASIC on Apple boards with VRAM at 0
    7cb113fcd0552 blk-mq: clear stale inactive flag on hctx reuse
    c8086cf6af635 gpio: davinci: Clear interrupt status in every bank on suspend
    763aca38d5492 ALSA: compress: add missing OPEN-state gate to SET_METADATA
    3d449cd11ddee net: gro: don't chain linear parts larger than gso_size into frag_list
    6f5e04e73f60e netdevsim: reject cls_bpf programs bound to another device
    487ff40b919bb cgroup: fix cgroup.kill for exited thread group leader
    2638627f2c894 hwmon: (sht3x) Return the consumed count for heater writes
    d47900ff6173a platform/x86/amd/pmc: Fix RTC reference leak in amd_pmc_verify_czn_rtc()
    b34d4134e0b48 rtc: cmos: Disable ACPI RTC event before handling it
    aeca355ef83dd f2fs: fix submit accounting for IPU writeback
    8ec81bc7a843d f2fs: flush SIT journal during filesystem resize
    bbc829f4f9886 netfilter: nf_reject: initialize IPCB at inet ingress
    8f01928d0bee1 hwmon: (corsair-cpro) Make wait_input_report_lock IRQ safe
    23be7e77cb8a8 ALSA: hda/via: Apply runtime PM workaround for ASUS X55A
    5cb3129c30e0b alpha: do not skip TLB shootdown IPIs for kthread-borrowed mms
    996f82b95720e alpha: do not clear remote MMU contexts in migrate_flush_tlb_page()
    de3a483bd1e7f alpha: invalidate the local context in flush_icache_user_page()
    dc61db41a015c alpha: invalidate the local context in flush_tlb_mm()
    965ff8041405e alpha: fix the local TLB invalidate in the UP flush_tlb_page()
    b456f8b7c7080 alpha: fix the local TLB invalidate in flush_tlb_page()
    b6304897bfdb3 alpha: invalidate the local context in flush_tlb_page()
    12cfa89da074c alpha: only use a targeted tbi() when the target mm is really current
    79c636dffe63a alpha: run check_mmu_context() from finish_arch_post_lock_switch()
    c97972297b3b0 alpha: handle VM_FAULT_HWPOISON in do_page_fault()
    3910d76b520ad power: supply: generic-adc-battery: fix status with no supplier
    a9b7d6f67ef03 ALSA: seq: oss: Skip events until fully initialized
    91247bf98e6cc mptcp: reset msk state on early connect failure
    72f19e8e0ca56 RDS/IB: validate receive fragment completions
    089f24da5e5b5 sctp: hold transport reference across connect wait
    90f2e0e7c21c2 ipv6: defrag: orphan skb before queuing
    c59aeb403f6cc net: skbuff: don't BUG() on a bad csum_start in skb_copy_and_csum_dev()
    6dfaadc47a6ee dax: fix dax_range_compare_iter() to use correct size and address offset
    b17bfa02e55dd dax: Return errors from dax_core_init()
    73811ad1a09bf erofs: use on-disk blkszbits for lz4 max pcluster bound
    15ffb3731c110 spi: amd: validate FIFO usage before executing message
    f1ab07b264cc9 spi: amd: fix len==0 underflow and FIFO overflow
    d54d07ffdf3b3 ASoC: qcom: q6apm: reset the hw pointer with the fragment queue
    bbf6326db27f4 mfd: tps65217: Use devres for IRQ domain and wake teardown
    f1920c4721839 mfd: tps65217: Check return value when masking interrupt sources
    731621d9e660c mfd: tps65217: Fix NULL pointer dereference on IRQ init failure
    320a86166cf32 spi: npcm-fiu: limit UMA data_size to the 16-byte staging buffer
    e88af15b7fe07 KVM: arm64: Turn vcpu->arch.pause into a counter
    0a9eae2b65003 KVM: arm64: Move OUTSIDE_GUEST_MODE publication past context being saved
    c728e5c8f3cc1 efi/libstub: Don't replace an existing LINUX_EFI_MEMRESERVE table
    d1e2ec9dc7f7e spi: jcore: fix divide-by-zero when speed_hz is zero
    88f1420eae12c gfs2: fix the escaped block copy in gfs2_before_commit()
    ad9cd7ef967b3 ALSA: ump: Correct return size of fill_rpn()
    dfb9a901b17c4 irqchip/mchp-eic: Fix clock reference leak in mchp_eic_probe()
    636cdbab89a54 irqchip/gic-v3-its: Don't clamp nvecs to zero when id_bits is 32
    c3c7372d7bafd crypto: qat - initialise state_lock on every path in adf_devmgr_add_dev()
    a07119a622679 cpufreq: schedutil: Serialize sugov_start() against rate limit updates
    7f81ca14df465 Bluetooth: L2CAP: Use default TxWindow for zero socket option
    6918cd1b9dbcc Bluetooth: L2CAP: Reject invalid TxWindow in configuration requests
    37569b4f53a5f Bluetooth: L2CAP: Reject mode changes on connected channels
    d75c2b083d74e Bluetooth: hci_debugfs: Pin module for debugfs file operations
    07a4a4325800e Bluetooth: 6lowpan: Pin module for 6lowpan_control debugfs file
    9281a8f7e6a48 Bluetooth: btusb: Add device ID for Realtek RTL8761BUE (StarTech AV53C1)
    00ff2aeae91f7 ARM: 9491/1: alignment: restore uaccess state on emulation fault
    b12594860efb9 ARM: 9488/1: smp: set current pointer in assembly before jumping into C
    7324d11fb1007 serial: pmac_zilog: push received data to the port that received it
    59071e6652aa2 serial: 8250_lpss: do not touch uninitialized line in ehl_serial_exit()
    a457586335aff platform/x86: hp-bioscfg: NUL-terminate the SPM auth token
    9d8274388ee07 platform/x86: hp-bioscfg: allow clearing current_password
    f170e5bcaee3e platform/x86: hp-bioscfg: return -E2BIG from validate_password_input()
    5af8658ea2f54 platform/x86: hp-bioscfg: fix non-ASCII truncation in hp_get_string_from_buffer()
    b2039a10cf757 platform/x86: hp-bioscfg: fix OOB reads in hp_get_string_from_buffer()
    579f615bd0f7e ALSA: cs46xx: fix unit mismatch in DSP code area bounds check
    527c459eb4c20 lib: decompress_bunzip2: fix integer overflow in run-length decoding
    7127caa6cb32b lib/decompress_bunzip2: fix off-by-one in run-length bounds check
    8df7dfb57ff5a pinctrl: stm32: Fix fwnode reference leak in stm32_gpiolib_register_bank()
    2e4cd3d492510 f2fs: check every cur_*_segno[] entry on readonly images
    a26b62bb57aec f2fs: read i_size once in f2fs_vm_page_mkwrite
    16d83a039d03e sh: intc: Sort the prio and sense lists after filling them
    ef5a8a314d0bd PCI: rockchip-host: Do not attempt 5.0 GT/s retraining
    c719c47ffbe31 nvmet: zns: don't leak stale memory in zone management receive
    9c53aff85435e nvmet: free the bvec on file namespace range errors
    0ca849f565874 nvme-rdma: don't complete a request after a bogus remote invalidation
    29d93cc25328e iomap: don't lose a fiemap iteration error when emitting the last extent
    337e376b7c7a9 clk: qcom: ipq5332: add 24MHz rate for USB UTMI clock
    a99a2b604377f clk: qcom: ipq5018: add 24MHz rate for USB UTMI clock
    5e79aa7cf999f speakup: Fix NULL pointer dereference on VT switch + selection
    df6406bc1ac5a dm-bufio: fix a race leading to an unsigned integer underflow
    e34ec5752ac1b fbdev: sh_mobile_lcdc: check for fb_deferred_io_init() error
    b3b1f1fbf4699 fbdev: smscufx: check for fb_deferred_io_init() error
    49e594079d7e7 fbdev: udlfb: check for fb_deferred_io_init() error
    20bd45d774b79 fbdev: xen-fbfront: check for fb_deferred_io_init() error
    a217c339bca19 fbdev: ssd1307fb: check for fb_deferred_io_init() error
    8f21343615038 platform/x86/intel-uncore-freq: Continue restoring limits on resume
    8e866d71964b8 platform/x86: simatic-ipc: fix platform device leak on registration failure
    de1c1e4194f08 platform/x86: hp-wmi: fix heap OOB read and memory corruption in hp_wmi_perform_query()
    c77454404d519 platform/x86: hp-bioscfg: fix 16-byte heap overflow for empty auth token
    de1f4585e711c mm/damon/core: charge only the part of a region the filter left
    96c426b253ebc mm/shmem: report RCU-tasks quiescent states while undoing a range
    27c0b4fe10495 mm/hugetlb_cgroup: move per-node usage on cgroup reparenting
    cf40022efef9d mm/hugetlb_cgroup: move per-node usage on cross node migration
    eaaa73de5debc mm/page_alloc: do not boost watermarks in kdump capture kernels
    5557428044334 mm/madvise: use folio_trylock() in the cold/pageout PMD split
    52e957543b8f8 mm/damon/sysfs-schemes: read sysfs_filter->addr_range only once
    fe91fe83f2d95 xprtrdma: trim head iovec when the payload arrives via a Write chunk
    dcb6d7c84c71d xprtrdma: prevent disconnect feedback during endpoint teardown
    7fc53fe4fddde mtd: parsers: qcom: fix offset/size overflow on large partitions
    50be713432ec5 btrfs: zoned: fix block group reference leak in btrfs_repair_one_zone()
    bb06db0465cf8 arm64/efi: Clear PTE_WRITE when applying EFI_MEMORY_RO
    e233fc4f76029 dm-snapshot: fix crash if dm_io_client_create fails
    848b3c7f36a20 USB: serial: sierra: fix urb leak on write completion
    f99aa28e8aae9 mailbox: qcom-ipcc: Guard against NULL con_priv in send_data()
    293538e43fac9 usb: typec: ucsi_ccg: Add retry mechanism in ccg_read
    29ee67d384dcf USB: cdc-acm: add VeriFone VX820 device ID
    724829039c3ff vfio/mlx5: Fix boundary check in set_report_output()
    dd88197962a08 RISC-V: KVM: Fix IPI delivery for out-of-order vcpu_id
    b83510f205344 xen-blkfront: Fix IO race during unplug
    e200e98a99a7e slimbus: messaging: fix leaked PM vote on tid allocation failure
    e636e7b82b959 USB: serial: usb_wwan: fix urb leak on disconnect
    ede143cd988db USB: serial: option: add support for ASR 1286:4e3c modem
    2d5fcd6ad11b3 USB: serial: option: add Rolling Wireless RN947R
    ed25ebf99cb9b USB: cdc-acm: fix urb leak on disconnect
    8b5e12139ca89 drm/ttm: return an error when kmapping a BO without pages
    5706fc3df8408 iommu/dma: Catch scatterlist length overflows
    d2910fe96d6c8 xen/pcifront: check that an AER callback exists before calling it
    e628d0b0145c3 soc: fsl: dpio: Free the IRQ before releasing the I/O object
    3410f2493c4be soc: fsl: dpio: Fix cleanup on IRQ registration failure
    ec692d8787dc8 soc: fsl: cpm1: tsa: Fix clock leak in tsa_of_parse_tdms()
    4f6a4856d5cbf xen/gntdev: prevent private mappings from becoming writable
    1ddd3036224a1 clk: imx: Fix clock reference leak in imx_obtain_fixed_clock_hw()
    8c4e15f9ac6fc clk: imx: Fix clock reference leak in imx_get_clk_hw_by_name()
    b5f3e546f52ad mm/nommu: reject wrapping ranges in access_remote_vm()
    87651ed2b269b md: don't hand out the array before md_alloc() has added mddev->kobj
    de1e5704b3d71 ext4: fix out-of-bounds read in ext4_get_group_info()
    90e1d218d7d65 ext4: don't report delalloc data as a hole on indirect-mapped inodes
    6ea4264d66b6b ext4: skip extra isize expansion while unmounting
    8fa085f4bc32d ext4: fix fast commit replay failing on a read-only mount
    71a52b4cf6ca0 fanotify: report names longer than NAME_MAX
    f8392b4ecd9fb PCI/sysfs: Pass the device name length in UTF-16 code units
    62d2dd207c7a5 aoe: pull in the headers each received packet type reads
    5094d957c967a clocksource/drivers/digicolor: Fix clk reference leak on request_irq failure
    ffdb875403cf4 clocksource/drivers/fttmr010: Fix clk reference leak in error paths
    5e225407b994b wifi: mt76: Fix of_node reference leak in mt76_get_rate_power_limits()
    6b73c9f538ad0 wifi: mt76: mt7615: cancel reset work during unregister
    027f0e413bb34 wifi: mt76: fix memory leak in USB TX path
    194d71b4cdeba wifi: mt76: mt792x: fix UAF in SDIO TX path when out of memory
    0024b13d98d21 wifi: mt76: mt7615: do not tear down BSS/STA state for monitor vifs
    5f489efeadc53 wifi: mt76: mt76x02: validate TX-status rate index before mac80211 handoff
    f7db9e3827786 ocfs2: skip uninitialized lockres in ocfs2_mark_lockres_freeing()
    bd5ad94a4e0e8 ocfs2: free replay slots in ocfs2_recovery_exit()
    302d6df5348dd ocfs2: exit recovery thread on mount error path
    50e5ee542ce5a USB: gadgetfs: do not WARN about excessively large memory allocations
    da4ad8207646d fault-inject: fix dentry leak
    f0f75003e138f fat: fix fat_ent_write() for reverting the value
    85487b21e1164 resource: fix lost wakeup when waiting for a muxed region
    9c74c3161dd62 mm/mempolicy: take a cpuset cookie for the interleave node count
    b3c5668a83b21 wifi: brcmsmac: Adjust txpwrindex value in nphy_ipa_rxcal_gaintbl_2GHz
    59cbcdef77670 PCI/AER: Fix memory leak in aer_recover_queue() on kfifo buffer overflow
    cfdfc14f1a5aa dlm: fix send buffer backpressure handling
    f606246941882 floppy: return the drive state flags from the 32-bit FDGETDRVSTAT
    0e086dfdc426d floppy: don't store a stack buffer in timeout_message
    89a4515a67fb1 svcrdma: Grant credits from the clamped sc_max_requests
    328ffcff7aa2f perf: xgene: initialize lock before requesting IRQ
    86b1e06d560ad power: supply: ab8500_fg: Report sub-percent charge changes
    001bccce39235 power: supply: ab8500_fg: Accept status from supplied power
    7c3c1648af527 fsverity: hoist statx reporting of fs-verity flag
    17d82bf07b4fc media: hantro: disable runtime PM before hardware teardown
    a309680c28b8f media: amphion: fix runtime PM imbalance on probe failure
    0374901b7b27f media: hantro: Harden MPEG-2 control access against NULL
    8a2486fbd2fb5 media: vicodec: fix NULL deref on oversized frame
    85601fe19e881 media: mediatek: jpeg: retry HW selection after successful wait
    6f8edaf6529ef media: verisilicon: rockchip: Fix leaks in init
    7e52808dca62b media: mediatek: vpu: release reserved memory on remove
    5a9cc568df3cb media: mediatek: vcodec: destroy core workqueue on remove
    6b5cd26f0c007 media: mtk-jpeg: Fix runtime PM leak in mtk_jpegenc_worker()
    09ad627493769 media: mtk-jpeg: Fix runtime PM leak in mtk_jpegdec_worker()
    6cc225b650db4 media: platform: mtk-mdp3: Fix device reference leak in mdp_comp_init()
    2ac7e12a4f0d3 media: mediatek: vpu: free IRQ before destroying watchdog workqueue
    8421b788a2a9e media: amphion: prevent unbind while video instances are open
    81e0d433dc5ed media: amphion: drain message work before releasing core state
    0d6bc58d7f319 media: meson: vdec: size capture planes from the aligned canvas
    c952341b1461f media: v4l2-common: Fix P010 format info
    5fb7eaf410c39 KVM: arm64: vgic-v3: Roll back assignments from the new region
    1592c6788b953 KVM: arm64: vgic-v3: Undo assignment on iodev registration failure
    fa054bb88efea crypto: nx - validate 'ignore' before subtracting in decompress
    da7e9a4297e92 hwrng: core - reject unknown RNG names
    534b35df30aa0 hwrng: ba431 - fix reported byte count
    97532aaa457c6 hwrng: amd - report partial reads in non-blocking mode
    ad78e2cd8b4dd crypto: caam - fix double-free in caam_rsa_set_priv_key_form()
    3f8d3d4c57f2e media: uvcvideo: Fix NULL deref on events for uninitialized controls
    868bcb719578d PCI: Disable MSI for ULi M1575 EHCI controller
    6f615614b7679 dm-writecache: fix REQ_FUA processing
    fb0acf37ddea9 dm-writecache: fix uncommitted_blocks underflow
    e8e5731aa6b2f dm-writecache: fix a crash if we attempt to use non-dax device
    939d67c16f276 dm-writecache: fix a quirk in statistics
    02bc5c1a971f9 dm-writecache: report I/O error if flush failed
    182b0763365dd dm: fix a bug in dm_accept_partial_bio
    8eaa3f63541dd media: em28xx: fix double free in em28xx_alloc_urbs
    6c90cc273480f media: exynos4-is: Fix a race between s_stream(0) and the interrupt handler
    ab2772b2d5771 media: rtl28xxu: fix SDR platform device leak
    30f97b9cd3899 media: pvrusb2: Fix USB parent device leak in class_dev_create()
    bd24b2b9f49f4 media: tw686x: fix V4L2 device lifetime on probe failure
    a57be7f9545d6 staging: rtl8723bs: fix RX buffer OOB write from device-reported length
    bf769ae089181 staging: greybus: uart: fix racy TIOCMIWAIT implementation
    ca5d90ae9ad38 drm/msm/hdmi_bridge: Correct poweroff/audio cleanup order in post_disable
    cba1ba245e596 drm/msm/hdmi_phy: Cleanup after msm_hdmi_phy_resource_enable() failure
    1501675c9a750 pseries/plpks: clear signed update authentication buffer
    b47dc46387d4f pseries/plpks: clear sensitive PLPKS buffers
    f95e6e9cde995 pseries/plpks: validate input to plpks_signed_update_var()
    88a9e500c1f5d pseries/plpks: fix error handling in plpks_read_var()
    49755a06722a6 clk: starfive: jh7110-isp: fix refcount leak in jh7110_ispcrg_probe()
    2dda74111e2e7 ALSA: core: Check shutdown flag at D0 power-state, too
    29f93836c8436 m68k: dmasound: Keep the Q40 IRQ handler registered
    80f8d4d31faf0 ALSA: sgio2audio: Only free successfully requested IRQs
    b97809a265674 media: qcom: camss: vfe-17x: Fix write master buffer done being dropped
    db31479fa3037 cxl/acpi: Check ACPI companion before use
    1921d296d3e79 fs/ntfs3: fix integer overflow in find_log_rec() causing OOB read
    b3731a3123d1d iio: adc: stm32: fix minimum sampling time values
    ea6a1bc959bdf iio: adc: ti-adc128s052: validate SPI match data
    cd57aee351d06 iio: potentiometer: x9250: reject devices without match data
    f85f94cd7808c ASoC: codecs: wcd9335: Fix SLIM interface device leak in wcd9335_slim_status()
    bbb3a796ed40e arm64: dts: qcom: sdm845-xiaomi-polaris: Extend the xbl_mem region
    79f64c92ecba4 arm64: dts: qcom: sdm845-xiaomi-beryllium: Extend the xbl_mem region
    67e0202a2d00f netfilter: ctnetlink: fix inverted IPv6 address match in dump filter
    dd799bae4c189 MIPS: mm: do not write a huge TLB entry when the probe misses
    f754d0e8b2e1c peci: npcm: Initialize state before requesting IRQ
    cdf3eab75f350 peci: aspeed: Initialize state before requesting IRQ
    e7097bfc04176 ASoC: wcd9335: Fix device reference leak in wcd9335_slim_status()
    baf82cbdf90ce ASoC: sdw_utils: clear stale RT711 device reference on exit
    6501899e95c73 hwmon: (coretemp) Refresh the temperature on the first read
    b09c6eadde61b mtd: Call get_wunit() on the master partition
    4b8357a0e1884 mtd: mtdsuper: Fix MTD device reference leak in mtd_get_sb()
    5950e2d960b5d mtd: maps: l440gx: Fix double put of the PM device in init_l440gx()
    995a2ae967639 mtd: maps: l440gx: Fix double put of the ISA bridge in init_l440gx()
    527ac687b9220 mtd: amd76xrom: Fix PCI device reference leak in amd76xrom_init_one()
    c319beb88ea52 mtd: cfi_cmdset_0002: cap the write-buffer chunk at 256 bytes on an x8 device
    f2d11964aec7b mtd: maps: pci: balance PCI enable on cleanup
    b4537eee00777 mtd: rawnand: atmel: Fix MCK clock leak in atmel_nand_controller_init()
    08972ca9842e7 hwmon: (lm95245) Fix negative temperature conversion
    df1c51bc42c93 regulator: core: Fix coupled regulators reference leak on removal
    e8c7d3adf65b4 clk: mvebu: ap-cpu-clk: Assign .num before accessing .hws
    ccc4554bcc3fb ASoC: rt712-sdca-dmic: fix drvdata type in the gain controls
    0811845384429 ASoC: Intel: atom: Fix platform device leak on probe failure
    3d372154ea6af kobject: fix out-of-bounds access in kobject_action_type()
    8ec5dd1b933d3 nilfs2: fix deadlock between nilfs_evict_inode() and find_inode()
    936c66fe7d487 mfd: wcd934x: Fix NULL pointer dereference on IRQ probe deferral
    ee546fb65a2c1 mfd: wcd934x: set DMA mask on parent to silence "DMA mask not set"
    3b40c72a48d03 mfd: da903x: Cancel IRQ work during teardown
    3ae65847ca9b2 clk: qcom: gcc-ipq5018: mark 'gpll0_main' clock as critical
    6d7fbc975f636 media: atmel-isi: release unregistered video device on remove
    fb3f64cf8194f media: vpif_display: Fix i2c adapter reference leak in vpif_probe()
    4f0c28a2df400 media: vpif_capture: Fix i2c adapter reference leak in vpif_probe()
    32c7fbc29e8ee media: au0828: Fix media device leak in au0828_usb_probe()
    cc116920b31bc media: adv7180: Initialize mutex before ancillary clients
    6a6291358d0fb media: tw68: balance PCI enable on cleanup
    f870afe26ceba media: cx18: Disable PCI device on probe failure
    ee55edd8b496d media: go7007: unregister the I2C adapter on USB probe failure
    c6378bef647eb media: marvell: manage the MMP camera clock provider
    7aa2f6a9cc2d4 media: v4l2-ctrls: do nothing if controls[0] == NULL in cluster functions
    0ff93e506a396 crypto: hisilicon/hpre - fix GFP flags for dma_alloc_coherent
    e50abb80b39b0 crypto: hisilicon/hpre - fix ECDH destination DMA mapping
    2708c2824fe1b crypto: hisilicon/hpre - return -EOVERFLOW for small ECDH output buffer
    148bab595c8a3 crypto: hisilicon/hpre - fix pointer dereference before length check
    0183e4f437fd9 crypto: amlogic - Fix IRQ handler return value and fallthrough logic
    e507b6589712e md: validate bblog_size when loading v1.x badblocks metadata
    c73f050d2a961 EDAC/i10nm: Fix mdev reference leak in i10nm_get_ddr_munits()
    e9fdf32ad8e44 nilfs2: fix checkpoint root lifetime on sysfs errors
    b2f59de680af8 drm/mali-dp: Fix runtime PM leak in malidp_crtc_atomic_enable()
    6e889774b5972 arm64: dts: ti: k3-am62-phycore-som: Set eMMC clock pin as OUTPUT
    d913e12fa109c arm64: dts: ti: k3-am62x-sk-common: Set SD clock pin as OUTPUT
    01f208430a236 arm64: dts: ti: k3-am625-beagleplay: Set MMC clock pins as OUTPUT
    43c570444bc94 arm64: dts: ti: k3-am62a7-sk: Set SD clock pin as OUTPUT
    07ad385207740 ASoC: ti: davinci-mcasp: Fix runtime PM imbalance in __davinci_mcasp_set_clkdiv()
    5322d154afa3e media: meson-ir-tx: Prevent divide by zero in meson_irtx_prepare_pulse()
    2adb62ba7828a media: ir_toy: Validate the maximum tx carrier
    0934739728a46 staging: media: imx: csc-scaler: fix ipu_image_convert_run leak on queue error
    86ad71967cca9 seccomp: restore knotif->state when SECCOMP_ADDFD_FLAG_SEND is interrupted
    9b086fb88e437 PCI: pciehp: Make 'pciehp_poll_mode' parameter read-only
    30c40077827d8 ata: libata-scsi: abort multi-sector pass-through commands when multi_count is 0
    7edd4a8437bd2 iio: accel: adis16201: fix channel order for buffer mode
    2f799fe514872 regulator: rt6190: Fix runtime PM imbalance in rt6190_out_enable()
    56c70081342ca fpga: Fix of_fpga_mgr_get() reference in fpga_mgr_lock() docs
    c96b6db93b0ce ASoC: codecs: wm8994: Fix runtime PM leak in wm8994_mic_detect()
    f494d3ff2bf8a regulator: core: Fix rdev reference leak in regulator_resolve_supply()
    9921817c6a740 regulator: core: Fix c_rdev reference leak in regulator_resolve_coupling()
    871a1c86e06aa cpufreq: conservative: Restrict deferred downscaling to low load
    f738b31626427 md/raid5: validate payload size before calculating payload_len
    b643d32dfd3cf md/raid5: fix NULL pointer dereference in raid5_free_percpu
    6a5408c6be7c3 md/raid5: track disks array size to fix extra_page leak on error paths
    a2f280ddd47ea iio: adc: at91-sama5d2: disable autosuspend on remove
    147b03b489b4c iio: accel: mma9553: disable autosuspend on remove
    d806f66a0c4d2 iio: accel: mma9551: disable autosuspend on remove
    ab4e4c8a6cadb iio: accel: kxcjk-1013: Disable autosuspend on remove
    5f516c2abc182 ASoC: arizona-jack: Fix runtime PM imbalance in arizona_start_hpdet_acc_id()
    a7299b7b15dc2 ASoC: wm8994: Fix runtime PM imbalance in wm8994_component_probe()
    4bee213dd4ade usb: fotg210: validate endpoint index in ep0 handlers
    1fc9128cc12ba crypto: atmel-tdes - sync output bounce buffer before DMA
    9618243b22092 ntfs3: bound index head insertions by buffer capacity
    d857f6a24c7d2 platform/x86: hp-bioscfg: fix slab-out-of-bounds write in hp_convert_hexstr_to_str()
    64a6e909474a7 ata: ahci_st: Assert the power down reset in the probe() error path
    c978eacb3a800 ata: ahci_st: Do not ignore errors when getting the reset controls
    06e4134689007 f2fs: compress: fix to handle race between truncate and writeback
    1c433ec192931 affs: validate blocks before freeing them
    e8207f83070d1 PM: CPU: Restore synchronize_rcu() to cpu_pm_unregister_notifier()
    2ddd887034f58 crypto: ccp - Initialize DBC ioctl mutex before registering device
    d4a70bf64c097 lib/842: require a complete history block for repeat templates
    c269cdad3c9c8 lib/842: reject output overflows from index and short data
    ef77e379dadc8 crypto: atmel-aes - fix AADLENR for standalone GHASH
    392771c6180ba crypto: atmel-tdes - zero-initialize device state
    244d5f20aaf55 media: vicodec: zero-initialize stateful decoder heap buffers
    66f938eb5246f media: cx231xx: preserve I2C transfer length
    66ad567e88397 media: vivid: round the height down to the vertical subsampling factor
    8906e6d888f73 sched/fair: Reset NUMA fault locality after scan period update
    47d97b01c936b iio: imu: inv_icm42600: fix odr change not caught in certain cases
    537767dd3c2ab power: supply: qcom_smbx: notify battery overvoltage recovery
    d5a54c2213587 power: supply: qcom_smbx: fix float voltage selector
    6db766d1da226 power: supply: qcom_smbx: test battery health status bits
    b7dff4a95ff12 power: supply: qcom_smbx: include base when petting watchdog
    faed35b555045 ACPI: pfr_update: zero-initialize capability query result
    6d688fbe62c5d dmaengine: altera-msgdma: initialize state before requesting IRQ
    f32e55e84ea33 drm/bridge: analogix_dp: Restore mandatory samsung DP DT properties
    cac52936e3564 media: stv0900: bound DiSEqC reply length to msg[] size
    df3e35afb28b3 media: stv090x: bound DiSEqC reply length to msg[] size
    67f579503f559 media: adv7604: avoid negative array index in log_status when cp_read fails
    b09242d8f8dfd mtd: rawnand: sunxi: reject ECC maximization on small pages
    dc989e69e35d0 media: microchip-isc: don't sleep in the clk .is_enabled callback
    90da7dac973bf media: microchip-isc: fix PM runtime leak in AWB work handler
    0726aa97ce80b media: microchip-isc: do not touch WB registers when not streaming
    04d698f5bdb23 media: microchip-isc: disable histogram and flush AWB work on teardown
    475abe363de5a media: microchip-isc: synchronize the IRQ before disabling clocks on stop
    a0f4700b9742f media: microchip-isc: fix awb_mutex and lock lifecycle
    3b9602f564dc1 media: m2m-deinterlace: fix default capture field
    70afa4e78b70d staging: media: av7110: fix corrupted BER reporting in sp8870
    be9725bfa0983 media: marvell-cam: fix unmet dependency for VIDEO_MMP_CAMERA
    f25bd546304c2 media: vidtv: fix uaf in vidtv_bridge_on_new_pkts_avail
    d2e17624f28f1 media: vidtv: fix frontend reference leak on unbind
    ae0ced91c40cb media: vicodec: make encoder CAPTURE dimensions read-only
    27ea3bc799033 media: vicodec: fix out-of-bounds write on under-rounded coded dimensions
    f978da753d616 media: vim2m: keep transaction buffer count stable while streaming
    3974d00403071 media: saa7146: Initialize interrupt lock before requesting IRQ
    5396bd0258840 media: go7007: bound EZ-USB I2C transfers to the usb_buf size
    3b91a6e2c6378 media: i2c: tc358743: add missing color-space strings
    4ac22e3c842a1 media: au0828: Free URBs when starting DVB streaming fails
    094d4821283e2 media: cx231xx: Fix cleanup path on failure
    1565f4270d18d arm64: dts: mediatek: mt7986: correct timer frequency
    fa5966ca315d9 isofs: fix Rock Ridge CE extent validation on multisession media
    1f8e513231950 thermal: intel: int340x: Fix temperature selection around 0 C
    90a23159baeaf thermal: intel: powerclamp: Reject invalid window_size values
    f1b951f631e1c arm64: dts: ti: k3-am62-verdin: Set MMC clock pins as OUTPUT
    6a2a1e9a7a8e5 fs_pin: publish pins with RCU list helpers
    542594c7ada44 mtd: spi-nor: Unprepare legacy controllers upon RWW wait interruption
    b833b44e8b8c2 mtd: spi-nor: sfdp: check the length of the SCCR map
    c5525a1021c76 mtd: spi-nor: sfdp: check the length of the xSPI Profile 1.0 table
    2a70e9d91471f media: i2c: ov8856: fix debug message to report actual CSI-2 lane count
    a20c3b94f415a wifi: ath11k: Fix possible memory leak in ath11k_dp_srng_setup()
    c954282bf5353 hte: tegra194: Initialize slice locks before registering chip
    28ae9c9d3ff33 bpf: Fix queue/stack map u32 index overflow
    f9a13ce0de603 clk: mstar: msc313-mpll: fix off-by-one in clock array allocation
    a146a8b03c80c wifi: rtw89: 8851b: fix swapped DPK channel/bandwidth backup fields
    7aed0f9c91bcf wifi: rtw88: fix out-of-bounds CAM write when key table is full
    e0f68669c233a memory: brcmstb_dpfe: Bounds check DCPU-supplied MSG_ARG_COUNT
    6c1832ac2d8f1 memory: brcmstb_dpfe: Fix out-of-bounds access due to DCPU offset
    54b66ea632204 microblaze: preserve the MSR carry flags across signals
    4cb5736181bd5 microblaze: don't clobber r3/r4 restored by rt_sigreturn
    b276bf669e9d2 microblaze: reserve the ABI argument-home area in the signal frame
    526ed2bd0e3cf remoteproc: elf_loader: Bound the section header table
    d7155ac49c75e ipc/mqueue: release notification resources during inode eviction
    3ab92a6d71179 aio: prevent eventfd/epoll recursion on poll
    f4738f745c15d microblaze: Fix MB_MANAGER build with older binutils
    c7e97cfb16b88 media: imx-jpeg: finish the job on device_run() error paths
    01e4ef4eab54e media: ir-hix5hd2: Ensure rdev is setup before interrupts are enabled
    46d11264100f4 media: meson-ir-tx: Ensure probe error is propagated
    af6f7128aa0c4 media: meson-ir-tx: Ensure clock is disabled on unbind
    e45fc57f7b515 media: sunxi-cir: Ensure no more interrupts can occur before free
    f865739bf3d03 media: redrat3: Ensure all urbs are suspended
    2563e5f7c87a6 media: redrat3: Ensure we don't read beyond the end of the packet
    87a06a30b8533 media: streamzap: Add missing rc_unregister_device()
    f00d12f2b54f3 drm/amd/display: Force GAMCOR for subsampled surfaces with PQ/Gamma22/HLG
    d7e4ce4f39987 drm/amdgpu: recompute the dw estimate after allocating a new VM update job
    1a36ca42836cf drm/nouveau: don't dereference outp before checking it in nouveau_dp_irq
    828381e536ba6 drm/nouveau: cancel the DP IRQ work before freeing the connector
    2aad6cf9e6eec drm/nouveau/svm: drain fault handler before freeing svmm
    37d015a5a2a56 drm/nouveau: reject zero-size notifier object allocation
    123dbe266e59d media: rc: Fix race between bpf(BPG_PROG_ATTACH) and device unregister
    715ad3c3f53b7 scsi: dc395x: sync the waiting_timer before freeing the host
    b465be8e5dd8e media: s5p-mfc: use timer_shutdown_sync() for the self-rearming watchdog
    967e196ee2261 mm: khugepaged: fix folio is used after folio_put/unlock()
    72b6f93acb151 mm: khugepaged: fix swap entry value to folio_pfn()
    4173add1900a6 media: microchip-isc: take a reference on the parsed endpoints
    fe3d2fe6e1b10 media: platform: microchip: use for_each_endpoint_of_node()
    92c84f225836f media: ipu-bridge: Fix use-after-free in IVSC error path
    b77027a6127d8 nvmet-auth: serialize access to DH-HMAC-CHAP state to fix UAF
    ee36df3ced187 nvmet: replace use of system_wq with system_percpu_wq
    fbe825f9e2349 mptcp: hold MP_JOIN msk ref when cloning reqsk
    3e5327940a2a7 wifi: mt76: mt7996: unlink TWT flow if the MCU rejects the agreement
    8d291314426d5 staging: rtl8723bs: fix protected RX frame validation in decrypt path
    6cdf24b297067 staging: rtl8723bs: fix spacing around operators in rtw_recv.c
    50d813d4fb702 mm/hugetlb: fix use-after-free of a new anon folio
    a1a44af9fd055 smb: smbdirect: fix buffer length underflow in RDMA transfers
    1f1e53002416b ovl: do not copy up a dentry that was removed
    c5bda25914a35 ovl: hold a reference on the parent in readdir
    880fea99b5751 ovl: check that the parents of volatile/dirty are dirs
    cedc85d95ce0d inet: reject unhashed sockets during established lookups
    80ef4723f1a41 ksmbd: fix named stream write and EOF handling
    211280b953194 ksmbd: use the existing xattr name for a named stream
    4c2ed8a2d4971 ksmbd: fix invalid pointer dereference when get_inode_acl() fails
    84deaeff31f4b ksmbd: fix session reference leak on compounded SESSION_SETUP
    027caf8870b8f driver core: take parent lock in async device attach
    2143378247720 driver core: Check drivers_autoprobe for all added devices
    2f2343f689184 KVM: VMX: Preserve negative return value in vmx_handle_exit() with bus lock detected
    0dfa5491c8652 ksmbd: fix use-after-free after a failed durable reconnect
    62af7b1179fb0 ksmbd: verify transform SessionId matches the decrypted header
    79b12c8b00410 ksmbd: fix out-of-bounds read when padding the final compound response
    c73044f67fc01 ksmbd: prevent share root removal through empty paths
    0f05dc524e815 ksmbd: prevent stale data from being written by SMB2 WRITE requests
    ab884f7c08b58 smb: client: do not pass a NULL buf to is_oplock_break()
    8c4a58d59a720 smb: client: fix early procfs exposure race
    8d6ff792add6c tun: Require CAP_NET_ADMIN to attach to an ownerless device
    9d50068bddd63 opp: fix use after free in _update_opp_table_clk()
    26cb976ae128d netfilter: conntrack: always lower timeout for non-closing RST packets
    957b98c40fa92 drm/amdgpu/powerplay: Align get_tonga_state_array() header with prototype
    544539b224c2e media: rc: Fix build failure with CONFIG_LIRC disabled
    4c1037c1a53bf io_uring/timeout: count cancelled timeouts in cq_timeouts
    cc907f5f0afb7 io_uring/sqpoll: don't wait for the thread to exit
    73d849e6c3057 io_uring: free XArray nodes left by a failed store
    c589ba41c9143 io_uring: charge tctx nodes and personalities
    d194a48ddc935 io_uring/rsrc: charge buffer arrays and nodes to memcg
    2c34bb153ddc3 io_uring/io-wq: no new workers once the exit has begun
    184f1d4f57e49 io_uring/net: don't retry a non-blocking connect() that fails with -EAGAIN
    4d7020502dc4d io_uring/net: keep recvmsg buffer select length within MAX_RW_COUNT
    0c0c2086680ea ovl: set OVL_WHITEOUTS before publishing the upper dir
    50ae0a83625d0 ovl: use the pinned upper dir in ovl_fix_origin()
    f0e24cf4ca9e4 ovl: take a snapshot of the name for copy up
    90dfa018cbbf2 HID: roccat: savu: reject short special reports
    dbabfa6462f75 HID: roccat: ryos: reject short special reports
    215ea32439ad7 HID: roccat: pyra: reject short button reports
    9cc3c6e593940 HID: roccat: kovaplus: reject short button reports
    146aa43223e5f HID: roccat: konepure: reject short button reports
    00ac54b00c0fd HID: roccat: koneplus: reject short button reports
    de9fbc7bd39f6 HID: roccat: isku: reject short button reports
    459213a667e00 HID: quirks: Always poll the Anne Pro 2 with product ID a292
    ce7b53c7d97c9 HID: pxrc: reject short input reports
    79914eb199e0d HID: picoLCD: check for fb_deferred_io_init() error
    b090515bc8121 HID: mcp2221: validate response report length
    591352a66dab5 HID: mcp2200: validate READ_ALL response length
    6e08d8d75a602 HID: logitech-dj: validate unnumbered keyboard reports
    ae61d1b2dff38 HID: elo: reject short touchscreen reports
    50fc069cfcb25 HID: cp2112: validate response report lengths
    5f45c746f5c10 HID: cougar: reject short special-key reports
    e0581a828c8ca HID: core: Fix out-of-bounds left shift by 32 in s32ton()
    2bfc7c140dff4 HID: amd_sfh: Use report type from request node
    57bcd9d92262a HID: amd_sfh: Remove unsupported motion-state field from accelerometer report
    65ffc1c6a6f63 HID: zydacron: validate key report length
    5a10c48e6b7ea KVM: PPC: Fix get_d_signext() 12-bit displacement for paired-single D-form
    85ce15cb2636c KVM: PPC: Book3S HV: Add preempt_disable() around virtual-mode HPTE bit-lock users
    d8b73d478858f KVM: x86: Zero reserved synic flags when delivering message to avoid stack leak
    e73cc3e9718f8 KVM: x86: Request event processing for exception VM-Exits
    0368eff48ac3d KVM: x86: Preserve DR6.BLD (Bus Lock Detect) when delivering #DB payload
    1aebcaec50e0c KVM: x86/xen: Take kvm->srcu in __kvm_xen_has_interrupt()
    2e16d201fd66b KVM: x86/mmu: Bug the VM if KVM calcs a CPU role with EFER.LMA=1 && CR4.PAE=0
    eb9ad548e9b26 KVM: x86/mmu: Bug the VM if KVM attempts to walk more levels than the MMU has
    eb0b21f47bb5a KVM: Use goto to handle errors during memslot preparation
    eb2d046f13796 KVM: nSVM: Ignore EFER.LMA if EFER.LME=0 when preparing L2 state
    5a329cebca79b KVM: SVM: Trigger new ASID allocation in both VMCBs on pCPU switch
    97d95c3496185 rxrpc: Fix double IRQ enablement
    cf2e7345040ff SUNRPC: Treat every TLS error alert as fatal
    c687133dce7ff sunrpc: treat empty auth.unix.gid replies as negative entries
    0b69b7b033889 SUNRPC: trace an accepted transport before publishing it
    5ac3c4f0101cf SUNRPC: Resume receiving after a TLS control record
    a53d365ba9ab2 SUNRPC: Reject a TLS alert record that is not two octets
    86e3096c06448 SUNRPC: Reject a socket that already has an svc_sock attached
    9d995c5debff0 sunrpc: pin gss module across auth_domain RCU free
    1bd0ec7bcd5da SUNRPC: keep the first error in svc_register()
    97dc03ca9f8e5 SUNRPC: fix oversized GSS proxy token copy
    24a2e754fe2c9 SUNRPC: Do not credit control-record octets to the RPC stream
    6ba5228ca9ec4 SUNRPC: Copy the deferred RPC Call from the head buffer
    78899d88f0347 nfsd: zero NFSv4 COMPOUND tag padding
    034ad793869ae NFSD: Resolve the recall-any mask names in the trace format
    cb05b408ea240 NFSD: Reject an oversized principal hash from nfsdcld
    bc150e1da0df0 nfsd: propagate SETXATTR value decode errors
    cd303eb29cf34 nfsd: preflight SEQUENCE replies before accepting a slot
    d623a9f9abfaf nfsd: honour client-provided attributes for NFS4_CREATE_EXCLUSIVE4_1
    7f6b35b5a5f7a nfsd: hold cl_lock in client_has_openowners()
    1cccc9de86007 nfsd: Fix id-to-name cache entry leak in idtoname_parse()
    524fa622a8bd9 NFSD: Fail a pool_threads read whose reply does not fit
    e089a27275563 nfsd: don't modify a session slot when replaying its cached reply
    abc3d64d002af NFSD: Don't complete a cld upcall the daemon has not read
    d5f3f5c23ae10 NFSD: Do not send CB_RECALL_ANY to NFSv4.0 clients
    b5ff29c96ea95 NFSD: copy SETXATTR data from all XDR buffer segments
    e2e76ac79296c nfsd: clear XDR padding in GETXATTR replies
    aa5d7dab7fa4f NFSv4/filelayout: Anchor page coalescing on pattern_offset
    cf78d74fa3f2c NFSv4.1/pnfs: suspend pNFS on NFS4ERR_TOOSMALL from LAYOUTGET
    a8daef6eb7099 pnfs/blocklayout: Complete a device upcall when the pipe is closed
    748c72f14bb45 pnfs/blocklayout: Complete a device upcall only on its own reply
    7851b0c02ba8f pNFS: Fix CB_NOTIFY_DEVICEID CHANGE to consume ndc_immediate
    51e5772fdfc92 smb: client: fix slab-out-of-bounds write in id_mode_to_cifs_acl()
    79928a7c0f8b6 smb: client: fix fiemap wild read on empty truncated response
    0149377b312ee smb: client: fix buffer overflow in SMB2_tcon()
    76c98dbe97f8a smb: client: don't resurrect an exiting tcon from cached dir workers
    9fc0e317b0398 xfs: range-check bc_levels array access in scrub tracepoints
    6c0dbe4301573 xfs: propagate errors while checking null siblings
    0c6f746dff393 xfs: opportunistically skip btree block checks
    053a32767049e xfs: only written file data blocks can be shared
    4e2629b68e71f xfs: don't rescan ifree and icount when frozen
    9c769bced8f89 xfs: check for fragments when full-extent sharing matches
    287bb7a11fe10 xfs: bound inode fork length against the fork size during log recovery
    a15646a4d5a2c xfs: reject remote xattr entries with an out-of-range value length
    655cb24f3852b xfs: reject out-of-range attribute value lengths in xfs_attr_copy_value
    93ef58b176a53 media: usbtv: fix null-pointer dereference on disconnect
    d31d9a89ff648 media: usbtv: drop redundant device reference
    f63a2a1e59da4 ufs: fix ufs_read_cylinder() failure handling
    702cde1d016c7 smb: client: fix busy dentry warning on unmount after DIO
    a93c5591e205b EDAC/mc: Really fix error path ordering in edac_mc_alloc()
    6c28a42096d28 ksmbd: fix breaking_cnt leak on early return in oplock_break()
    068c3a2a70c2c ksmbd: serialize directory emptiness checks with readdir
    31f782c895821 xfs: fix xchk_stats_estimate_bufsize to allow for the trailing null
    3f767812023e9 xfs: jump out of xchk_bmap_check_rmap if fatal signals
    5829831f82af2 xfs: mark overfull dabtree node blocks as corrupt
    fc5634a20fcf7 xfs: check fork type against dabtree block magic number
    46bf725b67a2e xfs: assign an owner to scrub_stats_fops
    874064e1fce30 xfs: fix unnecessary dapos truncation in xchk_dir_walk
    7cb6f7c291cac ovl: skip copy up of empty security.capability
    d05ab44d35577 ovl: set the revalidate flags after d_instantiate()
    9597ef3f028c2 ovl: read the nlink xattr of every indexed non-dir
    9906706a88e96 ovl: fortify ovl_copy_xattr() against underlying layer modifications
    0764d318892af ovl: fix a torn path in ovl_get_redirect()
    6501862d18428 ovl: do not copy up an xattr value that was never read
    d3d007b7f6331 smb: client: stop processing a read response after a receive error
    c6c79b3ba7ce4 smb: client: fix OOB last_entry pointer from unbounded LastNameOffset
    1c90d90e34515 ocfs2: snapshot dentry names in file and setattr traces
    4720f76262368 ocfs2: pin refcount trees before dropping the lookup lock
    e310b75834c52 ocfs2: fix chunk number of the first chunk in a local quota file
    ef6de1ffc15c3 ocfs2: cancel quota sync work before freeing quota info
    7b8a7bb21a478 ocfs2/dlm: hold the lookup reference across convert AST enqueue
    e62b4ccb47375 ocfs2/dlm: hold a lock reference across grant AST enqueue
    597bbd635b2d2 ocfs2/heartbeat: unlink live slots when their node is missing
    89faf57b3f855 media: rc: Fix ABBA deadlock by making locks more fine grained
    116145c044548 media: rc: Fix use after free in bpf progs
    32462d79b9fd6 media: rc: After rc_unregister_device() timers can be re-armed
    6b54a7b9fb0ee media: rc: Use after free in ir_raw_event_handle()
    944ae6245f5ae media: rc: mce_kbd: Fix inconsistent locking of keylock
    9bf274b20b17a media: rc: fintek-cir: process a full RX buffer instead of overflowing it
    eda129862b995 media: rc: Ensure registered is cleared in error path
    0a3afefaef7fe media: rc: Ensure that rc_unregister_device() does not free input device
    e4061a95067d9 phy: core: Fix race-condition between _of_phy_get() and try_module_get()
    4f071697d1b23 resource: report a devm_request_resource() conflict under the lock
    627b432794b11 ufs: use u64 for directory size in ufs_last_byte
    5370f6139485e usb: gadget: fix refcount underflow in gadgetfs_bind() error path
    238f76a81b472 wifi: ath9k: delete channel-context timers on deinit
    2bbf1c1d03258 xen-blkfront: unbind irq before tearing down ring and shadow requests
    1dcfb3e31d56d serial: core: shut down initialized port on removal
    880b4990b6b74 media: redrat3: fix UAF in probe error path leaving rc device registered
    732aa9069c0f0 media: microchip-csi2dc: fix async notifier leak on probe error path
    699777bac0c3a media: imx-jpeg: cancel timeout worker when streaming stops
    e87a2571054aa media: gspca: use vb2_video_unregister_device() on disconnect
    fc9a91c2be3e0 media: cx23885: unregister DVB bus when SP2 CI setup fails
    0b456d70fff19 KVM: PPC: Book3S HV: Add SRCU protection for virtual-mode HPT hcalls
    ac028f54ba7e7 io_uring/io-wq: save worker type before dropping its reference
    dc3245516b252 HID: hiddev: keep state alive through disconnect unlock
    5b2d1b76eec7c genirq: Move interrupt thread exit_work object to irqaction
    b21cf04007f8e genirq: Defer kfree(irqaction) until irq_thread_dtor() finishes
    1384bb0fa3808 fbdev: udlfb: don't rebuild the mode list while the framebuffer is in use
    ba161393a4e5f fbdev: atmel_lcdfb: Prevent FIFO work after removal
    ede71f3136da3 Bluetooth: hci_vhci: Pin module for debugfs file operations
    31b98cff13e17 ALSA: pcmtest: handle multiple wraps in random capture fill
    9c4530b09d7a0 ALSA: control: Fix UAF in snd_ctl_elem_add() on card disconnect
    1da13ac31040f klist: avoid accesses after waking klist_remove()
    caa8826d39104 HID: wacom: Write shared touch initial status only once
    47e737f417d80 HID: wacom: Setup SW_MUTE_DEVICE according to the order of input registration
    8567f0560af60 HID: wacom: Redesign shared sibling data lifecycle
    b893d6b0a8dd7 HID: wacom: Fix Use-After-Free in wacom_bamboo_pad
    d7fba097f3680 HID: wacom: Fix Use-After-Free in wacom_intuos_pad
    560dbe955f2f5 HID: wacom: Advertise SW_MUTE_DEVICE capability prior to registration
    1472f9342c7c4 HID: wacom: Use hdev->product in wacom_setup_touch_input_capabilities
    2e98b8e0d2f0e s390/zcrypt: Fix out-of-bounds ptr advance in cca_query_crypto_facility()
    56073952ed0b4 s390/signal: Fix incorrect return address in signal frame
    ce0a82ddab88d s390/probes: Fix wrong opcode for cgrb fixup
    da7975e93db2b s390/cpum_cf: Check session mask before cpu offline
    57f0d1fcfd1eb ata: sata_fsl: Fix use-after-free of host_priv on probe() failure
    1f09cc23d1cdf apparmor: fix a use-after-free in aa_lookupn_ns()
    fd16432642b3e mm/hugetlb: fix use-after-free in hugetlb_mfill_atomic_pte()
    5f86ad5e74121 media: imon: fix use-after-free in display_close via dev_dbg
    caf376902c1f1 media: hackrf: fix use-after-free in hackrf_alloc_urbs() error path
    a791e65902924 media: cx23885: Fix use-after-free in cx23885_finidev due to race condition
    cb104ec7111ae media: au0828: fix use-after-free in bulk_timeout timer on disconnect
    25d464587df6b lockd: Fix use-after-free in nlmsvc_retry_blocked
    63bcfd0421096 landlock: Fix superblock use-after-free in release_inode()
    c2125253a2465 nvmet-fc: fix use-after-free in nvmet_fc_ls_create_connection()
    3dc409ad1865d rapidio: mport_cdev: fix use-after-free in mport_mm_close()
    4bc20a4ccdbdb smb: client: fix use-after-free in cifs_ses_add_channel()
    24e83a84521e2 smb: client: fix use-after-free infoleak via the readdir resume name
    c538969194c2a SUNRPC: fix netns use-after-free in write_gssp()
    0ec8b5f0bc22d wifi: b43: fix use-after-free in b43_bcma_remove()
    78033273e97d5 x86/ioperm: Prevent NULL dereference on theoretical missing IO bitmap
    73fde2aa3f44b vlan: restore HW VLAN tag insertion with reorder_hdr off
    c130cc5f70b1f tcp: Fix potential UAF in reqsk_timer_handler().
    1e1bf8ea2768f ksmbd: validate security descriptor offsets before pointer arithmetic
    847505fe69398 ksmbd: use u8 for SMB2 oplock level values
    5165b63598916 ksmbd: return end of file for reads past a named stream's data
    d6642b5b031fb ksmbd: reserve space for the UTF-16 terminator in stream info
    6a42992b9c74d ksmbd: preserve unreadable named streams on open
    86798325d2c45 ksmbd: ignore network devices of other namespaces
    e8af427da35cf ksmbd: fix parent dentry lifetime in directory enumeration
    82048635ea5fb ksmbd: fix overflow in dacloffset bounds check in build_sec_desc()
    89b539970af70 ksmbd: fix OOB read and cross-share confusion in ksmbd_validate_name_reconnect()
    ff932ec4ceb6a ksmbd: fix extended session security negotiation for raw NTLMSSP
    6e233bd21bb7c ksmbd: avoid restoring only in-memory EOF after allocation change
    34ada17944c8a ksmbd: accept share config responses from ksmbd-tools before 3.5.3
    621bde4882a7a backlight: qcom-wled: Fix WLED3 brightness register stride
    ea70832926599 backlight: qcom-wled: Fix unbalanced OVP IRQ enable at probe
    625dfa745c987 backlight: qcom-wled: Fix NULL pointer dereference in wled_remove()
    5aa5d562dd9c0 backlight: lm3630a: Cancel delayed work before destroying workqueue
    4bc0832dfbdde Drivers: hv: vmbus: Bounds check the shared ring buffer indices
    6d2b0763c98c0 driver core: fix parent lock use-after-free on USB disconnect
    264fcb8872776 driver core: Limit the messages on a refused uevent
    995577021c056 driver core: take parent lock on deferred probe
    2cce427b69cd1 net/sched: act_ife: do not consume the inner header on egress
    2538283403d9b net/sched: fix packet reordering on requeue
    b8e2df3e238be net/sched: sch_teql: fix use-after-free on lower qdisc drop
    8b38b110e0d2e net/sched: sch_teql: fix slaves_lock IRQ deadlock
    7def39be0ecae net/sched: cls_flower: avoid stale mask references after delete
    87f87941e6879 drm/bridge: tc358768: Enforce input bus flags via atomic_check
    80aea2ba3eaf0 KVM: nVMX: Ensure KVM_REQ_GET_NESTED_STATE_PAGES is cleared on VM-Exit
    046433d699b64 x86/locking: Use sfence for wmb() if SSE is available
    4f5ba3fda82bb bootconfig: Fix negative seeks on 32-bit with LFS enabled
    bc1f055f6a0d5 ALSA: rawmidi: Fix kvfree() call in spinlock
    19d41b509a321 drm/amdgpu/uvd3.1: Fix checking whether UVD firmware keyselect was already set
    cda5f67cf1831 tracing: Fix NULL dereference when copying keys for a field variable
    a9522d5d5d21a tracing: Bound histogram expression strings with seq_buf
    f5de419acb94c tracing: Return ERR_PTR() from expr_str()
    af59536284c99 tracing: Use __free() for expr_str() buffer
    5e03727b38420 tracing: Fix fully-qualified variable reference printing in histograms
    9b2e53bd53924 ntfs3: free replaced mount options after a grace period
    4ffb61eeb57e0 ipc: drop the mqueue mount with kern_unmount() on setup failure
    b996cdd04ffee ipc: create_ipc_ns: drop mqueue mount on sysctl setup failure
    77222bbae20ac drm/i915/dmc: Add sanity check for DMC load address
    1ee71122bc814 x86/kvm: Don't consume async #PF flags on a kernel #PF in NMI context
    b2c426da75228 x86/kvm: Use separate percpu variable to track the enabling of asyncpf
    bda6e11f57f0a Input: xpad - add support for 8BitDo Pro 2 Wired Controller for Xbox
    a3bb3f8dfc3ff net: team: free skb when broadcast has no txable port
    e02018bc617ff regulator: of: fill in supply names in of_regulator_bulk_get_all()
    b3af17785bec4 namespace: never expire a locked mount
    a3c9aab41ac74 drm/amd/display: guard dc_sink dereferences in MST mode validation
    c8492097ddf5c drm/amdgpu: skip the noirq suspend reset for a switcheroo-parked GPU
    9d7bf3ac5c3f3 drm/amd/display: Fix fast updates on DCE 6.x
    c6653a4598e87 namespace: check a recursive bind mount for mount namespace loops
    833c8310ee3cd perf: Replace perf_event_header__init_id with full header init
    4a49b9775193e dm-integrity: validate the superblock on resume
    517400303399c serial: sc16is7xx: refill TX FIFO below trigger using fresh TXLVL
    74f39fa28286a smb: client: only require read lease for size-extending zero range
    0f934b17e7642 smb: client: drain and invalidate before server-side copy/clone
    2263b748e9180 smb: client: flush dirty data before zeroing a range
    a6891ec0e9403 smb: client: flush and commit data before querying allocated ranges
    b905aea2cd3cd smb: client: discard post-EOF pagecache when extending a file via clone range
    04e8cbb107fdb ALSA: hda/realtek: Fix silent speaker on Higole F9B
    b6f07c3479ba5 KVM: nVMX: Force MSR bitmap refresh if runtime eVMCS controls are modified
    51383f32fe9e2 KVM: x86: Make Hyper-V emulation optional
    0317217d1a496 KVM: nVMX: Move guest_cpuid_has_evmcs() to hyperv.h
    cda8c1ffb1e18 KVM: nVMX: Split off helper for emulating VMCLEAR on Hyper-V eVMCS
    13b2a1c36db80 KVM: VMX: Split off hyperv_evmcs.{ch}
    cf45594d12210 KVM: x86/xen: Remove unneeded xen context from kvm_arch when !CONFIG_KVM_XEN
    9bd6c0c567fc3 KVM: X86: Reduce size of kvm_vcpu_arch structure when CONFIG_KVM_XEN=n
    11a563aecdc99 KVM: SVM: Update control fields on #VMEXIT if and only if VMRUN succeeded
    e6ec697d2c7ec KVM: SVM: Preserve TLB control (i.e. pending TLB flush) on failed VMRUN
    4127146330526 net/sched: act_ct: remove 'add_helper' dead code
    4a2209a5390df mctp: route: iterate socket tag list in mctp_lookup_prealloc_tag()
    67e40ca0ff515 net: mctp: separate key correlation across nets
    d9a2242ff3986 net: mctp: Add some detail on the key allocation implementation
    2582bc601a0dc net: mctp: avoid confusion over local/peer dest/source addresses
    29fa6101f043d drm/amd/display: Bump frame warning limit for clang builds of dml
    799e242e5380f x86/mce: Fix hardware debug register corruption on task migration
    32975d0823fe8 serial: 8250_omap: fix wake irq cleared during suspend
    ff80f2a83aebe packet: use ubuf_info completion for TX_RING packets
    85e61e57f7263 virtio_net: copy zerocopy frags in start_xmit without NAPI
    e345cc7c8fc6d KVM: x86: Fill kvm_run exit fields in common get_nested_state_pages() error paths
    f82ac7dc924bd KVM: x86: Re-pend GET_NESTED_STATE_PAGES if getting said pages fails
    cc7e622340b8f smb: client: clean up failed cached directory opens
    b7d064a7a716a smb: move SMB2 Status code to common header file
    42d43e27767b9 i2c: qcom-cci: fix device_node refcount leak in cci_probe()/cci_remove()
    4d9af6f4d29b3 i2c: qcom-cci: Remove the unused variable cci_clk_rate
    3b26a1da8a331 i2c: qcom-cci: Stop complaining about DT set clock rate
    ae288482a10fb smb: client: delete compound mids on send failure before unlock
    cac59c26f8179 mm/hugetlb: do not dissolve gigantic pages without runtime support
    3bfd7221d782d x86/microcode/intel: Reject problematic loading on Granite Rapids systems
    a8f42c923e28a drm/amdgpu: fix rmmio iounmap skipped on device removal
    0e28ecdfbee85 drm/amdkfd: Avoid integer underflow in EOP ring size calculation.
    6a6d407eb4a8b drm/amdkfd: Avoid integer underflow with ffs in EOP ring size calc
    11ec8c6ded856 drm/amdkfd: Guard m->cp_hqd_eop_control setting by q->eop_ring_buffer_size
    0d9face4970ef xfs: don't cross reference rmapbt with bitmaps if they're incomplete
    1256cb8be9518 Bluetooth: ISO: release unused CIS holds after channel attach
    f710a0ab5eec4 ata: libahci_platform: Fix device reference leak in ahci_platform_get_resources()
    5d9b609d4e91e ata: libahci_platform: Simplify code with for_each_child_of_node_scoped()
    c6a13d556946c RISC-V: KVM: Propagate interrupted G-stage faults
    4e88bc46c3458 net: phy: mediatek: do not report link and per-speed LED rules together
    d0e8a5694ab3a smb: client: fix fattr leaking on wsl_to_fattr() failure
    534bab5f422c6 smb: client: fix unaligned access in WSL reparse point parser
    afaf694c62eb3 wifi: mac80211: refuse to make a monitor active when it has no queue
    0922f1316c9bb Input: hp_sdc - shut down kicker timer on module exit
    b5d77f16caa07 phy: renesas: rcar-gen3-usb2: Avoid long delay in atomic context
    6ccbdeaf1a0f7 ALSA: core: Fix potential UAF after asynchronous card release
    df45c6e69afa5 ALSA: core: Use guard() for locking
    8454e76acf5d6 KEYS: encrypted: fix integer overflow of datablob_len
    ed2f14667e5d4 tools/bootconfig: Fix integer overflow and truncation in size checks
    d953b1e1751f4 tools/bootconfig: Cleanup bootconfig footer size calculations
    b790ab06fc44d arm64: percpu: Fix LSE operations on {8,16}-bit types
    7a030819ead61 arm64: Use load LSE atomics for the non-return per-CPU atomic operations
    364e2f5361612 drm/msm: RCU-free the scheduler-containing ring and VM objects
    d260dee8991b2 drm/amdgpu: skip gfx switch_power_profile during GPU reset
    c4c8e726fdfcf drm/amdgpu/pm: add workload profile pause helper
    d8818169ca5fe net: macb: initialize PTP state before registering clock
    e093dc24ee8e1 fs/ntfs3: use d_instantiate_new() in ntfs_create_inode() and murder syzbot's "WARNING in do_new_mount" saga
    ded61bf0ba8a7 swiotlb: use the adjusted address for the highmem page lookup
    4734a8099a351 smb: client: fix file type corruption in posix_reparse_to_fattr()
    b823cf83debb0 cifs: Rename struct reparse_posix_data to reparse_nfs_data_buffer and move to common/smb2pdu.h
    cbaef16bc7897 cifs: Remove struct reparse_posix_data from struct cifs_open_info_data
    8fe1d5277036d cifs: Remove duplicate struct reparse_symlink_data and SYMLINK_FLAG_RELATIVE
    7acb4eff24985 smb: client: fix WSL reparse point uid/gid override
    8c3b9831ab116 smb: client: fix uid/gid override in getattr with posix extensions
    2a852e45fd25c s390/crypto: Fix use of mutex in atomic context
    fb59ef72bebd9 s390/crypto: Fix skcipher_walk return code handling in aes_s390
    650be6c7f6407 EDAC/altera: Use parent device for devres in altr_portb_setup()
    cc1833a86c752 EDAC/altera: Use ECC manager compatible to select A10/S10 IRQ layout
    9572603631637 xfs: strengthen the "is cow staging" helpers in scrub
    c6f2edc813028 xfs: fix backwards mergeability logic in refcount scrubber
    f9a2003de7ae8 irqchip/stm32mp-exti: Fix the unit of the hwspinlock timeout
    b091cd7557668 tracing/probes: Fix BTF kflag check for anonymous struct member access
    ab9ca908738c4 drm/amdgpu: Skip accessing psp rum time db for APUs
    d08e9fa04f318 s390/vfio-ap: fix KVM GISC and page leak when queue removed from host config
    f6b52b10cd6e6 s390/vfio-ap: handle hardware checkstop state on queue reset operation
    3a6d59455ac06 dm-integrity: fix NULL pointer dereference when the 'R' flag is used
    d1747a53ca04e ALSA: rawmidi: Return the error from snd_rawmidi_input_params()
    fcde8e44d0fd4 ALSA: rawmidi: Use guard() for locking
    fe3c4dbc842e4 usb: cdnsp: fix wakeup from S3 after controller context loss
    6d4281f79b5ca xfrm: save input state data before secpath resets
    128d11b1281f6 ipv6: udp: Create exceptions before socket matching
    d305b328bbbf9 ipv6: Fix redirect exception creation for UDP/RAW sockets
    5af861f59596a vsock/vmci: validate packet source for connected sockets
    f4e01cdab7792 smb: client: reject SetEA requests that do not fit the request buffer
    309d011486c07 iio: admv1013: initialize callback mutex before registering notifier
    5727df16b0027 i2c: qcom-cci: fix autosuspend cleanup
    be03492025b4c i2c: qcom-cci: Remove overcautious disable_irq() calls
    a08a7abd5b1f2 i2c: qcom-cci: Do not check return value of cci_init()
    34fc0f5977e73 mm, swap: ratelimit bad swap entry reports
    310bde7082ad0 zsmalloc: account for handle size in class lookup
    5189f5267c2e0 mm/gup: fix always draining LRU caches in collect_longterm_unpinnable_folios()
    0015b9f592258 memcg: bypass the reclaim and oom killer for dying tasks once oom_reaper is done
    1d7c44a1f1b96 mm/kmemleak: report RCU-tasks quiescent states during the scan
    6aabb81e087a7 mm: mempolicy: fix automatic numa balancing for shmem
    908af88e956e8 ALSA: hda/realtek: Add quirk for TongFang XxAF5xxx
    00d1fd4bae993 ALSA: hda/realtek: Add quirk for TongFang X6SP45xU
    3fc104127e5e7 ALSA: hda/realtek: Add quirk for TongFang X6xx45xU
    e8645ac3567cd tracing: Fix logged instance name on creation failure
    459248a7b09de drm/amdgpu: force complete the MES ring fences on reset
    d5de3786e958a drm/amdgpu: Disable runtime PM for externally attached dGPUs
    b95fc8a351412 net/mlx5e: do not HW-GRO coalesce small frames
    7fd7d647b635b platform/x86: think-lmi: Fix current password length check
    bef4ca1b058e6 platform/x86: think-lmi: Fix certificate thumbprint sysfs output
    4306a7f67aa0f platform/x86: ISST: Return error during profile addition
    18431e78419aa platform/x86: ISST: Use PP level enable mask
    3f3600aa854d2 platform/x86: ISST: Validate parameter for frequency and priority
    e488cb0cde8b1 platform/x86: ISST: Process read/write blocked feature status
    7bf73ef7483ae platform/x86/intel/tpmi: Move TPMI ID definition
    34b92575704f9 usb: dwc3: gadget: Fix use-after-free in dwc3_gadget_free_endpoints due to race condition
    57cd0bfc6e591 ALSA: hda/ext: preserve PPLCCTL bits when clearing reset
    075b0e25733c2 ALSA: hda/realtek: Enable micmute LED on HP EliteBook 6 G1a p/n: AD3Q9ET#UUG
    3c7850bc6a8a5 nfsd: use test_and_clear_bit for somebody_reclaimed to prevent lost update
    a48fec48daa80 nfsd: dedup nfs4_client_to_reclaim inserts
    5e6bd7df5d191 svcrdma: Clear sc_cm_id when ADDR_CHANGE replacement fails
    107a3765f58d1 futex: Sanitize and document task_struct::futex::state transitions
    b0db388fd3aed i3c: master: Fix potential UAF in i3c_device_uevent()
    5a346e8fda614 btrfs: do not overwrite NODATASUM flag when removing NODATACOW flag
    ffdbb5d3be1a2 scsi: qla2xxx: Clamp max_npiv_vports to VP_CTRL bitmap capacity
    c7e99baf0310b module: validate string table section types
    715505d5b9b12 module: Factor out elf_validity_cache_index_str
    e9945481c53fd module: Factor out elf_validity_cache_index_sym
    2e8ff3c2d38f9 module: Factor out elf_validity_cache_index_mod
    5896aa692c3c5 module: Factor out elf_validity_cache_index_info
    f27b3a30560b1 module: Factor out elf_validity_cache_secstrings
    bb75bb70e131f module: Factor out elf_validity_cache_sechdrs
    e28fafcd48f49 module: Factor out elf_validity_ehdr
    c3f11e4add2cd module/kallsyms: fix nextval for data symbol lookup
    7cdc4ce356583 module: Use RCU in find_kallsyms_symbol().
    0bc560f879308 f2fs: dirty directory inodes on mtime/ctime update
    22674bf81e48d HID: input: read battery capacity from its actual report offset
    4ba5d83bca1ad HID: nintendo: register input device after capabilities are set
    6e40f5cd47eed mm/page_vma_mapped: use huge_ptep_get() for hugetlb
    b9e9c11e15ce6 mm/migrate: use huge_ptep_get() in remove_migration_pte()
    6f9555276ac2b mm/rmap: use huge_ptep_get() in try_to_migrate_one()
    1257517d843fc mm/rmap: use huge_ptep_get() in try_to_unmap_one()
    15497920b994a mm/slub: fix missing debugfs entries for caches created before sysfs init
    15b8844943e91 PCI/AER: Emit TLP Log only for unmasked errors
    f352be71132dd PCI/AER: Fix mapping of errors to agent & layer
    8d21f5541883f KVM: SEV: Drop FOLL_WRITE for encrypted region registration
    d04bb7cb9a15c KVM: x86: Check EFER validity on KVM_SET_SREGS*
    95069edbe983f KVM: x86: Always initialize EFER reserved bits on vendor initialization
    8ec16a837dca3 platform/x86: lenovo/ymc: Only match lower byte in WMI lid switch query response
    e3c7a7418e14b KVM: nVMX: Decouple INVVPID operand checks from flushing of vpid02
    6871a4202b04c drm/sysfb: simpledrm: Improve framebuffer-size validation
    612dd4939bcc7 mtd: rawnand: pl353: Make sure we use the monolithic helpers for raw accesses
    880b6eac85321 mtd: rawnand: pl353: Add message about ECC mode
    7c866852247f0 sctp: auth: discard auth_chunk when skb_clone fails
    bbf19c3bb5a67 netfilter: ctnetlink: do not expose expectation DEAD flag
    bc7ca3a808436 netfilter: nf_conntrack_expect: add and use nf_ct_expect_related_pair()
    098da307584b0 wwan: wwan_hwsim: Pin module for debugfs file operations
    744d27de2819b udf: fix return value for non-recorded-allocated extents in udf_map_block()
    4b9f270fa78fd thunderbolt: Do not RPM complete unrelated subtrees on unplug
    6d2fac4a7838b ocfs2: publish the filecheck owner before adding sysfs attributes
    8c8f39e55c962 ocfs2: pin owning modules for open debugfs files
    04b958506a00e ocfs2: drain quorum work before removing the cluster
    13dd8af7b39a9 ocfs2/dlm: drain join handlers before releasing module text
    d1b9323203bff net: usb: pegasus: do not advance rx_skb->data on dropped frames
    195b61e4067a3 net: ipv4: add zero check for snd_cwnd_clamp
    c6791aabde0e8 media: go7007: only set audio_enabled if go7007_snd_init() succeeded
    3227c593dad73 media: em28xx: reject audio endpoint with zero packet size
    8d3f718f38dce media: cx88: Disable PCI device on MPEG initialization failure
    b4debc9609e9e libceph: bound mon_command ack decode to front len
    6ef8edb678cef kcsan: Avoid division by zero in kcsan_prandom_u32_max()
    803f83a435970 kcov: ignore an out-of-range comparison count in write_comp_data()
    4ec54ab76c627 ceph: fail readdir when the MDS reply carries no dirfrag
    178c924e42afb blk-crypto: fix NULL deref and UAF in __blk_crypto_evict_key()
    3c4ab8a1fd2e6 media: em28xx: use video_unregister_device for radio_dev
    85a0f6327312f ALSA: usb-audio: Add native DSD support for Cambridge Audio streamers
    e39c10502e165 spi: cadence-qspi: Fix status polling with octal DTR chips
    cfeb9c85441d9 ALSA: hda/realtek: Add quirk for ASRock NUC BOX-358H
    65505aedecfb8 net: usb: qmi_wwan: add Rolling Wireless RN947R
    5625dcc80cedd usb: mtu3: Fix double dereference in TP_printk
    45f3088a96cf7 ALSA: hda/realtek: Add mute LED quirk for HP Pavilion 14-dv1001TU
    0ddb46df8faa4 ALSA: hda/realtek: Fix speakers on ASUS PM3406CHA
    d4f5ccf3de4cd ALSA: hda/realtek: Add quirk for Acer Nitro AN515-45
    887190aaddb13 ALSA: hda/realtek: Add quirk for HP ENVY 13-aq1xxx
    f5fe8b2d09ac7 ALSA: hda/realtek: Add mute LED quirk for HP Pavilion 15-ec1xxx
    f2a5078c3b787 ALSA: usb-audio: Add mixer mapping for MSI MAG B850M MORTAR WIFI
    f56bc0794489d ALSA: hda/realtek: Limit internal mic boost on HP Pavilion 15 (103c:2164)
    1a874764e552d ASoC: Intel: bytcr_rt5651: Add quirk for Chuwi Hi8 with generic DMI strings
    4c3a1bb2ab3eb ASoC: amd: yc: Add DMI quirk for Lenovo V15 G6 ARP
    0cd396df84ca9 gpio: mvebu: keep resume masks within the irqchip cache
    7bfb4357dc8fb ASoC: amd: yc: Add Lenovo ThinkPad E16 Gen 2 (21JN) to quirks
    91491fbf20187 HID: roccat: fix locking in roccat_connect() and roccat_disconnect()
    8b3b17e3a7e88 nvme-fc: do not warn on controller removal race
    5259679791fe2 HID: i2c-hid: Add i2c-hid-quirk-bad-input-size quirk for 0911:5288 device
    c468834d983b7 ksmbd: handle allocated range queries on dense files
    ef371164970fb netfilter: tproxy: use DEBUG_NET_WARN_ON_ONCE for protocol fallbacks
    92517d0a7954c ceph: fix use-after-dereference of NULL ci in __ceph_remove_cap()
    8495d15e29eb8 ASoC: amd: acp-config: Add HVY-WXX9/M1060 DMI quirk
    0f9596a066071 ALSA: hda/conexant: Always enable the headset-mic pin on plugin
    2d44674c1e43d ceph: do not cache negative dentries for snapped directories
    bc9f20604a3b8 ALSA: usb-audio: Skip mixer creation on M-Audio Venom
    c87b490a9301a tpm: tpm_tis_spi: fix nodef CR50 tpm_tis_spi_resume is null
    91b5f8bf1af61 HID: multitouch: Fix stale MT slots when contact count drops to zero
    54268b468a305 HID: i2c-hid: Add a quirk for a Cirque I2C device.
    6bfd47562b6d5 ASoC: amd: yc: Add DMI entry for Alienware m18 R1 AMD
    6adab98b11cde fuse: zero the partial EOF page when extending a file
    1faca817250bc ALSA: hda/realtek: Add quirk for Lenovo IdeaPad Slim 3 15ABR8
    be1678cdf7e30 net: stmmac: fix device node reference leaks in stmmac_mtl_setup()
    0f73bf7e1ab7c fbcon: Fix KASAN slab-out-of-bounds Read in fbcon_prepare_logo
    533e25f035d86 docs: block: fix dead http link in blk-mq.rst
    dd86a7e151070 scsi: snic: Fix SCSI host leak on workqueue allocation failure
    8fdeeb7b5ee18 ALSA: usb-audio: Add iD14 MkI to monitor-mix volume quirk
    d1e1a27bf6233 f2fs: avoid setting SBI_NEED_FSCK on transient resize failure
    36ec432e6c2f5 ACPI: button: Add DMI quirk for Razer Blade Pro 17 early 2020 lid switch
    985e953dfe172 ksmbd: enable TCP keepalive for accepted connections
    a9eb90ab6b30b fbdev: platinumfb: add error checking for ioremap calls
    b4f459719974c fbdev: maxine: fix 64-bit build error
    e78224d5bfa72 rtc: brcmstb-waketimer: add missing MODULE_DEVICE_TABLE()
    64e257bd32ebb rtc: ds1307: fix RX8130 wakeup alarm WADA bit for day-of-month mode
    ab912bb24e672 virtio_ring: fix infinite loop in virtnet_poll_cleantx when device is broken
    d30615be0ef00 rtc: ab-eoz9: add missing MODULE_DEVICE_TABLE()
    55ed3e31fb619 virtio_balloon: warn on failed buffer add in tell_host()
    c05f0a51fd445 drm/radeon: fix internal display on iMac11, 1 (RV770/DCE3.1)
    c295c418c24c2 vdpa_sim: hold iommu_lock across dma_unmap passthrough transition
    ed6b63e3b5945 ASoC: codec: max98926: fixup invert setup mask
    fbaf976b88b77 net: stmmac: use dma_addr_t for DMA addresses
    76e689d57b6b7 smb: server: Free session data in user_session.c with kfree_sensitive()
    5408aeee32ec9 ksmbd: notify parent directory leases on child create
    41ad9c23d09d2 smb: server: Make sure that passkey is not leaked on the heap in user_config.c
    73e9c5652de9f ksmbd: honor client signing-required in all modes
    839c2a2f00161 ksmbd: reject blocking compound lock requests
    0b2cafe05531e ksmbd: fix AsyncId zeroed before use in smb2_lock() cancel response
    4eab2b0cbdd28 ksmbd: fix SMB2 byte-range lock end offset
    5c8fbd718000f smb/server: cancel async requests when closing connection
    eb61bc579f153 ksmbd: report actual xattr value length in stream enumeration
    ec1024305a266 ksmbd: skip fallocate for SMB2_CREATE_ALLOCATION_SIZE on a stream handle
    90903be9d64f3 ksmbd: allow FSCTL_SET_SPARSE without input buffer
    41fd5898cc182 ksmbd: honor byte-range locks for zero data
    daac970bd312d ksmbd: handle empty QUERY_ALLOCATED_RANGES output
    0584928c7eac0 ksmbd: return buffer too small for short security queries
    8377be2e2b8f0 ksmbd: fix durable handle v2 default timeout units (60 -> 60000)
    3d3e55bb2e935 ksmbd: allow I/O on directory named streams
    c619c4d357af0 ksmbd: preserve access denied status for copychunk
    a74bd91a94115 ksmbd: protect private extended attributes
    86e46c27cf6ea crypto: keembay - use crypto_memneq() to compare CCM AEAD tags
    31ab40ea80977 libbpf: Fix ring buffer consumer loop on 32-bit position wrap
    b24f1ef9fd783 crypto: sa2ul - use crypto_memneq() to compare AEAD tag
    4f3532de91b8e crypto: keembay - use crypto_memneq() to compare GCM AEAD tags
    163132eec4ca3 exfat: keep FITRIM within the requested range
    bf2e4108a8047 drm/virtio: reclaim pending vbufs before tearing down vqs
    07636b9e34a45 ALSA: usb-audio: Rename the Audient iD14 monitor mix volume control
    ee652b90e1746 ALSA: hda/intel: Add sanity check for BAR0 size
    802a08423a3a9 PCI: Avoid saving config space state if inaccessible
    2509a619af2ca ipmi: Fix leak in __ipmi_bmc_register
    887aa53a9b2f3 soundwire: dmi-quirks: Disable ghost Realtek on Asus ROG Zephyrus Duo
    d07a8b01f67f9 regulator: fan53555: Add support for FAN53555BUC23X type
    9740eb011c3ca hfsplus: validate extent record length before writing it back
    85fed1fa0c856 ALSA: hda/conexant: Add mute LED quirk for HP ProBook 440 G5
    a24dab4d3b5b6 alpha: run the remote RTC access in a worker, not an IPI callback
    926e3fad0d530 nvme: ratelimit the completion-path messages driven by device data
    6eef2ff9ddf22 nfc: nxp-nci: Add remove on IRQ error
    e04855be2f5e6 nfc: mrvl: spi: Unregister dev on allocation fail
    73f0569d89dd4 selftests: net: reuseport_bpf_numa: consider cpuless numa node
    f8eb6691aedbc apparmor: fix auditing of mount binary data
    843098feba371 tap: fix incorrect variable used for USO check in set_offload()
    07cdaeaa76308 nvme-tcp: look up host_iface in the current netns
    fb0c062027fb0 docs: cgroup-v2: fix stale "io" controller introduction
    29cbf19804204 selftests/net: fin_ack_lat: fix latency threshold typo
    e853f937c9fe8 nvmet: passthru: fix OOB reads when parsing ns id descriptor list
    4dfd5a32fc60d perf/x86: Free hybrid state on PMU init failure
    d186dde0a45c8 perf/x86: Unregister PMI handler on PMU init failure
    4ff6c42ae4057 ALSA: usx2y: Stop clearing urb->hcpriv before submission
    84e38301a8e82 fbdev: udlfb: validate vendor descriptor items
    31394bfb9fc5c fbdev: omap2: dsi: do not copy isr table
    07873e0618014 riscv: kprobes: Prevent probes in breakpoint handlers
    47ee4a3af597a net: pcs: mtk-lynxi: check regmap reads in mtk_pcs_lynxi_get_state()
    c8aab20deaedf Bluetooth: hci_event: fix out-of-bounds read in LE PA report reassembly
    e80d1f3b2bebf net: dsa: mt7530: error out on failed PHY_IAC command writes
    8049e4ed5ddb6 Bluetooth: hci_sync: Disable legacy instance's ext adv before setup snapshot
    dd7d03254fbd5 Bluetooth: hci_bcsp: validate received packet lengths
    58aaf43bf9811 Bluetooth: btrsi: Move set_bt_context after successful HCI registration
    745f0978a42bf ALSA: hda/realtek: Fix headset mic on ASUS Vivobook S14 S5406SA
    5e636d535f688 ACPI: APEI: Handle repeated SEA error storms
    8161a979ee026 drm/amd: Add DCN6 register headers
    80306e913d1ea btrfs: fix memory barrier order in reloc_root_is_dead()
    c09a3d8841162 Bluetooth: hci_nokia: validate firmware packet bounds
    bba2814469341 Bluetooth: btusb: Add support for 1357:c123 Realtek 8852BE device
    dc69c8c64aa03 selftests/ftrace: Force C locale in ftracetest
    43ef4401a6229 tools/lib/thermal: Fix misplaced extern "C" closing brace
    4762c450a3e63 md: add cond_resched() to md_do_sync()'s skip path
    4ee2f00186ea5 md/raid5: reject zero-sector reshape chunks
    b53c1b59d5804 ext4: guard against NULL s_group_info in ext4_get_group_info
    bb46da30d87b4 HID: rmi: check report length before trimming sentinel bytes
    5090f3149e273 arm64: mm: fix accidental linear mapping of no-map reserved memory
    516445f95a6b9 wifi: rsi: Fix types to appease CFI
    b591eb82682e8 soundwire: dmi-quirks: Disable ghost Realtek on Asus Zenbook Duo
    e48d71bd6d9a7 opp: Use clk_get_optional() to avoid leaving opp_table->clk as an error pointer
    868583d0b9ce1 ALSA: hda/realtek: Enable mute LED on HP Laptop 15-dy0xxx
    6eea9c03b28ec xsk: account ring allocations to memcg
    72e78f95056c7 net: usb: cdc_ether: add quirk for AMI BMC stale link events
    035cdf2da8cd9 net: stmmac: raise TX completion interrupt at the end of an xmit burst
    323f1ac6c860a wifi: mt76: mt7603: file buffered frames under the TID reported to mac80211
    01f239c69512d s390/dasd: Snapshot intrc before freeing the request block
    e6c67e7b09e9d kconfig: abort rather than loop for ever on EOF
    484a7370a7690 net/rds: unpin MR pages with unpin_user_pages_dirty_lock()
    44af50c7de50e net/rds: fix rds_message leak in the rds_send_xmit() drop path
    d3fe42567b1a8 net/rds: hold the socket while an rds_mr references it
    49e8ab6a3a1e0 net/rds: don't use unpin_user_pages_dirty_lock() from atomic context
    a31581ebe6bc6 HID: intel-ish-hid: ignore post-init ENUM_DEVICES from firmware
    6f66c8bea1180 HID: quirks: add ALWAYS_POLL quirk for AULA Mini 60 HE Pro Dongle
    53e0a1272a0e5 HID: quirks: Add ALWAYS_POLL quirk for Beitong BTP-KP20D dongle
    bf96b8d97130a HID: logitech-hidpp: Add support for G502 X Plus USB mouse
    2ef034c030f60 ALSA: hda/realtek: Add quirk for ASUS VivoBook M515DA/X515DAP
    79f2505126776 wifi: wilc1000: validate monitor transmit frame headers
    9e9b81b0afdd7 wifi: brcmfmac: validate msgbuf flowring IDs before use
    a326ce95d65c2 wifi: brcmfmac: Set DMA direction for msgbuf packet IDs
    70ebad4b997f2 wifi: mt76: mt7603: fix U-APSD service period termination
    704552bc9f53d wifi: mt76: set the EOSP bit in the QoS header of the last released frame
    313df729d8a71 wifi: mt76: mt7615: fix NULL deref in mt7615_mac_set_rates
    a9bc771257f7a perf: marvell: Cancel CN10K DDR PMU hrtimer on device remove
    c7806f576d7c1 netfilter: nf_tables: call skb_valid_dst() before skb_dst()
    dc8f4b1d10285 netfilter: conntrack: tcp: use UNACK timeout for non-closing RST packets
    d24fdd71491aa wifi: mt76: mt7603: add 0x7592 EEPROM chip ID
    e3a07b2c8e8b5 wifi: mt76: mt7921: fix memory leak when skb_linearize fails in mcu rx event
    07c6b90c73ad2 wifi: mt76: mt7915: configure noise floor reporting on reset
    2cefb979208e2 wifi: mt76: mt76x02: report rx FCS errors to mac80211
    e5dc7c2834962 wifi: mt76: mt7603: free beacon SKB on error
    26eae8c984e92 virtio_console: take a kref in find_port_by_vq() to fix port UAF
    b3a40b493f7e6 nvmem: brcm_nvram: fix out-of-bounds access on malformed flash data
    20a6dc06b18b0 nvmem: brcm_nvram: reject empty NVRAM partition
    8954c54264af5 romfs: detect hard link cycles
    51d3ed942ff3b regulator: rt6245: Restore state on enable failure
    b4e511241027c mfd: axp20x: Preserve other control bits when powering off
    bb309a4233b3f ALSA: hda/realtek: add missing error checks for COEF index reads in alc269
    8bd37064cf839 mfd: ipaq-micro: Fix out-of-bounds stack read in ipaq_micro_str
    43f4ad91a083e fs/ntfs3: Fix memory leak in indx_find_sort()
    92d09a88ed8b2 ALSA: hda/realtek: add missing NULL check for codec->bus->pci
    7e749c50a5431 exfat: free new directory cluster if zeroing fails
    139cb2e2f1abd ALSA: hda/conexant: Add NULL check for dc_mode_path
    4f653f5b98b1b ata: ata_generic: Don't store pci_device_id
    3e01fa45d6c02 clk: tegra: support 48MHz clock for pll_p_out1
    1bc3c12131338 media: cx88: fix memory leak in cx8802_register_driver() error path
    827118bf1a46a clk: imx: imx8qxp-lpcg: add missing MODULE_DEVICE_TABLE()
    264fb33dca276 clk: imx: imx8qxp: add missing MODULE_DEVICE_TABLE()
    8363f8c7303c4 udf: bound lengthAllocDescs from unallocated space entry
    bb5583da28e75 udf: Fix bh leak for unallocated space entries
    deecbce5ae31a scsi: ibmvfc: free ibmvfc_target allocations with mempool_free
    2766df68ae434 scsi: ibmvfc: check for NULL evt in implicit LOGO and target delete path
    aa328b0767229 iommu/rockchip: Clear stale page faults before enabling stall
    7ba4e7392e4ac hsi: omap_ssi: remove debugfs on port creation failure
    0572c74f76689 firmware: imx: scu: manage mailbox channels and global handle
    b91527e9ee5a6 fs/ntfs3: load ATTR_BITMAP run extents from $MFT extension records
    c8ee9d5346826 fs/ntfs3: fix lseek EINVAL on sparse/compressed files with 64-bit clusters
    2dc5b86374467 ntfs3: fix info-leak in ntfs_rename()
    31c7be4a9e057 fs/ntfs3: reserve NUL byte when converting UTF-16 names
    97e30ef81adab PCI/portdrv: Allow probing even without child services
    e04bfc9abe962 soc: ixp4xx: qmgr: add missing MODULE_DEVICE_TABLE()
    59ddc2dceb4af bitops: make the *_bit_le functions use unsigned long
    4d0dd288a365f ext4: use FGP_WRITEBEGIN for tail block zeroing
    cbc02886b9710 ext4: check return value of ext4_get_block() in ext4_load_tail_bh()
    3cb327244fa9f wifi: ath12k: fix scan command endianness on big endian
    2eee6d9d7ae0c wifi: ath10k: trigger hardware recovery upon rx failures
    6f21e906f0d0f wifi: ath11k: validate regulatory capability phy_id
    5f95992448317 iommu/qcom: Publish pgtbl_ops before releasing init_mutex
    fa20a34736cc0 thermal: intel: int340x: clean up RFIM groups on DVFS failure
    ca60ef8477ad8 iommu/qcom: Enable clocks before hardware access in qcom_iommu_ctx_probe()
    bc129239405aa iommu/qcom: Check pm_runtime_resume_and_get() return in probe
    5215d2ff316fd drm/panel: simple: Add Kyocera tcg070wvlq panel
    2fca935836873 wifi: cfg80211: include cf1 offset when sending chandef
    488a253550385 riscv, bpf: Add support for BPF_MOVSX in RV32 JIT
    154a5a9bde5ae power: reset: piix4-poweroff: add missing MODULE_DEVICE_TABLE()
    051fea0bb42f3 net: prestera: ignore duplicate RIF destruction events
    3cf2456501604 net: sfp: add quirk for HORACO copper SFP+ module
    0134a1f0e62e7 power: supply: cros_pchg: unregister EC notifier
    2f0df431c1b08 riscv, bpf: Add support for BPF_SDIV and BPF_SMOD in RV32 JIT
    9554917319967 wifi: mac80211_hwsim: clear PMSR request state on abort
    3b83057f30254 wifi: mac80211: ibss: read deauth reason_code after frame length check
    817803ec87563 ext4: set EXT4_STATE_NO_EXPAND in ext4_evict_inode
    308bda0aa22f9 PCI: vmd: Handle BUS_RESTRICT_CFG value 3 for Arrow Lake-HX
    8b6898ac9b2c6 ext4: reduce max cluster size to match documented 256MB limit
    1e4b074ea8209 ACPI: FPDT: validate table and record lengths
    76fb35bcfc877 ALSA: hda: Check snd_hda_power_pm construct error before executing verb
    f22e1c8c956ad platform/x86: asus-nb-wmi: map ProArt key (0x8b) to KEY_PROG3
    5bb5d4e6a575d media: go7007: s2250: propagate control I/O failures
    98ee3b5871861 media: dvb-core: fix feed leak on failed DMX_ADD_PID
    c0baa6c3c4fbf wifi: iwlwifi: mvm: ignore sync frames when sync is disabled
    9fcc68cfb6797 driver core: attribute_container: Unwind device_add() on attr failure
    dc3c221ba693c PCI: switchtec: Add Microchip PCI1008 to NTB DMA alias quirk
    e899bbcdba1f9 PCI: switchtec: Add Microchip PCI1008 device ID
    377e59152444f misc: ibmvmc: reject oversized inbound messages
    d2b3bb35c07c6 ipack: ipoctal: add rwsem to guard against TOCTOU in remove path
    77c6177e35e1d misc: ibmvmc: release send buffer on write errors
    663b26b67ca11 greybus: manifest: validate string descriptor header
    c935a02b72571 misc: hpilo: validate device queue entries before use
    0677eb8745148 misc: genwqe: handle a first DMA address of zero
    8245a19258d84 misc: bcm-vk: validate write size before allocation
    d49057b768728 comedi: pcmuio: Add sanity check to interrupt handler
    68b8c3bb6d482 comedi: pcm816: Fix sanity check in interrupt handler
    6f649d7f26560 comedi: pcmmio: Add sanity check to interrupt handler
    1b2586295cc15 comedi: aio_iiro_16: Add sanity check to interrupt handler
    3fa5f9984275e comedi: pcm711: Fix sanity check in interrupt handler
    6c6c9f48cf452 comedi: dt2811: Fix sanity check in interrupt handler
    a524e4e79bde9 comedi: das6402: Add sanity check to interrupt handler
    6986c7160d61c comedi: quatech_daqp_cs: Fix sanity check in interrupt handler
    5c53356e3e344 comedi: pcm818: Fix sanity check in interrupt handler
    b23b9246c9f4a comedi: ni_at_a2150: Fix sanity check in interrupt handler
    d576c3c5d3ddf comedi: ni_atmio16d: Add sanity check to interrupt handler
    9f5bcd4793e13 uio: sercos3: add missing MODULE_DEVICE_TABLE()
    2446dc90cf736 USB: misc: uss720: Fix leak in get_1284_register
    b422d167e8a50 usb: misc: cypress_cy7c63: check result of IO
    eeeb4b7c8ea09 usb: musb: host: clear stale RX interrupt on three-strikes error
    81f7288598789 media: cec/core: drop cec_post_state_event call
    524df9f133811 media: cec: tegra_cec: don't break off msg on NACK
    92b44c0296fb7 scsi: qla2xxx: Handle INTx not connected while passing through
    87b133e0fb187 gpu: host1x: Wait for timeout worker completion on channel free
    e659c0100f613 tools/lib/api: Fix potential double-free from fdarray__grow()
    4ca0b2d797cb2 wifi: iwlwifi: mvm: reset the smart fifo state upon FW stop
    c21645a39f4b9 remoteproc: core: cancel crash_handler work in rproc_add() error path
    fabcb2fe35d98 remoteproc: qcom: Check subdev start status in rproc_stop()
    10ed511802329 media: go7007: avoid undefined shifts in MPEG-4 headers
    2849dc89bec60 media: cx18: stop VBI start-code scan before short tail
    caf28059bbd48 media: ivtv: stop VBI start-code scan before short tail
    9c806bdfd8bcd media: i2c: ov8865: Program the sensor on stream start
    55cdb530c42e9 drm/etnaviv: check all modules for idle after reset
    c2c5c593a406a media: i2c: ov8865: Drop the runtime PM usage count on stream failure
    f0c4d0055564f iwlwifi: dvm: add missing cleaup for on error path
    feab85e0695e9 nvme: bound ns descriptor header and body to identify buffer
    76dc7a949a995 soundwire: dmi-quirks: add a global ghost list
    de4976be5262a media: em28xx: use vb2_video_unregister_device
    4ee40968b6f10 media: em28xx: requeue buffers if start_streaming fails
    3664ff44e31a6 media: em28xx: dev_info->pr_info since dev has been freed
    d8fcb7e5b0c98 pmdomain: qcom: rpmhpd: Skip retention by default
    984ccda8f9852 crypto: keembay - add missing MODULE_DEVICE_TABLE()
    8a55b9eb7aa81 pinctrl: sx150x: add missing MODULE_DEVICE_TABLE()
    f9a52e814ced6 USB: gadget: inode: fix mm lifetime handling
    34e0ddfe9c924 usb_string_copy: Use kzalloc() to avoid leaking old data
    d3915fe79d912 usb: gadget: u_audio: clean up capture endpoint on feedback failure
    b671ca9a67a27 usb: fsl_qe_udc: check qe_alloc_request() failure in ch9getstatus()
    952811ec8f055 serial: qcom_geni: Disable closing_wait for console to prevent shutdown timeout
    90984ac128138 tty: serial: pch_uart: add check for pci_get_slot()
    20764c2d39c2d mmc: block: reject invalid perdev_minors before division
    00f94cdf96bbe media: v4l2-tpg: reduce stack usage for kasan builds
    e414d079539ac media: cec: tegra: add missing MODULE_DEVICE_TABLE()
    1e43798028ee0 rpmsg: char: Check for ongoing chrdev destroy
    fb2adca3b2457 PCI/ATS: Ensure pci_ats_supported() is PF-aware for VFs
    861b9f19eb4b7 ASoC: codecs: max98396: Unwind supplies on resume failure
    d4def361aad9f nvme: don't reference NS after unlocking in nvme_ns_head_ctrl_ioctl()
    74a184ea7c2ca drm/amdgpu/gfx11: WARN() rather than BUG() for invalid SDMA engine
    de6cd91a1e1e3 drm/amdgpu/atomfirmware: WARN() rather than BUG()
    0b386822d2c7f udf: avoid recursive s_alloc_mutex deadlock when freeing AED blocks
    bcaa4cce0edaa udf: validate extent partition references in udf_current_aext()
    05bbd027597fd staging: rtl8723bs: fix missing unregister_netdev on sdio_alloc_irq failure
    3429cbfa7fee3 nvme: zns: cap zone report nr_zones by DMA buffer size
    754ebdd70ed95 nvme-auth: use crypto_memneq for DH-HMAC-CHAP response comparison
    295c17eba3af5 remoteproc: core: Full attach detach during recovery
    5fc04e3ec3ccb clk: sunxi-ng: fix ccu probe clock unregister on error
    135c369f68909 mmc: dw_mmc: stop and complete DMA also in STATE_DATA_BUSY state
    562ef24f8eb1d mmc: cqhci: fix to missed endian conversions
    5f2786c6a7811 gpio: sifive: add missing MODULE_DEVICE_TABLE()
    2ce17ebd6c5fe dt-bindings: arm: qcom,ids: Add SoC ID for Snapdragon SDM 850
    3a8cec0660572 RDMA/rxe: Check PDs for memory window binds
    aa24e2bc8973b soc: qcom: socinfo: Add SoC ID for SDM850
    6e867f09fad9c iio: adc: max1241: add missing MODULE_DEVICE_TABLE()
    01be4f201999a block: reject block device inodes with i_rdev == 0 in lookup_bdev()
    404a7092a0152 wifi: rtlwifi: fix disabling of ASPM for RTL8723BE with AER flooding
    69aad38d51e0c wifi: rtlwifi: rtl8723be: Remove unnecessary irq save/restore in hw_init()
    007c34d6f4f1d dmaengine: dw-axi-dmac: fix __le32 on set of CH_CTL_H_LLI_VALID
    ac27d4b961a6a net: mvneta_bm: add suspend/resume support to prevent crash after resume
    ce63490eda44f dmaengine: pl330: remove debugfs file on teardown
    1de4a7f500a04 soundwire: dmi-quirks: Disable ghost Realtek on Asus Expertbook
    fb83841f7c32d netfilter: ebtables: bound num_counters like nentries in do_replace()
    4fe28c0bfec7c net: usb: rtl8150: handle link status read failures
    3430356610434 drm/amdkfd: add sanity check in svm_range_is_valid
    8cb025f8f1d61 drm/amd/pm: Validate legacy hwmgr PP table offsets
    1e94608dfd5dc drm/amd/pm: Validate Vega10 PPTable subtable bounds
    4a3158a38bdae drm/amd/pm: Validate Tonga PPTable subtable bounds
    6f67905ec308a drm/amd/pm: Guard VBIOS AC timing table walk
    089a9d2ad9209 drm/amd/pm: Validate Tonga PowerPlay state array bounds
    080a61a76a632 drm/amd/pm: Use uploaded size for legacy custom PPTable
    8b3b5db810268 drm/amd/pm: Validate pp_table header before reading size
    bb32770931e19 drm/amd/pm: Validate Vega hwmgr PowerPlay table bounds
    092f9e2b5cd9a drm/amd: Fix UBSAN array-index-out-of-bounds for Powerplay headers
    a0e997b006102 drm/amdgpu: Support some Barco AMD based graphics adapters
    1545e9e4e66de drm/amd/pm: validate vega10 profile mode inputs
    fd34e4e88b980 drm/amdgpu: Validate ATIF buffer length before use
    a5e0c0249c07a drm/amdgpu: Add checks to vbios fetch through ATRM
    34fb947241a51 i2c: acpi: Force ELAN1300 touchpads to 100 kHz
    ece71507bca1a spi: bcmbca-hsspi: return error from failed controller suspend
    1899f409cdbdb drm/panel-edp: Add BOE NE160QDM-NY1 panel
    6749705bbf198 spi: bcm63xx-hsspi: return error from failed controller suspend
    a3e00353b6687 spi: bcm63xx: return error from failed controller suspend
    e2b31b1f2b5bc spi: bcm-qspi: return error from failed controller suspend
    14315c137973c perf/x86/intel/uncore: Fix PCI PMU cleanup on setup failure
    8d673429bb991 fat: reject name longer than NAME_MAX in msdos_format_name()
    6aea47d37b692 perf/x86/intel: Fallback to sw branch type decoding if no hw decoding
    67e69ed790ded iio: accel: fxls8962af: clamp the device-reported FIFO sample count
    b493e60b9c0ef regmap: maple: Workaround for another false-positive compiler warning
    6097d28b157d5 ASoC: hdac_hdmi: Fix resource cleanup on probe failure
    51d97aeaf397b ASoC: tlv320aic26: remove keyclick sysfs file
    a65a2785ecc55 clk: zynq: handle kasprintf() failure in periph_clk registration
    aae0abc6e78b2 ASoC: sma1303: remove fault-check sysfs group on remove
    5c49e7fb0c938 irqdomain: Plug leak in irq_domain_alloc_irqs_locked() error path
    beec001345316 media: cec: stm32: return an error when log-address wait times out
    7b65b86030c1b w1: ds2482: add OF device match table
    383ce79236c51 gpio: pca9570: Use I2C match data
    12befcd2d7d4a drm/amdgpu: add bounds check to prevent array overflow
    db1ba9675cacf drm/amdgpu: add buf length check
    0632ac5c578fe drm/radeon: avoid double free in r600 DPM cleanup
    55ff65a8ee611 drm/amdgpu: Gate debugfs MMIO access on kernel lockdown
    c4204cf24ec44 drm/amd/pm: Validate OD DPM triples before mutating tables
    7c99bd6074a57 drm/rockchip: dw_hdmi: Use resume_early pm ops for system suspend
    beb5b8043a42d ALSA: line6: Clear prev_fbuf on capture buffer release
    c9d5bf6d5c9b8 ext4: validate readdir offset before accessing dirent
    9148199b5c3d0 net: gso: limit recursive IP-in-IP segmentation
    b0b23f598ba3f mm: vmscan: fix dirty folios throttling on cgroup v1 for MGLRU
    24ebd1c7cb543 mm/vmscan: wake up flushers conditionally to avoid cgroup OOM
    84e9363a611a1 lib/crypto: arm64: Fix lost Poly1305 carry when resuming NEON state
    846ab269dcc9c fork: don't create io threads once PF_POSTCOREDUMP is set
    a6b105726213d fork: move the coredump and exec checks into create_io_thread()
    960008c935409 exec: cancel io_uring requests before de_thread()
    146b22bb45702 kbuild: link-vmlinux.sh: improve detection of third pass requirement
    93d8906c4ed04 mm/damon/sysfs: put target pids for apply_inputs() failure
    f3b3b399842e4 mm/damon/sysfs: put target pids for damon_start() failure
    01da663cf9f92 KVM: arm64: Transfer the hyp stack pages out of the host stage-2
    99bddd24baaf4 ksmbd: wait for negotiation before receiving another PDU
    b44279042133d net: skbuff: propagate shared-frag marker in skb_zerocopy()
    acfd4904d2a51 xen-netback: Zero out sring pointers on unmap
    a51681116574b xen-netback: Fix XenBus connection failure cleanup
    73f789b2c6b78 x86/bugs: Mitigate TSA on AMD Zen5

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
---
 .../linux/linux-yocto-rt_6.6.bb               |  6 ++--
 .../linux/linux-yocto-tiny_6.6.bb             |  6 ++--
 meta/recipes-kernel/linux/linux-yocto_6.6.bb  | 28 +++++++++----------
 3 files changed, 20 insertions(+), 20 deletions(-)

diff --git a/meta/recipes-kernel/linux/linux-yocto-rt_6.6.bb b/meta/recipes-kernel/linux/linux-yocto-rt_6.6.bb
index 73f136c128..d4773414ce 100644
--- a/meta/recipes-kernel/linux/linux-yocto-rt_6.6.bb
+++ b/meta/recipes-kernel/linux/linux-yocto-rt_6.6.bb
@@ -14,13 +14,13 @@ python () {
         raise bb.parse.SkipRecipe("Set PREFERRED_PROVIDER_virtual/kernel to linux-yocto-rt to enable it")
 }
 
-SRCREV_machine ?= "259b95b0821202a0da8c3f8f5d571619e5f13b11"
-SRCREV_meta ?= "e6abd7216734dffc4233c1cba3d5ab79175d19aa"
+SRCREV_machine ?= "9639acaf6c7da5af09f93972993b4272d65854c9"
+SRCREV_meta ?= "ab2cab0741329d2c50e904ae0b854e33ef4eab57"
 
 SRC_URI = "git://git.yoctoproject.org/linux-yocto.git;branch=${KBRANCH};name=machine;protocol=https \
            git://git.yoctoproject.org/yocto-kernel-cache;type=kmeta;name=meta;branch=yocto-6.6;destsuffix=${KMETA};protocol=https"
 
-LINUX_VERSION ?= "6.6.162"
+LINUX_VERSION ?= "6.6.164"
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"
 
diff --git a/meta/recipes-kernel/linux/linux-yocto-tiny_6.6.bb b/meta/recipes-kernel/linux/linux-yocto-tiny_6.6.bb
index fe975d3e42..f33bba9848 100644
--- a/meta/recipes-kernel/linux/linux-yocto-tiny_6.6.bb
+++ b/meta/recipes-kernel/linux/linux-yocto-tiny_6.6.bb
@@ -8,7 +8,7 @@ require recipes-kernel/linux/linux-yocto.inc
 # CVE exclusions
 include recipes-kernel/linux/cve-exclusion_6.6.inc
 
-LINUX_VERSION ?= "6.6.162"
+LINUX_VERSION ?= "6.6.164"
 LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"
 
 DEPENDS += "${@bb.utils.contains('ARCH', 'x86', 'elfutils-native', '', d)}"
@@ -17,8 +17,8 @@ DEPENDS += "openssl-native util-linux-native"
 KMETA = "kernel-meta"
 KCONF_BSP_AUDIT_LEVEL = "2"
 
-SRCREV_machine ?= "ad54989725c77d1d5312143337fa27111fc552b1"
-SRCREV_meta ?= "e6abd7216734dffc4233c1cba3d5ab79175d19aa"
+SRCREV_machine ?= "c386319ce606f83186e7a98eb2634438871aa04f"
+SRCREV_meta ?= "ab2cab0741329d2c50e904ae0b854e33ef4eab57"
 
 PV = "${LINUX_VERSION}+git"
 
diff --git a/meta/recipes-kernel/linux/linux-yocto_6.6.bb b/meta/recipes-kernel/linux/linux-yocto_6.6.bb
index 32180461f6..ff071f95a9 100644
--- a/meta/recipes-kernel/linux/linux-yocto_6.6.bb
+++ b/meta/recipes-kernel/linux/linux-yocto_6.6.bb
@@ -18,25 +18,25 @@ KBRANCH:qemux86-64 ?= "v6.6/standard/base"
 KBRANCH:qemuloongarch64  ?= "v6.6/standard/base"
 KBRANCH:qemumips64 ?= "v6.6/standard/mti-malta64"
 
-SRCREV_machine:qemuarm ?= "998bdbd96cbad13521429c68b3563c11e3a467bf"
-SRCREV_machine:qemuarm64 ?= "cd681556b87360f7c06f363e014ae9b45c7cdaa6"
-SRCREV_machine:qemuloongarch64 ?= "4631166882bfa8bade7427e732d9fdd64ec98c2b"
-SRCREV_machine:qemumips ?= "3bd41d59cf64bbf5148da6494cda59b9699e6552"
-SRCREV_machine:qemuppc ?= "2044f334db4be041f163eeeb1823d250910b7c34"
-SRCREV_machine:qemuriscv64 ?= "4631166882bfa8bade7427e732d9fdd64ec98c2b"
-SRCREV_machine:qemuriscv32 ?= "4631166882bfa8bade7427e732d9fdd64ec98c2b"
-SRCREV_machine:qemux86 ?= "4631166882bfa8bade7427e732d9fdd64ec98c2b"
-SRCREV_machine:qemux86-64 ?= "4631166882bfa8bade7427e732d9fdd64ec98c2b"
-SRCREV_machine:qemumips64 ?= "de116283909c1f4a20cafc24d9aaca1b2cd0f002"
-SRCREV_machine ?= "4631166882bfa8bade7427e732d9fdd64ec98c2b"
-SRCREV_meta ?= "e6abd7216734dffc4233c1cba3d5ab79175d19aa"
+SRCREV_machine:qemuarm ?= "fdf51fe113a63694956b9bae5a25dc39c988baac"
+SRCREV_machine:qemuarm64 ?= "65d4e1efb45c23e837ec7cf03b3414f593c64ba2"
+SRCREV_machine:qemuloongarch64 ?= "563acb42acd3c80b646a57aab9f541b37523e0f5"
+SRCREV_machine:qemumips ?= "1273b41b6e842cef234f9fe5f73d6084d4a2c991"
+SRCREV_machine:qemuppc ?= "74012d02230e1c54701e371ab8df8351268ce212"
+SRCREV_machine:qemuriscv64 ?= "563acb42acd3c80b646a57aab9f541b37523e0f5"
+SRCREV_machine:qemuriscv32 ?= "563acb42acd3c80b646a57aab9f541b37523e0f5"
+SRCREV_machine:qemux86 ?= "563acb42acd3c80b646a57aab9f541b37523e0f5"
+SRCREV_machine:qemux86-64 ?= "563acb42acd3c80b646a57aab9f541b37523e0f5"
+SRCREV_machine:qemumips64 ?= "9b80803ae6da0651fb08196d93bd05b379d3a98e"
+SRCREV_machine ?= "563acb42acd3c80b646a57aab9f541b37523e0f5"
+SRCREV_meta ?= "ab2cab0741329d2c50e904ae0b854e33ef4eab57"
 
 # set your preferred provider of linux-yocto to 'linux-yocto-upstream', and you'll
 # get the <version>/base branch, which is pure upstream -stable, and the same
 # meta SRCREV as the linux-yocto-standard builds. Select your version using the
 # normal PREFERRED_VERSION settings.
 BBCLASSEXTEND = "devupstream:target"
-SRCREV_machine:class-devupstream ?= "5139929c698c273e07cb0635732f6a918a7b8e78"
+SRCREV_machine:class-devupstream ?= "5988c32aec6c8c13172e7cbec889a6f68e1baf6c"
 PN:class-devupstream = "linux-yocto-upstream"
 KBRANCH:class-devupstream = "v6.6/base"
 
@@ -44,7 +44,7 @@ SRC_URI = "git://git.yoctoproject.org/linux-yocto.git;name=machine;branch=${KBRA
            git://git.yoctoproject.org/yocto-kernel-cache;type=kmeta;name=meta;branch=yocto-6.6;destsuffix=${KMETA};protocol=https"
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"
-LINUX_VERSION ?= "6.6.162"
+LINUX_VERSION ?= "6.6.164"
 
 PV = "${LINUX_VERSION}+git"
 
-- 
2.43.0

