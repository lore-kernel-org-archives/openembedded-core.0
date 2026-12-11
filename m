Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12272.1796996707269306201
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 05:45:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=c0zdibK5;
 spf=pass (domain: gmail.com, ip: 74.125.82.41, mailfrom: otavio.salvador@gmail.com)
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-170135e43c7so2294235c88.0
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 05:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996707; x=1797601507; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VPbwcxcMmMTi3kLYS6l+o4S0quLmZZEcIiYFeDz4gQs=;
        b=c0zdibK5n5i/MmPK0lmq9FXTsiX20Z6o7m0ROXnO36DPehfq1zOe5DZXuENuFNbgjI
         7ieTX6app58PQfTcrwQS+asWTUioEnotX9dxXjuz/DB2IvlBhEUj31au9kF5dqzF5pZf
         cJ94DLP1chqEjJ0EuYtSUquHmtcj6vRRe/eRtSgNO69cN7qXkjYWbNUPbeH48WfXDTAR
         Chkm+NEklVCuxSUaDzPR08D0+FqiUiSxIfpTo6TIsQQ2WpTpFUfkOldpe3orpBpXXMRg
         dntnaaBsyXHjP+OTOUSCZV7DsPTL2oNhx0WAqNN/J6XIFUKs3p3XfgZ+/dfMhQmbQDIR
         Oe0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996707; x=1797601507;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VPbwcxcMmMTi3kLYS6l+o4S0quLmZZEcIiYFeDz4gQs=;
        b=2NMvv8efVqDEEurrUXasjA6O2q3q4wUQphsL3v1t6uKdpMunOlmjwaPmn5qfJoAXGs
         Q12Ug7J0yfc2HFrcwcJTTsu7mkDbfVGR+n2aBnd75a9VG7hz1XFypmfDXegmQIOu6Ije
         4wm4PlfRI614Wz4LLv354CqbDzYZ6LNbt/6/g3qgWgJdg+D2QeFPy8rL/7cE4i2SdLk1
         jfYiTOxxbPZPd+9pWKqHpvAdXytSYYKXlkXNK0woFy49pxM3EiVlWAA+6KGxxH4MGGVt
         60Jj4UHQXe1bgGf1HHcQ19k9DPrzflunKNODsY5WxN2yvivFEfMFF2kKoOBAmlrNUlsz
         lfLQ==
X-Gm-Message-State: APuU4Z+TdfdXeOdOTjrJq5kWOedaQbNGn8tU9hV+5SB5SX+ro2IJSeDl
	+X2m+GL3fsMVFlZSYzKR+cTQ8kEEmHpX5Y3hZqZdwXxvSJCRh0pGj9B1G3CCIw==
X-Gm-Gg: AZFdTZdmRwXg4hj/ukTKk2DTnm9Fn+ri+Ck+DRKVcv7UEBac1wzAYdziDimOm8Rm1aV
	5MLiGWo8Rrcv6iHpZXCwbrybqb6tITAfjVEW1txjs7U6Xa+g6FADwlvutBZU2EA7nYLm9Cu4DYv
	dgGR9B2SggFLFMjvCqrtWC0TcEOhoPCp4g+1ANMYakPsFYjnyI0MJ/pdbMRUV0C6wFc54U4BwQO
	1PjRYbXlQQJwtab6gDezRwlxLHuYRYp88PiZQJkBDQwbobWiSKZ+7C6cDunY/aWV54Tx6yfessy
	POttIPGiUXYVQEOSAD7naKjTD1nObkDtHOlX9hu84zk0FXTs6XOICdXJy+cNqzMU2/OWzHaorfT
	aSaTzzzKW9Brp7E4a+7csE6WQEHvAxh4MI1paz7agPfrSJGqKE8GNNazmXFu1sKPD3h/q2TjE//
	CS1gWwudSvdS2GaG9ezTqvU567UQgXSuF9G0kyRGGuXhREba+NlAosVclchKCIAnXGwNBBCz/1e
	vfRDaMK8yY0NErAT0K4+23IggyrmcmEXfjQhqzqEFsYWVnNcCTD7UqOFxGn9bZ8+XRCxMw0ZOG2
	oTrGP/82yfepuOCHKV6x9zOdTbQcdiwRsnFMngNJAvTCm2uUgtTcH2m952+9mHVnBdiPcmXLEqV
	YX/9weBzkAFCjcHBmGIG0HtI7HIfmmYDPZo1vmrCOGz61cGTXZsfbNM+3rHcC47tcEW50DHi7AU
	vkismmvI8lLnLtOYly56finQMK4tIEYp8DKDjHBSV1wKsWL53HsGRbCfPiyhYnHu2ax/yByg==
X-Received: by 2002:a05:701a:cc06:20b0:1b6:19f9:2320 with SMTP id a92af1059eb24-1b619f92732mr944077c88.10.1796996706357;
        Fri, 11 Dec 2026 05:45:06 -0800 (PST)
Return-Path: <otavio.salvador@gmail.com>
Received: from localhost (200-163-147-15.user3p.v-tal.net.br. [200.163.147.15])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941210sm6939059c88.2.2026.12.11.05.45.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:45:05 -0800 (PST)
Sender: Otavio Salvador <otavio.salvador@gmail.com>
From: Otavio Salvador <otavio.salvador@ossystems.tech>
X-Google-Original-From: Otavio Salvador <otavio@ossystems.tech>
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>
Subject: [PATCH] gcc: Make the arm parsecpu.awk output independent of the host awk
Date: Fri, 11 Dec 2026 10:45:02 -0300
Message-ID: <20261211134502.864968-1-otavio@ossystems.tech>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 13:45:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252627
Content-Type: text/plain; charset="utf-8"

gcc/config/arm/parsecpu.awk prints the isa_feature enum, the ISA_*
feature groups, the all_implied_fbits table and the vendor tables in
the order of "for (key in array)" loops. Awk does not define this
order, and it changes between awk implementations and versions. The
generated arm-isa.h goes into the libgcc startup files, so crtbegin.o
and crtend.o, and every ARM binary linked with them, depend on the awk
of the host that built the compiler.

A static binary built on a host with gawk 5.1.1 to 5.3.1 and the same
binary built on a host with gawk 5.3.2 or later differ in the
all_implied_fbits table, with identical code. mawk and busybox awk give
other results again.

Add a patch that prints the keys in sorted order, with an insertion
sort that works in any POSIX awk. With the patch, all seven parsecpu.awk
commands give the same output with gawk 5.1.1, 5.3.1 and 5.4.1, mawk
and busybox awk on the GCC 16.2.0 sources. Only the order of the
entries changes.

Signed-off-by: Otavio Salvador <otavio@ossystems.tech>
---
Tested on a wrynose build with GCC 15.3.0 for an ARM machine. The
script is the same in 15.3.0 and 16.2.0 except for the copyright years.
Without the patch, building gcc-cross with gawk 5.1.1 and with gawk 5.4.1
gives different crtbeginT.o and crtend.o, and so different static
binaries. With the patch, both give byte-identical crtbeginT.o, crtend.o
and binaries.

 meta/recipes-devtools/gcc/gcc-16.2.inc        |   1 +
 ...u.awk-output-independent-of-the-awk-.patch | 141 ++++++++++++++++++
 2 files changed, 142 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0032-arm-Make-parsecpu.awk-output-independent-of-the-awk-.patch

diff --git a/meta/recipes-devtools/gcc/gcc-16.2.inc b/meta/recipes-devtools/gcc/gcc-16.2.inc
index f6ad0b3ea2..7835df77c7 100644
--- a/meta/recipes-devtools/gcc/gcc-16.2.inc
+++ b/meta/recipes-devtools/gcc/gcc-16.2.inc
@@ -80,6 +80,7 @@ SRC_URI = "${BASEURI} \
 	   file://0029-CVE-2026-114691.patch \
 	   file://0030-CVE-2026-115455.patch \
 	   file://0031-arm-Limit-NEON-vector-misalignment-handling-to-vecto.patch \
+	   file://0032-arm-Make-parsecpu.awk-output-independent-of-the-awk-.patch \
 "
 
 UNPACKDIR = "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
diff --git a/meta/recipes-devtools/gcc/gcc/0032-arm-Make-parsecpu.awk-output-independent-of-the-awk-.patch b/meta/recipes-devtools/gcc/gcc/0032-arm-Make-parsecpu.awk-output-independent-of-the-awk-.patch
new file mode 100644
index 0000000000..1868eeff23
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0032-arm-Make-parsecpu.awk-output-independent-of-the-awk-.patch
@@ -0,0 +1,141 @@
+From 2b19be2a60e1b8a0514bffb812f6548756bb023e Mon Sep 17 00:00:00 2001
+From: Otavio Salvador <otavio@ossystems.tech>
+Date: Fri, 11 Dec 2026 10:03:45 -0300
+Subject: [PATCH] arm: Make parsecpu.awk output independent of the awk
+ implementation
+
+parsecpu.awk prints several tables in the order of "for (key in array)"
+loops.  POSIX does not define this order, and it changes between awk
+implementations and versions.  The generated arm-isa.h therefore depends
+on the awk of the build host.  For example, gawk 5.1.1 to 5.3.1 and
+gawk 5.3.2 and later number the isa_feature bits differently and order
+all_implied_fbits differently, and mawk and busybox awk give two more
+results.  arm-isa.h is included in the libgcc startup files, so
+crtbegin.o and crtend.o, and with them every program built with the
+compiler, are not the same when the compiler is built on different
+hosts.
+
+Print the keys in sorted order.  The new sort_keys function collects
+the keys of an array and sorts them with an insertion sort, which works
+in any POSIX awk.  All the generated files now have the same content
+with gawk 5.1.1, 5.3.1 and 5.4.1, gawk --posix, mawk and busybox awk.
+Only the order of the entries changes; the sets of entries are the same.
+
+gcc/ChangeLog:
+
+	* config/arm/parsecpu.awk (sort_keys): New function.
+	(print_isa_bits_for): Print the bits in sorted order.
+	(gen_isa): Print the features, the feature groups, the bits of
+	each group and the implied bits in sorted order.
+	(gen_native): Print the vendors in sorted order.
+
+Upstream-Status: Pending
+
+Signed-off-by: Otavio Salvador <otavio@ossystems.tech>
+---
+ gcc/config/arm/parsecpu.awk | 46 ++++++++++++++++++++++++++++---------
+ 1 file changed, 35 insertions(+), 11 deletions(-)
+
+diff --git a/gcc/config/arm/parsecpu.awk b/gcc/config/arm/parsecpu.awk
+index bb67ff1..e3e72bb 100644
+--- a/gcc/config/arm/parsecpu.awk
++++ b/gcc/config/arm/parsecpu.awk
+@@ -86,6 +86,20 @@ function tune_flag_pfx (f) {
+     return "TF_" f
+ }
+ 
++# Store the indices of ARR in KEYS[1..N], sorted, and return N.  The
++# order of "for (i in arr)" is not defined, and depends on the awk
++# implementation and version, so use this for any output.
++function sort_keys (arr, keys,    k, n, i, j, t) {
++    n = 0
++    for (k in arr) keys[++n] = k
++    for (i = 2; i <= n; i++) {
++	t = keys[i]
++	for (j = i - 1; j > 0 && keys[j] > t; j--) keys[j + 1] = keys[j]
++	keys[j + 1] = t
++    }
++    return n
++}
++
+ # Print out the bits for the features in FLIST, which may be a
+ # mixture of fgroup and individual bits.  Print each feature needed
+ # exactly once.  Terminate the list with isa_nobit.  Prefix each line by
+@@ -110,8 +124,9 @@ function print_isa_bits_for (flist, indent) {
+     print indent "{\n" indent "  "
+     ORS = ", "
+     count = 0
+-    for (bname in pbit) {
+-	print "isa_bit_" bname
++    npbit = sort_keys(pbit, pbit_keys)
++    for (k = 1; k <= npbit; k++) {
++	print "isa_bit_" pbit_keys[k]
+ 	count++
+ 	if (count == 4) {
+ 	    count = 0
+@@ -167,19 +182,23 @@ function gen_isa () {
+     boilerplate("C")
+     print "enum isa_feature {"
+     print "  isa_nobit = 0,"
+-    for (fbit in features) {
+-	print "  isa_bit_" fbit ","
++    nfbit = sort_keys(features, fbit_keys)
++    for (k = 1; k <= nfbit; k++) {
++	print "  isa_bit_" fbit_keys[k] ","
+     }
+     print "  isa_num_bits"
+     print "};\n"
+ 
+-    for (fgrp in fgroup) {
++    nfgrp = sort_keys(fgroup, fgrp_keys)
++    for (g = 1; g <= nfgrp; g++) {
++	fgrp = fgrp_keys[g]
+ 	print "#define ISA_"fgrp " \\"
+ 	z = ORS
+ 	ORS = ""
+ 	first = 1
+-	for (bitcomb in fgrp_bits) {
+-	    split (bitcomb, bitsep, SUBSEP)
++	nbitcomb = sort_keys(fgrp_bits, bitcomb_keys)
++	for (k = 1; k <= nbitcomb; k++) {
++	    split (bitcomb_keys[k], bitsep, SUBSEP)
+ 	    if (bitsep[1] == fgrp) {
+ 		if (first) {
+ 		    first = 0
+@@ -201,8 +220,9 @@ function gen_isa () {
+     print "};\n"
+     print "static const struct fbit_implication all_implied_fbits[] ="
+     print "{"
+-    for (impl in implied_bits) {
+-      split (impl, impl_parts, SUBSEP)
++    nimpl = sort_keys(implied_bits, impl_keys)
++    for (k = 1; k <= nimpl; k++) {
++      split (impl_keys[k], impl_parts, SUBSEP)
+       print "  { isa_bit_" impl_parts[2] ", isa_bit_" impl_parts[1] " },"
+     }
+     print "  { isa_nobit, isa_nobit }"
+@@ -428,7 +448,9 @@ function gen_comm_data () {
+ function gen_native () {
+     boilerplate("C")
+ 
+-    for (vendor in vendor_ids) {
++    nvendor = sort_keys(vendor_ids, vendor_keys)
++    for (v = 1; v <= nvendor; v++) {
++	vendor = vendor_keys[v]
+ 	print "static struct vendor_cpu vendor"vendor"_cpu_table[] = {"
+ 	ncpus = split (cpu_list, cpus)
+ 
+@@ -443,7 +465,9 @@ function gen_native () {
+     }
+ 
+     print "\nstatic struct vendor vendors_table[] = {"
+-    for (vendor in vendor_ids) {
++    nvendor = sort_keys(vendor_ids, vendor_keys)
++    for (v = 1; v <= nvendor; v++) {
++	vendor = vendor_keys[v]
+ 	print "  {\"0x"vendor"\", vendor"vendor"_cpu_table},"
+     }
+     print "  {NULL, NULL}"
+-- 
+2.54.0
+
-- 
2.54.0

