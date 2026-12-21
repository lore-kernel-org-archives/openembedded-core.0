Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.41805.1797815695904111049
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 17:14:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=e91fKLDp;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: otavio.salvador@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38abd922fc3so638309eec.0
        for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 17:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797815695; x=1798420495; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RkTKTzw443P3rKAieQZzRgQJzwccqMd5i2gk/drtuOg=;
        b=e91fKLDp+9EIHnZAsOsrtiAVdr7soOjqvyf/JCaYfdlhfvKU97HDZdopw9zBf8mt+a
         h6LI/sclly4MVMHBwLlqhBkwZCZ//3i1dJIzK9S7QJdiMtkGmslDjBH+CEF6V1+A209P
         9JHHZoIqlgfUSLu5rFgRyd6qEx1RryOjymPILNrwTiqXrg+hX1HSRY/QAULzszsddXiY
         Sdk8irHtQX+QgN1lSq8QLfpnmPBw5sGY9hBww2/gVEV+gU2zDE7QBSbTO2hJWF2dA/Dm
         ofqYTmCUPTw9h9p/YtkxQtrDwAE9kkvOXNbHqGIgXWwGzXfaR1+vcTjyqR/cJfVS3Ht/
         1miw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815695; x=1798420495;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RkTKTzw443P3rKAieQZzRgQJzwccqMd5i2gk/drtuOg=;
        b=zP8JjBKGDcYHehqfiOE+FNdOj3VP7NOiEcwlczn9xXtkkfxC2Z01G0/1+mxobAwENL
         SfGHu3Y+SyFTsTx8PPcSxwD/78+D9eNJIlUEyoM71QN1gBwVyNCcM0/AYpe53idhS6Sr
         cdNc0ziKjhayV8aag+oufY0jzLOEU6gCwsUf6Xki7xWH4FAU2KjQ7+0usn/CjXprjcGU
         xsyLyHGo7drC446UBAbmPp5i5tLOhPgZBK6ohgbfJbmqngxD7mWXmimFw+RPRC2sIxVI
         JlDKx4XbzBpdd1ViJAO4S366GGV5aEZhVc8MRniaNAW3xl34aUy+MPU1SHtcoXkeJzbH
         JPnA==
X-Gm-Message-State: AB4q+uF7upT9ZFY+SVcdi+ZV1QBbevHn57F5FOMvN8lAir8+EDrTAKb3
	uRH+0lPu53MchWe1TLwG5hiv50+v118RREi/Wr4Ns2XvfB4ZFE0jHsMCHXFsnQ==
X-Gm-Gg: AZFdTZeVWIMEe+M09zadyKqqARVeaL0FDxebfLHBuIXxECp9rZ+zeQq4dTfogc+oQt7
	2nFwNKAtJA/aj0IatjKiu0BDk6YOqj5awVPL7VdKBxwWEEIjNLJ5lM/LbpmHTahDd3nxrH9wWb5
	+wquaJBfu/Ha4bUbT/SFosRhsYV25bg9h8GzYxeLNUrdtlp9KUfWv01xuMoMa7p2RbXF97uBVqZ
	sJHcFiumW+UW60rkYAke6n9d+bo1J9AuS/LKETl7hMyZcU2VIJwaMDwKkLpDsOyQAft9s05DX6n
	YhfTCJTsQttbv3++NvxKM51XxfroC6m7KzZBvVpHnA7b0F3s73ZidjpMimliQLQI8Z9yIw26v7Q
	CvdOVcmSIXb0Ar8PfX6kfl+LTFlvie639rqaMV1+rjhFjOlhfYsHdu3hxYrFPSG4TBD8CJ1UjxU
	WrbK8CN0t8hykoYnagTtWrADYfsC9l86/9k9e3Mfi8FCCKnCUIYH+Oo8qUkHden2GXoMhXkf6ed
	KOOsAy/RZ2jy6Y2dTVx4lyXuCANczaarIGAhiOCWYoBQNt0uUSVOBG6zNIo/2cipbzcqPWckhTF
	J/vt+/phXXInmb12tn/FAQw2UQrUjh7K8oc+S/8/ZWfizdTe1iP31fnEtztl7Xe1AFmLVjzHl2z
	7IstLrynbEhmgGrg7dRIz6awVrEgobuY97no2ZDKMTBQThRma2bLFVsLG/fQgs/P/0JMix8ZvbO
	IB4027Z/WJOATN3bqeYeJ6ftRv2LzceomRJt3QRbWqg+6oPbf5+BinzA==
X-Received: by 2002:a05:7301:2f8a:b0:383:f646:9feb with SMTP id 5a478bee46e88-38a99f970bamr7858082eec.2.1797815694983;
        Sun, 20 Dec 2026 17:14:54 -0800 (PST)
Return-Path: <otavio.salvador@gmail.com>
Received: from localhost ([200.163.147.15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm19442687eec.20.2026.12.20.17.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:14:54 -0800 (PST)
Sender: Otavio Salvador <otavio.salvador@gmail.com>
From: Otavio Salvador <otavio.salvador@ossystems.tech>
X-Google-Original-From: Otavio Salvador <otavio@ossystems.tech>
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>
Subject: [PATCH v2] gcc: Make the arm parsecpu.awk output independent of the host awk
Date: Sun, 20 Dec 2026 22:14:52 -0300
Message-ID: <20261221011452.2091893-1-otavio@ossystems.tech>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 01:15:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253423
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
Changes in v2:
- Mark the patch as Upstream-Status: Submitted, with the link to the
  gcc-patches post.
- Update the patch description to the version sent to GCC (gawk 5.3.2
  added to the list of tested awks).

Tested on a wrynose build with GCC 15.3.0 for an ARM machine. The
script is the same in 15.3.0 and 16.2.0 except for the copyright years.
Without the patch, building gcc-cross with gawk 5.1.1 and with gawk 5.4.1
gives different crtbeginT.o and crtend.o, and so different static
binaries. With the patch, both give byte-identical crtbeginT.o, crtend.o
and binaries.

 meta/recipes-devtools/gcc/gcc-16.2.inc        |   1 +
 ...u.awk-output-independent-of-the-awk-.patch | 142 ++++++++++++++++++
 2 files changed, 143 insertions(+)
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
index 0000000000..fdfe657a70
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0032-arm-Make-parsecpu.awk-output-independent-of-the-awk-.patch
@@ -0,0 +1,142 @@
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
+with gawk 5.1.1, 5.3.1, 5.3.2 and 5.4.1, gawk --posix, mawk and busybox
+awk.  Only the order of the entries changes; the sets of entries are
+the same.
+
+gcc/ChangeLog:
+
+	* config/arm/parsecpu.awk (sort_keys): New function.
+	(print_isa_bits_for): Print the bits in sorted order.
+	(gen_isa): Print the features, the feature groups, the bits of
+	each group and the implied bits in sorted order.
+	(gen_native): Print the vendors in sorted order.
+
+Upstream-Status: Submitted [https://inbox.sourceware.org/gcc-patches/20261221011336.2081825-1-otavio@ossystems.tech/]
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

