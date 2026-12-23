Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14230.1798044369091973555
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 08:46:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=B4c6Qxwk;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=4PmAXkG4;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a2a3cbbd11-12dbb744-5081-4eef-ba47-1b0d8be693b0-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798044368;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=i0lL98gtWnY8EiOVnIL8QBQa8bpCJSqINPD6zHOZu2Q=;
	b=B4c6Qxwk4MArvqIpy46UghEQudpc3e2mvG6xRIrAO4taUb+/lEAbsz2bAsjHSCoF
	7zL6N95zgI9Ic50CokaocwuCO9l58iaWCZlhkdKumvulE8QjX9cQ7vrKtcIyJ7GlIjJ
	PWIqaXkedUFZvwClZtrMQa+nGZq2OMStZFJQbi/4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798044368;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=i0lL98gtWnY8EiOVnIL8QBQa8bpCJSqINPD6zHOZu2Q=;
	b=4PmAXkG43eoS0lzsbybHXHjr1pLvYyzhsuK+NjUCSNcvyQhx3XE+ehj5SysSG3Q1
	ZuXsfn8QKkYJpchSvcRrVPjj3cf2uwUyJyctBJptqHFZL7NxjdimvY+ZkwAw4RTJ77Y
	NQeHi4qOxCmLKmoeCcovVbpdFnmZpO6SdLJqgx+w=
Content-Type: multipart/mixed; boundary="===============0915181716311194745=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] iproute2: upgrading to 7.4.0 SUCCEEDED
Message-ID: <010101a2a3cbbd11-12dbb744-5081-4eef-ba47-1b0d8be693b0-000000@us-west-2.amazonses.com>
Date: Wed, 23 Dec 2026 16:46:08 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.23-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 16:46:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253615

--===============0915181716311194745==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *iproute2* to *7.4.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-iproute2-upgrade-7.3.0-7.4.0.patch
    - check the changes to upstream patches and summarize them in the commit message,
    - compile an image that contains the package
    - perform some basic sanity tests
    - amend the patch and sign it off: git commit -s --reset-author --amend
    - send it to the appropriate mailing list

Alternatively, if you believe the recipe should not be upgraded at this time,
you can fill RECIPE_NO_UPDATE_REASON in respective recipe file so that
automatic upgrades would no longer be attempted.

Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper

-- >8 --
From 183b829a6b061a24d7eb00f076047313295d08e2 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 23 Dec 2026 14:47:33 +0000
Subject: [PATCH] iproute2: upgrade 7.3.0 -> 7.4.0

---
 .../iproute2/{iproute2_7.3.0.bb => iproute2_7.4.0.bb}           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-connectivity/iproute2/{iproute2_7.3.0.bb => iproute2_7.4.0.bb} (97%)

diff --git a/meta/recipes-connectivity/iproute2/iproute2_7.3.0.bb b/meta/recipes-connectivity/iproute2/iproute2_7.4.0.bb
similarity index 97%
rename from meta/recipes-connectivity/iproute2/iproute2_7.3.0.bb
rename to meta/recipes-connectivity/iproute2/iproute2_7.4.0.bb
index fb11b5dd04..e79cb9be3d 100644
--- a/meta/recipes-connectivity/iproute2/iproute2_7.3.0.bb
+++ b/meta/recipes-connectivity/iproute2/iproute2_7.4.0.bb
@@ -14,7 +14,7 @@ DEPENDS = "flex-native bison-native libcap"
 SRC_URI = "${KERNELORG_MIRROR}/linux/utils/net/${BPN}/${BP}.tar.xz \
            "
 
-SRC_URI[sha256sum] = "5c1789d290bba048a6135ed1ab81b0402dd0fb528d1f1421765c42b1fc3d6289"
+SRC_URI[sha256sum] = "4aeec92e1997e8a01ed67dd3677f243dd8c4342f972e82e7cd57dfdad92ec250"
 
 inherit update-alternatives bash-completion pkgconfig
 
-- 
2.47.1


--===============0915181716311194745==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-iproute2-upgrade-7.3.0-7.4.0.patch"

RnJvbSAxODNiODI5YTZiMDYxYTI0ZDdlYjAwZjA3NjA0NzMxMzI5NWQwOGUyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMjMgRGVjIDIwMjYgMTQ6NDc6MzMgKzAwMDAKU3ViamVjdDogW1BBVENIXSBp
cHJvdXRlMjogdXBncmFkZSA3LjMuMCAtPiA3LjQuMAoKLS0tCiAuLi4vaXByb3V0ZTIve2lwcm91
dGUyXzcuMy4wLmJiID0+IGlwcm91dGUyXzcuNC4wLmJifSAgICAgICAgICAgfCAyICstCiAxIGZp
bGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3Jl
Y2lwZXMtY29ubmVjdGl2aXR5L2lwcm91dGUyL3tpcHJvdXRlMl83LjMuMC5iYiA9PiBpcHJvdXRl
Ml83LjQuMC5iYn0gKDk3JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5
L2lwcm91dGUyL2lwcm91dGUyXzcuMy4wLmJiIGIvbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS9p
cHJvdXRlMi9pcHJvdXRlMl83LjQuMC5iYgpzaW1pbGFyaXR5IGluZGV4IDk3JQpyZW5hbWUgZnJv
bSBtZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5L2lwcm91dGUyL2lwcm91dGUyXzcuMy4wLmJiCnJl
bmFtZSB0byBtZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5L2lwcm91dGUyL2lwcm91dGUyXzcuNC4w
LmJiCmluZGV4IGZiMTFiNWRkMDQuLmU3OWNiOWJlM2QgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBl
cy1jb25uZWN0aXZpdHkvaXByb3V0ZTIvaXByb3V0ZTJfNy4zLjAuYmIKKysrIGIvbWV0YS9yZWNp
cGVzLWNvbm5lY3Rpdml0eS9pcHJvdXRlMi9pcHJvdXRlMl83LjQuMC5iYgpAQCAtMTQsNyArMTQs
NyBAQCBERVBFTkRTID0gImZsZXgtbmF0aXZlIGJpc29uLW5hdGl2ZSBsaWJjYXAiCiBTUkNfVVJJ
ID0gIiR7S0VSTkVMT1JHX01JUlJPUn0vbGludXgvdXRpbHMvbmV0LyR7QlBOfS8ke0JQfS50YXIu
eHogXAogICAgICAgICAgICAiCiAKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICI1YzE3ODlkMjkwYmJh
MDQ4YTYxMzVlZDFhYjgxYjA0MDJkZDBmYjUyOGQxZjE0MjE3NjVjNDJiMWZjM2Q2Mjg5IgorU1JD
X1VSSVtzaGEyNTZzdW1dID0gIjRhZWVjOTJlMTk5N2U4YTAxZWQ2N2RkMzY3N2YyNDNkZDhjNDM0
MmY5NzJlODJlN2NkNTdkZmRhZDkyZWMyNTAiCiAKIGluaGVyaXQgdXBkYXRlLWFsdGVybmF0aXZl
cyBiYXNoLWNvbXBsZXRpb24gcGtnY29uZmlnCiAKLS0gCjIuNDcuMQoK

--===============0915181716311194745==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/iproute2/iproute2-bash-completion: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-bash-completion: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-bridge: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-bridge: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-dbg: PKGSIZE changed from 9733744 to 9776000 (+0%)
packages/x86-64-v3-poky-linux/iproute2/iproute2-dbg: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-dbg: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-dcb: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-dcb: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-dev: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-dev: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-devlink: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-devlink: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-doc: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-doc: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-dpll: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-dpll: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-genl: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-genl: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-ifstat: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-ifstat: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-ip: PKGSIZE changed from 776355 to 780451 (+1%)
packages/x86-64-v3-poky-linux/iproute2/iproute2-ip: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-ip: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-lnstat: PKGSIZE changed from 113300 to 117396 (+4%)
packages/x86-64-v3-poky-linux/iproute2/iproute2-lnstat: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-lnstat: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-locale: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-locale: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-nstat: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-nstat: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-rdma: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-rdma: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-routel: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-routel: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-rtacct: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-rtacct: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-src: PKGSIZE changed from 3828353 to 3836588 (+0%)
packages/x86-64-v3-poky-linux/iproute2/iproute2-src: FILELIST: directory renamed /usr/src/debug/iproute2/7.3.0/ip -> /usr/src/debug/iproute2/7.4.0/ip, directory renamed /usr/src/debug/iproute2/7.3.0/genl -> /usr/src/debug/iproute2/7.4.0/genl, directory renamed /usr/src/debug/iproute2/7.3.0/include/uapi/linux/netfilter -> /usr/src/debug/iproute2/7.4.0/include/uapi/linux/netfilter, directory renamed /usr/src/debug/iproute2/7.3.0/include/uapi/linux/hdlc -> /usr/src/debug/iproute2/7.4.0/include/uapi/linux/hdlc, directory renamed /usr/src/debug/iproute2/7.3.0/include -> /usr/src/debug/iproute2/7.4.0/include, directory renamed /usr/src/debug/iproute2/7.3.0/include/uapi/linux/can -> /usr/src/debug/iproute2/7.4.0/include/uapi/linux/can, directory renamed /usr/src/debug/iproute2/7.3.0/tc -> /usr/src/debug/iproute2/7.4.0/tc, directory renamed /usr/src/debug/iproute2/7.3.0/misc -> /usr/src/debug/iproute2/7.4.0/misc, directory renamed /usr/src/debug/iproute2/7.3.0/include/uapi/asm-generic -> /us
 r/src/debug/iproute2/7.4.0/include/uapi/asm-generic, directory renamed /usr/src/debug/iproute2/7.3.0/include/uapi/linux/netfilter/ipset -> /usr/src/debug/iproute2/7.4.0/include/uapi/linux/netfilter/ipset, directory renamed /usr/src/debug/iproute2/7.3.0/devlink -> /usr/src/debug/iproute2/7.4.0/devlink, directory renamed /usr/src/debug/iproute2/7.3.0/include/uapi/linux/tc_act -> /usr/src/debug/iproute2/7.4.0/include/uapi/linux/tc_act, directory renamed /usr/src/debug/iproute2/7.3.0/bridge -> /usr/src/debug/iproute2/7.4.0/bridge, directory renamed /usr/src/debug/iproute2/7.3.0/include/uapi/linux/tc_ematch -> /usr/src/debug/iproute2/7.4.0/include/uapi/linux/tc_ematch, directory renamed /usr/src/debug/iproute2/7.3.0/lib -> /usr/src/debug/iproute2/7.4.0/lib, directory renamed /usr/src/debug/iproute2/7.3.0/tipc -> /usr/src/debug/iproute2/7.4.0/tipc, removed "/usr/src/debug/iproute2/7.3.0/include/uapi/linux/xdp_diag.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/mpls_iptunnel.h /usr/src
 /debug/iproute2/7.3.0/include/uapi/linux/fou.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/ioam6.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/rtnetlink.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/genetlink.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/mpls.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/veth.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/if_addrlabel.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/netconf.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/netlink.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/if_addr.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/if_link.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/if_vlan.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/devlink.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/if_tunnel.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/if_macsec.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/ife.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/dpll.h /usr/src
 /debug/iproute2/7.3.0/include/uapi/linux/inet_diag.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/ioam6_genl.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/ip6_tunnel.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/seg6_local.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/snmp.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/sock_diag.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/tcp_metrics.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/unix_diag.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/tipc.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/vm_sockets_diag.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/packet_diag.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/btf.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/rpl.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/mptcp.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/pkt_sched.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/ila.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux
 /types.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/ip.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/netlink_diag.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/ioam6_iptunnel.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/neighbour.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/tcp.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/tipc_sockets_diag.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/can.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/nexthop.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/if.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/seg6.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/sysinfo.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/tipc_netlink.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/fib_rules.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/wwan.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/netfilter.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/xfrm.h /usr/src/debug/iproute2/7.3.0/include/
 uapi/linux/if_bonding.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/batman_adv.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/if_bridge.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/filter.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/socket.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/amt.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/bpf.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/seg6_hmac.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/tls.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/mptcp_pm.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/net_namespace.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/gen_stats.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/l2tp.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/lwtunnel.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/sctp.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/seg6_genl.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/pkt_cls.h /usr/src/debug/iproute2/7.3.0/
 include/uapi/linux/seg6_iptunnel.h /usr/src/debug/iproute2/7.3.0/include/uapi/linux/rpl_iptunnel.h", added "/usr/src/debug/iproute2/7.4.0/include/uapi/linux/xdp_diag.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/mpls_iptunnel.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/fou.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/ioam6.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/rtnetlink.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/genetlink.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/mpls.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/veth.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/if_addrlabel.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/netconf.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/netlink.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/if_addr.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/if_link.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/if_vlan.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/devlink.h 
 /usr/src/debug/iproute2/7.4.0/include/uapi/linux/if_tunnel.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/if_macsec.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/ife.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/dpll.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/inet_diag.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/ioam6_genl.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/ip6_tunnel.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/seg6_local.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/snmp.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/sock_diag.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/tcp_metrics.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/unix_diag.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/tipc.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/vm_sockets_diag.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/packet_diag.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/btf.h /usr/src/debug/iproute2/7.4.0/inclu
 de/uapi/linux/rpl.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/mptcp.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/pkt_sched.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/ila.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/types.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/ip.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/netlink_diag.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/ioam6_iptunnel.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/neighbour.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/tcp.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/tipc_sockets_diag.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/can.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/nexthop.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/if.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/seg6.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/tipc_netlink.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/fib_rules.h /usr/src/debug/iproute2/7.4.0
 /include/uapi/linux/wwan.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/netfilter.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/xfrm.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/if_bonding.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/batman_adv.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/if_bridge.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/filter.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/socket.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/amt.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/bpf.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/seg6_hmac.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/tls.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/mptcp_pm.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/net_namespace.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/gen_stats.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/l2tp.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/lwtunnel.h /usr/src/debug/iproute2/
 7.4.0/include/uapi/linux/sctp.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/seg6_genl.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/pkt_cls.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/seg6_iptunnel.h /usr/src/debug/iproute2/7.4.0/include/uapi/linux/rpl_iptunnel.h"
packages/x86-64-v3-poky-linux/iproute2/iproute2-src: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-src: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-ss: PKGSIZE changed from 211696 to 207600 (-2%)
packages/x86-64-v3-poky-linux/iproute2/iproute2-ss: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-ss: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-staticdev: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-staticdev: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-tc: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-tc: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2-tipc: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2-tipc: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2/iproute2: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2/iproute2: PKGV changed from 7.3.0 [default] to 7.4.0 [default]
packages/x86-64-v3-poky-linux/iproute2: SRC_URI changed from "https://cdn.kernel.org/pub/linux/utils/net/iproute2/iproute2-7.3.0.tar.xz" to "https://cdn.kernel.org/pub/linux/utils/net/iproute2/iproute2-7.4.0.tar.xz"
packages/x86-64-v3-poky-linux/iproute2: PV changed from "7.3.0" to "7.4.0"
packages/x86-64-v3-poky-linux/iproute2: PKGV changed from 7.3.0 [default] to 7.4.0 [default]

--===============0915181716311194745==--
