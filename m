Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.63118.1797898949163331727
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=JLTu2XJG;
 spf=pass (domain: smile.fr, ip: 209.85.128.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so2599585e9.0
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898948; x=1798503748; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F7lPnsUWw75hqLyRRUJdY3sFJterCrQy8l49oCLoXMY=;
        b=JLTu2XJGS2fimxppgqUluf9NLV4k0rhgFmZWmJF3woDbEzxVI7yg9lZkKWhuTd9mam
         2YALiyWf8xOBamqAoc3FJm5X8rUiWYl+SuzBmz8ge1tkYnccSYfjRfGjscdJVNSdw86r
         iyJOWQFxQ5oHVZ8u6CGNsCRI3ilJskoygs4gsV/FGVV58YMnRhG/WQMRVnyJE18b42Es
         Vj7DkKxboLmVmc21hwZr2cbph4Tw4wu2y8uu8lknzTQslHw2sL4rEWHb9147HnhRjKGT
         hFcpq9pn23tSbF/sPKnazHYbJbclI0/i3ErC0RN6BzxdW+Q1imgI9cGs8lIeOPQ5a2z3
         9j4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898948; x=1798503748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=F7lPnsUWw75hqLyRRUJdY3sFJterCrQy8l49oCLoXMY=;
        b=1dSVy9ZAgZlF4udU8vpoB31zPTRKUC3Bfco8gnJUW4hLlA5S+L0ZP3/U8GECX7c8kt
         1W4nIgQx6r4qOwiwFT2YoMEFFfcxjCe7igmi2BW1Dvf7ytvccHip+ofeHy2cNZxxcv23
         yGKsfcdbGxdlXz4v8cKsjCeuKUBxxdZoHHUhDTWg5TF1BOJfHA/GzaYGrIzBaPne9mCd
         gJGxHs48/YtRXuk99ok0cq4fLBwrGNLEpjBJMK4HdDTZ6YXS7QJaA/RbDgFFkVR8CpFK
         vdC20LFyBZp0vu8ItFZ3JyAbWdQMzSvP3eu9EmSLc1C+YF597POHwFHe2JZeRt8+yTgz
         lcqQ==
X-Gm-Message-State: AB4q+uFLDbVorzImfay8TUUqkG1h+f87CTWDiEYXI83YpsfoTXTIz/9Z
	tE8ffruPNIb1SxY4RBbuZJpLBwyf1yeomUhrJbJ2HJMaDZaDinArmb8/wy4uoQ44jM2ojW19lMM
	m5xqjfGI=
X-Gm-Gg: AZFdTZcG6adEe40n4fRP3ewVcaqsFQwQIT3uhpLv8tquRoVhY6TpxxfJB4NuZq6bv22
	pQg9qfb5UiuVvBTD8/dq+VkomJni6ieipPimlUBDjZuHzlKTe9Q/gx1uHH1of1o9KtsBub8rQgt
	7vihwFSyVR7TzKHwyD6S87KUwHOQlkVIEvDpm0T5kGaujLwyWuQWbTUIpcalYNweCwb/v1MDa+j
	zNdrP5gdqPpOhT+cT/qQPKE6XwA1szEe3x8n2cDFS6VaarcZz6fh+V1UkxkQRxs1YoEoFJY9JYI
	g3NR6L1o1JV5eHWHtEHHIaLJ3wLk0tFNZHkx5Ew9g19OzkUaCJ48tMDRuzzwt+qUIz38ujRfnro
	2RKuMG0rJrkCkP7MXa/0Y27cZl9AM/UO8vD30nGj9LU/MqovWIZGeJSk+/rc80zeQyylQJ50yRh
	l7J+GYhw9xuXhrVgrnv8Z/SiHVqe/rV9AOgLNbmhrRRXt+nL8gN2LU/IRpNBlbG32lERCh1w+W2
	atZh//zXA4UlTKwd7Gp0PbfYH4Yazhc3Z6osLi4u1SuhdToDwN4Gukt2RJUsVsBe4jZxKo2bcuI
	WkmOY38kDxdSV5YZ/yQlxboMyKZgJGYS+js2mgRIIjKYzkvnuOaWwTR51631ZanwppT96o4Qiit
	JE9yRfEMdctPv2zYIt05ZiSO++TYSaqAUIoH65chEhDQIa6DKYA==
X-Received: by 2002:a05:600c:a00e:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bdcf8be546mr6952075e9.28.1797898945490;
        Mon, 21 Dec 2026 16:22:25 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.24
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:24 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 02/34] linux-yocto/6.18: update to v6.18.65
Date: Tue, 22 Dec 2026 01:21:34 +0100
Message-ID: <9171b062c1c343aa1e4640882f309c7b6c35a039.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253511
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

Updating linux-yocto/6.18 to the latest korg -stable release that comprises
the following commits:

    4700e3adf3b24 Linux 6.18.65
    16c9d99a670bf mm/hugetlb: disable PMD sharing for UFFD missing mode
    a468be14ecee5 scsi: core: Balance the pseudo target reap reference
    c6aece995fa32 ACPI: extlog: Fix CONFIG_ACPI_APEI_PCIEAER guard typo
    4cd50b8bce63e ACPI: extlog: Validate PCIe error section length before payload access
    849bdd8fe55ed ACPI: extlog: Avoid populating software AER metadata from raw hardware buffer
    e22380e8f1bf4 selftests/cgroup: set the test plan after the setup checks
    5cf8121f4a72b serial: 8250_hub6: add missing include for hub6_match_port()
    bc3191da86f66 net: lwtunnel: Drop skb metadata before LWT encapsulation
    bba04902a56c1 scsi: scsi_debug: Add missing newline in scsi_debug_device_reset()
    c3b02618fe84d btrfs: do not reject a valid running dev-replace
    ffae075f7aa5c PCI/P2PDMA: Add missing struct p2pdma_provider documentation
    18f9083243797 fs/ntfs3: fix deadlock in ni_read_folio_cmpr
    4cc5803a4b755 perf auxtrace: Include sys/types.h for pid_t
    98f33a93b6a6b perf pmu: fix duplicate conditional statement
    53b6c4ab0f9fd selftests/x86: Add selftests include path for kselftest.h after centralization
    5b775064b14e0 PM: runtime: Only queue an idle check for RPM-linked suppliers (part 2)
    41dd730fbbf6b nvmet-auth: reject incomplete DHCHAP messages
    06351ee78fd45 zloop: fix block size query
    a5c697211f1c8 kernfs: avoid READ_ONCE() on a kgid_t in kernfs_new_node()
    7185f1dfa7e34 scsi: core: Fix additional sense code definition
    22ed4683b6f28 PCI/sysfs: Decouple acpi_index from the optional device name element
    74c8c1174ff37 vdpa_sim: disable page faults around vringh_need_notify_iotlb()
    77cbcd18082c7 mm: fix OOM killer inaccuracy on large many-core systems
    81edd93c32335 libbpf: fix cross-endian build with newer libbpf
    873d5a2334717 rtc: ds1685: do not sleep in the power-off handler
    d4bb5bd4184c5 rtc: ds1685: arm the wake-up alarm at power-off only if an alarm is set
    22bba6b4a5254 minix: reject rmdir of a directory with a corrupted link count
    b2d719f12ca11 Fix a drop_nlink warning in minix_rmdir
    ecdeb1a30e909 Add error handling to minix filesystem for inode corruption detection
    2b4feb6390589 fs_pin: do not trust the pin after a spurious wakeup in pin_kill()
    cb10fa39723fd ucount: read the parent ucounts before dropping the rlimit count
    f13b4e6710bbc splice: retry tee() instead of returning 0 when it races
    402234dde6679 watch_queue: keep info_id separate from rcu_head
    32f53cb804263 tun: drop batched packets while the device is down
    3fb42c42107c0 apparmor: advertise that sctp is being mediated
    68c445196b132 netlink: check sk_rcvbuf before charging the dump skb
    85eaadb1a1b31 openvswitch: use eth_type_trans_careful() in internal_dev_recv()
    18a7e6f0b36b3 net: use eth_type_trans_careful() in __dev_forward_skb2()
    0eb709c3576cc selftests/bpf: cover short IPv4/IPv6 inputs with adjust_room
    46c82c252e46c loopback: use eth_type_trans_careful()
    cbca6e90cb4bb net: add eth_type_trans_careful()
    5a26ce1b6be35 tcp: initialize mapped children before route lookup
    2573f4399c0e2 apparmor: fix check SCTP bind, and connect permission checks
    ee9cfcb38b095 tcp: avoid double destroy in tcp_abort() of an unaccepted child
    1d25a2c0f491c net: bgmac: fix TX DMA unmapping and slot cleanup
    364e049a090fb gro: do not GRO GSO packets with inconsistent payload
    db338bccf2d2f eth: bnxt: hand XDP frags over to the copybreak skb
    39b3244896669 eth: bnxt: free XDP frags when xdp_do_redirect() fails
    59ef0dc55089a eth: bnxt: don't leak buffers when XDP agg buffer allocation fails
    83cf50667da2c eth: bnxt: resize Rx head buffers when rx-copybreak changes
    df48a08a38f74 eth: bnxt: recycle agg buffers when Rx head buffer allocation fails
    6c7cfb0ae045b bnxt_en: use bnxt_xdp_buff for xdp context
    adf47f2babc5f netdev-genl: ignore NETDEV_UNREGISTER rebroadcasts
    051ea2743b32f apparmor: check connect permission for SCTP
    415c6d8bfa1c5 apparmor: Fix namespace reference leak in __aa_find_or_create_ns()
    edddb2e907ccb apparmor: convert duplicated dfa transitions to match_char()
    60b954df92a58 apparmor: fix table_size() integer overflow on 32 bit
    ceb0bd80998ef zloop: check that the zone backing file support ->{read,write}_iter
    4a8c81177e75f zloop: fput file after failed zone init
    abd7f9d4c56fc zloop: share more code for opening a zone backing file
    6bbcd742028d4 zloop: remove a duplicate call to zloop_get_block_size
    b9de2eb770c61 apparmor: report a label allocation failure as -ENOMEM
    07482689b78da selftests: net: txtimestamp: fix out-of-bounds read in raw UDP checksum
    eaa12d1932546 blk-iocost: publish hweights as one atomic value
    7fce3566fd909 block/blk-iocost: Inline iocg_lock() and iocg_unlock()
    ec9a552b46d8b block/blk-iocost: Split ioc_rqos_throttle()
    53651d2636816 rnbd-srv: publish the sess_dev at the end of OPEN
    c366173339de0 rnbd-srv: fix use-after-free on two CLOSE messages
    7ebd7b6652a45 block/rnbd-srv: drop the sess_dev kobject unlocked
    6e1b4893c19d6 block/rnbd-srv: don't free the device on a sysfs error
    bd6707e6fcbe7 drbd: take req_lock to skip the initial sync as peer
    59888bb58a9d8 drbd: stop the start_resync timer of a dying device
    0c7429cb66aea blk-mq: free the bitmaps of tags in the SRCU callback
    97e914f44714a block: partitions/mac: compute the sectors in 64 bits
    e7e089b61901b blk-mq: set up a queue under tag_list_lock
    2aa679bff2e9a blk-mq: exit the hctxs of a queue under tag_list_lock
    976624ef43622 blk-mq: quiesce a queue that joins a quiesced tag set
    4120a6490975a blk-mq: don't forget a timer the driver has restarted
    01686e7fffa83 blk-mq: don't bring back flags of a completed request
    d9ddab0b8b721 blk-mq: keep sharing tags fairly after a queue update
    7394fa1f5cba1 blk-mq: don't trust the cookie in blk_mq_poll()
    cf74126de9028 blk-mq: use array manage hctx map instead of xarray
    60c6f63a062cc block: don't lose the status of a failed flush request
    28ec6d30c5738 block: fix use-after-free of the disk in sync_bdevs()
    5ed566874d511 selftests/ovl: fix detached layer mountinfo expectations
    136fbb8cba523 xattr: always invoke cap_convert_nscap() for security.capability writes
    0d0958d314f95 fork: Let nobody keep a task that may not come to life
    6f513294bbc34 octeontx2-pf: pass the skb to otx2_dma_unmap_skb_frags()
    0043132c0b216 octeontx2-pf: fix skb use-after-free on ipsec transmit drop
    89d8c7eb16adf rtc: s35390a: Read 24-hour mode on access
    f3edb5298d723 rtc: s35390a: fix typo in comment
    4e9a91fe198b5 rtc: s35390a: use u8 instead of char for register buffer
    5ace10a21a8cb rtc: s35390a: Fix alarm not disabling
    c2c068b3320e2 rtc: s35390a: Add missing newline to dev_err
    29087f7d8a361 net: mctp: free reassembly head skb when key_add fails on SOM
    3338ecb532c27 net/mlx5: Only set num_doorbells on a fully initialized SF
    91a4973865dee net: bridge: netlink: do not clear the vlan info dump error
    78f28ea8d37ab net: bridge: use atomic ops to read/change p->flags (III)
    0e72cdedd178f bridge: add bridge_flags_bit enum
    c10ed7eb066bf bridge: Add internal flags for neigh_forward_grat
    07278e7ed5f10 bridge: No DEV_PATH_BR_VLAN_UNTAG_HW for dsa foreign
    89aa89ad2efc0 ice: E822: keep Tx timestamps disabled during offset calibration
    9690bb030143b ice: set in_use only after preparing Tx timestamp index
    55a72a26cb667 bnge: fix RSS table sizing for large RX ring counts
    5220c8d24f3f5 bnge: cap RSS contexts and RX rings to the RSS table size
    cb4159f1bac4f ppp: linearize and segment bridged packets when required
    581328d334257 net: dcb: initialize PFC value before calling getpfccfg
    ac70115fe830a net: bcmgenet: restore the Tx coalescing setting when the rings are rebuilt
    e8a57faa09303 net: bcmgenet: recover from a failed resume
    2540860c60ea8 blk-throttle: make blkio.reset_stats reset I/O counts
    891ce7db3e20f blk-throttle: pass the I/O counts of a dead group on
    e35f02c7e7e2b blk-iolatency: flush enable_work after going offline
    7f95ed09d6412 blk-cgroup: don't free a blkg with its punt work queued
    5fd4c59b992fe blk-cgroup: fix root io.stat byte counts on 32-bit
    24fe4082c03ac blk-throttle: don't truncate the cgroup v1 iops limits
    24b9e5fb0e160 nvmet: don't clear sq->ctrl for a Connect with sqsize 0
    7adbb35416225 nvmet-rdma: fix double puts after a failed RDMA WRITE
    ab007be71a398 nvmet-rdma: disable interrupts under rsp_wr_wait_lock
    9c75cc4d36701 nvmet-rdma: flush nvmet-wq on module exit
    586c80bd86228 nvme-loop: don't BUG() if a scan runs beside a reset
    1f32cb887fa06 nvmet-tcp: don't read a removed port at Connect time
    0c106f1ad8ccb nvmet: fix NULL dereference in debugfs host_traddr
    556dc6a588baf nvmet-tcp: stop listening when a port is removed
    c081e3eb6bd80 nvmet: fix NULL dereference of PCI endpoint targets
    e2466abd224f1 nvmet-auth: take only AUTH_Negotiate for a negotiation
    73a09f7e695d1 nvmet: don't truncate the length of big discards
    d2a3f27528cc6 nvmet: ignore discard return value
    d9368579c3766 kdb: unify CMD_BUFLEN definition into kdb_private.h
    dce17827afcfb kdb: fix memory leak in kdb_setenv() when environment is full
    8c17a634a1485 nvmet: use the enabled transport when disabling a port
    520b63e700b75 nvmet: protect nvmet_ports_list with nvmet_config_sem
    caaf795ed9946 nvmet: prevent double-free after metadata SGL allocation failure
    2074133d6a8e3 nvmet: zns: reject a NUMD whose byte count wraps
    754b48637d493 ASoC: xilinx: formatter_pcm: Fix read-modify-write of AUD_CTRL in hw_params
    67a90084ce578 nfp: flower: fix use-after-free in neighbour update work
    88710a3c68508 net/mlx4: always create the eth and ib auxiliary devices
    2752532f5f9a2 bpf: Fix out-of-bounds btf->types write for split BTF
    f73e3dd37a273 usbnet: fix EVENT_RX_PAUSED race in usbnet_skb_return()
    7cca825a3b318 net: dsa: mv88e6xxx: fix 88E6171 statistics type
    26a096632e150 net: dsa: mv88e6xxx: fix 6351 family statistics snapshot
    3a154147a6f95 net: lan966x: don't disable hardirqs in fdma tx clear path
    0f88b871a9e3c tcp: Fix fastreuse cache initialization on first bind
    33393bd600153 devlink: region: fix snapshot id leak on kernel-allocated ids
    ef8496ecea247 net: microchip: fdma: fix DCB corruption under sustained load
    ac6cec29e5b60 net: microchip: fdma: use little-endian types for descriptor fields
    33575065401d5 net: lan966x: release the in-flight slot of a stale TX skb
    dd75b001792e2 net: lan966x: fix the DB dataptr of frames from ndo_xdp_xmit
    1e9c0d5c3dedb drm/amdgpu: re-enable GFXOFF for compute on GFX12
    d20be8dd6d1d9 perf parse-events: Include errno.h before kernel headers
    69c38ef44b7cb perf print_insn: Include sys/types.h for ssize_t
    905e2e3f9fab4 perf mmap: Preserve the consumed cursor in forward mode
    4c67e6b4e81b0 perf mmap: Use the head selected by read_init
    03b94ce562f96 x86_energy_perf_policy: Cleanup: Check fseek() in VM path
    dc8e72e477def x86_energy_perf_policy: Fix optarg keyword matching
    f595efbd39214 block: fix recursive i_rwsem locking in blkdev_write_iter()
    2c2017222291f net: lan966x: do not warn on MAC entries that are not port destined
    b191152faaa57 net: lan966x: do not inject uninitialised bytes past skb->len
    67efd20563fcf net: xps: bound the cleanup loop by the old map's num_tc
    d965589317516 pppoe: wait for RCU readers before reusing a socket
    1d12398d4a5b3 vxlan: keep reserved_bits across changelink
    18db5c1a707bc net/rds: do not initialize transports after rds_init() failed
    a44fb05720d1c net/rds: do not fail init when CONFIG_SYSCTL=n
    b69e981a9be87 net: dsa: mt7530: trap frames to conduit in MFC on EN7581 and AN7583
    ea600cb5ebe44 net: tun: hold napi_mutex when deleting NAPI in tun_detach_all()
    987750da94e4a ALSA: usb-audio: Add correct datainterval in the quirks-table for Microbook II
    fe308d5462d0d ALSA: pcmtest: Honor the enable parameter
    6f4920c6c21fc net: usb: cdc_mbim: don't enable BHs in tx_fixup under netpoll
    73a249adb77fa net: usb: cdc_ncm: don't enable BHs in tx_fixup under netpoll
    21d6837289c14 net: atlantic: Unregister before clearing RXNFC rules
    f7a089beb0e5d gtp: hold RCU in gtp_genl_send_echo_req()
    d299ec8dd1a79 pppoe: drop discovery frames with no MAC header
    410e0e7b60294 tipc: fix refcount panic in tipc_rcv() when receiving shared skb
    c550372aa0ceb clk: cdce925: Size the PLL child name buffer for any int
    423b4644554ec clk: stm32: fix clock array size for STM32MP21
    dc0e34c7df96d clk: lmk04832: Handle reset GPIO lookup errors
    e10cfe171f2a9 ipmr: clear skb->cb[] in reg_vif_xmit()
    32bb253acd8e9 net: stmmac: fix rx checksum offload with extended descriptors
    14fa884713fa2 net/sched: taprio: unwind the netdevice notifier if register_qdisc() fails
    d3155fb668d1a net/sched: act_api: inherit filter offload flags only on new actions
    0c25305c29f1d net: usb: lan78xx: avoid NULL PHY dereference in WoL setup
    066004c9aae3a net/sched: gred: keep the qdisc lock while updating the table
    19485bff6f4d2 ASoC: codecs: es*: Modify the maximum value of DMIC_GAIN
    31614c590816e ASoC: codecs: es*: Modify the registers related to ALC RECOVERY
    39c9456ef7f07 ASoC: codecs: wsa883x: Fix VI sense port channel count
    3f607f9c109fa ASoC: codecs: wsa884x: Fix VI sense port channel count
    8e6d33c033997 ASoC: codecs: wsa883x: disable runtime PM on unbind
    932b0e439a8dd ASoC: codecs: wsa884x: disable runtime PM on unbind
    384bc53e65eb0 thermal: Fix CPU mask truncation in power limit trace event
    5ad6c1e7d4c6c selftests/thermal: allow cross builds of the Intel tests
    a576a47720429 selftests: fix ARCH normalization to handle command-line argument
    7d19fc5b092fb spi: cs42l43: Add speaker ID quirk for Dell XPS 13 DX13260 SKU 0E54
    423c2613c7e2b block: advance iterator after copy-in for SG_DXFER_TO_FROM_DEV
    c8385e52e86d6 cgroup/cpuset: Make sure compute_partition_effective_cpumask() is only called for valid partition
    3fa10e372af2a libceph: reject bad connect_seq in msgr1 READY reply
    94d45bfc325a7 ceph: don't keep a mon_addr string that failed to parse
    9275d246bb6f0 ceph: fix off-by-one NUL termination in decode_encrypted_symlink()
    0ccd25dc3cb47 ceph: don't clear write_congested when collecting folios
    69d3db3408740 ceph: fix writeback_count leak when a bounce page allocation fails
    ae64bc161e68f ceph: wait for pending fscache write in write_folio_nounlock()
    1dc76baaf781f ceph: fix error handling when the OSD client is stopping in ceph_submit_write()
    9d4da3fb1cbe4 ceph: fix page vector leak on encrypted netfs read EIO path
    681c738c1b769 ceph: mark the superblock active after mounting
    42da02014e489 ceph: remove unused field `i_cap_migration_resv`
    5cf9abb657992 netlink: fix out-of-bounds bitmap access clearing stale mc groups
    7039d28a92a6f ALSA: pcmtest: Reject invalid fill_mode values
    a9a3e57d1683b vdso/gettimeofday: Correct the read of tz_minuteswest and tz_dsttime
    becb29ee5eacd ALSA: ump: Drain sequencer callbacks before freeing their client
    927794f131deb maple_tree: fix maple_range_64 crashes in RCU mode
    24deeb7501836 tools/testing/shared: catch a failed posix_memalign()
    4151c0c198f62 tools/cgroup: sum shrinker object counts across NUMA nodes
    c20dcea1abb69 ALSA: us122l: mark hwdep mappings VM_MIXEDMAP
    de01d46277514 scripts/gdb: fix stack depot out-of-bounds diagnostic
    1b780512d8e43 scripts/gdb: fix radix tree lookup pointer handling
    5e8f48e4e5198 scripts/gdb/radix-tree: add lx-radix-tree-command
    9cc2cde44ca4f profiling: fix sampling step on 64-bit big-endian systems
    b4ae6c100cf33 kernel/reboot: avoid potential deadlocks during suspension
    7cd079b9e3deb bpf: Remove nmi_uaccess_okay() check in bpf_send_signal_common()
    fb49dda917e95 bpf: Use memmove() to load bytes from an skb and an xdp_buff
    808354dd05f7f bpf: Propagate btf_add_type() errors in btf_check_all_metas()
    bb3de0393b85c scsi: elx: libefc: Fix resource leak in efcport_init() error path
    021567d09653e net/sched: etf: initialise the sock_exterr_skb before filling it
    7a55f31d95966 tls: avoid field-spanning write when copying crypto info
    00de35838c3c9 selftests/net: tcp_mmap: remove unused -k option and keepflag
    b127087af0e7a net/rds: keep the connected peer's scope id apart from the bound one
    9a556523d6e20 net/rds: include the scope id in the sendmsg connection cache check
    8048922f22665 net/mlx5e: IPsec, Fix out-of-bounds comparison of neighbour keys
    448f44d0de6b6 net/mlx5e: SHAMPO: Do not merge PSP packets
    05d3740bc91a3 net: fix frag_list leak in skb_segment_list() error path
    3dda94929d30a net: sparx5: fix tx DCB index drift in fdma xmit
    108a86eaaaf03 net: sparx5/lan969x: do not read past skb->len when injecting a frame
    e329a85f2cc65 net: pse-pd: si3474: validate the channels of a PI
    29c2bfa36f414 net: pse-pd: si3474: keep detection enabled on the other PIs
    7bf993c592038 eth: fbnic: Correct packet header prefetch
    08713b2d9a208 net: ethernet: ti: am65-cpts: fix support for PTP_EXTTS_REQUEST2 ioctl
    4cb7bf7521da2 ALSA: sh: aica: Fix spu_memset() stride
    056390accd114 cgroup/cpuset: check effective mems for a movable-only configuration
    3c7bf219b8a36 tcp: reject devmem tx with fastopen and repair
    898e7e2da83e8 sctp: reject forged cookie peer_addr with unknown address family
    f8656ab3e46c6 regulator: irq: freeze deferred hardware access during suspend
    9b938169c3d54 regulator: irq_helper: replace use of system_wq with system_dfl_wq
    b2e2fdad4e899 cpuidle: haltpoll: Only define guest_halt_poll_ns tracepoint when used
    cbaa6b9f6e2b2 ASoC: amd: raven: Fix memory leak in acp3x_dma_close()
    5d1869d012b47 perf: Fix UAF in attach_task_ctx_data()
    5763ff18f7927 ksmbd: select CRYPTO_AES
    1a08bc709a046 ACPICA: Initialize parser_state.aml_end in acpi_install_method()
    cb9f38ff91ca3 ACPI: platform_profile: Separate handler locking from sysfs lifetime
    3ba6455f58f9b nsproxy: Fix cred leak in the error path of prepare_nsset()
    ad2d03749eef7 signal: skip blocked signals in dequeue_synchronous_signal()
    e8515bf02600e netfs: Restore selective debug mask handling
    894b9d7fd1975 nsfs: check the trailing bytes of a file handle in bytes, not words
    eecec65ce4256 eventpoll: propagate wakeup source creation failure in ep_modify()
    8b2d64bc4846a proc/kcore: advance the vmalloc retry by the last copy, not the total
    2f701b4d5d3b6 ASoC: wm8994: follow AIF clock source changes in MCLK gating
    a8cf5f0799fc0 tipc: fix use-after-free of broadcast reception link at node release
    c5d36ea480a29 gpiolib: Propagate emulated drive errors when setting arrays
    0d36d8086d86e ata: libata-core: Ignore forced transfer modes the host does not support
    d0cfc77a8614b net/mlx5e: Stop asserting for RTNL when closing channels
    2cc19452f4245 net: shrink the payload-only part of skb dataref to one bit
    0eed878b64d23 veth: schedule the peer's NAPI after XDP_TX when only GRO is enabled
    c6b43d80db252 net: lan969x: don't disable hardirqs in fdma tx clear
    2a01b456d5cd3 net: sparx5/lan969x: do not clobber the PSFP cycle timer update period
    4ad2a176b629d net: lan969x: fix DSM calendar for empty taxis
    ec7785c8bb7d5 virtio-net: fix frag overflow in big packets receive
    1dd0c65d3452f net: hibmcge: set netdev_ops before hbg_init() to fix NULL pointer dereference
    a886f04e84e0f ionic: free port_info when probe fails after the port is set up
    4c1870b25621c ionic: fix port_info use-after-free on firmware recovery
    3a04eb96df9d4 mailbox: qcom-cpucp: read mbox hardware register using readq()
    78d1a8b2ff729 mailbox: qcom-cpucp: Add support for Nord CPUCP mailbox controller
    d1d655889a125 nvme-fabrics: clear the poll map if no poll queues are mapped
    b372e85babf4a nvme-fabrics: limit each queue type to the number of online CPUs
    2cde8f0ce90d3 nvme-fabrics: reset io_queues before computing the queue mapping
    531edbe470b0c perf cs-etm: Don't add global v0 HW_IDs to unformatted queues
    0612b85f40217 perf c2c: Fix memory leaks on output fields
    aa6a4a4921b6c sh: Select BINFMT_FLAT_NO_DATA_START_OFFSET for !MMU
    31006aa4a60a1 ASoC: samsung: midas_wm1811: run FLL1 at the AIF1 configured rate when idle
    0c683b830be7a ASoC: wm8994: fix MCLK index used for setting MCLK rate
    672d0cb6ec10c ASoC: wm8994: don't lose the AIF clock ratio when staying at 32kHz SYSCLK
    c6d0e2d9174dc ASoC: wm8994: fix MCLK gating for AIF clocks sourced from MCLK2
    621f89ef68740 selftests: ALSA: pcmtest: Compare all captured bytes in ni_capture
    f8c15a036e714 net/mlx5: HWS, fix modify header pool match for copy actions
    b2d8f4428e3c5 net/mlx5: HWS, fix modify header pattern compare on big-endian
    ffacbdaa55f9c gtp: hold RCU for the device lookup when adding a PDP context
    971d6ffcc8cc5 gtp: set a valid genl command in PDP context get and dump replies
    ab16064cc9c95 selftests: ALSA: pcmtest: Make room for the longest fill pattern
    584d7b1d28745 selftests: ALSA: pcmtest: Check the frame count of each transfer
    8dad6b2b9357f platform/x86: ibm_rtl: Fix potential OOB read at signature search
    765b3bb9643d4 Drivers: hv: Run VMBus kexec cleanup from syscore shutdown
    3472ed13e7a93 kexec: Add helper to report an active kexec reboot
    c8151e2c2d18b x86/hyperv: move stimer cleanup to hv_machine_shutdown()
    3db7733ba7b66 Drivers: hv: vmbus: Check ACPI companion before use
    a504bb3d416b6 selftests/proc: proc-pid-vm: fix unused variable warning on non-x86
    59cc3f5594e90 selftests: complete kselftest include centralization
    f983e104a31bb ocfs2: initialize status waiters before publishing them
    6b5a63ac1790d ocfs2: reserve xattr value tree metadata only once
    e494a24bee610 tcp_bpf: propagate error code in tcp_bpf_sendmsg()
    f28e367ac2da7 net: skbuff: don't copy alloc_cpu in skb header copies
    d0c804e8c72f3 net: pse-pd: si3474: fix use-after-free in ancillary client error path
    e18dfc3bb60bb ksmbd: reject FILE_ATTRIBUTE_TEMPORARY on directories
    8f09e8606f20b ksmbd: reject foreign RPC pipe handles on IPC$ read and write
    fcaa65fd23d3c ksmbd: fix fd_limit accounting across durable reconnects
    fae647ec4dace ksmbd: round SetAllocation to the advertised allocation unit
    8f171a6e3e988 ksmbd: stabilize allocation size after buffered writes
    4d44095a6fe9c ksmbd: return requested create allocation size
    92af9d62d25fe ksmbd: preserve open change time across rename
    a083171758179 smb/server: fix trailing period in generated short names
    1165106b5367b ksmbd: report IPv4 and IPv6 addresses independently in iface query
    f7f98a77994b7 ksmbd: fix invalid Next offset in interface info replies
    a7179f349571c ksmbd: fix unlocked IPv6 addr_list walk in fsctl_query_iface_info_ioctl()
    b8011a3fcdd8b ksmbd: fix link speed query in fsctl_query_iface_info_ioctl()
    63372a93b7b28 ksmbd: fix iface_list use-after-free during server reset
    45c9926412526 ksmbd: fix listener task lifetime on netdev events
    efa5011add233 ksmbd: server: avoid busy polling in accept loop
    0009668f182ee ibmveth: check headers in the RX large send and checksum helpers
    9e32c90c14aa1 ibmveth: wait for the RX poll to return before freeing the RX queue
    3b1db871cf3b1 ibmveth: wait for in-flight transmits in ibmveth_close()
    cf5d4a4dd12f3 ibmveth: return the error when set_channels cannot add TX queues
    83513a8be4d0f ibmveth: release the pool kobjects when probe fails
    7bfec4697f3d3 ibmveth: step past bad RX correlators instead of spinning or oopsing
    b2fea45f55b15 ibmveth: disable the reset work before unregister in remove
    461f7703ca52e ibmveth: do not close twice after a failed reopen
    c5a87f1a13273 ibmveth: fix netpoll races with RX replenish
    5e16674f6677e net: stmmac: Track the TX DMA threshold per queue
    1b7a8876e13b7 team: reject CAN, IEEE 802.15.4 and 6LoWPAN devices in team_port_add
    ec0d1152b732e ipv6: Hold RCU when emitting route hardware flags notification
    8f2349f5b4076 net/mlx5e: Update netdev features only after a successful ringparam set
    13c872371a5c7 net: phy: marvell: keep WOL_EIE across interrupt reconfiguration
    f822286348f9e platform/x86: gpd pocket fan: Cancel work before releasing GPIOs
    87d3334ce55ca ipv6: account route exceptions to the netns of their dst
    55e797f2afd48 net: axienet: release every RX buffer in axienet_dma_bd_release()
    24d9d699edf2f bridge: mcast: Delete empty MDB entry when port group creation fails
    df5f48142fe11 net: bcmasp: fix network filter lookup and wake filter pair allocation
    54dda8e9ba2ea net: bcmasp: account for offload header in TX short packet padding
    e77af8d5a12c0 net: bcmasp: fix OF node reference leak for phy_dn
    d3d8e29f3ecc6 net: bcmasp: validate minimum RX packet size in bcmasp_rx_poll()
    e204655043a1a net: bcmasp: unmap previous DMA mappings on TX map failure
    ccda0d5da3aa8 net: bcmasp: fix mib counters struct alignment with ethtool stats
    41e61bcb20b07 net: hix5hd2: serialize timeout recovery with interface teardown
    4aebb47726157 net: phy: realtek: restore RTL8211F RGMII delays on resume
    5d45b74d66927 net: qede: initialize extack in qede_flow_spec_to_rule()
    a90c1fe77463c octeontx2: Fix use-after-free of qos node in delete path
    9c81d3e2b0b21 tls: device: protect async RX resync state during device-down
    34319db5bf8f6 tcp: tcp_metrics: use the socket netns, not the dst device netns
    eb4297293767d net: openvswitch: drop IP fragments on SCTP set action
    50f83c0509a39 net: openvswitch: skip IPv4 later fragments on TCP/UDP set actions
    34b8059176e87 vhost: vringh: use get_user()/put_user() for IOTLB 16-bit accesses
    64036a030349f dt-bindings: clock: mediatek: Add MT8516 fallbacks
    d63998ebe4023 ASoC: cs42l56: Remove the ADC Mute Switch control
    618ed916047d4 timers: Clear pending_map on CPU hotplug
    28246e2ee95da rtc: class: Make the time32 hctosys limit configurable
    097410292bb71 rtc: mpfs: Fix alarm register word order
    d0617dac0b457 net: stmmac: avoid duplicate XSK TX completions
    479939aca455d net/mlx5: HWS, fix modify header pool creation race
    007ba7779575e net/mlx5: HWS, fix reformat pool creation race
    a57d4afc2768b RDMA/irdma: Bound in-flight CQP ops across deferred completions
    f5d7833be6b37 net: phy: qca83xx: read resolved QCA8337 link status
    5d6849be60f28 mptcp: options: dss: avoid printing uninit csum
    62f713fe0e988 mptcp: options: mpc: avoid printing uninit data
    a898f08b2df2e net: stmmac: xgmac: do not treat TBU as a TX event
    879ff95eec416 RDMA/mlx5: Fix CQ resize destination index mask
    729549dcf4680 net/sched: act_api: reject duplicate actions in a batch
    75b15cdb6abae ipe: fix enforcement audit
    0cac909580ecb ipe: fix invalid sgid value in audit event documentation
    e0bf191c34205 cgroup/cpuset: use mems_allowed_seq when checking a policy nodemask
    75028711fc797 block, bfq: initialize active lists for all actuators
    197566fbd8aac ALSA: aloop: Keep the timer source alive until card release
    e38d004eae40b ALSA: aloop: Keep shared timer callbacks alive through close
    1a4b8b0c1d538 ALSA: aloop: Use the new helper for stop-count refcount
    b295a5d7d8473 PCI: rcar-gen4: Add missing PM ops
    30c3fc2bb5019 nfs/localio: pin UUIDs during global invalidation
    e047a2a363a8f pNFS/flexfiles: make pg_init retry loops killable
    174c233151073 nfsv4/pnfs: use the MDS authflavor for data server connections
    639fa18439ad6 ALSA: pcm: Protect channel-map reads against runtime detach
    252e0ee634a0b ALSA: jack: Pin the module while debugfs files are open
    476a4e4dbd116 ALSA: pcm: Remove channel-map controls before freeing substreams
    891cbc7058b3d ALSA: pcmtest: Pin the module while pattern files are open
    33ad70c700b89 nios2: ksyms: Declare __mulsi3 export
    069ca2e5e07ce tools/power turbostat: pmt: Improve sscanf() hygiene
    6fb4db31176b3 netfilter: xt_dccp: handle reserved options as single-byte
    60c1c825bdc40 netfilter: nft_set_rbtree: narrow down range completion to anonymous sets
    fef55e63c5a8d netfilter: flowtable: use the vlan id, not the full tci, in the tuple key
    80fc17a69dbd0 ipvs: fix more races around the overload flag
    c6168a32eb25e netfilter: nf_conntrack: avoid truncating IPv6 nexthdr offset
    a94a357de030f octeontx2-af: Fix CQ enable state tracking after AQ writes
    ad4c1ae7aeca5 ALSA: oss: Keep emulation modules loaded until object teardown
    707420fcb2cc6 ALSA: pcm: Protect the unregister notifier traversal
    ddada550d7df9 gpiolib: clear the event clock flags when a line is released
    d617afb485c11 gpiolib: fix memory leak in gpiod_set_array_value_complex() EPERM error path
    383112236c8be selftests/bpf: Run the cpumask map insert tests only for the test task
    ff6ffd7b46fa8 selftests/bpf: Use _exit() in uprobe_multi_test clone-ed child
    f4ac9ef865e47 dt-bindings: vendor-prefixes: Add Sensylink
    2af04e769ef6a RDMA/usnic: Bound buffer size to sizeof(buf) in flowinfo_read()
    c8b2b063f7bf0 RDMA/rxe: Clear pkt->qp before the early drop exits in rxe_rcv()
    b766c9b4fc9d0 ASoC: tlv320aic32x4: Fix definition of TAS2505 HP Driver Gain Volume control
    234a3e803bcf4 ASoC: tlv320aic32x4: clean up driver code formatting and logging
    fccd92fc7a3a8 ASoC: tlv320aic32x4: move regmap_config into i2c and spi drivers
    42491add6d240 ASoC: codecs: sta350: Fix definition of limiter threshold controls
    957730ae3f7a4 ASoC: codecs: sta32x: Fix definition of limiter threshold controls
    5dc59246fb925 RDMA/srp: Avoid reading uninitialized has_port on srp_parse_in() failure
    7820d589426be RDMA/core: Reject LAG selection when source MAC lookup fails
    93c011b4ef65d RDMA/core: Free unpublished port statistics after initial-read failure
    c70429ba5330e RDMA/core: Preserve the selected source GID on failed AH modification
    61a64c678d86a power: supply: gpio-charger: Report discharging without input power
    c2aee76408eac usb: gadget: dummy_hcd: prevent unbind via sysfs
    75ab4fa885e44 usb: gadget: dummy_hcd: fix SuperSpeed ep0 maxpacket
    5d7fe43a2e7bc bpf: Use memmove() to store bytes in an xdp_buff
    abf9b830f5f65 bpf: Use memmove() to store bytes in an skb
    cedda0bbb0635 bpf: Follow the head if an skb is written from a slice
    8c022f3cb5996 bpf: Unclone skb head on bpf_dynptr_write to skb metadata
    1bcbe066d9cb6 bpf, cpumap: Hold the device of frames in the queue
    8b460e65da1f6 bpf: Use the socket of a sk_lookup test run under RCU
    2683f3c47788f bpf: Craft non-linear skbs in BPF_PROG_TEST_RUN
    d17ce595e520d bpf: Reorder bpf_prog_test_run_skb initialization
    b55f34d02db31 bpf: Refactor cleanup of bpf_prog_test_run_skb
    bdcf213ad29d2 bpf: Keep the symbols of a program until it has ended
    782fa09837c27 bpf: Don't let an extension reach further into the context than its target
    d84e9f00117e3 bpf: Don't take a program with a target program for an iterator
    23b3429da6f29 netfilter: nft_compat: restrict raw table targets/matches
    1f0e91f32074c selftests: netfilter: fix return value in zone subtest
    c711be46cea5f netfilter: conntrack: fix unlikely UaF in gc worker
    3dfa970a48dfd power: supply: qcom_battmgr: report full batteries
    853a527783544 bpf: Don't take an extension for a writable raw tracepoint program
    1b79f322cbfb5 bpf: Don't take an extension for an iterator program
    ad08e9c9ba009 bpf: Don't bind a program to a netdev that goes away
    87c3268b4acac bpf: Fix stale offload->prog pointer after realloc
    696b05fe53976 bpf: Bound the nesting that the BTF show code follows
    28051395df6e8 bpf: Clear sk_refcnt of a clone before its storage is linked
    f59018897a06e bpf: Update the SRH state if End.B6 fails late
    f10499d76b49e bpf: Pull the inner header for End.DT6 in End.BPF
    07f91c34a284d bpf: Validate the SRH which End.DT6 uncovers in End.BPF
    fd3e7631fb502 bpf: Read the probe of a perf event under event_mutex
    b97bee37e8f90 bpf: Don't let bpf_skb_adjust_room() use up the MSS
    e8f086522d6ef bpf: Make bpf_skb_adjust_room metadata-safe
    a32157be3582a net: Helper to move packet data and metadata after skb_push/pull
    5cea952976eb9 bpf: Look at all 64 bits of a BPF_JSET mask on 32-bit
    40b788f482d3d bpf: Reject sleepable programs for task_vma iterator
    42a02f01ec4fb bpf: Use the frame mem type in devmap egress XDP
    6f964e0d38856 power: supply: qcom_battmgr: report the USB type from USB_ADAP_TYPE
    7c5276e386831 bpf: Fix verifier WARN on narrow read of bpf_tcp_sock u64 fields
    35ff5465c8b1f perf evsel: Mark the event as supported when retrying an open
    400874c97fbf5 ALSA: jack: Protect the index scan against control removal
    9bb4ed70f1319 bpf: Don't echo user-supplied map info fields back to userspace
    d14cc43ec79dc gre: keep the UDP tunnel GSO type when completing GRO
    53b21a0495043 ptp: qoriq: fix support for PTP_EXTTS_REQUEST2 ioctl
    efd7eeb6355e2 net: enetc: fix support for PTP_EXTTS_REQUEST2 ioctl
    242bbcb7226a4 dpaa2-ptp: fix support for PTP_EXTTS_REQUEST2 ioctl
    e9aa0aeb461fc dpll: zl3073x: reject output frequencies with too small divisor
    4f7a9603323bb dpll: zl3073x: reject inexact frequencies for N-divided outputs
    c5b32d84e5651 dpll: zl3073x: clean up esync get/set and use zl3073x_out_is_ndiv()
    260099dd200c2 dpll: zl3073x: do not offer 0 Hz as a supported pin frequency
    ba8f32d207c63 dpll: zl3073x: Include current frequency in supported frequencies list
    669e81303726d dpll: zl3073x: Add output pin frequency helper
    a534954f3aa3b calipso: update payload_len when removing the CALIPSO option
    e2112d9c3d12c ASoC: codecs: sta350: Fix definition of Ch2 and Ch3 Volume Bypass controls
    4cf2655d78158 ASoC: codecs: sta32x: Fix definition of Ch2 and Ch3 Volume Bypass controls
    bc8293ba99d37 ASoC: codecs: tlv320adc3xxx: Fix definition of AGC Target Level control
    832852b17264f ASoC: codecs: da732x: Fix definition of ADC2 EQ Overall Volume control
    e9bb3295cf211 bpf: Claim the per-CPU send_signal irq_work before filling it
    36b155b82ea62 ARC: Strip libgcc debug information when generating BTF
    53e6ca355cbce btrfs: update the inode item when removing a free space inode
    0bc898a1266f6 btrfs: drop the extent maps of the written part of a failed ordered extent
    ab25c8457d9b8 ALSA: 6fire: take stream_mutex in the Digital Thru control
    08bfbfbec0b90 platform: cznic: turris-omnia-mcu: stop button emulation producers
    e892f7cabe193 usbnet: fix smp_processor_id() use in preemptible context
    99bc6cc6d3a58 net: phy: qcom: at803x: Apply IPQ5018 analog settings at probe
    6d76d153afa3a ima: reject a kexec buffer whose declared size exceeds the buffer
    775212272dad4 blk-mq: share one tags_srcu instance across all tag sets
    cacccf9f34eb6 blk-iocost: account zone append completions in latency stats
    9d0863066ae35 blk-iocost: charge zone appends as writes
    6c433ce9cf2a5 ALSA: hda/realtek: Fix hiss/crackle on Lenovo Xiaoxin 14 GT (17aa:3912)
    6ad001c236b22 ALSA: hda/realtek: ALC269 fixup for Yoga/Legion Mic noise
    f174faf1b5c69 ALSA: hda/realtek:ALC269 fixup for Yoga Pro 7 15ASH11 mic mute LED
    74fd30f5f505c ALSA: hda/realtek: ALC269 fixup for Lenovo Yoga Pro 7 15ASH111 audio
    aac8b82fce80d selftests/bpf: Fix spelling mistakes in descr literal strings
    e54e700f4f992 bpftool: Fix inverted tracefs validation when scanning /proc/mounts
    f89a7d6c0987f selftests/bpf: Expect at least one kprobe miss in missed/perf_kprobe
    d9ffb672e594e drm/appletbdrm: Fix incorrect error message on encoder attach failure
    59f2123cc2988 fuse: validate folio state before pipe_buf_try_steal() in fuse_try_move_folio()
    db45a3a181971 HID: wacom: fix wacom_intuos_irq NULL pen_input deref
    f0fe24c400d36 HID: logitech-hidpp: cancel reset_hi_res_work on probe failure
    678220ea65f8e HID: magicmouse: fix null pointer dereference in magicmouse_event()
    5b218a2868b0a selftests/bpf: Record only the test ICMP echo in tc8 of tc_netkit_scrub
    70d4219b6e800 ALSA: vmaster: Protect follower lookup and setup
    f3e554d60c559 drm/appletbdrm: Add suspend and resume support
    72e73789e67e2 selftests/bpf: Unmount the bpffs that cgroup_hierarchical_stats mounted
    62e9aa5f739ef selftests/bpf: Keep the bpffs of cgroup_hierarchical_stats private
    6ffb51acac06a tcp: use the echoed source route in cookie_v4_check()
    20627c3993c04 net: use the full socket in sk_mc_loop()
    f069745ffcea6 ipv4: use RCU protection in inet_netconf_get_devconf()
    7614b447835aa bnx2x: fix header length calculation for encapsulated TSO
    96a0ef3a22d87 dax/bus: Return errors for invalid mapping targets
    873d9648f44c1 net: usb: lan78xx: reject invalid EEPROM write requests
    8366ca908e5f2 macsec: prevent AES-GCM nonce reuse after packet number wrap
    120ccbbc27889 bpf: Prevent task work context reuse while irq_work is busy
    fd91c41b1d4ab bpf: Fix NULL task dereference in task work cancellation
    1c1532903ef70 bpf: Migrate bpf_task_work to kmalloc_nolock
    f74f20e39f58c selftests/bpf: Skip expected_msgs subtests when stdout is not saved
    e7a9a4b4ec754 selftests/bpf: Fix prog_tests framework subtest count checks
    fbda665bae71c ublk: use global index for reported zones
    ebeab9a8e9cf7 block: introduce disk_report_zone()
    9a0b6a1eb55e3 block: cleanup blkdev_report_zones()
    fdcea645b8e1e ublk: allow a NULL io->cmd in the cancel callback
    b0802546b297a tracing: Print a signed histogram key as signed
    ea3bf68cfa530 net/smc: hold a reference on net_device returned by pnet_find_base_ndev()
    261f8d4d69f66 f2fs: quota: fix quota flush failure during filesystem freeze
    14672df2ce85d tracing: Avoid BTF lookup in atomic context
    50fb7d870f616 tracing: Clamp the printed end of a histogram bucket at U64_MAX
    549fc4b313398 tracing: Only report the stacktrace modifier on a real field
    8816f4f94353d tracing: Print the bucket size as unsigned
    6aa1e608a433d ASoC: mediatek: mt8195: Fix ETDM probe error handling
    af1fa13b02d4b ASoC: mediatek: mt8195: Fix HDMI TX startup error handling
    2866fdd12f51a ASoC: mediatek: mt8195: Fix ETDM startup error handling
    9c3b4057025ad ASoC: mediatek: mt8195: Fix ETDM MCLK error handling
    da37bd034a40f ASoC: mediatek: mt8195: Propagate IRQ lookup errors
    ecc7ded1d1891 ASoC: mediatek: mt8195: Fix runtime resume error handling
    523824cf4845e ASoC: mediatek: mt8195: Check paired MEMIF clock enable in FE trigger
    d07510bdbee50 ASoC: mediatek: mt8195: Fix FE startup error handling
    a62ee53dc4b7a ASoC: mediatek: mt8195: Fix paired memif clock error handling
    9f7744030cedc ASoC: mediatek: mt8195: Fix main clock error handling
    5d36fc1267200 ASoC: mediatek: mt8195: Fix timing system clock error handling
    a22e935d5968f ASoC: mediatek: mt8195: Fix register access clock error handling
    bf2df219cd4a6 ASoC: mediatek: mt8195: Fix tuner clock error handling
    17accff4643f6 ASoC: soc-component: Fix return type of snd_soc_pcm_component_pointer()
    bbf3d3ba05cde ASoC: soc-ac97: Fix error handling in snd_soc_new_ac97_component()
    64c356ed3a1e0 ASoC: soc-card-test: Check return value of kunit_device_register()
    71173385217f6 ASoC: soc-topology-test: Check return value of kunit_device_register()
    5eaf5eb778687 ASoC: ops: Fix return value in snd_soc_limit_volume()
    6823ae1d4b9f6 ASoC: soc-link: Correct stream stop operations in snd_soc_link_trigger
    b219f0f4b358a spi: tegra114: initialize native chip selects inactive
    12d1868ed69b9 ASoC: rockchip: fix device node reference leak in rk3288_hdmi_analog
    3b4556b34c4af ASoC: rockchip: rk3288_hdmi_analog: Use dev_err_probe() for error handling
    765973a7d4612 ASoC: rockchip: rk3288_hdmi_analog: Drop redundant probe error messages
    449ec193ed4a1 selftests: keep the build status from wrapping to success
    fa8001dc688f5 ASoC: qcom: sdm845: Disable the quaternary MI2S bit clock on shutdown
    c9dbf25dda2e9 ASoC: qcom: sdm845: set quaternary MI2S codec DAI to I2S format
    4c66925b1e410 ASoC: Intel: avs: Prevent module info underflow
    bd9c50bbff03c ASoC: Intel: avs: Unprepare a stream when recovery occurs
    46d517e31185b RDMA/irdma: Fix FRWR IRDMAQPSQ_PBLADDR field population
    e217a699b7480 IB/rdmavt: Fix error unwind path for qp_priv_init() in rvt_create_qp()
    78de749da3277 kselftest/arm64: signal: copy each test binary only once
    c22808d874424 selftests/bpf: Accept unnamed dma-bufs in the dmabuf_iter default test
    6939ffcfdf93d ALSA: core: Serialize snd_refcount put and sync
    c10dd52a94ce9 selftests/bpf: Create the vxlan devices of test_tunnel with their MAC
    e0a0d15d5511a vdso/vsyscall: Keep the CLOCK_AUX base scaled
    d6c8300ba97f7 vdso/math64: Add and use __iter_div64_u64_rem()
    541714883c5da selftests/ftrace: Avoid unlink error on first run
    5e665d0573310 ASoC: rt5645: Shut down the button timer on removal
    c3f947ff18149 ext4: fix orig_mlen initialization in ext4_map_blocks()
    fe6cd7c3d9698 RDMA/rxe: bound the WQE opcode before indexing rxe_wr_opcode_info[]
    93966f15a4e3d RDMA/rxe: Fix out-of-range unsigned-to-signed conversion for RDMA message in 2GiB size
    3e582711768f8 RDMA/rxe: Hold netdev reference for transmit skbs
    01e79cab51d9a RDMA/rxe: validate inline sge_offset in finish_packet() before indexing inline_data[]
    93e6c552dc3cf RDMA/rxe: bound the ODP page index against the umem in rxe_check_pagefault()
    82db6c71c0a83 RDMA/rxe: reject IB_WR_REG_MR from user QPs in rxe_reg_fast_mr()
    3990e21523c0f RDMA/rxe: refuse to destroy a QP with type 2 MWs still bound
    2edf2a5f293fb spi: omap2-mcspi: handle DMA setup failures
    91e386a2ec015 block: take the inode lock for buffered write fallback
    fb94ff4712485 block: reject NOWAIT buffered write fallback
    2ff78a82f6702 ata: ahci: preserve preset port masks
    7d8afac865e73 ALSA: pcm: Add refcount for races between drain and unlink
    1842d0f045ca1 ALSA: Add simple refcount helper functions
    db0f2eaf7ab11 irqchip/mips-gic: Transfer interrupt mask state across clusters
    e29e24e7b462a irqchip/mips-gic: Fix recursive acquisition of gic_lock in gic_set_affinity()
    3b90f38c71712 irqchip/mips-gic: Fix unbalanced cm_core_lock in for_each_online_cpu_gic()
    a2b4a9abf95ee irqchip/gic: Fix UBSAN shift-out-of-bounds in GIC helpers
    f3441cd4f4430 irqchip/gic-v3: Don't register a redistributor that was never counted
    97ccaec324556 irqchip/gic-v3-its: Don't free the tables of an enabled ITS
    b873848ad9be1 irqchip/gic-v3-its: Don't free a vPE table shared with another ITS
    7b4db4e0be93c irqchip/riscv-imsic: Reject overlapping group index fields
    e507fa5f89bd3 irqchip/gic-v3-its: Clear vpt_page after freeing the pending table
    4105ee3a566f5 rxrpc: Fix sendmsg length
    0b8fdacc66399 rxrpc: Fix aborting in rxperf test server
    2e3faf38fb044 rxrpc: Fix rxperf test rxgk key kvno to be 0
    5c4b190040bda rxrpc: Revert "rxrpc: rxperf: Fix missing decoding of terminal magic cookie"
    12051a732553b IB/IPoIB: Cancel normal flush work on device stop
    bdd3535781fb0 veth: clear rx queue hint in veth_xmit
    808aac240cc11 selftests/bpf: Expect at least one tp_recursion miss in missed
    e42c4cdfa34ee selftests/bpf: Report a failure to register the session key in test_progs
    10ddaa35540c6 selftests/bpf: Use its own netns in flow_dissector_skb_less_direct_attach
    630b8e6fab944 ata: libata-core: Fix NO_FUA quirks shadowed by earlier quirk entries
    f7f86b1ba18fb ata: libata-core: Quirk INTEL SSDSC2KG480G8 max_sectors
    61b246ae4f989 ata: libata: Add ATA_QUIRK_MAX_SEC and convert all device quirks
    29368b06810e1 ata: libata-core: Quirk DELLBOSS VD max_sectors
    02348f13ff6fb ata: libata: Move quirk flags to their own enum
    7153cf2240d33 net: axienet: free outstanding TX buffers in axienet_dma_bd_release()
    f95c9a9f7a8e3 ata: libahci: re-enable FBS after error handling on a port multiplier
    1b66cf2fc9106 dt-bindings: vendor-prefixes: add Ambarella
    a6c48a60951c6 spmi: pmic-arb: return 0 in spmi_pmic_arb_register_buses() on success
    08d8029c0b925 scsi: hisi_sas: Fix spinup failure for SAS SSP devices in Active_Wait state
    4ea72545e85ac scsi: core: Prepare for using combined sense codes
    04a8c18bd2635 scsi: core: Rename sense field of struct scsi_failure
    ff3423f59865f scsi: core: Define all additional sense codes and their qualifiers
    923c7d611ec05 scsi: scsi_debug: move ASC and ASCQ definitions to scsi_proto.h
    50780a3438e78 scsi: hisi_sas: Fix incorrect delay values from magic-number cleanup
    ed71b1f4cc382 scsi: libsas: Fix out-of-bounds memcpy() in sas_ssp_task_response()
    1dc45cbdc9324 iommufd: Keep reserved IOVA ranges when a replace within one IOAS fails
    c96bf67bf966d selftests/nolibc: use the configured kernel header directory
    0a2d65e0341f1 selftests/nolibc: scope custom flags to the nolibc-test target
    16e304db1a27d net/mlx5e: use skb_share_check() in the loopback selftest hook
    9555a385062aa net: stmmac: selftests: use skb_share_check() in the loopback receive hook
    6b8ca3fd18761 net: selftests: use skb_share_check() in the loopback receive hook
    7443b7fd2b87b clocksource/drivers/timer-ti-dm: Handle runtime resume failure
    ccbd562e6d075 Bluetooth: hci_sync: scan unfiltered for host-resolved RPAs
    b3cef7846feab Bluetooth: MSFT: Serialize handle map cleanup with event processing
    6afefe79ca1e2 Bluetooth: btintel: Zero version data before parsing TLVs
    5bcc6b1684412 Bluetooth: btintel: propagate version TLV parsing errors
    4c013e768fc8f Bluetooth: hci_sync: Protect IRK identity reads with RCU
    fa8d9844e4071 Bluetooth: btmtk: fix skb double free on ISO padding failure
    ebbddce5db339 Bluetooth: 6lowpan: Drain RCU readers on registration failure
    9b5539d669d33 Bluetooth: msft: Lock failed probe cleanup against feature readers
    98419431012ac Bluetooth: MGMT: Reject quality report requests during unregister
    d7a90e3122b46 Bluetooth: ISO: Hold the listener during disconnect notification
    b782fe3f409ea Bluetooth: hci_sync: Serialize devcoredump reset during device open
    5d136e6db3c67 Bluetooth: hci_core: Keep RCU protection through LTK filtering
    d156f2059f09f Bluetooth: Add missing newline to bt_dev_{err,warn}_ratelimited()
    79fce23a5d499 Bluetooth: 6LoWPAN: Use RCU-safe device list removal
    a79b93580fbb6 Bluetooth: MGMT: Fix leaking instance on Add Extended Advertising Parameters
    db72993eaecd6 Bluetooth: MGMT: Fix pending state of instances added without HCI traffic
    ba8b18013fa3f Bluetooth: HCI: Fix tracking of instances sharing handle 0x00
    ef8198c1c9241 Bluetooth: MGMT: Fix advertising instances with Global Advertising
    0f1aacdb983f8 Bluetooth: hci_sync: fix mesh adv timeout units
    ce982d4892f2b Bluetooth: btusb: Preserve event and ACL packet ordering
    bd64e59d38716 Bluetooth: btusb: Make btusb_recv_{event,acl}() take struct hci_dev *
    1843c3012241e Bluetooth: btmtk: Improve BT firmware logging
    098fe3420dca6 Bluetooth: btmtk: Validate the firmware layout before parsing it
    f63c53051746b Bluetooth: L2CAP: hold chan in l2cap_ecred_conn_rsp()
    66277d19c2f84 Bluetooth: L2CAP: hold l2cap_conn::lock in l2cap_connect_cfm()
    831297d31073d Bluetooth: L2CAP: take chan->lock for l2cap_chan_add/ready/del
    294a42b2988f0 Bluetooth: btmtksdio: Pass the hardware device id to mt79xx_setup()
    7a12adf4b9f1f Bluetooth: btmtksdio: Remove redundant firmware filename override
    e7828f3e7722d PCI: Fix out-of-bounds MMIO read in nvme_disable_and_flr()
    c893c34effc55 ARM: 9519/1: dma-mapping: Fix wrong free function in __iommu_alloc_simple() error path
    8fcf11e461824 ARM: 9492/1: alignment: fix LSR #32 and ASR #32 offset decoding
    21f9c3af81cc8 ARM: 9486/1: set !LPAE MAX_PHYSMEM_BITS to 32 and remove supersection mappings
    0151502df7e31 rpmsg: virtio: fix error handling in TX buffer wait
    bdedc108d6f2c rpmsg: virtio: EPOLLOUT support
    10b93d232cc1e rpmsg: mtk: release channel OF node on device teardown
    08dfab05704ff ASoC: codecs: wm8510: Fix definition of ADC Inversion Switch control
    dd69d5d694e1a ASoC: codecs: wm8750: Fix definition of ALC Capture NG Type control
    517f48624e1f3 ASoC: codecs: wm5100: Fix definition of EQ3 Band 1 Volume control
    02ed8afd50c95 ASoC: codecs: wm8737: Fix definition of zero cross switches
    f6bf1d04af4e6 ASoC: codecs: wm_hubs: Fix definition of MIXINR to MIXOUTR volume control
    98ab56075f216 ASoC: codecs: wm8955: Fix definition of Treble Cutoff control
    fca41031943e1 ASoC: codecs: wm8994: Fix definition of WM8958 noise gate hold time controls
    2775ae854187c ASoC: codecs: wm8985: Fix definition of ADC 128x Oversampling control
    82d2c49e0c46d ASoC: codecs: wm8983: Fix definition of ADC 128x Oversampling control
    40f90f962ac41 ASoC: codecs: wm8991: Fix definition of LOMIX AINLMUX Bypass Volume control
    dd4d9b6c7c5c8 ASoC: codecs: wm8991: Fix definition of right input PGA controls
    45a5382cf2319 ASoC: codecs: wm8990: Fix definition of LOMIX AINLMUX Bypass Volume control
    a7942aaf5b224 ASoC: codecs: wm8990: Fix definition of right input PGA controls
    5fe27b52ff2bb serial: pmac_zilog: report received breaks
    03f0756b456f0 serial: ma35d1: Do not force-enable an unselected console
    4b0168b4b6cc4 platform/x86: hp-bioscfg: fix oops on short integer attribute buffer
    6233e92e97b8e platform/x86: hp-bioscfg: validate SPM state returned by firmware
    7c192e2dd4c65 platform/x86: hp-bioscfg: fix off-by-one in password length check
    43c1f6f436068 ALSA: pcm: Unlink substreams before releasing them
    b87e2a0243977 arm64: rsi: Correct type of realm_config::hash_algo
    89f08b28d5063 wifi: cfg80211: track SSID regardless of country data
    e95811f539877 ipvs: fix buffer overflow when sending sync messages
    d67f0276e3861 wifi: iwlwifi: mld: include VI packets in low latency detection
    d920ca61fb274 wifi: iwlwifi: mvm: fix the VHT MCS sent to a v1 firmware
    0fd759f3f3aac wifi: iwlwifi: mvm: move rate conversions to utils.c
    d3219258fc90c module: Fix uninitialized count read of unloaded taint tracking record
    665a870b04be4 mm/slab: Mark the kmem_buckets_create() context as a Context: section
    27ab7ac834639 thermal/drivers/rzg3e: Propagate reset assertion failure from suspend
    0037f91f258d3 thermal: ti-soc-thermal: Fix the return value in ti_bandgap_get_sensor_data() kernel-doc
    e5818b383ea78 tools/thermal/tmon: Fix string truncation warning in optarg copy
    77e55f779c814 thermal/drivers/sprd: validate the sensor id from the device tree
    dd8f1fba35fc7 ALSA: usb-audio: Use fixed control index for us16x08 mixer elements
    7d67530f3bf01 ALSA: vmaster: Serialize hook registration with control callbacks
    94ad38325af95 ALSA: line6: Use kzalloc() for PCM buffer allocation
    8b28ac0d33f65 ALSA: pcm: Protect delay DMA sync in forward and rewind, too
    44bd38164511f ALSA: jack: Fix kctl free at error in snd_jack_kctl_new()
    9cdd239234156 ALSA: pcm: Fix driver_tstamp value reporting
    80622c398d0e3 watchdog/perf: one digit too short in the raw event config copy
    650edd2cb08a1 kcov: report spurious PCs in the interrupt selftest
    7acea8ab74dd5 resource, kunit: stop selecting GET_FREE_REGION
    784bafa48e475 ocfs2: validate chunk and block counts of the local quota file
    bb38748e1c1c7 ocfs2: fix possible deadlock between nfs_sync_rwlock and fs_reclaim
    5bc277c89570e ocfs2: retain all security xattrs during inode creation
    a850a995549c5 lib: validate in-memory LZ4 chunk length
    85224decd4e07 scsi: scsi_debug: Fix a locking bug in resp_write_same()
    6a8a2e45db5f5 spi: meson-spicc: fix invalid DMA unmap on mapping failure
    1acfa01d02823 ASoC: codecs: wcd937x: request watchdog IRQs without devm
    407fe90e36446 ASoC: mediatek: mt8365: Fix out-of-bounds read in get_iir_coef()
    82b9d578beb1b spi: axi-spi-engine: fix stale SYNC IRQ pending in trigger_enable
    b68cb3650ceb8 spi: axi-spi-engine: fix stale SYNC IRQ pending
    644486c748a33 perf symbol: Add missing symsrc__destroy() for libbfd
    ed2b3582f895e perf symbol: Fix symbol loading from libbfd
    3240613f87188 spi: spi-qpic-snand: skip BBM copy on regular raw reads
    54149a5e01a6f sh: sh7785lcr: Register the PCA9564 controller as I2C bus 0
    5024b7e7ed0b5 ASoC: atmel-i2s: use optional API for gclk
    def6abf370b26 ASoC: atmel-i2s: use optional API for muxclk
    44d5fe2e58664 ASoC: atmel-i2s: fix MCK generator error handling
    fb450f6778e0d ASoC: renesas: msiof: Fix msiof_close() being skipped on rollback
    40dcc5d8e364a ASoC: intel: atom: Fix .shutdown() being skipped on rollback
    942f09902409f ASoC: Intel: atom: Use scoped_guard() for scoped locking
    fe66fe3fb4a67 ASoC: intel: atom: Use __free(kfree) for stream pointer
    ae6e860263553 ASoC: imx-pcm-rpmsg: Fix imx_rpmsg_pcm_close() being skipped on rollback
    8f29cb11b0c6c ASoC: atmel: atmel-pcm-pdc: Fix atmel_pcm_close() being skipped on rollback
    cdda1e7c482bd ASoC: amd: yc: Fix acp6x_pdm_dma_close() being skipped on rollback
    6c44e04ec975d ASoC: amd: vangogh: Fix acp5x_dma_close() being skipped on rollback
    3676a9b87c9a1 ASoC: amd: renoir: Fix acp_pdm_dma_close() being skipped on rollback
    6d3c19fa7142b ASoC: amd: raven: Fix acp3x_dma_close() being skipped on rollback
    b83968d79368b ASoC: amd: ps: Fix acp63_sdw_dma_close() being skipped on rollback
    efd576d38ce31 ASoC: amd: ps: Fix acp63_pdm_dma_close() being skipped on rollback
    ccb968278243e ASoC: amd: acp: Fix .close() being skipped on rollback
    24b0c77023762 firmware: cs_dsp: clear dsp->running on the cs_dsp_run() error path
    c2b4c37bd9862 nvme: pass partition flags to passthrough checks
    78d983a6a2dbe nvmet-auth: reject undersized AUTH_SEND payloads
    01b4359d57b76 nvmet-fc: don't drop the last assoc reference in nvmet_fc_delete_ctrl()
    8f09ff41154f9 hisi_acc_vfio_pci: fix NULL dereference in reset_prepare on PF passthrough
    da2a8b40d56ab nvme-tcp: store and use the caller's network namespace
    0b29bb6b74587 s390/uprobes: Fix off-by-one bug in emulated PER handling
    54f97f09f7871 s390/ptrace: Preserve ILC when updating system call number
    221b43dbcecef clk: qcom: rcg2: Clear force enable after rate failure
    a287dfc810a48 clk: qcom: rcg2: Propagate force-enable status errors
    ed17596ad7d14 clk: qcom: rcg2: Initialize shared floor clock state
    52b8b5f0293fa clk: qcom: mmcc-msm8960: Configure PLL15 only on APQ8064
    84fff844e78b0 clk: qcom: mmcc-sdm660: Fix MDSS AHB clock HWCG register offset
    39fcc61c67d95 clk: qcom: mmcc-msm8996: Fix FD AHB clock register offset
    fb920c29df2a3 clk: qcom: gcc-ipq5424: Fix TME reset register offsets
    e94553cbb243b clk: qcom: gcc-x1e80100: Don't poll the status bit of GCC_USB4_n_SYS_CLK
    e9c72f3973497 clk: qcom: gcc-glymur: Use clk_regmap_phy_mux_ops for GCC UFS muxes
    82bf5994d9ffc clk: qcom: rpmhcc: Add LNBB clocks support for Glymur
    849b3f2c2f27c clk: qcom: rpmh: Update the clock suffix for Glymur
    1abef0d349d39 bus: arm-cci: Drop cci-control-port node reference in __cci_ace_get_port()
    fce92b38a4648 bus: arm-cci: Drop CPU node reference in cci_ace_init_ports()
    f6cf4fb34c6d2 char: scx200_gpio: check cdev_add() return value
    d7ef614745544 tools: hv: remove unused rte_smp_mb()
    0888e4e235f28 thermal/drivers/ti-soc-thermal: Cancel pending alert work on remove
    2f7014d80e238 thermal/drivers/qcom-spmi-temp-alarm: Fix temp_map indexing
    1ed1e9122a1e2 perf test attr: Source setup_python.sh instead of calling python
    45b3c79f58c0c comedi: pcmuio: validate the IRQs supplied by userspace
    d5b7d90566b9d comedi: pcmmio: validate the IRQ supplied by userspace
    42a5d34f9c99b comedi: dmm32at: validate the IRQ supplied by userspace
    78d5a00032324 comedi: dt2814: validate the IRQ supplied by userspace
    b8f58c5ee4f98 comedi: ni_atmio16d: validate the IRQ supplied by userspace
    eecf84a024bde comedi: comedi_parport: validate the IRQ supplied by userspace
    a05ca3ecf125d net: alacritech: fix dma_free_coherent() in error path
    7b05d9d752cc0 fs/ntfs3: do not mark frame pages uptodate on read error
    587996f1a7799 fs/ntfs3: remove ntfs_bio_pages and use page cache for compressed I/O
    200d521a7cda8 ntfs: Do not kmap pages used for reading from disk
    058b6016bea22 serial: max310x: don't transmit while an RS485 reconfigure is pending
    3ad07bc75f9ce serial: max310x: drive RTS in software when hardware delays are too short
    d85b1a2fa0963 serial: max310x: support active-low RTS on the hardware path
    4a1c4412811bd serial: max310x: register GPIO controller before adding UART ports
    7b05bd803843b serial: max310x: don't power down the port mid-transmission on close
    2bd96d723d80c serial: max310x: fix RS485 delays being programmed as bit-times
    e653bf1991e6c serial: max310x: centralize the RS485 transceiver programming
    8af805d960c38 serial: max310x: fix breaks not reaching the wire in RS485 mode
    06500b0368d16 serial: max310x: don't clobber the TX break bit in set_termios
    0d4ecd52d0c05 tcp_cubic: fix divide by zero and endless loop on bad module params
    c581da77a43fe tcp_hybla: fix divide by zero on rtt0 == 0
    074634fdd1710 tcp_bic: fix divide by zero on max_increment == 0
    dfd8c148960bd wifi: mwifiex: append hotfix number to firmware version string
    bca79652d60c1 wifi: mac80211: reserve MME tailroom for protected beacons
    23469e66ec5d8 wifi: mac80211: fix encryption tailroom
    1d91c20117db9 RDMA/efa: Fix race between admin command timeout and completion
    c7c14408aa2eb RDMA/siw: Enforce IB_ACCESS_REMOTE_READ for read responses
    ed48def536482 clocksource/drivers/timer-mediatek: Fix random crash at boot
    c11f8bd2812c2 calipso: hash the cache key, not the option start, in calipso_cache_add()
    54e6045420892 PCI: qcom: Honor IOMMU provider's #iommu-cells in qcom_pcie_config_sid_1_9_0()
    d34c692c6449f ALSA: pcm: Protect delay DMA sync against concurrent HW_FREE
    48f7120813e85 ALSA: rawmidi: Drain input work before freeing the runtime
    99fab1d5268d5 fbdev: gxt4500: Release WC setup on probe failure
    3933c18b616ac platform/x86/amd/pmc: clear devm-managed pointers on remove to prevent stale reuse
    379403b11c73e platform/olpc: Reserve space for a string terminator
    e8b4ada59ec10 platform/x86: intel_telemetry: initialize default trace verbosity
    bd7b3773071ff platform/x86/intel: power-domains: Handle failed init in tpmi_get_linux_die_id()
    1d2a053e42c5b platform/x86: msi-ec: Report valid charge thresholds when unset
    12efe4120db73 platform/x86: asus-wmi: validate custom fan curves on enable
    b22a1c0736b66 ALSA: hda: intel: Don't free card in the probe work
    5aeea1f3fadf4 ALSA: jack: Remove debugfs before freeing unregistered jacks
    83f7f8cd10274 mm/hmm/test: reject overflowing page counts
    826266ef1b36f selftests/cgroup: ignore memory.reclaim -EAGAIN for zswap writeback test
    c7fc132684dca selftests/damon: stop kdamond on error exits of no-op commit test
    7d7b7879806ee wifi: ath12k: avoid IDR mutation during vif mgmt TX cleanup
    625d9331e29c1 wifi: ath11k: avoid IDR mutation during vif mgmt TX cleanup
    ed5b7f9c590e4 wifi: ath11k: avoid IDR mutation during pending mgmt TX cleanup
    3cedb304ed2ed wifi: ath10k: avoid IDR mutation during TX cleanup
    a4ba5c278bc81 rcutorture: Fix divide-by-zero with fwd_progress_div=1
    2900523c09f02 ASoC: codecs: wcd939x: read the SoundWire port switches per channel
    9d3841a6dfb8f ASoC: codecs: rt5659: propagate GPIO errors
    d2e536d08fd0f accel/rocket: Don't tear down the scheduler when drm_sched_init() fails
    8605d0d3cf5e2 nfs: set gencount on protocol-specific remove
    02e687e87fcb8 mtd: rawnand: pl353: fix clk reference leak in pl35x_nfc_setup_interface()
    44d3dd983d863 power: supply: generic-adc-battery: Propagate charged GPIO errors
    85199d1781007 btrfs: defrag: fix check to see if next extent can be defragged too
    8a38209f9ebe9 btrfs: fix lost error return value in btrfs_alloc_logged_file_extent()
    d6bd520864fa9 btrfs: qgroup: fix swapped blocks existence check when tracing after COW
    2b22bdc3b58e8 btrfs: qgroup: do not treat "ret > 0" as error when deleting a qgroup
    a9a3e8ff00451 btrfs: fix off-by-one end offset check in report_setget_bounds()
    9a0e294219ea0 btrfs: fix incomplete iteration over fs state when logging messages
    7991bce9412a4 btrfs: zoned: fix double list add in btrfs_load_block_group_zone_info
    cbbee43ed8aec btrfs: fix dangling nodes in tree-mod-log after error in btrfs_tree_mod_log_insert_root()
    3d348cab6777c btrfs: fix off by one super block end offset calculation when writing super blocks
    8de0d7c6bb7fb btrfs: refactor read_key_bytes() to remove the dest_folio parameter
    3a660bffa0ea6 btrfs: roll back sprout setup after device add failure
    50cc2127419f5 btrfs: update per-profile available estimation
    b896e742df325 btrfs: introduce the device layout aware per-profile available space
    fb2b589520530 btrfs: add extra device item checks at mount
    1b6fa593ed942 block: don't fall back to buffered I/O for atomic writes
    0c7d11a874975 block: honor IOCB_NOWAIT in the block device buffered read path
    a47033754165f block: take i_rwsem for the splice read path
    c67b378879e04 block: take i_rwsem for the direct I/O write fallback
    8db57def7e072 block: only use REQ_FUA for direct writes if the device supports it
    8ec5739d22ce5 block: skip redundant flush for O_DSYNC direct writes
    f2ee24d9e70b2 block: use iomap_dirty_folio for block devices
    d3cc8ebc0470d drm/rockchip: dw_hdmi_qp: Cancel pending HPD work on suspend
    0259bf47f8f78 drm/rockchip: dw_hdmi_qp: Fix invalid drvdata access in PM ops
    1738286ab4626 drm/rockchip: dw_hdmi_qp: remove now-redundant call to drm_connector_attach_encoder()
    d541e42c50ea5 ACPI: PCI: pci_link: clear driver_data before free
    cbf54159afd82 drm/panfrost: Explicitly enable MMU interrupts at device init
    c29206e976952 ALSA: control_led: Fix deadlock between sysfs writes and card disconnect
    85929a639563b ALSA: control: Relax __free() variable declarations
    82aad540ebb21 dm-snapshot: make the chunk list sorted by the chunk number
    9074170760150 bpftool: Fix out-of-bounds read in kprobe_multi link info dump
    0832b7d3e7ebd RDMA/mlx5: Cancel software CQ notifications before teardown
    dbe04feb96913 RDMA/mlx5: Cancel deferred page-fault EQ work before teardown
    f47d870f64cef ALSA: virtio: reset I/O message fill level on prepare
    f778841f396c3 ALSA: timer: Pin the module for userspace timer controllers
    b744c55801957 seq_buf: Do not print an empty line from an overflowed seq_buf_do_printk()
    127a1920a8c04 seq_buf: Export seq_buf_putmem_hex() and add KUnit tests
    a6c13f7bd221e mailbox: qcom-ipcc: remove stray disable_irq_wake() call
    69c7cba0db4ef mailbox: arm_mhuv2: time out if the receiver never comes up
    22d5f3b1205df mailbox: ti-msgmgr: Read exact number of trailing message bytes
    0fc2d7c70451e mailbox: arm_mhu_db: Remove redundant mbox_controller_unregister() on probe failure
    9fc5d07d69e94 mailbox: qcom-ipcc: Remove redundant mbox_controller_unregister() on probe failure
    711c60e324c34 mailbox: Remove redundant dev_err()/dev_err_probe()
    6e76b5ad75e38 mailbox: pcc: Free the channel before unmapping the shared memory
    a438bbc58ff6f xhci: dbc: lock the minor IDR on registration failure
    cf630e7001fbb bpf, riscv: Fix stack-passed arguments for indirect trampolines
    8f4e36e954a20 kbuild: Mark the initcall ordering recipe as recursive
    b2edc050fc202 erofs: fix xattrs handling when metadata compression is used
    f2e7723a7dcd1 bpf, arm64: Fix racy plt target update in bpf_arch_text_poke()
    d898b77e87c25 bpf: test_run: Fix false -EBADMSG after skb leaves CHECKSUM_COMPLETE
    90e1abd5126f3 ALSA: hda: Add NULL check for the driver pointer at unsol event work
    60a9a0635837a ALSA: hda: Stop unsol event and jack polling at hda-ext device removal, too
    573fb0067e62c ALSA: hda: Disable unsol event handling at error and shutdown paths
    d4e76b7b6f533 ALSA: hda: Stop unsol events and jack polling before codec unbind
    121b6e09e5c45 fs/resctrl: Ensure default group reports tasks on monitor-only systems
    f11dd55792694 cxl/pci: Update only the Port GPF timeout fields
    7c93f400fc1fe scripts/make_fit: Ignore schema checks when decomposing DTBs
    25a1f37e46162 clang-tools: Import os for broken pipe handling
    7260492978756 kconfig: fix infinite loop in conf_choice() when no choice value is visible
    9f58f4ab6b77c vfio/pci: Drain eventfd RCU callbacks on module exit
    9637501c9394f PCI/P2PDMA: Gate the host bridge whitelist warning on verbose
    d37de0056036e PCI/P2PDMA: Safely terminate ACS redirect lists
    4fea96c997265 PCI/P2PDMA: Do not tear down the allocate attribute on registration failure
    379b283f97e1d PCI/P2PDMA: Separate the mmap() support from the core logic
    1bd2f9626b074 rtc: abx80x: properly handle shared IRQs
    27cba78a95c07 rtc: abx80x: add mutex protection for register writes
    46f9251d8d334 rtc: abx80x: fix error check after i2c_smbus_read in read_alarm()
    040eb678c2af3 nvmem: layouts: onie-tlv: fix device_node reference leak in error path
    e64a7205702fb nvmem: layouts: sl28vpd: fix device_node reference leak in error path
    cdc2eeadb1e2d wifi: mac80211: use link address as TA for non-MLO 4-addr station on MLD AP
    de1d695975b03 wifi: cfg80211: reg: protect regdb pointer with RCU
    c6531269fff2c wifi: mac80211: fix mbssid/rnr allocation in beacon data
    9eab409f531a5 wifi: mac80211: remove redundant null check in ieee80211_assign_beacon()
    2174704bdb070 wifi: mac80211: limit injected HT/VHT MCSes
    f61fad975ced6 wifi: mac80211: init radiotap iter after length checks
    a92ff513c16e7 wifi: mac80211: kill wake_txqs_tasklet on unregistration
    fb4533979c11a wifi: mac80211: mesh: use hlist_add_head_rcu()
    b6f49bc4ac6aa wifi: mac80211: clear fragment cache entry 'is_protected'
    a32ac355e9117 wifi: ath6kl: don't take RTNL in del_virtual_intf
    8ecb0fbe4270f ALSA: hda: intel: Cancel delayed work at shutdown, too
    36e8f5d1d6c0b ASoC: fsl_asrc_m2m: Fix bogus compress task pointer assignments
    42f7d4c17af33 ALSA: line6: Fix potential OOB write in line6_capture_copy()
    fe3d2b198eab9 ALSA: line6: Reject too small max packet sizes
    e756a256e9cd2 ALSA: usb: us16x08: Fix racy accesses of mixer elements
    f754bc46a230c ALSA: usb-audio: Fix data race at mixer_ctl_feature_info()
    f14ae30f09978 ALSA: caiaq: Fix races at MIDI URB and trigger accesses
    fd18d2a84ce9d gpu: buddy: Drop the stale @p line from the gpu_buddy_print() kernel-doc
    47a952e6e2151 x86/PVH: don't truncate initrd address/size
    7398f760c63f5 xen/blkback: Prevent missed completion when draining I/O
    9237058ab59a1 xen/pcifront: Fix PCI device reference leak in AER handling
    76c186aca9268 cpufreq: qcom-cpufreq-hw: fix device node refcount leak in phandle parsing
    2675fef9b3139 nilfs2: reject non-regular inodes in dsync recovery
    9fcf709a691a7 ASoC: mediatek: mt8188: Constrain UL8 FE to its back end's capabilities
    2e79fa780e208 ASoC: mediatek: common: Keep codec references until the card is bound
    94a01e01475e2 crypto: talitos - init tasklets before requesting IRQs
    a789a57faaa92 crypto: talitos - Use platform_get_irq() to retrieve interrupt
    8e363ed105c6c crypto: talitos - use devm_platform_ioremap_resource()
    86469812ac6d4 crypto: talitos - allocate channels with main struct
    b9c2ac146652f crypto: qat - force an edge when re-enabling all VF2PF interrupts
    4acca8f8fb5bd ALSA: hda: Don't free card at probe error in vga_switcheroo handler
    3e18d3ad54d10 ALSA: hda/intel: Move firmware loading into the probe work
    ad9d6e8050ff0 ALSA: hda: Avoid non-operational GPU warning at regular device removal
    9d23ace1496a7 ALSA: hda: Use linked list for jack table
    cc045f5e432e7 ALSA: info: Fix memory leak at card removal
    f9874b6b8d650 ALSA: seq: Fix missing direction and ump_group handling in 32bit compat ioctl
    01e055fb891fc ALSA: core: Add missing barriers for power_ref vs card->shutdown
    4dccd0cf4af55 ALSA: pcmtest: Fix a bogus pointer read in snd_pcmtst_pcm_pointer()
    8f46facf544ea ALSA: usb-audio: Fix invalid UAC2/3 mixer unit matrix evaluation
    04cbe01c327b8 ALSA: usb-audio: Check mixer matrix size for UAC2/3 at parsing
    fd8b909039d76 ALSA: hda: Fix potential UAF for gating jack
    12bb595d7daae platform/chrome: cros_ec_typec: Poll for role swap completion
    f3cec0e9f6be0 riscv: dts: sophgo: cv180x: Fix internal ephy node name
    07921c668fd16 PCI/sysfs: Handle a malformed _DSM result in acpi_attr_is_visible()
    8a1b6df4b25e4 PCI/sysfs: Stop reporting _DSM failures as -EPERM
    96a1e6af03768 ASoC: mediatek: mt8365: Handle constraint return value in FE startup
    c045c1808b5b9 ASoC: mediatek: mt8188: Handle constraint return value in FE startup
    1506761a19def ASoC: mediatek: common: Handle constraint return value in FE startup
    391a4181d49a5 drm/amd/display: copy function name into dcn_optc_lock_unlock_state trace event
    dcefbab09b127 drm/amd/display: copy function name into dcn_fpu trace event
    2164d0e7fd444 drm/amd/display: use right type for amdgpu_dc_performance event entries
    0c777d071f793 drm/amd/display: fix vready offset assignment in dcn_optc_lock_unlock_state
    dc95f03eb15ce drm/amd/display: remove duplicated prev_p_state_change_support assignment
    0b79819d925c9 drm/amd/display: assign missing trace entry in amdgpu_dm_dc_clocks_state
    87792dbaa201d ASoC: tas2781: Fix TAS2781/TAS5825 PPC version logic conflict
    5074f4265520a clocksource/drivers/timer-econet-en751221: Fix clock reference leak
    df2e1e985e15e checkkconfigsymbols.py: Parse Git status output line by line
    80ebec29f67b1 wifi: mt76: mt792x: compute the assoc RSSI from the chain signals
    44e5512b8ae19 wifi: mt76: report an aborted scan or ROC to mac80211 during a reset
    f282bc8d938ba wifi: mt76: mt7996: refuse scan and ROC until the hardware restart is done
    8add5e3706091 kobject: Fix the kobj_set_name reference in kset_register() kernel-doc
    371fbdfbff9ba ASoC: rockchip: rockchip_i2s: Handle runtime PM resume failures in set_fmt
    92f31760099c0 ASoC: rockchip: rockchip_sai: Handle runtime PM resume failures in set_fmt
    2444e9827eeda wifi: mt76: mt7996: disable the RX NAPIs before the DMA cleanup
    c4e57020fb754 wifi: mt76: mt7996: fix the hw-queues debugfs queue requests
    ec5b891d9dfb3 wifi: mt76: mt7996: Remove unnecessary phy filed in mt7996_vif_link struct
    ec51bead1a991 wifi: mt76: mt7996: fix PLE free page and AC queue register offsets
    16356aa0cfbd2 wifi: mt76: mt7996: clear all link wcid entries in sta_pre_rcu_remove
    c7b5fb921d2d5 wifi: mt76: mt7996: report station statistics from the primary link
    2c92a8598c76a wifi: mt76: mt7996: upload only the keys of the link being set up
    c6b9bfa107f2a wifi: mt76: mt7996: set sniffer mode on a radio that is already running
    4eed56b11665f wifi: mt76: mt7996: enable the SKU power limit table
    d424e639e2d09 wifi: mt76: abort a scan only for a link change on the scanning radio
    7f1020277b442 wifi: mt76: feed the station RSSI average from the chain signals
    b47fe122a44e2 wifi: mt76: mt7996: guard station-only MLO TX handling
    460f4038b774b wifi: mt76: mt7615: validate MCU response lengths
    d8a427b4ac8ff wifi: mt76: mt7615: read MT7663 temperature from the correct offset
    4e5917e0ee837 wifi: mt76: fix wcid->pktid corruption in mt76_wcid_cleanup()
    baa9a2958f8ad wifi: mt76: mt7996: validate TLV length in mt7996_mcu_ie_countdown()
    012e78da3b342 wifi: mt76: mt7996: extend CSA and CCA support for MLO
    cd08a98137a7c wifi: mt76: mt7603: don't drop short frames looped back on PS entry
    a45409c018202 wifi: mt76: mt7615: usb: fix source overread in mt7663u_copy
    eacaa36f00d82 wifi: mt76: usb: fix source overread in mt76u_copy
    15a49477f65b0 wifi: mt76: mt7925: keep the join ROC until the station is authorized
    5c3c8f3ce968b wifi: mt76: mt7921: keep the join ROC until the station is authorized
    0e4aaee954253 wifi: mt76: mt76x02: validate RX padding before use
    043b145a5a18d wifi: mt76: fix wcid teardown ordering in mt76_reset_device()
    2e25a0bd412b4 wifi: mt76: fix unlocked wcid check in mt76_tx_status_skb_add()
    9e44db2b0d5c9 wifi: mt76: mt7915: publish wcid before MCU add commands
    35718c0d5a999 wifi: mt76: mt7921: honour FIF_FCSFAIL instead of hardcoding drop_err
    6b2ad0df8713c wifi: mt76: mt7925: honour mac80211's FIF_FCSFAIL instead of hardcoding drop_err
    879e66369e212 wifi: mt76: mt7925: fix the lock inversion in suspend and resume
    3bfa77870d433 wifi: mt76: mt7921: fix the lock inversion in suspend and resume
    3533cbc6f81df wifi: mt76: mt7925: restore the reset state when fw_pmctrl fails
    1cfb8653c3b2d wifi: mt76: mt7925: check drv_pmctrl return in the PCIe reset path
    33ac767e4db8c wifi: mt76: mt7921: check drv_pmctrl return in the PCIe reset path
    4321102c03b5b wifi: mt76: mt7925: fix lock inversion between dev->mutex and iflist_mtx
    eaf29be9240d4 wifi: mt76: mt7921: fix lock inversion between dev->mutex and iflist_mtx
    9e26849be1056 wifi: mt76: mt7996: bound RRO session id before indexing addr_elem[]
    8dab1ee7b7543 wifi: mt76: mt7915: guard firmware memory dump write on disabled memdump
    6d42263899ef1 wifi: mt76: mt7915: unregister thermal cooling device on hwmon failure
    e42b85ccd95ab wifi: mt76: mt7996: validate firmware event lengths before parsing
    b000b3ef7d326 wifi: mt76: mt7915: check default EEPROM firmware size before copying
    4b286fe69a913 wifi: mt76: clear offchannel state if a scan has no channel to restore
    af5b81acafb8f wifi: mt76: set MT76_SCANNING when starting a hw scan
    29803985c8615 wifi: mt76: send nullfunc PS frames on offchannel transitions
    c73312cce0c46 wifi: mt76: optimize ROC for same-channel case
    c785a7c48f150 wifi: mt76: check chanctx before restoring channel after ROC
    b61d6902dba5f wifi: mt76: add offchannel check to mt76_roc_complete
    991a458d9848d wifi: mt76: check the owner of a remain-on-channel request
    c6ac9da271ea3 pinctrl: sprd: free maps on DT map failure
    7893a766a08df gen_init_cpio: stop parsing on lines with a missing argument list
    94120d484455f perf test attr: Propagate the return value from the test to the wrapper
    e009871234c2e ALSA: caiaq: Allow zero-length packet handling for EP1
    34c314689c5e4 PCI/AER: Fix struct pci_dev reference leak in aer_process_err_devices()
    f171a81a29c51 ocfs2: reject inconsistent xattr bucket during defrag
    dcb7587f124c8 proc: report SIGEV_NONE in /proc/pid/timers if target task has died
    93e787dd91c60 init/main: fix false-positive kernel panic on environment variable overwrite
    e115e55c41c82 init/main: fix off-by-one in argv_init cleanup
    d9ff4501706dc selftests/epoll: fix race condition in multi-waiter wakeup tests
    1974916a5336c ocfs2: fix deadlock in inline-data truncate transactions
    df8bd1157057d checkpatch: skip CamelCase cache for --no-tree without root
    e769f9f075063 selftests/cgroup: test_zswap: fix implicit unsigned promotion bug in test_no_kmem_bypass
    252e52a06fdbe selftests/cgroup: replace hardcoded page size values in test_zswap
    516a8b9f38c3a selftests/cgroup: use runtime page size for zswpin check
    bfe7f89dc9ffa selftests/cgroup: avoid OOM in test_swapin_nozswap
    6d106ae3aa29f selftests/cgroup: skip test_zswap if zswap is globally disabled
    0e19db6ccfaf6 selftests/cgroup: add test for zswap incompressible pages
    d157354e65183 selftests/cgroup: conform test to KTAP format output
    f37e8b1bce8a3 rcuref: Fix the rcuread_is_dead reference in rcuref_read() kernel-doc
    e6f6d475f5d87 nilfs2: fix link count underflow when removing corrupted directory
    6f05c2d613c73 rust: bitmap: document panics in `next_bit` and `next_zero_bit`
    2ed6af89b6efa rust: id_pool: document panics in `find_unused_id` and `release_id`
    8379bc22a649b NFS: return DENIED in decode_lock_denied if we cannot decode owner
    03838cebc0772 spi: spi-sun4i: sun4i_spi_handler(): fix race condition between transfer completion and RX FIFO interrupt
    82c8b39aeb373 spi: spi-sun4i: sun4i_spi_transfer_one(): fix setting of clock rate
    d8c05e7941c1d spi: spi-sun4i: sun4i_spi_fill_fifo(): always apply A10 FIFO fill level workaround
    59a9400c06de6 spi: spi-sun4i: sun4i_spi_transfer_one(): fix transfers for SUN4I_FIFO_DEPTH
    008dd935c79d6 drm/vc4: Set DRM DMA device directly from HVS and V3D
    5085d88323ac8 drm/vc4: Drop the undocumented brcm,vc4-v3d compatible
    09a75c1162b39 dt-bindings: dma: dma40: Restore disabled-channels
    7f5e6985a6d83 efi/libstub: Free cmdline_ptr in efi_pe_entry
    09155a9f340aa efi/libstub: make local GUID variables static
    dd406cd60920c efi/riscv: libstub: Don't set image_size in handle_kernel_image()
    8abcdae30b22c efi/libstub: Fix error unwind freeing fdt in allocate_new_fdt_and_exit_boot()
    d5f8cf17afb0f sh: defconfig: Enable the current M66592 UDC symbol
    33337aaae7c3f sh: uaccess: Require offsettable operands for 64-bit user access
    f4f2bae4dae2c sh: Fix built-in DTB build with generic rule
    a0ae41faa67e0 riscv: fix RVG_SYSTEM_CSR_MASK width mask
    2e6a65dd3a6c5 selftests: drv-net: psp: test that rx-assoc fails on closed and listen socks
    e8c1d0c666965 net: psp: drop psp assoc clear in sk_clone()
    1d5073d45d846 net: psp: require an established connection for association setup
    6b868b3796fb7 tcp: populate inet->cork.fl.u.ip6 in tcp_v6_connect()
    e992a4b439810 ipv6: add daddr/final storage in struct ipv6_pinfo
    1e580e195c632 selftests: drv-net: psp: swap closed for connected sockets in assoc tests
    cbb761da1cf92 ipv4: reserve one IP ID per segment for UDP GSO packets
    db475a7c4482a ipv4: fix IP ID reuse in ip_select_ident_segs()
    e97735bd304ec arm64: dts: allwinner: sun50i-h6: Add missing IOMMU for video engine
    c9eb4acb4b886 arm64: dts: allwinner: sun50i-h6: Add missing SRAM region for video engine
    b778213879965 pNFS/flexfiles: don't reset to MDS for v4 error when previous layout forbid it
    515753f3992f3 pNFS/flexfiles: don't read through MDS when previous layout forbid it
    ac587bdf89ea6 pNFS/flexfiles: honor FF_FLAGS_NO_IO_THRU_MDS over the mdsthreshold hint
    c5b8bbc079fec dmaengine: ste_dma40: Validate memcpy configuration
    de5601c4214f8 dmaengine: ste_dma40: Validate fixed physical channel indexes
    79b742d1d2f02 dmaengine: ste_dma40: Fix V4B event group mapping
    6f957cd8c66c8 dmaengine: ste_dma40: Fix event group bounds
    3bdc1c521ecb2 dmaengine: ste_dma40: Fix logical channel bounds check
    d291316a355b4 dmaengine: ste_dma40: Reject direction changes after allocation
    851613e7b939b dmaengine: ste_dma40: Validate DMA specifier length
    c4029b813ed4a dmaengine: ste_dma40: Validate disabled channel indexes
    c5cd415a0bb86 dmaengine: ste_dma40: Fix memcpy channel parsing
    e4d25d03fdc8a dmaengine: ste_dma40: turn d40_base phy_chans into a flexible array
    35ca7f9ce1f41 dmaengine: ste_dma40: Put the LCPA SRAM node
    abb2b6978993a dmaengine: ste_dma40: Fix probe LCLA free
    3288612f71e5e dmaengine: ste_dma40: Fix LCLA allocation order
    3934cd9921d10 dmaengine: ste_dma40: Fix DMA registration unwind
    0a595b64cc274 dmaengine: ste_dma40: Fix probe IRQ leak
    cfb611e668921 dmaengine: ste_dma40: Init hardware before registration
    936d899124171 dmaengine: ste_dma40: Return IRQ_NONE when no interrupt is pending
    7b3c886c1ef67 dmaengine: ste_dma40: Handle runtime PM resume errors
    05cceace44692 dmaengine: ste_dma40: Remove redundant pm_runtime_mark_last_busy() calls
    abce143df49c6 dmaengine: ste_dma40: Check runtime PM in IRQ
    b5d1ad2579a84 dmaengine: ste_dma40: Fix probe runtime PM disable
    d81abc675aa07 dmaengine: ste_dma40: Fix failed start cleanup
    fd1f3a1eb423f dmaengine: ste_dma40: Fix physical cyclic capability
    ce12968786fa5 drm/msm/a6xx: check pm_runtime_resume_and_get during resume
    ef527ab2ec9c3 drm/msm/a6xx: Add support for Adreno 612
    e17881b8b9283 drm/msm/a6xx: fix use-after-free of OPP in a6xx_pm_resume
    c73014148f3e3 wifi: ath12k: Reserve space for a string terminator
    b42b4f389889c wifi: ath11k: fix unbalanced IRQ enable/disable during suspend/resume
    e4767be464f2e floppy: unregister platform device on add_disk failure
    16478bcb833ad floppy: avoid NULL deref in reset_interrupt when cont is cleared
    38d89bd08ecc0 floppy: flush pending work before releasing resources on init failure
    f816bfe5cf8ff NFS: filelayout: calculate dense stripe width in 64 bits
    7b9b85e8685c7 SUNRPC: treat every client-side TLS error alert as fatal
    0ad4ee432dbd3 SUNRPC: reject a client-side TLS alert record that is not two octets
    7f1099ff0b6ff dmaengine: plx_dma: fix NULL pointer deref in plx_dma_isr()
    e0931234bfa6b dmaengine: ioat: disable relaxed ordering before registering the device
    26f87185e8256 Revert "wifi: mac80211: do not use old MBSSID elements"
    3bf2b59d4f82e wifi: carl9170: NUL terminate string in debugfs
    b172ff1d4645a wifi: b43legacy: debugfs: NUL terminate string in debugfs
    c8b4e863db282 wifi: b43: don't pass unterminated string to sscanf()
    21978ab3f9a02 wifi: cfg80211: allow zero HE OBSS PD offsets
    ccdf61cbb5d37 ASoC: codecs: es8375: use devm_clk_get_optional() for mclk
    cab9eebb29859 soc: qcom: pmic_pdcharger_ulog: prevent work requeue during remove
    7901fd037cf02 soc: qcom: geni-se: provide PROG_RAM_DEPTH for I2C HUB Serial Engines
    858601f96d1b6 soc: qcom: pmic_glink: Avoid losing early rpmsg probe
    cc41ce530f45d firmware: qcom: tzmem: Use DO_ONCE_SLEEPABLE() in qcom_tzmem_enable()
    73e000a2ec7e1 drm/msm/dpu: round up the compressed INTF width
    d3642852be42b cpufreq: sti: avoid NULL dereference in dev_err()
    06535b94e6722 cpufreq: tegra194: fix double-pointer error in get_cpu_ndiv
    ef135fbab7784 cpufreq: sparc-us2e: fix frequency table index copy-paste error
    aba296b45549a svcrdma: Fix svc_rdma_recv_cid_init() kernel-doc
    5e35f4e121d2b perf/marvell: cn10k_tad: Publish the OF module alias
    8c611560a1caf ASoC: mt6359-accdet: manage private workqueues with devres
    92052e66ef3c1 arm64: dts: rockchip: disable unused i2s0 on rk3399-firefly
    a8adc5cecbd3a arm64: dts: rockchip: fix analog headphone output on rk3399-firefly
    48180cb9bb2d7 arm64: dts: rockchip: fix missing pcie rst pinctrl on rk3588s-nanopi-r6
    c1336cc61b3a8 arm64: dts: rockchip: fix missing sdmmc cd pinctrl on rk3588s-nanopi-r6
    f00fdb49f7d8b arm64: dts: rockchip: Rename rk3588 HDMI audio cards
    1e10acecf8da3 arm64: dts: rockchip: Rename rk3576 HDMI audio card
    d514824860164 arm64: dts: rockchip: Rename rk3566 and rk3568 HDMI audio cards
    6439031556d80 ARM: dts: ux500: Use AB8505 charger compatible
    6c0e34311e2ad arm64: dts: rockchip: Rename rk3328 HDMI audio card
    8315b9927a13a ASoC: rt722-sdca: always cancel jack work on remove
    b6c7408e6c09a ASoC: rt721-sdca: always cancel jack work on remove
    c3ed9709619ae ASoC: rt712-sdca: always cancel jack work on remove
    7af55cd44d076 ASoC: rt711-sdca: always cancel jack work on remove
    3df83e4859131 ASoC: rt711-sdw: always cancel jack work on remove
    173498a157121 ASoC: rt5682-sdw: always cancel jack work on remove
    b139019d71ab6 ASoC: aw88399: skip BSTS check when boost converter is bypassed
    a4279869d0f45 ASoC: aw88399: add per-instance BSTS status bypass flag
    2b295c2035b78 ASoC: aw88399: extract shared device library
    339391844f6cd ASoC: codecs: Modify awinic amplifier dsp read and write functions
    24ee589f54a5c ASoC: replace use of system_wq with system_dfl_wq
    1234f7eff6a34 power: supply: ab8500_fg: Avoid reserved AB8505 CCConf bit
    276d67fdd749d power: supply: ab8500_fg: Finalize current measurements
    72bb6d398709f power: supply: ab8500_charger: Recover inactive AB8505 charger
    b154c3c563c97 power: supply: ab8500_charger: Retry AB8505 USB detection
    413ed86b755c2 power: supply: ab8500_charger: Skip absent AB8505 main charger
    fc85c05885937 power: supply: ab8500_charger: Handle detection errors
    714dca06abfd8 power: supply: ab8500_charger: Respect AB8505 register layout
    bbfa84b63e31b power: supply: ab8500_charger: Decode AB8505 USB status
    78b8a105a81ab power: supply: ab8500_charger: Fix AC charger re-enable
    2da8688eec12c power: supply: ab8500: Preserve battery termination current
    223ae52097c38 power: supply: ab8500_btemp: Fix event temperature reporting
    1b861fb01a96c selftests/alsa: Do not take another control's event as our own
    e7fc6acb9b022 spi: bcm63xx-hsspi: Disable runtime PM on remove
    2ae83138bffdd spi: fsl: unmap immr_spi_cs on remove
    ae65ba33e1b81 spi: fsl: switch to managed controller allocation
    1d6ffd3127fe5 perf/dwc_pcie: Fix PCI device reference leak in probe
    764cf90c188f0 perf/cxl: Clear stale overflow status before using a counter
    b9c610d6ad752 perf/cxl: Don't log through pmu.dev in the overflow interrupt handler
    a1047086ed72d perf/cxl: Validate the hardware-reported counter width
    7104e47a7ae3f perf/cxl: Unfreeze counters after handling an overflow interrupt
    a1d7f17fdddb9 perf/cxl: Don't share the overflow interrupt, and keep it pinned
    eddc692f53a30 cxl/pci: Add the PMUs after configuring events
    d96809c48b432 perf/cxl: Accept an overflow interrupt on MSI message number 0
    315dc7560bbe6 perf/cxl: Fix the counter overflow delta fixup
    b5aafdc2d5ede perf/cxl: Clear stale event fields before reprogramming a counter
    1e664d9a07996 perf/cxl: Program the requested event group on configurable counters
    c6cc68e661732 power: supply: bq257xx: Use psy directly instead of driver data
    6f2dc06961c1f .gitignore: drop Module.markers
    62b516835c941 power: supply: qcom_battmgr: Report capacity on X1E80100
    3c7a6a47a4f49 dt-bindings: power: supply: ab8500: Add AB8505 charger
    292435bd67e2e md: Fix the null-ptr-deref of 'mddev->private' while submitting IO
    840b37fb9e68c power: supply: bq24190_charger: don't reset registers across system suspend
    b5b11b7f8f659 dt-bindings: media: sun4i-a10-video-engine: Fix IOMMU count for H6
    f34d9ff04eaaa md/raid5: protect big_stripe_tree lookup with RCU
    4df8ac7356322 clk: imx: composite-93: return timeout from gate enable
    b092be4110375 md/raid5: drain released_stripes before destroying the cache
    54c543e9162c0 md: take reconfig_mutex when enabling PPL on an inactive array
    259262ca07648 phy: rockchip: naneng-combphy: Fix TX detect RX termination errata
    4b2fb7cdd5754 phy: rockchip-samsung-dcphy: Enable runtime PM at PHY core level
    7559eeb965ca1 scsi: st: Record the tape position after a successful MTLOAD
    004734188d0f0 scsi: st: Restore changed drive settings after reset also for MTLOAD and MTRETEN
    649b72844f01c scsi: scsi_debug: Validate the access parameters of WRITE ATOMIC (16)
    db1faae9befdf scsi: scsi_debug: Map the region written by WRITE ATOMIC (16)
    c9507e75a34d1 scsi: scsi_debug: Refuse a short WRITE ATOMIC (16) before writing it
    aa598e5b96c7b scsi: scsi_debug: Advance the write pointer over the data written
    3711a65776050 scsi: scsi_debug: Avoid 32-bit overflow in WRITE SCATTERED offsets
    206cc85beb25c scsi: scsi_debug: Stop printing extra function name in debug logs
    29191881f00ce scsi: scsi_debug: Abort SCSI commands via an internal command
    a9cbc9b86c999 scsi: core: Add scsi_{get,put}_internal_cmd() helpers
    c0debeab1369f scsi: core: Introduce .queue_reserved_command()
    f6810557c37e4 scsi: core: Support allocating a pseudo SCSI device
    023eb67065cb6 scsi: core: Move two statements
    1c3232a4b02da scsi: core: Support allocating reserved commands
    4eba94e6c42a9 scsi: scsi_debug: Take the zone metadata lock before the data lock
    be07168a12aa9 scsi: scsi_debug: Refuse a negative physblk_exp
    9469063f89687 phy: rockchip: usbdp: Only enable USB3 when not in high-speed mode
    472b07b996c44 phy: rockchip: usbdp: Handle rk_udphy_reset_deassert errors
    2a6efc3640a0e phy: rockchip: usbdp: Avoid xHCI SErrors
    d4a004903a41b phy: rockchip: usbdp: Rename mode_change to phy_needs_reinit
    4aa4c5909980b phy: rockchip: usbdp: Hold mutex in DP PHY configure
    285471dbe0571 phy: rockchip: usbdp: Properly handle TYPEC_STATE_SAFE and TYPEC_STATE_USB
    1d3923d7b7c0a phy: rockchip: usbdp: Drop DP HPD handling
    0a9c58a8315a0 phy: rockchip: usbdp: Support single-lane DP
    37665aeaa2a86 phy: rockchip: usbdp: Add missing mode_change update
    e92af0e6d899a phy: rockchip: usbdp: Limit DP lane count to muxed lanes
    5a451645dd083 phy: rockchip: usbdp: Drop seamless DP takeover
    7acc8eb66e8b3 phy: rockchip: usbdp: Handle missing clock-names DT property gracefully
    60afb1b99a8fe phy: rockchip: usbdp: Fix devm_clk_bulk_get_all check
    f5ddb25554383 phy: rockchip: usbdp: Do not lose USB3 PHY status
    dd5585d44ef6d phy: rockchip: usbdp: Update mode_change after error handling
    89196c15c3495 phy: HiSilicon: Fix error handling in hi3670_pcie_allclk_ctrl()
    04daf43068bc5 coresight: etm3x: Prohibit modifying cntr_val while session is enabled
    94b00461015e1 coresight: Take hotplug lock in enable_source_store() for Sysfs mode
    3ec80e051604b drm/msm/dpu: compute the CRTC bandwidth from the state being checked
    374c154954945 drm/msm/dpu: disable the slave encoder before the master
    532a26e5ae7f7 drm/msm/dp: don't report link training success after a reinit
    cb4fe31aa39e5 soc/tegra: flowctrl: Release OF node reference on error
    db8846fac7776 arm64: dts: amlogic: meson-sm1-odroid-hc4: run the SPI NOR at 40 MHz
    3a635c558434a arm64: dts: amlogic: meson-sm1-odroid-hc4: mux the SPI NOR HOLD# and WP# pins
    b8111e2aea31f riscv: dts: starfive: Correct pwm nodes
    70a2ce9b6ae0a riscv: dts: starfive: Add common board dtsi for VisionFive 2 Lite variants
    68b3f9a83ce56 perf python: Track linked libraries as extension dependencies
    10e12dec79929 perf python: Clean up and restructure setup.py
    508d27ce9e759 perf python: Add perf.pyi stubs file
    b9d3a7948412f perf build: Do not duplicate CFLAGS in Python extension builds
    bac45ba176102 perf build: Respect V=1 for Python extension builds
    3e00532994116 perf build python: Don't leave a.out file when building with clang
    7b7e093d78e65 iommu/arm-smmu-v3-test: Fix arm_smmu_v3_test_debug_print_used_bits()
    a4213e29f6ed7 iommu/arm-smmu-v3: Ensure L2 tables are visible before L1 ptrs
    c10b2b6700806 ASoC: dwc: Use OF match data again for StarFive JH7110
    b4b4133a24f63 isofs: return long Joliet names whole
    c47366dd62b4d riscv: dts: spacemit: set console baud rate on OrangePi RV2
    907398b43dbf4 clocksource/drivers/dbx500-prcmu: Check timer register mapping
    ff04b15cba143 hwrng: intel - return -ENOMEM when ioremap() fails
    fc912d0488381 ALSA: ump: Avoid dereference with max_src_size=0
    ecd49dc338486 rtc: ftrtc010: fix integer overflow in time calculation
    08922ce0153f2 hwrng: intel - return -ENOMEM when kmalloc_obj() fails
    f7f19f1f97146 crypto: tcrypt - Avoid reading req->base after submission
    5cd9bf4b3aa80 crypto: atmel - handle authenc requests without plaintext
    833e3837354ac platform/chrome: cros_ec_typec: Validate SVID and mode counts in discovery data
    e3581fa72dc6c nvdimm/pmem: Release gendisk on probe failure
    dfbf9c7f4f308 fbnic: Rework the BMC state pulled from the capabilities message
    8e83909b9a0fd eth: fbnic: take netif_addr_lock_bh() around rx mode address programming
    d192e526b530f fbnic: convert to ndo_set_rx_mode_async
    98846795634bb net: introduce ndo_set_rx_mode_async and netdev_rx_mode_work
    cd97a870f859e net: add address list snapshot and reconciliation infrastructure
    58fb1e2a33ea3 net: iterate online nodes in skb_defer_free_flush()
    c0d7923a00c2f arm64: dts: ti: var-som-am62p: Fix wkup R5F memory region size
    921b0c58af206 arm64: dts: ti: k3-am62p5-sk: Fix wkup R5F memory region size
    9646d760530df arm64: dts: ti: k3-am62p-verdin: Fix wkup R5F memory region size
    4e227dcfc5193 arm64: dts: ti: k3-am62a7-sk: Fix wkup R5F memory region size
    cfc806c63d591 arm64: dts: ti: k3-am62d2-evm: Fix wkup R5F memory region size
    b84fc0d99d53e arm64: dts: ti: k3-am62a-phycore-som: Fix wkup R5F memory region size
    289de5bb4206b drm/tegra: Drop reference on postfence
    83d4a59582339 drm/tegra: Don't pass an ERR_PTR to drm_syncobj_replace_fence()
    c139037eec6a7 drm/tegra: Fix syncobj_in wait return value check
    5f64fb41e2f90 pinctrl: mediatek: mt7629: fix the 2.4 GHz Wi-Fi pin mode array
    fa71cf5a4b9fd cpufreq: amd-pstate: Propagate cppc_set_auto_sel() errors on mode change
    99bf0dd895082 cpufreq: amd-pstate: Restore previous mode when changing driver mode fails
    cef7ee11e45c5 drm/amdgpu/userq: fix reading the WPTR at a non-zero BO offset
    a645c6f241162 drm/amdgpu/userq: use drm_exec in amdgpu_userq_fence_read_wptr
    496f0c0c60ec6 drm/amdgpu/userq: need to unref bo
    d2172e1580919 perf thread_map: Add thread_map__tgid()
    109a14d21603d perf trace: Copy sockaddr arguments by their length
    fa35766bb34c0 pps: generators: wake up PPS_GEN_FETCHEVENT readers on unregister
    b5d5c09df0f42 ASoC: rt712: avoid duplicate reset in io_init
    aa63cb430c4b4 debugfs: make debugfs_create_str() read-only
    b81a30e52b648 soundwire: debugfs: replace writable string helper
    993595399d270 mei: vsc-tp: initialize IRQ state before requesting interrupt
    f3000b622e282 misc: nsm: fix CBOR short-length decoding
    485a745769931 misc: nsm: mark device ready before registering the hwrng and misc device
    686bdcc0aaee0 misc: enclosure: fix UAF on device_register() failure
    cce90cef0abc4 sched: Set TIF_NEED_RESCHED before calling __trace_set_need_resched()
    46925b5bc3d9d amt: pull the AMT header behind the transport header in amt_parse_type()
    771d35303f7ab seg6: fix HMAC validation when an extension header precedes the SRH
    9fd940c8d418c arm64: dts: st: fix sai3b unit address on stm32mp231
    ad532041af2c2 arm64: dts: st: fix sai3b unit address on stm32mp251
    5d6ed38d20450 serial: 8250: Fix section mismatch with CONFIG_MODULES=n
    5ee543b0cbf3e ARM: vexpress: fix device_node refcount leak in vexpress_smp_dt_prepare_cpus()
    8216b9bf734eb ARM: vexpress: fix device_node refcount leak in vexpress_flags_set()
    0e46df1976154 rtc: ftrtc010: use devm clock APIs to fix use-after-disable in remove
    46e1c604bda02 rtc: ftrtc010: fix clock resource leak on probe failure
    22ddc74e88f5a drm/imx/lcdc: avoid duplicate clk_per enable
    0c327eeb2dfde OPP: Fix the return value in dev_pm_opp_get_of_node() kernel-doc
    4e7000dac78a9 staging: sm750fb: free cmap on framebuffer release
    a852387a7dfef drm/msm/dp: Initialize the debugfs connector pointer
    2201a96e14584 drm/msm/mdp5: drop cursor pipe for msm8x76
    b4a912631a97c dt-bindings: display/msm: hdmi: Correct name of disallowed supplies
    2cc0dc7a3e6a0 drm/msm: Properly handle msm_ioremap() without name
    366cc3951cde5 s390/ism: Zerorize dmb at allocation
    4a72e88813b7c ice: skip stats handling for channel VSIs on rebuild
    fbc7a85dc3329 ARM: mvebu: fix Cortex-A9 errata selection for Armada 38x
    863ec774ca00d x86/hibernate: Ignore page-zero RAM in E820 checksum
    70a9fb23add7c dt-bindings: vendor-prefixes: Add Sophos
    06c538be2e1b9 tools/nolibc: check for overflow in malloc()
    5ff4b4de5f6eb tools/nolibc: stop rounding malloc() sizes up to 4096 bytes
    95090242793bc perf build: Build the Python extension before pylint consumers
    61225ff2faf16 perf symbol: Don't return an unterminated Rust demangle buffer
    b4788fbfa29a0 perf test demangle: Fail when demangling fails
    f9b52645eaff4 f2fs: quota: fix unused-label warning
    569954a6b7e3d spi: spi-qpic-snand: set 'qpic_version2' flag
    cf7f05f39e681 rtc: bd70528: properly enable wakeup
    9a64eeaa87841 RDMA/irdma: Do not move a fresh RoCE QP to ERROR on RESET
    e69cf286906da kconfig: tests: Provide defconfig outfile for savedefconfig
    0dc343fe427f1 pinctrl: stm32: Fix clock reference leak in stm32_pctl_probe()
    e21a7758247ad pinctrl: nuvoton: Fix clock reference leak in ma35_get_bank_data()
    cd9a53f5b6c25 RDMA/hfi1: quiesce SDMA asynchronous cleanup on exit
    c8c241c6c29da RDMA/hfi1: shut down the trap timer before unregistering
    8752ce858b3b7 RDMA/siw: Fix length of first chunk in siw_try_1seg()
    67b7ff86dfaff RDMA/rtrs-clt: Validate peer-supplied IO completion msg_id
    d9cc1438dd610 perf symbols: Don't let a module's last symbol overlap the next module
    b6a3175e3ff98 selftests/timers: clocksource-switch: Fix unchecked open()/read()
    a82df58e3dbf3 vfio/cdx: prevent read-only region mappings from becoming writable
    7094d4fe5fb68 vfio/fsl-mc: prevent read-only region mappings from becoming writable
    b9289740d2292 vfio/platform: prevent read-only region mappings from becoming writable
    35544a0a53d69 RDMA/rtrs-clt: Don't WARN on unexpected info-response opcode
    54f98d2c24813 time: Prevent time64_to_tm() day truncation on 32-bit
    8e6f5df89225d RDMA/cxgb4: Do not allow userspace to write the status page
    d029a1701e4ed RDMA/mlx4: Do not allow the user to write to the clock page
    726e57ba7a250 RDMA/mad: Reject receive completions shorter than GRH
    6672e99e84680 perf pmu: Fix race with concurrent tracepoint creation and removal in perf list
    63ba45c2faba5 RDMA/ionic: Fix double removal of CMB mmap entries in create QP error path
    af56f866f152a RDMA/ionic: Fix XArray initialization to use XArray flags
    b9e0328e9d96e RDMA/rxe: Reject prefetch of a non-ODP MR
    34f8f8fbe0e71 RDMA/rtrs-clt: Reject invalid queue_depth from the peer
    98db004ba2271 RDMA/nldev: Fix NULL deref in dumps of objects abandoned by DRIVER_FAILURE
    335679421d279 clk: si5351: fail prepare when PLL reset times out
    21b7a461c03c6 clk: ti: adpll: unregister OF clock provider on remove
    28d163e9a2730 pwm: Allow 32-bit tasks to use the character device
    1391b9d5db622 IB/mad: fix UAF and double-free in RMPP receive reassembly
    4e673d874167d media: iris: cache work mode after computing it in iris_set_stage
    3ce4c55087227 media: iris: reference count video instances
    6464ae7fc477b media: iris: reject open() when the session limit is reached
    c45a2271619a3 media: iris: take core lock when scanning the instance list
    abc4887f95df4 media: iris: fail firmware boot on invalid uc_region
    d06c0f8bdf99b rnull: configfs: add power to configfs features
    1a40567f28aea media: iris: cancel sys error work on driver removal
    565e997910409 media: venus: Drop session events without an instance
    ee49a2a79933a RDMA/bnxt_re: Use bnxt_ext_stats_supported for counter count selection
    2660aff8fcabf RDMA/bnxt_re: Fix the PD and DPI table size
    3db92809eb072 RDMA/bnxt_re: Initialize wqe.flags in bnxt_re_post_srq_recv()
    53c20bf28da4d RDMA/bnxt_re: Validate SRQ max_sge at create time
    3f4f0bfb57c0e RDMA/bnxt_re: Detect wrong sge_len passed for inline
    475071391227c RDMA/bnxt_re: Fix integer overflow in send payload size computation
    486bbc3be128e swim3: Fix FDEJECT ioctl for exclusive open
    6a3e9979a03b3 swim: Fix FDEJECT ioctl for exclusive open
    4e75e4ed3d4aa swim: Return -EROFS when opened with BLK_OPEN_WRITE flag
    9003cefec115a PCI/IOV: Read VF config values that need not match PF
    f9f3486c087ef arm64: dts: imx93-9x9-qsb: fix reserved memory node names for remoteproc
    68afe6b67ce80 arm64: dts: imx93-14x14-evk: fix reserved memory node names for remoteproc
    0de7143baee4c arm64: dts: imx8ulp-evk: fix reserved memory node names for remoteproc
    d9289d845554f arm64: dts: imx8qxp-mek: fix dsp reserved memory node names for remoteproc
    56d5e20f2288d arm64: dts: imx8qxp-mek: fix reserved memory node names for remoteproc
    4479d61060027 arm64: dts: imx8qm-mek: fix dsp reserved memory node names for remoteproc
    eb04e5e404e1a arm64: dts: imx8qm-mek: fix reserved memory node names for remoteproc
    cc0cfa8e74558 arm64: dts: imx8dxl-evk: fix reserved memory node names for remoteproc
    205937ec74a6c IB/isert: Don't share drop_cmd_list across concurrent connection teardowns
    91264cb942b76 RDMA/mlx5: Restore mr->pi_mr after temporary stack-local assignment
    26fe0c41d8717 spi: spi-qpic-snand: fix read location register usage in qcom_spi_config_cw_read()
    e04102623ed8c cgroup/cpuset: Run SCHED_DEADLINE shrink test on valid partition root only
    a0663cf4bfaa8 fs/ntfs3: fix slab-out-of-bounds write in attr_insert_range()
    4c6e49545e13c soc: ti: k3-ringacc: Fix DMA ring initialization kernel-doc
    773c4d8fbf11e soc: ti: k3-ringacc: Correct ring API kernel-doc
    bf645c9e39ecd perf vendor events intel: Fix snowridgex umask encoding.
    41eb91d008da1 perf vendor events intel: Fix skylakex umask encoding.
    302a18ae501cb perf vendor events intel: Fix sierraforest umask encoding.
    26d601c66713a arm64: dts: ti: k3-am62-verdin-ivy: Fix main_gpio0/main_gpio1 line names size
    1d9853bc2e76a perf build: Clean libperf-gtk.so in 'make clean'
    b53a06b5bcbd7 perf test code-reading: Fix duplicate kernel maps and machine leak
    98899091439fe ASoC: mediatek: mt8192-mt6359: Fix error handling in MTKAIF calibration
    ea3466afffb65 ASoC: mediatek: mt8192: Propagate errors in I2S DAI DAPM event handlers
    1aa56d6269da6 ASoC: mediatek: mt8192: Propagate errors in TDM DAI DAPM event handlers
    ad0e0162cad10 ASoC: mediatek: mt8192: Propagate mt8192_afe_gpio_request() errors in ADDA DAI
    11b4b7082d89f ASoC: mediatek: mt8192: Handle regcache_sync() failure in runtime resume
    dd8b36009c47d ASoC: mediatek: mt8192: check return values in mt8192_afe_gpio_init()
    cf7fe5005e24c ASoC: mediatek: mt8192: Propagate errors in mt8192_afe_gpio_request()
    c5fe323545cba ASoC: mediatek: mt8192: mt8192-afe-gpio: Use guard() for mutex locks
    454c28ed33ad5 ASoC: mediatek: mt8192: switch to devm_clk_get_optional()
    50575e19c0f5d ASoC: mediatek: mt8192: fix MCK clock error handling
    4136cc1509f5e ASoC: mediatek: mt8192: fix error handling in APLL enable functions
    21a243fc261c8 ASoC: mediatek: mt8192: fix AFE clock error handling
    d03b50d53aae8 ASoC: mediatek: mt8192: fix APLL mux error handling
    b876b4d19f61b spi: rspi: Fix DMA mode when the DMA controller is built as a module
    687685291b5de ALSA: caiaq: Fix the Kore controller key map
    c45f4cfd63e12 ALSA: caiaq: Serialize access to the EP1 command buffer
    41ce4a1908625 iio: dac: ad5758: Fix the offset calculation
    0ec04baa3ffc9 iio: dac: ad5758: Reject out-of-range raw values
    61d7289bc6ecb iio: dac: ad5758: Fix alignment for DMA safety
    cf6ef0ae35471 staging: iio: adc: ad7816: Protect sysfs attributes with mutex
    5bfabbfc1114e staging: iio: adc: ad7816: Serialize SPI operations
    43f9f5e101faa staging: iio: adc: ad7816: Sort headers alphabetically
    a463b7333a1c4 rust: configfs: require thread-safe callback data
    3a4034f45807f rust: block: implement `Send` and `Sync` for `TagSet`
    a39bd2496de79 of/irq: Fix device node refcount leak in of_check_msi_parent()
    b212343f1ceb7 drm/exynos/fimd: fix register offset type in fimd_trigger()
    31a8e9b03b143 ALSA: via82xx: use helper to activate DXS controls
    9cf1efa3a2a1a ALSA: oxygen: use helper to activate the SPDIF PCM control
    60263bba81e08 ASoC: amd: acp3x-es83xx: Keep an owned codec device reference
    00802651267b8 ASoC: amd: acp-es8336: Use an owned codec device reference
    bca1076b86026 RDMA/mlx5: Initialize QP/RQ/SQ resource refcount before publishing it
    89290e0520733 RDMA/mlx5: Set RQ event handler for raw-packet QP
    f0ab247701cc7 RDMA/mlx5: Set SRQ event handler before xarray insertion
    d9209a51b0bef RDMA/mlx5: Set WQ event handler before firmware RQ insertion
    f86c38b0322e1 RDMA/mlx5: Fix mlx5_ib_dev_res_init() failure when XRC cap is absent
    3757b8d50dc93 RDMA/hns: Pin CQ buffer writable to match device DMA write access
    4501d98e13cb7 RDMA/irdma: Free IRQ when CEQ vector mapping fails
    8f96f1ba445d1 wifi: mac80211: Fix a race when expiring a mesh path
    ece71d6d456af arm64: dts: st: fix arm,smc-id of the SMC watchdog on stm32mp2
    8992bfd648348 iommu/vt-d: Fix IQE handling to cover all descriptors in submission range
    116b35033d5cc iommu/vt-d: Drop old iopf ref only after attach succeeds
    c7acb51188767 iommu/vt-d: Fix iopf refcount leak in nested attach
    c0b954f7aa4f7 iommu/vt-d: Reserve scalable-mode DIDs from PASID entries during copy
    cf890391fc13a iommu/vt-d: Handle DID reservation errors when copying context tables
    8d49a99256ff3 iommu/vt-d: Cache max domain ID to avoid redundant calculation
    2c9c6e3d0d1af iommu/vt-d: Do not ignore context table copy failures
    4310dba0e2791 iommu/vt-d: Fix copied_tables bitmap leak on error in copy_translation_tables
    d951b7e565329 um: time-travel: fix sched_yield() behaviour
    ea9708a85f484 arm64: dts: qcom: sm8150: Use SM8150_CX for the SDHC power domain
    fcead0adfd2ab PCI: aardvark: Disable PHY on probe failures
    ca41d23f3edb2 arm64: dts: qcom: hamoa-iot-evk: use on-board crystal for PS8830 retimers
    0ed89ce33986d arm64: dts: qcom: hamoa-iot-evk: add MCP2518FD CAN on spi18
    f2248b686ebfa arm64: dts: qcom: hamoa-iot-evk: Enable TPM (ST33) on SPI11
    7deea359578d6 arm64: dts: qcom: hamoa-iot-evk: Add backlight support for eDP panel
    215c420068b70 netfilter: nfnetlink: Fix for interrupted hook dumps
    2a8cb724f8016 netfilter: nfnetlink_hook: Dump nat type chains
    3b699cc562507 ARM: dts: gemini: Use a level-high interrupt for TVE200
    c15111e5f1ce3 netfilter: synproxy: fix reset of ct seqadj when reopening a connection
    940c66036bc53 kbuild: keep .modinfo when vmlinux is linked with --gc-sections
    65b249d0c21be kbuild: do not allocate .modinfo in vmlinux
    8a3109993683d kbuild: Remove alignment on .modinfo section
    5472de8a05a75 drm/msm/a6xx: Fix secondary rail vote in ARC votes
    a436c54786405 m68k: apollo: Fix interrupt setup
    3ee30d0a5521a bitmap: bitmap_parselist(): don't wrap around on a huge group size
    324e0253b531a bitmap: bitmap_parselist(): reject trailing characters after group size
    32eb43ff05c74 bitmap: bitmap_parse(): reject non-hex character before 8 digits
    785107adc1637 bus: mhi: host: pci_generic: Fix runtime PM imbalance for no_m3 devices
    1df7f16a4ce88 MIPS: Only check -msym32 when need-compiler
    08da3a5082e34 MIPS: Octeon: size the swiotlb for a modular OHCI platform driver
    f28bcc323e83a tools/nolibc: fix FD_SET(), FD_CLR() and FD_ISSET() on 64-bit
    bd5bc8240ee5a tools/nolibc: provide the portable sys/select.h
    4993f4e99dd23 bpf: Skip zero-length stream writes
    43413e00f6f6d dt-bindings: vendor-prefixes: Add Retroid Pocket
    424a6e0e884a6 dt-bindings: vendor-prefixes: Add LeEco
    814921f2ffbf6 ARM: dts: qcom: msm8974: add MDSS reset
    73e51fc342556 ARM: dts: qcom: msm8974: Sort header includes alphabetically
    d171af7fc8b32 arm64: dts: qcom: qcs8300-ride: fix SerDes PHY regulator supplies
    2d85cb5c88e88 arm64: dts: qcom: monaco-evk: fix SerDes PHY regulator supplies
    5b0584b9b2cf2 arm64: dts: qcom: lemans-ride-common: fix SerDes PHY regulator supplies
    93fa17d36bbe3 x86/fpu: Fix potential underflow in xstate_calculate_size()
    170fada4a1781 hfs/hfsplus: serialize B-tree close against folio release
    8b1857aa4b122 arm64: dts: qcom: sdm845-lg: fix sdcard pinctrl nodes
    d68641981ef0a dt-bindings: vendor-prefixes: Add Chip Wealth Technology
    a4d817975b28f ASoC: mediatek: mt8183: Fix APLL enable error handling
    f6f7f9c4e3a0f ASoC: mediatek: mt8183: Fix clock handling in mux disable path
    858a192f5ac6e ASoC: mediatek: mt8183: Fix wrong clock cleanup on clk_set_parent() failure
    43bff9d9419fd ACPI: PCC: Preserve shared memory signature in OpRegion handler
    b7638e3fb7384 ACPICA: Fix PCC OperationRegion command offsets
    7508e73e68712 ACPICA: Fix memory leak in acpi_ds_create_field()
    0fcd98b71771e writeback: size foreign flushes by target wb dirty pages
    3205233e144eb wifi: ath11k: fix reg_info_store leak in ath11k_service_ready_ext_event()
    d2ffcb058fce6 wifi: ath12k: avoid double DMA unmap of held monitor RX buffers
    c9ec11a1bf8da clk: qcom: gcc-qcs615: Fix GCC_CPUSS_GNOC_CBCR offset
    b9474d60eba5e mtd: block: prevent reclaim I/O during request processing
    e39452faa7dba perf evlist: Don't restrict uncore events to PMU CPUs
    14a789df70c48 perf evlist: Special map propagation for tool events that read on 1 CPU
    671e4c6acd50a perf pmu: Add PMU kind to simplify differentiating
    65d6e76c95bf0 perf c2c: Fix documented default coalesce fields
    0806be3b41b23 dt-bindings: vendor-prefixes: Add General Mobile
    d396e6dae9b26 arm64: dts: qcom: x1p42100-thinkbook-16: Mark the EC reset gpio as reserved
    005539d990bc4 arm64: dts: qcom: x1-hp-omnibook-x14: Mark the EC reset gpio as reserved
    f4feadf4e8f00 arm64: dts: qcom: x1-dell-thena: Mark the EC reset gpio as reserved
    62ec4e2147b4b arm64: dts: qcom: x1-asus-zenbook-a14: Mark the EC reset gpio as reserved
    6139415506633 arm64: dts: qcom: x1e80100-qcp: Mark the EC reset gpio as reserved
    d43f5cc857f34 arm64: dts: qcom: x1e80100-yoga-slim7x: Mark the EC reset gpio as reserved
    ab1857eb6b614 arm64: dts: qcom: x1e80100-dell-xps13-9345: Mark the EC reset gpio as reserved
    f53f9843366a4 arm64: dts: qcom: x1e78100-t14s: Mark the EC reset gpio as reserved
    50693be849fc2 arm64: dts: qcom: x1e001de-devkit: Mark the EC reset gpio as reserved
    a5359cbe5ee9e arm64: dts: qcom: x1-crd: Mark the EC reset gpio as reserved
    17ff0f4a16348 arm64: dts: qcom: x1e80100-dell-inspiron-14-plus-7441: fix touchscreen i2c address
    e5026289a555b vfio: Reject a second cdev open before mutating shared device state
    1435e294d4b7e sysctl: unregister tables before freeing bitmap
    283cc65da03fe perf llvm: Fix memory leak of args->fileloc in symbol__disassemble_llvm()
    d4c2840ee6b10 powerpc/ftrace: Don't restore r13 during ftrace_regs_caller
    b50d59a2d94dd dt-bindings: arm: mediatek: Fix MT6779 audsys compatible
    f6bf97ea70819 iio: accel: bma220: publish the SPI driver ACPI alias
    697cb8e7095ce spi: rockchip-sfc: skip DMA cleanup in PIO mode
    23dcc7e355aa9 spi: rockchip-sfc: disable runtime PM in remove
    15f50c070517f ASoC: fsl_asrc_m2m: fix pm_runtime usage counter leak on error
    9471cf1de94a2 ASoC: mediatek: mt8188: mt8188-afe-pcm: Handle runtime resume errors
    c77d5d843827e ASoC: mediatek: mt8188: mt8188-afe-clk: Handle clock enable errors
    2228ff114cef5 ASoC: mediatek: mt8188: mt8188-afe-clk: Propagate regmap update errors
    1b7db07d97360 ASoC: mediatek: mt8188: mt8188-afe-clk: Handle tuner clock enable errors
    6add00622f009 ASoC: rt5665: return cache sync errors from resume
    73a3bd1673fa1 ASoC: rt5660: return cache sync errors from resume
    4914e0fa05cdd ASoC: rt5659: return cache sync errors from resume
    9b24a0077b5a8 ASoC: rt5616: return cache sync errors from resume
    c8dc2d2eca0b6 ASoC: rt1318: return cache sync errors from resume
    d0145d384cbd8 ASoC: rt1308: return cache sync errors from resume
    5d21aaef66846 ASoC: rt1305: return cache sync errors from resume
    3dc96b0aaf7f6 ASoC: rt1016: return cache sync errors from resume
    fb0754a00b084 ASoC: rt1011: return cache sync errors from resume
    b089492ecba6d ASoC: nau8540: return cache sync errors from resume
    bd9f7d6f9ca42 ASoC: es8323: return cache sync errors from resume
    81063d201947c ASoC: es8316: return cache sync errors from resume
    d86eb21c2b1f0 ASoC: ak4642: return cache sync errors from resume
    0e703bde4a9e6 ASoC: adau17x1: return cache sync errors from resume
    2b7c5287aa8d2 ASoC: fsl_asrc: check the second front-end DMA channel
    6d256cd19d8c9 bpf: Adjust bpf_func to account for CFI offset in bpf_jit_free on riscv
    8a3019bcd8e6e PCI/TPH: Validate the firmware Steering Tag response
    5f3e822925b4e NFS: use TCP for MOUNT when xprtsec= selects TLS
    21d32916cc377 perf mem: Fix size tracking for mem_lvl's in perf_script__meminfo_scnprintf()
    cd4d55db296cd ASoC: fsl_asrc: use regmap_write_bits to update clock source registers
    d3f5252c6a73f kconfig: warn about malformed KCONFIG_PROBABILITY values
    53a1802a363ba rust: scatterlist: honor the device's maximum segment size
    242a5e1e901e3 rust: dma: allow drivers to tune max segment size
    d0f1ccea13bc0 um: Add definition of __NR_close_range for older host OSs
    d2efac90a2be3 mfd: da9150: Balance IRQ wake on teardown
    d11987d62a80f mfd: intel_quark_i2c_gpio: Manage the fixed-rate clock
    d46c579983c08 mfd: rk8xx: Register poweroff handler in atomic phase
    2762e85128925 ext2: drain in-flight DIO before buffered write fallback
    666242d3be130 iommufd: Fix iommufd_hw_capabilities reference in kernel-doc
    bf1853888bac5 bpftool: Fix sparse CPU IDs in prog profile
    9628834ae3128 bpftool: Scale counters and report cycles per run
    17a90103418c3 bpftool: Group profile events by CPU
    05678cb114311 bpftool: Accept zero perf counter snapshots
    58e6dc51e400c bpftool: Fix CPU IDs in per-CPU map output
    e56b69c754720 tools/nolibc: fix WIFSIGNALED() for status 0
    eaa094092af98 clk: qcom: fix SM6115 lpasscc register offset
    9e59b33fca3ad clk: qcom: alpha-pll: Check Lucid Ole PLL status before configuring
    4bb77c3a8b5a5 clk: qcom: dispcc-sm8450: Fix disp_cc_mdss_mdp_clk_src ops
    2b041c2062247 arm64: dts: imx8mp-kontron: Fix LVDS clock frequency for DL device
    319787d352ae3 dt-bindings: vendor-prefixes: add Free Mobile
    3d94eed9fa437 rust: clk: document overflow panics in `Hertz` constructors
    e868789f4d6f6 ARM: dts: ux500: Convert HREF audio to audio-graph-card2
    b486d0dfd51a5 HID: Intel-thc-hid: Intel-quickspi: Use hid_safe_input_report()
    8836f2dbac0f8 HID: Intel-thc-hid: Intel-quicki2c: Use hid_safe_input_report()
    4f23351fbbc90 serial: sifive: fix off-by-one in console port bounds check
    dc41a967b4d0e serial: 8250_uniphier: Use devm_clk_get_enabled()
    d45fdbc01e054 serial: sh-sci: Unregister UART on sysfs setup failure
    2b0adb5ec8625 serial: sh-sci: Drop checking port type for device file{create, remove}
    2398e9e726cca RDMA/mlx5: Use DEFINE_RAW_FLEX for leftovers flow attributes
    05e53526d5ce1 serial: 8250: hub6: Add cleanup code
    4bfb351ab6a05 serial: 8250: Fix corner case for port matching
    ef33aa89f97e2 serial: 8250: fix compile error with hub6_match_port() when compiled as a module
    f90fba57a197c serial: 8250_hub6: add hub6_match_port()
    b196ddb4d76bf serial: txx9: Drop noop probe function and dangerous remove callback
    0ec1cda1a09c5 serial: msm: select PM_OPP
    c96e672a5fc61 media: staging/ipu7: release ISYS firmware resources on remove
    2e24fab782c4d media: i2c: ov5648: Fix a data race on state->streaming
    b81513a7ed7c9 swim: Don't search beyond the first data mark
    45e63edb03a67 swim: Revisit delays
    9669251132b0c swim: Check drive ready bit
    f90634794d770 swim: Deduplicate polling loops
    57e9024d75e0e swim: Remove redundant RELAX actions
    707011314e929 swim: Convert to blocking queue
    b2f91fb5087c4 swim: Fix buffer overflow
    5f677801d6102 swim: Don't use the mark register to read data
    369871e2edf62 swim: Check error register during sector read
    d6ba21647f721 swim: Simplify return value initialization
    91ccc54a18f87 swim: Check for CRC errors
    f8886982d6edc swim: Handle FIFO timeout error
    c65563d6dd8ec swim: Add track zero recalibration delay
    1fd7f95a02ce4 swim: Recalibrate when drive is probed
    de3cdf3db93ee swim: Don't start motor until medium is present
    19b19e686c7a4 swim: Enable clock divider only where appropriate
    40c388bcebbd8 swim: Refactor SWIM setup
    220336a84df40 swim: Configure parameter memory
    50e67f5e3982d swim: Perform ISM/IWM mode switching according to specs
    338b33944ce8f swim: Don't disable drive after every sector
    0a92dedb62c2a swim: Enable the drive when probing
    f5440ad794c34 swim: Select appropriate drive once only
    31914de597b8c swim: Assert strobe with stable outputs
    a6fb382415a32 RDMA/mlx5: Guard steering anchor resource destruction on create error
    6ee8cf2b388c0 crypto: ccp - kill v5 IRQ tasklet during teardown
    f923a7f104bf2 crypto: ccp - kill v3 IRQ tasklet during teardown
    54a7e3828df45 crypto: ccp - fix SFS ioctl race against device teardown
    4f734c393a611 crypto: hisilicon/hpre - remove dma_free_coherent on NULL req->dst in ECDH
    0ed83f691128d crypto: api - Fix DUP_FIRST crash on unregister
    4bbef7502bb77 crypto: starfive - propagate clock and reset errors
    cad6660292395 crypto: starfive - handle clock enable failures
    8fad32307f689 hwrng: starfive - propagate clock and reset errors
    e676b1bb9f3b3 RDMA/siw: Fix qp use-after-free in siw_get_base_qp()
    b63c7cbaaedc0 RDMA/mlx5: Fix RQ resource reference leak in mlx5_ib_wq_event()
    46f4a6d8936a6 RDMA/cxgb4: Fix skb reference leak in rx_pkt()
    9a13530a4ab53 RDMA/cxgb4: Fix neigh reference leak in rx_pkt()
    c14dcea70fcf5 RDMA/irdma: check vport device allocation
    1d88864ddccac wifi: rtl8xxxu: free RX skb when URB submission fails
    1bb189fdbfa7f x86/pvh: Really inline memcmp() and memset() to fix unbootable VMs
    d00c1b99af1fc x86/asm: Group inline string functions
    504045783f7de x86/asm, x86/boot: Carve out inline memcmp() into a separate header
    ff9d2fc08acb6 x86/asm: Introduce inline memcpy and memset
    ea6b351f7a017 x86/boot: Remove redundant "cc" clobber in memcmp() and document it
    71793011235a5 ASoC: amd: acp3x-es83xx: Switch to use acpi_bus_get_primary_device()
    4ebebcdb72cff ASoC: amd: acp-es8336: Switch to use acpi_bus_get_primary_device()
    17b83bd12b1c9 ata: pata_parport: fix parport attach idr_alloc for
    753760684706f RDMA/irdma: Use kvzalloc for lvl2 leafmem allocation
    377d93c813e3d arm64: dts: ti: k3-am62-verdin: fix main_gpio0/main_gpio1 line names size
    f4fab02047c84 regulator: mp886x: fix pontential division by zero
    2d8f1b7c0be9f regulator: mp886x: check get_voltage_sel() return value
    073f249f51f7a leds: flash: Prevent using uninitialized variable in flash_fault_show()
    819a2e4ec2efb leds: st1202: Cap the channel current in st1202_led_set()
    2db03bca6c344 leds: st1202: Honour max_brightness when blinking
    2b0ac83a311ba leds: st1202: Clear unused pattern slots in blink_set()
    e864466082a7f leds: st1202: Do not set brightness from atomic context
    484f13fc8c23d leds: st1202: Take a reference on the LED firmware node
    348284eed5a22 leds: st1202: Program the channel current for hardware patterns
    e71f48284e3c8 leds: st1202: Spell out the phase-shift configuration bit
    66acd4be07827 leds: st1202: Add hardware-accelerated blink support
    f98902a4d98c4 leds: st1202: Scale pattern brightness to the 12-bit PWM range
    dafe68325d3a2 leds: st1202: Name pattern index variables consistently
    a7fb2ca1c548d leds: st1202: Clear unused pattern slots in pattern_set()
    249f3db044e6e RDMA/irdma: Fix erroneous -ENOMEM for large MR registration
    85caadfe7594e RDMA/core: Fix partial copy of IPv6 flow_lbl in LAG hash skb
    4c6ef6508d6b9 perf annotate-data: Show the sample count in the data-type browser
    56bc7e545b40e leds: lm3692x: Fix regulator/gpio leak and wrong enabled state on last write failure
    aba9b5d966236 perf build: Remove leftovers of removed build options
    f31ebfe271a91 perf data ctf: replace libbabeltrace with babeltrace2-ctf-writer
    bc4cb07073a84 tools build: Deduplicate test-libunwind for different architectures
    61beee06815ed perf test: perf data --to-ctf testing
    b5bb662bbc471 perf check: Add libbabeltrace to the listed features
    a2eb5a37bda8e perf build: Check the version of the compiler that is used
    38f2aa031406d perf build: Use the given CC rather than clang in clang builds
    89a1c75615dc4 perf build: Only pass clang flags to CXX when CXX is clang
    d7477a22d539f perf symbol: Fix the build when demangling with libbfd
    98de320fc350c perf libbfd: Fix the clang -Wthread-safety build failure
    4f9ba75b4c664 perf test: Fix a leaked map reference in the arch dwarf unwind tests
    24ddc35d8d92b leds: pca9532: Check i2c_smbus_read_byte_data() return value
    979731d879f34 leds: lp8860: Fix device_node leak in lp8860_probe()
    47f5b21856845 mm/gup: honour FOLL_PIN in NOMMU __get_user_pages_locked()
    22144451431b8 md/raid5: give the io_unit slab caches per-array names
    45374730f8490 KMSAN: fix memset() when using fortify-source, again
    ae15c01c2f721 pstore: reject persistent RAM zones too small for the buffer header
    e3e1da144097c pstore: don't leave an ERR_PTR in the ramoops zone pointer
    df770f69f7a1f i3c: mipi-i3c-hci: Fix runtime PM violation in i3c_hci_free_ibi()
    7223b6bb96aeb i3c: mipi-i3c-hci: Restore controller state if i3c_hci_enable_ibi() returns an error
    6a3dfa37c5408 selftests/bpf: Clean up child when task_work__open() fails
    4d161a84565e5 bpftool: Compute map size of light skeletons at runtime
    d111a0822dfc1 bpftool: Generate skeleton for global percpu data
    e98e37af478ff bpftool: Make skeleton C++ compatible with explicit casts
    7e28c38547cef thermal/drivers/renesas/rzg3e: Fix race between set_trips() and get_temp()
    979b2d7ce173f thermal/drivers/renesas/rzg3e: Fix runtime PM handling of compare irq
    fe4c43add52bd thermal: renesas: rzg3e: Remove stale @trim_offset kernel-doc entry
    25c260e0d4379 thermal: renesas: rzg3e: make calibration value retrieval per-chip
    5156c4ab6432e drivers/thermal/renesas/rzg3e: Fix signed integer overflow in temp_to_code()
    f9a6352bcfcde thermal: renesas: rzg3e: make min and max temperature per-chip
    8f99303c4dd86 dt-bindings: vendor-prefixes: add vendor prefix for Nexperia B.V.
    63670312d62dc pmdomain: imx: Propagate SCU provider registration failures
    f846664707c9e fs/ntfs3: validate $SDH entry size in ntfs_insert_security
    bdd318f6aa415 fs/ntfs3: validate EA entry layout against ef->size in ntfs_read_ea
    5a3230dee7aca fs/ntfs3: fix valid_size not being updated in attr_allocate_frame()
    47d6383278282 fs/ntfs3: check INDEX_ROOT resident size before use in ntfs_read_mft()
    f1d99c4fa3e31 pinctrl: fix PINCTRL_SPPCTL=m
    ab9f32e30ac40 bpf, lsm: Reject writes into the BPF LSM program context
    ae824d1277c48 clk: starfive: jh7110: reject oscillator lookup errors
    10d9739e0792a clk: versatile: clk-icst: Fix node reference leak in of_syscon_icst_setup()
    1f38205c64f75 clk: raspberrypi: Handle cpufreq device registration failure
    147fb744eba7e dt-bindings: vendor-prefixes: add ESS Technology
    35031ba5b30b7 perf topdown: Don't require config1==0 for a slots event
    c71504612d039 perf arch x86 tests: Add test for topdown event sorting
    9a5a83a1271c0 perf auxtrace: Remove errno.h from auxtrace.h and fix transitive dependencies
    13da1e344b66d perf build: Remove NO_AUXTRACE build option
    4214422048407 perf build: Don't add NO_AUXTRACE if missing feature-get_cpuid
    44786a3c3724f perf tool: Add the perf_tool argument to all callbacks
    53cd5ea45858b ACPI: HMAT: preserve hmat_adist_nb notifier block
    8d3a9b0caa809 spi: mxic: fix ps_clk leak in runtime resume
    e4b2131c3b97b ASoC: ab8500: Skip digital microphone support on AB8505
    7abea6ebb4644 ASoC: ab8500: Remove the nonfunctional sidetone apply control
    9eb3b51d6a9e9 ASoC: codecs: ab8500: Use guard() for mutex locks
    0c33e01ee43e4 ASoC: codecs: ab8500: Remove suspicious code
    65211b917d12a ASoC: codecs: ab8500: convert to snd_soc_dapm_xxx()
    020adf3e34c4a ASoC: codecs: ab8500: use snd_kcontrol_chip() instead of snd_soc_kcontrol_component()
    eb15fb3971525 ACPI: CPPC: Validate the _CPC package header
    024bb06e25750 cxl/core: Skip einj_inject creation when devm_add_action_or_reset() fails
    db917e89b5e31 cxl/region: Create node access attributes for CFMWS-only NUMA nodes
    e47ea092ab3cc RDMA/uverbs: Drop restrack ref on ib_init_ucontext() failure in GET_CONTEXT
    5738bb08961e5 RDMA/restrack: Don't set RESTRACK_DD mark after a failed xa_insert()
    6aca113cd5e31 RDMA/core: Fix swapped list_add_tail() arguments in ib_add_sub_device()
    574c827b6a33a interconnect: qcom: use 64-bit SMD RPM bus votes
    86baf2e2ca48d interconnect: qcom: icc-rpm: Handle icc_link_create() failures
    29380340e9428 interconnect: exynos: Remove the PM QoS request on unbind
    7293191de9566 crypto: atmel-sha - reject initialization without a device
    2d542d1332979 crypto: qat - fix active_devs leak on crypto alg registration failure
    a851245badd97 cxl/core: Fix dport use-after-free via the einj_inject debugfs file
    6caa461024b46 cxl/port: Move dport RAS setup to dport add time
    b2a3bb0a84105 cxl/port: Move dport probe operations to a driver event
    9a7dc7532a509 cxl/port: Move decoder setup before dport creation
    4472f7d32ecb0 cxl/port: Cleanup dport removal with a devres group
    65c1de96823ae cxl/port: Reduce number of @dport variables in cxl_port_add_dport()
    efed165a953c4 cxl/test: Add support for acpi extended linear cache
    093417edfa792 cxl/port: Fix uninitialized coordinates reported for RCDs
    454c208fa165f cxl/pci: Skip reset detection for DVSEC emulated decoders
    5aad1fde9ffe2 kconfig: fix extra output from savedefconfig on out-of-range defaults
    79e488e1e5ea0 PCI: dra7xx: Fix clock enable leak on probe failure
    7d692077b2f82 PCI: dra7xx: Remove device links to PHY
    89f1f4588358d rcu: fix shrink budget underflow in lazy_rcu_shrink_scan
    c5c9a4fbd7023 rcu/nocb: Remove unnecessary WakeOvfIsDeferred wake path
    48d3184763378 libbpf: Reject local struct_ops bitfields before data access
    cea19343fed57 dt-bindings: interrupt-controller: chrp,open-pic: Fix dangling reference
    4dd5a786e6855 dt-bindings: interrupt-controller: chrp,open-pic: Typo s/pci/pic/
    ed07dea8e6144 accel/amdxdna: Set HMM_PFN_REQ_WRITE for writable BO faults
    6209cee5c9616 accel/amdxdna: Fully initialize map structure before registering notifier
    03d7c11d728f1 ata: sata_dwc_460ex: Don't enable interrupt if libATA core registration fails
    7c806bd940353 drm/amdgpu/atom: bound the VBIOS date, part number, version and build getters
    226a362f0dbb9 drm/amdgpu: bounds check ATOM IIO table parsing
    1aefcbe6f20e8 drm/amdgpu: Print full vbios info
    f6008ac992379 drm/amd: Add correct prefix for VBIOS message
    5ad40ed9d6888 drm/amd/pm: bound SCLK FCW range entries to the table size
    05c4aee6b1eae clk: milbeaut: Return divider update timeouts
    0ec5a9ee01a00 clk: si521xx: correct the SI52147 OF output enable map
    d9d9b05524a10 spi: virtio: fix max frequency setting
    f4fb32d8a9aba ASoC: SOF: amd: fix amd_sof_acp_probe() error unwind ordering
    939a0f3a4f9a0 ASoC: SOF: amd: fix amd_sof_acp_remove() teardown ordering
    a8c18ee33f589 kernfs: don't hold kernfs_rwsem across dir_emit()
    b324cca5c98aa kernfs: don't repeat or skip an entry when readdir resumes
    d44368147ba5f kernfs: make directory seek namespace-aware
    30f229522a99f kernfs: pass struct ns_common instead of const void * for namespace tags
    58d538ea9c854 kernfs: don't hold kernfs_rwsem across notification delivery
    58a851e4fa092 md/raid5: reject a per-device size smaller than one chunk
    1acc56bd8896f md/raid5: setup_conf: Fix null-ptr-def in error handling path
    d59da066617f6 md/raid5: reject raid4/5 arrays with too few disks
    57926a227a2d6 md/raid5: don't BUG() on an inconsistent reshape state from the superblock
    85769c30a466d md: reject v0.90 arrays with too many devices
    65b2f76974c76 md/raid10: fix missing wakeup in wait_barrier_nolock
    9628fadef1a69 selftests/bpf: Wait for links to come up in lwt_ip_encap
    6b1a74ae9038a staging: iio: adc: ad7816: Fix DMA safety issues in SPI transfers
    501d360d899ae scsi: pm8001: Fix SATA FIS offset in struct hw_event_resp
    bccd7689ee744 ASoC: SOF: imx: Prevent stack OOB read in DSP panic dump
    bd00c17ecf945 ASoC: rt1015: make control calibration failures observable
    4e9471adeecc3 ASoC: codecs: rt1015: convert to snd_soc_dapm_xxx()
    3c4cd94e79d12 pinctrl: stm32: Drop the nonexistent CONFIG_MACH_STM32MP25 from the STM32MP257 default
    d88355a7b06df cxl/port: Bound switch decoder target array access by nr_targets
    bae618927c5c1 cxl/hdm: Restore commit_end when decoder enumeration fails
    6947021bad785 cxl/hdm: Make switch decoder target parsing endian-safe
    d78f2bbb536a6 cxl/hdm: Reject switch decoder interleave ways that overflow targets
    39eedeb042ba0 ACPI: tables: handle failed initrd override mappings
    2fa5147ef82a0 arm64: dts: mediatek: mt8173: Fix MFG_ASYNC power domain clock
    c02d21f42d531 crypto: eip93 - fix ssl mac bit field definition
    5147b4d0500c5 mm/gup_test: report actual pinned bytes
    fe052c6cf477f mm/gup_test: safely calculate GUP batch size
    5fd56e3b82866 mm/gup_test: reject wrapped user ranges
    529a5c0beb0b3 fs/ntfs3: reject FS_IOC_SETFSLABEL on readonly mounts
    f47f4fb456070 ntfs3: fix out-of-bounds read in ntfs_read_mft()
    12564b689ddec wifi: rtw88: sdio: zero the padding added to a TX transfer
    ac3991ec7c3b0 platform/x86/intel/vsec: reset state before re-enumerating
    91148400479c3 loadpin: Fix stale KEXEC_VERIFY_SIG reference in documentation
    df319b2d9f4e6 dmaengine: mv_xor: kill tasklet on channel add error path
    f3ec8e2622f50 remoteproc: core: Set trace buffer name for diagnostics
    d364de89e2e70 block: Fix the thaw_bdev reference in bdev_freeze() kernel-doc
    39d9104aa48d9 media: i2c: ar0521: remove duplicate media entity cleanup
    502a0c757980a RDMA/uverbs: Make CQ handle mandatory for WQ creation
    718fe137c0057 RDMA/rxe: Use validated num_sge in local buffer
    8f3b1ea5a90e4 memory: emif: fix device_node reference leak on np_ddr
    4c7b11bbc6b88 phy: cadence: Sierra: Do not modify register when getting parent clock
    f74a4a177600d phy: hisilicon: hi3670: Fix OF node and device reference leaks
    b6f33bd539e60 memblock: reject non-page-aligned reserve_mem regions
    f29debdaa6892 firmware: imx: dsp: fix mailbox channel leak on kasprintf failure
    c602d781630a5 f2fs: quota: fix stale lock holder on remount failure
    2685883657ae1 wifi: wfx: fix use-after-free of the cooling work on device removal
    7ef945d722ee5 mtd: spi-nor: spansion: Remove s25fs256s0
    07b7dae3d7bc0 wifi: mac80211: don't reset the TXQ scheduling round number
    ee7174e4051b0 wifi: mac80211: Fix the return value in mesh_path_add() kernel-doc
    38ff243d273f5 arm64: pi: Run the source checker on the libfdt objects under C=2
    a9196fb0f0ed5 microblaze: Pass -m{big,little}-endian through KBUILD_CPPFLAGS
    5ae62a6d48e92 microblaze: uaccess: Zero out destination on failed get_user()
    737edf5ce4af0 fs/ntfs3: zero frame pages on read error
    c8bfe7855234d ntfs: Do not kmap page cache pages for compression
    27b180cb35421 fs/ntfs3: update ctime only on successful setxattr
    815ab354f4b53 fs/ntfs3: take run_lock when freeing offs_folio in ni_decompress_file
    dee68e686598c libbpf: fix log level propagation for light skeleton loaders
    e6a27fc48afd8 regulator: qcom-rpmh: Fix the return value in rpmh_regulator_vrm_get_optimum_mode() kernel-doc
    8a6e91237e9a5 perf header: Fix potential memory corruption in cpu_cache_level__read
    134b5df912a79 clk: sunxi-ng: sun55i-a523-r-ccu: Use P-only clocks for timers
    4ab3ed7e7fd1a clk: sunxi-ng: sun55i-a523-ccu: Use P-only clocks for high-speed timers
    63436027fc724 clk: sunxi-ng: sun55i-a523-ccu: Use M-only clocks for MBUS, IOMMU and DRAM
    5e6bf3edb5962 clk: sunxi-ng: div: Add feature support to M clock macro
    d90777e64b8cd cgroup/dmem: Fix eviction helper reference in dmem_cgroup_try_charge()
    9938f80b7d7f3 ACPI: video: Fix backlight unregistration ordering
    615db7a9c7130 ACPI: fan: Fix memory leak due to leftover devm_kcalloc() argument
    e9972ef6172ee ALSA: control: Fix virtual master creation reference in kernel-doc
    70e410a3a64bd virtio_pci_modern: move avq cleanup from reset to del_vqs
    b14d8009ec7cd virtio: synchronize callbacks after device reset
    51a568f8e4dce gfs2: Fix the return value in gfs2_get_link() kernel-doc
    3d743a138de08 ata: libata-scsi: Fix ata_scsi_hotplug() reference in kernel-doc
    5d5316044fdce spi: Fix the return value in spi_new_ancillary_device() kernel-doc
    522ae5e598406 clk: s2mps11: Propagate OF provider registration failures
    b1ce1299afaec clk: rs9: Add clock index range check to rs9_of_clk_get()
    7d5209afb9666 clk: mediatek: reset: Fix device registration kernel-doc
    4a5ae07e0ab12 x86/svm: Avoid sign extension of SVM_EVTINJ_VALID in 64-bit expressions
    1a3404c8df404 arm64: dts: ti: k3-j784s4-j742s2-evm-common: Set ACSPCIe refclk to MAIN_PLL2_HSDIV4 for pcie1
    86aedb93548aa ARM: dts: imx7-tqma7: correctly specify PMIC voltage constraints
    29c6c52b196c4 bpf: Fix program BTF use-after-free in sleepable programs
    b0305e8202cd7 ARM: dts: stm32: fix vdda supply for onboard hub on stm32mp135f-dk
    69d095fd8dd07 ARM: dts: stm32: fix vdda supply for onboard hub on stm32mp157c-ev1
    f8ccdf9ff238d ARM: dts: stm32: fix vdda supply for onboard hub on stm32mp15 DK boards
    223cad520280c HID: i2c-hid: Unfollow the panel on shutdown
    4c202dd76dba9 ARM: dts: stm32: Drop bias-disable from STM32MP15xx DHCOM SoM sdmmc1_b4_pins_a
    349312acadb5f PM: runtime: Only queue an idle check for RPM-linked suppliers
    3b38cd2dd9a8a cpuidle: teo: Do not return a disabled idle state
    30f1401a9c4be ARM: dts: stm32: add LTDC / DCMIPP access controller for STM32MP135
    5dd3a3dbc30b5 ARM: dts: stm32: fairytux2: change stdout-path baud rate from 9600 to 115200
    def006534ebb8 ARM: dts: stm32: lxa-tac: change stdout-path baud rate from 9600 to 115200
    3a803c9132f00 ARM: dts: stm32: lxa-mc1: change stdout-path baud rate from 9600 to 115200
    ada90b4c58666 cpuidle: menu: Do not return a disabled idle state
    644811e1bd5b8 cpuidle: menu: Remove single state handling
    7643985a840e7 cpuidle: menu: Remove incorrect unlikely() annotation
    72bea757bd4cd firewire: core: remove unused link field in fw_packet structure
    d22b08a894ca6 firewire: cdev: Fix FW_CDEV_IOC_CREATE_ISO_CONTEXT references in kernel-doc
    a51779512fd1a thermal: gov_power_allocator: Fix NULL pointer dereference in update_tz()
    8c99754b81b3f ACPI: glue: Fix up and adjust acpi_unbind_one()
    e8e6de4e7dfa2 ACPI: glue: Carry out companion lookup under bus_type_sem
    cea217b900141 gfs2: Fix journaled truncate range end offset
    8e81ebafcd7b1 memory: exynos5422-dmc: handle clock enable failures
    c733fd2615c8f crypto: lskcipher - preserve state across unaligned chunks
    d76146f7693ae crypto: mxs-dcp - handle zero-length skcipher requests
    59d6120af151a crypto: rsassa-pkcs1 - reject undersized keys when verifying
    6b3a96beef809 crypto: rsassa-pkcs1 - reject undersized keys when signing
    5e2e4b4f3ab5e crypto: qat - release instance on DH fallback allocation failure
    ae9ea939ad52e crypto: qat - avoid OOB read when stripping RSA leading zeros
    be4131f3538ae crypto: amlogic - Fix DMA memory leak in cipher error path
    b92bbb6dc9c14 ip_tunnel: use WRITE_ONCE in ip_tunnel_encap_setup
    7603bbff6186e sit: fix UAF in ipip6_tunnel_del_prl()
    13cf056b354dc arm64: dts: qcom: sm7225-fairphone-fp4: Disable PMK8350 PON
    946892e379ac9 regulator: ab8500: Propagate mode enable read errors
    a87b4df745d6d regulator: ab8500: Test dedicated enable bits only
    54b056912d181 regulator: ab8500: Treat cut 1.0 VAUX3 as fixed
    67a4d4e8245a5 regulator: ab8500: Handle AB8505 VINTCORE selector 7
    de0eb404af244 regulator: ab8500: Add AB8505 VAUX3 3.05 V setting
    5ae861efddbb5 regulator: ab8500: Remove stale expand_register kernel-doc entry
    0571e58e39fdd regulator: ab8500: Fix AB8505 VANA voltage selectors
    ce407cd9ae527 PCI: endpoint: pci-epf-vntb: Serialize virtual PCI bus scan
    665d22d152358 dmaengine: dw-axi-dmac: Fix CH_CFG2 channel priority position
    34cb07e72eee1 dmaengine: dw-axi-dmac: Fix LLI dump out-of-bounds access
    b7c97cc656d52 dmaengine: dw-axi-dmac: Fix AXI burst length encoding
    6e0781f9e929c dmaengine: fsl_raid: zero CF descriptor pool allocations
    59093ab344fd3 usb: gadget: f_mass_storage: ignore class requests while inactive
    431f2b56e35ab usb: gadget: composite: avoid warning on aborted delayed status
    14633928a8b29 firmware: arm_scmi: Fix error path leak in scmi_raw_message_send()
    736531bbd3373 firmware: arm_scmi: Don't reuse raw xfers with async_done still armed
    8b20e1481bcb2 firmware: arm_scmi: Protect xfer->async_done with xfer->lock
    4c9d160f8ed1f dmaengine: sprd: use clk_bulk API to fix clock imbalance
    97b19b6032235 usb: musb: da8xx: depopulate OF children on probe failure
    108bb6f078abe usb: musb: da8xx: depopulate OF children on remove
    9a5e3f50a597e usb-storage: alauda: fix out-of-bounds zone index
    65c6ed7ecedfe usb-storage: alauda: check the return value of alauda_read_map()
    a6365633f9964 usb-storage: alauda: do not do DMA from the stack
    c3cee61e9a3b0 USB: pci-quirks: Release EHCI device reference
    389b1a6cfe558 USB: usbmon: fix null-ptr-deref in mon_bus_remove() when mon_bus_init() fails
    3d74e92e60415 usb: image: microtek: stop SG processing after transfer errors
    8cb0fda4508e4 RDMA/hns: Fix GID capacity loss in 64K system
    60e8de9e75877 RDMA/hns: Limit gmv_entry_num to avoid memory waste
    9b683449be1fb PCI: xgene: Use managed clock for PCIe controller
    f1162e55f23bb arm64: dts: mediatek: mt8188-geralt: Enlarge SCP core0 memory region
    450dc155339bc kernfs: fix up the unlocked attribute reads on the creation paths
    6aa47e41cd402 efi/libstub: Fix efi_set_event_at() parameter documentation
    c5a2cabfe191b iio: imu: adis16400: Check return value of spi_setup()
    0b73e2cb02e89 iio: accel: kionix-kx022a: Fix IPOL macro name
    e10d30c317782 scsi: mpi3mr: Fix NULL pointer dereference on PCI error recovery
    ec106dc1770ea scsi: mpi3mr: Fix use-after-free of the firmware event workqueue
    c05c3c4c3aa0f scsi: mpi3mr: zero out diagnostic buffer status memory
    f6116eca632f6 scsi: mpi3mr: Fix out-of-bounds read in PCIe topology change events
    3d858ac76ace4 scsi: mpi3mr: Fix buffer overflow in the BSG target device map
    fad43bd324832 scsi: mpi3mr: Fix out-of-bounds phy array access on link change
    6a7a4af377e1a scsi: mpi3mr: Fix out-of-bounds read of event data
    5ac574dc76663 scsi: mpi3mr: Rename log data save helper to reflect threaded/BH context
    0f51f1e721e51 scsi: mpi3mr: Fix out-of-bounds read in SAS topology change events
    723208317e999 scsi: mpi3mr: Fix target device reference leak in device removal handshake
    de519bc7931a5 scsi: mpi3mr: Fix out-of-bounds bitmap access during device removal
    20d97fa4b9c31 scsi: mpi3mr: Fix out-of-bounds sense buffer access
    86681d429db43 scsi: mpi3mr: Fix out-of-bounds reply frame access
    7a4044f890fc3 scsi: mpi3mr: Fix buffer overflow when caching log data
    de4e575e7e586 scsi: mpi3mr: Fix target device reference leak in BSG task management
    e762e345b1705 scsi: mpi3mr: Fix I/O block counter leak on admin request post failure
    c29c1bbb3bfd0 scsi: mpi3mr: Fix out-of-bounds read when copying BSG MPI requests
    a3b7e1ced622a scsi: mpi3mr: Fix buffer overflow in BSG passthrough request copy
    4cd8b41d175a0 power: supply: bq2515x: Propagate charge-enable read errors
    bc7a41070cf7a dt-bindings: power: bq27xxx: bq27z561: allow interrupts property
    e090740670e31 power: supply: bq24190_charger: use the wake irq API
    27db98294289f power: supply: mm8013: Publish the OF module alias
    c01b98d84dc59 power: supply: mp2629: Use the full batt_impedance_compensation name in the ABI document
    5bc468de6722d cpufreq/amd-pstate-ut: Fix amd_pstate_ut_check_freq failure with 'Requested CPU Min frequency' BIOS option
    8d95e816cfcac selftests: net: csum: filter packets by source address and port
    5378e39c4abe7 wifi: ath12k: Free allocated external IRQs on request_irq() failure
    b135c6a865df2 wifi: ath12k: Free allocated CE IRQs on request_irq() failure
    387194e76fd00 wifi: ath11k: fix locking problem in ath11k_dp_rx_tid_del_func()
    a0fba2d67a5a2 wifi: ath11k: modify null check logic in ath11k_ce_rx_post_pipe()
    b05ca8e0cf756 ACPI: utils: Adjust message printing macros for ACPI objects
    c5365ad949952 ACPI: glue: Rework the success message in acpi_device_notify()
    e6a5feec2edeb ACPI: glue: Reduce debug noise from acpi_device_notify()
    fac8a5840ab04 ACPI: scan: Stop calling acpi_bus_init_power() early
    bea269f9a215f ACPI: PCI: Introduce acpi_dev_get_pci_dev()
    98338270a1260 ACPI: PM: Drop parent state update from acpi_device_get_power()
    3a4ffbb197649 ACPI: button: Add lid_init_state quirk for Razer Blade Stealth 13 (Early 2020) RZ09-0310
    d5f8d23ceebb3 ASoC: nau8822: keep regcache offline while supplies are off
    8bd787bdbbf48 ASoC: codecs: nau8822: add support for supply regulators
    295a38211b1f5 ASoC: codecs: nau8822: convert to snd_soc_dapm_xxx()
    5fd0548837f28 dmaengine: zynqmp_dma: drop redundant label
    a46a5393c1eab dmaengine: xilinx_dma: Move descriptors to done list based on completion bit
    24a8ee829c4dc dmaengine: xilinx_dma: Fix MCDMA descriptor fields based on DMA direction
    1cfd0a9ffd094 dmaengine: dw-axi-dmac: convert clock handling to clk_bulk API
    74ecb40ecc33e dmaengine: zynqmp_dma: Fix chan probe/remove error handling
    4ecde38900c24 dmaengine: img-mdc: Fix runtime PM usage counter leak
    f726c737b3ad9 dmaengine: mediatek: hsdma: fix runtime PM leak on init failure
    f0908a5cb329c dmaengine: at_hdmac: Fix use-after-free by proper tasklet cleanup
    8018040c732db dmaengine: sun6i-dma: Fix use-after-free in error handling paths
    58d41e43136db spi: amlogic-spisg: check clk_prepare_enable() return value
    5682a62d9753f ASoC: sta32x: make power restoration transactional
    c02ab027a8238 ASoC: codecs: sta32x: convert to snd_soc_dapm_xxx()
    a87b6c419e3d6 ASoC: codecs: sma1307: validate setting firmware layout
    02d403a30f3ec mtd: spinand: Fix spinand_manufacturer_ops kernel-doc
    c4a16d74099fc libbpf: Fix array comparison in BTF dedup
    12a62e268ae33 perf bpf: Fix up build failure due to change of btf_vlen() return type
    191517b401ccd EDAC/i10nm: Fix Granite Rapids ADXL MC mapping
    bcf7351202645 selftests/sched_ext: Handle CPU hotplug write failures
    bd766beb93b55 pwm: lp3943: fix NULL pointer dereference for an unconfigured channel
    4227fd840f3f8 ASoC: mediatek: mt6797: fix wrong unwind order and error code in enable_clock
    0a329bd8e73a6 ASoC: mediatek: mt8186: Fix MCK error handling
    9f44d89f1d9d2 ASoC: mediatek: mt8186: Fix APLL enable error handling
    445cdc43a950a ASoC: mediatek: mt8186: Fix AFE clock error handling
    731cb9e15fcee ASoC: mediatek: mt8186: Fix clock handling in mux disable path
    340024b439bca ASoC: mediatek: mt8186: Fix APLL mux setting error handling
    de1b655946dd0 mac80211: tx: Use info->flags in ieee80211_tx_h_select_key()
    65a2068a0812b pwm: mtk-disp: Fix period readback
    1d33270042dda virtio_ccw: always take irq_lock in the classic interrupt handler
    2d3c6b0883146 virtio_ccw: fix synchronize_cbs() after interrupt fallback
    751b7f2e0cce6 arm64: dts: mediatek: mt6893-pinfunc: Fix pinctrl header path
    a88d2f30003d1 arm64: dts: mediatek: Add #{address,size}-cells to Chromium-based /firmware
    826be00308a66 ASoC: fs210x: report register restore errors
    6e6b4a689c311 ASoC: es8389: report resume restore errors
    1bc3495c95dbd ASoC: codecs: ES8389: Modify volatile_register
    b814ca54481d5 ASoC: es8375: report resume restore errors
    d08251774ef95 ASoC: es8326: report resume restore errors
    03df2e1a5f935 irqchip/gic-v3-its: Don't WARN on LPI free allocation failure
    21a1519dd996f drivers/base/node: fix UAF on device_register() failure
    c55471c29b47d pwm: loongson: Reload PWM configuration through counter reset
    b6c4b6b54894d ABI: sysfs-class-infiniband: Drop the entries of the removed qib driver
    990237f2e68f3 gpio: crystalcove: add missing MODULE_ALIAS()
    da9195a710a23 RDMA/irdma: Preserve fast-registration IOVA on 32-bit
    2984400cb357f perf trace: Fix error checking in btf_struct_scnprintf()
    1e2c87fc41cb3 remoteproc: imx_rproc: Allow mappings ending at region boundary
    5c472c076bf64 spi: mtk-nor: fix runtime PM usage count leak in probe error path
    f2c89bd56419f ACPI: APEI: GHES: Bound AER info copy and sanitize software metadata
    cb567ce5e4c77 efi/cper: Read only validated fields in cper_mem_err_pack()
    edbb0bd832d5e ACPI: APEI: GHES: Validate CXL protocol error section length before RAS cap copy
    943a4fc06dade ACPI: extlog: Defer CXL protocol error handling to avoid lock inversion
    08201582377c4 ACPI: extlog: Trace CPER CXL Protocol Error Section
    6631db37b31ce ACPI: APEI: GHES: Add helper to copy CPER CXL protocol error info to work struct
    fec51f14f1613 ACPI: extlog: Trace CPER PCI Express Error Section
    91167e0c1f0e8 ACPI: extlog: Trace CPER Non-standard Section Body
    9df5e1b437d5c ACPI: APEI: GHES: Bound CXL event record copy to the firmware section length
    32be865907449 ACPI: extlog: Validate elog record length before walking sections
    17b3fd50e49fd efi/cper: Reject an error status block length that wraps a u32
    a013702fc1d40 efi/cper: Reject CPER records with an out-of-range error_data_length
    691acc6f76ce2 regulator: mp886x: fix vsel_mask
    dacde4bfb0e37 spi: amlogic: spisg: Fix the incorrect keep_ss of the last descriptor
    c060b90ee665c spi: amlogic: spisg: Fix transfer size limit and timeout handling
    f5232a587a43e selftests/bpf: make cmdline_contains stricter
    2fcae07a547d5 cxl/fwctl: Propagate feature RPC delivery errors
    92e896704248c cxl/features: Reject feature offset that overflows 16-bit field
    51f417454ae16 arm64: dts: ti: k3-j722s-evm: Switch audio codec clock from audio_refclk1 to external clock
    587f8b6879aeb arm64: dts: qcom: purwa: Drop the Hamoa workaround for PDC
    82af731dd7137 memory: brcmstb_dpfe: validate firmware section sizes
    0d303a0b84b30 irqchip/riscv-imsic: Use GENMASK for base address masks
    e909934845a90 wifi: mac80211: fix swapped fq_overlimit/fq_overmemory in aqm debugfs
    c1dedf447161a crypto: asymmetric_keys - fix OOB read in pefile_parse_binary
    5fe59252793e5 hwrng: cctrng - Fix runtime PM usage counter leak
    bf05a8b721776 wifi: wfx: fix possible device hang during init
    11a03d285ab55 wifi: mac80211: fix IEEE80211_TX_CTL_REQ_TX_STATUS mixup
    15a6868566265 wifi: mac80211: drop encap offload frames with a tainted key
    f184e505d21d0 wifi: mac80211: don't send encap offload frames unencrypted
    8d0cfc6882c17 wifi: mac80211: fix key selection for encap offload frames
    9bbf1f30feaee wifi: mac80211: fix unauthorised port check for encap offload
    d18336c3f8931 wifi: mac80211: don't seed an S1G sta's last_rate
    07d17baa02a44 selftests/pidfd: fix PPID values in error message
    fa88223e55f85 selftests/clone3: tighten CLONE_CLEAR_SIGHAND conflict test
    bc94d4d5a346c arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible
    815cb5f33deb5 arm64: dts: broadcom: bcm2712: adjust display status
    c2f83cb155c24 arm64: dts: broadcom: bcm2712: Move non simple-bus nodes to root level
    a1bd2fbb20c68 arm64: dts: broadcom: bcm2712: Add V3D device node
    e5db4a056855d wifi: ath11k: unregister PM notifier on QMI init failure path
    64419caf3fa51 wifi: ath11k: fix NULL dereference in ahb remove when QMI init incomplete
    d1e25ba2533a6 wifi: ath11k: fix sporadic WLAN initialization failures
    bb4852464b67f wifi: ath11k: disable interrupts during firmware crash recovery
    57d6e53fc0260 wifi: ath12k: signal regd update completion when reg event is dropped
    f19a380619aa0 clk: Use the generic OF phandle parsing in only one place
    476c2c77ce88d RDMA/hns: Fix missing CQE when UD QP use different SL
    086eda899e86e dmaengine: fsl_raid: avoid free_q underflow in free_chan_resources
    e6623258abf66 dmaengine: fsl_raid: don't invoke client callback under desc_lock
    9a74787f681ba PCI: endpoint: pci-epf-vntb: Pass PF/VF number when BAR programming
    4e9782abfe9b3 bpftool: Set BPF_F_XDP_DEV_BOUND_ONLY flag non-destructively
    afe042f63727b x86/crash: Reserve elfcorehdr for CONFIG_NR_CPUS, not CONFIG_NR_CPUS_DEFAULT
    0ec07b702ddaf arm64: dts: imx95: Avoid 32-bit PCIe window System RAM overlap
    157cf06b8b084 remoteproc: imx_dsp: Acquire runtime PM before adding carveouts
    47c142634d894 remoteproc: imx_dsp_rproc: Drop extra space
    d5c2872a5f024 dlm: fix variable key length lookup
    35d6a8cf1b886 dlm: fix buffer overflow from negative len in dlm_search_rsb_tree
    11c4327896711 dlm: fix NULL pointer dereference in dlm_dump_rsb_name()
    9ae32cfbcb62a dlm: validate lock modes in recovery messages
    50d009b11386d sched/core: Don't steal a proxy-exec donor
    ff6c4355b1bec fuse: fall back to copy_splice_read() on FOPEN_DIRECT_IO
    acb9aa0664bb6 sched_ext/scx_flatcg: Make cgv_node_less() wraparound-safe
    63df353a24ea7 wifi: rtw88: debugfs: don't vzalloc(0) when rsvd_page is read unconfigured
    ab8c19d315c0e cxl/ras: Pass the PCI device's struct device to match_memdev_by_parent()
    fcbde22aa0c88 arm64: dts: rockchip: Correct Device Orientation on Gameforce Ace
    da4fe16e6c508 soundwire: intel: initialise quirk_mask before reading it
    d370cedaaad61 microblaze: prevent ptrace writes to MSR and pt_mode
    de4cf85ff399d microblaze: CCF: fix refcount leak
    ccbce4a400b3c clk: fix self-consuming provider module pinning
    455c9a2a1e5a7 staging: octeon: schedule the TX cleanup tasklet every 1024th packet
    95cc851587e1c staging: rtl8723bs: disable SDIO function on block size failure
    3bb15c7863fd8 staging: rtl8723bs: remove unused private debug counters
    8f20ec9a8aad2 platform/chrome: cros_ec_proto: Fix deferred response
    7c00f8a39f299 soc: qcom: apr: clean up failed service registrations
    80dcb22ff663c spi: omap2-mcspi: Remove unbalanced pm_runtime_put_sync() calls
    5149a817cddaa pwm: renesas-tpu: Fix runtime PM reference leak
    f5e0928529fde ASoC: wcd-mbhc-v2: Fix incorrect properties names and typos
    3b77997350a82 lsm: don't call security_backing_file_free() multiple times
    5461e96d2dea2 dt-bindings: clock: qcom,milos-videocc: Add missing power-domains support
    e343c09aded37 dt-bindings: clock: qcom,milos-camcc: Add missing power-domains support
    23565012415ad dt-bindings: clock: qcom,milos-camcc: Document interconnect path
    878a95a023735 remoteproc: xlnx: Initialize mailbox work before requesting channels
    457264a8e93fb cxl/mce: Avoid alias page retirement for corrected errors
    0a407fc36d8d1 arm64: dts: qcom: sdm845-sony-xperia-tama: Fix Bluetooth UART pinctrl
    cba866bf22c2d remoteproc: qcom_q6v5_adsp: Fix double jiffies conversion in adsp_start()
    f4bffefa04a38 dt-bindings: display: panel: samsung,s6e8aa5x01: Allow common properties
    2395b96f8f5d0 perf jitdump: Validate unwinding sizes against record payload
    b3b7f7dc497fd perf jitdump: Validate sym string NUL-termination in code load
    c3161072b4987 perf jitdump: Validate debug entries on native (non-swap) path
    4cb6343a595e9 perf jitdump: Use dirname() return value in jit_open()
    9815bc570b741 perf: replace strcpy() with strncpy() in util/jitdump.c
    f6c6a7014607e perf jitdump: Free event in jit_repipe_code_move()
    394897ee677b2 perf jitdump: Fix funlockfile on unlocked stream in jit_open() error path
    97011cb21a758 perf jitdump: Check snprintf return before computing header size
    9ab78dccc0f62 perf jitdump: Bounds-check debug entry byte-swap loop
    7299dc785dbac perf jitdump: Prevent integer underflow in debug info size calculation
    100898f5bbacc perf jitdump: Validate code_size against total_size in code load
    5a2be0b7c20e0 perf jitdump: Fix debug_data and unwinding_data leaks
    a08aadb282b94 perf jitdump: Fix extended header read that always fails
    f56d16819e7e3 kexec_file: stop the top-down search before it underflows
    433ebb9b384e1 ARM: dts: helios4: fix spi1 location
    eeda6091faddf ARM: dts: helios4: fix vbus-supply for USB2 PHY
    a55af7b107211 ARM: dts: armada-388-helios4: fix vmmc property name
    67aeaf8ed2e41 ARM: dts: armada-395-gp: drop unsupported SDHCI clock-frequency
    60e7b7aa45b82 ARM: dts: armada-385-clearfog-gtr: fix vmmc property name
    d568124afd4e8 ARM: dts: helios4: fix lm75 supply name
    1b4fbad3324b9 ata: pata_parport: Fix use-after-free in new_device_store
    101f00ed5038c iio: pressure: rohm-bm1390: Fix AVE_NUM initialization
    0feb38477d017 iio: temperature: tmp117: fix calibbias cache update on I2C write failure
    4b7f05ee20968 dt-bindings: iio: light: ltr501: Add missing ltr303 compatible
    b1abc55792d55 dt-bindings: iio: light: ltr501: Sort compatible enum array
    6965987989b17 iio: humidity: hts221: report available values via read_avail()
    9f6fe33a78269 spi: sh-msiof: propagate setup runtime-PM errors
    e926152456161 regulator: fixed: reject incompatible platform devices
    e7df174dace1f bpftool: Fix spurious batch file read error
    c4f037e38457e drm/vkms: Fix limited-range YCbCr to RGB conversion scaling
    f5e65ceb3defc gpio: pcf857x: implement get_direction()
    7880e414421f6 bpf: Reject oversized stream read buffers
    b16a7b33ca4fd drm/panthor: Take reqs_lock in soft_reset for clearing pending_reqs
    7690b5aeef349 bpf: Reject oversized bpf_stream_vprintk output with -E2BIG
    e813d670bf3a3 bpf: Return partial progress from bpf_stream_read on fault
    6f06d786b22c3 bpf: Fix stream capacity leak in staging path
    38c84f9748690 bpf: Roll back stream capacity when allocation fails
    df8733d11089d selftests/bpf: Allocate a larger timeout for connection
    560c1e374f9f4 libbpf: Avoid overflow in BTF.ext bounds check
    596d1ad61d1b4 drm: of: Fix drm_of_get_data_lanes_count_ep() return value documentation
    9c76c81a4d0e2 drm/omap: dsi: avoid sending bta sync all the time in writes
    5b6fc1945f23e bpf: sched_ext: Mark ops argument container pointer fields as trusted
    b55c42930025f drm/panfrost: Prevent division by 0
    a5e39569f1211 accel/qaic: reject BO sizes that overflow page count
    4e01fd0b3fc95 drm/komeda: Fix bits parsing of GLB_CORE_ID
    06f27382db2b2 x86/cpufeatures: Make X86_FEATURE leaf 17 Linux-specific
    0541affbdd632 serial: max310x: schedule tx_work directly from the IRQ handler
    e55d624403986 ALSA: hda/realtek: Enable mute and mic-mute LEDs on HP ENVY 17-cr0xxx
    1af9433e8804f ACPI: button: Enable wakeup GPEs for ACPI buttons at probe time
    dd6472e7aaef6 comedi: dt2811: fix shift-out-of-bounds in IRQ check
    6b5f7c695dbbb comedi: addi_apci_3xxx: fix subdevice count underallocation
    8a88208eed417 ovl: inherit FMODE_NONOTIFY when reading directory layers
    f49d40a699bda mm/shmem: fix accounting of swapin-error markers
    f7426011a3094 drm/amd/display: Reset DET of HUBPs without a plane before outstanding updates
    8c4a93bb97362 mm/shmem: make shmem_file() check the file's inode
    a944c95a59bb4 hdlcdrv: close the hardware driver once, and only if it was opened
    40be553e84f43 rose: disconnect sockets under their lock when a neighbour goes away
    c5c607777ca42 rose: clear the other half of a through route a new call takes over
    915874d0a97c7 rose: give loopback answers LCIs that calls cannot be given
    318b2f87e181d rose: refuse an empty message when the Q bit is included
    91cced5a94b0e rose: keep a socket unbound when connect() fails to autobind it
    f4a3141617964 rose: check the length of Restart Request and Diagnostic frames
    6577376d11c3f rose: change the loopback nodes under the neighbour list lock too
    73075ac0b1be0 rose: hold RTNL while a route is added or deleted
    a97767e69d208 rose: walk the neighbour list under its lock when a device goes down
    1acdf007989ff mm: fix deadlock of mremap() against UFFDIO_MOVE
    fdf83caaf9661 ASoC: qcom: q6apm: clear g_apm on driver removal
    7cc59fd0e4eab hwmon: (gpd-fan) Reset both fans to automatic on duo boards
    6593454779503 fork: take mmap_lock before copying mm_struct
    dcd4fd137baa6 mm/huge_memory: properly handle refcounted PUD mappings on fork
    a32881730dd35 fs/proc/task_mmu: fix missed VMAs when reading /proc/PID/maps and friends
    4e2c3931ed1eb mm/rmap: handle device-exclusive entries in folio_referenced_one()
    8cfa971222e43 mm/filemap: read mapping->a_ops->free_folio under i_lock
    265dfa2525817 mm/shmem: preserve allocation errors when swapping in large entries
    ff9f9a86b5b3e apparmor: fix query_data() output overlapping the lookup key
    a90b67c537cf4 apparmor: optimize current_label_crit_section() with needput
    206bc49a11037 mm/userfaultfd: compare exact registration modes before skipping
    a93f952807866 ksmbd: let the owner read and change the DACL when no ACE names it
    fbf982faa1128 quota: initialize dquot cache before mounting rootfs
    ecd61d838fa08 mm/madvise: preserve VMA_SOFTDIRTY_BIT when changing anonymous names
    ee78451d61ae0 sched_ext: Skip ops.set_weight() for disabled tasks
    a06269eb70053 sched/fair: Clear throttle state when leaving the fair class
    07d711b83698c sched: Fold sched_class::switch{ing,ed}_{to,from}() into the change pattern
    02425d221bd7d sched: Re-arrange the {EN,DE}QUEUE flags
    abb98f1c414f1 mm/vma: don't leak the charge for stack growth
    671d6e9b404f0 mm/vma: avoid losing atomic VMA flags when setting sticky VMA flags
    e3be92649ed37 drm/amdgpu: don't walk the CS chunks when allocating them failed
    db30bc106bc91 hwmon: (tmp108) Fix initial conversion delay and wait until ready
    019a361e9830b hwmon: (coretemp) Fix 32-bit jiffies wraparound in show_temp()
    074520a823ecd hwmon: (coretemp) Read TjMax only when refreshing the temperature
    d08f371175e5a mm/huge_memory: fix truncate racing with PMD zapping
    bb712b6f21959 mm: fix address wraparound when scanning large folio PTEs
    1f88e862d7d8e mm/memory: update stale locking comments for fault handlers
    db15f8541e9d9 l2tp: snapshot sequencing state when building transmit headers
    91659e1f13fee KVM: arm64: vgic-its: Don't map an LPI from more than one event
    59381aea52a46 mm/vma: avoid spurious write locks when mm->mm_lock_seq overflows
    8f3ef6bcbe133 cipso: stop modifying live ip_options_rcu
    f4fbf803c2575 ksmbd: do not read past the DACL in the access denied debug message
    6bdb2948b3a87 ocfs2: validate move extents against a stable EOF
    8a1c987704034 ocfs2: add extra flags check in ocfs2_ioctl_move_extents()
    3ee65f49fb146 btrfs: raid56: do not verify the content if there is no data checksum
    097608700b068 xfs: refuse a pNFS LAYOUTCOMMIT of a range without blocks
    901615891d404 drm/amdgpu/userq: wait for GPU reset before mapping or unmapping queues
    0f7b89960dc85 drm/amd/pm: populate unique ID for smu 13.0.7
    01bd308458a28 hwmon: (coretemp) Set nr_cores only after core_data allocation succeeds
    714fb4039a345 drm/amd/display: Signal PQ EOTF in FreeSync infopacket for DP HDR
    a3eafb95da4a0 ALSA: usb-audio: qcom: Check the return value of qmi_handle_init()
    e58d20253e53f ALSA: usb-audio: qcom: Free QMI handle
    d7992c7aac0a7 hugetlbfs: enforce F_SEAL_EXEC in setattr
    d6aaf8db95c52 drm/amd/display: set allow_freesync before validating a new stream
    eee555f605aed drm/amdgpu: cancel idle work in hw_init failure paths for vcn/uvd/vce/jpeg
    4de7cbecd54f6 mm/page_alloc: let the highest memory node recover from hopeless state
    8ed56aa35840c mm: page_alloc: do not give all non-blocking requests reserve access
    81fe08ad2d058 hwmon: (sht15) Stop deferred work before releasing its resources
    a3f048ad5a4c4 hwmon: (sht15) Remove redundant dev_err()
    e559223fc6757 net: Use a dedicated flag to track disabled napi instances
    fb558d0a6a0c0 khugepaged: fix readahead lock inversion in collapse_file()
    60bcf2ae3448d tools: linux/types.h: Add 128-bit integer types for arm64 UAPI structures
    e0dbd2608acab ALSA: pcm: Prevent O_APPEND open on OSS streams
    8f331b7dfb4c3 ALSA: pcm: Optimize cpu_latency_qos_*() calls
    b415ba15d0727 Bluetooth: btusb: drop BROKEN_EXT_SCAN quirk for 0bda:a728
    561e44524ef1e can: dev: can_dropped_invalid_skb: drop CAN XL frames on non-CAN XL devices
    4eb10955bddfd alpha: select SYSCTL_EXCEPTION_TRACE
    4a004e6a0b6b2 io_uring/eventfd: reset deferred signal state
    dad6663a5dbf5 inet: frags: bound the wmem charge of the socket completing a reassembly
    aa48b1a3f9b4f platform/x86: hp-wmi: Add OMEN board 8A17 thermal profile support
    10c2684f130f1 platform/x86: hp-wmi: Order DMI board name arrays
    7dfccbcae06e3 hwmon: chipcap2: synchronize ready IRQ state
    70d6b4cc0098d hwmon: chipcap2: serialize access to the alarm indicators
    b8107072c013e hwmon: (chipcap2) Drop unnecessary include files
    fd17fdf972e16 apparmor: fix profile leak when a policy load fails
    c7b5e26032047 apparmor: constify aa_profile parameters on read-only compute paths
    66adb650f0ec4 apparmor: constify aa_perms parameters that are read-only
    a8ee7aea682d0 apparmor: refactor xattr attachment, to take the file path
    b83464af4ddd5 drm/amdgpu: drop the gang leader reference when freeing gang jobs
    9a2607a497412 mm/vma: fix expansion of VMA_MIXEDMAP_BIT VMAs
    cbba23cbe82c7 drm/amdgpu: sign extend the addresses GEM_OP(GET_MAPPING_INFO) returns
    5a14e294c216a f2fs: fix to fetch ino via ino_of_node() under cache lock
    59290a9eb2988 ovl: inherit FMODE_NONOTIFY when opening directory realfiles
    a90050dccfad5 ovl: port ovl_dir_llseek() to cred guard
    0f7e90374f364 libceph: initialize CRUSH choose argument weights
    6bf234ee83212 hwmon: chipcap2: disable device after hwmon teardown
    c2b2176a9359e hwmon: chipcap2: fix IRQ teardown ordering
    b92aefe8c3264 scsi: ufs: core: Change the error check sequence for auto hibern8
    fa576958f322d cxl/pci: Use the Device GPF DVSEC for restricted endpoints
    bcc9b89665d92 mm/userfaultfd: wake waiters when registration modes are removed
    6668c5ad02321 mm/userfaultfd: write-lock the VMA before waking waiters when unregistering
    0afd28c07605b platform/x86: ideapad-laptop: Evaluate ACPI methods exclusively
    10d597bbe44e0 ACPI: utils: Add exclusive AML evaluation helpers
    541de7f62728b ASoC: qcom: audioreach: fix module cfg blob size handling
    2f90a8c343385 ocfs2/heartbeat: serialize concurrent writes to a region's dev attribute
    db6ad77a25a16 ocfs2/cluster: hold a reference on the heartbeat thread
    cd5b5710c736a PCI/pwrctrl: generic: Fix leaking array from of_regulator_bulk_get_all()
    fc6f0466d0fc6 PCI/pwrctrl: slot: Rename private struct and pointers for consistency
    8e64f41414a2e btrfs: prevent deleting the wrong subvolume by ID
    53d02e55c115d pidfs: don't let PIDFD_GET_INFO miss a reaped task
    b6daa7383e9f4 pidfs: prepare to drop exit_info pointer
    250e92ce55aa3 drm/amdkfd: Validate the control stack of a restored queue
    d716684a9cd61 ASoC: SOF: Intel: hda-sdw-bpt: Stop active DMA before closing BPT streams
    87725fd24f4b2 ASoC/soundwire: Intel: reset the PCMSyCM registers in hda_sdw_bpt_close
    7a772abe5563a mm/memcontrol: fix stuck FLUSHING_CACHED_CHARGE bit on isolated cpus
    18b00e211a0aa fbcon: Rebuild rotated font buffer on font change
    d64fd1229fb14 mm/shmem: hold off eviction in shmem_writeout()
    d86cea832d4bf ksmbd: enforce the read-only share flag when creating a stream
    97ce258daffd3 mm/ksm: fix use of a freed anon_vma at swap-in
    fd4f7aa999077 ksmbd: revert fsids on durable reconnect and replay failure
    9196431a31b4c 9p/xen: drain response work after unbinding IRQ
    241a9fd422891 mm/hugetlb: fix endless write fault on a leftover uffd bit
    9779762c434ec KVM: arm64: Sanitise ID_AA64MMFR3_EL1.S1P[IO]E
    4bf5dee2b4ad1 inet: frags: limit the truesize of a reassembly queue
    61ac218e9f816 KVM: nSVM: Check validity of vmcs01 save area copied from SMRAM on RSM
    fd7cfd39c8859 Linux 6.18.64
    c9138a6357a68 assoc_array: keep gc's cleanup out of the live tree on allocation failure
    258745fea55ba assoc_array: don't chain a new shortcut onto an existing one
    a669690bee8d6 assoc_array: choose between splitting a node and a shortcut without gotos
    2db1c469b6318 assoc_array: move shortcut creation into a function of its own
    949edaaae7e0a assoc_array: move node splitting into a function of its own
    9f3a4c2a1279c assoc_array: fill the segment cache in one place
    6beef42b12ac8 assoc_array: move in-place insertion into a function of its own
    aadaf6c7af2e5 assoc_array: don't lose objects when a root shortcut is split at level 4
    ef21e27b5023c assoc_array: don't lose objects when a shortcut is split on a word boundary
    160adeb39a1a6 ALSA: hda/realtek: Enable mute LEDs on HP OmniBook X Flip 14-fm0xxx
    8db5d34e0c313 ALSA: hda/realtek: Enable mute LEDs on HP OmniBook 7 17-dc0xxx
    c7f0366102a58 ASoC: amd: yc: Add DMI quirk for HP OmniBook 3 Laptop 16-by0xxx
    03905e564048b lib/cmdline: fix get_options() count and overflow with large ranges
    7a764b165fa2f lib/tests: extend cmdline KUnit with next_arg() tests
    ce014c0384641 selftests/landlock: Fix snprintf truncation checks in test files
    945f34caab066 perf python: Free the parse error entries when parsing fails
    63940f48d6611 fbdev: sh_mobile_lcdcfb: Restore the per-overlay sysfs attributes
    1f28ac11af47d fbdev: sh_mobile_lcdc: Make FB_DEVICE dependency optional
    b298081e0f23d fb: Add dev_of_fbinfo() helper for optional sysfs support
    1044e1fdab052 platform/x86/amd/pmf: Add AMDI0112 ACPI ID
    96395a5878e25 fbdev: nvidia: Release write-combining handle on probe failure
    1cbd89d731657 fbdev: nvidia: Convert to managed PCI and ioremap API
    9cf4ef3c8da2c power: supply: ltc2941: Fix of_node reference leak in ltc294x_i2c_probe()
    8197237dfb382 irqchip/renesas-rzv2h: Preserve TIEN state in rzv2h_tint_set_type()
    2457568ea6993 crypto: omap-sham - fix crypto engine cleanup
    3c4fc86d169f3 crypto: omap - add omap_sham_unregister_algs helper
    12638cf746218 hwmon: (coretemp) Return -ENODATA for invalid temperature readings
    63ff69e265bec iommufd/iova_bitmap: Ensure that iova_bitmap_set() handles the full IOVA
    4805046a03e6f mm/vma: avoid broken uffd merge on mremap
    ae75dadf1fe6b media: ipu6: Fix firmware config leak on stream start
    8cfbd211300c0 media: ipu6: Rename pointer to firmware context
    c06cfda3b6769 f2fs: release a removed xattr node in roll-forward recovery
    ba23ffa3b8185 clk: nuvoton: ma35d1: Add missing WDT/WWDT parent clocks
    be52b967df27d dt-bindings: clock: ma35d1: Add missing WDT/WWDT parent clocks
    5c5679381d010 dt-bindings: clock: ma35d1: Drop CLK_MAX_IDX define
    84c4ada05ecab clk: nuvoton: ma35d1: Keep the clock count in the driver
    cb42bbbb4c35b PCI: dwc: Set DMA_BYPASS bit in outbound IATU CTRL2 register
    605ebb555bc86 mm/huge_memory: split huge PUDs when adjusting VMA boundaries
    49f391ce1beb9 PCI: imx6: Avoid dereferencing a NULL clock name
    0bae873bd7232 posix-timers: Report zero remaining time for disarmed SIGEV_NONE timers
    03c0b30de01e6 posix-timers: Handle the timer_[re]arm() return value
    a560eac8ce3d8 panic: restore variable arguments to nmi_panic()
    7d3ab84b64595 watchdog/hpwdt: Refine hpwdt message for UV platform
    0a382008c4e14 nvme-tcp: validate the TLS handshake timeout
    0dff1bf5d8ecb nvmet-tcp: validate the TLS handshake timeout
    9705edded97ba Documentation/kernel-parameters: Move the kernel build options
    8ab37cf2557d7 LoongArch: Don't init & online empty nodes
    c8e6c10f95643 f2fs: fix to invalidate curseg if change_curseg() fails
    b08ff965d67a0 mm/shmem: don't release a swapin-error marker as a swap entry
    5fbfe1b40716d iomap: don't mark unwritten parts of a folio uptodate
    4fc3d8dc30d7e PCI: cadence: Store the core controller in platform drvdata
    82be0c93794d7 arm64/gcs: release GCS on failed fork
    f254281e11157 ocfs2: fix array out of bound access in __ocfs2_find_path()
    3d932c4c9f7f8 ocfs2: fix oob in __ocfs2_find_path
    61fa86a45aca0 LoongArch: Fix one-shot limitation for perf hardware breakpoints
    dd6dafb38185d fs: don't lose inodes that another LRU walker is isolating
    93a53aa9f33c6 ASoC: hdac_hda: Restore the codec device type on unbind
    39d2f7e9d9698 ASoC: hdac_hda: Allocate the private data at codec driver bind
    ef619ce17a4a0 mm/memfd: fix hugetlb reservation accounting in error paths
    0744fbc37eba3 mm/hugetlb: charge folios to the target mm's memcg
    ff92993699041 mm/vma: don't leak the commit charge on mmap failure
    03581f61662a6 mm/memcg: migrate per-node hugetlb lruvec stat together with hugetlb folio
    ce5ed2cf6e3e2 mm: use enum migrate_reason instead of int for migration reason parameters
    f2a3132c8aa69 mm: memcontrol: refactor mod_memcg_state() and mod_memcg_lruvec_state()
    c61b2125a21e1 fs: rotate inodes whose page cache could not be dropped
    8b9b536df2b4a fs: Ignore inode metadata buffers in inode_lru_isolate()
    ba8d7976db29c fs: provide accessors for ->i_state
    4bad7daea5768 fs: spell out fenced ->i_state accesses with explicit smp_wmb/smp_rmb
    a38c4b81125af fs: add missing fences to I_NEW handling
    621e14f3d26d3 fs: assert on ->i_count in iput_final()
    7a24801cb9c9b tpm: tpm2_probe: propagate transport errors
    56501e2aeea8e nvmem: rockchip-otp: Serialize reads
    7ed283584a547 nvmem: rockchip-otp: alloc clks with main struct
    49e950f877abd ublk: mark the io command cancelable before publishing it
    2e10d5209d831 mm/mempolicy: use vm_normal_folio_pmd() in queue_folios_pmd()
    40f3e62921fb5 xen/gntdev: Fix gntdev_dmabuf ref leak in dmabuf_exp_wait_released()
    eeb9425606f38 mm: hugetlb: drop refcount before freeing on memcg charge failure
    fb4752249623c mm: hugetlb: return -ENOSPC on memcg charge failure
    9c3979328dbaa fbcon: Retry rotated font allocation after failure
    cba8845662b5b iio: adc: ad4080: enable address ascension for chip identification
    c2ef7b376b06b platform/x86: lenovo-wmi-capdata: Do not stop the AC notifier chain on error
    85d2cb706d35a platform/x86: Rename lenovo-wmi-capdata01 to lenovo-wmi-capdata
    9b12da785bd0a KVM: arm64: vgic: Stop the target vcpu when disabling LPIs
    599df565bc5fd perf evsel: Close the fds opened so far when disabling missing features
    bacf229ffcf66 perf evsel: Restrict incremental open error unwind
    5c46601eac2ff ASoC: amd: acp-config: force SoundWire probe on Dell 14S DS14265
    c27522835e873 ASoC: amd: acp-config: force SoundWire probe on HP OmniBook X Flip 16
    ae169ca5df7d5 ASoC: amd: acp: Add DMI quirk for Lenovo Yoga Pro 7 15ASH11
    810f91612721e ASoC: amd: acp: Add DMI quirk for ASUS Zenbook S16 UM5606GA
    6c6aaa58cb2f9 ASoC: amd: acp: add DMI override for ACP70 flag
    7647d02653365 wifi: mt76: move the channel survey when the channel changes
    e47bb1bea4a33 wifi: mt76: mt7921: assert sniffer on chanctx change
    42ed7a26832c3 scsi: ufs: core: Add a helper for clearing hba->outstanding_reqs
    b7b1a54e3e1ad f2fs: fix to use bio_in_atomic() in f2fs_read_end_io()
    47ff28abdf2e7 block: introduce bio_in_atomic()
    9b08fc2d09217 f2fs: bound the SIT/NAT bitmaps by the checkpoint pack
    71a855eb0d8ac exfat: advance valid_size to EOF for append writes
    df8c8953c45db iomap: don't lose a failed direct I/O bio's error when zeroing the tail
    02858da7a00b2 iomap: use largest_zero_folio() in iomap_dio_zero()
    f2c197e2d49e1 ASoC: qcom: q6apm-dai: wrap the position of a full ring to 0
    8cbf32a184cf3 media: iris: Fix power-off ordering to disable power domain after clocks
    2ca6bc25d12af serial: sc16is7xx: fix data corruption due to unexpected xon/xoff
    4dad0c670b8b5 ALSA: ua101: Bound packet copies by the PCM buffer size
    6ee87cd8ff4b8 mptcp: fix MP_CAPABLE token migration when cloning reqsk
    dd2dcfc235694 rculist: Add hlist_nulls_replace_rcu() and hlist_nulls_replace_init_rcu()
    9aade9e78aa3b virtiofs: validate fixed-output response length
    2d8bbb872e810 virtiofs: add FUSE protocol validation
    997d7a3688593 serial: sc16is7xx: declare MCR and IER as volatile registers
    9c1c64353cc35 serial: sc16is7xx: add comments for lock requirements
    8731316f3caba serial: sc16is7xx: declare SPR/TLR/XOFF2 register as volatile
    df5797f8ea6a8 s390/pci: Add error cleanup in zpci_directed_irq_init()
    ee0798f0ec814 xfarray: don't crash when sorting if array element crosses a folio
    cfc69bdee4555 xfs: Use folio_next_pos()
    b2c5b776657f7 filemap: Add folio_next_pos()
    bb98267ad9223 media: rockchip: rga: quiesce IRQ before releasing m2m state
    8c8bb17599c50 media: rockchip: rga: use clk_bulk api
    a6ec4f40b2344 KVM: arm64: nv: Move L2->L1 switch on interrupt early
    34bc757cf0252 platform/x86: asus-wmi: Serialize WMI method evaluations with a mutex
    14c26e7fb90a2 ALSA: hda: cs35l41: Fix ACPI device reference leak on probe failure
    a0e640a5b0d48 ALSA: hda: cs35l41: Use auto-cleanup for put_device()
    bd3a98d10a6a9 mfd: twl-core: Unregister the auxiliary platform device on unbind
    eedf46644db75 mfd: twl-core: Use i2c_check_functionality as boolean value
    64e8107a8c8b9 drm/amd/pm:restate all customized OD features on every table upload for smu 13.0.0/smu 14.0.2
    935bcf17f7052 f2fs: return -EIO for a lost inode block after cp_error
    2f0a531cf436c mm/mglru: fix ineffective memory protection for non-kswapd reclaim
    2b1d2ce975dce cgroup: Expose some cgroup helpers
    ec2e624b95cfd f2fs: zone: fix to avoid bio split on sequential zone
    86d16cc6de7f0 ata: sata_inic162x: remove dangerous broken driver
    bcdcef28dee67 ata: libata: Add an argument to ata_eh_reset()
    366b9e1bdb532 vfio/pci: Restore 8-byte ioeventfd support
    f4c1ad28c3c1b spi: atmel-quadspi: balance runtime PM and pclk across system sleep
    be560d753b0b2 spi: atmel-quadspi: use init callback for gclk variants
    9183bddb5d884 spi: atmel-quadspi: add controller init callback
    c3d611396c750 ALSA: hda/realtek: Fix silent speakers on Lenovo Legion S7 15IMH05
    7b7a30e48e048 ALSA: hda/realtek: Fix Legion 7 16ITHG6 speaker amp binding
    0966414244de4 ALSA: hda/realtek: Add codec SSID quirk for Lenovo Yoga Pro 9 16IMH9
    107c50c4f2a0e iio: dac: mcp4821: reject devices without match data
    7bda7edfaea7c ASoC: stm: stm32_i2s: request IRQ after regmap initialization
    cdc0172bd6ddb ASoC: stm: stm32_i2s: Drop redundant error messages
    7e303ef054e70 dmaengine: qcom: bam_dma: free interrupt before the clock in error path
    a711c38eb65fb dmaengine: qcom: bam_dma: Defer IRQ trigger type to device tree
    77ffc4913cc9a hwmon: (tmp108) Fix jiffies wraparound in conversion-ready check
    66f61439a960d udf: validate the device specification EA before using it
    f182e7bc11c40 ovl: fail the mount if the casefold flag has changed
    447dd8ee68dd7 wifi: rtw88: widen the ATIM window while an AP interface is up
    55e909f2ad471 wifi: rtw88: usb: only let the frames a dozing station needs use the after-DTIM queue
    0bd2548fee3ae wifi: rtw88: usb: bound what the driver feeds the after-DTIM queue
    aa383c35d3e36 wifi: rtw88: usb: route bmc frames via the high queue only for DTIM delivery
    2ae8dae506175 nvme-tcp: skip TLS control records while waiting for the ICResp
    9b003d5c6e84f ipmr: only copy pktinfo to cache reports
    ff340b69cdd22 ipmr: prevent info-leak in pmr_cache_report()
    8011e987026b6 mm: memory: fix truncation removing mapped folios
    7f42769069b1c spi: cadence-xspi: reject SDMA transfers larger than the requested length
    8a93c8b6f8b11 spi: cadence-xspi: group marvell support code together
    73e3e42873bbb spi: cadence-xspi: Use FIELD_MODIFY()
    1d24add90281b spi: cadence-xspi: Replace ACPI specifics by agnostic APIs
    e9fcc5bfa1c89 mm/shmem: honour F_SEAL_EXEC when an ACL is set
    f2714035b51a3 mm/page_vma_mapped: continue past nonmatching huge PMDs
    8b03dcc96978d ceph: fix longname buffer overflow in ceph_fname_to_usr()
    3bf446c8ce649 mm/userfaultfd: only allocate anon_vma in CoW mappings
    6fb78a3b08dc9 mm/hugetlb: unmap the page where the other VMA maps it
    8c384b0c83285 fs/ntfs3: validate the EA value length in ntfs_read_ea()
    90d4cad8854fb bnxt_en: don't leave an XDP program installed when the open fails
    4e5409b74dd3c bnxt_en: Refactor some basic ring setup and adjustment logic
    0cc0f5ed58904 sctp: re-point retained control chunks on association migration
    79e6577cada6a sctp: hold shkey across socket migration
    4bdb56562a977 KVM: arm64: Pin the host vCPU before adjusting its PC under pKVM
    5b7d1d7287a82 cxl/port: Clear cached dport pointers when a dport is removed
    40fc5fe648af7 cxl/port: Cleanup handling of the nr_dports 0 -> 1 transition
    5ba8a7ebd96d2 misc: fastrpc: fix double-free in fastrpc_map_attach() error path
    82ffeb5edfe95 misc: fastrpc: Rename phys to dma_addr for clarity
    f715e4324b821 ublk: keep a canceled FETCH round canceling until the server is gone
    dc0cb5d30647b KVM: guest_memfd: Establish memslot<=>guest_memfd bindings *after* memslot is ready
    f27bad545d462 media: i2c: ov5647: fix power cleanup on remove
    163363696893f media: redrat3: Error path leaves device in transmitting state
    cd8738caf83c2 iio: light: ltr501: Power down chip if request irq fails
    6ed51c382a68c iio: light: Remove redundant dev_err()/dev_err_probe()
    5ca466bfd4c88 f2fs: fix to check continuousness in f2fs_sync_meta_pages() correctly
    853bf45c9bd5d powerpc/pseries/iommu: Add TCEs for 16GB pages when RAM is pre-mapped
    51e553a273d05 m68k: Fix seccomp filtering on ColdFire and 68000
    d332a1d6ba004 m68k: Fix task info flags handling for 68000
    ecf2796547582 f2fs: fix to avoid folio->mapping dereference in is_{meta, node}_folio()
    d74f7b99aff2a media: i2c: og01a1b: power off sensor on remove
    e7f747df92ad4 media: i2c: og01a1b: Switch from .s_stream to .enable_streams/.disable_streams
    bd2919d449106 gfs2: reject invalid inode sizes
    6026482baca8a hwmon: (tmp102) Fix jiffies wraparound in conversion-ready check
    1dc4c60d9e577 ALSA: usb-audio: Protect Roland control activation
    c450de351e47d ALSA: usb-audio: keep MIDI input running for Roland TD-11
    d36a866ca9eb4 ALSA: timer: Handle userspace-driven timer ioctls from 32-bit tasks
    ad53c97b7a5b9 ALSA: core: Clean up file_operations definitions
    077c2865c8382 iio: adc: ad7192: reject devices without match data
    3cd466e51f79b iio: adc: ad7192: Revert "properly check spi_get_device_match_data()"
    d5836528b3adc media: iris: Fix iova allocation from restrict region
    ed6c9eddd4dd7 media: imx219: Account for rate_factor in control steps
    a73aa7564dfb9 media: imx219: Account rate_factor in setting upper exposure limit
    757c594ec7257 media: i2c: imx219: Replace exposure magic value with named constant
    62559049716b0 media: microchip-isc: fix SBGGR10 Bayer pattern
    71a42edd47c48 media: microchip-isc: fix ISC_PFG_CFG0_BPS macro name typo
    dfa46fd3cb5e2 media: microchip-isc: store the unshifted PFE_CFG0 BPS value
    c1d29c78ef52c KVM: arm64: ptdump: Check the page tables aren't freed when accessing
    09462113ed390 KVM: arm64: Use kvm_s2_fault_vma_info in gmem_abort()
    c111e124c1140 iio: light: isl29028: fix runtime PM reference leak on error paths
    81cb2ee31c1f6 iio: light: isl29028: remove isl29028_set_pm_runtime_busy() helper
    93ad5369684c3 KVM: guest_memfd: Split bind() into prepare()+commit() phases
    60664161820b2 platform/x86: int3472: Increase handshake GPIO delay to 200 ms
    fe5a2749127c4 platform: int3472: discrete: Support multiple HIDs per GPIO map entry
    ffa99759d4c01 PCI: endpoint: pci-epf-vntb: Manage virtual NTB and PCI bus lifetime
    dbc6a106ad2dd soc: qcom: pmic_glink: Fix device access from worker during suspend
    00934e5db42c0 media: imx219: The horizontal blanking step is 8
    53bac3617ccb3 media: i2c: imx219: Propagate errors from control range updates
    27c68caf36895 mtd: spi-nor: macronix: Restore fallback parameters for MX25L12805D
    9160368843c42 kho: do not reserve scratch memory in the kdump kernel
    665231e710e2e lib/crypto: mips: Disable Octeon SHA code on little-endian kernels
    3b9710e1d312b powerpc/bpf: fix buffer overflow in JIT for large BPF programs
    f4cfd238e806e ata: libata-scsi: reject data-in commands with a data-out buffer
    f8ecabfe21d42 sched_ext: Reset runnable_at when a task leaves its scheduler
    233eb0922c170 can: raw, isotp: copy socket options outside of lock_sock()
    5bfa79a27aee7 batman-adv: tt: don't drop local events queued during TVLV update
    4cec0f6207e55 batman-adv: tt: only update flags for TT events
    08eef283c81a1 batman-adv: tt: ignore ROAM flag of received ADD changes
    954e2847241ee batman-adv: tt: send ROAM_ADV on each roamed back client
    658e7e37113f2 batman-adv: tt: clear ROAM flag when re-adding a pending local client
    a63078775d4b7 batman-adv: tt: only transmit local ROAM flag together with DEL
    91bbfe0dc6ba5 batman-adv: tpmeter: fix u32 truncation of reported bytes
    bac14efd178a9 mm/damon/core: move static variable last_nr_regions to damon_ctx
    370a55fb5decf vxlan: Stop rejecting dynamic FDB entries with a nexthop ID
    bc54faffd0360 timekeeping: Require permission to set auxiliary clocks
    b00846f47a140 Revert "mm/page_owner: fix memory leak in page_owner_stack_fops->release()"
    f07b16256d704 ceph: clamp the inline data length in ceph_fill_inline_data()
    4b625dde57c0a can: protect the receive lists with a per-device lock
    f4910431fdf7b can: replace ARPHRD_CAN type checks with can_get_ml_priv()
    f96a68bab2618 Revert "hugetlb: remove VMEMMAP_SYNCHRONIZE_RCU"
    046f0b83f18c6 iommu/amd: Force device table to maximum size
    25bf240e1c755 x86/mm: Fix global ASID handed out to two processes
    4742ce43294b0 ata: libata-pmp: disable the SEMB port on Marvell 88SM9705
    4eb6fe1ba6373 arm64: sdei: Preserve the interrupted context's exception registers
    e337cf35ef29f arm64: sdei: Run the event handler on the kernel vectors
    cd9aa6ffc1b0a x86/boot: Fix off-by-one error in sme_clear_pgd()
    b784e4391fe79 arm64: kexec_file: Fix elf_headers memory leak in retry loop
    9c37bdb76b815 iommu/amd: Skip non-IVMD entries when parsing IVRS memory definitions
    94c45af97e91c x86/nmi: Ignore negative NMI handler durations
    ae474b0c0456b perf/core: Don't send SIGTRAP after exec removed the event
    a923b42b6dc8c nvmet: bound the traddr and trsvcid configfs writes
    38e604a8271ea nvme: wait for SRCU readers before splicing the namespace list
    2edd46589bf92 srcu: Add list_splice_init_srcu()
    ce861bb797596 MIPS: sgi-ip32: Leave MACE PCI control alone in config accesses
    c1cbda37eb59e MIPS: sgi-ip32: Mask MACE PCI interrupts in CRIME only
    77b0ff8b6a438 MIPS: mm: Fix the cache error vector jump for XKPHYS kernels
    812d49a09ce0a udf: don't use eloc after the end of the unallocated space table
    f7d6f3fed104c udf: fix preallocation discarding before an empty allocation extent
    88401035fbfca udf: check the unallocated space table when it is loaded
    78885b05188d3 udf: don't let the extent type hide an exhausted free-space table extent
    c457824f76e95 mptcp: pm: kernel: use RCU to free endpoint listeners
    8cd026a2cec3e drm/etnaviv: Flush the tile status cache through both the PE and BLT
    3adb1bcb888d2 net: ethernet: ti: am65-cpsw-nuss: Enable timestamping of unicast PTP packets
    f5130be000f0e net: count last skb of each sk_backlog pass in __release_sock()
    f97e7bce1cb1f net/smc: don't spin in smc_rx_recvmsg() while a pipe holds spliced data
    6a5200c0f46ab ext2: preserve IOMAP_F_DIRTY for extending direct writes
    38bb5df007a80 ALSA: usx2y: Guard the playback copy
    5356d89f5e581 ALSA: usx2y: Require a buffer of two URBs
    6f9cd0e44a576 ALSA: caiaq: free the EP4 URB when input setup fails
    faf1f47131977 ALSA: line6: Reject capture buffers smaller than two packets
    de306e94be562 ALSA: hda/tas2781: Only accept CRC-less V1 data if all entries are valid
    02f8c4fd65f33 ALSA: usx2y: Refuse a retried DSP load after a failure
    752eea15d0e67 ALSA: bcd2000: Fix use-after-free of MIDI URBs on file close
    286e44e9abd59 ALSA: cs46xx: Handle SCB creation failures before dereferencing
    4f225a80d6290 ALSA: hda/realtek: Enable bass speakers on Alienware m17 R3
    afc95ad0329a7 ALSA: ump: Fix dropped data bytes at UMP System message conversion
    15465d681517c drm/nouveau/devinit/gf100-: try to avoid double-running vbios scripts
    c34605fd0725d drm/dp: keep MOT set between messages when no_zero_sized is set
    8d642da3ec15d drm/nouveau/nvkm: clear use.enabled when subdev init fails
    26cb789c98bdd l2tp: only return sessions of the given tunnel in l2tp_session_get()
    aae380322cf51 ovl: look up the index by the decoded origin
    d8b6e21731430 nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for KIOXIA XG10d
    fddf55af2d078 arm64: mm: validate /dev/mem mmap ranges without overflow
    e4966bc658308 arm64: suspend: Save and restore TPIDR2_EL0 across CPU suspend
    65187c29bb45c nvmet: don't return memory contents beyond valid data when reading ANA log page
    162879c725826 drm/amdgpu: don't drop the gang dependency fence twice
    e9af0f9e71073 drm/amdgpu: Only enable HDMI audio if display supports it
    6f300412649ed drm/amdgpu: drop the dma-buf reference when a KFD import fails
    d00442ef393bd drm/amdgpu: Clamp the ATIF backlight curve to its 99 points
    ddef6bac4fccf drm/amdgpu: Report MES ring wait timeouts.
    5d6e0c2dccf21 drm/amdgpu: Fix duplicate dependency fence releases
    8196a2b8e2900 drm/amd/display: Don't select zero V_TOTAL_MIN/MAX on seamless boot
    371c68f795546 drm/amd/display: Keep the nominal vtotal while VRR is inactive
    72e3ca067ae5b drm/amd/display: Drop clock requirements on DCN32 when no displays are active
    8f7b663d23f3b drm/amd/display: Fix NULL deref in dcn401_update_clocks_update_dtb_dto
    cd38a2b45edf8 drm/amdgpu/gfx12: disallow GFXOFF while updating the SPM VMID
    5605c171019d1 drm/amd/display: Avoid closing unowned DDC pins
    9e873899435d8 drm/amdgpu: publish IH enabled before PSP programs IH_RB_CNTL
    00ae61183bff3 drm/amdgpu: clear RB_OVERFLOW bit when enabling interrupts for navi10_ih
    78059ded097db drm/amdgpu: finish GPU recovery callbacks before restarting schedulers
    357f2a753287d drm/amdgpu: check amdgpu_vm_ready() in dma-buf move notify
    c964cd06eb35d drm/amdkfd: use the queue's process info for the WPTR BO eviction fence
    69a46cbe11b6e drm/amdgpu: keep the CS user fence BO in GTT
    2dc112554b090 drm/amdgpu: parse CS IBs at the BO offset their VA mapping starts at
    99a9a36410211 drm/amdgpu: Check cs flags.
    6c8365a8100d8 nvme-keyring: Add a missing key_put() call to nvme_tls_key_lookup()
    9bf8288ba5fe3 ublk: add missing DEL_DEV_ASYNC to unprivileged permission check
    3cb3b9f66a7fe mptcp: do not use Fast Open on MP_JOIN subflows
    89a2f2251a067 vhost/vsock: size receive SKBs from declared payload
    7445eccce376f net/sched: clamp skb->queue_mapping before indexing the tx queue
    ba93074fc1ae1 ovl: do not let chattr change the casefold flag
    d1e7b6a417be0 ipv6: fix device binding after failed datagram connect
    4480eb27975b9 mm/gup: check folio->mapping under folio lock in memfd_pin_folios()
    ac4c149cc0732 mm/huge_memory: set the mmu_gather page size in zap_huge_pud()
    d2e234d06d77f mm/memory-tiers: unregister empty tiers outside memory_tier_lock
    f437fcb76d448 mm/vma: call ->may_split() before a partial merge
    1e59e96a064a6 mm/ksm: reset the unstable trees of all nodes
    76ae1564e4c77 mm: fix unkillable fault loop on MAP_DROPPABLE memory
    0cf8d3fdd869f mm: fix unmap_mapping_range() beyond 4 GiB on 32-bit
    27b2e29733a83 mm/memory: reject remote COW faults on PFN mappings
    8b6860f17b4de mm/madvise: fix data loss from MADV_FREE on a KSM page
    a6afd34405223 mm/mremap: fix moving PUD leaves
    cb28df75be170 mm/mremap: recheck PUDs under the page table lock
    5c22d956ad9ce mm/mremap: use pudp_huge_get_and_clear() when moving huge PUDs
    3df451b65b6bc mm/mmu_notifier: set ->mm only after mmgrab()
    00936003341fd mm/mmu_notifier: finish non-blocking interval invalidation on error
    2e12a0d8fa2ea mm/mmu_gather: fix flushing ranges with 4 GiB or larger
    666516c935a35 mm/gup: check for overflow when converting nr_pages to bytes in GUP-fast
    0794c5809fa63 mm/gup: fix out-of-bounds write for nr_pages == 0 in GUP-fast
    d56f6835532c5 mm/gup: fix clearing folios in memfd_pin_folios()
    da57b6bce6469 mm/gup: recheck the PUD under PTL in follow_pud_mask()
    0af947ae4d91a mm/khugepaged: preserve dirty bits when collapsing PTE-mapped THPs
    7c1170ce1b74a mm/khugepaged: fix PMD table lock leak in try_collapse_pte_mapped_thp()
    3f6b29ecde19c mm/khugepaged: always recheck the pmd in try_collapse_pte_mapped_thp()
    1233dc6c82ee2 can: peak_usb: pcan_usb_fd_decode_buf(): accept short uCAN end-of-list records
    07521636bb0cf can: dev: can_fill_info(): don't wake up controller if interface is down
    f9070b98a00b1 can: proc: skip stats calculation after reset in can_stat_update()
    508bfde75759b can: proc: reset pkg_stats atomics individually
    fe805705522c5 can: isotp: check the return values of can_rx_register() in isotp_bind()
    ad2220a7de0d7 can: dev: can_put_echo_skb(): free skb on invalid echo index
    1086ebb591827 can: isotp: check the frame type, not just the length
    69d4f0ace16c7 nvmet: reject keep-alive timeouts that would overflow
    07b784aee4d6e xfs: fix recovery of partial attr removals
    ddd14d0b5b5e6 net: restore refcount ordering for lockless socket access
    8e0cea93da875 xfs: clamp the pNFS layout range to the maximum file size
    73b0f3d5201f7 xfs: cap the block count of xfs_iomap_write_direct() at one extent
    3251b065112f4 xfs: clamp a pNFS LAYOUTCOMMIT extent before computing its end
    ac41a665ee95e xfs: add a flag to convert unwritten extents without allocating blocks
    ff7646096b6ed xfs: mark the inode preallocated for pNFS write layouts past EOF
    e25bc39358b82 blk-iocost: account flush sequence latency only once
    a66d71dddc041 blk-mq: fix out-of-bounds read in blk_mq_free_rqs
    e23cd97070bcc xfs: fix wrong compat fields in xfs_ioctl32_bstat_copyin()
    4f110472cca5c block: Return the soft block size for compat BLKBSZGET
    55cc03a17478e virtio_blk: use synchronous quiesce in virtblk_freeze_priv()
    558b6680ca537 blk-mq: end the request if getting a keyslot fails
    a75100df32e90 inotify: do not coalesce rename events
    1b46b4182d3d5 vduse: fix VA/PA confusion in the coherent page fault path
    42f2f4ee9d6e7 hwrng: virtio - prevent use-after-free after a failed restore
    65a341f1827a0 drm/bridge: nwl-dsi: Limit LCDIF specific sync override
    9fcf9a4daf1e0 drm/bridge: nwl-dsi: Cleanup endpoint mux control selection
    8f8095ccbe039 vdpa/snet: Don't discard the DPU error in snet_send_ctrl_msg()
    e60e6db9d07b2 iommu/virtio: Reset device before deleting virtqueues on probe failure
    ebdc350cfb174 vhost: fix used ring index wrap in vhost_add_used_n_in_order
    400c629c5ea3e vhost-scsi: zero misaligned I/O bounce pages
    11c4ba0c97641 net/sched: sch_qfq: prevent aggregate self-replacement
    fa4189dbbd948 xfs: fix temporary cursor leak in btree shift corruption paths
    b2a1125e23f05 x86/init: Initialize wall clock in get_rtc_noop()
    ee8997a452196 ocfs2: cache the mount context for dentry lock callbacks
    74fb1f927408b ocfs2: wait for filecheck kobject release after a failed add
    829a331e1b520 ocfs2/cluster: unlink socket containers before releasing resources
    781991ddd2c4b ocfs2: stop recovery before shutting down local allocators
    901b58081cc78 ocfs2/dlm: serialize migration MLE cleanup on failure
    06d0b01f95114 ocfs2: keep locking_state within the cluster connection lifetime
    2fda4ff14b751 fat: hold truncate_lock in fat_write_failed()
    d94a12732c1cd ocfs2: do not read the entry array of an empty xattr block
    7148fa383fb00 ocfs2: do not index before the entry array when dividing an empty bucket
    b9a578818c1c5 ocfs2: do not read the entry array of an empty xattr bucket
    1ca9787e733a2 ocfs2: find the xattr entry again after converting a block to a bucket
    89ef9cb4da160 ocfs2: find the xattr entry again after defragmenting a bucket
    345556915ecf9 openrisc: export __mulsi3 for modules
    301ac490daf61 mm: memcontrol: fix NULL pointer deref and UAF from high_work_func() on dying memcg
    6b1e545759608 mm/cma: accept memory of CMA areas reserved at a fixed address
    8e2dcdc980654 mm/cma: accept memory of multi-range CMA areas
    04f09f8563d44 mm/vma: update VMA iterator state on error in new VMA merge
    0dfdc739e124b mm/migrate: snapshot the source nid before the misplaced migration
    fb2a2748438b8 mm/migrate: untag addresses when querying page nodes
    be7da5c38f144 mm: make swapoff interruptible when unusing mms/shmem
    5ce5b16910d4b mm/damon/sysfs-schemes: hold damon_sysfs_lock in target_metric_store()
    d850ebeb2b6e2 fs/proc/task_mmu: return -ENOTTY for unknown pagemap ioctls
    14b0965915de3 mm/ksm: keep soft-dirty when merging a page
    c9f177a1e17e5 mm/page_alloc: mark pages freed by __free_pages_core() as not tagged
    dd2381dabe076 mm/hugetlb: fix mremap deadlock when PMD sharing is possible
    042aa5786b105 mm/hugetlb: fix mremap move length truncation
    45a2f31026608 mm/page-writeback: avoid 32-bit overflow in dirty threshold shares
    cf1902ab0203f mm/khugepaged: flush deferred unmaps before dropping a failed folio
    d7227ba91286a x86,fs/resctrl: Keep mbm_assign_mode in default mode at boot
    a0e82f5cf69d2 x86/resctrl: Correct ABMC counter ID field width
    d28b89e92b865 ASoC: qcom: q6apm: Guard callbacks until probe data is ready
    0bfdf2316b859 Bluetooth: qca: Fix the WCN3950 NVM baud rate offset
    fbfa5e8c12b18 Bluetooth: hci_sync: pause advertising for the scan address update
    458a1a129b26a Bluetooth: hci_sync: re-enable legacy advertising on resume
    402e6b8d80ada x86/vmware: Fix i386 high-bandwidth hypercall arguments
    11c7029932fb5 ipv6: reject wrapped temporary address preferred lifetimes
    24f644ea26c2e KVM: x86: Unconditionally reset MMU context when emulating INIT
    e0752f3e543c1 KVM: x86/mmu: Cap number of parent PTEs per SP at 1000 (the arbitrary rmap limit)
    42b98982aedf4 KVM: nVMX: Process each host MSR entry at most once when unwinding failed VM-Entry
    41a43510f7729 KVM: x86: Conditionally resched when restarting REP string emulation
    9c24e8e00238d KVM: x86/mmu: Conditionally resched when retrying gPTE walk on A/D update failure
    4dcfba224c732 nvme: unregister when pr_register() is given a zero new key
    208e6218d87cd hwmon: (aquacomputer_d5next) Avoid truncating scaled sensor readings
    b6ed5232d543d hwmon: (sht4x) Convert update_interval to jiffies in pending data check
    d3a874a4e80d8 hwmon: (coretemp) Check for NULL platform device in hotplug callbacks
    6554ce376ec96 hwmon: (gpio-fan) Update the speed cache before dropping the PM reference
    959b1df678fba hwmon: (pmbus) Fix return value check from thermal zone registration
    aa17b3eaaf56c hwmon: (pmbus) Release devres allocated memory after devm_thermal_of_zone_register error
    066f4cc0e1679 hwmon: (pmbus) Check return value from pmbus_thermal_add_sensor()
    e051c87d9333b hwmon: (pmbus/q54sj108a2) Add missing NULL pointer check
    c7dcea6bdc6c3 hwmon: (peci/dimmtemp) Fix devres leak and UAF on concurrent unbind
    507e7c7c471f5 hwmon: (nct6683) Fix incorrect struct cast in show_pwm() and store_pwm()
    b3b6489a11966 hwmon: (lm87) Fix drvdata type confusion in vrm_show() and vrm_store()
    56cbaa53e197c hwmon: (hp-wmi-sensors) Fix unbounded loops in scale_numeric_sensor()
    27bc4b759b644 hwmon: (hp-wmi-sensors) Avoid global struct mutation
    17251b5a544a5 hwmon: (asus_wmi_sensors) Avoid global struct mutation
    8ce8a5fcfa04a hwmon: (aquacomputer_d5next) Check maxcollection when probing AQUAERO devices
    584c792539507 hwmon: chipcap2: do not discard pending alarms on disable
    3a14512a139a9 hwmon: chipcap2: balance regulator state
    8a428b727a698 hwmon: chipcap2: enable IRQ processing when regulator is already enabled
    185bc4048b264 hwmon: chipcap2: defer probe when IRQs are unavailable
    5ee65294e520b hwmon: chipcap2: fix be16 handling
    47d190eccda76 hwmon: chipcap2: fix off-by-one in command mode retry loop
    6691f5e17cd96 hwmon: chipcap2: fix command error diagnostics
    33024a7ee9bf6 hwmon: (aquacomputer_d5next) reject short status reports
    12802c8b2a3bf hwmon: (corsair-cpro) Cache fan target only after a successful command
    e079bb9282f53 veth: keep carrier off when resizing channels with a down peer
    0807ddf927b72 vringh: reject empty / undersized indirect descriptor tables
    e7d831fd55e61 vringh: bound top-level re-entry into indirect tables
    77bd4305f34f6 vhost-vdpa: fix pinned page leak in vhost_vdpa_pa_map() error path
    4077bd2bcebf4 cipso: fix optlen corruption in cipso_v4_delopt()
    ea7ed4ab14f9a drm/v3d: Widen cache_clean_lock over the whole L2TCACTL sequence
    d800216a4d6bc drm/v3d: Initialize timedout_batches when running a CSD job
    c537b7f893770 xfs: don't skip free extents of the longest length in a whole-AG FITRIM
    a5f83911ac15b xfs: don't skip free extents in later batches of a whole-AG FITRIM
    86d6e4aff01f2 ext2: preserve completed DIO bytes when buffered fallback fails
    f1c149e651fd5 mm/filemap: finish fault cleanup before dropping the fault lock
    da815f785e568 mm/filemap: don't lose a folio lock wakeup to a signal
    95fa8e84d196d mm/memfd: make f_pos accesses atomic
    4b428d9d24e30 mm/mglru: don't use stack pointers when walking PUD and PMD tables
    413ed413f69f0 mm/shmem: fix truncation of files containing only swapin-error markers
    d4d46430852ca mm/shmem: fix truncate loop after boundary swapin failure
    577374a2171cd mm/shmem: fix truncate hang in large swap entry
    8878de255b243 mm/shmem: rescan after nonuniform folio splitting
    cb74a50850ffb mm/shmem: discard whole new large folios on fallocate rollback
    5392d2c068ca3 mm/shmem: preserve data in clean folios when splitting fails
    1360e0f9a188c mm/shmem: stop retrying folios that cannot be split
    74c2447520226 tmpfs: preserve explicitly disabled quota limits
    e6158f1736ebc tmpfs: keep the quota soft limits of an unused id
    40e340bab4d07 mm/mempolicy: charge shared policy nodes
    629dc60f4c9de ksmbd: grant a POSIX ACL group entry only to the group's members
    655463ba1de62 net: atl1c: drop oversized RX frames instead of panicking
    4c0567562d9c2 drm/i915/display: Single scaler per pipe on WCL
    4ee42ee47f143 drm/i915/gem: Reset err for each fence entry
    bc60435d85ba2 drm/i915/psr: Don't clip plane state destination rectangle
    5a26fd00a304e drm/i915/psr: Fix SFF and CFF CTL register bit definitions
    0c6350a132817 drm/i915/psr: Disable linked plane sel fetch as well
    0de15419241e5 drm/i915/display: Add enabled pipe planes into state for selective fetch
    de0a14898eab8 drm/i915/psr: Clear selective fetch area when duplicating plane state
    f9f2a155078cf x86/bugs: Select the BHI mitigation based on the attack vector properly
    6a1012ac03e86 rust: cpufreq: fix `undocumented_unsafe_blocks` in `PolicyCpu::from_cpu()`
    2d0d4adb6bade ksmbd: require DELETE access for delete-on-close opens
    2009032471be8 bpf: Fix skb_pull() BUG in __bpf_redirect_neigh()
    3634a1beb0395 ALSA: hwdep: Serialize DSP load requests
    1f32f490350fa ALSA: usx2y: Initialize idle URBs before submitting streams
    57dc5db514ab1 ALSA: us122l: Fix NULL dereference at hwdep open and release
    03d3690ba0671 ALSA: us122l: Add missing NULL check in usb_stream_hwdep_mmap()
    834c2fdf73765 drm/loongson: Handle buffer mapping failures when clearing a BO
    dd76e36520a95 drm/loongson: Fix double free on BO initialization failure
    5d7c97d94c4fc drm/loongson: Fix framebuffer selection in async cursor updates
    733fca41dc147 scsi: target: tcmu: Fix divide-by-zero in data_pages_per_blk store
    8a71f25a34439 scsi: target: Verify the iSCSI ISID is null-terminated
    848f41cc80d6c scsi: bsg: Report synchronous data copyback failures
    3e83be2d64731 ptp: fix use-after-free in extts_fifo_show() reading tsevqs unlocked
    b72664c8d0e6a btrfs: sysfs: restore NOFS context on early return in btrfs_sysfs_add_block_group_type()
    fb28092f5feec sctp: account for chunk padding in sctp_init_cause()
    9049f65440794 drm/vc4: hdmi: enable scrambling before the TMDS clock starts
    41e32cc945604 drm/vc4: hdmi: always cancel the scrambling work synchronously
    dd0e966616d15 drm/vc4: hdmi: power down the BCM2712 PHY when the output is disabled
    3fda55b34d8f1 ipv6: raw: fix use-after-free in rawv6_send_hdrinc()
    42ab880f2b8dd net: jme: keep RX MAC clock enabled for WoL
    318b5a4eb1cec batman-adv: stop originator purge worker before freeing TT
    b73e9f7a4d931 batman-adv: fix skb leak when hard_iface is being released
    4f25e35f6d8b8 batman-adv: dat: initialize orig_node of unfilled candidate slots
    bc9419c51ec01 batman-adv: mcast: validate tracker padding before forwarding
    55044f037d4ae batman-adv: Close OGM aggregation before transmission
    9ea87af4e675a 9p: don't decrement a server-owned zero nlink
    0ca38f8aeca45 9p/xen: validate the response size from the backend
    c8b6eec86742f scsi: target: Fix demo-mode dynamic ACL dev-entry UAF vs LUN teardown
    856e3bf320c77 scsi: aic79xx: Fix NULL pointer dereference in device reset
    2478aec0f0070 scsi: aic7xxx: Use default settings on the SGI O2 onboard controllers
    21ba931b2eec6 xfrm4: use a full socket for local errors
    fb9bcf4d90538 wifi: mac80211: reinstate IEEE80211_TX_CTL_AMPDU flag in ieee80211_tx_prep_agg()
    548546866909b drm/vc4: Drop the BO reservations outside of job_lock
    ceee27de7b9d8 drm/vc4: Publish the output fence outside of job_lock
    4a81139583c23 wifi: cfg80211: fix out-of-bounds read in valid_rule()
    fe21e3acd4ba2 wifi: rsi: Skip TX aggregation setup for non-QoS frames
    bcfdb0a52d61a wifi: brcmfmac: map msgbuf RX packet IDs bidirectional
    16e23c766ecd9 wifi: mac80211: reload TDLS header pointer after skb_linearize()
    07b2d7a3f2b98 drm/drm_crtc: ensure dma_fence_ops remain valid during device unbind
    87ee3db2b50ed drm/panic: Fix kmsg screen hang on a long log line
    d50065a04b8b2 xfrm: espintcp: reorder operations within espintcp_init_sk
    2b1e92bd69d0f xfrm: interface: validate the IP header on xmit
    951a7562ecde3 net/9p/usbg: clear stale client pointer on close
    591939db7cff9 net/9p/usbg: remove bogus context initialization in alloc_requests
    fbdc36c04927c net/9p/usbg: fix out_req buffer leak in disable_usb9pfs
    52544826f3452 net/9p/usbg: call disable_usb9pfs() from usb9pfs_disable()
    a3a82145d7b38 net/9p/usbg: always reset completion when disconnecting
    8748824822212 net/9p/usbg: set client to Disconnected on usb9pfs_disable
    daab785372d9e net/9p/usbg: also disable endpoints on p9_usbg_close
    e1c80ecafc65a net/9p/usbg: Fix use-after-free in disable_usb9pfs()
    daafe568c006d 9p: fix caches_show() out-of-bounds write
    1767c02fb555a 9p/xen: fix refcount leak in p9_xen_response() on wrong tag
    030cebd51fcfa 9p/trans_virtio: reject mount tags longer than NAME_MAX at probe
    b43db97bde49c net/9p/usbg: clear stale request context after abort
    6f66839895b7e xfrm: retry inexact policy lookup after node reinsertion
    a1f5fff926b69 net/9p/usbg: fix prefix matching in device lookup
    0b014c734f70d ns: don't add init_ipc_ns and init_net without namespace support
    f3e90ff5686b1 tg3: Invert restart quirk logic to restrict SNP power-down bypass
    53a6224414752 ipmr: drop packets with unknown ingress VIF
    0e8f3398de571 ipmr, ip6mr: validate packets injected into the register vif on xmit
    377d4dcd15b6c tick/nohz: Reevaluate the tick for kicks flushed outside hardirq
    0ec3cba24bbbd posix-timers: Accept NULL clock_getres() output in stubs
    3d5444e5c8000 scsi: handle out-of-range SG_SET_TIMEOUT values
    420e4a8f2a274 scsi: ufs: bsg: Reject UIC commands with a non-zero result byte
    b745e2838c79a scsi: ufs: bsg: Validate request_len before accessing request
    96ba51c674ad6 f2fs: don't use truncate_inode_pages_final() on live inodes
    6569a9c90fece gpio: pca953x: Preserve wakeup accounting on parent IRQ failure
    1054a6a377ea0 rds: fix out-of-bounds conn_path walks via handshake exthdrs
    410afd6edd3ec net: erspan: set lltx to avoid sch_direct_xmit deadlock
    f207768dac594 tracing: Add the bucket size to expr_field_str()
    d89452f33e825 cxl/events: Test CME counter expiry with equality, not bitwise AND
    f53a26c05855d Bluetooth: selftest: Pin module for selftest debugfs file operations
    ed984cf04143a mfd: ab8500: Fix child device leaks on probe failure
    e138768e628bd fbdev: core: Initialize modelist in framebuffer_alloc()
    0d4e15e25733e ACPI: APEI: accumulate the queued flag across error sections
    d8957533806e9 mm/page_counter: avoid integer overflow in effective_protection()
    104acda598727 wifi: mt76: take rcu_read_lock in the USB/SDIO tx completion path
    4b41267ab65f3 KVM: arm64: timers: Compute an offset-applied CVAL from the current count
    ca9abbb243be1 mm/memcontrol: fix data-race on reading jiffies_64
    e69f64c1d496b PCI/AER: Fix memory leak in aer_recover_work_func() when pci_dev is missing
    e0dd33d541a80 media: mediatek: jpeg: Avoid context access after job finish
    e3b35d8313440 iio: pressure: dps310: fix CFG_REG bit definitions
    d33fed8fb3414 hwmon: (lm70) Fix rounding of negative temperatures
    d866a23b6927b media: adv748x: Fix endpoint reference leaks on probe failure
    4074099e93881 media: require two-byte Cypress type 04 records
    d573c556253c6 media: microchip-isc: fix WB offset and gain register field masking
    c9ede934b7ab3 mm/damon/sysfs-schemes: read sysfs_filter->sz_range only once
    4c3381daae743 devtmpfs: restore mount option reconfiguration on get_tree
    d9fd962fbc846 devtmpfs: make 'devtmpfs_context_ops' static
    09da7c4f34e18 mm: page_alloc: make defrag_mode retries follow the promoted order
    fdc83cebce748 rose: give the sysctl timer limits in milliseconds
    fb6cb37f6262e rose: swap the AX.25 connection of a neighbour under a lock
    183dc9f525534 rose: drop the neighbour reference once when a cleared socket is closed
    f9430b4ad43a5 rose: report a timed out call to connect()
    3d8d48bd71986 rose: hold the socket a received frame is delivered to
    8398a986df60b rose: hold the listener while a Call Request is queued on it
    4a2f512cf6196 netrom: only update the BPQ extension flag on circuit set-up frames
    c529101affc00 netrom: disconnect sockets under their lock when a device goes down
    d85d37c6d99f1 netrom: don't send part of a message that cannot be fragmented whole
    cb1e85ed8804d netrom: check the window size given by the peer
    5546a097850e0 netrom: drop a frame received with a TTL of 0
    1810f0e3025b0 netrom: keep the selected route when a route of a node is removed
    ed3686a12a66e netrom: return the peer node in the address given by recvmsg()
    9289d8d0b9cff netrom: don't give the same circuit ID to two sockets
    4ce5ac4c1f7cd netrom: give a frame back intact when it cannot be delivered
    a2dc8ae62a892 netrom: use the more flag of each frame taken from the resequencing queue
    5dce255668a40 netrom: don't leak frames in nr_route_frame()
    3412e25fdf9d9 netrom: don't convert the maximum number of tries to jiffies
    00c92d9c99950 ax25: don't let connect() find its own socket when calling the same station
    7bdcaf9c22e63 ax25: let a socket connect again after a failed or ended connection
    cc3cfc91e96a3 ax25: keep the window below 8 when a socket goes back to modulo 8
    7cde34f871794 ax25: make 16 the smallest maximum_packet_length of a port
    24c1fa99c2d55 ax25: don't leave half a message on a connection when fragmenting fails
    29eff1c3e763f ax25: free the copy of an IP packet that ax25_send_frame() turned down
    f148fec7fddba ax25: don't test the socket flags of a connection that has no socket
    0a541db0bb349 ax25: put an incoming connection on the listener's queue once it is set up
    4fc2f936ce984 ax25: free the old digipeater path of a listed socket under ax25_list_lock
    a2239e767ae8c ax25: don't copy an uninitialised address to recvmsg()'s caller
    7a76b93231500 ax25: don't take a reference on a gone device in ax25_accept()
    cf3150a48be1e ax25: don't build a frame header from an uninitialised digipeater list
    e887f048102ef 6pack: restart the transmit queue when the interface is opened
    be0410cb1f6a0 mkiss: restart the transmit queue when the interface is opened
    2c6e40eabc79c ax25: free a closed socket when its device goes down
    8b874b2911d65 ax25: don't create a second connection for a link on an incoming SABM
    5cec6046a7445 rose: don't give the same LCI to two calls placed at the same time
    c215f964658de netrom: ignore a BPQ transport timeout below the sysctl minimum
    083305eb5f9f6 rose: arm the neighbour timers with mod_timer()
    e1ed094344bb7 bpqether: fix truncated /proc/net/bpqether on partial reads
    a450a9fd38708 bpqether: leave the Ethernet device's queue and counters alone
    924a4d5a49764 mkiss: don't use a tty write error as a byte count
    601fd64843e9e mkiss: size the frame buffers for worst-case KISS escaping
    f172291abcd80 media: uvcvideo: Force UVC version for Avermedia GC515
    65e9412a6d283 media: uvcvideo: Add autosuspend quirk for AVerMedia Live Gamer HD 2
    b40f16d34ed76 wifi: mac80211: queue frames while off-channel
    54b1f5dc19f79 hwmon: (nct6775) Add ASUS X870/W480 to WMI monitoring list
    891dcd1ade1f4 hwmon: (nct6775) Add ASUS ROG STRIX X870E-H GAMING WIFI7
    b705da46e5bfc wifi: mt76: mt792x: fix negative errno truncation in offload capability
    48ab9100bc0a2 PCI: rcar-gen4: Limit Max_Read_Request_Size to 256 Bytes
    041c507225852 s390/vmcp: Initialize full session info to zero
    cf53c265e1d86 nfsd: shorten extack string returned with dodgy listener
    5f64ad5097ec2 ksmbd: fix tree connection use-after-free in smb2_tree_connect()
    bcbc4a350e3ea net: bgmac: enable interrupts only after NAPI is ready
    e2084710f3768 mtd: rawnand: ndfc: use devm_platform_ioremap_resource()
    eb9b762ac05b6 mtd: rawnand: ndfc: fix gcc uninitialized var
    ecce2c08494c7 mtd: rawnand: ndfc: add CONFIG_OF dependency
    bcfd71c943723 mtd: rawnand: ndfc: use ioread32be/iowrite32be and allow COMPILE_TEST
    3908746447d6c raid6: add missing vzeroupper to AVX2 code
    9763e65a0a458 smb: client: reject FIND data areas that run past the received response
    9b3473e7bc5ec smb: client: reclaim credits for decrypted reads with no matching mid
    9671d68ea085d xfs: forcibly reset quota timers when upgrading to bigtime during repair
    735b6f9a39b45 xfs: reinitialize dquot block if non-first dquot can't load
    f0b879f183021 pppoe: delete session hash entries by pointer match
    9d8912095a029 writeback: keep cleanup_offline_cgwb()'s scan out of syncs
    c593d0e24fe74 ACPI: CPPC: Accept requests to retain immutable autonomous selection
    a4e4d7aaa482c ACPI: CPPC: Propagate errors from cross-CPU FFH calls
    353c0cb4375c5 ACPI: CPPC: Validate FFH register fields before hardware access
    0a22479a1af96 wifi: rtw88: TX report with long timeout for non-PCIE devices
    38086f37fa191 rust: bug: update the SAFETY comment for warn_slowpath_fmt() on UML
    8a16e766cf58c rust: bug: pass TAINT_WARN to warn_slowpath_fmt() on UML
    ffce42b3ae88f mm/damon/core: filter out damos address filter-split failed region
    827439d33d2ef mm/damon/core: remove unreachable damos charge_{target,addr}_from
    9ac33a0cdceac mm/damon/core: handle uninitialized damos_quota_goal->last_psi_total
    24204265161d8 mm/damon/core: skip applying scheme if region split for quota fails
    8bc2054c49b60 raid6: add missing vzeroupper to AVX-512 code
    4e2921d49604c xor: add missing vzeroupper to AVX code
    02c8f665755b1 fsverity: Explicitly require FMODE_READ to retrieve hashes
    d430b66fbb06c io_uring/rsrc: hold uring_lock across index-alloc put_user
    d3e1f1c7644d4 io_uring/poll: don't poll a writer for urgent data
    61a2de0212e76 io_uring/poll: don't poll a writer for a read side hangup
    5310b477e6192 io_uring/poll: cancel all matching requests in one pass
    f448e571bb20a io_uring/cancel: count all requests that a CANCEL_ALL cancels
    18e84dcdf3647 io_uring/sqpoll: do the return-to-userspace work in the SQPOLL thread
    41975e91a4d58 io_uring/sqpoll: don't set IO_SQ_THREAD_SHOULD_STOP on thread exit
    bedd1cd9e54f3 io_uring/sqpoll: don't attach to a thread that is canceling
    96ba960a60999 io_uring/cancel: drop sqd->lock while SQPOLL waits
    0a74960210262 mlxsw: Initialize register query payloads
    a8010d0654682 wifi: brcmfmac: cfg80211: Report port_authorized for 4-way HS offload
    8f0dd27b7ce1b ksmbd: look up stream size by exact xattr name
    dc4a2bfc6f804 KVM: TDX: Don't assume exit_reason[31:16] is all-0 in tdx_to_vmx_exit_reason()
    7c4d268274586 KVM: TDX: Set bits 31:16 to 0 and use UNDEFINED when synthesizing exit reason
    90250826be059 KVM: TDX: Stuff exit_reason with UNDEFINED on wait_for_sept_zap return
    3af94f4e3526e KVM: guest_memfd: take the invalidate lock when unbinding a dying file
    d0c4fb547f9e3 KVM: Only bind memslot to guest_memfd instance for CREATE operations
    1425231422bbb KVM: Harden and prepare for modifying existing guest_memfd memslots
    98362865bb626 KVM: nSVM: Reject KVM_SET_NESTED_STATE if L1 has EFER.LMA=1 && EFER.LME=0
    34f82db865772 NFSD: Complete a cld upcall when copying its reply fails
    51ad0a04107f5 NFSD: Complete a cld upcall when the daemon closes the pipe
    f7d6384577ff5 NFSD: Move the cld upcall message out of the caller's stack frame
    04c8935d0ccb3 NFSD: Send a meaningful CB_RECALL_ANY keep count
    6476bf4d14e31 NFSD: Count the delegations held by each client
    8be28bd11e098 NFS/localio: detect a short read or write before the iterator has moved
    d7515faec4d1b NFSD: stop registering with rpcbind after a failure in listener_set
    27f58542634fb SUNRPC: report local rpcbind calls that get no answer
    1f6e43bb59a76 NFSD: report listener creation failures through extack
    5c0de0d213ab8 nfsd: don't offer flexfiles layouts when NFSv3 isn't being served
    988858637b7e4 exportfs,nfsd: rework checking for layout-based block device access support
    30fd866494e88 exportfs: split out the ops for layout-based block device access
    55caa4ce36f1a exportfs: Complete kernel-doc for struct export_operations
    07d04f905ee25 NFSD/blocklayout: Extract extent mapping from proc_layoutget
    b04699099620b NFSD: map fh_verify() status codes for NFS_ACLv2 replies
    50035734d51b4 NFSD: Move version-specific ACCESS maps into per-version code
    198e79919d561 NFSD: Replace nfsd_write()'s "stable" argument with "iocb_flags"
    526766891f944 smb: align durable reconnect v2 context to 8 byte boundary
    9b75ba374fe03 smb: client: bound POSIX lock data area by response length
    0e712029fa337 NFSv4/pnfs: bound the CB_NOTIFY_DEVICEID array count before allocating
    d7b9258b930b4 xfs: improve dirent bounds checking in scrub and repair
    aa4da869f34ae xfs: refactor directory data block walking loops in scrub
    3b210a9042933 xfs: check for buffer overruns when examining local/remote xattr entries
    00f86af0a260e xfs: break out xattr entry checks into separate functions
    ccdd05f457395 smb: client: validate SMB1 EA list bounds before parsing
    b8bd2ff70a7be mm: remove '!root_reclaim' checking in should_abort_scan()
    490329dbe7d53 smb: client: require stable pages for SMB compression
    9a0b6567936c3 smb: client: reject short SESSION_SETUP responses
    b2817ed0d16c1 smb: client: fix OOB read in the SMB_FIND_FILE_UNIX name scan
    556c3a72f58e0 smb: client: fix OOB read of the resume name sent in TRANS2_FIND_NEXT2
    d2093bb95cbb3 smb: move some duplicate struct definitions to common/fscc.h
    25099c2d17dd2 smb: move list of FileSystemAttributes to common/fscc.h
    b6cc368f87f44 smb: move some duplicate definitions to common/smb2pdu.h
    d536011585320 smb: move create_durable_rsp_v2 to common/smb2pdu.h
    db7a46bedf5a4 smb: move create_durable_handle_reconnect_v2 to common/smb2pdu.h
    40cbfbc740edf smb: move create_durable_req_v2 to common/smb2pdu.h
    2c928de6e6ff7 smb: move smb_sockaddr_in and smb_sockaddr_in6 to common/smb2pdu.h
    3c0a424aabe7a smb: client: hold server info until cifsd exits
    8879c37ad7d77 smb: client: Avoid leaking sensitive data to the heap in connect.c
    d6a3c43c55407 Bluetooth: L2CAP: Ignore connection responses with wrong ident
    c6789ceaf6e28 Bluetooth: L2CAP: Only accept connection responses to outstanding requests
    1485880c4c91d Bluetooth: L2CAP: Reject signalling responses in invalid states
    f1b790d81caad fsverity: Tell LSMs about signature only after verity is enabled
    15797b618528b crypto: sa2ul - Fix HMAC key preparation
    cfccc51330073 nvmet-rdma: fix out-of-bounds write in nvmet_rdma_map_sgl_inline()
    c3fd39ceaaeb4 backing-file: always end a queued write
    63714fa4033b5 cxl/features: Ensure that count is set before access to ent[] __counted_by()
    29fdc91fb672d ALSA: x86: hdmi: fix chmap array missing terminator entry
    082ae8a34170b smb: client: validate the data area in SMB2_read()

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit a87bc350c67fceb3a56b6219a9e7a1651c66e0b4)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../linux/linux-yocto-rt_6.18.bb              |  6 ++---
 .../linux/linux-yocto-tiny_6.18.bb            |  6 ++---
 meta/recipes-kernel/linux/linux-yocto_6.18.bb | 24 +++++++++----------
 3 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb b/meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb
index 8046ac0ed20..6a2c5242041 100644
--- a/meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb
+++ b/meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb
@@ -15,13 +15,13 @@ python () {
         raise bb.parse.SkipRecipe("Set PREFERRED_PROVIDER_virtual/kernel to linux-yocto-rt to enable it")
 }
 
-SRCREV_machine ?= "e4aadf81d9c8366d45a152a22a9002513d6f6f43"
-SRCREV_meta ?= "8168a65304279677481a02a013a3253ff1781969"
+SRCREV_machine ?= "cfe4ddee11496702805671c4053237dc6cde5a80"
+SRCREV_meta ?= "8bae3441da640a5c98bf84b470a17243840fc8ee"
 
 SRC_URI = "git://git.yoctoproject.org/linux-yocto.git;branch=${KBRANCH};name=machine;protocol=https \
            git://git.yoctoproject.org/yocto-kernel-cache;type=kmeta;name=meta;branch=yocto-6.18;destsuffix=${KMETA};protocol=https"
 
-LINUX_VERSION ?= "6.18.63"
+LINUX_VERSION ?= "6.18.65"
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"
 
diff --git a/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb b/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb
index ee931e95a4c..b38fa54fa23 100644
--- a/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb
+++ b/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb
@@ -9,7 +9,7 @@ require recipes-kernel/linux/linux-yocto.inc
 include recipes-kernel/linux/cve-exclusion.inc
 include recipes-kernel/linux/cve-exclusion_6.18.inc
 
-LINUX_VERSION ?= "6.18.63"
+LINUX_VERSION ?= "6.18.65"
 LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"
 
 DEPENDS += "${@bb.utils.contains('ARCH', 'x86', 'elfutils-native', '', d)}"
@@ -18,8 +18,8 @@ DEPENDS += "openssl-native util-linux-native"
 KMETA = "kernel-meta"
 KCONF_BSP_AUDIT_LEVEL = "2"
 
-SRCREV_machine ?= "16c4f7d2842fe2c07df144c5c9619d5f23a5b0c8"
-SRCREV_meta ?= "8168a65304279677481a02a013a3253ff1781969"
+SRCREV_machine ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
+SRCREV_meta ?= "8bae3441da640a5c98bf84b470a17243840fc8ee"
 
 PV = "${LINUX_VERSION}+git"
 
diff --git a/meta/recipes-kernel/linux/linux-yocto_6.18.bb b/meta/recipes-kernel/linux/linux-yocto_6.18.bb
index 3a688d8f364..65ff8c1bcae 100644
--- a/meta/recipes-kernel/linux/linux-yocto_6.18.bb
+++ b/meta/recipes-kernel/linux/linux-yocto_6.18.bb
@@ -17,25 +17,25 @@ KBRANCH:qemux86-64 ?= "v6.18/standard/base"
 KBRANCH:qemuloongarch64  ?= "v6.18/standard/base"
 KBRANCH:qemumips64 ?= "v6.18/standard/mti-malta"
 
-SRCREV_machine:qemuarm ?= "7b1d8e415e0114be2ab978d0e6d456819b1cbf40"
-SRCREV_machine:qemuarm64 ?= "16c4f7d2842fe2c07df144c5c9619d5f23a5b0c8"
-SRCREV_machine:qemuloongarch64 ?= "16c4f7d2842fe2c07df144c5c9619d5f23a5b0c8"
+SRCREV_machine:qemuarm ?= "686646306d57bc71775d237ed8ea9b4ed83d00e9"
+SRCREV_machine:qemuarm64 ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
+SRCREV_machine:qemuloongarch64 ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
 SRCREV_machine:qemumips ?= "62ea92a539f58803a222be98b81118403074206e"
-SRCREV_machine:qemuppc ?= "16c4f7d2842fe2c07df144c5c9619d5f23a5b0c8"
-SRCREV_machine:qemuriscv64 ?= "16c4f7d2842fe2c07df144c5c9619d5f23a5b0c8"
-SRCREV_machine:qemuriscv32 ?= "16c4f7d2842fe2c07df144c5c9619d5f23a5b0c8"
-SRCREV_machine:qemux86 ?= "16c4f7d2842fe2c07df144c5c9619d5f23a5b0c8"
-SRCREV_machine:qemux86-64 ?= "16c4f7d2842fe2c07df144c5c9619d5f23a5b0c8"
+SRCREV_machine:qemuppc ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
+SRCREV_machine:qemuriscv64 ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
+SRCREV_machine:qemuriscv32 ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
+SRCREV_machine:qemux86 ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
+SRCREV_machine:qemux86-64 ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
 SRCREV_machine:qemumips64 ?= "9fb4ff0187c85426f21fd40d4c61b742800f65c4"
-SRCREV_machine ?= "16c4f7d2842fe2c07df144c5c9619d5f23a5b0c8"
-SRCREV_meta ?= "8168a65304279677481a02a013a3253ff1781969"
+SRCREV_machine ?= "e280c895274949f8e71b2fb1b738158597e1bfb7"
+SRCREV_meta ?= "8bae3441da640a5c98bf84b470a17243840fc8ee"
 
 # set your preferred provider of linux-yocto to 'linux-yocto-upstream', and you'll
 # get the <version>/base branch, which is pure upstream -stable, and the same
 # meta SRCREV as the linux-yocto-standard builds. Select your version using the
 # normal PREFERRED_VERSION settings.
 BBCLASSEXTEND = "devupstream:target"
-SRCREV_machine:class-devupstream ?= "1cdda838e8475edf89b73ff0cc952005dd0b1fa7"
+SRCREV_machine:class-devupstream ?= "4700e3adf3b24b39dd4929e9c6d62811ba3ccea8"
 PN:class-devupstream = "linux-yocto-upstream"
 KBRANCH:class-devupstream = "v6.18/base"
 
@@ -43,7 +43,7 @@ SRC_URI = "git://git.yoctoproject.org/linux-yocto.git;name=machine;branch=${KBRA
            git://git.yoctoproject.org/yocto-kernel-cache;type=kmeta;name=meta;branch=yocto-6.18;destsuffix=${KMETA};protocol=https"
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=6bc538ed5bd9a7fc9398086aedcd7e46"
-LINUX_VERSION ?= "6.18.63"
+LINUX_VERSION ?= "6.18.65"
 
 PV = "${LINUX_VERSION}+git"
 
