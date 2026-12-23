Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14240.1798044375333828756
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 08:46:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=sVw5Oh4S;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=aXtkDtwv;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a2a3cbd5ff-85d02528-6dea-446f-8138-ddc9e8f1b5a3-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798044374;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=uw0jntXUeUMmvTQW0QNWtnk3theToY4/JYrqX2LkwLs=;
	b=sVw5Oh4SHh9+bga52uc54V7yNw+jat136OLO2XwNS9ar7JBz4IQIy0EmC6wNF/Oh
	RcimS69st0p2fXwYHASbUY7skvfN8VkOm2FBHX4PsnJMaEaoZX6hiDX47gQDIv15cpf
	JiGK2EXWeyIf/Ej7ScOEdaFpDiit5YY1vRKyWMpo=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798044374;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=uw0jntXUeUMmvTQW0QNWtnk3theToY4/JYrqX2LkwLs=;
	b=aXtkDtwv+sIDT8mWf5LZMfF9AnLMF5VNkmE4Zu4z5of4+nmMhK8HfeZ1ZIVSdLLd
	1OH5Q7DwTtUaVdGm2EZmwra/pkJ8LyT+mezjp7lo+PjWhdAii6ywXfddl6tlJcNez5Z
	FJYOj8MzatRNcC+a0Ks6DcWEnsM9p6z08P5w4KpE=
Content-Type: multipart/mixed; boundary="===============8458334977972432401=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Kris Gavvala <kris.gavvala@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] strace: upgrading to 7.4 FAILED
Message-ID: <010101a2a3cbd5ff-85d02528-6dea-446f-8138-ddc9e8f1b5a3-000000@us-west-2.amazonses.com>
Date: Wed, 23 Dec 2026 16:46:14 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.23-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 16:46:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253628

--===============8458334977972432401==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *strace* to *7.4* has Failed (devtool error).

Detailed error information:

Running 'devtool upgrade' for recipe strace failed.
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2018 targets, 42 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-516757fe7d35a2b9f4733ed6413b731ca08d065f"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:516757fe7d35a2b9f4733ed6413b731ca08d065f"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 10 Local 10 Mirrors 0 Missed 0 Current 20 (100% match, 100% complete)
done.
NOTE: Executing Tasks
NOTE: Tasks Summary: Attempted 103 tasks of which 100 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 965 .bb files complete (0 cached, 965 parsed). 2019 targets, 42 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-516757fe7d35a2b9f4733ed6413b731ca08d065f"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:516757fe7d35a2b9f4733ed6413b731ca08d065f"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 1 Local 0 Mirrors 0 Missed 1 Current 0 (0% match, 0% complete)
done.
NOTE: Executing Tasks
NOTE: Tasks Summary: Attempted 3 tasks of which 0 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
Adding changed files:   0% |                                   | ETA:  --:--:--
Adding changed files:   0% |                                   | ETA:  --:--:--
Adding changed files:   9% |###                                 | ETA:  0:00:01
Adding changed files:  19% |######                              | ETA:  0:00:00
Adding changed files:  28% |##########                          | ETA:  0:00:00
Adding changed files:  38% |#############                       | ETA:  0:00:00
Adding changed files:  48% |#################                   | ETA:  0:00:00
Adding changed files:  57% |####################                | ETA:  0:00:00
Adding changed files:  67% |########################            | ETA:  0:00:00
Adding changed files:  77% |###########################         | ETA:  0:00:00
Adding changed files:  86% |###############################     | ETA:  0:00:00
Adding changed files:  96% |##################################  | ETA:  0:00:00
Adding changed files: 100% |####################################| Time: 0:00:00
INFO: Extracting current version source...
INFO: Extracting upgraded version source...
INFO: Fetching https://github.com/strace/strace/releases//download/v7.4/strace-7.4.tar.xz...
INFO: Rebasing devtool onto d2a8e6493e56d64bc6ee469bedf4e3d15a13addc
WARNING: Command 'git rebase d2a8e6493e56d64bc6ee469bedf4e3d15a13addc' failed:
Auto-merging NEWS
CONFLICT (content): Merge conflict in NEWS
Auto-merging src/bpf.c
Auto-merging tests/bpf-obj_get_info_by_fd-link.c
CONFLICT (content): Merge conflict in tests/bpf-obj_get_info_by_fd-link.c
Auto-merging tests/gen_tests.in

You will need to resolve conflicts in order to complete the upgrade.
INFO: Upgraded source extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/sources/strace
INFO: New recipe is /srv/pokybuild/yocto-worker/auh/build/build/workspace/recipes/strace/strace_7.4.bb
INFO: Changelog extracted to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/strace.txt
INFO: Changelog metadata written to /srv/pokybuild/yocto-worker/auh/build/build/workspace/changelogs/strace.json



Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper
--===============8458334977972432401==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="strace-changelog.txt"

Prepare for 7.4 release.

Update copyright headers.
Headers updated automatically using maint/update_copyright_years.sh
script.

Fix preprocessor indentation.
Indent the C preprocessor directives to reflect their nesting
using the following script:

$ cppi -l $(git grep -El '^[[:space:]]*#[[:space:]]*(if|ifdef|ifndef|elif|else|e
ndif|define|pragma)[[:space:]]' src tests |grep -Ev '\.(in|md|sh|test)$') |while
read f; do
cppi < "$f" > "$f".cppi; mv "$f".cppi "$f"
done

doc: clarify that signal lines show deliveries.

Assisted-by: Little Code Sauce:DeepSeek
Assisted-by: OpenCode:gpt-6.2-sol

doc: clarify Assisted-by trailer placement.
AI attribution should survive later amendments without forcing authors
or tools to reorder the trailer block.

Assisted-by: OpenCode:gpt-6.2-sol

net: decode the PACKET_FANOUT socket option.
Linux kernel commit v3.1-rc1~316^2~229 introduced PACKET_FANOUT with a
packed integer argument.  Linux kernel commit v5.11-rc1~169^2~305^2~1
added a setsockopt form with a maximum group size.  Decode both input
forms, but treat getsockopt replies as at most one packed integer.
Do not require newer build headers to decode the extended form.

Assisted-by: Cursor:Grok-4.7
Assisted-by: OpenCode:gpt-6.2-sol

doc: document the syscall number header convention.
Assisted-by: OpenCode:gpt-6.2-sol

netfilter: decode the batch generation ID attribute.
Linux v4.11-rc1~124^2~137^2~4 added NFNL_BATCH_GENID to batch-begin
messages as an optional network-order value. Decode it there without
applying the batch-begin attribute schema to other messages.

Assisted-by: OpenCode:gpt-6.2-sol

netfilter: decode res_id by message context.
An ordinary nftables message can carry a generation sequence in
res_id, even when the value matches a subsystem ID. Apply the
host-order workaround from Linux v4.3-rc1~28^2~47^2~1 only to batch
begin, as in the batch parser added by Linux v4.11-rc1~124^2~137^2~5.

Assisted-by: OpenCode:gpt-6.2-sol
tests: exercise Netfilter in raw and verbose xlat modes.
Assisted-by: OpenCode:gpt-6.2-sol

rtnl: distinguish bridge MDB requests from replies.
MDB add and delete requests use MDBA_SET_ENTRY (Linux
v3.8-rc1~139^2~3); Linux v5.10-rc1~107^2~166^2~9 added optional
request attributes. Exact get requests use MDBA_GET_ENTRY (Linux
v6.7-rc1~160^2~17^2~2). Neither uses the reply's nested entry list.
Bulk deletion does not accept a group address, as specified by Linux
v6.8-rc1~131^2~110^2~7.

Assisted-by: OpenCode:gpt-6.2-sol

rtnl: decode bridge MDB addresses by EtherType.
The MDB entry's proto field is an EtherType, not a socket address
family. Follow the kernel's MDB entry validator (Linux
v6.7-rc1~160^2~17^2~2) and the L2 multicast support added by Linux
v5.11-rc1~169^2~415. Decode the shorter m68k reply layout used before
Linux v4.3-rc1~96^2~365 added the VLAN ID.

Assisted-by: OpenCode:gpt-6.2-sol

rtnl: preserve malformed multipath nexthop payloads.
An invalid record length cannot establish the boundary of a nexthop
or its attributes.  Preserve what is readable without interpreting
bytes outside a valid record.  A nexthop cannot contain another
multipath list.

Assisted-by: OpenCode:gpt-6.2-sol

nlctrl: resolve the family before decoding its operation IDs.
CTRL_ATTR_OPS can precede CTRL_ATTR_FAMILY_NAME. Resolve the family
before printing operations so that attribute order does not affect
the command names. Fall back to numeric IDs when resolution fails.

Assisted-by: OpenCode:gpt-6.2-sol

nlctrl: use request command names for advertised operations.
The controller advertises operation IDs from the family operation
iterator, even in replies (Linux v2.6.19-rc1~1272^2~75). Using reply
command names can label an ethtool operation as a different command.

Assisted-by: OpenCode:gpt-6.2-sol

netlink: dispatch the Generic Netlink controller by its fixed ID.
The controller is registered at GENL_ID_CTRL (Linux
v4.10-rc1~202^2~402^2~2). A failed registry dump should not prevent
decoding messages for this fixed family ID.

Assisted-by: OpenCode:gpt-6.2-sol

netlink_diag: print multicast group IDs instead of bitmap words.
Linux v3.10-rc1~120^2~379 added the native-word multicast group
bitmap.  Print group IDs so users do not have to interpret the bitmap.
Use whole kernel words even when the tracer and kernel have different
word sizes.  Leave the bytes raw when the kernel word size is unknown.

Assisted-by: OpenCode:gpt-6.2-sol

util: let bitmap scanning use an explicit word size.
A kernel bitmap can have a different word size from a tracee bitmap.
Let callers supply the word size without changing existing users.

Assisted-by: OpenCode:gpt-6.2-sol

smc_diag: preserve full socket ID addresses.
Linux v4.18-rc1~114^2~323^2~2 extended SMC diagnostics to IPv6.
AF_SMC does not distinguish IPv4 from IPv6, so retain all address
bytes rather than interpreting them as IPv4.

Assisted-by: OpenCode:gpt-6.2-sol

inet_diag: preserve BPF socket storage value bytes.
Linux v5.7-rc1~146^2~287^2^2~1 copies map.value_size bytes into
SK_DIAG_BPF_STORAGE_MAP_VALUE without a scalar wire type.  The old
decoder interpreted two-byte values such as de ad as native-endian
integers.

Assisted-by: OpenCode:gpt-6.2-sol

inet_diag: print the underlying protocol in exact raw requests.
Linux v4.10-rc1~202^2~417 added a raw socket diagnostic request with
an underlying protocol. The kernel uses that byte for lookups and
destroy requests, but ignores it for dumps. Recognize exact raw
requests even when the protocol is selected by an attribute.

Assisted-by: OpenCode:gpt-6.2-sol

nlattr: add a bounded iterator for attribute lookahead.
Some decoders need to consult later attributes before printing. Bound
this extra scan independently of the output limit and leave malformed
trailing data handling to the caller.

Assisted-by: OpenCode:gpt-6.2-sol

inet_diag: require complete bytecode and protocol attributes.
Linux v5.9-rc7~34^2~1 requires INET_DIAG_REQ_PROTOCOL to contain
exactly one u32. Clipping a bytecode attribute at an instruction
boundary can also make a prefix look like a complete program.

Assisted-by: OpenCode:gpt-6.2-sol

inet_diag: walk diagnostic bytecode by instruction span.
The old decoder interpreted a port operand as a second opcode and
missed subsequent instructions. Follow the spans used by the kernel's
inet_diag_bc_audit(). Distinguish the four-byte instruction alignment
from the host-condition layout, which is only two-byte aligned on
m68k. Handle the port equality and cgroup comparisons added in Linux
v4.16-rc1~123^2~259 and v5.8-rc1~165^2~383^2, respectively.

Assisted-by: OpenCode:gpt-6.2-sol

inet_diag: print host-condition ports as signed.
The INET_DIAG bytecode executor treats port -1 as a wildcard.

Assisted-by: OpenCode:gpt-6.2-sol

rtnl: print traffic-control bitfield selectors.
Traffic-control bitfield attributes carry a selector as well as a
value. Omitting the selector hides flags explicitly set to zero.
See Linux v5.8-rc1~165^2~183^2~3 for the terse dump flag and
v5.7-rc1~146^2~25^2 for the hardware statistics flags.

Assisted-by: OpenCode:gpt-6.2-sol

rtnl: decode IFLA_DEVLINK_PORT as a nested handle.
Linux v6.2-rc1~99^2~296^2 introduced IFLA_DEVLINK_PORT as a nested
attribute, not a scalar port index. A clipped index can otherwise
look like a valid scalar. The port index is always u32, unlike the
variable-width device index added in Linux v7.1-rc1~173^2~255^2~12.

Assisted-by: OpenCode:gpt-6.2-sol

rtnl: decode variable-width pacing and nexthop values.
These attributes can carry either 32-bit or 64-bit values. See Linux
v6.13-rc1~135^2~413^2~1 for pacing horizons and v6.9-rc1~159^2~50^2~3
and v6.9-rc1~159^2~50^2 for nexthop packet counters.

Assisted-by: OpenCode:gpt-6.2-sol

rtnl: decode NDA_PROTOCOL as a routing protocol ID.
Linux v5.0-rc1~129^2~79 introduced NDA_PROTOCOL to track provenance,
as routes and rules do.  Value 4 in the regression fixture denotes
RTPROT_STATIC, not the IP protocol IPPROTO_IPIP.

Assisted-by: OpenCode:gpt-6.2-sol

rtnl: print NDA_LINK_NETNSID as signed.
Linux v4.0-rc1~133^2~114 introduced NDA_LINK_NETNSID. The rt-neigh
specification added in v6.13-rc1~135^2~103^2~1 declares it as s32.

Assisted-by: OpenCode:gpt-6.2-sol

rtnl: decode addresses in multicast route messages.
Linux uses separate routing family IDs for multicast routes but keeps
ordinary IPv4 and IPv6 source and destination address payloads. See
v2.6.35-rc1~473^2~364^2 and v3.8-rc1~139^2~83, respectively.

Assisted-by: OpenCode:gpt-6.2-sol

rtnl: select the RTA_EXPIRES width by message context.
IPv6 route requests use a different RTA_EXPIRES format from multicast
route replies. See Linux v4.5-rc1~128^2~128 for the IPv6 lifetime and
v4.17-rc1~148^2~327^2 for the shared multicast route producer.

Assisted-by: OpenCode:gpt-6.2-sol

nlattr: allow decoders to require complete attribute payloads.
The attribute walker clips payload lengths to the available bytes. A
clipped payload can then look like a valid scalar. Let callers opt in
per attribute type without changing the default for existing decoders.

Assisted-by: OpenCode:gpt-6.2-sol

rtnl: print route cache expiry as signed.
The UAPI declares rta_cacheinfo.rta_expires as signed. Linux
v3.6-rc1~30^2~15 allows expired IPv6 routes to report negative values.

Assisted-by: OpenCode:gpt-6.2-sol

rtnl: decode route lookup ports in network byte order.
Route lookup port attributes are in network byte order, as defined
for IPv4 by Linux v4.18-rc1~114^2~165^2~2 and for IPv6 by
v4.18-rc1~114^2~165^2~1.

Assisted-by: OpenCode:gpt-6.2-sol

netlink: print port IDs as unsigned values.
The Netlink UAPI defines both fields as unsigned port IDs, not as
process IDs subject to PID namespace translation.

Assisted-by: OpenCode:gpt-6.2-sol
doc: require field-printing helpers in decoders.
Assisted-by: OpenCode:gpt-6.2-sol

doc: consolidate contributor guidance around workflows.
Keep instructions at the point where they affect a decision. Make the
shared guides authoritative without requiring agents to follow optional
links for critical rules, and retain worked examples where they save
contributors from reconstructing a procedure.

Assisted-by: OpenCode:gpt-6.2-sol

doc: align developer guides and man pages with current behavior.
Use the current implementation and test harness as the reference so
users can rely on option descriptions and contributors can follow the
examples without inheriting outdated assumptions.

Assisted-by: OpenCode:gpt-6.2-sol

netlink: pass message flags to Generic Netlink decoders.
A family decoder needs the message flags to distinguish a reply from a
request echoed inside an error message.  Allow it to decline commands
it does not recognize without losing the generic decoding.

Assisted-by: OpenCode:gpt-6.2-sol

color: fix build with older termcap headers.
Older termcap headers declare tgetnum with a char * parameter.  With
-Wwrite-strings and -Werror, passing a string literal fails to compile.
A writable array works with either declaration without casting away
const.

Fixes: v7.0~32 "Implement optional colorized trace output"
Assisted-by: OpenCode:gpt-6.2-sol

Update ioctl entries from linux v7.4.

doc: clarify how to structure and register decoder tests.
A passing comparison does not show that every xlat mode exercises the
same cases or that a fixture can run without its usual runner.  Document
those requirements alongside the standard test workflow.

Assisted-by: OpenCode:gpt-6.2-sol

tests: fix PID padding in getsiginfo-esrch.
strace -f in file output mode left-aligns PIDs in a field at least
five characters wide. Without that padding, the test fails for
PIDs shorter than five digits even when the trace output is correct.

Fixes: v7.3-50-g3a4f0c7c3969 "strace: handle ESRCH from PTRACE_GETSIGINFO during
termination"

netlink: decode extended ACK attributes in NLMSG_DONE.
Dump completion extended ACKs can include attributes such as those
added by Linux v6.10-rc1~153^2~190^2~1. Decode them after the status
when flagged. Print known negated errno values symbolically in the
same status field whether or not extended ACK attributes are present.
Leave family-specific decoding unchanged.

Assisted-by: OpenCode:gpt-6.2-sol

netlink: print NLM_F_ACK_TLVS on NLMSG_DONE.
The kernel can flag an extended ACK even if there is no room to append
its attributes. Name the flag independently of payload decoding.

Assisted-by: OpenCode:gpt-6.2-sol

netlink: share extended ACK attribute decoding.
Separate decoding of the attributes from locating them in NLMSG_ERROR,
so NLMSG_DONE can reuse the decoder without sharing the echo handling.

Assisted-by: OpenCode:gpt-6.2-sol

netlink: decode missing-attribute extended ACK details.
Linux v6.1-rc1~170^2~313^2~4 added the missing type ID and the
nest offset, both native-endian 32-bit integers. The type ID is
request-specific, so show it numerically without interpreting the offset.

Assisted-by: OpenCode:gpt-6.2-sol

netlink: decode NLMSGERR_ATTR_POLICY.
Show the policy details exported in extended ACKs since Linux kernel
commit v5.10-rc1~107^2~33^2.

Assisted-by: OpenCode:gpt-6.2-sol

netlink: share single-policy attribute decoding.
Extended ACKs and Generic Netlink controller replies use the same
attributes to describe a policy, but wrap them differently.

Assisted-by: OpenCode:gpt-6.2-sol

netlink: fix attribute offset in uncapped NLMSG_ERROR.
The kernel pads the echoed request before appending extended ACK
attributes.  Do not mistake the padding for an attribute header.

Assisted-by: OpenCode:gpt-6.2-sol

doc: clarify when to use value-indexed xlat tables.
Decoder output tests do not distinguish indexed lookup from the default
linear lookup. Document when to choose indexed lookup, including for
dense one-based enums, and point agents to the xlat reference.

Assisted-by: OpenCode:gpt-6.2-sol

tests: skip int_0x80 when IA32 emulation is unavailable.
An x86-64 kernel can have IA32 emulation built in but disabled at boot.
Probe the entry point directly so the test does not depend on access to
the kernel configuration or mistake a strace decoding failure for a
missing kernel feature.

Assisted-by: OpenCode:gpt-6.2-sol

rtnl_addr: decode AF_PACKET multicast addresses.
Linux commit v7.4-rc1~136^2~16^2~2 added link-layer multicast dumps
using IFA_MULTICAST to carry the hardware address.

Assisted-by: OpenCode:gpt-6.2-sol

rtnl_link: decode IFLA_PACING_OFFLOAD.
Decode the pacing offload setting introduced by Linux commit
v7.4-rc1~136^2~421^2~6.

Assisted-by: OpenCode:gpt-6.2-sol

nlctrl: decode the Netlink policy byte order attribute.
Decode the byte order reported by policies for big-endian attributes
since Linux commit v7.4-rc1~136^2~400.

Assisted-by: OpenCode:gpt-6.2-sol

landlock: decode namespace and capability permissions and rules.
Decode the ABI 12 permission fields added by Linux commits
v7.4-rc1~149^2~7 and v7.4-rc1~149^2~6.

Assisted-by: OpenCode:gpt-6.2-sol

net: decode thread pidfd socket options and control messages.
Linux commits v7.4-rc1~245^2^2~7 and v7.4-rc1~245^2^2~3 added
thread-specific variants of the existing pidfd socket interfaces.

Assisted-by: OpenCode:gpt-6.2-sol

capability: share full capability IDs.
Keep full Linux capability numbers in a shared header, separate from
word-relative indices used by the capget and capset decoder.

Assisted-by: OpenCode:gpt-6.2-sol

tests: mitigate scheduling races in sleep tests.
Keep testing restart decoding when scheduling delays let a sleep
complete before SIGALRM can interrupt it. The sleep tests no longer
check for a SIGALRM line at a fixed point in the trace. The pselect6
and restart_syscall tests still check the signal's formatting.

References:
Assisted-by: ChatGPT:GPT-6
Assisted-by: OpenCode:gpt-6.2-sol

netlink: delimit the elements of netlink message and attribute arrays.
Netlink messages and attributes are printed as arrays built by hand,
so their elements lack the delimiters that print_array_ex provides.
Delimit every element and report a header that cannot be fetched as
a fetch failure of the array.  Traditional output is unchanged.

Assisted-by: Claude:claude-fable-5-2

print_fields: emit hex dumps of syscall data in structured output.
In structured output mode, the data that -e read=set or -e write=set
dumps is emitted within the syscall event as its io_dump field instead
of as hex dump lines after the event: a bytes value holding the dumped
data, or, for a vector of buffers, an array of such bytes values, one
per dumped buffer.  When the data cannot be fetched completely, the
bytes value holds the data fetched so far, its size field gives the
size of the whole data, and its fetch_failed_addr field gives the
address where fetching stopped.  The event is closed after the dumps.

Assisted-by: Claude:claude-opus-5-5

Print hex dumps of syscall data using new functions.
Print the dumps requested by -e read= and -e write= through
the printing layer, which is given the dumped bytes and formats
the lines itself, so that structured output can emit the data
in its own way.  Traditional output is unchanged.

Assisted-by: Claude:claude-opus-5-5

syscall: separate the end of the syscall line from the end of the event.
What is printed after the syscall line on exiting a syscall, such as
the dumps requested by -e read= and -e write=, belongs to the syscall
event.  End the line before it and the event after it, so that
structured output can keep it within the event.  Traditional output
is unchanged.

Assisted-by: Claude:claude-fable-5-2

util: pass the type of the value to print_quoted_cstring.
Most callers of print_quoted_cstring name the type of the string
right before the call.  Take the type as an argument instead, so that
every string it prints is typed, including the file system label of
FS_IOC_GETFSLABEL and FS_IOC_SETFSLABEL and the strings of statmount
string sequences.  Traditional output is unchanged.

Assisted-by: Claude:claude-fable-5-2

util: label strings printed in hexadecimal by decoders as bytes.
A decoder that passes QUOTE_FORCE_HEX to printstr_ex prints data it
knows to be binary.  Describe such a value as "bytes" instead of
"string" in structured output.  Traditional output is unchanged.

Assisted-by: Claude:claude-fable-5-2

util: name the type of strings printed by printstr_ex.
Give the strings printed by printstr_ex the same typed representation
as other values.  Array elements that are strings need an object of
their own to hold the type.  Traditional output is unchanged.

Assisted-by: Claude:claude-fable-5-2

print_fields: emit structured strings as arrays of byte values.
Consumers of structured output need the exact bytes of a string, so
emit them as an array of decimal integers instead of the quoted text,
without the trailing NUL byte that traditional output omits.

Assisted-by: Claude:claude-fable-5-2

util: quote strings in printstr_ex using tprints_quoted_string.
Let the printing layer format the fetched bytes using the shared buffer.
If allocating that buffer fails, print a placeholder and keep tracing
without changing the read result returned to callers.

Assisted-by: Claude:claude-fable-5-2

print_fields: keep the buffer for quoted strings between calls.
Reuse one buffer that grows on demand so printing large strings does not
require an allocation on every call.

Assisted-by: Claude:claude-fable-5-2

print_fields: move quoting of printed strings into a new function.
Let the printing layer choose how to render quoted strings without
changing traditional output.

Assisted-by: Claude:claude-fable-5-2

print_fields: emit structured syscall durations.
Preserve the measured duration independently of the display precision
so structured consumers can use the full value or reproduce the
traditional --syscall-times rendering. Leave traditional output
unchanged.

Assisted-by: Claude:claude-opus-4-8

Use a shared enum for time scales.
Use named units instead of bare integer divisors so defaults and
assignments show which precision they select. A named invalid value
lets parsers return the scale directly without output parameters.
Derive fractional width from the scale so the two cannot get out of
sync. Keep the existing defaults and output.

Assisted-by: OpenCode:gpt-6.2-sol

sockaddr: emit the AF_UNIX socket path as a structured sun_path value.
Traditional output marks abstract AF_UNIX addresses with a leading @.
Give structured consumers a separate boolean marker so they can tell
abstract addresses from pathname addresses without parsing a prefix.
Traditional output is unchanged.

Assisted-by: Claude:claude-fable-5-2

Name string and bytes field types in structured output.
Quoted-string printers emit only the value in structured output, so
callers must supply the type.  Traditional output is unchanged.

Assisted-by: Claude:claude-fable-5-2

util: emit structured path values from printpathn.
Fetched paths need a type in structured output; null and unreadable
addresses already have one.  Traditional output is unchanged.

Assisted-by: Claude:claude-fable-5-2

print_fields: emit separate structured array indices and values.
Give structured consumers distinct index and value fields so they do
not have to parse the traditional [index]=value notation. Leave
traditional output unchanged.

Assisted-by: Claude:claude-fable-5-2

print_fields: wrap structured scalar array elements in objects.
Scalar printers emit fields, so structured arrays need an object for
those fields at each element, as in the generic array printer.
Traditional output is unchanged.

Assisted-by: Claude:claude-fable-5-2

Print resource limits using tprint_rlim.
Introduce tprint_rlim, a new function that prints a resource limit
followed by its symbolic form according to the xlat style, and use it.

Assisted-by: Claude:claude-opus-5-5

kd_ioctl: print UNI_DIRECT_BASE screen map entries via print_xlat_ex.
Hand-formatted direct-to-font screen map entries would appear as plain
text in structured output.  Use the usual xlat printer to preserve both
the numeric value and the UNI_DIRECT_BASE+offset expression.
Traditional output is unchanged.

Assisted-by: Claude:claude-opus-5-5

nlattr: print integer netlink attributes using PRINT_VAL_* macros.
Route netlink integers through the common printing layer so structured
output can represent them as numbers.  Traditional output is unchanged.

Assisted-by: Claude:claude-fable-5-2
print_fields: move array element fetch failure printing into a helper.

Assisted-by: Claude:claude-fable-5-2
Assisted-by: OpenCode:gpt-6.2-sol

print_fields: centralize syscall error formatting.
Keep errno lookup in syscall handling and move error formatting into
the printing layer.

Assisted-by: Claude:claude-fable-5-1
Assisted-by: Claude:claude-opus-4-8

print_fields: emit sysret strings as structured object fields.

Assisted-by: Claude:claude-fable-5-1
Assisted-by: Claude:claude-opus-4-8

print_fields: reset terminal color at the end of the event.
Injection notes and syscall duration belong to the event, not to the
return value.  Tie the final color reset to the event so the return
value can end before those annotations without changing text output.

Assisted-by: Claude:claude-fable-5-1
Assisted-by: Claude:claude-opus-4-8

syscall: add an event-end hook for syscall output.
A structured event can contain information beyond the return value.
Give event framing its own end hook without changing text output.

Assisted-by: Claude:claude-fable-5-1
Assisted-by: Claude:claude-opus-4-8

print_fields: separate syscall duration formatting from measurement.
Keep elapsed-time calculation in syscall handling so the printing
layer can choose how to render --syscall-times without measuring time.

Assisted-by: Claude:claude-opus-4-8

print_fields: move non-null address printing into a helper.
Keep the NULL check in printaddr64 and let the printing layer control
how non-NULL addresses are rendered.

Assisted-by: Claude:claude-fable-5-2

print_fields: preserve the address type for NULL in structured output.
Represent NULL as a typed address so consumers can handle it the same
way as non-NULL pointers.

Assisted-by: Claude:claude-fable-5-2

print_fields: represent negated values in structured output.
Preserve both the stored signed scope and its decoded constant by
giving the negation its own structured value.

Assisted-by: Claude:claude-opus-5-5

sockaddr: frame negated AF_TIPC scopes.
Separate negation from symbol rendering so structured output can
represent both without changing the traditional text.

Assisted-by: Claude:claude-opus-5-5

print_fields: represent structured characters as numeric bytes.
Use numeric byte values in structured output so non-printable
characters need no separate escaping convention.

Assisted-by: Claude:claude-opus-5-5

print_fields: centralize single-character rendering.
Route single-byte character output through one helper so structured
output can encode it consistently.

Assisted-by: Claude:claude-opus-5-5

print_fields: omit hex padding in structured output.
Keep width padding for text display only, so structured hexadecimal
values use the same representation regardless of the printer.

Assisted-by: Claude:claude-opus-5-5

util: emit typed values for dereferenced integers.
Use the same typed scalar representation for dereferenced integers as
for direct values, retaining each helper's numeric format.

Assisted-by: Claude:claude-opus-4-8

xlat: emit structured const values.
Keep the raw value and any available symbol together for structured
consumers.  Reuse the verbose lookup path when the decoder leaves the
xlat style unspecified.

Assisted-by: Claude:claude-opus-4-8
print_fields: document the printer ordering convention.
Assisted-by: OpenCode:gpt-6.2-sol

print_fields: move remaining inline printers out of the header.
Keep printer implementations in the source files so the shared header
no longer needs to select between trace output and stdout.  Establish
the printer order up front to avoid relocating new code later.

Assisted-by: OpenCode:gpt-6.2-sol

print_fields: confine printing adapters to shared inline code.
Use native printers in single-build code so the adapters are reserved
for code shared by strace and its tests. Keep symbolic constant
rendering with the other field printers.

Assisted-by: OpenCode:gpt-6.2-sol

util: document string quoting and printing helpers.
Clarify when a NUL counts as a terminator, when a truncation marker is
printed, and which failures are reported to callers.

Assisted-by: OpenCode:gpt-6.2-sol

util: do not mark failed string quoting as truncation.
The quoting helper can return -1 after printing an unavailable value.
Do not append an ellipsis unless quoting succeeded and found no NUL.

Fixes: v4.19~211 "Introduce print_quoted_cstring"
Assisted-by: OpenCode:gpt-6.2-sol

util: do not omit a NUL byte at the point where a string is cut.
When a string printed with QUOTE_OMIT_TRAILING_0 was longer than
the -s limit and the last byte within the limit was NUL, that byte
was taken for the trailing NUL: it was omitted and no ellipsis was
printed, e.g. the 8-byte value "foo\0bar" was printed as "foo" under
-s 4.  Print it as "foo\0"... instead.

Fixes: v4.16~294 "xattr: use printstr_ex instead of print_quoted_string"
Assisted-by: Claude:claude-fable-5-2

msghdr: print undecoded msg_control bytes in hex.
The address after the ellipsis marks bytes that were already fetched
but could not be decoded as another control message.  Show the bytes
as a quoted hex string, like the netlink decoders do for a short header.
Honor the string length limit and keep a separate ellipsis for bytes
omitted by the optmem_max cap.

Assisted-by: OpenCode:gpt-6.2-sol

doc: clarify what belongs in commit messages.
Readers should be able to understand the intent without reading the
diff, and maintainers should find technical details next to the code.

Assisted-by: OpenCode:gpt-6.2-sol

doc/DECODER_API.md: note address guards for syscall-entry decoders.
Generalize the review feedback received during
 into a note for decoder
developers.

Assisted-by: Antigravity:Gemini-4-Neon
Assisted-by: Codex:gpt-6.2-astra

tests: test Netlink recvmsg decoding across split iovec buffers.
Receive a kernel-generated NLMSG_ERROR echoing a request containing a
fake struct nlmsghdr in its payload, split across two iovecs where
iov[1] has capacity larger than the remaining received bytes (testing
short read relative to total iov_len).  Verify that the echoed payload
matches the original request payload and that strace outputs iov[1] as
raw hex rather than misinterpreting it as a top-level Netlink message.

Assisted-by: Antigravity:Gemini-4-Neon
Assisted-by: Codex:gpt-6.1-terra

tests: test Netlink sendmsg decoding across split iovec buffers.
Verify decoding of Netlink messages spanning across multiple iovec
buffers on sendmsg:
- A single message split across two iovecs, verifying that the payload
  continuation in the second iovec is printed as raw hex and is not
  misinterpreted as a new Netlink header even if it contains bytes
  matching a valid header structure.
- A split message followed by another complete Netlink message in the
  same subsequent iovec buffer, verifying that once the pending payload
  bytes are exhausted, top-level Netlink message decoding properly
  resumes and the buffer elements are enclosed in array brackets.
- A message split across three iovec buffers, followed by a complete
  message in a fourth iovec to verify decoding resumes when the
  continuation ends exactly at the previous iovec boundary.
- A Netlink header itself split across two iovecs (< sizeof(struct nlmsghdr)
  in the first iovec), verifying that subsequent iovecs are output as raw
  hex rather than misinterpreted as top-level Netlink headers.
- Alignment padding (NLMSG_ALIGN) crossing an iovec boundary, followed
  by a complete Netlink message in the second iovec.
- A split message with a NULL continuation iovec, verifying that it
  prints as NULL and subsequent iovecs are printed as raw hex.

Use print_quoted_hex() for expected raw struct nlmsghdr byte sequences
so that expectations are endian-independent.

Assisted-by: Antigravity:Gemini-4-Neon

netlink: track pending message length across iovec buffers.
When a Netlink message is split across multiple iovec buffers (e.g. in
recvmsg or sendmsg), decode_netlink previously treated each iovec buffer
as the beginning of a new Netlink message.  If the previous buffer
contained an incomplete Netlink message (such as an NLMSG_ERROR whose
payload spans into subsequent buffers, or a Netlink header itself split
across buffers), the remainder of that message could be misinterpreted
as a top-level Netlink message, potentially leading to erroneous
decoding or state updates from echoed request payloads.

Track the pending message length across iovec buffers in
print_struct_msghdr via a context passed to iov_decode_netlink.  If a
message was incomplete in a preceding buffer, output the remaining
unconsumed bytes as raw hex.  Once the pending bytes are exhausted,
resume decoding within an iovec only if its base is non-NULL and
addr + consumed does not wrap.  If either check fails, or if framing
cannot be determined (e.g. a split or unreadable Netlink header, invalid
nlmsg_len, or truncated sequence), use DECODE_NETLINK_FRAMING_UNKNOWN
so that subsequent iovec buffers are printed as raw hex rather than
misinterpreted as top-level Netlink messages.

Assisted-by: Antigravity:Gemini-4-Neon
doc: add openSUSE/SUSE installation instructions.
xlat: update V4L2_CID_* base constants.
Assisted-by: OpenCode:gpt-6.2-sol
xlat: update LANDLOCK_RULE_* constants.
Assisted-by: OpenCode:gpt-6.2-sol
xlat: update KVM_CAP_* constants.
Assisted-by: OpenCode:gpt-6.2-sol
xlat: update KEY_SPEC_* constants.
Assisted-by: OpenCode:gpt-6.2-sol
xlat: update IFLA_* constants.
Assisted-by: OpenCode:gpt-6.2-sol
xlat: update IFA_F_* constants.
Assisted-by: OpenCode:gpt-6.2-sol
xlat: update NL80211_CMD_* constants.
Assisted-by: OpenCode:gpt-6.2-sol
xlat: update NL_POLICY_TYPE_ATTR_* constants.
Assisted-by: OpenCode:gpt-6.2-sol
xlat: update ETHTOOL_MSG_* constants.
Assisted-by: OpenCode:gpt-6.2-sol
xlat: update SCM_* constants.
Assisted-by: OpenCode:gpt-6.2-sol
xlat: update SO_* constants.
Assisted-by: OpenCode:gpt-6.2-sol
xlat: update SECCOMP_FILTER_FLAG_* constants.
Assisted-by: OpenCode:gpt-6.2-sol
xlat: update OPEN_TREE_* constants.
Assisted-by: OpenCode:gpt-6.2-sol
xlat: update CLOSE_RANGE_* constants.
Assisted-by: OpenCode:gpt-6.2-sol
xlat: update AUDIT_* constants.
Assisted-by: OpenCode:gpt-6.2-sol

tests: fix fallocate test build with musl.
The test assumes that when <fcntl.h> defines FALLOC_FL_WRITE_ZEROES it
also defines all the other FALLOC_FL_* constants, which holds for glibc
because its <fcntl.h> includes <linux/falloc.h>.  musl, since commit
94c40a61 ("fcntl.h: add new fallocate operation flags"), defines
FALLOC_FL_WRITE_ZEROES and the other operation flags in <fcntl.h>
itself, but not the deprecated FALLOC_FL_NO_HIDE_STALE, so
<linux/falloc.h> is not included and the build fails:

  src/xlat/falloc_flags.h:24:7: error: use of undeclared identifier
  'FALLOC_FL_NO_HIDE_STALE'

Include <linux/falloc.h> unless FALLOC_FL_NO_HIDE_STALE is defined as
well.

Fixes: fe4727a51 ("xlat: update FALLOC_* constants")
Assisted-by: Claude:claude-opus-5-5

nlattr: decode group ID attributes using printgid.
decode_nla_gid used to call decode_nla_uid, so group ID netlink
attributes were printed using printuid.  Print them using printgid, so
that structured output can describe them as group IDs.  Traditional
output is unchanged.

Assisted-by: Claude:claude-fable-5-2

keyctl: name the output buffer of public key operations consistently.
When the parameters of a KEYCTL_PKEY_ENCRYPT, KEYCTL_PKEY_DECRYPT, or
KEYCTL_PKEY_SIGN operation cannot be fetched, the fourth argument is
printed on entering as a plain address.  It was named "in2" although
for these operations it is the output buffer, which is named "out"
when it is printed on exiting.  Traditional output is unchanged.

Assisted-by: Claude:claude-fable-5-2

bpf: decode eBPF unwind instruction selectors.
Linux kernel commit v7.4-rc1~121^2~4^2~5 introduced unwind jump and exit
selectors.  Decode src_reg according to the instruction opcode instead
of treating these selectors as register numbers.

Assisted-by: OpenCode:gpt-6.1-sol

bpf: decode cgroup struct_ops queries and links.
Decode the query selector, attachment attributes, and link information
introduced by Linux kernel commit v7.4-rc1~121^2~142^2~6.

Assisted-by: OpenCode:gpt-6.1-sol

bpf: decode BPF_PROG_STREAM_OPEN and program stream IDs.
Decode the stream file descriptor interface introduced by Linux kernel
commit v7.4-rc1~121^2~95^2~3.  Share symbolic stream ID decoding with
BPF_PROG_STREAM_READ_BY_FD.

Assisted-by: OpenCode:gpt-6.1-sol

bundled: update linux/bpf.h to v7.4-rc3.
Keep the local struct_ops information layout in sync with the bundled
header so the generated ABI assertions continue to compile.

Assisted-by: OpenCode:gpt-6.1-sol

io_uring: decode extended registered buffer updates.
Linux kernel commit v7.4-rc1~66^2~10 introduced extended buffer
updates, and v7.4-rc1~66^2~7 added DMA-BUF descriptors.  Decode
the extended format only for IORING_REGISTER_BUFFERS_UPDATE with
IORING_RSRC_UPDATE_EXTENDED set, preserving iovec decoding for
ordinary buffer registration and updates and fd arrays for files.

Assisted-by: OpenCode:gpt-6.1-sol
xlat: update IORING_FEAT_* constants.
Assisted-by: OpenCode:gpt-6.1-sol
bundled: update linux/io_uring.h.
Assisted-by: OpenCode:gpt-6.1-sol
xlat: update PERF_ATTR_SIZE_* constants.
Assisted-by: OpenCode:gpt-6.1-sol
Update decoding of struct perf_event_attr.
Assisted-by: OpenCode:gpt-6.1-sol

tests: fix YAMA attach diagnostics test cleanup and expectations.
Failed assertions bypassed cleanup, leaving the sleep process alive
until TIMEOUT_DURATION elapsed.  Also, disable_ptrace forces EPERM
without dropping CAP_SYS_PTRACE, so scopes 1 and 2 must not produce
YAMA hints when that capability is effective.

References:
Assisted-by: OpenCode:gpt-6.1-sol

tests: fix injection option ordering for file_getattr-success tests.
gen_tests.sh recognizes injection tests only when the injection option
is the first argument after the test name.  Put it first so the
file_getattr success tests perform the syscall tampering checks.

Assisted-by: OpenCode:gpt-6.1-sol

desc: do not print stray closing brackets in the select result.
The result of select and its variants was formatted with a closing
bracket after every fetched descriptor set once anything had been
formatted, including a set without ready descriptors, e.g.
"= 2 (in [1]], except [2])".  Close only the sets that are printed.

Assisted-by: Claude:claude-opus-5-5

ldt: print the get_thread_area u_info argument name once under -N.
The decoder printed the "u_info" argument name on entering and again
on exiting, producing "get_thread_area(u_info=NULLu_info=)" under -N
(--arg-names).  Print it only on entering.

Fixes: d3edad58e ("src: annotate syscall parsers using tprints_arg_name and
tprints_arg_next_name")
Assisted-by: Claude:claude-opus-5-5

times: print the buf argument name once under -N.
The decoder printed the "buf" argument name on entering and again on
exiting, producing "times(buf=buf=...)" under -N (--arg-names).
Print it only on exiting, where the argument is decoded.

Fixes: d3edad58e ("src: annotate syscall parsers using tprints_arg_name and
tprints_arg_next_name")
Assisted-by: Claude:claude-opus-5-5

strace: handle ESRCH from PTRACE_GETSIGINFO during termination.
A tracee can become unavailable for ptrace operations after wait4 reports
a signal-delivery-stop, for example when another thread calls exit_group.
PTRACE_GETSIGINFO then fails with ESRCH, which next_event currently treats
as a group-stop.  If the tracee reaches PTRACE_EVENT_EXIT before the
subsequent PTRACE_LISTEN, that request fails with EIO and strace aborts
the trace, killing remaining tracees when kill-on-exit is enabled.

Skip the stale event on ESRCH and let subsequent termination events be
processed normally.  Recognize a group-stop only on EINVAL and diagnose
unexpected errors.  Add synchronized regression tests with and without
seccomp-BPF tracing, forcing the query failure before killing the tracee.

Fixes: v4.7~186 "Add experimental code to use PTRACE_SEIZE, disabled by default"
Resolves:
Assisted-by: OpenCode:gpt-6.1-sol

print_fields: open a structured object for every struct field.
In structured output every struct field value is an object of its own.
Rather than bracketing each field at its print site, tprints_field_name()
opens the object, and the surrounding structure terminates it when it
advances to the next field or ends: tprint_struct_next(),
tprint_struct_end(), tprint_union_next() and tprint_union_end() close the
object that tprints_field_name() opened.  Traditional output is unchanged.

Assisted-by: Claude:claude-opus-4-8

util: emit structured fd values.
A file descriptor is a value of its own kind, and structured output boxed
it as a plain decimal, so a consumer could not tell a descriptor from a
count.  Emit it as a value of the fd type.  Struct fields holding a
descriptor are printed through printfd and print_dirfd, which name the
value type; the field object is opened by tprints_field_name and
terminated by the enclosing structure.  Traditional output is unchanged.

Assisted-by: Claude:claude-opus-4-8

Emit structured uid and gid values.
User and group IDs are printed as unsigned decimals with -1 as the
special value, and structured output boxed them as plain unsigned or
decimal values, so a consumer could not tell an ID from a count.  Give
them the uid and gid value types: PRINT_VAL_UID and PRINT_VAL_GID for
the values, PRINT_FIELD_UID and PRINT_FIELD_GID for struct fields, and
the RVAL_UID and RVAL_GID return value classes for the syscalls that
return an ID.  getgid and getegid, until now decoded as getuid, get
their own decoder so they can return a gid.  Traditional output is
unchanged.

Assisted-by: Claude:claude-fable-5-1

syscall: give the interrupted return value a dedicated helper.
Route the pseudo return value of an interrupted syscall through a new
tprint_sysret_interrupted helper instead of the generic
tprint_sysret_pseudo_rval, so that the structured output backend can
later tell an interrupted syscall from one whose return value could not
be obtained.  Traditional output is unchanged.

Assisted-by: Claude:claude-opus-4-8

util: emit structured addr values from printaddr64.
Emit a pointer as {"type": "addr", "raw": "0x..."} in structured output
mode, so that every address printed via printaddr or printaddr64 is a
typed value.  Traditional output is unchanged.

Assisted-by: Claude:claude-opus-4-8

print_fields: define structured_output as a compile-time constant.
Define structured_output as a constant false.  Guarding structured
output rendering on it keeps the compiler dropping those branches, so
traditional output is unchanged, until the commit that introduces the
structured output backend turns it into a real variable.

Assisted-by: Claude:claude-opus-4-8

util: bracket array elements for structured output.
In structured output each element of an array is an object.  Bracket
each printed element with tprint_object_begin and tprint_object_end,
leaving the array value framing and the element separator to the
tprint_array_* primitives.  Traditional output is unchanged.

Assisted-by: Claude:claude-opus-4-8

print_fields: introduce structured output stubs for integer values.
Prepare the abstract printers for a structured output backend without
changing traditional output.  The new printers are inline stubs until
the commit that introduces the structured output backend provides real
bodies.  Integer values are the first to be routed through them: each
PRINT_VAL_* rendering is emitted as a typed value with a "type" field
naming the representation and a quoted "raw" field holding the
traditional rendering.

Assisted-by: Claude:claude-opus-4-8

Replace the printnum format argument with per-format helpers.
printnum_int, printnum_short, and printnum_int64 took a printf format
string that every caller filled in with a fixed literal chosen to match
the value being decoded.  The format therefore duplicated information
the caller already had, and the only distinctions ever used were decimal,
unsigned, and hexadecimal output.  printnum_fd, printnum_pid, and
printnum_addr_* already encode the formatting in the function name rather
than passing it as data; bring the integer helpers in line by providing a
dedicated function per value type and format and selecting it at the call
site.

Assisted-by: Claude Code:claude-opus-4-8

v4l2: add missing V4L2_CAP_IO_MC.
The V4L2_CAP_IO_MC capability was missing from the translation
file, so it was not decoded.  For example, with the Intel ipu6 driver:

  ioctl(12</dev/video8>, VIDIOC_QUERYCAP, {
    driver="isys", card="ipu6",
    bus_info="PCI:0000:00:05.0",
    version=KERNEL_VERSION(7, 2, 14),
    capabilities=V4L2_CAP_VIDEO_CAPTURE|V4L2_CAP_EXT_PIX_FORMAT|V4L2_CAP_META_CA
    PTURE|V4L2_CAP_STREAMING|V4L2_CAP_DEVICE_CAPS|0x20000000,
    device_caps=V4L2_CAP_VIDEO_CAPTURE|V4L2_CAP_EXT_PIX_FORMAT|V4L2_CAP_META_CAP
    TURE|V4L2_CAP_STREAMING|0x20000000
  }) = 0 <0.000006>

The capability is present in both fields, but not decoded.

time: use printing primitives for auxiliary clock IDs.
Use generated xlat constants to avoid including Linux time headers in
the decoder and eliminate the auxiliary-clock helper translation unit.
Print the symbolic base with an explicit abbreviated style because the
surrounding code already handles raw and verbose output.

Fixes: v7.3~3 "time: decode auxiliary clock IDs"
Assisted-by: OpenCode:gpt-6.1-sol

doc: document unit testing of internal data structures.
Document how to write and run unit tests for internal data structures
and utility functions without invoking strace, covering the inclusion
wrapper convention, test driver pattern, Makefile.am build configuration,
and gen_tests.in registration.  Explain the visibility of static
functions and provide an AddressSanitizer build and run procedure,
including how to validate memory-safety regression tests.

Assisted-by: Antigravity:Gemini-3.8-Flash
Assisted-by: OpenCode:gpt-6.1-sol

tests: add unit test for dyxlat.
Add unit test suite for dyxlat operations, verifying basic operations,
re-registration with trailing NUL bytes, empty tables and strings, zero
initial capacity, subslice inputs, shorter, longer, and same-length
updates, and dynamic table growth.  Identify the failing key in growth
test diagnostics.

Assisted-by: Antigravity:Gemini-3.8-Flash
Assisted-by: OpenCode:gpt-6.1-sol

dyxlat: introduce dyxlat.h.
Move dyxlat-related declarations from defs.h into a dedicated dyxlat.h
header file so that modules and unit tests can include it independently
without pulling in defs.h.

Assisted-by: Antigravity:Gemini-3.8-Flash

dyxlat: fix out-of-bounds read in dyxlat_add_pair.
When the len parameter passed to dyxlat_add_pair includes the trailing
NUL byte (such as when passing RTA_PAYLOAD() in genl_parse_families_response),
xstrndup(str, len) allocates a buffer containing only the string up to the
first NUL byte. When comparing an existing entry with the same value,
dyxlat->data[i].str[len] was dereferenced, reading past the allocated
buffer.

Check strlen(dyxlat->data[i].str) <= len instead of dereferencing
dyxlat->data[i].str[len] to avoid the out-of-bounds read.

Assisted-by: Antigravity:Gemini-3.8-Flash

Use PRINT_FIELD_HEX_ARRAY macros instead of PRINT_FIELD_STRING with
QUOTE_FORCE_HEX
These fields are byte arrays, not strings; use the dedicated hex array
macros that convey the intent directly and encapsulate QUOTE_FORCE_HEX
internally.

Assisted-by: Claude:claude-opus-4-6

Refactor syscall return value and error printing.
Split print_err_ret into two focused functions: print_sysret_retval
for the return value and print_sysret_errno for the error code.
This separation allows print_erestart to reuse print_sysret_errno
directly, eliminating the redundant error name lookup and string
formatting logic.

Change print_erestart to accept the numeric error code instead of
the error name string, since print_sysret_errno derives the short
name itself via err_name().

Add an err_long parameter to print_sysret_errno so that callers can
supply a custom strerror message (used by print_erestart) or pass
NULL to fall back to the standard strerror().

Assisted-by: Claude:claude-opus-4-6

net: decode SO_ORIGINAL_DST and IP6T_SO_ORIGINAL_DST getsockopt options.
SO_ORIGINAL_DST (SOL_IP) and IP6T_SO_ORIGINAL_DST (SOL_IPV6) are used by
transparent proxies to retrieve the original destination address of a
redirected connection.  Both have the value 80 and return struct
sockaddr_in and struct sockaddr_in6, respectively.  Until now strace
printed the option as 0x50 /* IPV6_??? */ and the returned address as a
raw string.

Closes:
Assisted-by: Claude Code:claude-sonnet-5-5

Introduce print_assoc_type_string and add type annotations to info helpers
Assisted-by: Claude:claude-opus-4-6

Decode group IDs with a dedicated printgid helper.
printuid was used to print both user and group IDs.  The two are
distinct kinds of identifier even though they share a representation,
so give group IDs their own printgid, route every group ID decoder
through it, pick the right one from the quota type in quotactl, and use
a sized gid_t for group IDs instead of casting them through uid_t.

Assisted-by: Claude:claude-opus-4-8

tests: invoke getppid directly in PID-name tests.
Alpha libc implements getppid() using getxpid(), which is excluded by
the test's syscall filter. Invoke the syscall whose output is expected.

tests: read resource limits using the syscall ABI.
libc may translate resource limits. In particular, its infinity value
differs from the old Alpha syscall ABI. Passing that value directly to
setrlimit changes RLIMIT_FSIZE and causes SIGXFSZ on the next file write.

tests: correct Alpha terminal control character expectations.
VMIN does not alias VREPRINT in Alpha termios. The old termio layout
also has its own ordering, with _VMIN and _VTIME aliasing _VEOF and _VEOL.

tests: avoid O_NONBLOCK in the unknown dup3 flags.
The value 7 includes O_NONBLOCK on Alpha. Use 3 instead, which has
only access-mode bits set, and the dup3 decoder deliberately treats
those as unknown.

Suggested-by: Matt Turner <mattst88@gmail.com>
Assisted-by: Claude:claude-opus-5-5

Fix clock tick formatting for non-decimal frequencies.
Scale the remainder of clock ticks to the printed precision instead of
printing it as is, which is only correct when the frequency is
10^precision. This converts Alpha's 1024 Hz ticks to seconds. Keep
integer seconds exact and round the fraction with ties to even using
integer arithmetic, without locale-dependent output. print_clock_t()
keeps using the common formatter.

Suggested-by: Matt Turner <mattst88@gmail.com>
Assisted-by: Claude:claude-opus-5-5

tests: initialize TCP-AO keys with SET_STRUCT.
On Alpha, GCC 16 can initialize the trailing bytes using an eight-byte
load at offset 285 of the 288-byte object, crossing the guard page.
Use the existing memcpy-based helper to keep the access within bounds.

alpha: do not mistake return values for syscall numbers.
r0 holds a return value at an attach stop. Use PTRACE_GET_SYSCALL_INFO
to avoid interpreting it as a syscall number, as already done on MIPS.
Keep the register fallback for kernels without this API.

The register fallback cannot reliably identify an interrupted syscall
on Alpha, including on Linux v6.6, so restart_syscall-p.test checks at
runtime which API strace uses.

Suggested-by: Matt Turner <mattst88@gmail.com>
Assisted-by: Claude:claude-opus-5-5

tests: extend TUN interface-name annotation coverage.
Check escaped interface names and the maximum interface-name length.
Split the unconfigured-descriptor case into a separate test so it runs
without namespace creation privileges.

Assisted-by: OpenCode:gpt-6.1-sol

Show network interface name for /dev/net/tun when -yy is given.
An example output:

    close(3</dev/net/tun<char 10:200 @stracetun0>>) = 0

The "iff:" field in /proc/<pid>/fdinfo/<fd> was introduced by
Linux kernel commit v3.14-rc1~115^2~343.

Assisted-by: Antigravity:gemini-4-argon

Fix -yy PTY endpoints for foreign-process descriptors.
When decoding kcmp or pidfd_getfd, printdev used the tracing caller's
PID to read fdinfo even when the descriptor belonged to another process.
This could annotate a foreign PTY descriptor with the endpoint of an
unrelated descriptor in the caller.

Pass the descriptor owner's PID through printdev.  Add a regression
using different PTY masters at the same descriptor number in a parent
and child, with expected endpoints obtained independently using ptsname.

Fixes: v6.8~15 "Show the slave device for the fd opening /dev/ptmx when -yy is
given"
Assisted-by: OpenCode:gpt-6.1-sol

seccomp: prevent CLONE_UNTRACED from escaping tracing.
A child created with CLONE_UNTRACED can inherit our seccomp filter
without a tracer, so clear the flag.  Invalidate the umove cache after
upoken in the clone3 path so the decoder sees the modified flags.
Annotate the altered syscall with (SANITIZED) so the intervention is
visible in the output.  Do not label the fallback as user injection.
Apply explicit injection first and leave replaced syscalls alone.

Resolves:
Assisted-by: Codex:GPT-6
Assisted-by: Claude:claude-opus-4-6

tests: check poke_enter=argN=VAL syscall injection support.

Assisted-by: Claude:claude-opus-4-6
Assisted-by: OpenCode:gpt-6.1-sol

Implement poke_enter=argN=VAL syntax for setting syscall arguments.
Allow setting syscall argument values on entering syscall via
--inject=SYSCALL:poke_enter=argN=VAL, extending the existing @argN=DATA
memory poke syntax.  The @ prefix distinguishes memory poke (write DATA
to memory at the address in argN) from argument value changes (set argN
itself to VAL).  Setting argument values on exiting syscall is
unsupported: PTRACE_SET_SYSCALL_INFO does not permit it, and it is not
consistently defined on supported architectures.

Resolves:
Assisted-by: Claude:claude-opus-4-6

poke: prepare poke_payload and poke_tcb for argument value pokes.
Turn poke_payload.data into a union with a new arg_val alternative,
discriminated by data_len: zero selects arg_val (argument value),
nonzero selects data (memory poke).  Restructure poke_tcb() into two
passes: the first gathers argument value pokes into a bitmask and calls
set_syscall_args() once, then the second performs memory pokes using
the (possibly updated) tcp->u_arg values as target addresses.

Assisted-by: Claude:claude-opus-4-6

Implement set_syscall_args with PTRACE_SET_SYSCALL_INFO and arch fallbacks
Implement set_syscall_args() that sets multiple syscall arguments in
a single ptrace call.  It takes a bitmask of which arguments to set
and an array of values.  On modern kernels, it uses
PTRACE_SET_SYSCALL_INFO; on older kernels, it falls back to
arch-specific implementations.  Most architectures modify the cached
register struct and call set_regs() once for all arguments; a few
architectures that lack a cached register struct (alpha, bfin,
microblaze) use per-register upoke() calls instead.

Assisted-by: Claude:claude-opus-4-6
Assisted-by: OpenCode:gpt-6.1-sol

Track successful syscall subcall decoding.
Record when subcall decoding transforms syscall arguments so that
subsequent argument tampering can distinguish decoded arguments from
the outer syscall's arguments.  Track MIPS syscall subcalls explicitly
as they do not carry TRACE_INDIRECT_SUBCALL.

Assisted-by: OpenCode:gpt-6.1-sol

Reorder poke_enter handling before syscall number tampering.
Move INJECT_F_POKE_ENTER handling before INJECT_F_ERROR/RETVAL handling
in tamper_with_syscall_entering() so that poke_tcb() runs before
set_scno().

Currently poke_tcb() only performs memory pokes via process_vm_writev()
and does not touch registers, but the upcoming set_syscall_args()
extension will add register modifications to poke_tcb().  Establishing
the correct ordering now prevents set_regs() from overwriting the
syscall number change made by set_scno().

Assisted-by: Claude:claude-opus-4-6
disable_ptrace_setregset: new helper program.

bundled: update linux UAPI headers to v7.4-rc1.
Headers updated automatically using update-bundled-headers.sh script.

The update of linux/bpf.h is delayed because the change
in struct bpf_link_info.struct_ops requires a synchronous update
of the header, the parser and the test.

The update of linux/io_uring.h is delayed because the change
in struct io_uring_rsrc_update2 requires a synchronous update
of the header, the parser and the test.

The update of linux/perf_event.h is delayed because the change
in struct perf_event_attr requires a synchronous update
of the header and the test.

build(deps): bump actions/upload-artifact from 7.0.1 to 7.0.2.
Bumps [actions/upload-artifact](https://github.com/actions/upload-artifact) from
7.0.1 to 7.0.2.
- [Release notes](https://github.com/actions/upload-artifact/releases)
- [Commits](https://github.com/actions/upload-artifact/compare/043fb46d1a93c77aa
  e656e7c1c64a875d1fc6a0a...cf430e030ddbb5b0abf93d22962f4752f3646cd9)

---
updated-dependencies:
- dependency-name: actions/upload-artifact
  dependency-version: 7.0.2
  dependency-type: direct:production
  update-type: version-update:semver-patch
...

doc: clarify injection option repetition rules.
The manual does not state that most injection actions may appear only
once or that a poke argument cannot be repeated within an action.

Assisted-by: OpenCode:gpt-6-sol
tests: cover invalid and duplicate poke injection syntax.

Add --hyperlink option.
Add OSC 8 hyperlinks from syscall names to their man7.org pages.
Bare --hyperlink enables links for terminal output; the auto, always,
and never modes control output to terminals, files, and pipes.  Also,
link syscall summaries while keeping unknown syscall numbers unlinked.

Assisted-by: Antigravity:gemini-3.8-flash
Assisted-by: OpenCode:gpt-6-sol

Introduce tprints_syscall_name.
Introduce tprints_syscall_name function to consolidate the printing
of system call names across syscall entry, resume, and restart decoders.
If name is NULL, it falls back to printing "system call".
This is in preparation for introducing the --hyperlink option.

Assisted-by: Antigravity:gemini-3.5-flash

tests: add a separate privileged test suite.
The BPF object info tests need privileges, but the regular suite must
remain usable without sudo.  Run them in a separate Automake suite
during coverage and distcheck when passwordless sudo is available.
Reuse the existing test executables and generated scripts rather than
maintaining copies.

Assisted-by: OpenCode:gpt-6-sol

tests: use the process's own cgroup in bpf-obj_get_info_by_fd-link test.
Instead of hardcoding /sys/fs/cgroup, discover the cgroup2 mount point
via the getmntent interface and try the process's own cgroup path read
from /proc/self/cgroup, falling back to the cgroup2 root.

Fixes: v7.3~58 "bpf: implement decoding of bpf_link_info"
Assisted-by: Claude:claude-opus-4-6

Handle both "bpf-link" and "bpf_link" anon_inode names for BPF links.
The kernel uses two different anon_inode name strings for BPF link file
descriptors due to an inconsistency introduced across two commits:

- commit 70ed506c3bbc ("bpf: Introduce pinnable bpf_link abstraction")
  introduced bpf_link_new_fd() with anon_inode_getfd("bpf-link", ...),
  matching the naming convention used by other BPF objects ("bpf-map",
  "bpf-prog", "bpf-stats").
- commit babf3164095b ("bpf: Add bpf_link_new_file that doesn't install
  FD") added bpf_link_new_file(), later renamed to bpf_link_prime(),
  with anon_inode_getfile("bpf_link", ...), using an underscore instead
  of a hyphen.

As a result, BPF link file descriptors appear as anon_inode:bpf-link
when obtained via BPF_LINK_GET_FD_BY_ID or BPF_OBJ_GET from bpffs, and
as anon_inode:bpf_link when returned by BPF_LINK_CREATE.

Recognize both names to correctly identify BPF link descriptors
regardless of how they were obtained.

Fixes: v7.3~58 "bpf: implement decoding of bpf_link_info"
Assisted-by: Codex:GPT-6.1-Sol
Assisted-by: Claude:claude-opus-4-6

tests: fix bpf-obj_get_info_by_fd-link test.
The expected output opens four curly braces but closes only three.
Also, the test traces all bpf syscalls but only prints expected output
for BPF_OBJ_GET_INFO_BY_FD, so strace output for the preceding
BPF_PROG_LOAD and BPF_LINK_CREATE setup calls has to be filtered out.

These bugs never manifested because the test either skips due to
insufficient BPF privileges or fails earlier because strace does not
recognize the "bpf_link" anon_inode name variant used by BPF_LINK_CREATE.

Fixes: v7.3~58 "bpf: implement decoding of bpf_link_info"
Assisted-by: Codex:GPT-6.1-Sol
Assisted-by: Claude:claude-opus-4-6

Post-release administrivia.

--===============8458334977972432401==--
