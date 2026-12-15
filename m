Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2502.1797359855055775146
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 10:37:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Vt2mytPh;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1454395c88.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 10:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359854; x=1797964654; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b9e+3beTvZ3l39tRUeQgjc9oiUmK6IJS6GEaILqVnMk=;
        b=Vt2mytPhg9DAgRBMUzfIiZg9wAeDQJUlm14Z3Anu11608WZVCkoErSlAhtgpxyzRte
         LAG7aFBI0FI9gSSBiUaP0CPbrA0CiySIOWAtCJhrDc8CSIvXvGP7x0gNEPrE4ExIXqy5
         ff+EFrtOWL3bRvQlQTu6GswxRO6xSbu+OAVwruSs45QTluvNQSG5TukFdxjkFSQ2yW5s
         KJAWwQCSckaYHPs4wgU84fLaICm4f4J7cQxFzeIG+sLh7FqmRgSjPxY1uG1TxkaXZkti
         lp9fHA8/+opsNAAZQW2Qh8tUsUUsyzMhZi6Yvium1GuF1ZOffpqGy7pgV4PPnALzZW72
         ugRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359854; x=1797964654;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9e+3beTvZ3l39tRUeQgjc9oiUmK6IJS6GEaILqVnMk=;
        b=hVPEBgilBedwdiwIxj/raL5dLQBu2z1xL59AdWCuY9T+p7dEz8FDaZIL5vDO8DQVz2
         SvcuWZGOqR2FtSRnZQASPow4+JVEG6F7/l91Hs9cAOstLTlaS+7iL2XXYnFsWENc/Fjd
         XYfTO8iz1a8JV76PgPGN45tiL0XKDZq3WFGE9pPnxVlfhkLoIg45pnpjY+liQgtqFk3h
         DdfYa4HJ2HhrX7YhchNfYGmdunXTyWRKxLATsLUv8NwJF5nFfXQVJs9lndA8i/8f8b1k
         1atcjl4y77EyCtsi0erFgxpmkBnwYKmzrhN42JOZhc0yTtd3kxL/YPEwUEsoMxhMcp24
         eDJQ==
X-Gm-Message-State: AB4q+uGfoFs03zhzEnyoB3ERDimNKArXqd2++bcHZQJaVPQK0WosZYR2
	EPeyU7SQE8yH8Ba2EC/jJP7iC9g0Xi8MCQeIoxS9v/AAcIKzRDdtNhIM2IAmwLcErMg=
X-Gm-Gg: AZFdTZdyLSIKpq1NmyDQdAGhcbQmmfaGaAClQo25+/SxvnKrLDnNXunPrX5Hq75pSRJ
	BjylrlmVy02FVq9U0my+aaKxFDZwKsymi55GOqv8hNH6aaHJnTTH7A49uk4PWcLP+H9I02T64SK
	OAwFV970y7u6aOuCGQzDup3bgsfkOjFA2VgpvX/W668SmMedNzTY67hau8f5YmeqwvWzxv/L9f3
	J+DA/XtECwPJ3965SZKnCQzgSHQaJ5Dh7PV0YS2btKtnMqwEB5bphdmv4X7G0JJyBINkuc65doR
	n5mdJdJE+6Ve5WugFrutaCtS+9vH2PGEbHNtG8THOp6oVB4XO5zrO9ai0jrXmUuwgSqPy6E+Mbt
	sfRdZ4GoXBh2tDnPwy5D1bx/68ZJjwLWZqBvJMVIa6YC8Ga2+CnJhvGy7KY7vZ8xrJLntQBsP56
	4JZHCmVTpAh/6PGSzQuRqQOdiB4+5/KI0/gETFBnerFXjH95Wi4ykwbJxOitAzpaCLiaqofrnhs
	dXhp0EqgWmP9BC01o+B++YeDvtkGubFrV/QQKTQ5noeKuQKGYw0vuZD9hhihSDtrYkFXKJwaSye
	aTtlJMmLKtCfovu46DNmone3bthRs14B8+Tt3MMe6uKELX64MIXEoGlktmj5DxqQmIaqWd2EiKB
	mPUvu9GqWW6pF7EV+qEtGdAJ/MGye1xf5uC2d/BCg4uLCoSWE6i2cFMi8+XkXeG0DTbpAr4+f8H
	iSjjRV9qA+P4ls80qxVhSaP25GgB+OiUkwlA+VPkGp+oB2y8TGYPcKcfvrJUyGxWLCVUO9BB4Om
	WPIlhD9HjWmhNyiN7dwUrx8aYVDgHjfYgaKywqa4KiGyhzsd1i4xgPm4K+lFXkw/LTvMx1XyRIu
	dOT3DxXrLjdF8072iv6u5U8g8w==
X-Received: by 2002:a05:7023:c9c8:20b0:1b7:7f4e:7fd2 with SMTP id a92af1059eb24-1b85aa484acmr361877c88.32.1797359854284;
        Tue, 15 Dec 2026 10:37:34 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm5355018c88.9.2026.12.15.10.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:37:33 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [PATCH] clang: Accept gnuabin32 environment version in N32 ABI patch
Date: Tue, 15 Dec 2026 10:37:30 -0800
Message-ID: <20261215183730.1526574-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 18:37:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252935
Content-Type: text/plain; charset="utf-8"

The OE N32 patch renames the GNUABIN32 environment to "gnun32" and
keeps "gnuabin32" parsing through an extra StartsWith alias. But
Triple::getEnvironmentVersionString() strips only the canonical name
"gnun32" from the environment component, so for a standard Debian-style
triple such as mips64-linux-gnuabin32 the whole "gnuabin32" string is
left over and parsed as a version:

  clang: error: version 'gnuabin32' in target triple
  'mips64-unknown-linux-gnuabin32' is invalid

Strip the "gnuabin32" spelling as well when the canonical name does not
match. With this, mips64{,el}-linux-gnuabin32 select the n32 ABI again,
and the OE gnun32 triples keep working.

The series still applies on llvmorg-23.1.7. Tested with the same change
on LLVM main: the TargetParser unit tests pass, and clang -target
mips64-linux-gnuabin32, mips64el-linux-gnuabin32 and
mips64el-yoe-linux-gnun32 give -target-abi n32.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...d-OE-specific-ABI-triple-for-N32-ABI.patch | 30 ++++++++++++-------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/meta/recipes-devtools/clang/clang/0021-clang-llvm-Add-OE-specific-ABI-triple-for-N32-ABI.patch b/meta/recipes-devtools/clang/clang/0021-clang-llvm-Add-OE-specific-ABI-triple-for-N32-ABI.patch
index 6577380978..f251c430c4 100644
--- a/meta/recipes-devtools/clang/clang/0021-clang-llvm-Add-OE-specific-ABI-triple-for-N32-ABI.patch
+++ b/meta/recipes-devtools/clang/clang/0021-clang-llvm-Add-OE-specific-ABI-triple-for-N32-ABI.patch
@@ -1,4 +1,3 @@
-From 33988376d79f9eca5f54000cdcc558c8dc3d89ba Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Sat, 3 Feb 2024 16:47:10 -0800
 Subject: [PATCH] clang/llvm: Add OE specific ABI triple for N32 ABI
@@ -11,14 +10,14 @@ Signed-off-by: Khem Raj <raj.khem@gmail.com>
  clang/lib/Driver/ToolChains/Gnu.cpp           | 1 +
  clang/lib/Driver/ToolChains/Linux.cpp         | 4 ++--
  llvm/include/llvm/TargetParser/TripleName.def | 2 +-
- llvm/lib/TargetParser/Triple.cpp              | 2 ++
- 4 files changed, 6 insertions(+), 3 deletions(-)
+ llvm/lib/TargetParser/Triple.cpp              | 6 +++++-
+ 4 files changed, 9 insertions(+), 4 deletions(-)
 
 diff --git a/clang/lib/Driver/ToolChains/Gnu.cpp b/clang/lib/Driver/ToolChains/Gnu.cpp
-index 6a2b362..05d1c44 100644
+index 2b948663640e..51d5820a69f3 100644
 --- a/clang/lib/Driver/ToolChains/Gnu.cpp
 +++ b/clang/lib/Driver/ToolChains/Gnu.cpp
-@@ -2416,6 +2416,7 @@ void Generic_GCC::GCCInstallationDetector::AddDefaultGCCPrefixes(
+@@ -2429,6 +2429,7 @@ void Generic_GCC::GCCInstallationDetector::AddDefaultGCCPrefixes(
  
    static const char *const MIPSN32LibDirs[] = {"/lib32"};
    static const char *const MIPSN32Triples[] = {"mips64-linux-gnuabin32",
@@ -27,7 +26,7 @@ index 6a2b362..05d1c44 100644
    static const char *const MIPSN32ELLibDirs[] = {"/lib32"};
    static const char *const MIPSN32ELTriples[] = {
 diff --git a/clang/lib/Driver/ToolChains/Linux.cpp b/clang/lib/Driver/ToolChains/Linux.cpp
-index 5f8b7fd..ac7bd3a 100644
+index 5f8b7fd334d9..ac7bd3a2ae48 100644
 --- a/clang/lib/Driver/ToolChains/Linux.cpp
 +++ b/clang/lib/Driver/ToolChains/Linux.cpp
 @@ -139,7 +139,7 @@ std::string Linux::getMultiarchTriple(const Driver &D,
@@ -49,7 +48,7 @@ index 5f8b7fd..ac7bd3a 100644
        return MT;
      if (D.getVFS().exists(concat(SysRoot, "/lib/mips64el-linux-gnu")))
 diff --git a/llvm/include/llvm/TargetParser/TripleName.def b/llvm/include/llvm/TargetParser/TripleName.def
-index bbc03b3..081d8ff 100644
+index bbc03b318801..081d8ffc0cd3 100644
 --- a/llvm/include/llvm/TargetParser/TripleName.def
 +++ b/llvm/include/llvm/TargetParser/TripleName.def
 @@ -102,7 +102,7 @@ TRIPLE_OS(H2, "h2")
@@ -62,10 +61,10 @@ index bbc03b3..081d8ff 100644
  TRIPLE_ENV(GNUEABIHFT64, "gnueabihft64")
  TRIPLE_ENV(GNUEABIHF, "gnueabihf")
 diff --git a/llvm/lib/TargetParser/Triple.cpp b/llvm/lib/TargetParser/Triple.cpp
-index 883e654..aa2bb35 100644
+index 5be1cff2c42a..be796285b41b 100644
 --- a/llvm/lib/TargetParser/Triple.cpp
 +++ b/llvm/lib/TargetParser/Triple.cpp
-@@ -755,6 +755,7 @@ static Triple::OSType parseOS(StringRef OSName) {
+@@ -758,6 +758,7 @@ static Triple::OSType parseOS(StringRef OSName) {
  
  static Triple::EnvironmentType parseEnvironment(StringRef EnvironmentName) {
    return StringSwitch<Triple::EnvironmentType>(EnvironmentName)
@@ -73,7 +72,7 @@ index 883e654..aa2bb35 100644
  #define TRIPLE_ENV(Enum, Name) .StartsWith(Name, Triple::Enum)
  #include "llvm/TargetParser/TripleName.def"
        .Default(Triple::UnknownEnvironment);
-@@ -1106,6 +1107,7 @@ Triple::Triple(std::string &&Str) : Data(std::move(Str)) {
+@@ -1111,6 +1112,7 @@ Triple::Triple(std::string &&Str) : Data(std::move(Str)) {
        Environment =
            StringSwitch<Triple::EnvironmentType>(Components[0])
                .StartsWith("mipsn32", Triple::GNUABIN32)
@@ -81,3 +80,14 @@ index 883e654..aa2bb35 100644
                .StartsWith("mips64", Triple::GNUABI64)
                .StartsWith("mipsisa64", Triple::GNUABI64)
                .StartsWith("mipsisa32", Triple::GNU)
+@@ -1507,7 +1509,9 @@ StringRef Triple::getEnvironmentVersionString() const {
+     return "";
+ 
+   StringRef EnvironmentTypeName = getEnvironmentTypeName(getEnvironment());
+-  EnvironmentName.consume_front(EnvironmentTypeName);
++  if (!EnvironmentName.consume_front(EnvironmentTypeName) &&
++      getEnvironment() == Triple::GNUABIN32)
++    EnvironmentName.consume_front("gnuabin32");
+ 
+   if (EnvironmentName.contains("-")) {
+     // -obj is the suffix
