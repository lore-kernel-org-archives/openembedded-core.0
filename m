Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4136.1798540829187934022
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 02:40:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=qcqqs9M5;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=y7UsRhzE;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a2c1631e5a-3a644c1a-0dbe-4331-825c-b7c2a41f4db5-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798540828;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=eKfjvuY/gsSgXKFJOs7YFhzSK09pUOid/sJad15oKi0=;
	b=qcqqs9M5ePCaGpbhvtRf4gH1E3prPeO2ISDf46+r7Y3kd7xaRioU89LWXi2qbbxw
	4yf9yzlpjgkp4H/Kd+aBEqmm9/Zw2PiwJmJyzzk0QR+p+qiukZD4h2VGF6krdtd+rzH
	GmSENkGAzD0qnA44VDLkxYz42HVWy1vGuJ8+u6TI=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798540828;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=eKfjvuY/gsSgXKFJOs7YFhzSK09pUOid/sJad15oKi0=;
	b=y7UsRhzEXMyLWkSkiAbA1aWQNK0ze063HwDP5gg+s69BNLDZbKer1O0zA34CRbGi
	qUE32kGuYRJTN9nAN0KZp3PSaprNyGSJr5plcQM2E/OOBiw55qpptbgohU3K2h8zR5I
	hXZRL5DzpraQpLtcsdf3iNR6gbXUyO6c7/dofMfc=
Content-Type: multipart/mixed; boundary="===============8821124721609497022=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] doxygen: upgrading to 1.19.0 SUCCEEDED
Message-ID: <010101a2c1631e5a-3a644c1a-0dbe-4331-825c-b7c2a41f4db5-000000@us-west-2.amazonses.com>
Date: Tue, 29 Dec 2026 10:40:28 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.29-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 10:40:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253788

--===============8821124721609497022==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *doxygen* to *1.19.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-doxygen-upgrade-1.18.0-1.19.0.patch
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
From b8d76bf13692a7681b437933f8f7e6523f5d7465 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 29 Dec 2026 09:34:30 +0000
Subject: [PATCH] doxygen: upgrade 1.18.0 -> 1.19.0

<li><b>Release 1.19.0</b>&nbsp;&nbsp; 29-12-2026</li>
---
 .../{doxygen_1.18.0.bb => doxygen_1.19.0.bb}  | 47 ++++++++++++++++++-
 1 file changed, 45 insertions(+), 2 deletions(-)
 rename meta/recipes-devtools/doxygen/{doxygen_1.18.0.bb => doxygen_1.19.0.bb} (45%)

diff --git a/meta/recipes-devtools/doxygen/doxygen_1.18.0.bb b/meta/recipes-devtools/doxygen/doxygen_1.19.0.bb
similarity index 45%
rename from meta/recipes-devtools/doxygen/doxygen_1.18.0.bb
rename to meta/recipes-devtools/doxygen/doxygen_1.19.0.bb
index 222d776620..9665d512c1 100644
--- a/meta/recipes-devtools/doxygen/doxygen_1.18.0.bb
+++ b/meta/recipes-devtools/doxygen/doxygen_1.19.0.bb
@@ -1,8 +1,51 @@
+# FIXME: the LIC_FILES_CHKSUM values have been updated by 'devtool upgrade'.
+# The following is the difference between the old and the new license text.
+# Please update the LICENSE value if needed, and summarize the changes in
+# the commit message via 'License-Update:' tag.
+# (example: 'License-Update: copyright years updated.')
+#
+# The changes:
+#
+# --- LICENSE
+# +++ LICENSE
+# @@ -2,7 +2,7 @@
+#                         Version 2, June 1991
+#  
+#   Copyright (C) 1989, 1991 Free Software Foundation, Inc.,
+# - 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA
+# + <https://fsf.org/>
+#   Everyone is permitted to copy and distribute verbatim copies
+#   of this license document, but changing it is not allowed.
+#  
+# @@ -304,8 +304,7 @@
+#      GNU General Public License for more details.
+#  
+#      You should have received a copy of the GNU General Public License along
+# -    with this program; if not, write to the Free Software Foundation, Inc.,
+# -    51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA.
+# +    with this program; if not, see <https://www.gnu.org/licenses/>.
+#  
+#  Also add information on how to contact you by electronic and paper mail.
+#  
+# @@ -329,8 +328,8 @@
+#    Yoyodyne, Inc., hereby disclaims all copyright interest in the program
+#    `Gnomovision' (which makes passes at compilers) written by James Hacker.
+#  
+# -  <signature of Ty Coon>, 1 April 1989
+# -  Ty Coon, President of Vice
+# +  <signature of Moe Ghoul>, 1 April 1989
+# +  Moe Ghoul, President of Vice
+#  
+#  This General Public License does not permit incorporating your program into
+#  proprietary programs.  If your program is a subroutine library, you may
+# 
+#
+
 SUMMARY = "Doxygen is the de facto standard tool for generating documentation from annotated C++ sources."
 HOMEPAGE = "http://www.doxygen.org/"
 
 LICENSE = "GPL-2.0-only"
-LIC_FILES_CHKSUM = "file://LICENSE;md5=b234ee4d69f5fce4486a80fdaf4a4263"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=570a9b3749dd0463a1778803b12a6dce"
 
 DEPENDS = "bison-native flex-native"
 
@@ -10,7 +53,7 @@ SRC_URI = "\
     git://github.com/doxygen/doxygen.git;branch=master;protocol=https \
 "
 
-SRCREV = "8e760943e5d9581a444cf327f43a0b4d20d29482"
+SRCREV = "9d34f8b530a1ce4e04b65e78ecc34b9db1512c3e"
 
 
 UPSTREAM_CHECK_GITTAGREGEX = "Release_(?P<pver>\d+(\_\d+)+)"
-- 
2.47.1


--===============8821124721609497022==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/doxygen/doxygen-dbg: PV changed from "1.18.0" to "1.19.0"
packages/x86-64-v3-poky-linux/doxygen/doxygen-dbg: PKGSIZE changed from 301462744 to 315079552 (+5%)
packages/x86-64-v3-poky-linux/doxygen/doxygen-dbg: PKGV changed from 1.18.0 [default] to 1.19.0 [default]
packages/x86-64-v3-poky-linux/doxygen/doxygen-dev: PV changed from "1.18.0" to "1.19.0"
packages/x86-64-v3-poky-linux/doxygen/doxygen-dev: PKGV changed from 1.18.0 [default] to 1.19.0 [default]
packages/x86-64-v3-poky-linux/doxygen/doxygen-doc: PV changed from "1.18.0" to "1.19.0"
packages/x86-64-v3-poky-linux/doxygen/doxygen-doc: PKGV changed from 1.18.0 [default] to 1.19.0 [default]
packages/x86-64-v3-poky-linux/doxygen/doxygen-locale: PV changed from "1.18.0" to "1.19.0"
packages/x86-64-v3-poky-linux/doxygen/doxygen-locale: PKGV changed from 1.18.0 [default] to 1.19.0 [default]
packages/x86-64-v3-poky-linux/doxygen/doxygen-src: PV changed from "1.18.0" to "1.19.0"
packages/x86-64-v3-poky-linux/doxygen/doxygen-src: PKGSIZE changed from 55070028 to 57838905 (+5%)
packages/x86-64-v3-poky-linux/doxygen/doxygen-src: FILELIST: directory renamed /usr/src/debug/doxygen/1.18.0/deps/spdlog/src -> /usr/src/debug/doxygen/1.19.0/deps/spdlog/src, directory renamed /usr/src/debug/doxygen/1.18.0/deps/sqlite3 -> /usr/src/debug/doxygen/1.19.0/deps/sqlite3, directory renamed /usr/src/debug/doxygen/1.18.0/deps/TinyDeflate -> /usr/src/debug/doxygen/1.19.0/deps/TinyDeflate, directory renamed /usr/src/debug/doxygen/1.18.0/deps/spdlog/include/spdlog/fmt/bundled -> /usr/src/debug/doxygen/1.19.0/deps/spdlog/include/spdlog/fmt/bundled, directory renamed /usr/src/debug/doxygen/1.18.0/deps/spdlog/include/spdlog/details -> /usr/src/debug/doxygen/1.19.0/deps/spdlog/include/spdlog/details, directory renamed /usr/src/debug/doxygen/1.18.0/deps/libmd5 -> /usr/src/debug/doxygen/1.19.0/deps/libmd5, directory renamed /usr/src/debug/doxygen/1.18.0/deps/libmscgen -> /usr/src/debug/doxygen/1.19.0/deps/libmscgen, directory renamed /usr/src/debug/doxygen/1.18.0/libxml -> /usr/src/de
 bug/doxygen/1.19.0/libxml, directory renamed /usr/src/debug/doxygen/1.18.0/deps/liblodepng -> /usr/src/debug/doxygen/1.19.0/deps/liblodepng, directory renamed /usr/src/debug/doxygen/1.18.0/deps/spdlog/include/spdlog/sinks -> /usr/src/debug/doxygen/1.19.0/deps/spdlog/include/spdlog/sinks, directory renamed /usr/src/debug/doxygen/1.18.0/deps/spdlog/include/spdlog -> /usr/src/debug/doxygen/1.19.0/deps/spdlog/include/spdlog, directory renamed /usr/src/debug/doxygen/1.18.0/vhdlparser -> /usr/src/debug/doxygen/1.19.0/vhdlparser, directory renamed /usr/src/debug/doxygen/1.18.0/libversion -> /usr/src/debug/doxygen/1.19.0/libversion, removed "/usr/src/debug/doxygen/1.18.0/src/membername.h /usr/src/debug/doxygen/1.18.0/src/fileinfo.cpp /usr/src/debug/doxygen/1.18.0/src/groupdef.cpp /usr/src/debug/doxygen/1.18.0/src/classdef.cpp /usr/src/debug/doxygen/1.18.0/generated_src/VhdlParser_adj.cc /usr/src/debug/doxygen/1.18.0/generated_src/scanner.cpp /usr/src/debug/doxygen/1.18.0/src/translator_ca.h
  /usr/src/debug/doxygen/1.18.0/src/translator_cn.h /usr/src/debug/doxygen/1.18.0/src/translator_cz.h /usr/src/debug/doxygen/1.18.0/src/translator_am.h /usr/src/debug/doxygen/1.18.0/src/translator_ar.h /usr/src/debug/doxygen/1.18.0/src/translator_bg.h /usr/src/debug/doxygen/1.18.0/src/translator_je.h /usr/src/debug/doxygen/1.18.0/src/translator_jp.h /usr/src/debug/doxygen/1.18.0/src/translator_de.h /usr/src/debug/doxygen/1.18.0/src/translator_fr.h /usr/src/debug/doxygen/1.18.0/generated_src/doctokenizer.cpp /usr/src/debug/doxygen/1.18.0/src/code.h /usr/src/debug/doxygen/1.18.0/generated_src/mscgen_language.cpp /usr/src/debug/doxygen/1.18.0/src/searchindex.cpp /usr/src/debug/doxygen/1.18.0/src/tagreader.cpp /usr/src/debug/doxygen/1.18.0/src/translator_adapter.h /usr/src/debug/doxygen/1.18.0/src/docgroup.h /usr/src/debug/doxygen/1.18.0/src/eclipsehelp.h /usr/src/debug/doxygen/1.18.0/src/searchindex.h /usr/src/debug/doxygen/1.18.0/generated_src/commentcnv.cpp /usr/src/debug/doxygen/1.18
 .0/src/translator_br.h /usr/src/debug/doxygen/1.18.0/src/translator_si.h /usr/src/debug/doxygen/1.18.0/src/translator_sk.h /usr/src/debug/doxygen/1.18.0/src/translator_sr.h /usr/src/debug/doxygen/1.18.0/src/translator_sv.h /usr/src/debug/doxygen/1.18.0/src/translator_tr.h /usr/src/debug/doxygen/1.18.0/src/translator_tw.h /usr/src/debug/doxygen/1.18.0/src/cppvalue.cpp /usr/src/debug/doxygen/1.18.0/src/translator_ua.h /usr/src/debug/doxygen/1.18.0/src/translator_fi.h /usr/src/debug/doxygen/1.18.0/src/scanner.h /usr/src/debug/doxygen/1.18.0/src/dotrunner.cpp /usr/src/debug/doxygen/1.18.0/src/reflist.h /usr/src/debug/doxygen/1.18.0/src/docoptions.h /usr/src/debug/doxygen/1.18.0/src/ftvhelp.h /usr/src/debug/doxygen/1.18.0/src/sitemap.h /usr/src/debug/doxygen/1.18.0/src/tooltip.h /usr/src/debug/doxygen/1.18.0/src/dotrunner.h /usr/src/debug/doxygen/1.18.0/src/pyscanner.h /usr/src/debug/doxygen/1.18.0/src/diagram.cpp /usr/src/debug/doxygen/1.18.0/src/constexp_p.h /usr/src/debug/doxygen/1.18
 .0/deps/fmt/include/fmt/base.h /usr/src/debug/doxygen/1.18.0/src/markdown.h /usr/src/debug/doxygen/1.18.0/generated_src/configvalues.cpp /usr/src/debug/doxygen/1.18.0/src/threadpool.h /usr/src/debug/doxygen/1.18.0/src/arguments.cpp /usr/src/debug/doxygen/1.18.0/src/indexlist.h /usr/src/debug/doxygen/1.18.0/src/classlist.h /usr/src/debug/doxygen/1.18.0/generated_src/doxyversion.cpp /usr/src/debug/doxygen/1.18.0/src/parserintf.h /usr/src/debug/doxygen/1.18.0/src/language.cpp /usr/src/debug/doxygen/1.18.0/generated_src/commentscan.cpp /usr/src/debug/doxygen/1.18.0/src/docparser.cpp /usr/src/debug/doxygen/1.18.0/src/conceptdef.h /usr/src/debug/doxygen/1.18.0/generated_src/vhdlcode.cpp /usr/src/debug/doxygen/1.18.0/src/section.h /usr/src/debug/doxygen/1.18.0/src/doxygen.h /usr/src/debug/doxygen/1.18.0/src/htmlgen.h /usr/src/debug/doxygen/1.18.0/src/rtfgen.cpp /usr/src/debug/doxygen/1.18.0/src/anchor.cpp /usr/src/debug/doxygen/1.18.0/src/defgen.cpp /usr/src/debug/doxygen/1.18.0/src/dirdef
 .cpp /usr/src/debug/doxygen/1.18.0/src/layout.cpp /usr/src/debug/doxygen/1.18.0/src/mangen.cpp /usr/src/debug/doxygen/1.18.0/src/xmlgen.cpp /usr/src/debug/doxygen/1.18.0/src/dotgraph.h /usr/src/debug/doxygen/1.18.0/src/filedef.h /usr/src/debug/doxygen/1.18.0/src/pagedef.h /usr/src/debug/doxygen/1.18.0/src/definitionimpl.h /usr/src/debug/doxygen/1.18.0/src/ftvhelp.cpp /usr/src/debug/doxygen/1.18.0/src/sitemap.cpp /usr/src/debug/doxygen/1.18.0/src/declinfo.h /usr/src/debug/doxygen/1.18.0/src/fileinfo.h /usr/src/debug/doxygen/1.18.0/src/dotgroupcollaboration.h /usr/src/debug/doxygen/1.18.0/src/tooltip.cpp /usr/src/debug/doxygen/1.18.0/src/utf8.h /usr/src/debug/doxygen/1.18.0/src/sqlite3gen.cpp /usr/src/debug/doxygen/1.18.0/generated_src/configimpl.cpp /usr/src/debug/doxygen/1.18.0/src/docparser.h /usr/src/debug/doxygen/1.18.0/src/docnode.cpp /usr/src/debug/doxygen/1.18.0/src/dotnode.cpp /usr/src/debug/doxygen/1.18.0/src/message.cpp /usr/src/debug/doxygen/1.18.0/src/dotfilepatcher.cpp /
 usr/src/debug/doxygen/1.18.0/src/mermaid.h /usr/src/debug/doxygen/1.18.0/src/codefragment.cpp /usr/src/debug/doxygen/1.18.0/src/stringutil.h /usr/src/debug/doxygen/1.18.0/src/htmlhelp.cpp /usr/src/debug/doxygen/1.18.0/src/clangparser.cpp /usr/src/debug/doxygen/1.18.0/src/lexscanner.h /usr/src/debug/doxygen/1.18.0/src/dotcallgraph.h /usr/src/debug/doxygen/1.18.0/src/util.h /usr/src/debug/doxygen/1.18.0/src/mangen.h /usr/src/debug/doxygen/1.18.0/src/xmlgen.h /usr/src/debug/doxygen/1.18.0/src/pycode.h /usr/src/debug/doxygen/1.18.0/src/rtfgen.h /usr/src/debug/doxygen/1.18.0/src/anchor.h /usr/src/debug/doxygen/1.18.0/src/config.h /usr/src/debug/doxygen/1.18.0/src/defgen.h /usr/src/debug/doxygen/1.18.0/src/define.h /usr/src/debug/doxygen/1.18.0/src/dirdef.h /usr/src/debug/doxygen/1.18.0/src/dotjob.h /usr/src/debug/doxygen/1.18.0/src/scopedtypevariant.h /usr/src/debug/doxygen/1.18.0/src/classdef.h /usr/src/debug/doxygen/1.18.0/src/fortrancode.h /usr/src/debug/doxygen/1.18.0/src/groupdef.h 
 /usr/src/debug/doxygen/1.18.0/src/dotgraph.cpp /usr/src/debug/doxygen/1.18.0/src/dir.h /usr/src/debug/doxygen/1.18.0/src/docbookgen.h /usr/src/debug/doxygen/1.18.0/generated_src/pycode.cpp /usr/src/debug/doxygen/1.18.0/src/definition.cpp /usr/src/debug/doxygen/1.18.0/src/docvisitor.cpp /usr/src/debug/doxygen/1.18.0/generated_src/ce_parse.hpp /usr/src/debug/doxygen/1.18.0/generated_src/configoptions.cpp /usr/src/debug/doxygen/1.18.0/src/vhdlcode.h /usr/src/debug/doxygen/1.18.0/src/dotincldepgraph.cpp /usr/src/debug/doxygen/1.18.0/src/docgroup.cpp /usr/src/debug/doxygen/1.18.0/src/symbolresolver.cpp /usr/src/debug/doxygen/1.18.0/src/qhp.h /usr/src/debug/doxygen/1.18.0/generated_src/declinfo.cpp /usr/src/debug/doxygen/1.18.0/deps/filesystem/filesystem.hpp /usr/src/debug/doxygen/1.18.0/src/clangparser.h /usr/src/debug/doxygen/1.18.0/src/portable_c.c /usr/src/debug/doxygen/1.18.0/src/memberdef.cpp /usr/src/debug/doxygen/1.18.0/src/moduledef.cpp /usr/src/debug/doxygen/1.18.0/src/conceptde
 f.cpp /usr/src/debug/doxygen/1.18.0/generated_src/code.cpp /usr/src/debug/doxygen/1.18.0/src/stlsupport.h /usr/src/debug/doxygen/1.18.0/src/latexgen.h /usr/src/debug/doxygen/1.18.0/src/cppvalue.h /usr/src/debug/doxygen/1.18.0/src/filedef.cpp /usr/src/debug/doxygen/1.18.0/src/pagedef.cpp /usr/src/debug/doxygen/1.18.0/src/portable.h /usr/src/debug/doxygen/1.18.0/src/rtfstyle.h /usr/src/debug/doxygen/1.18.0/src/docbookgen.cpp /usr/src/debug/doxygen/1.18.0/generated_src/constexp.cpp /usr/src/debug/doxygen/1.18.0/src/constexp.h /usr/src/debug/doxygen/1.18.0/src/dotgroupcollaboration.cpp /usr/src/debug/doxygen/1.18.0/src/msc.h /usr/src/debug/doxygen/1.18.0/src/configoptions.h /usr/src/debug/doxygen/1.18.0/src/vhdldocgen.cpp /usr/src/debug/doxygen/1.18.0/src/cite.h /usr/src/debug/doxygen/1.18.0/src/searchindex_js.h /usr/src/debug/doxygen/1.18.0/src/containers.h /usr/src/debug/doxygen/1.18.0/deps/fmt/include/fmt/format.h /usr/src/debug/doxygen/1.18.0/src/dot.h /usr/src/debug/doxygen/1.18.0/
 src/dotincldepgraph.h /usr/src/debug/doxygen/1.18.0/src/outputgen.h /usr/src/debug/doxygen/1.18.0/src/layout.h /usr/src/debug/doxygen/1.18.0/src/linkedmap.h /usr/src/debug/doxygen/1.18.0/src/symbolmap.h /usr/src/debug/doxygen/1.18.0/src/requirement.cpp /usr/src/debug/doxygen/1.18.0/src/doctokenizer.h /usr/src/debug/doxygen/1.18.0/src/datetime.cpp /usr/src/debug/doxygen/1.18.0/src/docbookvisitor.h /usr/src/debug/doxygen/1.18.0/src/plantuml.h /usr/src/debug/doxygen/1.18.0/src/aliases.cpp /usr/src/debug/doxygen/1.18.0/src/docsets.cpp /usr/src/debug/doxygen/1.18.0/src/pre.h /usr/src/debug/doxygen/1.18.0/generated_src/mscgen_lexer.cpp /usr/src/debug/doxygen/1.18.0/src/printdocvisitor.h /usr/src/debug/doxygen/1.18.0/generated_src/commentscan.l.h /usr/src/debug/doxygen/1.18.0/src/latexdocvisitor.h /usr/src/debug/doxygen/1.18.0/src/dotlegendgraph.h /usr/src/debug/doxygen/1.18.0/src/codefragment.h /usr/src/debug/doxygen/1.18.0/src/htmldocvisitor.h /usr/src/debug/doxygen/1.18.0/src/textdocvis
 itor.h /usr/src/debug/doxygen/1.18.0/src/sqlite3gen.h /usr/src/debug/doxygen/1.18.0/src/memberlist.h /usr/src/debug/doxygen/1.18.0/src/outputlist.h /usr/src/debug/doxygen/1.18.0/generated_src/gitversion.cpp /usr/src/debug/doxygen/1.18.0/src/htmlentity.h /usr/src/debug/doxygen/1.18.0/src/fortranscanner.h /usr/src/debug/doxygen/1.18.0/src/memberdef.h /usr/src/debug/doxygen/1.18.0/src/moduledef.h /usr/src/debug/doxygen/1.18.0/src/htags.h /usr/src/debug/doxygen/1.18.0/src/image.h /usr/src/debug/doxygen/1.18.0/src/types.h /usr/src/debug/doxygen/1.18.0/src/index.h /usr/src/debug/doxygen/1.18.0/src/regex.h /usr/src/debug/doxygen/1.18.0/src/trace.h /usr/src/debug/doxygen/1.18.0/src/cache.h /usr/src/debug/doxygen/1.18.0/src/debug.h /usr/src/debug/doxygen/1.18.0/src/emoji.h /usr/src/debug/doxygen/1.18.0/src/entry.h /usr/src/debug/doxygen/1.18.0/src/qhp.cpp /usr/src/debug/doxygen/1.18.0/src/dia.cpp /usr/src/debug/doxygen/1.18.0/src/dir.cpp /usr/src/debug/doxygen/1.18.0/src/dot.cpp /usr/src/deb
 ug/doxygen/1.18.0/src/msc.cpp /usr/src/debug/doxygen/1.18.0/src/portable.cpp /usr/src/debug/doxygen/1.18.0/src/rtfstyle.cpp /usr/src/debug/doxygen/1.18.0/src/memberlist.cpp /usr/src/debug/doxygen/1.18.0/src/outputlist.cpp /usr/src/debug/doxygen/1.18.0/src/cmdmapper.cpp /usr/src/debug/doxygen/1.18.0/generated_src/ce_parse.cpp /usr/src/debug/doxygen/1.18.0/src/stlsupport.cpp /usr/src/debug/doxygen/1.18.0/src/vhdldocgen.h /usr/src/debug/doxygen/1.18.0/src/dotdirdeps.h /usr/src/debug/doxygen/1.18.0/src/eclipsehelp.cpp /usr/src/debug/doxygen/1.18.0/generated_src/configimpl.l.h /usr/src/debug/doxygen/1.18.0/generated_src/configvalues.h /usr/src/debug/doxygen/1.18.0/src/aliases.h /usr/src/debug/doxygen/1.18.0/src/defargs.h /usr/src/debug/doxygen/1.18.0/src/docsets.h /usr/src/debug/doxygen/1.18.0/src/cmdmapper.h /usr/src/debug/doxygen/1.18.0/src/dotgfxhierarchytable.h /usr/src/debug/doxygen/1.18.0/src/dotattributes.h /usr/src/debug/doxygen/1.18.0/src/plantuml.cpp /usr/src/debug/doxygen/1.18
 .0/generated_src/resources.cpp /usr/src/debug/doxygen/1.18.0/src/searchindex_js.cpp /usr/src/debug/doxygen/1.18.0/src/htmlentity.cpp /usr/src/debug/doxygen/1.18.0/src/caseconvert.h /usr/src/debug/doxygen/1.18.0/src/language.h /usr/src/debug/doxygen/1.18.0/src/dotclassgraph.h /usr/src/debug/doxygen/1.18.0/src/vhdljjparser.cpp /usr/src/debug/doxygen/1.18.0/src/dotlegendgraph.cpp /usr/src/debug/doxygen/1.18.0/src/arguments.h /usr/src/debug/doxygen/1.18.0/generated_src/VhdlParserTokenManager_adj.cc /usr/src/debug/doxygen/1.18.0/src/translator_nl.h /usr/src/debug/doxygen/1.18.0/src/translator_no.h /usr/src/debug/doxygen/1.18.0/src/htmlattrib.h /usr/src/debug/doxygen/1.18.0/src/translator_pl.h /usr/src/debug/doxygen/1.18.0/src/translator_pt.h /usr/src/debug/doxygen/1.18.0/src/translator_ro.h /usr/src/debug/doxygen/1.18.0/src/translator_ru.h /usr/src/debug/doxygen/1.18.0/src/translator_sc.h /usr/src/debug/doxygen/1.18.0/src/outputgen.cpp /usr/src/debug/doxygen/1.18.0/generated_src/mscgen_l
 anguage.hpp /usr/src/debug/doxygen/1.18.0/src/docvisitor.h /usr/src/debug/doxygen/1.18.0/src/reflist.cpp /usr/src/debug/doxygen/1.18.0/src/singlecomment.h /usr/src/debug/doxygen/1.18.0/src/symbolresolver.h /usr/src/debug/doxygen/1.18.0/generated_src/declinfo.l.h /usr/src/debug/doxygen/1.18.0/src/cite.cpp /usr/src/debug/doxygen/1.18.0/src/classlist.cpp /usr/src/debug/doxygen/1.18.0/src/main.cpp /usr/src/debug/doxygen/1.18.0/src/utf8.cpp /usr/src/debug/doxygen/1.18.0/src/util.cpp /usr/src/debug/doxygen/1.18.0/src/tagreader.h /usr/src/debug/doxygen/1.18.0/src/translator_gr.h /usr/src/debug/doxygen/1.18.0/src/translator_hi.h /usr/src/debug/doxygen/1.18.0/src/translator_hr.h /usr/src/debug/doxygen/1.18.0/src/namespacedef.h /usr/src/debug/doxygen/1.18.0/src/formula.cpp /usr/src/debug/doxygen/1.18.0/src/translator_hu.h /usr/src/debug/doxygen/1.18.0/src/translator_id.h /usr/src/debug/doxygen/1.18.0/src/translator_ke.h /usr/src/debug/doxygen/1.18.0/src/translator_kr.h /usr/src/debug/doxygen/
 1.18.0/src/translator_lt.h /usr/src/debug/doxygen/1.18.0/src/namespacedef.cpp /usr/src/debug/doxygen/1.18.0/src/debug.cpp /usr/src/debug/doxygen/1.18.0/src/emoji.cpp /usr/src/debug/doxygen/1.18.0/src/dstring.h /usr/src/debug/doxygen/1.18.0/src/entry.cpp /usr/src/debug/doxygen/1.18.0/src/htags.cpp /usr/src/debug/doxygen/1.18.0/src/image.cpp /usr/src/debug/doxygen/1.18.0/src/index.cpp /usr/src/debug/doxygen/1.18.0/src/markdown.cpp /usr/src/debug/doxygen/1.18.0/src/trace.cpp /usr/src/debug/doxygen/1.18.0/src/regex.cpp /usr/src/debug/doxygen/1.18.0/src/configimpl.h /usr/src/debug/doxygen/1.18.0/src/docparser_p.h /usr/src/debug/doxygen/1.18.0/src/diagram.h /usr/src/debug/doxygen/1.18.0/generated_src/pyscanner.cpp /usr/src/debug/doxygen/1.18.0/src/perlmodgen.h /usr/src/debug/doxygen/1.18.0/src/dotdirdeps.cpp /usr/src/debug/doxygen/1.18.0/generated_src/lexscanner.cpp /usr/src/debug/doxygen/1.18.0/src/mandocvisitor.h /usr/src/debug/doxygen/1.18.0/src/rtfdocvisitor.h /usr/src/debug/doxygen/1
 .18.0/src/xmldocvisitor.h /usr/src/debug/doxygen/1.18.0/src/message.h /usr/src/debug/doxygen/1.18.0/src/docnode.h /usr/src/debug/doxygen/1.18.0/src/sqlcode.h /usr/src/debug/doxygen/1.18.0/src/mermaid.cpp /usr/src/debug/doxygen/1.18.0/src/xmlcode.h /usr/src/debug/doxygen/1.18.0/src/dotnode.h /usr/src/debug/doxygen/1.18.0/src/example.h /usr/src/debug/doxygen/1.18.0/src/lexcode.h /usr/src/debug/doxygen/1.18.0/src/dotclassgraph.cpp /usr/src/debug/doxygen/1.18.0/src/dotfilepatcher.h /usr/src/debug/doxygen/1.18.0/src/latexgen.cpp /usr/src/debug/doxygen/1.18.0/src/formula.h /usr/src/debug/doxygen/1.18.0/src/htmlgen.cpp /usr/src/debug/doxygen/1.18.0/generated_src/defargs.cpp /usr/src/debug/doxygen/1.18.0/src/doxygen.cpp /usr/src/debug/doxygen/1.18.0/src/vhdljjparser.h /usr/src/debug/doxygen/1.18.0/src/condparser.h /usr/src/debug/doxygen/1.18.0/src/fileparser.h /usr/src/debug/doxygen/1.18.0/src/mandocvisitor.cpp /usr/src/debug/doxygen/1.18.0/src/rtfdocvisitor.cpp /usr/src/debug/doxygen/1.18.
 0/src/datetime.h /usr/src/debug/doxygen/1.18.0/src/filename.h /usr/src/debug/doxygen/1.18.0/src/xmldocvisitor.cpp /usr/src/debug/doxygen/1.18.0/generated_src/fortranscanner.cpp /usr/src/debug/doxygen/1.18.0/src/devnullgen.h /usr/src/debug/doxygen/1.18.0/generated_src/fortranscanner.l.h /usr/src/debug/doxygen/1.18.0/src/resourcemgr.h /usr/src/debug/doxygen/1.18.0/src/singlecomment.cpp /usr/src/debug/doxygen/1.18.0/src/membergroup.h /usr/src/debug/doxygen/1.18.0/src/growvector.h /usr/src/debug/doxygen/1.18.0/src/translator.h /usr/src/debug/doxygen/1.18.0/src/definition.h /usr/src/debug/doxygen/1.18.0/src/commentcnv.h /usr/src/debug/doxygen/1.18.0/src/dstring.cpp /usr/src/debug/doxygen/1.18.0/src/htmlhelp.h /usr/src/debug/doxygen/1.18.0/src/docbookvisitor.cpp /usr/src/debug/doxygen/1.18.0/generated_src/pre.cpp /usr/src/debug/doxygen/1.18.0/generated_src/xml.cpp /usr/src/debug/doxygen/1.18.0/src/latexdocvisitor.cpp /usr/src/debug/doxygen/1.18.0/src/htmldocvisitor.cpp /usr/src/debug/doxy
 gen/1.18.0/src/textdocvisitor.cpp /usr/src/debug/doxygen/1.18.0/src/condparser.cpp /usr/src/debug/doxygen/1.18.0/src/fileparser.cpp /usr/src/debug/doxygen/1.18.0/src/requirement.h /usr/src/debug/doxygen/1.18.0/src/dotgfxhierarchytable.cpp /usr/src/debug/doxygen/1.18.0/src/translator_it.h /usr/src/debug/doxygen/1.18.0/src/translator_vi.h /usr/src/debug/doxygen/1.18.0/src/translator_za.h /usr/src/debug/doxygen/1.18.0/src/translator_dk.h /usr/src/debug/doxygen/1.18.0/src/translator_en.h /usr/src/debug/doxygen/1.18.0/src/translator_eo.h /usr/src/debug/doxygen/1.18.0/src/translator_es.h /usr/src/debug/doxygen/1.18.0/src/translator_fa.h /usr/src/debug/doxygen/1.18.0/src/translator_lv.h /usr/src/debug/doxygen/1.18.0/src/translator_mk.h /usr/src/debug/doxygen/1.18.0/src/dia.h /usr/src/debug/doxygen/1.18.0/src/textstream.h /usr/src/debug/doxygen/1.18.0/generated_src/lexcode.cpp /usr/src/debug/doxygen/1.18.0/generated_src/sqlcode.cpp /usr/src/debug/doxygen/1.18.0/generated_src/xmlcode.cpp /us
 r/src/debug/doxygen/1.18.0/src/resourcemgr.cpp /usr/src/debug/doxygen/1.18.0/src/perlmodgen.cpp /usr/src/debug/doxygen/1.18.0/src/dotcallgraph.cpp /usr/src/debug/doxygen/1.18.0/generated_src/fortrancode.cpp /usr/src/debug/doxygen/1.18.0/src/commentscan.h /usr/src/debug/doxygen/1.18.0/generated_src/pre.l.h /usr/src/debug/doxygen/1.18.0/src/membergroup.cpp", added "/usr/src/debug/doxygen/1.19.0/src/membername.h /usr/src/debug/doxygen/1.19.0/src/fileinfo.cpp /usr/src/debug/doxygen/1.19.0/src/groupdef.cpp /usr/src/debug/doxygen/1.19.0/src/classdef.cpp /usr/src/debug/doxygen/1.19.0/generated_src/VhdlParser_adj.cc /usr/src/debug/doxygen/1.19.0/generated_src/scanner.cpp /usr/src/debug/doxygen/1.19.0/src/translator_sc.h /usr/src/debug/doxygen/1.19.0/src/translator_si.h /usr/src/debug/doxygen/1.19.0/src/translator_sk.h /usr/src/debug/doxygen/1.19.0/src/translator_sr.h /usr/src/debug/doxygen/1.19.0/src/translator_sv.h /usr/src/debug/doxygen/1.19.0/src/translator_tr.h /usr/src/debug/doxygen/1.
 19.0/src/translator_tw.h /usr/src/debug/doxygen/1.19.0/src/translator_ua.h /usr/src/debug/doxygen/1.19.0/src/translator_vi.h /usr/src/debug/doxygen/1.19.0/src/translator_za.h /usr/src/debug/doxygen/1.19.0/generated_src/doctokenizer.cpp /usr/src/debug/doxygen/1.19.0/src/code.h /usr/src/debug/doxygen/1.19.0/generated_src/mscgen_language.cpp /usr/src/debug/doxygen/1.19.0/src/searchindex.cpp /usr/src/debug/doxygen/1.19.0/src/tagreader.cpp /usr/src/debug/doxygen/1.19.0/src/translator_adapter.h /usr/src/debug/doxygen/1.19.0/src/docgroup.h /usr/src/debug/doxygen/1.19.0/src/eclipsehelp.h /usr/src/debug/doxygen/1.19.0/src/regex.cpp /usr/src/debug/doxygen/1.19.0/src/searchindex.h /usr/src/debug/doxygen/1.19.0/generated_src/commentcnv.cpp /usr/src/debug/doxygen/1.19.0/src/cppvalue.cpp /usr/src/debug/doxygen/1.19.0/src/scanner.h /usr/src/debug/doxygen/1.19.0/src/dotrunner.cpp /usr/src/debug/doxygen/1.19.0/src/reflist.h /usr/src/debug/doxygen/1.19.0/src/docoptions.h /usr/src/debug/doxygen/1.19.0
 /src/ftvhelp.h /usr/src/debug/doxygen/1.19.0/src/sitemap.h /usr/src/debug/doxygen/1.19.0/src/tooltip.h /usr/src/debug/doxygen/1.19.0/src/dotrunner.h /usr/src/debug/doxygen/1.19.0/src/pyscanner.h /usr/src/debug/doxygen/1.19.0/src/diagram.cpp /usr/src/debug/doxygen/1.19.0/src/constexp_p.h /usr/src/debug/doxygen/1.19.0/deps/fmt/include/fmt/base.h /usr/src/debug/doxygen/1.19.0/src/markdown.h /usr/src/debug/doxygen/1.19.0/generated_src/configvalues.cpp /usr/src/debug/doxygen/1.19.0/src/threadpool.h /usr/src/debug/doxygen/1.19.0/src/arguments.cpp /usr/src/debug/doxygen/1.19.0/generated_src/vhdlcode.l.h /usr/src/debug/doxygen/1.19.0/src/indexlist.h /usr/src/debug/doxygen/1.19.0/src/classlist.h /usr/src/debug/doxygen/1.19.0/generated_src/doxyversion.cpp /usr/src/debug/doxygen/1.19.0/src/parserintf.h /usr/src/debug/doxygen/1.19.0/src/cebridge.cpp /usr/src/debug/doxygen/1.19.0/src/language.cpp /usr/src/debug/doxygen/1.19.0/generated_src/commentscan.cpp /usr/src/debug/doxygen/1.19.0/src/docpar
 ser.cpp /usr/src/debug/doxygen/1.19.0/src/conceptdef.h /usr/src/debug/doxygen/1.19.0/src/md5hash.h /usr/src/debug/doxygen/1.19.0/generated_src/vhdlcode.cpp /usr/src/debug/doxygen/1.19.0/src/doxygen.h /usr/src/debug/doxygen/1.19.0/src/htmlgen.h /usr/src/debug/doxygen/1.19.0/src/section.h /usr/src/debug/doxygen/1.19.0/src/rtfgen.cpp /usr/src/debug/doxygen/1.19.0/src/anchor.cpp /usr/src/debug/doxygen/1.19.0/src/defgen.cpp /usr/src/debug/doxygen/1.19.0/src/dirdef.cpp /usr/src/debug/doxygen/1.19.0/src/layout.cpp /usr/src/debug/doxygen/1.19.0/src/mangen.cpp /usr/src/debug/doxygen/1.19.0/src/xmlgen.cpp /usr/src/debug/doxygen/1.19.0/src/dotgraph.h /usr/src/debug/doxygen/1.19.0/src/filedef.h /usr/src/debug/doxygen/1.19.0/src/pagedef.h /usr/src/debug/doxygen/1.19.0/src/definitionimpl.h /usr/src/debug/doxygen/1.19.0/src/ftvhelp.cpp /usr/src/debug/doxygen/1.19.0/src/sitemap.cpp /usr/src/debug/doxygen/1.19.0/src/declinfo.h /usr/src/debug/doxygen/1.19.0/src/fileinfo.h /usr/src/debug/doxygen/1.19.
 0/src/dotgroupcollaboration.h /usr/src/debug/doxygen/1.19.0/src/tooltip.cpp /usr/src/debug/doxygen/1.19.0/src/utf8.h /usr/src/debug/doxygen/1.19.0/src/sqlite3gen.cpp /usr/src/debug/doxygen/1.19.0/generated_src/configimpl.cpp /usr/src/debug/doxygen/1.19.0/src/docparser.h /usr/src/debug/doxygen/1.19.0/deps/cpp-base64/base64.cpp /usr/src/debug/doxygen/1.19.0/src/docnode.cpp /usr/src/debug/doxygen/1.19.0/src/dotnode.cpp /usr/src/debug/doxygen/1.19.0/src/message.cpp /usr/src/debug/doxygen/1.19.0/src/dotfilepatcher.cpp /usr/src/debug/doxygen/1.19.0/src/mermaid.h /usr/src/debug/doxygen/1.19.0/deps/nlohmann/json.hpp /usr/src/debug/doxygen/1.19.0/src/translator_ke.h /usr/src/debug/doxygen/1.19.0/src/translator_fr.h /usr/src/debug/doxygen/1.19.0/src/translator_gr.h /usr/src/debug/doxygen/1.19.0/src/translator_eo.h /usr/src/debug/doxygen/1.19.0/src/translator_es.h /usr/src/debug/doxygen/1.19.0/src/translator_fa.h /usr/src/debug/doxygen/1.19.0/src/translator_fi.h /usr/src/debug/doxygen/1.19.0/s
 rc/codefragment.cpp /usr/src/debug/doxygen/1.19.0/src/stringutil.h /usr/src/debug/doxygen/1.19.0/src/htmlhelp.cpp /usr/src/debug/doxygen/1.19.0/src/clangparser.cpp /usr/src/debug/doxygen/1.19.0/src/lexscanner.h /usr/src/debug/doxygen/1.19.0/src/dotcallgraph.h /usr/src/debug/doxygen/1.19.0/generated_src/code.l.h /usr/src/debug/doxygen/1.19.0/src/util.h /usr/src/debug/doxygen/1.19.0/src/rtfgen.h /usr/src/debug/doxygen/1.19.0/src/xmlgen.h /usr/src/debug/doxygen/1.19.0/src/pycode.h /usr/src/debug/doxygen/1.19.0/src/mangen.h /usr/src/debug/doxygen/1.19.0/src/anchor.h /usr/src/debug/doxygen/1.19.0/src/config.h /usr/src/debug/doxygen/1.19.0/src/defgen.h /usr/src/debug/doxygen/1.19.0/src/define.h /usr/src/debug/doxygen/1.19.0/src/dirdef.h /usr/src/debug/doxygen/1.19.0/src/dotjob.h /usr/src/debug/doxygen/1.19.0/src/scopedtypevariant.h /usr/src/debug/doxygen/1.19.0/generated_src/fortrancode.l.h /usr/src/debug/doxygen/1.19.0/src/classdef.h /usr/src/debug/doxygen/1.19.0/src/fortrancode.h /usr/s
 rc/debug/doxygen/1.19.0/src/groupdef.h /usr/src/debug/doxygen/1.19.0/src/dotgraph.cpp /usr/src/debug/doxygen/1.19.0/src/dir.h /usr/src/debug/doxygen/1.19.0/src/docbookgen.h /usr/src/debug/doxygen/1.19.0/generated_src/pycode.cpp /usr/src/debug/doxygen/1.19.0/src/definition.cpp /usr/src/debug/doxygen/1.19.0/src/docvisitor.cpp /usr/src/debug/doxygen/1.19.0/deps/fmt/include/fmt/printf.h /usr/src/debug/doxygen/1.19.0/generated_src/ce_parse.hpp /usr/src/debug/doxygen/1.19.0/generated_src/configoptions.cpp /usr/src/debug/doxygen/1.19.0/src/vhdlcode.h /usr/src/debug/doxygen/1.19.0/src/dotincldepgraph.cpp /usr/src/debug/doxygen/1.19.0/src/docgroup.cpp /usr/src/debug/doxygen/1.19.0/src/symbolresolver.cpp /usr/src/debug/doxygen/1.19.0/src/qhp.h /usr/src/debug/doxygen/1.19.0/generated_src/declinfo.cpp /usr/src/debug/doxygen/1.19.0/src/clangparser.h /usr/src/debug/doxygen/1.19.0/src/portable_c.c /usr/src/debug/doxygen/1.19.0/src/memberdef.cpp /usr/src/debug/doxygen/1.19.0/src/moduledef.cpp /usr/
 src/debug/doxygen/1.19.0/src/conceptdef.cpp /usr/src/debug/doxygen/1.19.0/generated_src/code.cpp /usr/src/debug/doxygen/1.19.0/src/stlsupport.h /usr/src/debug/doxygen/1.19.0/src/latexgen.h /usr/src/debug/doxygen/1.19.0/generated_src/scanner.l.h /usr/src/debug/doxygen/1.19.0/src/cppvalue.h /usr/src/debug/doxygen/1.19.0/src/filedef.cpp /usr/src/debug/doxygen/1.19.0/src/pagedef.cpp /usr/src/debug/doxygen/1.19.0/src/translator_pt.h /usr/src/debug/doxygen/1.19.0/src/translator_ro.h /usr/src/debug/doxygen/1.19.0/src/translator_ru.h /usr/src/debug/doxygen/1.19.0/src/translator_hi.h /usr/src/debug/doxygen/1.19.0/src/translator_hr.h /usr/src/debug/doxygen/1.19.0/src/translator_hu.h /usr/src/debug/doxygen/1.19.0/src/translator_id.h /usr/src/debug/doxygen/1.19.0/src/translator_it.h /usr/src/debug/doxygen/1.19.0/src/translator_je.h /usr/src/debug/doxygen/1.19.0/src/translator_jp.h /usr/src/debug/doxygen/1.19.0/src/portable.h /usr/src/debug/doxygen/1.19.0/src/rtfstyle.h /usr/src/debug/doxygen/1.
 19.0/src/docbookgen.cpp /usr/src/debug/doxygen/1.19.0/src/linkifytext.h /usr/src/debug/doxygen/1.19.0/generated_src/constexp.cpp /usr/src/debug/doxygen/1.19.0/src/constexp.h /usr/src/debug/doxygen/1.19.0/src/dotgroupcollaboration.cpp /usr/src/debug/doxygen/1.19.0/src/msc.h /usr/src/debug/doxygen/1.19.0/src/configoptions.h /usr/src/debug/doxygen/1.19.0/src/vhdldocgen.cpp /usr/src/debug/doxygen/1.19.0/src/cite.h /usr/src/debug/doxygen/1.19.0/src/searchindex_js.h /usr/src/debug/doxygen/1.19.0/src/containers.h /usr/src/debug/doxygen/1.19.0/deps/fmt/include/fmt/format.h /usr/src/debug/doxygen/1.19.0/src/dot.h /usr/src/debug/doxygen/1.19.0/src/dotincldepgraph.h /usr/src/debug/doxygen/1.19.0/src/outputgen.h /usr/src/debug/doxygen/1.19.0/src/layout.h /usr/src/debug/doxygen/1.19.0/src/linkedmap.h /usr/src/debug/doxygen/1.19.0/src/symbolmap.h /usr/src/debug/doxygen/1.19.0/src/requirement.cpp /usr/src/debug/doxygen/1.19.0/src/doctokenizer.h /usr/src/debug/doxygen/1.19.0/src/filename.cpp /usr/s
 rc/debug/doxygen/1.19.0/src/datetime.cpp /usr/src/debug/doxygen/1.19.0/src/docbookvisitor.h /usr/src/debug/doxygen/1.19.0/src/plantuml.h /usr/src/debug/doxygen/1.19.0/generated_src/lexscanner.l.h /usr/src/debug/doxygen/1.19.0/src/aliases.cpp /usr/src/debug/doxygen/1.19.0/src/docsets.cpp /usr/src/debug/doxygen/1.19.0/src/translator_de.h /usr/src/debug/doxygen/1.19.0/src/translator_dk.h /usr/src/debug/doxygen/1.19.0/src/translator_en.h /usr/src/debug/doxygen/1.19.0/src/translator_kr.h /usr/src/debug/doxygen/1.19.0/src/translator_lt.h /usr/src/debug/doxygen/1.19.0/src/translator_lv.h /usr/src/debug/doxygen/1.19.0/src/translator_mk.h /usr/src/debug/doxygen/1.19.0/src/translator_nl.h /usr/src/debug/doxygen/1.19.0/src/translator_no.h /usr/src/debug/doxygen/1.19.0/src/translator_pl.h /usr/src/debug/doxygen/1.19.0/generated_src/mscgen_lexer.cpp /usr/src/debug/doxygen/1.19.0/src/printdocvisitor.h /usr/src/debug/doxygen/1.19.0/generated_src/commentscan.l.h /usr/src/debug/doxygen/1.19.0/src/la
 texdocvisitor.h /usr/src/debug/doxygen/1.19.0/src/dotlegendgraph.h /usr/src/debug/doxygen/1.19.0/src/codefragment.h /usr/src/debug/doxygen/1.19.0/src/presentdocinclude.cpp /usr/src/debug/doxygen/1.19.0/src/htmldocvisitor.h /usr/src/debug/doxygen/1.19.0/src/textdocvisitor.h /usr/src/debug/doxygen/1.19.0/src/sqlite3gen.h /usr/src/debug/doxygen/1.19.0/src/memberlist.h /usr/src/debug/doxygen/1.19.0/src/outputlist.h /usr/src/debug/doxygen/1.19.0/generated_src/gitversion.cpp /usr/src/debug/doxygen/1.19.0/src/htmlentity.h /usr/src/debug/doxygen/1.19.0/src/fortranscanner.h /usr/src/debug/doxygen/1.19.0/src/memberdef.h /usr/src/debug/doxygen/1.19.0/src/moduledef.h /usr/src/debug/doxygen/1.19.0/src/entry.h /usr/src/debug/doxygen/1.19.0/src/htags.h /usr/src/debug/doxygen/1.19.0/src/image.h /usr/src/debug/doxygen/1.19.0/src/trace.h /usr/src/debug/doxygen/1.19.0/src/types.h /usr/src/debug/doxygen/1.19.0/src/index.h /usr/src/debug/doxygen/1.19.0/src/regex.h /usr/src/debug/doxygen/1.19.0/src/cache
 .h /usr/src/debug/doxygen/1.19.0/src/debug.h /usr/src/debug/doxygen/1.19.0/src/emoji.h /usr/src/debug/doxygen/1.19.0/src/qhp.cpp /usr/src/debug/doxygen/1.19.0/src/dia.cpp /usr/src/debug/doxygen/1.19.0/src/dir.cpp /usr/src/debug/doxygen/1.19.0/src/dot.cpp /usr/src/debug/doxygen/1.19.0/src/msc.cpp /usr/src/debug/doxygen/1.19.0/src/portable.cpp /usr/src/debug/doxygen/1.19.0/src/rtfstyle.cpp /usr/src/debug/doxygen/1.19.0/src/ceoptions.h /usr/src/debug/doxygen/1.19.0/src/memberlist.cpp /usr/src/debug/doxygen/1.19.0/src/outputlist.cpp /usr/src/debug/doxygen/1.19.0/src/cmdmapper.cpp /usr/src/debug/doxygen/1.19.0/generated_src/ce_parse.cpp /usr/src/debug/doxygen/1.19.0/src/stlsupport.cpp /usr/src/debug/doxygen/1.19.0/src/vhdldocgen.h /usr/src/debug/doxygen/1.19.0/src/dotdirdeps.h /usr/src/debug/doxygen/1.19.0/src/eclipsehelp.cpp /usr/src/debug/doxygen/1.19.0/generated_src/configimpl.l.h /usr/src/debug/doxygen/1.19.0/generated_src/configvalues.h /usr/src/debug/doxygen/1.19.0/src/aliases.h /u
 sr/src/debug/doxygen/1.19.0/src/defargs.h /usr/src/debug/doxygen/1.19.0/src/docsets.h /usr/src/debug/doxygen/1.19.0/src/cmdmapper.h /usr/src/debug/doxygen/1.19.0/src/fswrapper.h /usr/src/debug/doxygen/1.19.0/src/dotgfxhierarchytable.h /usr/src/debug/doxygen/1.19.0/src/dotattributes.h /usr/src/debug/doxygen/1.19.0/src/plantuml.cpp /usr/src/debug/doxygen/1.19.0/generated_src/resources.cpp /usr/src/debug/doxygen/1.19.0/src/searchindex_js.cpp /usr/src/debug/doxygen/1.19.0/src/htmlentity.cpp /usr/src/debug/doxygen/1.19.0/src/caseconvert.h /usr/src/debug/doxygen/1.19.0/src/cebridge.h /usr/src/debug/doxygen/1.19.0/src/language.h /usr/src/debug/doxygen/1.19.0/src/dotclassgraph.h /usr/src/debug/doxygen/1.19.0/src/vhdljjparser.cpp /usr/src/debug/doxygen/1.19.0/src/dotlegendgraph.cpp /usr/src/debug/doxygen/1.19.0/src/arguments.h /usr/src/debug/doxygen/1.19.0/generated_src/VhdlParserTokenManager_adj.cc /usr/src/debug/doxygen/1.19.0/src/htmlattrib.h /usr/src/debug/doxygen/1.19.0/src/presentdocin
 clude.h /usr/src/debug/doxygen/1.19.0/src/outputgen.cpp /usr/src/debug/doxygen/1.19.0/generated_src/mscgen_language.hpp /usr/src/debug/doxygen/1.19.0/src/docvisitor.h /usr/src/debug/doxygen/1.19.0/src/reflist.cpp /usr/src/debug/doxygen/1.19.0/src/singlecomment.h /usr/src/debug/doxygen/1.19.0/src/symbolresolver.h /usr/src/debug/doxygen/1.19.0/generated_src/declinfo.l.h /usr/src/debug/doxygen/1.19.0/src/cite.cpp /usr/src/debug/doxygen/1.19.0/src/classlist.cpp /usr/src/debug/doxygen/1.19.0/src/main.cpp /usr/src/debug/doxygen/1.19.0/src/utf8.cpp /usr/src/debug/doxygen/1.19.0/src/util.cpp /usr/src/debug/doxygen/1.19.0/src/tagreader.h /usr/src/debug/doxygen/1.19.0/generated_src/defargs.l.h /usr/src/debug/doxygen/1.19.0/src/translator_am.h /usr/src/debug/doxygen/1.19.0/src/translator_ar.h /usr/src/debug/doxygen/1.19.0/src/translator_bg.h /usr/src/debug/doxygen/1.19.0/src/namespacedef.h /usr/src/debug/doxygen/1.19.0/src/formula.cpp /usr/src/debug/doxygen/1.19.0/src/linkifytext.cpp /usr/src/
 debug/doxygen/1.19.0/src/translator_br.h /usr/src/debug/doxygen/1.19.0/src/translator_ca.h /usr/src/debug/doxygen/1.19.0/src/translator_cn.h /usr/src/debug/doxygen/1.19.0/src/translator_cz.h /usr/src/debug/doxygen/1.19.0/src/namespacedef.cpp /usr/src/debug/doxygen/1.19.0/generated_src/pycode.l.h /usr/src/debug/doxygen/1.19.0/src/types.cpp /usr/src/debug/doxygen/1.19.0/src/debug.cpp /usr/src/debug/doxygen/1.19.0/src/emoji.cpp /usr/src/debug/doxygen/1.19.0/src/dstring.h /usr/src/debug/doxygen/1.19.0/src/entry.cpp /usr/src/debug/doxygen/1.19.0/src/htags.cpp /usr/src/debug/doxygen/1.19.0/src/image.cpp /usr/src/debug/doxygen/1.19.0/src/index.cpp /usr/src/debug/doxygen/1.19.0/src/markdown.cpp /usr/src/debug/doxygen/1.19.0/src/trace.cpp /usr/src/debug/doxygen/1.19.0/generated_src/pyscanner.l.h /usr/src/debug/doxygen/1.19.0/src/configimpl.h /usr/src/debug/doxygen/1.19.0/src/diagram.h /usr/src/debug/doxygen/1.19.0/src/docparser_p.h /usr/src/debug/doxygen/1.19.0/generated_src/pyscanner.cpp /u
 sr/src/debug/doxygen/1.19.0/src/perlmodgen.h /usr/src/debug/doxygen/1.19.0/src/dotdirdeps.cpp /usr/src/debug/doxygen/1.19.0/generated_src/lexscanner.cpp /usr/src/debug/doxygen/1.19.0/generated_src/lexcode.l.h /usr/src/debug/doxygen/1.19.0/generated_src/sqlcode.l.h /usr/src/debug/doxygen/1.19.0/generated_src/xmlcode.l.h /usr/src/debug/doxygen/1.19.0/src/mandocvisitor.h /usr/src/debug/doxygen/1.19.0/generated_src/commentcnv.l.h /usr/src/debug/doxygen/1.19.0/src/rtfdocvisitor.h /usr/src/debug/doxygen/1.19.0/src/xmldocvisitor.h /usr/src/debug/doxygen/1.19.0/src/ceoptions.cpp /usr/src/debug/doxygen/1.19.0/generated_src/doctokenizer.l.h /usr/src/debug/doxygen/1.19.0/src/docnode.h /usr/src/debug/doxygen/1.19.0/src/dotnode.h /usr/src/debug/doxygen/1.19.0/src/example.h /usr/src/debug/doxygen/1.19.0/src/lexcode.h /usr/src/debug/doxygen/1.19.0/src/mermaid.cpp /usr/src/debug/doxygen/1.19.0/src/message.h /usr/src/debug/doxygen/1.19.0/src/sqlcode.h /usr/src/debug/doxygen/1.19.0/src/xmlcode.h /usr
 /src/debug/doxygen/1.19.0/src/dotclassgraph.cpp /usr/src/debug/doxygen/1.19.0/src/dotfilepatcher.h /usr/src/debug/doxygen/1.19.0/src/latexgen.cpp /usr/src/debug/doxygen/1.19.0/src/formula.h /usr/src/debug/doxygen/1.19.0/generated_src/defargs.cpp /usr/src/debug/doxygen/1.19.0/src/doxygen.cpp /usr/src/debug/doxygen/1.19.0/src/htmlgen.cpp /usr/src/debug/doxygen/1.19.0/src/vhdljjparser.h /usr/src/debug/doxygen/1.19.0/src/condparser.h /usr/src/debug/doxygen/1.19.0/src/fileparser.h /usr/src/debug/doxygen/1.19.0/src/mandocvisitor.cpp /usr/src/debug/doxygen/1.19.0/src/rtfdocvisitor.cpp /usr/src/debug/doxygen/1.19.0/src/datetime.h /usr/src/debug/doxygen/1.19.0/src/filename.h /usr/src/debug/doxygen/1.19.0/src/xmldocvisitor.cpp /usr/src/debug/doxygen/1.19.0/generated_src/fortranscanner.cpp /usr/src/debug/doxygen/1.19.0/src/devnullgen.h /usr/src/debug/doxygen/1.19.0/generated_src/fortranscanner.l.h /usr/src/debug/doxygen/1.19.0/src/resourcemgr.h /usr/src/debug/doxygen/1.19.0/src/singlecomment.c
 pp /usr/src/debug/doxygen/1.19.0/src/membergroup.h /usr/src/debug/doxygen/1.19.0/src/growvector.h /usr/src/debug/doxygen/1.19.0/src/translator.h /usr/src/debug/doxygen/1.19.0/src/definition.h /usr/src/debug/doxygen/1.19.0/src/commentcnv.h /usr/src/debug/doxygen/1.19.0/src/dstring.cpp /usr/src/debug/doxygen/1.19.0/src/pre.h /usr/src/debug/doxygen/1.19.0/src/htmlhelp.h /usr/src/debug/doxygen/1.19.0/src/docbookvisitor.cpp /usr/src/debug/doxygen/1.19.0/generated_src/pre.cpp /usr/src/debug/doxygen/1.19.0/generated_src/xml.cpp /usr/src/debug/doxygen/1.19.0/src/latexdocvisitor.cpp /usr/src/debug/doxygen/1.19.0/src/htmldocvisitor.cpp /usr/src/debug/doxygen/1.19.0/src/textdocvisitor.cpp /usr/src/debug/doxygen/1.19.0/src/condparser.cpp /usr/src/debug/doxygen/1.19.0/src/fileparser.cpp /usr/src/debug/doxygen/1.19.0/src/requirement.h /usr/src/debug/doxygen/1.19.0/src/dotgfxhierarchytable.cpp /usr/src/debug/doxygen/1.19.0/src/dia.h /usr/src/debug/doxygen/1.19.0/src/textstream.h /usr/src/debug/dox
 ygen/1.19.0/generated_src/lexcode.cpp /usr/src/debug/doxygen/1.19.0/generated_src/sqlcode.cpp /usr/src/debug/doxygen/1.19.0/generated_src/xmlcode.cpp /usr/src/debug/doxygen/1.19.0/src/resourcemgr.cpp /usr/src/debug/doxygen/1.19.0/deps/cpp-base64/base64.h /usr/src/debug/doxygen/1.19.0/src/perlmodgen.cpp /usr/src/debug/doxygen/1.19.0/src/dotcallgraph.cpp /usr/src/debug/doxygen/1.19.0/generated_src/fortrancode.cpp /usr/src/debug/doxygen/1.19.0/src/commentscan.h /usr/src/debug/doxygen/1.19.0/generated_src/pre.l.h /usr/src/debug/doxygen/1.19.0/src/membergroup.cpp"
packages/x86-64-v3-poky-linux/doxygen/doxygen-src: PKGV changed from 1.18.0 [default] to 1.19.0 [default]
packages/x86-64-v3-poky-linux/doxygen/doxygen-staticdev: PV changed from "1.18.0" to "1.19.0"
packages/x86-64-v3-poky-linux/doxygen/doxygen-staticdev: PKGV changed from 1.18.0 [default] to 1.19.0 [default]
packages/x86-64-v3-poky-linux/doxygen/doxygen: PV changed from "1.18.0" to "1.19.0"
packages/x86-64-v3-poky-linux/doxygen/doxygen: PKGSIZE changed from 26720528 to 27757168 (+4%)
packages/x86-64-v3-poky-linux/doxygen/doxygen: PKGV changed from 1.18.0 [default] to 1.19.0 [default]
packages/x86-64-v3-poky-linux/doxygen: PV changed from "1.18.0" to "1.19.0"
packages/x86-64-v3-poky-linux/doxygen: PKGV changed from 1.18.0 [default] to 1.19.0 [default]

--===============8821124721609497022==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-doxygen-upgrade-1.18.0-1.19.0.patch"

RnJvbSBiOGQ3NmJmMTM2OTJhNzY4MWI0Mzc5MzNmOGY3ZTY1MjNmNWQ3NDY1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgMjkgRGVjIDIwMjYgMDk6MzQ6MzAgKzAwMDAKU3ViamVjdDogW1BBVENIXSBk
b3h5Z2VuOiB1cGdyYWRlIDEuMTguMCAtPiAxLjE5LjAKCjxsaT48Yj5SZWxlYXNlIDEuMTkuMDwv
Yj4mbmJzcDsmbmJzcDsgMjktMTItMjAyNjwvbGk+Ci0tLQogLi4uL3tkb3h5Z2VuXzEuMTguMC5i
YiA9PiBkb3h5Z2VuXzEuMTkuMC5iYn0gIHwgNDcgKysrKysrKysrKysrKysrKysrLQogMSBmaWxl
IGNoYW5nZWQsIDQ1IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCiByZW5hbWUgbWV0YS9y
ZWNpcGVzLWRldnRvb2xzL2RveHlnZW4ve2RveHlnZW5fMS4xOC4wLmJiID0+IGRveHlnZW5fMS4x
OS4wLmJifSAoNDUlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9kb3h5Z2Vu
L2RveHlnZW5fMS4xOC4wLmJiIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2RveHlnZW4vZG94eWdl
bl8xLjE5LjAuYmIKc2ltaWxhcml0eSBpbmRleCA0NSUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVz
LWRldnRvb2xzL2RveHlnZW4vZG94eWdlbl8xLjE4LjAuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBl
cy1kZXZ0b29scy9kb3h5Z2VuL2RveHlnZW5fMS4xOS4wLmJiCmluZGV4IDIyMmQ3NzY2MjAuLjk2
NjVkNTEyYzEgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9kb3h5Z2VuL2RveHln
ZW5fMS4xOC4wLmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9kb3h5Z2VuL2RveHlnZW5f
MS4xOS4wLmJiCkBAIC0xLDggKzEsNTEgQEAKKyMgRklYTUU6IHRoZSBMSUNfRklMRVNfQ0hLU1VN
IHZhbHVlcyBoYXZlIGJlZW4gdXBkYXRlZCBieSAnZGV2dG9vbCB1cGdyYWRlJy4KKyMgVGhlIGZv
bGxvd2luZyBpcyB0aGUgZGlmZmVyZW5jZSBiZXR3ZWVuIHRoZSBvbGQgYW5kIHRoZSBuZXcgbGlj
ZW5zZSB0ZXh0LgorIyBQbGVhc2UgdXBkYXRlIHRoZSBMSUNFTlNFIHZhbHVlIGlmIG5lZWRlZCwg
YW5kIHN1bW1hcml6ZSB0aGUgY2hhbmdlcyBpbgorIyB0aGUgY29tbWl0IG1lc3NhZ2UgdmlhICdM
aWNlbnNlLVVwZGF0ZTonIHRhZy4KKyMgKGV4YW1wbGU6ICdMaWNlbnNlLVVwZGF0ZTogY29weXJp
Z2h0IHllYXJzIHVwZGF0ZWQuJykKKyMKKyMgVGhlIGNoYW5nZXM6CisjCisjIC0tLSBMSUNFTlNF
CisjICsrKyBMSUNFTlNFCisjIEBAIC0yLDcgKzIsNyBAQAorIyAgICAgICAgICAgICAgICAgICAg
ICAgICBWZXJzaW9uIDIsIEp1bmUgMTk5MQorIyAgCisjICAgQ29weXJpZ2h0IChDKSAxOTg5LCAx
OTkxIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLiwKKyMgLSA1MSBGcmFua2xpbiBTdHJl
ZXQsIEZpZnRoIEZsb29yLCBCb3N0b24sIE1BIDAyMTEwLTEzMDEgVVNBCisjICsgPGh0dHBzOi8v
ZnNmLm9yZy8+CisjICAgRXZlcnlvbmUgaXMgcGVybWl0dGVkIHRvIGNvcHkgYW5kIGRpc3RyaWJ1
dGUgdmVyYmF0aW0gY29waWVzCisjICAgb2YgdGhpcyBsaWNlbnNlIGRvY3VtZW50LCBidXQgY2hh
bmdpbmcgaXQgaXMgbm90IGFsbG93ZWQuCisjICAKKyMgQEAgLTMwNCw4ICszMDQsNyBAQAorIyAg
ICAgIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGZvciBtb3JlIGRldGFpbHMuCisjICAKKyMg
ICAgICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQ
dWJsaWMgTGljZW5zZSBhbG9uZworIyAtICAgIHdpdGggdGhpcyBwcm9ncmFtOyBpZiBub3QsIHdy
aXRlIHRvIHRoZSBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4sCisjIC0gICAgNTEgRnJh
bmtsaW4gU3RyZWV0LCBGaWZ0aCBGbG9vciwgQm9zdG9uLCBNQSAwMjExMC0xMzAxIFVTQS4KKyMg
KyAgICB3aXRoIHRoaXMgcHJvZ3JhbTsgaWYgbm90LCBzZWUgPGh0dHBzOi8vd3d3LmdudS5vcmcv
bGljZW5zZXMvPi4KKyMgIAorIyAgQWxzbyBhZGQgaW5mb3JtYXRpb24gb24gaG93IHRvIGNvbnRh
Y3QgeW91IGJ5IGVsZWN0cm9uaWMgYW5kIHBhcGVyIG1haWwuCisjICAKKyMgQEAgLTMyOSw4ICsz
MjgsOCBAQAorIyAgICBZb3lvZHluZSwgSW5jLiwgaGVyZWJ5IGRpc2NsYWltcyBhbGwgY29weXJp
Z2h0IGludGVyZXN0IGluIHRoZSBwcm9ncmFtCisjICAgIGBHbm9tb3Zpc2lvbicgKHdoaWNoIG1h
a2VzIHBhc3NlcyBhdCBjb21waWxlcnMpIHdyaXR0ZW4gYnkgSmFtZXMgSGFja2VyLgorIyAgCisj
IC0gIDxzaWduYXR1cmUgb2YgVHkgQ29vbj4sIDEgQXByaWwgMTk4OQorIyAtICBUeSBDb29uLCBQ
cmVzaWRlbnQgb2YgVmljZQorIyArICA8c2lnbmF0dXJlIG9mIE1vZSBHaG91bD4sIDEgQXByaWwg
MTk4OQorIyArICBNb2UgR2hvdWwsIFByZXNpZGVudCBvZiBWaWNlCisjICAKKyMgIFRoaXMgR2Vu
ZXJhbCBQdWJsaWMgTGljZW5zZSBkb2VzIG5vdCBwZXJtaXQgaW5jb3Jwb3JhdGluZyB5b3VyIHBy
b2dyYW0gaW50bworIyAgcHJvcHJpZXRhcnkgcHJvZ3JhbXMuICBJZiB5b3VyIHByb2dyYW0gaXMg
YSBzdWJyb3V0aW5lIGxpYnJhcnksIHlvdSBtYXkKKyMgCisjCisKIFNVTU1BUlkgPSAiRG94eWdl
biBpcyB0aGUgZGUgZmFjdG8gc3RhbmRhcmQgdG9vbCBmb3IgZ2VuZXJhdGluZyBkb2N1bWVudGF0
aW9uIGZyb20gYW5ub3RhdGVkIEMrKyBzb3VyY2VzLiIKIEhPTUVQQUdFID0gImh0dHA6Ly93d3cu
ZG94eWdlbi5vcmcvIgogCiBMSUNFTlNFID0gIkdQTC0yLjAtb25seSIKLUxJQ19GSUxFU19DSEtT
VU0gPSAiZmlsZTovL0xJQ0VOU0U7bWQ1PWIyMzRlZTRkNjlmNWZjZTQ0ODZhODBmZGFmNGE0MjYz
IgorTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRTttZDU9NTcwYTliMzc0OWRkMDQ2
M2ExNzc4ODAzYjEyYTZkY2UiCiAKIERFUEVORFMgPSAiYmlzb24tbmF0aXZlIGZsZXgtbmF0aXZl
IgogCkBAIC0xMCw3ICs1Myw3IEBAIFNSQ19VUkkgPSAiXAogICAgIGdpdDovL2dpdGh1Yi5jb20v
ZG94eWdlbi9kb3h5Z2VuLmdpdDticmFuY2g9bWFzdGVyO3Byb3RvY29sPWh0dHBzIFwKICIKIAot
U1JDUkVWID0gIjhlNzYwOTQzZTVkOTU4MWE0NDRjZjMyN2Y0M2EwYjRkMjBkMjk0ODIiCitTUkNS
RVYgPSAiOWQzNGY4YjUzMGExY2U0ZTA0YjY1ZTc4ZWNjMzRiOWRiMTUxMmMzZSIKIAogCiBVUFNU
UkVBTV9DSEVDS19HSVRUQUdSRUdFWCA9ICJSZWxlYXNlXyg/UDxwdmVyPlxkKyhcX1xkKykrKSIK
LS0gCjIuNDcuMQoK

--===============8821124721609497022==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="doxygen-changelog.txt"

<li><b>Release 1.19.0</b>&nbsp;&nbsp; 29-12-2026</li>

--===============8821124721609497022==--
