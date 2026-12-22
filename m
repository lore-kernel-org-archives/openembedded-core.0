Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.63117.1797898949015814558
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=MRYgy/Qz;
 spf=pass (domain: smile.fr, ip: 209.85.128.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so2703315e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898947; x=1798503747; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6twA4JrfZeavYBnbQE7HFxK/Yg7M9ujP5nokFKEeRpM=;
        b=MRYgy/Qz0wVs82lSkJ5/T25BMWJdvCkqQF3uCBoFRTwQ4sWLRA598fIK4hM80bq2WI
         Zw+/FKZ0CVnFINk1S7/WQkBH0TZn/ynWzwzhZqovjAWGZHx21+hPxe1RBQb7KoGo/jIH
         Im1ZHSm2cWMH1woOOPMpNQu0mPidAj0wxnQT3Q1mCJBQ1l7lM0x7jg3gw3kvhuVauVSZ
         ZPR7K4foyDpmhEYM42EEpVhucaofhRA7WWJdz8IZ+mLsTrFk7G817TO/zdY7pHl4zkF7
         0A52gvMFixofjzpmyY6xvLUQqlVph+/z/Lkqi3p39U6DnWRkghp3ASvBjoeIc4GO71Lc
         egfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898947; x=1798503747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6twA4JrfZeavYBnbQE7HFxK/Yg7M9ujP5nokFKEeRpM=;
        b=JMShdc9KUK0/WmxCiQ4RuMEgpJYpbsMfj+T4t2hf10SAqJgWqe/jAAMLaVzZ/1BQNo
         GcsWdRk6lOafvU3lBYlNUIZe5kQnUFYSabzzV4lUjob2n7uckl2BR7LOMyibmG2Mf/jA
         d2zOw9x0rR39kP3ppHNoVpkaHXxU0sXyIOjUxWUn1zYr/bc6k6u6a8Ku3zO3nTgbzoSr
         o36AZFwxnp6/HE4pfID+kUi608AVaH//r45tg9BOQsYRlmHZGXd79cduZ8VpQicPpHfy
         +/tQ17rzaU4W8saTqwLcl0uHSr9MkhoEntWlGMOUljX3nxJPhzX7Phkq91KRzudibgnc
         Nweg==
X-Gm-Message-State: AB4q+uGG8/EUC9OWS85U91LKxtorZ+HwwUlePhwAqL7AwUX63YVV2usY
	Mk+WyKaLN21NPlmFATBVyoJ9HlcnL9jcV4kUAoMTK6RfzhOKywRGGQICV22sfCxGidWU4M5F6lc
	y4NZGAnk=
X-Gm-Gg: AZFdTZcp+ldGunhaoG7PsEIC6VjY3W8WFV3sX3KWV5CyItHSHcLcIJAY7Q6KCYPEooT
	Qy8u4bzg7R09eACGChisyrzuzmUfouxGhQ9fvZbnas2W9v6zzcKM4vf9OkZVWH89pGd8eSizcAb
	sj6EeWoAT51tCKvltSZBrrPEfRtXUH63JNRIzUztePdpkzfHxQXO2oFFdhLoMMSa9Hjwuld7xVR
	bWQOH3Oya5npmbTKb4R4WscmCkeESxvuaTwHiywOjIq9xjpDXSfpYAetnMhwXyn0+XUr0a8fjyF
	zDAfHNhbAasVwFYF9E0UJX4Qvxuqu68NkCmIbq1ZQ3H22FORnkS+Orio6+qNyqnAkD5zSzxvYu+
	nGSS3EZ9oPrFYQr0n3M1PRxBnjYrSf5FiH3vun5LhhIvx11G2oK8Apz0vFn4k8OTMyZUtMh6gR0
	vihPbxMFOQVlLwvk7N7urS+HEYnFhoW+JhX3Dmc8xXxjvUB0jE02dC4FifNBz2455NDDIcO/+Ck
	ZSbsXk8qq72vxpHtX4wurT+kh2xv3zSnScyo8sBtwfAf4h/Oar11CCWANjI38Dtd4Q+p+gzzmH3
	EMqcDuBpTPQOE5yyFNqbgbHlu8+jp44HUlp5jlI/Y2jnjaQc8ddCEW162E69bJWQJNiD4NypvIH
	sg5s/JM6I7TbedjoQM9e1Ddkh+VCMOKd33ATShvp1Qx9Bqz7Aqw==
X-Received: by 2002:a05:600c:1989:b0:4bd:b2e4:98a1 with SMTP id 5b1f17b1804b1-4bdcf8aae73mr6056705e9.14.1797898946446;
        Mon, 21 Dec 2026 16:22:26 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.25
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:25 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 03/34] linux-yocto/6.18: update to v6.18.67
Date: Tue, 22 Dec 2026 01:21:35 +0100
Message-ID: <c931906f1d085682003ddef9aa4eb440248f74ea.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253509
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

Updating linux-yocto/6.18 to the latest korg -stable release that comprises
the following commits:

    18432203ad73e Linux 6.18.67
    a3570b31e9ab2 Revert "mm/hugetlb: refactor code around vmemmap_walk"
    32d52082917f9 smb: client: don't spend read retries on reads cut short by a reconnect
    b073fe3bfcc1d smb: client: don't give up writeback on the first replayable error
    0d42ad3c875b4 smb: client: don't retry failed writes forever regardless of mount options
    b3e34f0b8c89d smb: client: let umount -f abort retried reads and writes
    7a67dab246678 smb: client: set replay flag on the read send-error retry path
    2d28e90a44ff2 ASoC: qcom: audioreach: use a 32-bit container for S24_LE PCM
    6cf6073ac5199 dma-pool: release CMA pages on atomic_pool_expand() error path
    ea24a69e87e78 dma-pool: fix page leak in atomic_pool_expand() cleanup
    bfc6a656a0cd9 dma: swiotlb: Round restricted DMA pool size down to IO_TLB_SEGSIZE
    03cfbbf124233 fbcon: Avoid cancel_delayed_work_sync() in atomic context
    00c9dbcae6525 fuse: set dentry epoch before making the dentry visible
    52b80c61c3d6b drm/i915/dsb: Realign GOSUB only for QW slots 6 and 7
    629c8479c140a drm/i915/psr: Clear CFF state on flip flush
    0cabc087250bc drm/i915/ptl+: Fix TypeC detection for eDP on port B
    7f845be9981cb drm/i915/tc: Add separate intel_tc_phy_port_to_tc() for TC DDI/PHY ports
    b84bd340106a2 drm/sched: Ensure stopped entity cannot be re-added to the run-queue
    d76da1c972cdc drm/syncobj: Limit the number of handles and use kvmalloc for user-sized arrays
    4919b85baaa9e drm/xe/dma-buf: Validate BOs on export to charge the exporter
    f89d353bbac1b drm/xe: Don't abort the shrinker walk on -EBUSY
    eeae65c18e188 drm/xe/shrinker: Take a runtime PM ref before shrinking non-system memory
    8bf0314ae3b79 drm/xe/xe3p_lpg: flush shrinker bo cachelines manually
    37696647b3fd3 drm/amd/display: Don't warn about vendor infoframe for non-infoframe sinks
    8ef79f839f967 drm/amd/display: Keep FreeSync flip timing across plane resets
    293348e3554e0 drm/vc4: Look up the async page flip fence before committing the flip
    3373b2d4a24c3 drm/vc4: Rebuild the V3D interrupt mask on every power transition
    4968e6ac515ca drm/vmwgfx: validate backup buffer size in command buffer processing
    171bf9e294b53 drm/xe: Unwrap sync fences before adding them as job dependencies
    dc80f86591062 hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126
    f64c8d255dd9a maple_tree: update internal warning and bug_on code
    2a4cdc0bf6229 i40e: avoid resetting BQL state when freeing temporary Tx rings in set_ringparam
    5098dedeb80b4 i40e: fix freeing of TX rings on RX allocation failure
    a0f907d3d8802 landlock: Fix layer composition of LANDLOCK_ACCESS_FS_REFER
    bf8e5fbc5d73f ipvs: skip cport 0 connections in ip_vs_conn_out_get()
    00861c32297a1 mm/huge_memory: prevent losing PG_waiters in __split_folio_to_order()
    e74cb4f960b33 mm/kasan: detect double-free involving kfree_rcu_sheaf()
    82ee55fb5b646 mm/vma: undo userfaultfd unmap preparation when unmapping fails
    ce68ec5e71b93 ring-buffer: Do not check si_mem_available() before deferred init completes
    e846646f400ad riscv: mm: reserve the DTB before scanning reserved memory
    b6f68a62ed710 riscv/mm: fix hotplug page-table destructor handling
    5fc2d9931f418 riscv: convert pgtable_l4|l5_enabled to inline function
    06238a31afe65 userfaultfd: clear uffd state in child PTEs if uffd is released during fork
    ec968b556ceb1 userfaultfd: validate the whole range before changing write protection
    3478389da17cd net: stmmac: dwmac1000: stop hardware from dropping checksum-error packets
    769b5374f7993 nvmet: use GFP_KERNEL for PR allocations
    85e3fb35278fc scsi: ufs: sysfs: Propagate runtime PM resume errors
    556e9621e7555 scsi: ufs: core: Introduce function ufshcd_query_attr_qword()
    583484a3f8fe7 smb: client: do not let the server grow a write subrequest
    fe451b306e65b cifs: make retry logic in read/write path consistent with other paths
    2cdde4edb301d smb: client: fix busy dentry and inode on unmount from late oplock break
    fd2b7dbc4726d smb: client: fix busy dentry on unmount from persistent handle reopen
    13185435c68b9 drm/gud: fix potential divide error due to optimisation
    ece1c07224681 gpiolib: free the label of lines released after their chip was removed
    4604b398d2bf2 gpiolib: wait for pending label frees before cleaning up desc_srcu
    7a50ca796e491 gpiolib: don't overwrite the entire flags field in gpiod_free_commit()
    2635fd8ce3907 gpiolib: clear debounce period before the "requested" flag
    dffe3d96865dc drm/amd/display: Saturate refresh rates in v1/v2 FreeSync infopackets
    4d67f97101801 drm/display: bridge-connector: attach the encoder to the created connector
    77af1f56b6049 direct-io: remove IOCB_NOWAIT support
    ae8d2e1e25c05 nvme-tcp: consume TLS records without application data
    1ed7563c8c148 nvme-tcp: move the TLS record read loop into a helper
    02cf09262b613 nvme-tcp: use an aligned buffer for the TLS record type
    99598587d1b17 x86/rust: use `-Zindirect-branch-cs-prefix` for RETPOLINE builds
    b06f7929cfc7d accel/rocket: Fix drm_mm UAF on close vs in-flight job
    cbe5124f218e0 accel/rocket: put IOMMU domain on BO creation failure
    2f168d9bd3dca drm/amd/display: Add the AUX backlight minimum once on the custom curve
    a77a5097b59d4 scsi: target: iscsi: reject invalid size Extended CDB AHS
    3245d6da061e0 xfrm: interface: drop non-IP packets before pskb_inet_may_pull()
    0af876c2d5fa2 ext4: fix OOB memmove in ext4_xattr_set_entry
    89271202db7b0 KEYS: Use kfree_sensitive() in keyctl_pkey_e_d_s()
    37f8e87923a53 KEYS: trusted: Update static calls before init
    5d584c198740d KEYS: serialise key instantiation against keyctl_chown_key()
    783438ec8e6f3 KEYS: Fix userspace buffer overflow in keyctl_pkey_e_d_s()
    1359cff96b6d8 KEYS: Fix crash on big_key read
    5e6bf97cbe0e3 KEYS: Fix asym key overflow in keyctl_pkey_verify()
    88bf3e17c45c3 ALSA: hda/realtek: Fix duplicate LEDs on HP Spectre x360 16-f2xxx
    aaab0fcca9ddb ALSA: hda/realtek: Add quirk for HP Spectre x360 2-in-1 Laptop 16-f2xxx
    ffe86193282f9 ALSA: hda/realtek: Enable mute LEDs on HP Envy x360 15-ew0xxx
    7e58d0fc8ec8a ALSA: hda/realtek: Fix headset mic on ASUS Zenbook S 13 UX5304MA
    cb22158b9bfb3 ALSA: hda/tas2781-spi: Set tas_hda->dev in probe
    c2893268c48ac ALSA: oss: Fix deadlock at unregistering (again)
    c498fa8eaf2f4 ALSA: fireworks: Abort the transaction on a bus reset
    67b2ad77221ae ALSA: firewire-lib: Abort the FCP transaction on a bus reset
    5356bf71c5a19 usb: gadget: f_uac1_legacy: fix double close of the ALSA devices
    4034f5cba48c6 i915/vma: use kfree_rcu to make sure vma are freed after a rcu grace period
    a35c0271da1fd vhost: reject used ring batches larger than the ring
    d9fc91d2372c6 Revert "vhost: split out-of-order used ring batches at every wrap"
    82141e2bf67dd vhost: Run TIF_NOTIFY_RESUME work in the vhost_task loop
    81bad09bf7613 vhost/net: Fix receive queue test in busy poll
    3b3f5f30f8d06 drm/imagination: Set scheduler timeout period higher than Firmware timeout
    92ddf80ae35ba sched_ext: Enable tick for finite slices on nohz_full
    a7205ab57f934 wifi: rtw89: modify active scan rule for 6GHz band
    04f935da45e29 ASoC: SOF: Intel: lnl: Enable offload for UAOL link
    fe78bd07cd182 ipv6: Flush exception route while replacing nexthop.
    83435fbfb16eb ipv6: Remove FIB6_EXCEPTION_BUCKET_FLUSHED.
    dccd7fc8df96f mm/gup: limit pagecache folio refcount when grabbing references
    84e1b13832a5b mm/mmu_gather: flush pending references early before the folio limit
    d7c8077725715 mm: limit pagecache folio refcount when splicing into pipes
    5cb5dac29f4bd mm: limit pagecache folio refcount when mapping pages
    8c4677a1b2f8e vdso/math64: Use OPTIMIZER_HIDE_VAR() in __iter_div_u64_rem()
    f4446ad7a5cae futex: Fix private hash use-after-free on resize
    7fa6e910d454a rose: say when we are busy, and leave the busy state on read
    8ae0e5ec3bdb9 rose: acknowledge delivered data before resetting a call
    98c8316e57975 ax25: leave the busy state when the application reads
    b862ae7174633 mkiss: leave the escaped state on any byte after FESC
    ba68d13fd91ea netrom: leave the busy state when the application reads
    8d1a80d45f1bb netrom: bound the resequencing queue while we are busy
    8b5f10cc2aadd netrom: clear the choke flag on frames sent again
    8de04c2037400 Revert "drm/rockchip: dw_hdmi_qp: remove now-redundant call to drm_connector_attach_encoder()"
    363b93ded11c0 tracing: Take trace_access_lock() in tracing_buffers_ioctl()
    2b17c05fdf166 tracing: Ignore .function on the function trace event
    ca9193a55c67f tracing: Drop the synthetic event ref when clearing hist triggers
    ea19e9b67ac02 tracing: Do not allow user events to add a system name
    0674cfb0bf772 tracing: Avoid undefined shifts for zero histogram map size
    19af5a266750b tracing/filters: Treat zero-length dynamic strings as empty
    49795ad57fb5e tracing/filters: Handle out-of-range CPU for OP_NE in cpumask comparison
    19ecab2501f09 tracing/filters: Fix MATCH_END_ONLY regex matching for fixed-size strings
    df5b28e0af4ae tracing/filters: Fix false success return in process_system_preds()
    957038d215cc3 tracing/filters: Check for missing operand after operator in parse_pred()
    43b5cc7366803 tracing/user_events: Don't free an event that a dynamic event still references
    3763a1d900ad2 tracing/osnoise: Don't start a kthread in timerlat user-space mode
    6ecc1dfa993d7 smb: client: fix times assignments in cifs_posix_to_fattr()
    b79fe00579e9e smb: client: fix negative timestamps being read from smb
    bd6f419526b52 smb: client: fail SMB2 responses with a bad signature
    ca9a488636513 smb: client: convert path_consumed to mount charset units
    5155d8c03827d scsi: ufs: core: Introduce ufshcd_rpm_resume_and_get() helper
    79099cc1e078d scsi: ufs: bsg: Abort ufs_bsg_request() when runtime resume fails
    0de8dc44cf5f0 scsi: target: iscsi: Check for existing sessions only after authentication
    24b9a33b11cfd scsi: target: Fix NULL pointer dereference in target_dev_alua_lu_gp_store()
    33f3e7edbf2f7 scsi: target: Fix NULL pointer dereference in core_alua_do_port_transition()
    a3fb9c2cda65d scsi: target: core: Parse APTPL res_type and res_scope as hex
    f62d24c7b0a51 nvmet: zns: return the namespace lookup error for Identify
    61a535bf04c9b nvmet: zero the entire Get Log Page transfer buffer
    5f25062741d23 nvmet: use overflow-safe range checks in the file backend
    9a12669e2c085 nvmet: roll back queue bindings on connection failure
    fc0ed3dd66df8 nvmet: handle short reads and writes in the file backend
    8362a79c8f1b5 nvmet-tcp: only wait for in-capsule data for inline SGLs
    33362ab247c49 nvmet-fcloop: free the LS request when delivery fails
    9233dbf9e7d64 nvmet-fc: reject duplicate queue IDs on Create Connection
    dc8cce854f5dd nvme: stop asynchronous event work before ANA teardown
    aef80a813ac63 nvme: reject invalid reconnect_delay sysfs values
    be6140ca988a9 nvme: avoid wrapping admin_timeout and io_timeout
    fd14a716e0b6b nvme-tcp: require the R2T offset to match the data sent
    9090e4b1b5f78 nvme-loop: release the target request when SG setup fails
    8c1b19f233400 nvme-auth: use the parsed offset for the DH-CHAP key
    dfe60c1039fd8 net: usb: smsc75xx: reject frames without a full header and FCS
    06b36f06b3aa2 net: stmmac: re-enable on-chip parity checkers for XGMAC ASP 0x2
    4055feeb2bb92 net: stmmac: honour Rx checksum errors in the AF_XDP zero-copy path
    a0e7e6a23b528 net: stmmac: dwmac1000: don't discard frames with only a checksum error
    edbbb228e04bb net: stmmac: drop the rest of the frame when napi_build_skb() fails
    ba32c1eb98007 net: prevent receive header offset overflow during decapsulation
    2da545b73f353 net: openvswitch: use skb_set_transport_header_careful() in parse_ipv6hdr()
    d3ac3893af5be net: microchip: encx24j600: Avoid unsequenced accesses to jiffies in encx24j600_tx()
    0e2aec986ad3c net: gianfar: clear the pending Rx skb when freeing the Rx ring
    62ce827e7b5c0 net: e1000: fix warning in iounmap on probe failure
    adbca35db96be net: bridge: fix skb leak of reinjected link-local frames
    db1b0cfb5c8c3 xfs: wait for direct I/O before swapping extents
    51716c288fb5f xfs: keep successful near rt allocations
    2a1be81a44e72 xfs: fix f_bfree underflow in statfs()
    e3d3e96eae149 xfs: break layouts before swapping extents
    78a68d9e48677 zonefs: ignore RLIMIT_FSIZE above LLONG_MAX in zonefs_write_check_limits()
    8a58f3c431944 xarray: fix index jumping backwards in xas_find()
    aa3977ede2bd3 x86/mce: Do not treat cache hierarchy errors as memory errors
    069f9d7e52771 x86/Kconfig: Enable ROX also when STRICT_KERNEL_RWX is present
    607eacc5ff49a x86/apic/msi: Fix MSI interrupt affinity configuration
    ef78fd07ec414 watchdog: stm32_iwdg: set driver data before requesting interrupt
    49236c52d05b4 watchdog: stm32_iwdg: serialize accesses to EWCR register
    53871ce52ee1c watchdog: npcm: fix sleeping clock call in restart handler
    b4ba6c70edc86 virtiofs: fix use-after-free of fs->tag on device removal
    9772f33db33cc vhost: split out-of-order used ring batches at every wrap
    fdcbc7a5bb9a4 vgacon: Fall back to the dummy console if mapping VGA memory fails
    d54a07af1a014 udp: use skb_set_transport_header_careful() in __udp6_lib_err_encap()
    982572c066bc3 tcp: Fix the SO_REUSEPORT bind cache admitting a conflicting socket
    193fcb65d0e89 spi: Fix runtime PM imbalance on pump transfer message error
    429a4e3e0770c selinux: check MAP_SHARED_VALIDATE mappings as shared
    4fb633a9fc1c3 selftests/landlock: Test that layering does not break refer
    4a5dd3c61c0a4 selftests/damon/sysfs_memcg_path_leak: define ksft_skip
    cf0e0718662c7 sctp: use skb_set_transport_header_careful() in sctp_v6_err()
    56d07dbcb6e60 sctp: do not free a new asoc peeled off while sendmsg slept
    6de341f333058 ocfs2: serialize inode journal access with shutdown
    7c0a13b035401 ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when write_end fails
    2422497bb5a8a ocfs2: advance locking_state through the live cursor
    73a13edcb6586 ocfs2/dlmfs: keep the superblock alive during lock work
    5ba20312d7e79 objtool/rust: add more `noreturn` Rust functions for Rust 1.101.0
    e0aeb7618f5a5 parisc: irq: Trace hardirq state in do_cpu_irq_mask()
    2854ef291c778 parisc: Fix register corruption in 32-bit dynamic ftrace
    b7b5bd69d5ee9 scsi: sd_zbc: Cap zone report count by buffer size
    27beaa36fe35e scsi: rdac: Keep the error status when controller lookup fails
    7767fa17d2552 scsi: mpi3mr: Validate reply frame size bounds
    b45cf0b40ebeb s390/dcssblk: Initialize device semaphore before sysfs registration
    d04ce488a34e7 s390/appldata: Fix error handling in appldata_generic_handler()
    e4999f468d193 rust: str: tie Formatter to its backing buffer
    bd818c574d5a8 rust: iov: fix return lifetime of `copy_from_iter_raw()`
    6ddcedf408341 riscv: unaligned: fix __setup handlers
    f80542af3e1a5 riscv: signal: protect regs->status RMW from concurrent preemption
    430e38219f07d riscv: Fix SR_SUM leakage across context switches
    b3a9af0df621a powerpc32/modules: Reserve a PLT entry for ftrace_regs_caller
    a25c065d56b79 powerpc/xmon: Avoid unsequenced accesses to tsk in show_task()
    6c489396c82f0 powerpc/eeh: NUL-terminate force recovery input
    31728a9c9af2f perf record: Reject CPU indices equal to the mask size
    cec10eab37a9a RDMA/srpt: widen the indirect RDMA context counters
    2f08d9f3b177e RDMA/srpt: reject zero-length buffer descriptors
    5c7843abfe0d2 RDMA/srpt: bound the indirect descriptor table to the IU
    f2661bf43133a RDMA/siw: Fix use-after-free in siw_mem_id2obj()
    fd8205dabd413 RDMA/rtrs: Register client event handler after capability check
    aa1a5360fe924 RDMA/mlx5: Skip vport context query on FW without ib_virt support
    c184c7fde74fd RDMA/mlx5: Fix DevX umem page size truncation for pages >= 4G
    9a18066264795 RDMA/ionic: Use a linear QID space when udma_shift is zero
    e26642fa333dc rcu/nocb: Avoid unsequenced accesses to jiffies in show_rcu_nocb_state()
    08bfaad0d6d33 qca_spi: Avoid unsequenced accesses to jiffies in qcaspi_netdev_tx_timeout()
    e7b1927e1bddf PPC32: Fix hard_irq_disable to follow tracing and lockdep state
    d03b1030294a7 mm: fix missing page-table destructor in pagetable_free()
    56750a273f987 mm/userfaultfd: fix PTE table overruns in UFFDIO_MOVE
    a00053e804a5e mm/rmap: fix PTE table overruns during batched unmap
    550cc34c91bf0 mm/migrate: move NR_KERNEL_FILE_PAGES on cross-node migration
    4ed298fe7ad8e mm/migrate: move NR_FILE_THPS on cross-node migration
    76d62b2f24200 mm/mempolicy: use one node set for interleave weights
    83531720dc848 mm/memfd: handle GUP pins more reliably when write-sealing
    e1ed29af64aef mm/khugepaged: don't map folios that are not uptodate in MADV_COLLAPSE
    c8135978517e3 mm/kasan/kunit: add double-free tests involving kfree_rcu_sheaf()
    e2205802df0a1 mm/filemap: stop fault-around when the walk steps back
    5818f94ddcd4e mm/damon/tests/sysfs-kunit: fix leaked pid reference in add_targets test
    3ed118b328186 mm/damon/core: reset watermark wait state on each iteration
    9d986dfa082ff mm, swap: stop cluster list scans once swapoff clears SWP_WRITEOK
    4bf20691b05d2 KVM: PPC: Book3S HV: XICS: Update irq_type for cleanup to work
    0cd5b7d688486 KVM: PPC: Book3S HV: XICS: Avoid NULL ptr deref in kvmppc_xive_cleanup_vcpu()
    b4330e8abfad2 KVM: PPC: Book3S HV: Take SRCU read lock around kvmppc_h_page_init() call
    9f059fcd27d56 KVM: PPC: Book3S HV: Ensure that calls to idr_alloc are synchronized
    001aee500a473 KVM: PPC: Book3S HV: Disable preemption around host-side HPT lock users
    aedbb3eda55a3 KVM: PPC: Book3S HV: Avoid spurious interrupts caused by LPCR_MER bit
    5cec635c76b2e ipvs: validate cport in received sync records
    47099b3e525b6 ipvs: reject FTP control ports as data ports
    db41da2024710 ipvs: ftp: skip conntrack templates in ip_vs_ftp_out
    1f75e3bd80807 ipv6: mcast: use skb_set_transport_header_careful() in ipv6_mc_check_exthdrs()
    41191f9ad4ca8 ipv6: gro: limit the number of extension headers
    4fb77280d8b86 net/tls: serialize context removal in tls_device_down()
    da736bfeea08c mptcp: Avoid unsequenced accesses to jiffies in mptcp_reset_tout_timer()
    fc6d5daeb05ed maple_tree: fix rcu reader NULL dereference after the tree is emptied
    d2e0cf9e1867b mac802154: llsec: reject secured frames with security level 0
    4ba155973aa73 kbuild: rust: disable function merging unconditionally
    1557feeb36c2b ip6mr: prevent info-leak in ip6mr_cache_report()
    c4383576e580e iommufd: fix cleanup when adding memfd folio pins fails
    f5ff31505e394 Input: xpad.c - add support for Hyperkin Xenon, Hori Taiko Controller DX, and 8BitDo M30
    eebafadb9954c Input: xpad - add support to Hori Real Arcade Pro 4
    f8ebc66cc123b Input: xpad - add GameSir G7 Pro support
    bc052790f3be8 Input: trackpoint - add new TP JYT_NDT device variant id 7
    74122108a9c39 Input: goodix - reject a bak_ref length that cannot hold the checksum
    84c20dd391d7d Input: da7280 - do not advertise FF_GAIN
    a2fff76e27855 Input: cyapa - fix runtime PM leak in cyapa_update_rt_suspend_scanrate()
    1642d4bf6a4a0 hwmon: (w83792d) Fix incorrect struct cast in show_temp1() and store_temp1()
    4f0e143a1688e hwmon: (w83791d) Fix incorrect struct cast in show_temp1() and store_temp1()
    ade6bf8c8825f hwmon: (sht3x) Fix overflow when writing alert limits
    75c6b230a83e6 hwmon: (nct6775) Fix tolerance bitmask when reading REG_FAN_MODE
    bf571a1312e15 hwmon: (nct6775) Fix swapped temperature tolerance register writes
    8bc2c94e6e3fc hwmon: (nct6775) Fix incorrect struct cast in beep callbacks
    a0bd4f79e3e1a hwmon: (dell-smm) Reject out-of-range pwm values
    11d6173c5981c hwmon: (dell-smm) Reject a fan_max that the BIOS cannot take
    40d666cc02508 hwmon: (ads7871) Add error handle from spi_setup()
    ee5918feff1e9 hwmon: Use per-device lockdep keys
    f461d76b7cc1c iavf: fix QoS capabilities memory leak
    e4648d0b914d8 iavf: fix ASQ command buffer leak on init failure
    31d0c0993db37 iavf: add missing PTP adjustment callbacks
    933ba737cbf86 ieee802154: require CAP_NET_ADMIN for SIOCSIFADDR
    18d8b7f635e49 hugetlbfs: move hugetlbfs_free_inode tracepoint to ->destroy_inode()
    e021bd12907d6 gve: refuse XDP on queue formats without XDP support
    e980700076e8c gve: fix RX page refcount overflow from INT_MAX pagecnt_bias
    c8691759378ce gpiolib: don't overwrite the entire flags field in gpiod_get_direction()
    7eb73caaa898d gpiolib: keep the line state workqueue alive until device release
    545839a66d58a gpio: virtio: compute the line names size in a size_t
    35d989343d0e2 gpio: virtio: bound the line names block by its configured size
    dd9ff867ccc39 gpio: mlxbf2: Disable interrupts around the chip lock in direction ops
    811cec6cfe2be gpio: ljca: Validate the pin index of interrupt events
    7a75347c0c4d9 gpio: cdev: don't overwrite the whole flags field when configuring lines
    a07bbb23c2807 fuse: skip dcache instantiation for readdirplus names with embedded NUL
    4a9c8dad49af5 fuse: limit name size in listxattr
    460f141e39db3 fuse: fix possible UAF in fuse_direntplus_link()
    b6336e770893e fuse: clear the old EOF tail before writeback-cache writes
    34d5e2e8271b4 fbdev: vfb: Validate framebuffer geometry and memory size
    2261427331136 fbdev: valkyriefb: keep the framebuffer mapping size fixed
    e8080079c9d7f fbdev: sstfb: Error out if pixclock equals zero
    795a11d306391 fbdev: smscufx: keep the usb_device alive while ufx_data is in use
    8a9bbb11cdafd fbdev: smscufx: don't free registered framebuffer on probe error
    7c353eebdd0ca fbdev: smscufx: allocate the size advertised in smem_len
    caa8292970885 fbdev: radeonfb: reject a zero pixclock in radeonfb_check_var()
    544752e29a964 fbdev: macmodes: compare the pixel clock of each candidate mode
    24b92f8151504 fbdev: fm2fb: Fix iomem access
    cc5e5d91bceac fscrypt: Initialize ->ci_master_key before publication
    6c12f05992913 fgraph: Do not mark index 0 in every shadow stack frame
    131c18f0d98a3 fgraph: Allocate shadow stacks inline with GFP_NOWAIT
    7287a2282a420 fault-inject: fix boot failure with fault injection boot parameters
    d0fe2eb2a85fd EDAC/i5000: Fix slot number passed to determine_mtr()
    fafd0ed8a77c3 dma: swiotlb: Serialize restricted DMA pool initialization
    e06f2f919e341 dma: swiotlb: Properly tear down the default pool on exit
    4aec653bcdf0c dma-coherent: serialize reserved memory pool initialization
    845d275eb3cf4 cpufreq: Skip inactive policies in cpufreq_driver_target()
    c8b79b6ae916a cpufreq: CPPC: Set CPPC Enable register in cpu_init()
    7953214d0b7a7 bpf: Restrict uprobe ctx writes to the registers ptrace can set
    399bf207b5bd4 Bluetooth: MGMT: Fix runtime config status opcode
    0c29ef2e4adb7 Bluetooth: hci_qca: clear qca_memdump when discarding dump packets
    7a3921f9c0bd2 blk-iocost: Fix overflow in donation weight calculation
    afc8fb0dfbb71 ata: libata-scsi: fix the INC_512 bit test for SECURITY PROTOCOL IN/OUT
    99f3aae8ac003 ata: libata-core: Add max sector quirk to INTEL SSDSCKKB240G8
    33a0dbb1f5555 ASoC: wm8962: Fix broken headset button caused by wrong guard constant
    e639c646ec13b ASoC: qcom: q6dsp-lpass-clocks: Set driver data before registering clocks
    58a7cbcafd012 ASoC: qcom: q6asm-dai: reject compress rings larger than the DMA buffer
    4be418e330f9f ASoC: qcom: q6apm-dai: reject compress rings larger than the DMA buffer
    7631781b8eaf6 ASoC: qcom: audioreach: only disconnect the route a mixer control owns
    b949b620609e7 ASoC: amd: acp: fix PDM ring buffer address on ACP7.x resume
    771af854c5c20 arm64: kexec: use a typed entry to fix kCFI oops
    cb9136be1ccb2 arm64: cpufeature: Remove Neoverse-V3/AE from the BBML3 allow list
    fc65448c0b936 arm64/mm: fix destructor for unconstructed hotplug page tables
    c575b7db7ef36 ARC: io: work around GCC PR127718 in __raw_write{w,l}()
    706397c7cb53f ACPI: CPPC: Reject EPP registers narrower than 8 bits
    0a742b5dc5621 ALSA: pcm: oss: Restore params flag after failed reconfiguration
    488a162df6bab drm/vmwgfx: close TOCTOU on guest_memory_bo in surface reference ioctl
    b12124421dbdc drm/vmwgfx: validate the framebuffer selected for cursor updates
    dc3bed8742d67 drm/vmwgfx: validate GB-only cursor command limits
    ac9769dfe88e8 drm/vmwgfx: validate command body sizes before parsing
    9990aeaab0b1d drm/vmwgfx: return an error when a shared GB surface has no backup buffer
    b66ec721250ff drm/vmwgfx: reserve dumb buffers while detaching their surfaces
    5163999900140 drm/vmwgfx: reserve cursor MOBs before unpinning them
    d0038c11d9f22 drm/vmwgfx: log MOB limits outside the manager spinlock
    2954912980516 drm/vmwgfx: log missing primary planes only once
    85fd18d90777b drm/vmwgfx: keep cursor mappings and pins with each plane state
    40c724b44721a drm/vmwgfx: include legacy hotspots in GB-only cursor images
    19260fd01b96c drm/vmwgfx: fix NULL pointer dereference in vmw_validation_bo_fence()
    4567769e41d64 drm/vmwgfx: Erase the detached resource entry on resource release
    59b991e87da67 drm/vmwgfx: do not hand the embedded sg_table to the PRIME core
    3f16700b04e74 drm/vmwgfx: bound MKSSTAT lengths before rounding to pages
    3948ef2f5be3a drm/vmwgfx: avoid underflow when stripping short GuestInfo replies
    830db1b219cdb drm/vc4: Complete async page flips from an ordered workqueue
    696106a12db15 drm/vc4: Start shader code at varying offsets in its BO
    3f2d04ed5c870 drm/vc4: Fix off-by-one in the shader record BO handle check
    23ba6d680a859 drm/vc4: Drop BO usecnt before releasing the old FB
    be569f5f3d48c drm/vc4: Clear the slice caches before resetting a stalled GPU
    e03053dfe5a5d drm/vc4: Check for a validated shader before reading its thread mode
    f1898b0bdec9d drm/vc4: Hold a runtime PM reference while allocating the binner BO
    240b39d111d70 drm/vc4: Fix firmware reference leak in vc4_hvs_bind()
    e180d51f2165a drm/amdkfd: wait for the queue quiesce in concurrent SVM evictions
    e3e98b37d2d16 drm/amdkfd: keep the DMA addresses of a range intact if splitting fails
    0ca316d0f9ed7 drm/amdkfd: Don't reuse a VRAM page that is still referenced
    e331fe10fe1bf drm/amdkfd: check CRIU SVM priv data bounds before allocating
    52521f6e7592d drm/amdkfd: Acquire cwsr buffer during CRIU resume
    ccf7ea76a0a68 drm/amdgpu: only unregister the ATPX handler if we registered it
    5938bc6537048 drm/amdgpu: Fix VCE buffer size check for DPB and input surface
    af8a8770086c6 drm/amdgpu: Fix UserQ slot availability checks
    2f5f56a2ae21f drm/amdgpu: enable MGCG/FGCG/PERF_CLK for GC 11.0.2
    9a789d452d3f3 drm/amdgpu: Allow cancelling a requested NPS mode
    c2a4be64be7e9 drm/amd/display: Fix logger leak on perf trace allocation failure
    70368ab6a3699 drm/amdgpu/gfx_v9_0: Add gfxoff quirk for Lenovo Picasso 318F
    c750b0cd98249 drm/amd/pm: send smu8 sclk level indices, not the level mask
    7a0805f8f5cbd accel/rocket: number the cores by devicetree position, not bind order
    9f34257ccf35e drm/xe/query: Use ordered clock reads for engine cycles cpu_delta
    6b17f4c2bbbb8 drm/xe/guc: Treat CT-disabled TLB invalidation as cancelled
    76f237a181252 drm/vblank: timer: Do not block within critical section
    fa48845f93e3c drm/radeon: only unregister the ATPX handler if we registered it
    5081b64bf72f2 drm/radeon: Bound GPIO I2C table entry count from VBIOS
    a02870e383849 drm/nouveau: do not return early from a synchronous VM_BIND
    8f5c483505423 drm/nouveau/gsp: only handle GSP interrupts routed to the host
    b347e8e74be92 drm/nouveau/disp: Set drm_mode_config_funcs.atomic_(check|commit) (attempt 2)
    b46b14a90dfeb drm/meson: encoder_dsi: load ENCL gamma table while ENCL is disabled
    012b17cee12d2 drm/i915/ptl+: Add TypeC HPD pin selection for port B
    04f307cd5b4d7 drm/i915/pps: Reset PPS state after TypeC port init on resume
    972124ef0962e drm/i915/pps: Hold a TypeC link reference for PPS VDD
    2e2b59a8ad470 drm/i915/dp_aux: Take the TypeC port lock after the PPS lock
    0b70531eeb0bf drm/i915/display: Flush the fbdev frontbuffer
    c7b03d1311d81 drm/gud: avoid divide error in gud_stats_debugfs
    2ec1becad3860 block: fix BLKSECDISCARD zero-length range causing page cache invalidation
    7c6d03896e349 bpf, sockmap: Clear the redirect target after the stream parser runs
    32a49b6067e09 bpf: Reject kernel threads in bpf_task_work_schedule()
    c5460571eec84 ASoC: aw88399: fix register used to disable I2S TX
    d8b200ec065ac gpio: mvebu: validate ngpios before use
    1e0d39f17b428 gpio: davinci: use controller-specific MMIO for BINTEN
    2a02b19871f34 perf: Fix sigtrap vs fast-switch
    f339fe0f594c4 perf: Fix sigtrap for software events
    fdd9379a13019 perf: Prevent duplicate sigtrap task work enqueue
    305a6e2279a8e net: dsa: tag_brcm: fix link-local detection with a prepended tag
    45539a1845565 tg3: Fix heap overflow in unbuffered NVRAM write path
    943ee5e69e548 tg3: Skip management FW version when APE firmware is not ready
    62ee9c89ffa0b tg3: Don't fail probe if 31-bit coherent DMA mask is unsupported
    ecdddcdfe6292 net: dpaa2-eth: fix objtool warning and logic bug
    b9e4b9b8e1ac9 tcp: fix negative sk_forward_alloc after MSG_ZEROCOPY append
    9100ddb8bec38 bpf, sockmap: Hold the psock of the work in sk_psock_backlog()
    609ca37717f4e bpf: Keep the MAC header in bpf_skb_change_tail()
    725a153d2d6ae bpf: Take a neighbour of the L3 master in bpf_redirect_neigh()
    d0fa21b275d0f bpf: Clear family and port of a short address for cgroup sockaddr hooks
    d5937d9b4013a bpf: Fail loads from a network header that was not set
    f6e608fda90d0 bpf: Clear the data that bpf_msg_push_data() adds
    b278a427a5423 bpf: Require CAP_PERFMON to read pinned maps with special fields
    b7387bfafbfba bpf: Zero bpf_list_head in copies of map values
    c2e04d746e638 bpf: Require CAP_PERFMON for dumps of xlated insns
    c379e4e5a2cb5 bpf: don't skip other information if xlated_prog_insns is skipped
    cac3147586394 bpf: Limit reads of variables of the kernel
    9786080408e03 bpf: Give syscall programs without CAP_PERFMON the base helpers only
    96602569ba26d bpf: Fix reads past an enum in prints of BTF data
    d084a20557995 bpf: Refuse mmap() of a part of an arena
    e7b3527430ee6 bpf: Check the attach type when a cgroup link gets another program
    670afa0fad621 bpf: Fix NULL dereference in XDP redirect from async callbacks
    935a173e6cc0a bpf: Do not fill jited line info for a hidden subprog
    1b87563eeeb32 bpf: Add the symbol of a prog before its id
    2261f8a7f8af5 bpf: Do not trust the neighbour of tp_btf/neigh_create
    7e37b6ace7ba6 bpf: Keep the names in front of a number in delegate options
    65992e17ddcaf bpf: Do not allow bpf_d_path() by an id of another BTF
    9b87509dc2cb4 tcp: Don't clear saddr before ->put_port().
    635478d4b4a1a ipv6: mcast: do not pass uninitialized bytes to dev_mc_add()
    7ed4b0ae0b234 net: dsa: felix: fix NULL pointer dereference in felix_port_enable()
    0ab94bb4222c1 gpiolib: fix inverted trace values in gpiod_get_array_value()
    1e550044a7942 bpf: Save irq flags on the stack when freeing a list head or rb root
    049a59334e5c3 bpf: clear list node owner and unlink before drop
    f70ff46b59175 bpf: net_sched: Defer bpf_kfree_skb() to irq_work with irqs off
    b6d8d8120932d tun: bound the NAPI receive queue
    c03a6b4908cda ipv4: fix conntrack defrag forwarding after ip_frag_reinit()
    e742f5e1a0560 net: systemport: accumulate the DIM packet and byte counters
    e478fd03c9879 net: systemport: restart DIM from the default profile on start
    dc1e2b45e4dc0 net: bcmgenet: reset the Rx discard count with the ring
    1bce507d953ec net: bcmgenet: accumulate the DIM packet and byte counters
    1cf06912dd824 net: bcmgenet: keep DIM from getting stuck after close or suspend
    c5f7b81943109 net: bcmasp: avoid refcount drain on probe
    30e70228f84d0 net: dsa: b53: fix mirror destination and source state tracking
    f0c231b2464e9 net: dsa: b53: fix mirror port encoding on BCM5325 and BCM5365
    f4c927efdaf3d net: dsa: b53: use the correct override register 2 Gbps bit
    1d5cd090059e6 net: dsa: b53: clear stale state when creating an ARL entry
    31ebf88369a79 net: dsa: b53: fix the SRAB grant timeout check
    ecc8ada045ed2 net: dsa: b53: initialize the jumbo frame size register offset
    94adb0f041969 eth: bnxt_en: restore Tx coalescing after re-allocating the completion ring
    3d3d65f49b650 eth: bnxt_en: restore Rx coalescing after re-allocating the completion ring
    bdeb8bba58e6d workqueue: Skip redundant unbound updates during CPU bringup
    bb5a17ff65dc5 ASoC: aw88166: fix backup restoring the RE value instead of saving it
    4aa4b7d7989c9 ftrace: Fix lost recursion records in ftrace_record_recursion()
    271e8e5f750f2 arm64: dts: st: mark STM32MP23 timer as stopping in suspend
    9db14a3e4d8ec arm64: dts: st: add PSCI idle state to STM32MP23 CPU domains
    37bce538846b3 arm64: dts: st: add PSCI idle state to STM32MP25 CPU domains
    9791ca5656ea0 drm/xe/hwmon: Unregister hwmon before the device is unplugged
    7bf50dcfbcaec cpufreq: intel_pstate: Use dedicated lock in set_power_ctl_ee_state()
    0034bc577e074 efi/tpm: Allocate the event log from EFI loader data again
    0489bacb05eaa x86/efi: Disregard the INITRD and MEMATTR config tables after kexec
    3c0e540576cde cgroup/rstat: disable preemption in css_rstat_updated()
    e76edf82dcbc2 net: sock_reuseport: Check program type on the migration path
    43790e429388a bpf: Let the bpf_fastcall boundary cover the longest pattern
    d640d01b00071 jbd2: set JBD2_LOADED under j_state_lock
    e5356c89762f9 btrfs: fix delayed inode count leak after failure to delete inode ref
    2102954c81c26 btrfs: fix incorrect task accounting on error during io_uring read
    d1400b4abdf54 io_uring/uring_cmd: avoid double indirect call in task work dispatch
    6bc5171cff345 btrfs: fix blocking allocation for nowait encoded reads of inline extents
    a3217b6b74bed btrfs: abort transaction on failure to update inode after hole punching
    ecfc41bdf0df8 btrfs: fix double release of space when cloning compressed inline extent
    234ee51f2d4d6 btrfs: fiemap: deal with inline extent in fiemap_find_last_extent_offset()
    ddc86fefaead7 ASoC: SOF: control: reject out-of-range enum values
    b30980efa96d9 btrfs: zstd: fix UAF due to race between putting workspace and reclaim
    1feda6ca80ce1 btrfs: fix race between concurrent sync direct IO writes
    5a0670f06088c btrfs: downgrade the reflink source inode lock for tree walking
    165966b354e8f btrfs: pre-flush reflink source before taking inode locks
    4cdf5d4b5c126 btrfs: remove devid kobject when deleting a missing device
    7ea7c798c81c6 cpufreq: intel_pstate: Refresh cpuinfo.max_freq when a CPU goes online
    a598c27491044 cpufreq: intel_pstate: Use mutex guard for driver locking
    f7f82fa586a96 ASoC: fsl_asrc_m2m: allow only one task at a time per stream
    fb6030d008033 ASoC: fsl_easrc: fix context ownership on repeated hw_params
    bafd7f07f398d ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params
    7d48c7f9455d9 ASoC: fsl_asrc_m2m: fix out-of-bounds write when draining the output FIFO
    178d7afd1a9d3 btrfs: wait for a grace period before freeing a new device
    fa3cac265db9f btrfs: send: fix invalid access to inline extents in clone_range()
    03e52c1daec1e btrfs: send: fix missing hole punching during incremental send
    d4620cc4780a9 tun: flush uc and mc addresses in TUNSETLINK
    0e7e703e7ae37 chardev: GPIO common access methods: repair non-kernel-doc comment
    036f7b9d25443 s390/cert_store: Only allow the kernel to create cert_store_key keys
    01fd08f02a1ea s390/cert_store: Allocate keyring with link restriction
    3ba587c550c0d tools: gpio: Return success after monitoring requested events
    5c7934ddd416e tools: gpio: Preserve device listing errors in lsgpio
    7bda920ce40db tools: gpio-hammer: Accept the maximum number of line offsets
    dbcf1412edfe3 tun: complete the zerocopy buffer of packets consumed by XDP
    af205a5ddd494 tracing/fprobe: Do not let KASAN check the $stackN read
    142e75769d4a7 tools/bootconfig: Use the registered global tracing parameter names
    14b707d6d8a71 ALSA: hda: intel: Release i915 power also when delayed probe fails
    f9ed70f7d1c5c ice: allow reading the last byte of the NVM and Shadow RAM regions
    a96b7b7fd8827 ice: use global queue index in TC to-queue offload
    72a4dd449aef9 net/mlx5: E-Switch, skip vport change work for disabled vports
    7330b8df32e14 net: do not run out of frags in alloc_skb_with_frags()
    a9ca4bcf357a0 riscv: efi: Map runtime MMIO with device attributes
    619f12cdbabc5 net: qrtr: ns: keep notifying local servers after a failed send
    7b5b4766f2b62 scsi: ufs-mediatek: Restore the M-PHY power state when va09 disable fails
    f4bdc09c7aadf eth: fbnic: skip freed Tx rings in fbnic_get_ts_stats()
    d81b7c98362f0 eth: fbnic: skip disabled Tx rings when setting the queue NAPI
    d45d96f91cfec net/mlx5: DR, Fix out-of-bounds write when sync to HW fails
    65a910172e0c2 net/mlx5: HWS, Handle NULL in vport destination action creation
    20562e9947ec7 net: clear skb->mac_len in skb_unset_mac_header()
    0bcd58878ddec net/mlx5e: Release FIB event work flows before dropping RTNL
    0d2896bead658 net: marvell: prestera: disable port before changing its MAC mode
    c9ec7909bcffc ipv6, calipso: fix data-race in calipso_cache_add() bucketsize check
    1aee0b2ea5687 af_packet: avoid waiting for TPACKET_V3 copies at retirement
    d2992c66e34fb ALSA: usb-audio: Ignore trailing whitespace in quirk_flags
    d1b2479a239fc ALSA: pcm: Fix potential ABBA deadlock at snd_pcm_action_nonatomic()
    4b9de19c06f18 Bluetooth: btintel_pcie: Set only MAC_INIT in btintel_pcie_mac_init()
    fd1d113c4a685 Bluetooth: MSFT: Only enable the advertisement filter with monitors
    2bcb261373746 Bluetooth: MSFT: Record the filter state on Command Disallowed
    d312b58705a24 usb: cdns3: report endpoint reset timeout
    c20769831c135 HID: nintendo: release the player ID when LED setup fails
    58f7cd2e77e7f HID: Intel-thc-hid: Fix REGMAP dependency
    731205ad93029 hid: intel-thc-hid: Select SGL_ALLOC
    ef8f8ebc8211d HID: letsketch: skip string descriptors the firmware does not implement
    567ffdcfc2f24 HID: sensor-hub: Remove clients before stopping hardware
    5a4991a9faeae HID: sensor: custom: Register enable attribute after misc device
    969e3999c428f HID: sensor: custom: Serialize misc device reads
    c821952dc810d HID: sensor: custom: Fix state lifetime during removal
    fb0d8ea789940 usb: gadget: f_hid: fix get_req leak when usb_gstrings_attach() fails
    c078f47fe70d2 usb: gadget: f_hid: fix race between userspace report update and GET_REPORT response
    0e15e8430a915 usb: gadget: f_hid: fix report_list entries leak
    833059d6884d5 dmaengine: rcar-dmac: Add missing dma_descriptor_unmap()
    b8d145f9c52ea dmaengine: rcar-dmac: Fix PM usage counter imbalance
    856e76ea4f154 dmaengine: idxd: Free the minor number when cdev setup fails
    1560d6e891d86 dmaengine: stm32-mdma: Fix runtime PM reference leak in pm_suspend
    a1f8ed13ae4c1 tcp: accecn: initialize AccECN fields in syncookie path
    e9eb0dc43bfef tcp: initialize ir_rmt_addr and ir_loc_addr in cookie_v6_check()
    ab1db28c775bf net/mlx5e: SHAMPO: Do not merge packets with different kTLS RX state
    1d2307aa68c47 scsi: pm8001: Offset hardware queue index for MSI-X pre-vector
    0cc52e5ddb0ef net: bcm4908_enet: order the TX ring index accesses
    f52e118b6b94c net: bcm4908_enet: publish the buffer address before OWN
    7162b1fabfa9a net: bcm4908_enet: unmap RX buffers on stop with their mapped size
    4522a580f8f98 net: bcm4908_enet: unmap the buffer of a dropped RX frame
    9c1781380c493 net: bcm4908_enet: release the TX ring on stop
    78c9326c5e2a0 net: bcm4908_enet: drop a TX frame whose DMA mapping failed
    3fa7056ce19ef net: bcm4908_enet: fix the TX ring wrap
    b5e790ffca889 cxgb4: allocate the full ethtool filter location array
    5d173dcdbbf5c fbnic: Wait for in-flight PTP timestamps before treating Tx as idle
    0ecc50fd9c69f xsk: reject TX checksum requests that overflow skb->csum_start
    b004c267f231b HID: sensor: custom: Disable sensor before hub close on removal
    30b14322f2288 HID: sensor: custom: Set owner for misc device
    7280333233ee5 HID: sensor-hub: Synchronize callback removal with raw events
    fb69065c3ad36 HID: magicmouse: disable the multitouch work on removal
    fcaa3da7a306b Bluetooth: hci_core: Don't fail removing a monitor unknown to the controller
    b0ac33670e531 Bluetooth: MSFT: Free the response of the monitor commands
    cd2804cab1466 Bluetooth: hci_core: Hold hdev->lock when removing advertisement monitors
    1f55ba4a5811a Bluetooth: hci_debugfs: Fix racy toggling of debugfs controlled flags
    330625b2be690 Bluetooth: MSFT: Protect the event prefix with hdev->lock
    7d86b29553340 Bluetooth: MGMT: Fix use-after-free in mgmt_powering_down()
    1a305ce38e0d2 Bluetooth: mgmt: Fix mesh transmission locking and lifetime
    e017ef554479f Bluetooth: L2CAP: Don't use uninitialized EFS in l2cap_parse_conf_rsp()
    8353980d4f925 Bluetooth: mgmt: Reject zero multi advertising rotation duration
    8f752d54711cd s390/cert_store: Initialize ism array in query_diag320_subcodes()
    4655c51d7f2aa s390/cert_store: Fix out-of-bounds read in pr_dbf_vce()
    fdb2ac88a42ed s390/cert_store: Fix max_vcxe_length output in pr_dbf_vcssb()
    4c79cc0915cc5 s390/cert_store: Validate hash length in check_certificate_valid()
    5228651b1c9c3 s390/cert_store: Do not search the process keyrings for the cert_store keyring
    3835da7ebfb95 s390/cert_store: Fix keyring refcount handling in get_user_session_keyring()
    f759e30fd4f06 s390/cert_store: Fix error handling of get_user_session_keyring()
    40c827c0de0c8 s390/cert_store: Remove unnecessary static specifier in create_cs_keyring()
    a74f987ae1d05 s390/cert_store: Fix potential use-after-free caused by find_cs_keyring()
    f08cffccf9728 s390/cert_store: Fix cs_keyring reference leak in fill_cs_keyring()
    4d74a034c4bb1 s390/cert_store: Check key_lookup() return code in invalidate_keyring_keys()
    4b480921f731d Bluetooth: hci_event: Validate sent command length in LE Set Ext Adv Enable
    12100e010d38a Bluetooth: SMP: Don't create the BR/EDR channel while unregistered
    66a9fb9c70723 Bluetooth: SMP: Check smp_data before using SMP_DEV()
    dbb781f88b567 Bluetooth: SMP: Serialize link key updates from smp_notify_keys()
    0ce401d045f18 Bluetooth: hci_sync: Hold hdev->lock in hci_schedule_adv_instance_sync()
    015ccd4dc8f62 Bluetooth: hci_sync: Lock the lookup in hci_disable_ext_adv_instance_sync()
    304aed221fbb3 Bluetooth: hci_core: Take req_sync lock in hci_power_on()
    fcf4ba88fdc5b Bluetooth: mgmt: Fix read_index_list() buffer overflow
    449904fc0f64a phy: rockchip: snps-pcie3: Raise the SRAM init timeout
    b2150cb389e38 scsi: ch: Remove the minor from ch_index_idr after device_destroy()
    5d3121d7218b4 scsi: lpfc: Fix race conditions in ELS retry handling
    c4d04b21fba96 wifi: iwlwifi: mvm: correctly check the API version
    db03ff9f9cd98 ksmbd: sign the last response of a compound that ends early
    a03aa5c11cf9a phy: ti-pipe3: Fix clock leaks in init/exit error paths
    c4f4e4741146c phy: ti-pipe3: Fix EPROBE_DEFER handling for clock resources
    79abcabd0de98 phy: ti: pipe3: Fix clock resource leak on probe errors
    37713c35dcd80 phy: ti-pipe3: Fix ignored clock enable return value in init
    183cd753ad3cc phy: ingenic: fix unbalanced regulator disable in exit
    5e09a28ede744 selftests: drivers/s390x: Select uvdevice tests using the target architecture
    c3e132d163a17 drm/msm: Fix a lock leak in msm_ioctl_gem_info_set_metadata()
    aa610f5ed315e drm/msm/gem: Clear nr_ops in lookup_ops() failure path
    30914d7025f87 drm/msm/gem: Decrement loop idx if handle lookup fails
    dcd87dc05d097 drm/msm/gem: Disallow nr_bos for VM_BIND contexts
    fb0c5da3a4c4f drm/msm: Remove abuse of drm_exec internals
    135eb0f960f16 drm/msm/gem: Fix VM_BIND range check
    7660a84517696 reset: spacemit: Fix the RCPU2 PWM reset registers
    9a438d4693229 irqchip/gic-v4: Use a separate lockdep class for vPE doorbell IRQs
    f3648de686c10 reset: scmi: Set the device for the reset controller
    b83afe1065213 irqchip/gic-v4: Unwind what its_alloc_vcpu_irqs() allocated on failure
    85185ae837f42 irqchip/gic-v4: Clear the domain and fwnode pointers after freeing them
    99680f1202240 memory: tegra: fix device_node leak in tegra186_mc_probe_device()
    55ce22abc84d8 memory: tegra: Shut down Tegra210 EMC timers before teardown
    91db59d3185d0 soundwire: qcom: disable the interrupt before gating the clock
    ae7dc40407894 firmware: arm_scmi: Free mailbox state on mapping failure
    b8aed2820d9c0 firmware: arm_scmi: Unregister notifier on enable failure
    ef2b84a191778 firmware: arm_scmi: imx: Validate MISC control response size
    a471c3d034da6 HID: vivaldi: avoid redundant feature report reads per usage
    abbb5ce1b7220 HID: vivaldi: Extract feature report value directly in vivaldi_feature_mapping()
    c0dac3794c428 irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only on arm64
    dfd41ed4bb390 firmware: smccc: Provide stubs for HAVE_ARM_SMCCC_DISCOVERY=n
    7f73ca94c022f firmware: arm_ffa: Compare notify_id when looking up notifier callbacks
    ddbbfa5513df6 firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale
    a41fb59aea706 tpm: Call cmd_ready/go_idle for each command transmission
    3abde2f7e516f Revert "wifi: ath10k: Stop unanswered temperature reads"
    f79b7d7df7f97 iio: inv_sensors: do not compute period estimation when updating odr
    ca2028fd18cbb iio: inv_sensors: fix estimated value larger than interrupt timestamp
    24c876a9408ee iio: inv_sensors: prevent timestamps going back in time in transitions
    46c0f1338b716 iio: inv_sensors: improve period measurement by using a longer delay
    f76fb7412d4c5 iio: inv_sensors: better timestamp alignment when using watermark
    9ebe877368c38 iio: inv_sensors: convert to kernel types
    87e0b237f81f0 iio: common: fix spelling mistakes in comments
    ffe37cb98c57f drm/ast: Handle framebuffer from dma-buf
    3e1d2064a49a9 ipvs: honor the overload state and do not enter it forever
    4336f49a7da8a ipvs: read flags and seqs in master atomically
    c6763a28015ff iio: proximity: hx9023s: Allocate trigger before requesting IRQ
    d06f8d5d42e2a iio: proximity: Remove redundant dev_err()/dev_err_probe()
    50fb72858003f iio: humidity: hid-sensor-humidity: Use per-instance callbacks
    8094709d6c300 usb: dwc3: xilinx: unwind ZynqMP platform init on probe failure and remove
    029a6a3324d2f w1: w1_therm: lock the list of slaves for the bulk read
    3fc379441a38b usb: dwc3: xilinx: re-assert resets on ZynqMP init error paths
    d0a43f23b423f usb: dwc3: Always deassert xilinx resets
    c6fcc962993e1 usb: typec: ucsi: acpi: Assume UCSI 1.0 on HP ZBook 8 G2i 14
    4036fd9b83808 smb: client: don't fail writeback preparation if the task is dying
    6ae0ff73bd269 smb: client: don't write back through O_DIRECT handles
    61a38854e8c07 smb: client: hold server ref while queueing reconnect work
    8d936856537a1 ovl: bump the impure dir version when linking a file with origin
    876d46d88872c ovl: follow lower to lowerdata redirects from any lower layer
    f000dcaf38c60 ovl: do not check the deferred lowerdata redirect on index lookup
    c025594f2e282 ovl: fix leak of lowerdata redirect on ovl_get_inode() failure
    74f752b76fb76 ovl: do not read the flags of a put upper dentry in lookup
    c5e9cb50a9c3e ovl: refactor ovl_lookup()
    7cb124160e904 Revert "ALSA: hda/realtek: Fix silent speaker on Higole F9B"
    f6ff8cb26cf69 ACPI: PM: Avoid initializing power management for absent devices
    81061ea8afdf5 iio: temperature: hid-sensor-temperature: Use per-instance callbacks
    09684a6cf533b iio: adc: ad7923: add the AD7927 to the SPI ID table
    e83624c483748 dm: fix use-after-free when dm_get_device() widens the open mode
    4d4b7e1eaefc1 dm cache: validate the discard block size before narrowing
    6fc47eb398aca Revert "mm/hugetlb_vmemmap: fix incorrect vmemmap restore in rollback"
    68ff63e54b7b4 Bluetooth: l2cap: defer conn param update to avoid conn->lock/hdev->lock inversion
    7d03679b8bc8a sched_ext: Fix ops.enqueue/dispatch() calls before ops.cpu_online()
    84df83a7e7c46 spi: tegra210-quad: Unmap DMA buffers on transfer timeout
    72f2385bcb770 spi: tegra210-quad: Check hardware status on timeout
    ca631b1ad4139 spi: tegra210-quad: Refactor error handling into helper functions
    4e05fb6e746d2 Bluetooth: L2CAP: Only accept LE responses to outstanding requests
    18c0e3564c11e mm/page_alloc: remove the zone_spans_pfn() check from get_pfnblock_bitmap_bitidx()
    547adcfb9caa4 mm: rejig pageblock mask definitions
    ddbe9064f240b mm: page_isolation: do not take slab pages for free
    7a7764b636bfc mm/memory_hotplug: fix possible race in scan_movable_pages()
    ab577a68db549 mm: page_isolation: introduce page_is_unmovable()
    0ee6772e061d2 mm/page_alloc: retry alloc_contig_pages() when the zonelist is rebuilt
    2425da8e36208 page_alloc: allow migration of smaller hugepages during contig_alloc
    05c6b5bf86c48 mm/hugetlb: retry the pool walk when the zonelist is rebuilt
    a0fab8d795754 mm/page_alloc: retry allocations that raced with a zonelist rebuild
    397f1a2dbdd69 cpufreq: Fix updates of cached resolved frequency and index
    0b94425d95594 gpio: keep the chip reference when deferred setup fails
    dc61b9b86281e gpio: mvebu: fix sleeping-while-atomic in mvebu_gpio_level_irq_mask()
    2585e79d8335a gpio: mvebu: name regmaps to fix debugfs collisions
    30be25303ded0 wifi: mac80211_hwsim: ignore non-generic netlink releases
    a765e62e7b401 ksmbd: skip metadata-only opens in sharing checks
    7527febf60f1a sched/core: Do not touch SMT siblings that have not joined the core yet
    a52770351dcf3 s390/dasd: Re-initialize RCD buffer with "V1.0" before every start
    36ab41e59f030 s390/dasd: Fix typo 'immediatly' -> 'immediately'
    7c4b39e9ecb21 hwmon: (nct6775) Handle dual use registers
    742bbd71b2dd0 watchdog: rzv2h: Drop runtime PM handling from WDTDCR init
    be4d1a919dd03 watchdog: rzv2h: Use pm_runtime_put_sync()
    6a3313bae269a watchdog: rz: Discard pm_runtime_put() return values
    4835e20b9eeb2 pNFS: avoid repeatedly cancelling I/O for the same lseg
    dc2a1ad56f8f2 cpufreq: Force passing target frequency to driver during resume
    415d04ac8eaf0 cpufreq: Avoid redundant target() calls for unchanged limits
    fc5063ce9790b arm64: suspend: Only track cpuidle context for idle tasks
    2314621448dd9 arm64: suspend: rely on daif helpers to handle PMR
    9fff323ce6b47 cgroup/cpuset: Correctly set isolated_cpus when switching partition state
    da47802157c91 tcp: free saved_syn after an RCU grace period
    a8261bce6559f tcp: move __reqsk_free() out of line
    8d3b2a8bb6d9a btrfs: reject refs=0 subvolume without DEAD in SUBVOL_SYNC_WAIT
    7433ef248a77e KEYS: Protect pkey method checks against type removal
    c14c43797637f keys: keyctl_pkey: replace BUG with return -EOPNOTSUPP
    04adc1973f704 KEYS: Expand key->{datalen,quotalen} to unsigned int
    6ce4bb8b6fbc7 kprobes: Switch ftrace ops when adding probe with post_handler
    0e41fc39337bb iio: proximity: sx9360: fix sampling frequency write and available range
    78a391265e6fc sched_ext: Read exit_kind before flushing in scx_flush_disable_work()
    a7f41d9ea7250 ipv6: Remove IPV6_ADDRFORM.
    d3857eb1cc80e tools/bootconfig: Close only opened braces in compact output
    11bcf4a54781d Bluetooth: btusb: fix use-after-free in force_poll_sync
    a7b2798ad0f6b 8021q: delete cleared egress QoS mappings
    fb4510b016f42 8021q: use RCU for egress QoS mappings
    c8407690b1aac rust_binder: push BR_TRANSACTION_COMPLETE before BR_FAILED_REPLY
    2bcfc27ac75fb comedi: comedi_bond: Fix leak of opened device references
    29322464480f7 tracing/probes: Fix BTF bitfield parsing and out-of-bounds buffer write
    0eea2f5d203b7 ksmbd: refuse to read a handle that is not open for reading
    0856b6cecd650 ksmbd: pin parent dentries in SMB2 CREATE ACL path
    65ed9badfcd9a net: wait for in-flight device unregistrations before netns dismantle
    b44d06ccd5cf0 gve: Block invalid ring sizes when device options are 0
    667196088d56b gve: Fix race between stats query and queue reconfig
    84bef2015e4d7 xprtrdma: serialize unmap_sync with xprt_disconnect
    26495aad6d3aa mm/page_alloc: use existing highatomic reserves on the buddy fastpath
    20b3528682e98 mm/page_alloc: don't increase highatomic reserve after pcp alloc
    9fd3d9e3c8085 mm/mmzone: read each zoneref slot once when filtering by nodemask
    9c2ac1462dca1 bpf: Disallow interpreter fallback for BPF_ADDR_PERCPU insn
    ec1aacde17be8 bpf: Disallow interpreter fallback for arena-related insns
    2bc71210f6350 bpf: Reject programs with inlined helpers if JIT is not available
    0e2203928bf9b bpf: Introduce jit_required flag and remove bpf_prog_has_kfunc_call()
    e54ca778adda0 ext4: fix transaction overflow during writeback
    0157538693418 ext4: teach ext4_meta_trans_blocks() about number of allocated extents
    7993d9d10fba2 net: flush skb_defer_nodes in dev_cpu_dead()
    ed745a8f0c8a4 net/sched: codel: bound the dropping loop per dequeue call
    7f2d730c8c353 sctp: validate cookie AUTH state before use
    de11b2421dbce net: reject a negative TCP header offset in qdisc_pkt_len_segs_init()
    1023b7dc8a94f net: harden qdisc_pkt_len_segs_init() against malicious GSO packets
    60812c3c73c8c xfrm: Don't clobber inner headers when already set
    7004a99dc6264 net: pull headers in qdisc_pkt_len_segs_init()
    ac63ace09835e net: init shinfo->gso_segs from qdisc_pkt_len_init()
    8be91d7073f07 netlink: do not free nlk->groups while lockless readers can use it
    59107ae378c26 mpls: add seqcount to protect the platform_label{,s} pair
    3a9c3de81a1a8 drm/gem-dma: Support dedicated DMA device for allocation and mapping
    2c7bb1d0212c2 Linux 6.18.66
    0d7ca33faffa3 scsi: scsi_debug: Do not write a partial physical block to a zoned device
    4db5f1d65950e scsi: scsi_debug: Report the residual of a write
    a94ba6aa591ce bootconfig: Trim unquoted values at end of file
    aacb780521002 drm: xe: select configfs
    9d80a13a9af05 greybus: raw: fix use-after-free if write is called after disconnect
    4b87d9a899344 mtd: core: avoid double-free of OTP NVMEM device
    c9f48f50049e9 tcp: Set unhashed_state in inet_twsk_hashdance_schedule().
    894579fb0eacf seg6: ensure packet data is writable before modifying SRH and IPv6 DA
    494d9ebed3edf net: ipv6: keep room for the mac header in dst_dev_overhead()
    90c4ab670895a xfrm: hold net_device reference under RCU in bundle creation
    eed532b874790 net: bridge: vlan: fix bugs caused by switchdev deletion errors
    4034def9d6386 drm/xe: Don't disable GuCRC in suspend path
    dfb3b00f712e4 drm/xe/xe_survivability: Remove unused index
    34661800afde3 wifi: ath12k: fix EHT TX MCS limitation due to wrong 20 MHz-only parsing
    f3eee3e11aa8c perf: Fix null pointer access in is_include_guest_event()
    400c72f4d5be4 9p: free the session after a grace period
    c98acb24fa284 9p: fix privport option setting wrong RDMA field
    eeadf0fd1997c 9p: fix access mode flags being ORed instead of replaced
    31efc73785ef5 9p: fix memory leak in v9fs_init_fs_context error path
    136a6f1bb1dd2 powerpc/watchdog: disable watchdog when watchdog_thresh=0
    06776d859f7fc tcp: fix NULL pointer dereference when restarting a Fast Open listener
    4ef5a909c2bc1 nvme: fix deadlock on nvme_subsystems_lock in nvme_init_subsystem()
    c690f1e1e330e sctp: fix skb_over_panic when adding addresses with a pending delete of another family
    528cda558eeaa accel/ivpu: Defer recovery until probe completes
    61f99e5d24408 gpio: mpsse: reject bulk-in endpoints smaller than 3 bytes
    4dbab6c00d5e2 blk-mq: take quiesce_lock when removing a queue from the tag set
    f81bb46c2c053 fou: reserve headroom before pushing the encap header
    c90eab7a4c252 iio: trigger: Return an error when the trigger has no free irq
    e2bb8f31a312f iio: trigger: free the trigger ID after device_del()
    d23f817fefcfe iio: temperature: mlx90614: Fix dual channel probe condition check
    22d087a71f1ed iio: proximity: sx9500: ignore event config writes that don't change state
    294ba20e7413e iio: proximity: sx9324: fix out-of-bounds read of scan period table
    cac8ad11a53b4 iio: magnetometer: tlv493d: fix magnetic field scale
    9d495a1ccf5f5 iio: magnetometer: mmc35240: leave cache-only mode before the cache sync
    46e33eead585c iio: light: vcnl4035: Fix reversed ALS mode bit
    654ab8f7d5448 iio: light: tsl2591: don't divide by zero
    d1bd1a38c727b iio: imu: kmx61: reject duplicate event disable
    697b4c9c6c7e0 iio: imu: inv_mpu6050: fix swapped accel and gyro startup times
    e6f99c2a9cef5 iio: imu: inv_mpu6050: fix magnetometer scale of Y and Z axes
    1db69cf2641a2 iio: imu: inv_icm42600: fix parsing of all FIFO frames for odr change
    d45a646a6024f iio: humidity: am2315: fix negative temperature decoding
    dce9861ab4e43 iio: hid-sensors: fix fractional part for unit exponents -7 and -8
    da5e2a9a16cd6 iio: hid-sensor: Fix scale for magnetic north heading
    f898069c93325 iio: gyro: bmg160: reject duplicate event disable
    73bf0913e1166 iio: dac: mcp4725: Update the cached DAC value only on success
    f67d44572c555 iio: common: scmi_sensors: fix truncating 64-bit divisions
    39012199e2952 iio: atlas-ezo: Fix humidity channel read support
    6c9949aed8266 iio: afe: rescale: expose offset if rescaler or source has one
    7c9aac70f959f iio: acpi: Accept comma separated values in ROTM strings
    f21d404b1f7ac iio: accel: kxsd9: Fix potential use-after-free on removal
    40da67a4193b6 iio: accel: adxl313: add missing buffer selections in Kconfig
    0c00263743264 dt-bindings: iio: adc: Add syscon property for multi-SCU SoCs
    a9d2bb5b098ec USB: serial: io_edgeport: serialise MCR accesses
    9197f51f06e25 USB: serial: io_edgeport: fix potential use-after-free on disconnect
    db3e3f1c9a68d USB: serial: io_edgeport: fix potential fifo corruption
    82a7245a60425 USB: serial: io_edgeport: move initial termios update to open()
    2086dab5e1bc0 USB: serial: io_edgeport: fix potential NULL-deref at open
    9e015d664b458 USB: serial: io_edgeport: fix potential close() use-after-free
    3fb35324b57e6 USB: serial: io_edgeport: fix NULL-deref on early status
    0b151424054d8 USB: serial: upd78f0730: fix NULL-deref on hangup
    0c170ace4a09f USB: serial: sierra: validate URB length in instat callback
    40d8518dd43dd USB: serial: garmin_gps: validate packet data length in nat_receive()
    70fd726ff1da1 drm/amdgpu: fix the error handling of amdgpu_vm_init_entities()
    38398012ed59d drm/amdkfd: skip GPUs without a VM when checkpointing the BO mappings
    4fd26ab4d6ce6 w1: w1_therm: leave the slaves of other families alone
    7109d4e308d6d w1: use the bus mutex for the "rw" file
    ac2505e34311d w1: remove the master's files before taking its locks
    016d555ff77ff w1: netlink: drop the slave after the bus is unlocked
    afa720aeb9329 w1: ds28e04: use the bus mutex to talk on the bus
    5bda464ec9adf w1: ds2805: use the bus mutex to talk on the bus
    ca6925f98f79c w1: ds2482: set the strong pull-up with its byte
    83e4802d08870 w1: don't hold list_mutex while a slave is torn down
    8eafce9ade881 usb: dwc3: xilinx: fix system suspend and resume PHY handling
    d83d3dc01d2d9 usb: dwc3: gadget: Wait for End Transfer completion on ep disable
    ce3dcf963822c usb: dwc3: gadget: Track a timed out End Transfer
    199e3e4d5bb52 usb: dwc3: gadget: Reset endpoint flags on controller start
    4841f7eecd4fd usb: dwc3: gadget: Reject requests to a disabled endpoint
    178318b25bc14 usb: dwc3: gadget: Recover from End Transfer timeout
    4f6e7ade2ee9a usb: dwc3: gadget: Issue no-op Start Transfer only for stream endpoints
    9ab2ae6f442ac usb: dwc3: gadget: Clear delayed stop on End Transfer completion
    c36bf20e3928f usb: gadget: u_serial: pin ports while TTYs are installed
    ea6e4e3a7c845 usb: gadget: u_serial: fix NULL deref in gs_close() after failed open
    d6676f2bdd571 usb: gadget: f_ncm: restart the TX timer if the TX freelist is empty
    41b3f72bc94c7 usb: gadget: f_midi: fix UAF race during IN request handling
    5c0e66058314f usb: gadget: f_mass_storage: take filesem in nofua store to fix backing-file UAF
    a9e44abc08f97 usb: xhci: disable the correct slot on alloc_dev failure
    ceaee811c240d usb: typec: ucsi: Set ucsi->connector before enabling notifications
    2468252d9190e usb: usbtest: prevent divide by zero in simple_io() with zero length
    3a4533ec3e88f usb: uas: ignore UAS for ASMT135x bridges (174c:55aa)
    95819b29c6f68 usb: typec: nb7vpq904m: Set client data in probe to avoid crash on remove
    03c312733fd70 usb: typec: mux: fsa4480: Keep the USB 2.0 switch on in DP-only modes
    1991a62c2f6d1 USB: serial: oti6858: fix the teardown order in close
    d3f51974d4e74 USB: serial: garmin_gps: fix deadlock on reset request
    fc92d5c22a91e usb: pci-quirks: always assert xHCI OS ownership
    81cc4a777fa00 USB: cdc-acm: fix NULL-deref on hangup
    0c5c1e29b14c2 tty: fix misapplied compat_ptr() in tty_compat_ioctl()
    1a8f4be899b6a serial: samsung: put the previous baud clock
    b0cc11d8a36cb serial: samsung: don't leak the tty on an RX IRQ
    798fc48311c52 serial: rda: free the interrupt on shutdown
    230db52ccd19c serial: core: respect runtime PM when sending x_char
    3d6680bf46834 serial: 8250_lpss: don't divide by 0 above 6.25 Mbaud
    29f37ec79e879 misc: vmw_vmci: wait for callbacks in event unsubscribe
    25ffda983fd87 misc: ibmvmc: initialize HMC state before device registration
    16404c435fdf9 misc: bcm-vk: fix DMA allocation memory leak
    ad74886596132 iio: sx9310: use the data of the I2C table
    7ca1dd2fc9f89 iio: hid-sensors: fix a division by zero
    481825d90861b iio: addac: ad74413r: fix the values of set_multiple
    3c8e2c5913987 iio: adc: check the result of ad_sd_init()
    5856b2384e385 iio: accel: adxl380: don't stay in standby on -EINVAL
    f7aba6397bba6 comedi: vmk80xx: report failed transfers of the K8061
    ca582b9c8467e comedi: ni_tio: Fix overflow of the clock period
    49b5388cc8b63 comedi: ni_660x: don't poll without a DMA channel
    c1bde6e9975f9 comedi: addi_apci_1500: fix clearing of the gate enable
    34aa97b7a23d0 vt: serialise the producers of the flip buffer
    e450925162962 dm-thin: fix parsing of feature arguments
    0099e63248871 dm-thin: fix leak if __set_snapshot_details fails
    2939817677178 dm-thin: fix data corruption if discard races with regular I/O
    178d1d3260c97 dm-raid: fix use-after-free in raid_dtr()
    ba1f45e8624e6 dm-raid: bound array_position before indexing failed_devices
    1bc26efb5dda9 dm-integrity: don't attempt to commit journal on disabled device
    81e5a4f56e221 dm-integrity: don't recalculate with HMAC because of a dirty bitmap
    b21d25b0046d1 dm-crypt: defer async write submission to write thread
    6ae0c2c946957 dm-crypt: reject integrity_key_size with non-authenc AEAD ciphers
    007738a81ed06 dm-cache: fix ending a cursor that never began
    341f197cfc0aa dm-cache: fix NULL pointer dereference on open failure
    bde66db4cb6ac dm zoned: do not reclaim a random zone into another random zone
    39d3c5531e7bb dm zoned: back off when reclaim cannot make progress
    19ff998f1d27e dm snapshot: fix discard writing into the next COW chunk
    25d677bbd67a1 dm snapshot: split discards on chunk boundaries
    d6fec458f06fd dm snapshot: fix discard_granularity unit in snapshot_io_hints
    67284a267a4bd dm persistent data: don't leak bufio buffer if find_leaf fails
    eb9fce219e535 dm persistent data: don't ignore writeback errors
    fce4219775043 dm persistent data: test return value of node_copy
    00a5f87d1a262 dm-verity: don't restart or panic on errors during system shutdown
    ab8bfdfcbd88e dm-sysfs: fix misbehavior if kobject_init_and_add fails
    6c674eb2ba966 dm-pcache: do not advance dirty_tail after backing flush failure
    af2655d9889ff dm thin: avoid wrapping no_space_timeout
    8d576f249ca28 dm mpath: cap queue_if_no_path_timeout_secs
    a375493b05df8 dm mpath: fix buffer overflow in parse_hw_handler()
    263652c471b0f dm crypt: fix use of uninitialized percpu_counter in ctr error path
    f98c4c79e505c dm cache: reject kcopyd client destory if it setup failed
    fbc4647710b6c dm: Reject table setup after queue or disk teardown
    573320c29c87f dm: fix infinite loop in dm_blk_do_report_zones()
    4d9afedd1a807 dm: fail a REQ_PREFLUSH bio with data when its preflush fails
    2fb99690d4eb2 dm: avoid double-dropping the zone reset submission reference
    d8054c8c828d5 dm log userspace: drop the device reference on error
    63ac0e4293f03 smb: client: validate descriptor headers before query result allocation
    4496c1f86ec80 smb: client: skip NULL channel in __cifs_put_smb_ses()
    1337852095b6e smb: client: retry writes that couldn't be issued due to a reconnect
    91d8dfbc7afea smb: client: issue writes from a worker if the task is dying
    800f206086ad9 smb: client: hold the inode across cifs_oplock_break()
    19496367fc60e smb: client: flush deferred handles of other names before a hard link open
    3d6613f19f9d4 smb: client: fix out-of-bounds read in dfs_parse_target_referral()
    59a1da069f151 smb: client: fix OOB write when compounding SMB2_IOCTL with encryption
    c051139a93606 smb: client: fix double conversion of DFS path in setup_dfs_ref()
    70d921aded38c smb: client: don't block dying tasks waiting for writeback on fsync
    e00d4565bd41f smb: client: don't block dying tasks waiting for writeback on close
    a7c4a5654e383 smb: client: compare owner and group SIDs using their encoded lengths
    d9467d628aaa3 smb: client: bound invalid NTLMSSP signature diagnostic
    5c45f045c866c ovl: do not allow nfs_export with data-only layers
    04fac1d6ce16a ovl: return EIO if the lowerdata is missing
    38dc476f3fc01 ovl: report the requested redirect_dir mode in conflicting options
    cd9883d69d7fa ovl: reject different lower idmaps on the same fs
    e11e182067d66 ovl: do not always clear absolute_redirect
    37afe25c6e20b gpio: virtuser: remove the debugfs files before freeing the line data
    e7c506ae22ca4 gpio: virtuser: fix interrupt leak and UAF
    029f8c28ad22c gpio: sodaville: fix use-after-free bug when registering the irqchip
    aede204cd032f gpio: rockchip: Fix debounce arithmetic for GPIO v2
    2d175ac3b6e76 gpio: brcmstb: fix UAF after IRQ domain setup failure
    8f3cbcaff7357 gpio: aspeed: Preserve the pending G7 interrupt status on control writes
    ca04ad88b5054 gpio: aspeed: Clear only the acked line's G4 interrupt status
    94a21d4811f8a wifi: mac80211: bound pending OCB station allocations
    524924680ca32 wifi: mac80211: bound pending IBSS station allocations
    dc0e48d866640 wifi: mac80211: fix use-after-free on TTLM disconnect
    d9442f66f688a wifi: mac80211: restore dormant links when link updates fail
    0847c17272037 wifi: mac80211: reject invalid EHT guard intervals in airtime estimates
    ad4461c5290e9 wifi: mac80211: recheck the OCB station limit before insertion
    fa4b73f981d27 wifi: mac80211: recheck the IBSS station limit before insertion
    635dcbd6c069c wifi: mac80211: recheck injected headers after removing FCS
    84b92e0533a6b wifi: mac80211: drain link readers before stopping removed links
    8154b50e8d2c2 wifi: mac80211: fix use-after-free when MLO link setup is rolled back
    7fc79f6f87811 wifi: cfg80211: don't truncate the merged MBSSID profile length
    62d8467ef206a wifi: cfg80211: preserve mesh A-MSDU lengths when adding mesh headers
    92270d2baaa6f wifi: cfg80211: release rejected nontransmitted BSS reference
    8d69583f2d514 wifi: ath9k_htc: do not start ANI before the first channel is set
    46ded92dfbbc2 wifi: ath12k: assign device id from the WSI index
    26cb8ef4210e0 tracing/probes: Reject array count on non-dereference string sources
    6d86631ffac15 tracing/probes: Fix user-space dereference string array store type
    a7470df0fd617 tracing/probes: Fix missing BTF kind checks in char pointer/array helpers
    1659ec8dd251b tracing/probes: Enable newly appended probe when target event is enabled
    276a69d430841 tracing/probes: Check enabled and busy state before unlinking sibling probes
    179d5528b038d tracing/eprobe: Disallow attaching eprobes to fprobe events
    27e425db2b8e9 tracing/eprobe: Fix 1-byte signed field fetch in get_event_field()
    988fb0b3f2d55 tracing/uprobes: Fix memory leak of tail in __trace_uprobe_create()
    02847d31befb0 tracing/perf: Clear stop state in perf_trace_add()
    237981cefb414 LoongArch: KVM: Reject repeated PCH-PIC CTRL_INIT
    7be0c3c54a855 LoongArch: KVM: Propagate real error code in kvm_pch_pic_create()
    c2ff4739a617d LoongArch: Restore KFENCE pages through DMW on resume
    907305030bbb4 LoongArch: kexec_file: Fix elf_headers memory leak in retry loop
    9b8a81d9212dc LoongArch: kexec_file: Fix a modified cmdline leak
    a45e798741ca5 sctp: reset stored flag for each association
    9e8555cfebb67 sctp: report the partially delivered MID in PARTIAL_DELIVERY_ABORTED
    369cff97fb549 sctp: fix I-FORWARD-TSN handling of fragments on other streams
    752bcb870d89d sctp: fix ASCONF address change on single-homed hosts
    23c1b71f7778e sctp: avoid requeueing pending control chunks
    4f1a96a51e1cb sctp: abort unordered partial delivery when its message is skipped
    a87f481352658 sched/core: Fix cpuset_mutex double unlock in __sched_setscheduler()
    b4fd3e2f7cd85 sched/uclamp: Reject clamp values above SCHED_CAPACITY_SCALE
    835d45cdfcffa sched/deadline: Fix spurious -EPERM for migration-disabled tasks
    88c9b4d467981 s390/dasd: Don't trust userspace-supplied result field in format check
    099f7e35e0126 s390/dasd: Fix wrong free and refcount leak in build_check_tcw error path
    4ce6bfec6504e hwmon: (max31760) Report 0 RPM before the first fan speed measurement
    ddfcab8277bb0 hwmon: (max31760) Leave standby mode at probe
    5f2e545985465 hwmon: (max31760) Fix the local temperature limit registers
    71a49058037c3 hwmon: (scmi) Check channel config allocation
    397fe449f84ca hwmon: (sy7636a) fix negative temperatures
    42c50abec9ee5 hwmon: (pmbus/mp2975) Get vout fault limits dynamically
    c8cd7e0ecd848 hwmon: (gpio-fan) Fix runtime PM imbalance in probe and teardown
    8b0e8cf7eaa3b hwmon: (aht10) Fix update_interval overflow on 64-bit
    99e1b9ddd5eeb xen/pvcalls: destroy the per-socket workqueue on release
    c9890f71bd693 xen/pvcalls: unwind pvcalls_new_active_socket() step by step
    de87d311d5a3a xen/privcmd: fix double free when an irqfd is shut down twice
    59b664d755339 xen/gntdev: fix deadlock between map ioctl and mmap
    48785a80b30b8 x86/video: Preserve the default VGA fallback for legacy modes
    cafda8fc0f7e6 x86/mm: Ensure write visibility during LDT installation
    4bb6bef1fe13a x86/CPU/AMD: Don't print reset reason in VMs
    c0ebebb7a2963 watchdog: npcm: fix clock prepare leak when setting timeout on a running watchdog
    2bc91a930076b spi: tegra210-quad: Track DMA mapping state
    d40fe46279141 tpm: flush timeout work outside buffer_mutex to avoid deadlock
    53958ee9043b0 tpm: eventlog: check the payload size before reading tag events
    5a84e362017d4 tpm: Check return value of crypto_kpp_set_secret()
    2a67e1fc83c15 tpm: acpi: Fix memory leak at tpm_read_log_acpi() error path
    f1d9ccd296524 timekeeping: Refresh auxiliary base before offset validation
    0a45be34ff59f timekeeping: Read getboottime64() offsets under the sequence counter
    871e96ff92400 SUNRPC: Fix TCP-with-TLS transport class identification
    8130bccfc0268 software node: only let the owner release a managed node
    e1d1bbcf401b2 cpufreq: Cache post-resolution target frequency in __resolve_freq()
    14a8a9e1d0f70 cpufreq: intel_pstate: Use rdmsrq_safe() to read MSR_MISC_PWR_MGMT
    a2361cb0df842 cpufreq: intel_pstate: Clear last written P-state value on suspend
    a9d0c2da07665 cpufreq: Improve suspend-resume synchronization
    cee0514180bf3 cpufreq: acpi-cpufreq: fix P-state index mismatch in extract_io()
    1d9808f302031 arm64: suspend: Save GCS state over suspend
    bdfbe1dcc3b8e arm64: suspend: Save POR_EL0 over suspend
    548bfbf50cf0b arm64: ptrace: don't warn on missing siginfo in a group-stop
    c4480730dd2c0 arm64: kexec_file: Do not use CMA for images with a non-zero text_offset
    b7576d8e0f03a arm64: errata: Add Cortex-A715/A720 AMU core counter workaround
    ce87a9bc0bdd3 arm64/gcs: Ignore attempts to change GCS mode during signal return
    e8a2c6fe88a82 fs/splice: clamp an over-reported write_iter result
    ff5b00fdf78b7 fs/proc: fix the write length returned by proc_sys_call_handler()
    d41c3c8f10b45 fs/adfs: bound directory entry name length in adfs_fplus_getnext()
    fcece836e3ff8 dcache: let d_invalidate() wait for a d_set_mounted() in flight
    052a1969e83f7 crypto: essiv - fix use-after-free in AEAD path
    c1bb0e19f4a96 crypto: caam - reject overlong RSA CRT parameters
    ddca901b47d02 cgroup/cpuset: Don't revive invalid partition without active CPU on hotplug
    87cc3e632eb96 Bluetooth: L2CAP: Keep recvmsg from resuming a closed channel
    9eff086093ba3 Bluetooth: hci_qca: fix use-after-free in ibs debugfs files
    93d82fc616e93 ASoC: SOF: ipc4-topology: Fix pin format leak in process widget setup
    61d06a7c4d523 PM: runtime: Update last_busy in rpm_resume() for active devices
    42db2c4102deb perf/hw_breakpoint: Clear stop state in hw_breakpoint_add()
    1c7567304c778 perf/core: Do not resurrect cpuctx->cgrp after last cgroup event exit
    60694e0f8940a openvswitch: advance by the real header length in get_ipv6_ext_hdrs()
    fa5f4113912ba NFSv4: Prevent indefinite waits for out-of-order OPEN stateids
    a88dae565a7ad net/sched: act_ife: require a full Ethernet header on egress
    b0f2e314b55d8 net/sched: act_ife: encode configured zero metadata values
    c60b4e6002f08 net/sched: sch_teql: reject qdiscs from another network namespace
    98fe784a273bf netfs: don't hang a read whose retry is abandoned
    2f98ae6748190 netfs: keep the prepare_read errno when abandoning read retries
    9d5134f0bc665 netfs: preserve prepare_write errno on reissue
    c52a0d27f6370 netfilter: flowtable: extend ct timeout of offloaded GRE flows
    520977f1606b8 netfilter: xt_recent: do not call remove_proc_entry() under recent_lock
    8af58634154e5 netfilter: nf_dup: preserve guard across NFQUEUE reinjection
    cb5c7e1851014 net: gro: invalidate frag0 after a pull
    63bf164976eaa net: gro: do not undo remote checksum offload on merged packets
    6e5f08e089b69 net: gro: avoid parsing headers from shared fragments
    664e92a740fc6 hv_sock: Report no unread data before a channel is available
    a1f6aa3db5671 hv_netvsc: Stop PPI parsing on invalid metadata
    d9f6e5e6a41fc gtp: free the skb after handling an echo response
    adcdf2952ba52 ipvs: fix protocol data lifetime during namespace teardown
    2d9837560e0eb ipvs: Defer application parent freeing until after RCU readers
    d0a692fce5408 ipv6: reject routes without an inet6_dev
    c3e7d0e8dfecf ipv6: fix cached route reuse for control messages
    142723bd3ac8c ipv4: fib_trie: prevent speculative out-of-bounds child access
    9b9e9bf016ca6 ipv4: keep XFRM headers out of corked skb lengths
    708599d7070f8 mptcp: reject DATA_ACKs against a reversed send interval
    509fce20f6a5e seg6: validate state in netfilter continuations
    b6410a98a09e1 tcp: fix request_sock use-after-free during Fast Open accept()
    61002aa895d50 tcp: fix authentication bypass via unsupported TCP auth options
    0fad9b99568af tcp: do not coalesce segments after FIN
    2325edb8908f0 tls: only install push_pending_record for a TX context
    d37531439e362 tsacct: Keep task begin times stable across suspend
    4e37ef5254588 vsock/virtio: clear vqs[] to avoid a UAF on a failed PM restore
    5a2eb6842541e xsk: defer software checksum until the skb is complete
    fbaa4b7774bb0 net: usb: lan78xx: let unregister_netdev() stop phylink
    ca964886acb25 net: stmmac: ptp: fix support for PTP_EXTTS_REQUEST2 ioctl
    ca7b1a37e8858 net: mana: report RX checksum offload for IPv6
    53000e55ae88f net: leave O_NONBLOCK to the sendmsg and recvmsg syscalls
    f9f0914a0c870 net: dsa: microchip: initialize the IRQ access mutex
    b90dae083ffe9 net: bridge: use one headroom snapshot for ND replies
    420319c0f4236 net/smc: fix link group ownership in handshake abort
    f57659ad6fe30 net/smc: fix lgr/lnk lifetime vs diag reader race
    445b7f155136e net/rds: Do not unpin a page after a failed atomic pin
    d08780661836f net/mlx5e: SHAMPO, Disable end padding when relaxed ordering is supported
    5722c41774b1c net/mlx5e: Fix queue stats access to queues without stats
    c99d346829b31 mctp: accept MSG_CMSG_COMPAT in recvmsg
    92b5b6a909653 macsec: reject frames that decapsulate into runt Ethernet frames
    b44e03bc44547 net: dst_metadata: fix memcmp overread in skb_metadata_dst_cmp
    b41dab7140528 coda: honor the append state of each write
    b252abcdaf20a btrfs: fix bio counter and bioc leak when async checksumming fails
    39feec0f1dd61 mm/page_alloc: clear ->private of deferred free pages
    9712d8a83ed5d mm/page_alloc: snapshot the preferred zone against shrink rebuilds
    6cf5a14c21fdb mm/page_alloc: detect zonelist rebuilds from memory hot-add
    f6ebb3ee0ac9a mm/page_alloc: keep the pagesets of an empty zone
    74ac6e544d5e9 mm/page_alloc: don't undo another isolation in alloc_contig_range
    719fb96b2a193 mm/memory_hotplug: resize zones under their seqlock
    996065285783f mm/mempolicy: read the zoneref slot once in mempolicy_slab_node()
    2524d8f197b94 mm: page_frag: refill the cache for large fragments
    be4d075a26228 mm, page_alloc: pass zone pointer to trace_reclaim_retry_zone
    36677752d17ca mm/mmzone: read the zoneref slot once in zonelist_zone()
    9d554f7d94527 libfs: make i_rwsem the lock of the offset tree
    2903d7003db32 splice, net: avoid MSG_MORE when the bvec array fills
    320916e59b819 fs: fix the SEEK_CUR f_lock condition
    eac2998910605 aio: don't let exit_aio() return before complete() is done
    ca1471c8b310b eventpoll: wake the next waiter when a woken waiter is killed
    2cdaf4f2b12be pidfd: restrict task access ioctls to the caller's pid namespace
    dcd0f4b14395a backing-file: pass RWF_NOAPPEND to synchronous writes
    2b049d0432dc3 errseq: don't let errseq_check_and_advance() hide later errors
    729c6f3e8127e mmc: meson-gx: name the limit of the CMD_CFG timeout field
    8b6988a7c6b2f mmc: meson-gx: report the longest busy wait the controller can do
    4add0054deed5 mmc: meson-gx: honour the busy timeout for R1b commands
    88ca99ac475f7 mmc: meson-gx: report busy from DAT0 alone
    5628703e19d21 mmc: sdhci-esdhc-imx: map unsupported driver type to Type B
    c5b789647be1b mmc: omap: synchronize clock timer before disabling fclk
    03bdd4ff177df mmc: mmci: fix DMA channel leak when mmc_add_host() fails
    d9a1ec6df3fa4 mmc: sunxi: fix clock and runtime PM leaks on probe failure
    b6841c65c6e5d mmc: jz4740: Remove the host before resetting the controller
    e022fa2c850a6 kprobes: Validate re-registration earlier in register_kretprobe()
    3c04c042d1073 kprobes: Fix double free and NULL deref in unregister_kretprobes()
    89714478eb9b2 kprobes: Fix error return and slot leak in __register_kprobe()
    2bbe1d2fc1986 tracing/selftests: Fix false bashism in kprobe_non_uniq_symbol.tc
    9908590cd0f89 selftests/ftrace: Add missing spaces after ! in probe syntax tests
    24896d504fc17 ALSA: hda: Fix [codec] ID matching in patch files for IDs with bit 31 set
    63bf066480ffd ALSA: usb-audio: Drop capture packets with bogus actual_length
    3806cde5bfd63 ALSA: hda/realtek: Fix the Dell XPS 8940 headset microphone
    052168fce0dc3 ALSA: caiaq: Kill EP1 URB before unregistering the input device
    710bb8c5440b4 bootconfig: Allow keys with the maximum supported depth
    3a7532a40fd25 KEYS: Verify the key identity in __key_unlink_begin
    e2e9a6f81ec8c KEYS: Reject descriptions larger than KEY_MAX_DESC_SIZE
    47635bc2b38c3 tracing/eprobe: Install the trigger for every instance that enables the eprobe
    4ab4c61a713b2 mm/slub: refill prefilled sheaves from the barn
    0a76b130866b8 Bluetooth: 6lowpan: avoid concurrent peer_del() in bt_6lowpan_disconnect
    96ef644df93b4 pidfs: do not report fields that do not fit into the caller's struct
    90f8de0b7e70f blk-mq-dma: initialize the dma state for P2P, too
    85525fab62d8d ice: use reference counting and SRCU for PTP port access
    88427a63afa99 ipv6: Protect multiple routes insertion by table lock.
    26d9be0889a45 tls: Honor O_NONBLOCK in tls_sw_splice_read()
    bf274719847ec block: don't enter reclaim under rq_qos_mutex
    31ffda4233c5e ksmbd: return complete and aligned stream information
    afd3039627d97 tls: keep TX and RX hardware offload on the same device
    8ddc9a086da47 net-sysfs: reject a one-entry RPS flow table
    2bf613d098ffd sched_ext: Reject rq-lock-taking kfuncs in tracing programs
    a034ee229f4af ksmbd: use the resolved share path for the share root
    b2244abcbec19 cgroup/cpuset: Release invalid isolated CPUs with a shrunk root partition parent
    4ad1d8f1abec2 cgroup/cpuset: Release invalid isolated CPUs in compute_partition_effective_cpumask()
    a9fae9d9240fb cgroup/cpuset: Prevent recursive call of remote_cpus_update() via update_cpumasks_hier()
    34733f719cdad cgroup/cpuset: Minor fixes to prstate_housekeeping_conflict()
    77d8acae37065 cgroup/cpuset: Properly compute effective xcpus in update_parent_effective_cpumask()
    9846a8c624618 cgroup/cpuset: Find furthest isolated ancestor for invalidated isolated partition
    8bb3738c39599 zram: fix short reads from block_state
    80592f7cb3a2f perf lock contention: Filter events before creating lock_stat
    7b136cf182f06 ALSA: hda/realtek: Add mute and mic-mute LEDs for HP ENVY 16 (103c:8be5)
    767ad17d14d71 ksmbd: fix durable reconnects for root shares
    4fe85727c2cf5 ksmbd: cache the resolved share path for durable reconnects
    5ede854d6c425 ksmbd: disconnect on invalid encryption transform flags
    15be811958a55 exfat: take bitmap_lock at the start of exfat_alloc_cluster()
    8dd879d08328f exfat: fix used_clusters accounting during cluster allocation
    94f69d492ed76 ip6mr: clear skb->cb[] in reg_vif_xmit()
    d20aa09095295 xsk: freeze deferred pool teardown without blocking unregister
    c0c910987bef7 RDMA/mlx5: Validate priority in STEERING_ANCHOR_CREATE handler
    52e75bbfc1942 cgroup/cpuset: Properly disabling partition when partition state switching fails
    ac1d3a930f8e6 cgroup/cpuset: Do housekeeping check before converting invalid partition to valid
    3674883f70fa4 cgroup/cpuset: Consider all the exclusive CPUs when doing housekeeping check
    92d57f975b3a0 cgroup/cpuset: Consolidate isolated_cpus_can_update() into prstate_housekeeping_conflict()
    dcdb224f6d355 cgroup/cpuset: Fix a missing isolated_cpus update in update_cpumasks_hier()
    c7e3a385cef3e netfilter: flowtable: reset transport header after nf_flow_encap_pop()
    7e3a5e1e3d570 bpf: Zero-extend the index in inlined bpf_get_func_arg()
    fbd565d1df880 locking/atomic: arc, hexagon, openrisc: Define arch_cmpxchg_local()
    e09c38abd0f8e bpf: Don't take a dynptr argument for a local dynptr
    30c3198b5751f bpf: Let bpf_dynptr_write() mark a global function
    e4bee26f640d6 bpf: Free what map_free() unlinks for sleepable readers
    f1863768d1594 bpf: Assume no bounds for a writable tp with tail calls
    d27a5bdee454e bpf: Assume no bounds for buffers behind a tail call
    29c908a15d033 bpf: Count sleepable callbacks as sleepable map users
    20a0245bc0b28 bpf: Keep a program until its bpf_wq callback has ended
    00ea598142f5b bpf: Don't hand out a linked element as extra element
    101f1998aebe7 dpll: zl3073x: make embedded sync follow the output carrier frequency
    158ae6ffd3ae5 pinctrl: stm32: Fix the unit of the hwspinlock timeout
    e0746acaf920d irqchip/mst-intc: Validate the DT interrupt range
    3fa45f375372d Bluetooth: hci_event: Fix LE link drop on remote features command status
    60df0cc136d45 Bluetooth: btintel_pcie: fix PM flow for S0ix, S3 and S4
    80e69239e0701 Bluetooth: btintel_pcie: remove duplicate BTINTEL_PCIE_MAGIC_NUM definition
    7cbb88f601c26 RDMA/bnxt_re: Unpublish QP table before freeing it
    fb126666cf5a5 RDMA/bnxt_re: Use kvzalloc for QP table allocation
    662c7cbf5b5b3 bnge: skip dev_addr when building the VNIC unicast list
    52b450b7c700b wifi: ath12k: avoid IDR mutation during pending mgmt TX cleanup
    b3101cb2147ae wifi: ath12k: Fix NAPI resource leaks in AHB external IRQ paths
    edac9ae03c844 net: stmmac: align real_num_tx_queues to mqprio configuration
    4a6679a337c36 net: stmmac: set real_num_tx_queues to max(offset + count)
    f737e2f3f0a3f drm/panfrost: Fix PM refcnt and autosuspend issues at device probe/remove
    2593dedca98f2 net: devmem: check uid and netns in net_devmem_get_binding()
    d80ceef58d496 dmaengine: ste_dma40: Preserve the LCPA I/O address space
    9f3ec4b8c4fec RDMA/core: Clear driver_udata before destroying objects in rdma_core
    0f42d81c94332 RDMA/rtrs-clt: Fix recv repost to satisfy ib_drain_rq
    5774a1043cabe ALSA: hda/realtek: Fix mute LEDs on HP ENVY 17-cr1xxx
    35939aa04c41e cxl/port: Attach endpoints to a dport under the lock that pins it
    34644966b0b48 dma-direct: Restore arch_dma_alloc() for the DMA_ATTR_NO_KERNEL_MAPPING case
    4350e90113ce8 wifi: nl80211: reject zero RNR/MBSSID elements
    692d4d068ef1f net: macb: configure ENST registers for all queues
    c3e8fd22927da ALSA: aloop: Avoid a bad mixure of guard() and goto
    1202b86596a7d ALSA: pcmtest: Fix leak at probe error
    adb6aba011b9a net: stmmac: fix TX coalesce race and div-by-zero in XDP/legacy path
    481b2bacf375d fs/ntfs3: check return values in indx_delete_entry()
    39db31551eb41 drm/amd/display: declare amdgpu_dm_atomic_state_template as an event class
    933b525ee6ccf wifi: mt76: mt7921: fix of_node reference leaks in regd update
    e360d46ddcf22 wifi: mt76: mt7996: free the WTBL index if a link allocation fails
    bbc2cf06db8f5 dmaengine: ste_dma40: Recover coalesced cyclic callbacks
    f9a85ef22f463 dmaengine: ste_dma40: Fix cyclic transfer residue
    fa7894deb868a dlm: validate node weights before building member array
    922c1cb1af60c drm/msm/a5xx: don't read the GPMU registers on GPUs without a GPMU
    7bd2c17d756a9 iommu/arm-smmu-v3: Don't rb_erase() a never-inserted stream node
    1f21b3989c40f scsi: scsi_debug: Enforce physical block alignment of zoned writes
    cda6fbc73ecf1 bpf: Roll back freplace link state when bpf_arch_text_poke() fails
    5853ffdd61233 mm/memory_hotplug: fix missing rollback in __add_pages()
    221dfe3a07e0b serial: 8250_mid: Add missing module namespace import for SERIAL_8250
    0a97cd8b8ae60 ALSA: usb-audio: Fix UAC2 mixer unit request handling
    7d223c5f704f4 perf evsel: Clamp sample_id size for ksymbol, bpf, and text_poke events
    9fb01e49101c3 powerpc/interrupt: Use early_radix_enabled() in NMI real-mode guard
    28ef22ce656e3 powerpc/bpf: Move out dummy_tramp_addr after Long branch stub
    c071dea874b21 RDMA/bnxt_re: Serialize dcb_wq access against async notifier
    b5ff026b41d2f RDMA/mlx5: Set QP event handler before firmware QPC insertion
    153910941c06e RDMA/vmw_pvrdma: Pin QP and SRQ rings writable to match device DMA write access
    5683fed676770 tools/nolibc: fix readdir_r() with 64-bit directory offsets
    8c22349f05366 bpf: Rebase the exception callback subprog when dead subprogs are removed
    33070fc10c501 arm64: dts: qcom: lemans-evk: fix SerDes PHY regulator supplies
    c7eecfebfedcc ACPI: PCC: Free channel on OpRegion deactivation
    1649dbcdfb1b7 wifi: ath12k: fix out-of-bounds access on TX stats arrays
    a453c6fa39d5f wifi: ath12k: fix skb leak on monitor PPDU ID wraparound
    488d185727acd wifi: ath12k: place dp_mon_mpdu on stack in mon dst reap loop
    3b310cba823d6 wifi: ath12k: fix stale tail_msdu pointer returned from mpdu_pop
    7e1740e12245e wifi: ath12k: free pending MSDUs on duplicate mon link descriptor
    0e473e27d57b8 wifi: ath12k: fix skb leak on paddr mismatch in wifi7 mon RX pop
    8d3b90e49526c arm64: dts: qcom: x1-asus-vivobook-s15: Mark the EC reset gpio as reserved
    4b42329695898 perf machine: Add session back pointer to fix out of bounds read
    6cf5184cef19d platform/x86/intel/pmt: complete pcidev to device update
    9797c6738718d fuse: zero the correct range on a short read reply
    e81530cbce0b7 bpf: Fix uninit read for helper mem args on partially spilled slots
    a2021a80256fe bpf: Fix uninit read for non-fetch atomics on partially spilled slots
    fe416645a7c67 bpf: Don't converge a loop on an iterator that was created anew
    cd6f4f06637df bpf: Fix overflow of jump offset in may_goto expansion
    e76fc81e1f149 bpf: Adjust pc-relative insn copied into its own patch
    1545deb8c5266 bpf, x86: Fix timed may_goto with private stack
    cb9ce921460fb ASoC: mediatek: mt8188: fix clk leak on error in audsys_clk_register
    053454880a3d4 bpf: Look at frame 0 when telling async callback entries apart
    31594d4872dfd bpf: Check fastcall stack contract once for all stack accesses
    e76d6740254af accel/amdxdna: Preallocate hardware context schedulers
    9e546376544a2 mfd: cs42l43: Move cancel_work_sync() into remove
    0743d6510161b bpf: Keep target extended until its last freplace link detaches
    63138be74b88f serial: 8250_mid: wait for LSR tx empty before setting termios
    6e15a84c4d7cc serial: 8250: export and rename wait_for_xmitr()
    7eb8b19a140ac crypto: qat - hold cfg->lock when accessing config sections
    f28dff948a915 wifi: rtl8xxxu: preserve RX requests across recoverable transfer errors
    29c3da645c759 wifi: rtl8xxxu: unwind incomplete receive startup
    e0db3575de093 i3c: mipi-i3c-hci: Process multiple IBIs per interrupt
    f97a85e71616c drm/connector: hdmi: Handle reset() state allocation failure
    28b37988e2f09 perf dso: Separate libbfd and cmd addr2line caches to fix confusion
    8a36f2ea4d0f0 thermal/drivers/airoha: Request the EN7581 IRQ after zone registration
    e46c57c6503ee cxl/region: Unregister the pmem region when the bridge is unbound
    3c79f3c0be9d0 cxl/cdat: Fix uninitialized stack use in bandwidth gathering
    a5aaaa84d215f accel/amdxdna: Fix race between unmap and free BO
    f9d356473844e phy: samsung: usbdrd: propagate GS101 PIPE3 lock failures
    c42c340308670 accel/amdxdna: Fix unsafe use of handle_mm_fault()
    f042d34147a72 ACPI: glue: Rearrange acpi_bind_one() to avoid breakage
    186eda2a5e7ce crypto: inside-secure - Zeroize temporary arrays on stack with sensitive data
    b01aaeb24d0ea sit: charge ip_tunnel_prl_entry allocations to memcg
    11c984a270af2 wifi: ath12k: preserve PPDU state across monitor status buffers
    0ea1565b2348f wifi: ath12k: fix truncated TX buffer DMA address in MSDU ext descriptor
    837d1f496b983 dmaengine: zynqmp_dma: Free sw_desc_pool on desc_pool_v alloc failure
    77bc546523ebe dmaengine: zynqmp_dma: Fix PM rollback on sw_desc_pool alloc failure
    62daf2617915a perf thread: Fix live-session detection in thread__e_machine()
    6347fdc6af83f ACPI: APEI: GHES: Validate memory error section length before payload access
    bd6f218c6fb39 fuse: don't bump attr_version for async direct read completion
    45a6a9bca876c accel/amdxdna: Fix unexpected wait when flushing notifier_wq
    1c337972af95e cxl/test: Map mock device nodes to an online node
    b502c976ebfb3 drm/panthor: Revisit reqs_lock handling in flush/reset paths
    b5e40f896d571 nvme-tcp: fix use-after-free in nvme_tcp_free_ctrl()
    f8a4276c7021d nvme-tcp: Validate the queue state under the queue lock in the address attribute
    e056a3923fa8c mm/page_alloc: avoid direct reclaim and compaction for costly __GFP_NORETRY allocations
    ea21fc0a71b3c mm/userfaultfd: wake all waiters on unregister
    ebba0fe55fe32 can: skb: make echo skb freeing safe in any IRQ context
    fd7923851298d drm/i915/display: Disable pipe joiner on WCL
    5db5cb62999f3 inet: frags: prevent acceptance of partially authenticated reassembly
    271dd7bb16d88 drm/amd/pm: preserve committed OD features for SMU 13.0.0/13.0.7
    e5d84d6ebec81 ublk: let STOP_DEV cancel the server's commands before its release
    b6211aa495a38 misc: fastrpc: Allocate entire reserved memory for Audio PD in probe
    bbeb5cd29110d powerpc/bpf: fix alignment of long branch trampoline address
    a2fe2e2f5ffa5 media: rc: Add missing locking for keymap
    d1645464bf598 media: rc: Replace open coded krealloc() for keymap
    66a20853f304d NFSD: Destroy a recalled delegation the client does not hold
    931c01918ebb7 mm: khugepaged: fix folio is used after pte_unmap_unlock()
    0f2ca04812f47 s390/zcrypt: Guard domain index uses against speculative bypass
    636a961375add s390/zcrypt: Explicitly use a card variable in _zcrypt_send_cprb
    74ba8a8a61f5f s390/zcrypt: Fix and improve zcrypt reply message verification checks
    3f0b385e1d714 s390/zcrypt: Make apfs a real unsigned int field
    fa60c9c122aaf Xen/gnttab: improve error handling in gnttab_dma_{alloc,free}_pages()
    c147169ff08ae ALSA: aw2-alsa: select SND_PCM
    1b389d9cb3648 KEYS: do not let an unmatched key decide the search result
    ab5f0b5eff11c docs, kprobes: Fix bracket
    31c378b8ef131 tracing: skip boot kprobe setup when no events were requested
    74f9a73053cc3 nsh: limit recursion in nsh_gso_segment()
    9f0dcb70de755 selftests: tls: Skip the zero_len tests when TLS is unavailable
    5e67b09fcf31f net: phy: c45: select BASE-T1 type for the forced speed
    27e7ca2d0ab65 net/mlx5e: IPsec, don't match upper proto selectors in crypto offload TX
    953612cb0115c net: usb: cdc_ncm: don't underflow the NDP room check
    5d950a0eb6820 amt: use ipv6_hdr() in amt_mldv1_leave_handler()
    78850ab8dc35c af_unix: Inherit SO_INQ in unix_stream_connect()
    70f70f27d8148 net: af_unix: useful handling of LSM denials on SCM_RIGHTS
    5e29fbd78c4af net: scm: move scm_detach_fds() from common path to scm_recv_unix()
    afd469adbf804 tcp: Pass req->rsk_listener to inet_csk_reqsk_queue_drop() in tcp_check_req().
    8b321b00ac302 net: virtio: fix UDP tunnel GSO header of VLAN tagged packets
    990e50b40c675 net/mlx5: Lag, Return error when enabling MPESW without LAG support
    1cb48bbdf2c8f udp_tunnel: don't treat IPv4 sockets bound to an address as wildcard
    08279f193686c igmp: use the joined device when leaving a multicast group
    acd5cd4e8cf0b drm/xe: Sync Wa_16023105232 in xe_was to match OOB rule
    42bb143b7ac2b drm/xe/wa_oob: Consolidate some OOB rules
    caa242254798d drm/xe/pvc: Drop pre-prod workarounds
    fb171709c3891 drm/xe: Add a wrapper for SLPC set/unset params
    519c986ecf6e4 drm/xe: Decouple GuC RC code from xe_guc_pc
    b075780d76155 drm/xe/guc_pc: Use scope-based cleanup
    0fd7551ecdf61 drm/xe/forcewake: Add scope-based cleanup for forcewake
    88bbc576208f8 drm/xe/guc: Eliminate RPe caching for SLPC parameter handling
    8b9f8cd6bdbef drm/xe/xe3: Add support for graphics IP versions 30.04 & 30.05
    087f9763557ba net/mlx5: HWS, fix flow meter release on FTE update
    883029b03ad35 tls: fix async encryption race on weakly ordered architectures
    39b3b79e44b7c tun: disallow setting IEEE 802.15.4 and 6LoWPAN link types via TUNSETLINK
    a27c81237b0c0 net: ena: avoid RX copybreak for multi-descriptor packets
    f5d148ebbd4f5 net: ena: Keep the RX buffer mapped if skb allocation fails
    01ae98c5f216d amt: tear down every amt device on an unregistering lower
    3b07ffb280cf1 tcp: Drop any segments if DEFER_CONNECT is set.
    ce75b991f292a ASoC: max98090: keep the MIC boost across mic input power-up
    04e579f6ac9d7 xen/grant-table: annotate on-stack work in gnttab_unmap_refs_sync()
    c13237c920285 drm/bridge: sii902x: validate I2S data lane values
    ff35983adf21f udp: check frag_list IP family before using skb_segment_list()
    8d9c99d42d9e7 net: stmmac: count XDP_PASS frames in rx_packets on the XSK zero-copy path
    dbc786eeb4d01 net: gro: compare skb->protocol in gro_list_prepare()
    5f348bea3aade udp: do not use a cross-family sk_rx_dst in early demux
    a7953fe27e521 tcp: do not resurrect a former listener with SO_ATTACH_REUSEPORT_[CE]BPF
    7d1bb706ffa4c tcp: Do not allow buggy transitions between ehash and lhash2.
    c64346392e208 fou: gue: check IP version of held packets for direct IP encapsulation
    f45eb60880a1d net/mlx5e: Serialize TC and IPsec offload exclusion counters
    09dfaacbb50f4 net/mlx5e: Fix ipsec core device access during profile changes
    f6903d784ba0d net/mlx5e: Release IPsec root table reference on RX setup failure
    cabaf2c3c9428 net: skbuff: uncharge trimmed zerocopy frags on error
    836710f7981b3 ptp: kvm: x86: Leak clock_pair page if changing its encryption fails
    4b74df1ad60ad ipv4: route: don't blackhole in-use routes when retiring fnhe routes
    b683a35a8fdc2 dpll: notify about a reference sync pair only if it was added
    cdab372f827b8 net/mlx5: macsec: Don't remove fs_id when adding a rule fails
    90428ca0f2c70 net: Segment CHECKSUM_UNNECESSARY GSO skbs other than fraglist
    503b7430030ac fbnic: Wait for the outbound flush to complete on mailbox teardown
    6028ad9dea291 fbnic: Suspend phylink after taking the datapath down in ndo_stop
    fd753ca26b540 fbnic: Disable PTP completions during the Tx force-flush
    c8e58f3d29cff fbnic: Fix service task races with ndo_stop and PM suspend
    5f5d5e048c6d1 fbnic: Add logic to track PMD state via MAC/PCS signals
    0b1782c494e19 fbnic: Rename PCS IRQ to MAC IRQ as it is actually a MAC interrupt
    37d1116c9e27c tun: delete the flow entries of the moved queue on detach
    eca4ed8417e03 bonding: fix slave_cnt leak on XDP enslave failure
    f9c8a67bb8c1c ovl: release the upperdir/workdir in-use locks before the umount sync
    e56eefcd48eaf net: fix mac_len of skbs copied by generic XDP
    0105a90de7348 wifi: mac80211: abort chanswitch when leaving an IBSS
    8d37f8e49548f wifi: mac80211: mesh: don't linearize SKBs unnecessarily
    2ce3e2f1ae9c3 ipvlan: make outbound skb headers writable
    0b71b1991b0e2 net: require a full socket in sock_confirm_neigh()
    c3fd11f2bb0b0 net: protect negative destination advice with RCU
    cabd5c79a4aeb net/mlx5: Lag, free steering resources on LAG destroy failure
    64060642d78f2 net/mlx5: Use only loaded devices for PTP clock operations
    a5e2848d744a8 team: fix promisc/allmulti leak in team_port_add error path
    db6efd8c6b2ed team: Add matching error label for failed action
    d0b29ee69e1d1 ipv6: ignore link state in gateway check
    22bd2760f18c7 net/mlx5: Bridge, fix bogus MDB offload errors
    330ca878e7360 af_unix: Remove gc_in_progress check in unix_peek_fpl().
    f431faaff8f31 af_unix: Convert unsigned long to u64 for GC.
    feaaed040262e spi: virtio: move teardown to .remove()
    3c375c11b9b1e net: raw: fix ICMP unreachable sent when receive queue is full
    302a1143b0b55 net: usb: lan78xx: resume phylink on non-reset USB resume
    638d6c68bcfab idpf: free stashed XSk Rx frame when releasing the queue
    816bb1819892f ice: xsk: free stashed Rx frame when cleaning the ring
    0494c2cc34bc0 i40e: xsk: fix multi-buffer XDP_PASS skb construction
    0c04072d3c7d0 libeth: xsk: do not free in-flight frags on XDP_TX completion
    0061c4ad01ace ice: xsk: do not free in-flight frags on XDP_TX completion
    edd05899dcb27 ice: xsk: fix leaking Rx buffers in multi-buffer path
    6f0f00249de0a i40e: xsk: fix xsk_buff_add_frag() error handling in Rx
    53e8c5e077a11 xsk: fix list corruption in xsk_buff_add_frag()
    80abb36be1ad8 net: skbuff: preserve fclone lifetime when freeing stolen heads
    6b3a2e0f8843b ublk: publish a new device by its id only once it is set up
    c28535f6a738c NFS/localio: hold the client across an asynchronous LOCALIO probe
    535df27e101dd SUNRPC: Balance queue accounting when relocating a task
    4abc2bb0825d1 SUNRPC: Balance switch queue length on transport removal
    7a2a680ddde0d SUNRPC: preserve transport security policy when cloning clients
    6700986570d29 SUNRPC: preserve timeout policy when cloning clients
    4c7bd584c6210 SUNRPC: preserve fatal network errors during RPC binding
    6d4fa6707f67e SUNRPC: wake poll waiters when an empty pipe is unlinked
    a511687f622b0 NFS: restore directory index when resuming readdir
    6ad1f6fb958f5 NFS: Fix inverted cross-directory rename check
    7ea0eb5e60b37 NFS: update ctime for atime-only UTIME_NOW requests
    e22558cb6e1c2 nfs: fix utimensat() for atime with delegated timestamps
    6a001c1691c68 NFS: honor UTIME_NOW atime with explicit mtime
    5179c687c8625 NFSv4.1: retain MDS I/O until both thresholds are met
    56874f7cc8f11 tcp: rate limit receive queue collapsing
    2ef399aa8a477 tcp: move tp->bytes_acked to tcp_sock_write_tx group
    1dc6515ebdbf3 tcp: move tp->first_tx_mstamp and tp->delivered_mstamp to tcp_sock_write_tx
    1567c19178698 tcp: move tp->segs_in and tp->segs_out to tcp_sock_write_txrx group
    635b0322af338 tcp: move tp->delivered and tp->delivered_ce to tcp_sock_write_tx group
    764acba5db830 tcp: try to avoid safer when ACKs are thinned
    3b4dcc1aa94e0 btrfs: handle zero num_stripes in btrfs_chunk_item_size()
    9ca93780dacf4 btrfs: zstd: prevent leak of workspace below maximum level
    d338893ed4b90 btrfs: zoned: fix lockdep splat on mount
    b9d98dbc30312 btrfs: zoned: don't wait for ordered extents in do_zone_finish()
    3c8f01af0b73f btrfs: zoned: requeue block group if zone reset bails out
    c5c4e275a5f95 btrfs: zoned: fix possible UAF in wait_eb_writebacks()
    a5639ba463867 btrfs: zoned: only change active zone counter on successful (de)activation
    1e321a6fab3ef ASoC: amd: acp: es83xx: Enable speaker amplifier after the codec output
    22954ad665a1d ASoC: SOF: amd: guard adata->sdw dereferences with NULL check in IRQ handler
    5338a54b56506 ASoC: amd: ps: guard adata->sdw dereferences with NULL check in IRQ handler
    93e891850ce9e ASoC: qcom: x1e80100: recreate the headset jack on card rebind
    6e4c39a8df5e9 ASoC: qcom: common: Add generic headset jack helpers
    6f64582595ca4 ASoC: qcom: common: add DAI-node TDM slot helpers
    6ed4b0164758f ASoC: qcom: common: validate cpu dai id during parsing
    7871fa0761f06 ASoC: dt-bindings: qcom: add LPASS LPI MI2S dai ids
    690e64735c404 ASoC: qcom: sdw: remove redundant code
    a03f9acb513b6 ASoC: soc-core: copy the DAI link names into the card
    263ddb0eea21b gpiolib: of: return -ENOENT from of_gpio_count() stub
    76ce857744465 gpiolib: fix fast-path cancellation in gpiod_get_array()
    5e22a760a23ee gpiolib: fix GPIO descriptor leak in gpiod_get_array()
    d66c5e8956cdc drm/xe/xe_late_bind_fw: Fix firmware leak on missing manifest entry
    4eb2c7c679512 drm/xe: Toggle the D3Cold enable flag at runtime resume
    570da59019c13 drm/xe: Rebind BOs evicted before the first LR queue
    f3035738ed443 drm/xe/hw_error: Guard csc_hw_error_work() with runtime PM
    a6df867641e92 drm/xe/xe_survivability: Simplify runtime survivability error handling
    cb5c58c963434 drm/xe/xe_survivability: Redesign survivability mode
    2e2395f9d9ae0 drm/xe: Fix build with DRM_XE=y and CONFIGFS_FS=m
    46048f725d7d3 drm/xe/lrc: Restore CTX_CS_INDIRECT_CTX_OFFSET programming for pre-Xe2
    234128e5f2660 drm/xe/tuning: Restrict Anyhit NULL-query tuning to render engines
    42c5a5fd254bc drm/xe: Prevent VF memory IRQ from accessing a torn-down engine
    b14d99a4a1b3e kho: check fdt_phys in is_kho_boot()
    cea405adb2f04 liveupdate: kho: move to kernel/liveupdate
    70f7db5d01498 tracing/probes: bound symstr stores to reserved length
    ecf6531c14dc1 ata: libata-scsi: set the field pointer when rejecting CDL
    073c685107edb ata: libata-scsi: pass the whole mode page to the MODE SELECT handlers
    865c1bef43016 ata: libata-scsi: fix MODE SELECT field pointer for block descriptor length
    90bcf526d9b5a ata: libata-scsi: fix MODE SELECT field pointer for unsupported subpages
    8d28ac33edad7 ata: libata-scsi: reject MODE SELECT mode pages with a wrong SPF bit
    883ecad5abc32 ata: libata-scsi: do not accept subpage code FFh in MODE SELECT
    22bf86a26b704 ata: libata-scsi: fix MODE SELECT handling of data after the mode page
    e518f21c6299a ipv6: Check the Home Address option again before its address is used
    cd155dea914ce calipso: do not charge request socket options to the listener
    0c12f6b7b18ad net/mlx5e: Add missing Ethernet multicast octets to vport_rx_bytes sum
    ddcfde0e8ac1e netlink: Do not call the unbind callback with the table locked
    c9e7401182593 net/mlx5e: IPoIB, Fix QPN lookup race
    eb0d8fea89217 Bluetooth: reject invalid LE supervision timeout relationships
    00fff2ccec94c cpufreq: Serialize global boost updates
    af7cfd9a160cb cpufreq: Preserve global boost state on failed updates
    544d70a5a9b6f cpufreq: Return -EOPNOTSUPP if no policy supports boost
    d5a0c953dd92b iommu/amd: Clear amd_iommu_snp_en if snp_rmptable_init() fails
    841f22aefea45 perf: Fix racy update of cpc->hrtimer_interval
    027f4d9023037 perf/x86/amd/uncore: Avoid context migration from non-owners
    6f2ddd70c025d locking/osq: Fix unlink queue corruption
    563c95acbe8c7 locking/osq: Switch osq_wait_next()/atomic_cmpxchg() ordering
    46296baedd20c net/mlx5e: TC, Fix double free of branch in failure
    b5bc2a76e2a95 x86/kcfi: Don't emit KCFI_REFERENCE() in modules
    90188ac3d07e9 tcp: bound snd_cwnd_clamp to TCP_MAX_SND_CWND
    ac66a877292e5 sched/topology: Balance cluster static-key updates
    31a8d6b1b0a34 sched/pelt: Fix u32 truncation of the PELT period count
    56c7ad9f9713d perf/amd/ibs: Fix kernel address leak via REGS_USER and REGS_INTR
    43b1603547efa perf: Add sampling support for SIMD registers
    40cd3014fc626 perf: Move and enhance has_extended_regs() for arch-specific use
    ce1da7472e515 perf: Eliminate duplicate arch-specific function definitions
    31bdd468afa47 perf: Add APIs to create/release mediated guest vPMUs
    b6104f830d762 perf: Add perf_event_attr::config4
    eb58cce05d6f3 fs: reject negative offsets for SEEK_DATA and SEEK_HOLE in default_llseek()
    b472dcd2cbf02 statx: don't leak STATX_ATTR_CHANGE_MONOTONIC in stx_attributes_mask
    64b67f71f1833 vfs: preserve subsecond timestamps at filesystem time limits
    22916b61e6df8 iov_iter: take an unsigned long segment count in import_iovec()
    f7dc62f64a67d initrd: flush deferred fput() before mounting root
    c07072f4283a3 MIPS: SB1250: Validate and update IRQ affinity
    cae5f52705ee4 MIPS: Cobalt: Include legacy IDE ports in the PCI I/O window
    0cc028ba43708 MIPS: Alchemy: Save the Ethernet address before reusing PROM memory
    6010c1ed911e7 MIPS: SGI-IP30: fix the defconfig defaults for the Bridge PROM and RTC
    2fd2580f20bb1 MIPS: Avoid dead code/data elimination when using recordmcount
    14f121b0dcd84 tcp: ipv6: free ireq->ipv6_opt after an RCU grace period
    dc2e6af1bb009 gpio: regmap: free the irqchip if adding the irq domain fails
    c5fe2c3f5c433 gpio: regmap: Support sparsed fixed direction
    c4488133c5774 netfilter: nat: zero newrange before filling it in
    27003b068c80a netfilter: nf_tables: fix memleak when rule deletion fails with hardware offload
    aebdc62c36427 netfilter: nf_conntrack_sip: fix OOB read in ct_sip_parse_transport()
    bf18b0ec873c8 netfilter: x_tables: check target name before accessing verdict
    4566c74013490 netfilter: bridge: use DEBUG_NET_WARN_ON_ONCE in nf_ct_bridge_refrag()
    2fbe0697b5ac3 netfilter: nft_set_rbtree: check catchall_sync return before queue_done
    271bf19715a67 tcp: initialize send sequence numbers before deferring TFO
    2aebcdfe5fe8c net: bridge: disable MRP ports before the FDB flush in del_nbp()
    67065d8754428 net: stmmac: set XDP metadata length on the page_pool RX path
    8d18da495c8ba bonding: fix missing down path on speed/duplex failure after FAIL->UP
    c9d99c453cd9e net: bonding: don't recurse on the slave's netdev ops lock
    8107f2b366199 net: ethtool: add netif_get_link_ksettings() for correct ops-locked use
    0978e904f7e14 ip6mr: Serialize multicast router socket ownership
    4e7b1021db874 bonding: 3ad: don't set BOND_LINK_FAIL on a slave that is not up
    e6fdd6e2cb7c0 net: 8139cp: keep Rx masked while NAPI is scheduled
    7a430d36761dc ALSA: hda: cs35l56: Stop cs_dsp before calling cs_dsp_power_down()
    4182fca7b3c2d ALSA: hda/core: Stop capability walk on empty capability header
    59cb936e42ac8 drm/nouveau: Fix CE channel creation on pre-Kepler GPUs
    bddd32ea93d12 drm/nouveau/fifo: map Kepler video engine contexts non-privileged
    6bf14a5195b0d spi: cadence-quadspi: Fix race between DMA completion and transfer start
    a5e23d4bf7454 Bluetooth: Fix not updating of hdev->commands[] after reset
    a9c82f128befa net: dsa: b53: restore the NSP IMP port 2 Gbps mode
    8b234b4f7ea3c net: ethernet: bgmac: preserve forced 2.5 Gbps link speed
    34a99e0be6e3a Bluetooth: qca: Disable SoC debug logging for WCN3950
    dab5b55deec1c Bluetooth: L2CAP: Clear request identifiers on incoming LE connections
    b6680519df5ae Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path
    1cd47f7141bb4 ASoC: wm_adsp: Prevent negative string length in wm_adsp_control_add()
    b371ece67088a ACPI: scan: Do not hold physical_node_lock across device_offline() and device_online()
    c3873457ed940 ACPI: scan: Print the offline failure message in acpi_bus_offline()
    dbd74a69f1d0c firmware: cs_dsp: Fix memory leak on cs_dsp_power_up() error path
    c9431b06c8fe1 drm/amd/pm: track BACO state in the SMU v11 ArmD3 sequence
    3526fa03ae1e5 tcp: ipv6: do not read ireq->pktopts from tcp_v6_send_synack()
    d3b2fe0885937 ipv4: Call rt_add_uncached_list() if !do_cache in ip_route_input_slow().
    077641005aa08 PM: runtime: Fix check_flush_dependency warning from pm_runtime_remove
    318efbd83b38b net: skbuff: reject zero MPLS TTL before decrementing
    181aee5f26ecc cpufreq: Hold the policy write lock when changing boost state
    84f23363d4c99 tcp: Fix dup-ack detection on non-SACK bidirectional data transfer.
    97d2eda8bdfad isofs: handle Rock Ridge long-form dates before 1900
    c72a1bed4af29 net: ethernet: ti: am65-cpts: adjust perout genf following ptp changes
    651e77bf340d3 ASoC: rockchip_spdif: select REGMAP_MMIO
    bf56c730311ed ASoC: rockchip: spdif: Fill IEC958 CS info per params
    2ed6337fa4134 ASoC: rockchip: spdif: Add support for format S32_LE
    bb4edeb4833be ASoC: rockchip: spdif: Add support for set mclk rate
    168517db618e5 ASoC: rockchip_sai: select REGMAP_MMIO
    b1fdd4bbc2f50 ASoC: rockchip_pdm: select REGMAP_MMIO
    d805df52f25a5 ASoC: rockchip_i2s_tdm: select REGMAP_MMIO
    1fcafe4f013f9 ASoC: rockchip_i2s: select REGMAP_MMIO
    3e048e411f2c6 nvmet-rdma: disconnect a queue on device removal
    84afc77892aa3 nvmet-rdma: queue the release work under the mutex
    936416dc7788c nvmet-rdma: take a device off the list last
    01d715f6eec64 nvmet-tcp: limit the connections accepted per work run
    374e2091897e4 nvmet-rdma: disconnect only established queues
    2ed9986acc34f nvmet-auth: keep the old keys if the new ones fail
    5aad942f1e8a9 nvmet-auth: Do not print DH-HMAC-CHAP secrets
    8a819172ac8c9 nvme-auth: Hash DH shared secret to create session key
    5cb71602ab028 nvme-auth: common: use crypto library in nvme_auth_augmented_challenge()
    6628b1e1fe0a1 nvme-auth: common: add HMAC helper functions
    d264a21a7f08c nvme-auth: common: add KUnit tests for TLS key derivation
    bc2ba6360f4b9 nvme-auth: use proper argument types
    b62180c86ee65 nvme-auth: add NVME_AUTH_MAX_DIGEST_SIZE constant
    d1dc307c7e98a nvmet-tcp: ask for the TLS record type on every receive
    632b266fed6f3 nvme-loop: delete the controller if a reset fails
    699295c36da3d nvmet-loop: do not alloc admin tag set during reset
    7b6bebc246522 net: ethernet: mediatek: preserve sibling PPE bindings
    83c950bec814e net: dsa: b53: Enable IGMP and MLD control packet CPU copies
    55f4c856cbd6b nvmet: fix arbitration burst field mask
    3f4e42618b5c2 tcp: wait for TIME_WAIT teardown before freeing per-netns ehash
    8820c76f417bb null_blk: don't finish zones to set them read-only or offline
    a7c49f31655e4 null_blk: fix opening closed zones at the active zone limit
    e8cc21b815eb4 vsock: reject negative tv_usec in SO_VM_SOCKETS_CONNECT_TIMEOUT
    802c1a8b50370 zloop: reject mismatched conventional zone files on restore
    4c40525c851c2 zloop: fix the error code in the blk_mq_alloc_disk message
    d91f77e2babf1 block: report the correct discard alignment in sysfs
    01a81e1de660c block: partitions: reject GPT entries with starting_lba > ending_lba
    a49d928ff0ff5 virtio-blk: Fix zone append sector reporting in batched completion
    c1680f84fff9a blk-mq: reset queue state on scheduler teardown
    2f85dc07d471d blk-mq: add a new queue sysfs attribute async_depth
    5e0778be9da90 block: convert nr_requests to unsigned int
    0d3890e38b7b2 printk: Avoid multiple unregistration in unregister_console_locked()
    b3d9a38320130 ext2: only flush DIRSYNC directories on every change
    44ad9732ef903 vhost-scsi: fix page reference leak in misaligned I/O fallback
    9837c45809075 virtio_balloon: initialize wakeup_lock before virtqueues are set up
    f5ae18734927f vhost-vdpa: initialize state before publishing cdev
    c8c99326974ac vhost: reject backend enable without a kick file
    144adc1fd2fd0 vhost-scsi: reject delayed virtqueue setup
    ae92ca09a20cd vhost-scsi: validate event queue descriptor direction
    e5a50fb7cb012 power: sequencing: qcom-wcn: increase WCN7850 power-up delay
    ca89b6165034e xfrm: iptfs: fix skb leak on error in __input_process_payload()
    54d08cd013c17 vhost-scsi: do not count PI bytes in the data length
    9c53b5f2f743b soreuseport: annotate data-races around reuse->socks[] and num_socks
    cd045fb120deb ksmbd: require NUL-terminated EA names
    ea46f6ce8ebe0 ksmbd: implement error handling for STATUS_INFO_LENGTH_MISMATCH in smb server
    f3e4b795f3819 mctp i3c: Fix locking in an error path
    feae083e2bb62 selftests/mm: merge: keep the far mremap() targets in the carveout
    05ea8fd11569d Bluetooth: MGMT: Fix discovery stuck after a failed Stop Discovery
    5e46649ea03af Bluetooth: validate retained LE Set CIG Parameters command length
    8b9301941835e Bluetooth: validate retained LE Create CIS command length
    7aed583791682 Bluetooth: hci_core: Initialize advertising RPA work only once
    b0b435bd0b817 Bluetooth: MGMT: Clear disabled connection parameters when loading none
    ce34273031603 Bluetooth: hci_sync: Copy the resolving-list IRK under RCU
    7ba681875c881 Bluetooth: hci_core: Keep link-key filtering inside RCU
    2941c41742409 Bluetooth: btmtk: fix error handling in btmtk_usb_isointf_init()
    69d6648ce1ae4 Bluetooth: MGMT: Return RFKILLED for Set Powered on a blocked controller
    eece77a5839c2 Bluetooth: mgmt: reply to cancelled mgmt commands instead of silently dropping
    f3d4347def6bf Bluetooth: hci_sync: Protect resolving-list lookups
    d2c150bd9460f Bluetooth: hci_sync: Copy the LE accept list under hdev->lock
    b08e6f77e1e23 Bluetooth: btmtk: derive the firmware ISO setting from MTK_ISO_THRESHOLD
    4e315de1d6357 Bluetooth: btmtk: bound the ISO payload length by the controller's MTU
    3d662b7be7d3a Bluetooth: btmtk: drop zero-length ISO packets from endpoint padding
    1a32036f4e0d4 Bluetooth: hci_event: Clear explicit connect state on LE connection
    570d81a9aea7d Bluetooth: btintel: fix buffer over-read in fw payload
    f71ca96adc16b Bluetooth: hci_core: Fix queuing rx_work while workqueue is drained
    5897075fcd14c Bluetooth: hci_core: Initialize LTK before publication
    cdd16d913253a Bluetooth: hci_core: Initialize link key before publication
    04ecec80d3445 Bluetooth: hci_core: Initialize IRK before publication
    982f98d4c6581 ASoC: meson: axg-fifo: request the irq with the clock enabled
    a0cee196884ca wifi: ath12k: don't advertise EHT-MCS15 to firmware unless we support it
    e006198f186b5 wifi: ath12k: Add EHT MCS/NSS rates to Peer Assoc
    17c196bfeaabc wifi: ath12k: add EHT rate handling to existing set rate functions
    20944b58f1568 wifi: ath12k: generalize GI and LTF fixed rate functions
    bb3f9228e2a8a net/iucv: take a private, writable frame before rewriting it in place
    8c036eff49965 gpio: mpc8xxx: Fix potential use-after-free of IRQ domain
    6e80e4d9439d0 net: sparx5/lan969x: release the in-flight slot of a stale TX skb
    0f4c94dc92957 regulator: qcom_spmi: don't take a sleeping lock in the SAW IPI
    8cd9a096158f2 virtio_blk: Reset device on probe error paths after DRIVER_OK
    373185bdfb886 vduse: avoid infinite loop when no affinity CPU is online
    a3f66ad9db660 virtio-blk: clamp max_segments to virtqueue ring size
    c906bc29f4caf vhost-vdpa: drop the parent's vq callback before the call fd is released
    a042fbd163243 vhost: reject invalid IOTLB update permissions
    f89c137a5dc0e vdpa: fix double free of the reply skb in vdpa_nl_cmd_dev_config_get_doit()
    ba97e7eab77b4 virtio_pci: add missing newline to the pmcsr error message
    b4087898db0c2 vhost: fix dirty logging for in-order used ring entries
    e336baab22c95 vhost-scsi: do not relock event vq mutex on send_evt fallback
    5f971a69a4005 vhost-scsi: preserve event ordering
    791c963511668 vdpa: invalidate DMA mappings before releasing memory
    57b7e461d4dda vdpa_sim: serialize IOTLB updates with dataplane access
    73e992061fbff virtio-spi: Fix virtio_spi_config kernel-doc
    a2d05fc7d7029 sfc: ptp: avoid racing PPS timestamp updates
    bc4f67746c1b2 sfc: ptp: serialize host and MC synchronization transactions
    393114c4a1723 sfc: ptp: drop the stale frequency reset in efx_ptp_start()
    4adeb8a461b70 drm/panel: visionox-r66451: Wait longer after the panel reset
    cff8399298b52 drm/panel: visionox-r66451: Send the brightness value MSB first
    c04d9b1cbf2ae net: lan966x: don't free XDP buffers in fdma tx clear with budget 0
    1beba071b1c15 ata: libata-core: Check device support before querying power state
    387f9d83dba34 net: stmmac: fix XDP RX buffer DMA sync length
    8a116ce0c2144 net: stmmac: fix VLAN tag stripping on short and non-linear RX frames
    92a4801fdebf7 net: stmmac: copy XDP metadata in AF_XDP zero-copy RX
    ffa7563878f8a net: stmmac: drop multi-buffer frames in XDP mode
    8a38519a18509 net: stmmac: drop split frames on AF_XDP zero-copy RX
    f28cacf31e8a3 net: stmmac: take ownership of saved RX state at poll entry
    22cbd7a6ea405 ata: libata-eh: Retry non-NCQ commands when their sense data asks for it
    5ef25210863c5 ata: libata-sata: allow re-enabling NCQ with the same queue_depth
    48f12694acfcc tcp: do not let tcp_collapse() drive sk_forward_alloc negative
    bcde09a8e2b9c ipv6: fix fib6 walker UAF on NLM_F_REPLACE
    61239a0dc8164 bnxt_en: Don't keep MSI-X vectors added before FW reserves them
    035e45b333c90 net/mlx5: macsec: free struct mlx5_fs_id after an RCU grace period
    5fe7b2bdf2784 bpf: lwt: Free the skb when bpf_xmit() fails to expand the headroom
    d762756f1381b spi: acpi: only look up the IRQ of confirmed SPI devices
    bbf747c5ffc6e spi: Fix ACPI SPI resources using relative path
    b6e295b06d6eb bpf: Check the offset in bpf_skb_generic_{push,pop}()
    d1c921433fd53 bpf: Move the transport header with the moved headers
    6f18041922b04 bpf: Require BPF_LWT_REROUTE when an lwt_in prog changes the protocol
    5f8aed23c1b0c bpf: Reset skb->cb after an lwt prog pushes an IP header
    1705980459b85 bpf: Don't leave a stale MAC header in bpf_lwt_push_ip_encap()
    50791fe37754d bpf: Move the MAC header in bpf_lwt_seg6_adjust_srh()
    7c9fcfda8679e bpf: Don't look for the SRH again in the End.BPF helpers
    962e0ff9b7f45 bpf: Limit the SRH length in bpf_lwt_seg6_adjust_srh()
    d29c91e8c031b bpf: Reject non-IPv6 packets in BPF_LWT_ENCAP_SEG6
    8ff854b515dfd bpf: Don't let bpf_skb_adjust_room() raise gso_size to GSO_BY_FRAGS
    08432133abe0d bpf, cgroup: Keep the skb network offset signed
    aa92a579ea27b bpf: Require prog fd or capability for cgroup detach
    a475aadcedc33 bpf: Remove the WARN from arena_get_unmapped_area()
    98e101239ae63 bpf: Refuse an arena mmap() longer than max_entries pages
    8042ea79c7a98 bpf: Refuse to map an arena at address 0
    a18b920a21163 bpf: Clamp the trace length before the skip test in stackid_init()
    59bae352a8ae6 bpf: Avoid changing callchain in bpf_get_stackid_pe
    5e0ae0ed5db60 bpf: Clamp the trace length in __bpf_get_stack() again
    367428759647f bpf: Avoid changing callchain in bpf_get_stack_pe
    7f9fdb562e28a spi: pic32-sqi: fail transfer when the BD ring is exhausted
    f5802700d0764 netfilter: nft_reject: prevent unbounded recursion in output hooks
    ca2477af20443 ALSA: memalloc: Free the new pages when WC DMA mapping fails
    e756faaa266cb net: ipa: Fix double free of the interrupt structure on config error
    3119e2ba4a2ad tipc: reject attaching bearer of different media to the same occupied device
    e56e50ad4f004 scsi: target: Validate REGISTER AND MOVE TransportID length
    458f9e39fc124 net/smc: fix limit_smc_hs sysctl on big-endian architecture
    468f29c17ffb3 ptp: vclock: preserve missing hardware timestamps
    cb739457f64b1 ptp: vclock: serialize extended samples with counter updates
    480d2816ce529 ptp: vclock: propagate physical clock sampling errors
    adf81653ab240 ptp: unwind partially completed virtual clock creation
    36231d7dfb520 ptp: drain virtual clock sysfs operations before unregistering children
    3d2585420dff5 net: ethernet: mtk_wed: setup WDMA_RING_TX(0) for non-DBDC MT7986
    99975f7225c0f net: ethernet: mtk_wed: free up rings during detach
    264d17000caa3 net: ethernet: mtk_wed: fix reset condition for rx wdma
    4d76ef2356822 net: ethernet: mtk_wed: skip ring reset in wdma_tx_ring_setup for WED v3
    6ddc16d58b40b bpf: Drop percpu_counter from the htab element count
    1c1b485bf2a79 btrfs: zoned: fix double free of bitmaps on clone failure
    9309940864828 btrfs: scrub: fix lost wakeup and hang when cancelling a scrub that is finishing
    8674ea44a7331 btrfs: fix fiemap merging compressed extents
    336f0b2b1ad6d btrfs: verity: propagate orphan insertion errors when enabling verity
    19e5f3b4e06af bpf: Fix jited line info off by the CFI preamble
    d284c2a8592b4 gpio: omap: Propagate runtime PM failures in probe and request
    22f7a60a3c019 drm/imagination: Align rogue_fwif_hwrtdata to 64 bytes
    60a2c4e10cad6 seg6: fix transport header for inner IPv4 with IP options
    b342b6609fece wifi: ath12k: fix IRQ disable imbalance in AHB ext interrupt handler
    79eb0c62b34a3 wifi: ath10k: Stop unanswered temperature reads
    6c3cd41675afb 9p: do not store the create fid on special files
    74234c84243d3 9p: fall back to the normal open path for non-regular files
    8343444cc0a1d 9p: fix kernel-doc warning for enum p9_session_flags
    2c7d3b5be56de 9p: Add mount option for negative dentry cache retention
    405879cfd2aca 9p: Cache negative dentries for lookup performance
    8b99a8f8ab715 9p: treat read return values of 0 as EOF
    a520dda5e5bf1 9p: Enable symlink caching in page cache
    017acf0722e94 scsi: aha1542: Remove unneeded scsi_dma_unmap() call
    de6cfacc4686e scsi: scsi_debug: Drain target cleanup before module exit
    0abc9480b9ffd scsi: aic7xxx: Fix REQUEST SENSE allocation length on big-endian hosts
    e359090dadf3c wifi: ath9k_htc: start ANI when an AP interface begins to beacon
    1eec43b76ce4b fsnotify: preserve 64-bit pre-content ranges
    bced50a9c63c8 wifi: wext: Limit notifier event flushes to the device's netns
    c48abd3aaaf95 batman-adv: avoid WARN_ON for orig_ifinfo allocation failure
    5e14088d45ca7 xfrm: zero-initialise km_event in the replay-notify path
    a1c00297dcfb8 9p: skip intermediate directory entry name copy in p9dirent_read()
    6c7901b8667af net/9p/usbg: Fix use-after-free on usb9pfs_clear_tx
    54b98356b9208 net/9p/usbg: fix descriptor cleanup use-after-free
    c75a54f46694c 9p: use fc->net_ns for network namespace in RDMA and socket transports
    bb39813d30898 net/9p: Replace strlen() strcpy() pair with strscpy()
    54f1f99df0bd0 9p: convert to the new mount API
    e27c3b3977eab 9p: create a v9fs_context structure to hold parsed options
    1830d1e9ac2ee net/9p: move structures and macros to header files
    f7cc5b611f4a1 fs/fs_parse: add back fsparam_u32hex
    34e00252d0444 wifi: rtw89: usb: Avoid crash with dynamically added device ID
    7dd2f454795c9 staging: media: atomisp: use array3_size() for overflow-safe allocation
    b3f2d3771b712 Input: destroy force-feedback device on input unregistration
    94e40d44eeae8 bpqether: keep a bpq device in step with its Ethernet device
    c1a0e671a6fbb bpqether: set both addresses or none in SIOCSBPQETHADDR
    66d6b2782bd3b bpqether: reserve the Ethernet device's own header room on transmit
    6538640af6bec bnxt_en: Take RTNL before netif_close() when aborting FW reset
    43bd402671214 io_uring/io-wq: apply the current cpuset to new workers
    10f485ba7c656 io_uring/kbuf: initialize arg->out_len from arg->max_len in io_buffers_select()
    528566820d088 io_uring/rsrc: keep the old file when a file update fails
    d556847f2644d io_uring/timeout: don't rearm a multishot timeout on cancel
    67a98f54e3d17 io_uring/rw: fail soft links on IOPOLL short or error IO
    ff508f96856ca io_uring/futex: fail soft links when cancelling a wait
    e79ebbacc9903 io_uring: fail soft links on negative IOU_COMPLETE results
    40039ede91ffe io_uring/napi: don't end the single NAPI busy poll early on need_resched()
    3408c4a43214d udf: validate vat20->lengthHeader and VAT inode size in udf_load_vat()
    68a2091f73d93 udf: validate VAT inode size for old VAT format
    4712cc65a41d0 mm/ksm: fix userfaultfd protection during merge and unmerge
    c7e8a40c3d6bf netrom: give the sysctl timer limits in milliseconds
    ae0f85ee3ce04 netrom: keep T1 running after answering a NAK
    789a1bcdd83f6 ax25: end a REJ recovery count once frames are acknowledged
    6fd0662850d13 rose: reset a call when a DATA packet arrives out of sequence
    60e0d58609416 ax25: drop a message being reassembled when a new one starts
    f906838e2cf68 netrom: send the unacknowledged frames again when T1 or T4 expires
    9698d2e7cd489 Revert "drm/nouveau/devinit/gf100-: try to avoid double-running vbios scripts"
    1e907f2cfa871 fbdev: serialize mode sysfs access with lock_fb_info()
    383c62676dded fbdev: clear fb_info->mode before deleting a videomode
    0991aaea7fe54 fbdev: bound mode sysfs output to the sysfs buffer
    d4e0f75acf267 xfs: only assert new size for datafork during truncate extents
    d74739f58b2f9 sched/deadline: Fix server stopping with runnable tasks
    784e78c7b9675 sched: Provide idle_rq() helper
    7d80f213114af sched/deadline: Fix dl_server stop condition
    3d5a66410766f sched/deadline: Fix dl_server time accounting
    c4f86f9948ebf ALSA: hda/tas2781: Prevent throwing away custom calibration addresses
    fae39d56c6070 virtio_net: check RX buffer length before DMA sync
    73e34e371e6b0 ACPI: platform: Use acpi_bus_get_primary_device()
    6f7ecc25feb05 fs: aio: reject partial mremap to avoid Null-pointer-dereference error
    b78f32ed0161c ACPI: PM: Add Acer Aspire A515-53G to dmi_leave_unused_power_resources_on[]
    ccf8979075595 ACPI: PM: Add unused power resource quirk for Casper Excalibur G900
    64c545c8349e9 ACPI: PM: Add quirk for Acer Swift 3 SF314-56G (MX250)
    824ba7071b8a9 KVM: TDX: Enable Bus Lock VM exit
    66f91928ddf80 writeback: use a per-sb counter to drain inode wb switches at umount
    0ff55cf44774b libceph: adapt ceph_x_challenge_blob hashing and msgr1 message signing
    76d0148c158ea libceph: add support for CEPH_CRYPTO_AES256KRB5
    aa4ea96ead9b8 libceph: introduce ceph_crypto_key_prepare()
    57adc5ee0faa4 libceph: generalize ceph_x_encrypt_offset() and ceph_x_encrypt_buflen()
    f1d4713b8ccd9 soundwire: dmi-quirks: drop the ghost RT1320 on the Surface Pro 11 (Intel)
    2af31b021914b soundwire: dmi-quirks: Disable ghost Realtek on Lenovo Pro 9
    fd39789475600 soundwire: dmi-quirks: add Lenovo Yoga Slim 7i 14IPH11
    87c69cfa32b84 net: virtio: validate outer protocol of UDP tunnel GSO packets
    a9af75df49f1d tun: clear stale skb->protocol of NAPI frags skbs
    9f3a5ef335987 net: always dissect GSO packets in __virtio_net_hdr_to_skb()
    7f32b80daa316 mm: page_alloc: remove ALLOC_NON_BLOCK from ALLOC_RESERVES
    87d5bd7668c42 irqchip/sifive-plic: Avoid signed shift in interrupt enable mask
    46ece076c154d bpf: Reject NULL data/sig in bpf_verify_pkcs7_signature
    4fc4b1df31463 netfilter: nft_ct: move custom expectation support to helper
    68b310c615663 netfilter: nft_ct: expectation timeouts are passed in milliseconds

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 44226c051b52662131a55dd44d2472f57f9169e9)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../linux/linux-yocto-rt_6.18.bb              |  6 ++---
 .../linux/linux-yocto-tiny_6.18.bb            |  6 ++---
 meta/recipes-kernel/linux/linux-yocto_6.18.bb | 24 +++++++++----------
 3 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb b/meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb
index 6a2c5242041..c913940ac38 100644
--- a/meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb
+++ b/meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb
@@ -15,13 +15,13 @@ python () {
         raise bb.parse.SkipRecipe("Set PREFERRED_PROVIDER_virtual/kernel to linux-yocto-rt to enable it")
 }
 
-SRCREV_machine ?= "cfe4ddee11496702805671c4053237dc6cde5a80"
-SRCREV_meta ?= "8bae3441da640a5c98bf84b470a17243840fc8ee"
+SRCREV_machine ?= "033151ce313abe9b673cd2f4ada61bbf966e18e5"
+SRCREV_meta ?= "b543d50d558c92a177e8c018d284711690a49d5a"
 
 SRC_URI = "git://git.yoctoproject.org/linux-yocto.git;branch=${KBRANCH};name=machine;protocol=https \
            git://git.yoctoproject.org/yocto-kernel-cache;type=kmeta;name=meta;branch=yocto-6.18;destsuffix=${KMETA};protocol=https"
 
-LINUX_VERSION ?= "6.18.65"
+LINUX_VERSION ?= "6.18.67"
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"
 
diff --git a/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb b/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb
index b38fa54fa23..7decc61bf92 100644
--- a/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb
+++ b/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb
@@ -9,7 +9,7 @@ require recipes-kernel/linux/linux-yocto.inc
 include recipes-kernel/linux/cve-exclusion.inc
 include recipes-kernel/linux/cve-exclusion_6.18.inc
 
-LINUX_VERSION ?= "6.18.65"
+LINUX_VERSION ?= "6.18.67"
 LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"
 
 DEPENDS += "${@bb.utils.contains('ARCH', 'x86', 'elfutils-native', '', d)}"
@@ -18,8 +18,8 @@ DEPENDS += "openssl-native util-linux-native"
 KMETA = "kernel-meta"
 KCONF_BSP_AUDIT_LEVEL = "2"
 
-SRCREV_machine ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
-SRCREV_meta ?= "8bae3441da640a5c98bf84b470a17243840fc8ee"
+SRCREV_machine ?= "ff53f64fb1121a108c81bb88d47300c9cc933f48"
+SRCREV_meta ?= "b543d50d558c92a177e8c018d284711690a49d5a"
 
 PV = "${LINUX_VERSION}+git"
 
diff --git a/meta/recipes-kernel/linux/linux-yocto_6.18.bb b/meta/recipes-kernel/linux/linux-yocto_6.18.bb
index 65ff8c1bcae..80d59edaf2f 100644
--- a/meta/recipes-kernel/linux/linux-yocto_6.18.bb
+++ b/meta/recipes-kernel/linux/linux-yocto_6.18.bb
@@ -17,25 +17,25 @@ KBRANCH:qemux86-64 ?= "v6.18/standard/base"
 KBRANCH:qemuloongarch64  ?= "v6.18/standard/base"
 KBRANCH:qemumips64 ?= "v6.18/standard/mti-malta"
 
-SRCREV_machine:qemuarm ?= "686646306d57bc71775d237ed8ea9b4ed83d00e9"
-SRCREV_machine:qemuarm64 ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
-SRCREV_machine:qemuloongarch64 ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
+SRCREV_machine:qemuarm ?= "736806e9e550603b153cfe5dec9cb43e2a463f5b"
+SRCREV_machine:qemuarm64 ?= "ff53f64fb1121a108c81bb88d47300c9cc933f48"
+SRCREV_machine:qemuloongarch64 ?= "ff53f64fb1121a108c81bb88d47300c9cc933f48"
 SRCREV_machine:qemumips ?= "62ea92a539f58803a222be98b81118403074206e"
-SRCREV_machine:qemuppc ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
-SRCREV_machine:qemuriscv64 ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
-SRCREV_machine:qemuriscv32 ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
-SRCREV_machine:qemux86 ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
-SRCREV_machine:qemux86-64 ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
+SRCREV_machine:qemuppc ?= "ff53f64fb1121a108c81bb88d47300c9cc933f48"
+SRCREV_machine:qemuriscv64 ?= "ff53f64fb1121a108c81bb88d47300c9cc933f48"
+SRCREV_machine:qemuriscv32 ?= "ff53f64fb1121a108c81bb88d47300c9cc933f48"
+SRCREV_machine:qemux86 ?= "ff53f64fb1121a108c81bb88d47300c9cc933f48"
+SRCREV_machine:qemux86-64 ?= "ff53f64fb1121a108c81bb88d47300c9cc933f48"
 SRCREV_machine:qemumips64 ?= "9fb4ff0187c85426f21fd40d4c61b742800f65c4"
-SRCREV_machine ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
-SRCREV_meta ?= "8bae3441da640a5c98bf84b470a17243840fc8ee"
+SRCREV_machine ?= "ff53f64fb1121a108c81bb88d47300c9cc933f48"
+SRCREV_meta ?= "b543d50d558c92a177e8c018d284711690a49d5a"
 
 # set your preferred provider of linux-yocto to 'linux-yocto-upstream', and you'll
 # get the <version>/base branch, which is pure upstream -stable, and the same
 # meta SRCREV as the linux-yocto-standard builds. Select your version using the
 # normal PREFERRED_VERSION settings.
 BBCLASSEXTEND = "devupstream:target"
-SRCREV_machine:class-devupstream ?= "4700e3adf3b24b39dd4929e9c6d62811ba3ccea8"
+SRCREV_machine:class-devupstream ?= "18432203ad73e7a43af5a25973d8c8f0746a8121"
 PN:class-devupstream = "linux-yocto-upstream"
 KBRANCH:class-devupstream = "v6.18/base"
 
@@ -43,7 +43,7 @@ SRC_URI = "git://git.yoctoproject.org/linux-yocto.git;name=machine;branch=${KBRA
            git://git.yoctoproject.org/yocto-kernel-cache;type=kmeta;name=meta;branch=yocto-6.18;destsuffix=${KMETA};protocol=https"
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"
-LINUX_VERSION ?= "6.18.65"
+LINUX_VERSION ?= "6.18.67"
 
 PV = "${LINUX_VERSION}+git"
 
