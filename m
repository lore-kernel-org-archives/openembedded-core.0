Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32522.1796045922516206882
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 05:38:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=uBcWXeCD;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0118C1575
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 05:38:39 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 75EC43F86F
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 05:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796045921; bh=fqqkjJfZdCXDU8cAeApaP/7VwJCHh+Hy6SE+xSM5qhw=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=uBcWXeCDjGlTzRh0MT5EdlGeH5kOQtLkj4ZAgpEjeowDQwnt8jv8nl0MeF4G/hWUh
	 EnlnbwBzaSTKHUai2M+CvPte9DnhvPrQ+fqW92EQ8tJws8s9C29X5eS+/lTU5rcQhn
	 hRsOqchI1MrMWN/LUoPL/TqAHtAANoiXuo9EGLWg=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [RFC PATCH 2/3] classes: add pydeps class
Date: Mon, 30 Nov 2026 13:38:32 +0000
Message-ID: <20261130133833.2868171-3-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130133833.2868171-1-ross.burton@arm.com>
References: <20261130133833.2868171-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 13:38:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251600
Content-Type: text/plain; charset="utf-8"

Following the pattern of the go and rust classes, this examines a source
tree and writes an include file with the build and runtime dependencies.

TODO: also extract license?
---
 meta/classes-recipe/pydeps.bbclass |  8 +++
 meta/files/py-update-requires.py   | 81 ++++++++++++++++++++++++++++++
 2 files changed, 89 insertions(+)
 create mode 100644 meta/classes-recipe/pydeps.bbclass
 create mode 100755 meta/files/py-update-requires.py

diff --git a/meta/classes-recipe/pydeps.bbclass b/meta/classes-recipe/pyd=
eps.bbclass
new file mode 100644
index 00000000000..2f1265de4fb
--- /dev/null
+++ b/meta/classes-recipe/pydeps.bbclass
@@ -0,0 +1,8 @@
+do_update_python_requires() {
+    nativepython3 ${COREBASE}/meta/files/py-update-requires.py ${PEP517_=
SOURCE_PATH} -o ${THISDIR}/${BPN}-python-deps.inc
+}
+addtask do_update_python_requires after do_patch
+do_update_python_requires[depends] =3D "python3-native:do_populate_sysro=
ot python3-build-native:do_populate_sysroot"
+do_update_python_requires[nostamp] =3D "1"
+
+RECIPE_UPGRADE_EXTRA_TASKS +=3D "do_update_python_requires"
diff --git a/meta/files/py-update-requires.py b/meta/files/py-update-requ=
ires.py
new file mode 100755
index 00000000000..f5cbaf89f83
--- /dev/null
+++ b/meta/files/py-update-requires.py
@@ -0,0 +1,81 @@
+#! /usr/bin/env python3
+
+import argparse
+import importlib.metadata
+import pathlib
+import sys
+import tempfile
+
+from build import ProjectBuilder
+from packaging.requirements import Requirement
+from packaging.utils import canonicalize_name
+
+
+def get_build_depends(builder: ProjectBuilder):
+    deps =3D builder.build_system_requires | builder.get_requires_for_bu=
ild("wheel")
+    return [Requirement(dep) for dep in deps]
+
+
+def get_runtime_dependencies(builder, environment=3DNone):
+    with tempfile.TemporaryDirectory() as tmpdir:
+        metadata_dir =3D builder.prepare("wheel", tmpdir)
+        if metadata_dir is None:
+            raise RuntimeError(
+                f"Backend {builder._backend} does not support metadata-o=
nly generation"
+            )
+        metadata =3D importlib.metadata.PathDistribution(
+            pathlib.Path(metadata_dir)
+        ).metadata
+
+    requirements =3D (Requirement(dep) for dep in metadata.get_all("Requ=
ires-Dist", []))
+
+    return [
+        req
+        for req in requirements
+        if req.marker is None or req.marker.evaluate(environment)
+    ]
+
+
+def generate_depends(dependencies, native=3DFalse):
+    names =3D {dep.name for dep in dependencies}
+
+    return [f"pypi-package-{canonicalize_name(dep)}{'-native' if native =
else ''}" for dep in sorted(names)]
+
+
+def main():
+    parser =3D argparse.ArgumentParser()
+    parser.add_argument("package_dir", type=3Dpathlib.Path)
+    parser.add_argument("-o", "--output", required=3DTrue, type=3Dpathli=
b.Path)
+    args =3D parser.parse_args()
+
+    if not args.package_dir.is_dir():
+        print(f"{args.package_dir} is not a directory")
+        return 1
+
+    print(f"Looking at dependencies in {args.package_dir}")
+    builder =3D ProjectBuilder(args.package_dir)
+    print(f"Project uses {builder._backend} as the builder")
+
+    build_deps =3D get_build_depends(builder)
+    runtime_deps =3D get_runtime_dependencies(builder)
+
+    print("Build dependencies")
+    print(" ".join(generate_depends(build_deps)))
+    print("Runtime dependencies")
+    print(" ".join(generate_depends(runtime_deps)))
+
+    with args.output.open("wt") as f:
+        print(
+            f"""# Generated by py-update-requires
+# DO NOT EDIT BY HAND
+
+DEPENDS +=3D "{" ".join(generate_depends(build_deps, native=3DTrue))}"
+
+RDEPENDS:${{PN}} +=3D "{" ".join(generate_depends(runtime_deps))}"
+""",
+            file=3Df,
+        )
+
+
+if __name__ =3D=3D "__main__":
+    sys.exit(main())
--=20
2.43.0

