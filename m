Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3074.1796407252917648447
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=fpcxaFVF;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=AQQURZzC;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a2423756b8-ff6d44c7-0344-4f98-91ab-21b76c4f20a0-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407252;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=1qaKScrncoKEo2T8ZMKbFITJGPG8kAT3m1na2OQ+DMI=;
	b=fpcxaFVF9w2Q/GcbhETKvF/g8NL4oimEpSyvIWKr6BNaNEtyf/po8n03e31Dsqfx
	ztBFFmbA18nYKHP6ONbntPJTUQGUNUOVA2I6+9O76RaLx1CiDMw62HreQxAnI+IxHF0
	CztR/RY9c0ua0laJXvGntvulJA+D6Wn8wvmOZfPI=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407252;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=1qaKScrncoKEo2T8ZMKbFITJGPG8kAT3m1na2OQ+DMI=;
	b=AQQURZzCW5XRE4GklBNAe6/9cQMuSuMd+iw3b9UsA1+prRmrXSIubmI6GUMjlbyr
	5kI51ngJdgIDRdpW6yjQjZYvpeqQQRENbq3H7VxMR6CojLvcm9A6qk/90KHLLwTkcND
	2TdJHz4P3vnOHD6UlX/d2JGmn9eXGTpFn0UPx9nk=
Content-Type: multipart/mixed; boundary="===============3209979097477571808=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ross Burton <ross.burton@arm.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] piglit: upgrading to 21277332cb4f49e21764e3ca661377b16a49bbd5
 SUCCEEDED
Message-ID: <010101a2423756b8-ff6d44c7-0344-4f98-91ab-21b76c4f20a0-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:52 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252074

--===============3209979097477571808==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *piglit* to *21277332cb4f49e21764e3ca661377b16a49bbd5* has Succeeded.

Next steps:
    - apply the patch: git am 0001-piglit-upgrade-to-latest-revision.patch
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
From 8d670156ebf567dbf350decabc8b24633ca2b396 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 16:13:13 +0000
Subject: [PATCH] piglit: upgrade to latest revision

rasterpos: test more vertex shaders linked with a fragment shader
large-tex: fix mismatched formats between the texture and the shader image.
large-tex: Fix incorrect use of GLSL 4.20 on older contexts.
glsl-es-3.10: add cs-ubo-offset-shared-subexpressions
glsl-es-3.10: add cs-ubo-offset-loaded-in-nonuniform-control-flow
glsl-es-3.10: add cs-if-loop-value-after-divergent-exit
util: fix fallback htobe32() byte-swap shifts
ext_image_dma_buf_import/sample_rgb: check for format support
gl-1.0: test edge flags in feedback mode
glsl-es-1.00: add fs-texture-phi-live-source
glsl-es-3.00: add fs-texture-phi-live-source
glsl-es-3.00: add fs-texture-phi-divergent-if
general: add array-element-after-draw
ext_image_dma_buf_import: add a P012 YUV->RGB precision test
ext_image_dma_buf_import: add a P010 YUV->RGB precision test
arb_shader_packing: do not test unorm16 packing with a value right on the border
piglit: fix crash in ext_external_objects when no Vulkan device is found
ext_transform_feedback: add render-to-texture-with-xfb-varyings
ext_framebuffer_multisample: add depth-blit-after-fast-clear
arb_copy_image: test blending on top of a partial copy
arb_clear_texture: test image stores after clearing the texture
Convert other arb_shader_image_load_store tests to support GL3.1.
arb_shader_image_load_store/semantics.c: Drop hard req on cube_map_array.
arb_shader_image_size: Add support for desktop GL3.1.
arb_texture_buffer_object: skip image subtests without compute program
rasterpos: test a vertex shader linked with a fragment shader
Add an AGENTS.md file of piglit norms for agents writing tests.
ci: add macOS build job
pixel-local-storage: modify blend_or_dither to not write first PLS variable
pixel-local-tests: add a sanity check to verify color with blend/dither
pixel-local-tests: fix return from blend_or_dither tests
arb_framebuffer_object: accept GL 3.0 in negative-readpixels-no-rb
arb_copy_buffer: accept GL 3.1 without the extension
arb_texture_buffer_object: accept GL 3.1 in more tests
texelFetch/textureSize: don't require extensions promoted to core
shader_runner: Keep strchr() result const
ext_mesh_shader: add continue-after-resolve
general: add tc-renderpass-info
blit-scaled-linear: increase tolerance error
texturing: fix unused shader sources in texsubimage-row-length-bounds
arb_texture_multisample: accept GL 3.2 in minmax
arb_vertex_program: test an arl-indexed constant between state vars
gl-3.0: test that built-in uniforms follow state changes
gl-1.0: test that lighting follows state changes between draws
egl: add egl-shared-genbuffers-churn
gl-1.5: add gen-buffers-unique
arb_vertex_attrib_64bit: use GLSL 1.40 in overlapping-locations
depth-clear-precision-check: don't shift a 32-bit long by 32
fbo-geneatemipmap-formats: return warn if results don't match
wgl: test that work in a shared context is visible after wglMakeCurrent
ext_transform_feedback: Add primgen clear query test
ext_msrtt2: test drawing after a scissored depth clear
gl-1.0: test line loops that span an immediate mode buffer flush
arb_gpu_shader_fp64: use GLSL 1.40 in non-uniform-control-flow tests
textureGather: accept GL_ARB_texture_swizzle and GL 3.3
textureGather: use GLSL 1.40 in core profile contexts
shader_runner: skip deprecated varying limit query in FC contexts
texturing: test a 3d texture over 1 gb on a gpu with plenty of memory
wgl: test that ChoosePixelFormat for a window picks a window format
glx: test that reading the back buffer after a swap keeps the window
ovr_multiview_multisampled_render_to_texture: add tests
ovr_multiview2: add render and gles compiler tests
ovr_multiview: add api, render, and draw error tests for gl and gles
ext_msrtt2: add conformance tests
ext_msrtt: check clear_color_and_depth's depth by drawing
ext_msrtt: call RenderbufferStorageMultisampleEXT in clear_color_and_depth
ext_msrtt: add conformance tests
ext_msrtt: run clear_color_and_depth
util: add piglit_dispatch_resolve_extension_function
util: look up gles functions in opengl32 on windows
cmake: allow gles tests on windows
glx: test that the main fbconfig types exist
cl: add a test that reads a kernel result back through a map
glx: test flushing the front buffer again after a swap
gl-1.0: test reading the front buffer while drawing the next frame
gl-1.0: test drawing to the front, the back, and both without swapping
arb_framebuffer_object: test reads after a sampled texture is redrawn
ext_msrtt: add a reproducer for mesa#16550
arb_vertex_buffer_object: add a reproducer for mesa#16547
drawoverhead: Add unaligned VBO offset and stride subtests
egl-arb-sync-shared-context: add a write-unflushed mode
arb_sync: add a flush-readback stress test
arb_sync: add a pending-sync mode to old-sync and a sync churn test
arb_sync: add tests that waits do not return before the GPU is done
texturing: add texsubimage-row-length-bounds test
---
 ...o-not-obtain-wayland-scanner-path-fr.patch |  4 +--
 ...ader_runner-Keep-strchr-result-const.patch | 31 -------------------
 ...r.py-modify-_command-and-not-command.patch |  2 +-
 ...-reproducible_mtime-should-be-an-int.patch |  6 +---
 ...proper-WAYLAND_INCLUDE_DIRS-variable.patch |  4 +--
 ...t-shader.c-do-not-hardcode-build-pat.patch |  2 +-
 meta/recipes-graphics/piglit/piglit_git.bb    |  3 +-
 7 files changed, 8 insertions(+), 44 deletions(-)
 delete mode 100644 meta/recipes-graphics/piglit/piglit/0001-shader_runner-Keep-strchr-result-const.patch

diff --git a/meta/recipes-graphics/piglit/piglit/0001-CMakeLists.txt-do-not-obtain-wayland-scanner-path-fr.patch b/meta/recipes-graphics/piglit/piglit/0001-CMakeLists.txt-do-not-obtain-wayland-scanner-path-fr.patch
index 333e5a28c3..a8b869c72d 100644
--- a/meta/recipes-graphics/piglit/piglit/0001-CMakeLists.txt-do-not-obtain-wayland-scanner-path-fr.patch
+++ b/meta/recipes-graphics/piglit/piglit/0001-CMakeLists.txt-do-not-obtain-wayland-scanner-path-fr.patch
@@ -1,4 +1,4 @@
-From 45bd75328057b19286e21066a69a046cccb6af2a Mon Sep 17 00:00:00 2001
+From 85ff4fef07a2012fff866b98af96ed156ab10157 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex@linutronix.de>
 Date: Fri, 23 Aug 2024 15:29:45 +0200
 Subject: [PATCH] CMakeLists.txt: do not obtain wayland-scanner path from
@@ -17,7 +17,7 @@ Signed-off-by: Alexander Kanavin <alex@linutronix.de>
  1 file changed, 1 insertion(+), 5 deletions(-)
 
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 9115d3c79..93c6fd44c 100644
+index ee5498105..5229e00e1 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
 @@ -211,11 +211,7 @@ if(PIGLIT_USE_WAYLAND)
diff --git a/meta/recipes-graphics/piglit/piglit/0001-shader_runner-Keep-strchr-result-const.patch b/meta/recipes-graphics/piglit/piglit/0001-shader_runner-Keep-strchr-result-const.patch
deleted file mode 100644
index 3e1a579691..0000000000
--- a/meta/recipes-graphics/piglit/piglit/0001-shader_runner-Keep-strchr-result-const.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Sat, 24 Oct 2026 10:00:00 -0700
-Subject: [PATCH] shader_runner: Keep strchr() result const
-
-The include path parsing walks a const char cursor and stores the
-result of strchr() in a plain char pointer. Since glibc 2.43, strchr()
-preserves the const qualifier of its argument when C23 features are
-enabled, which _GNU_SOURCE does, so clang fails the build:
-
-  tests/shaders/shader_runner.c:1665:10: error: initializing 'char *' with an expression of type 'const char *' discards qualifiers [-Werror,-Wincompatible-pointer-types-discards-qualifiers]
-
-line_end is only read, so declare it const.
-
-Upstream-Status: Submitted [https://gitlab.freedesktop.org/mesa/piglit/-/merge_requests/1281]
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- tests/shaders/shader_runner.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/tests/shaders/shader_runner.c b/tests/shaders/shader_runner.c
---- a/tests/shaders/shader_runner.c
-+++ b/tests/shaders/shader_runner.c
-@@ -1662,7 +1662,7 @@ leave_state(enum states state, const char *line, const char *script_name)
- 
- 		cursor = shader_string;
- 		for (unsigned i = 0; i < num_shader_include_paths; i++) {
--			char *line_end = strchr(cursor, '\n');
-+			const char *line_end = strchr(cursor, '\n');
- 			unsigned path_len = line_end - cursor - 1;
- 			char *path = malloc(path_len + 1);
- 			path[path_len] = '\0';
diff --git a/meta/recipes-graphics/piglit/piglit/0001-tests-no_error.py-modify-_command-and-not-command.patch b/meta/recipes-graphics/piglit/piglit/0001-tests-no_error.py-modify-_command-and-not-command.patch
index 51f9d89d53..9d9084da3c 100644
--- a/meta/recipes-graphics/piglit/piglit/0001-tests-no_error.py-modify-_command-and-not-command.patch
+++ b/meta/recipes-graphics/piglit/piglit/0001-tests-no_error.py-modify-_command-and-not-command.patch
@@ -1,4 +1,4 @@
-From d6584a39cf47759007dfd58235bc488871104946 Mon Sep 17 00:00:00 2001
+From 60074e6dd4a17d6de29253160b158268923589aa Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex@linutronix.de>
 Date: Thu, 22 May 2025 17:34:15 +0200
 Subject: [PATCH] tests/no_error.py: modify _command and not command
diff --git a/meta/recipes-graphics/piglit/piglit/0001-tests-serializer-reproducible_mtime-should-be-an-int.patch b/meta/recipes-graphics/piglit/piglit/0001-tests-serializer-reproducible_mtime-should-be-an-int.patch
index 4578c296b0..2594f4545f 100644
--- a/meta/recipes-graphics/piglit/piglit/0001-tests-serializer-reproducible_mtime-should-be-an-int.patch
+++ b/meta/recipes-graphics/piglit/piglit/0001-tests-serializer-reproducible_mtime-should-be-an-int.patch
@@ -1,8 +1,7 @@
-From 58a5bea55a5f7972462124e7a8f1b1971ad5483d Mon Sep 17 00:00:00 2001
+From 632210d1ee9bfe6fb784cbf449015361e94f1e63 Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@arm.com>
 Date: Thu, 22 Oct 2026 14:09:08 +0100
 Subject: [PATCH] tests/serializer: reproducible_mtime should be an int
-X-ARM-No-Footer: NoDisclaimer
 
 The mtime argument is an integer not a string, so parse it with int().
 
@@ -28,6 +27,3 @@ index 5ee9a1578..f7fdadf43 100644
      with gzip.GzipFile(outfile, 'wb', mtime=reproducible_mtime) as f:
          tree.write(f, encoding='utf-8', xml_declaration=True)
  
--- 
-2.43.0
-
diff --git a/meta/recipes-graphics/piglit/piglit/0002-cmake-use-proper-WAYLAND_INCLUDE_DIRS-variable.patch b/meta/recipes-graphics/piglit/piglit/0002-cmake-use-proper-WAYLAND_INCLUDE_DIRS-variable.patch
index 9a25185651..a721e93f26 100644
--- a/meta/recipes-graphics/piglit/piglit/0002-cmake-use-proper-WAYLAND_INCLUDE_DIRS-variable.patch
+++ b/meta/recipes-graphics/piglit/piglit/0002-cmake-use-proper-WAYLAND_INCLUDE_DIRS-variable.patch
@@ -1,4 +1,4 @@
-From 1a65f18c336ca13fcbf8e7a179375a9447a95285 Mon Sep 17 00:00:00 2001
+From 16ea9a0f640cb948de5e402720dda6b3f901f5c2 Mon Sep 17 00:00:00 2001
 From: Pascal Bach <pascal.bach@siemens.com>
 Date: Thu, 4 Oct 2018 14:43:17 +0200
 Subject: [PATCH] cmake: use proper WAYLAND_INCLUDE_DIRS variable
@@ -15,7 +15,7 @@ Upstream-Status: Submitted [piglit@lists.freedesktop.org]
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/tests/util/CMakeLists.txt b/tests/util/CMakeLists.txt
-index f9bfec555..07b821375 100644
+index 31b16978c..a5549140b 100644
 --- a/tests/util/CMakeLists.txt
 +++ b/tests/util/CMakeLists.txt
 @@ -97,7 +97,7 @@ if(PIGLIT_USE_WAFFLE)
diff --git a/meta/recipes-graphics/piglit/piglit/0003-tests-util-piglit-shader.c-do-not-hardcode-build-pat.patch b/meta/recipes-graphics/piglit/piglit/0003-tests-util-piglit-shader.c-do-not-hardcode-build-pat.patch
index e469a09a3d..96080c782c 100644
--- a/meta/recipes-graphics/piglit/piglit/0003-tests-util-piglit-shader.c-do-not-hardcode-build-pat.patch
+++ b/meta/recipes-graphics/piglit/piglit/0003-tests-util-piglit-shader.c-do-not-hardcode-build-pat.patch
@@ -1,4 +1,4 @@
-From ebca1b952f830dcd7cb57a3f90a9cb1ccd65a63e Mon Sep 17 00:00:00 2001
+From 63394f2832e57c6d2edadf64ada8275823376c79 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Tue, 10 Nov 2020 17:13:50 +0000
 Subject: [PATCH] tests/util/piglit-shader.c: do not hardcode build path into
diff --git a/meta/recipes-graphics/piglit/piglit_git.bb b/meta/recipes-graphics/piglit/piglit_git.bb
index 7c6a0b4d45..539eb7b5a9 100644
--- a/meta/recipes-graphics/piglit/piglit_git.bb
+++ b/meta/recipes-graphics/piglit/piglit_git.bb
@@ -12,11 +12,10 @@ SRC_URI = "git://gitlab.freedesktop.org/mesa/piglit.git;protocol=https;branch=ma
            file://0001-CMakeLists.txt-do-not-obtain-wayland-scanner-path-fr.patch \
            file://0001-tests-no_error.py-modify-_command-and-not-command.patch \
            file://0001-tests-serializer-reproducible_mtime-should-be-an-int.patch \
-           file://0001-shader_runner-Keep-strchr-result-const.patch \
            "
 UPSTREAM_CHECK_COMMITS = "1"
 
-SRCREV = "f73c2b554e565d6ee3fa2a331c60236141a73768"
+SRCREV = "21277332cb4f49e21764e3ca661377b16a49bbd5"
 # (when PV goes above 1.0 remove the trailing r)
 PV = "1.0+gitr"
 
-- 
2.47.1


--===============3209979097477571808==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemux86-64.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2021 targets, 42 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "x86_64-poky-linux"
MACHINE              = "qemux86-64"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-bfdb75058c1eecce00e1f3c3b6fea27d42f116d5"
TUNE_FEATURES        = "m64 x86-64-v3"
meta                 = "tmp-auh-upgrades:bfdb75058c1eecce00e1f3c3b6fea27d42f116d5"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 198 Local 184 Mirrors 0 Missed 14 Current 1095 (92% match, 98% complete)
done.
Removing 12 stale sstate objects for arch x86-64-v3...done.
Removing 1 stale sstate objects for arch qemux86_64...done.
NOTE: Executing Tasks
NOTE: Setscene tasks completed
NOTE: Running task 2518 of 3107 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_recipe_qa)
NOTE: recipe piglit-1.0+gitr-r0: task do_recipe_qa: Started
NOTE: Running task 3054 of 3107 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_create_recipe_spdx)
NOTE: recipe piglit-1.0+gitr-r0: task do_create_recipe_spdx: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_recipe_qa: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_recipe_qa unihash changed to ed2e842286e49bda5e7bdb7e065e0d454c8205d0171a9ca2466089895526f63c
NOTE: Setscene tasks completed
NOTE: Running task 3088 of 3107 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_fetch)
NOTE: recipe piglit-1.0+gitr-r0: task do_fetch: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe piglit-1.0+gitr-r0: task do_fetch: Succeeded
NOTE: Running task 3089 of 3107 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_unpack)
NOTE: Running task 3090 of 3107 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_prepare_recipe_sysroot)
NOTE: recipe piglit-1.0+gitr-r0: task do_unpack: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe piglit-1.0+gitr-r0: task do_unpack: Succeeded
NOTE: Running task 3091 of 3107 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_patch)
NOTE: recipe piglit-1.0+gitr-r0: task do_patch: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_patch: Succeeded
NOTE: Running task 3092 of 3107 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_deploy_source_date_epoch)
NOTE: Running task 3093 of 3107 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_generate_toolchain_file)
NOTE: Running task 3094 of 3107 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_populate_lic)
NOTE: recipe piglit-1.0+gitr-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_generate_toolchain_file: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_populate_lic: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_generate_toolchain_file: Succeeded
NOTE: recipe piglit-1.0+gitr-r0: task do_populate_lic: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_populate_lic unihash changed to f69651fb7b6a8b0f354cb0f4b252c99239c32a6fb84498a8a51ce367653b8d73
NOTE: recipe piglit-1.0+gitr-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Running task 3095 of 3107 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_configure)
NOTE: recipe piglit-1.0+gitr-r0: task do_configure: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_configure: Succeeded
NOTE: Running task 3096 of 3107 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_compile)
NOTE: recipe piglit-1.0+gitr-r0: task do_compile: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_compile: Succeeded
NOTE: Running task 3097 of 3107 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_install)
NOTE: recipe piglit-1.0+gitr-r0: task do_install: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_install: Succeeded
NOTE: Running task 3098 of 3107 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_package)
NOTE: Running task 3099 of 3107 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_populate_sysroot)
NOTE: recipe piglit-1.0+gitr-r0: task do_package: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_populate_sysroot: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_populate_sysroot unihash changed to fbec44753aad12f89943e52ab7105e83137acd5676ef6e0071b45dd79db732a9
NOTE: Setscene tasks completed
NOTE: recipe piglit-1.0+gitr-r0: task do_package: Succeeded
NOTE: Running task 3100 of 3107 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_packagedata)
NOTE: recipe piglit-1.0+gitr-r0: task do_packagedata: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_packagedata: Failed
NOTE: Tasks Summary: Attempted 3100 tasks of which 3085 didn't need to be rerun and 1 failed.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds
NOTE: The errors for this build are stored in /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261204160046.txt
You can send the errors to a reports server by running:
  send-error-report /srv/pokybuild/yocto-worker/auh/build/build/tmp/log/error-report/error_report_20261204160046.txt [-s server]
NOTE: The contents of these logs will be posted in public if you use the above command with the default server. Please ensure you remove any identifying or proprietary information when prompted before sending.

Summary: 1 task failed:
  /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_packagedata
    log: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/piglit/1.0+gitr/temp/log.do_packagedata.369748
Summary: There were 9 ERROR messages, returning a non-zero exit code.
ERROR: piglit-1.0+gitr-r0 do_packagedata: QA Issue: Package version for package piglit-src went backwards which would break package feeds (from 0:1.0+gitr0+f73c2b554e-r0 to 0:1.0+gitr0+21277332cb-r0) [version-going-backwards]
ERROR: piglit-1.0+gitr-r0 do_packagedata: QA Issue: Package version for package piglit-dbg went backwards which would break package feeds (from 0:1.0+gitr0+f73c2b554e-r0 to 0:1.0+gitr0+21277332cb-r0) [version-going-backwards]
ERROR: piglit-1.0+gitr-r0 do_packagedata: QA Issue: Package version for package piglit-staticdev went backwards which would break package feeds (from 0:1.0+gitr0+f73c2b554e-r0 to 0:1.0+gitr0+21277332cb-r0) [version-going-backwards]
ERROR: piglit-1.0+gitr-r0 do_packagedata: QA Issue: Package version for package piglit-dev went backwards which would break package feeds (from 0:1.0+gitr0+f73c2b554e-r0 to 0:1.0+gitr0+21277332cb-r0) [version-going-backwards]
ERROR: piglit-1.0+gitr-r0 do_packagedata: QA Issue: Package version for package piglit-doc went backwards which would break package feeds (from 0:1.0+gitr0+f73c2b554e-r0 to 0:1.0+gitr0+21277332cb-r0) [version-going-backwards]
ERROR: piglit-1.0+gitr-r0 do_packagedata: QA Issue: Package version for package piglit-locale went backwards which would break package feeds (from 0:1.0+gitr0+f73c2b554e-r0 to 0:1.0+gitr0+21277332cb-r0) [version-going-backwards]
ERROR: piglit-1.0+gitr-r0 do_packagedata: QA Issue: Package version for package piglit-bash-completion went backwards which would break package feeds (from 0:1.0+gitr0+f73c2b554e-r0 to 0:1.0+gitr0+21277332cb-r0) [version-going-backwards]
ERROR: piglit-1.0+gitr-r0 do_packagedata: QA Issue: Package version for package piglit went backwards which would break package feeds (from 0:1.0+gitr0+f73c2b554e-r0 to 0:1.0+gitr0+21277332cb-r0) [version-going-backwards]
ERROR: piglit-1.0+gitr-r0 do_packagedata: Fatal QA errors were found, failing task.
ERROR: Logfile of failure stored in: /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/x86-64-v3-poky-linux/piglit/1.0+gitr/temp/log.do_packagedata.369748
ERROR: Task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_packagedata) failed with exit code '1'

--===============3209979097477571808==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="piglit-changelog.txt"

rasterpos: test more vertex shaders linked with a fragment shader
large-tex: fix mismatched formats between the texture and the shader image.
large-tex: Fix incorrect use of GLSL 4.20 on older contexts.
glsl-es-3.10: add cs-ubo-offset-shared-subexpressions
glsl-es-3.10: add cs-ubo-offset-loaded-in-nonuniform-control-flow
glsl-es-3.10: add cs-if-loop-value-after-divergent-exit
util: fix fallback htobe32() byte-swap shifts
ext_image_dma_buf_import/sample_rgb: check for format support
gl-1.0: test edge flags in feedback mode
glsl-es-1.00: add fs-texture-phi-live-source
glsl-es-3.00: add fs-texture-phi-live-source
glsl-es-3.00: add fs-texture-phi-divergent-if
general: add array-element-after-draw
ext_image_dma_buf_import: add a P012 YUV->RGB precision test
ext_image_dma_buf_import: add a P010 YUV->RGB precision test
arb_shader_packing: do not test unorm16 packing with a value right on the border
piglit: fix crash in ext_external_objects when no Vulkan device is found
ext_transform_feedback: add render-to-texture-with-xfb-varyings
ext_framebuffer_multisample: add depth-blit-after-fast-clear
arb_copy_image: test blending on top of a partial copy
arb_clear_texture: test image stores after clearing the texture
Convert other arb_shader_image_load_store tests to support GL3.1.
arb_shader_image_load_store/semantics.c: Drop hard req on cube_map_array.
arb_shader_image_size: Add support for desktop GL3.1.
arb_texture_buffer_object: skip image subtests without compute program
rasterpos: test a vertex shader linked with a fragment shader
Add an AGENTS.md file of piglit norms for agents writing tests.
ci: add macOS build job
pixel-local-storage: modify blend_or_dither to not write first PLS variable
pixel-local-tests: add a sanity check to verify color with blend/dither
pixel-local-tests: fix return from blend_or_dither tests
arb_framebuffer_object: accept GL 3.0 in negative-readpixels-no-rb
arb_copy_buffer: accept GL 3.1 without the extension
arb_texture_buffer_object: accept GL 3.1 in more tests
texelFetch/textureSize: don't require extensions promoted to core
shader_runner: Keep strchr() result const
ext_mesh_shader: add continue-after-resolve
general: add tc-renderpass-info
blit-scaled-linear: increase tolerance error
texturing: fix unused shader sources in texsubimage-row-length-bounds
arb_texture_multisample: accept GL 3.2 in minmax
arb_vertex_program: test an arl-indexed constant between state vars
gl-3.0: test that built-in uniforms follow state changes
gl-1.0: test that lighting follows state changes between draws
egl: add egl-shared-genbuffers-churn
gl-1.5: add gen-buffers-unique
arb_vertex_attrib_64bit: use GLSL 1.40 in overlapping-locations
depth-clear-precision-check: don't shift a 32-bit long by 32
fbo-geneatemipmap-formats: return warn if results don't match
wgl: test that work in a shared context is visible after wglMakeCurrent
ext_transform_feedback: Add primgen clear query test
ext_msrtt2: test drawing after a scissored depth clear
gl-1.0: test line loops that span an immediate mode buffer flush
arb_gpu_shader_fp64: use GLSL 1.40 in non-uniform-control-flow tests
textureGather: accept GL_ARB_texture_swizzle and GL 3.3
textureGather: use GLSL 1.40 in core profile contexts
shader_runner: skip deprecated varying limit query in FC contexts
texturing: test a 3d texture over 1 gb on a gpu with plenty of memory
wgl: test that ChoosePixelFormat for a window picks a window format
glx: test that reading the back buffer after a swap keeps the window
ovr_multiview_multisampled_render_to_texture: add tests
ovr_multiview2: add render and gles compiler tests
ovr_multiview: add api, render, and draw error tests for gl and gles
ext_msrtt2: add conformance tests
ext_msrtt: check clear_color_and_depth's depth by drawing
ext_msrtt: call RenderbufferStorageMultisampleEXT in clear_color_and_depth
ext_msrtt: add conformance tests
ext_msrtt: run clear_color_and_depth
util: add piglit_dispatch_resolve_extension_function
util: look up gles functions in opengl32 on windows
cmake: allow gles tests on windows
glx: test that the main fbconfig types exist
cl: add a test that reads a kernel result back through a map
glx: test flushing the front buffer again after a swap
gl-1.0: test reading the front buffer while drawing the next frame
gl-1.0: test drawing to the front, the back, and both without swapping
arb_framebuffer_object: test reads after a sampled texture is redrawn
ext_msrtt: add a reproducer for mesa#16550
arb_vertex_buffer_object: add a reproducer for mesa#16547
drawoverhead: Add unaligned VBO offset and stride subtests
egl-arb-sync-shared-context: add a write-unflushed mode
arb_sync: add a flush-readback stress test
arb_sync: add a pending-sync mode to old-sync and a sync churn test
arb_sync: add tests that waits do not return before the GPU is done
texturing: add texsubimage-row-length-bounds test

--===============3209979097477571808==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-piglit-upgrade-to-latest-revision.patch"

RnJvbSA4ZDY3MDE1NmViZjU2N2RiZjM1MGRlY2FiYzhiMjQ2MzNjYTJiMzk2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNjoxMzoxMyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHBp
Z2xpdDogdXBncmFkZSB0byBsYXRlc3QgcmV2aXNpb24KCnJhc3RlcnBvczogdGVzdCBtb3JlIHZl
cnRleCBzaGFkZXJzIGxpbmtlZCB3aXRoIGEgZnJhZ21lbnQgc2hhZGVyCmxhcmdlLXRleDogZml4
IG1pc21hdGNoZWQgZm9ybWF0cyBiZXR3ZWVuIHRoZSB0ZXh0dXJlIGFuZCB0aGUgc2hhZGVyIGlt
YWdlLgpsYXJnZS10ZXg6IEZpeCBpbmNvcnJlY3QgdXNlIG9mIEdMU0wgNC4yMCBvbiBvbGRlciBj
b250ZXh0cy4KZ2xzbC1lcy0zLjEwOiBhZGQgY3MtdWJvLW9mZnNldC1zaGFyZWQtc3ViZXhwcmVz
c2lvbnMKZ2xzbC1lcy0zLjEwOiBhZGQgY3MtdWJvLW9mZnNldC1sb2FkZWQtaW4tbm9udW5pZm9y
bS1jb250cm9sLWZsb3cKZ2xzbC1lcy0zLjEwOiBhZGQgY3MtaWYtbG9vcC12YWx1ZS1hZnRlci1k
aXZlcmdlbnQtZXhpdAp1dGlsOiBmaXggZmFsbGJhY2sgaHRvYmUzMigpIGJ5dGUtc3dhcCBzaGlm
dHMKZXh0X2ltYWdlX2RtYV9idWZfaW1wb3J0L3NhbXBsZV9yZ2I6IGNoZWNrIGZvciBmb3JtYXQg
c3VwcG9ydApnbC0xLjA6IHRlc3QgZWRnZSBmbGFncyBpbiBmZWVkYmFjayBtb2RlCmdsc2wtZXMt
MS4wMDogYWRkIGZzLXRleHR1cmUtcGhpLWxpdmUtc291cmNlCmdsc2wtZXMtMy4wMDogYWRkIGZz
LXRleHR1cmUtcGhpLWxpdmUtc291cmNlCmdsc2wtZXMtMy4wMDogYWRkIGZzLXRleHR1cmUtcGhp
LWRpdmVyZ2VudC1pZgpnZW5lcmFsOiBhZGQgYXJyYXktZWxlbWVudC1hZnRlci1kcmF3CmV4dF9p
bWFnZV9kbWFfYnVmX2ltcG9ydDogYWRkIGEgUDAxMiBZVVYtPlJHQiBwcmVjaXNpb24gdGVzdApl
eHRfaW1hZ2VfZG1hX2J1Zl9pbXBvcnQ6IGFkZCBhIFAwMTAgWVVWLT5SR0IgcHJlY2lzaW9uIHRl
c3QKYXJiX3NoYWRlcl9wYWNraW5nOiBkbyBub3QgdGVzdCB1bm9ybTE2IHBhY2tpbmcgd2l0aCBh
IHZhbHVlIHJpZ2h0IG9uIHRoZSBib3JkZXIKcGlnbGl0OiBmaXggY3Jhc2ggaW4gZXh0X2V4dGVy
bmFsX29iamVjdHMgd2hlbiBubyBWdWxrYW4gZGV2aWNlIGlzIGZvdW5kCmV4dF90cmFuc2Zvcm1f
ZmVlZGJhY2s6IGFkZCByZW5kZXItdG8tdGV4dHVyZS13aXRoLXhmYi12YXJ5aW5ncwpleHRfZnJh
bWVidWZmZXJfbXVsdGlzYW1wbGU6IGFkZCBkZXB0aC1ibGl0LWFmdGVyLWZhc3QtY2xlYXIKYXJi
X2NvcHlfaW1hZ2U6IHRlc3QgYmxlbmRpbmcgb24gdG9wIG9mIGEgcGFydGlhbCBjb3B5CmFyYl9j
bGVhcl90ZXh0dXJlOiB0ZXN0IGltYWdlIHN0b3JlcyBhZnRlciBjbGVhcmluZyB0aGUgdGV4dHVy
ZQpDb252ZXJ0IG90aGVyIGFyYl9zaGFkZXJfaW1hZ2VfbG9hZF9zdG9yZSB0ZXN0cyB0byBzdXBw
b3J0IEdMMy4xLgphcmJfc2hhZGVyX2ltYWdlX2xvYWRfc3RvcmUvc2VtYW50aWNzLmM6IERyb3Ag
aGFyZCByZXEgb24gY3ViZV9tYXBfYXJyYXkuCmFyYl9zaGFkZXJfaW1hZ2Vfc2l6ZTogQWRkIHN1
cHBvcnQgZm9yIGRlc2t0b3AgR0wzLjEuCmFyYl90ZXh0dXJlX2J1ZmZlcl9vYmplY3Q6IHNraXAg
aW1hZ2Ugc3VidGVzdHMgd2l0aG91dCBjb21wdXRlIHByb2dyYW0KcmFzdGVycG9zOiB0ZXN0IGEg
dmVydGV4IHNoYWRlciBsaW5rZWQgd2l0aCBhIGZyYWdtZW50IHNoYWRlcgpBZGQgYW4gQUdFTlRT
Lm1kIGZpbGUgb2YgcGlnbGl0IG5vcm1zIGZvciBhZ2VudHMgd3JpdGluZyB0ZXN0cy4KY2k6IGFk
ZCBtYWNPUyBidWlsZCBqb2IKcGl4ZWwtbG9jYWwtc3RvcmFnZTogbW9kaWZ5IGJsZW5kX29yX2Rp
dGhlciB0byBub3Qgd3JpdGUgZmlyc3QgUExTIHZhcmlhYmxlCnBpeGVsLWxvY2FsLXRlc3RzOiBh
ZGQgYSBzYW5pdHkgY2hlY2sgdG8gdmVyaWZ5IGNvbG9yIHdpdGggYmxlbmQvZGl0aGVyCnBpeGVs
LWxvY2FsLXRlc3RzOiBmaXggcmV0dXJuIGZyb20gYmxlbmRfb3JfZGl0aGVyIHRlc3RzCmFyYl9m
cmFtZWJ1ZmZlcl9vYmplY3Q6IGFjY2VwdCBHTCAzLjAgaW4gbmVnYXRpdmUtcmVhZHBpeGVscy1u
by1yYgphcmJfY29weV9idWZmZXI6IGFjY2VwdCBHTCAzLjEgd2l0aG91dCB0aGUgZXh0ZW5zaW9u
CmFyYl90ZXh0dXJlX2J1ZmZlcl9vYmplY3Q6IGFjY2VwdCBHTCAzLjEgaW4gbW9yZSB0ZXN0cwp0
ZXhlbEZldGNoL3RleHR1cmVTaXplOiBkb24ndCByZXF1aXJlIGV4dGVuc2lvbnMgcHJvbW90ZWQg
dG8gY29yZQpzaGFkZXJfcnVubmVyOiBLZWVwIHN0cmNocigpIHJlc3VsdCBjb25zdApleHRfbWVz
aF9zaGFkZXI6IGFkZCBjb250aW51ZS1hZnRlci1yZXNvbHZlCmdlbmVyYWw6IGFkZCB0Yy1yZW5k
ZXJwYXNzLWluZm8KYmxpdC1zY2FsZWQtbGluZWFyOiBpbmNyZWFzZSB0b2xlcmFuY2UgZXJyb3IK
dGV4dHVyaW5nOiBmaXggdW51c2VkIHNoYWRlciBzb3VyY2VzIGluIHRleHN1YmltYWdlLXJvdy1s
ZW5ndGgtYm91bmRzCmFyYl90ZXh0dXJlX211bHRpc2FtcGxlOiBhY2NlcHQgR0wgMy4yIGluIG1p
bm1heAphcmJfdmVydGV4X3Byb2dyYW06IHRlc3QgYW4gYXJsLWluZGV4ZWQgY29uc3RhbnQgYmV0
d2VlbiBzdGF0ZSB2YXJzCmdsLTMuMDogdGVzdCB0aGF0IGJ1aWx0LWluIHVuaWZvcm1zIGZvbGxv
dyBzdGF0ZSBjaGFuZ2VzCmdsLTEuMDogdGVzdCB0aGF0IGxpZ2h0aW5nIGZvbGxvd3Mgc3RhdGUg
Y2hhbmdlcyBiZXR3ZWVuIGRyYXdzCmVnbDogYWRkIGVnbC1zaGFyZWQtZ2VuYnVmZmVycy1jaHVy
bgpnbC0xLjU6IGFkZCBnZW4tYnVmZmVycy11bmlxdWUKYXJiX3ZlcnRleF9hdHRyaWJfNjRiaXQ6
IHVzZSBHTFNMIDEuNDAgaW4gb3ZlcmxhcHBpbmctbG9jYXRpb25zCmRlcHRoLWNsZWFyLXByZWNp
c2lvbi1jaGVjazogZG9uJ3Qgc2hpZnQgYSAzMi1iaXQgbG9uZyBieSAzMgpmYm8tZ2VuZWF0ZW1p
cG1hcC1mb3JtYXRzOiByZXR1cm4gd2FybiBpZiByZXN1bHRzIGRvbid0IG1hdGNoCndnbDogdGVz
dCB0aGF0IHdvcmsgaW4gYSBzaGFyZWQgY29udGV4dCBpcyB2aXNpYmxlIGFmdGVyIHdnbE1ha2VD
dXJyZW50CmV4dF90cmFuc2Zvcm1fZmVlZGJhY2s6IEFkZCBwcmltZ2VuIGNsZWFyIHF1ZXJ5IHRl
c3QKZXh0X21zcnR0MjogdGVzdCBkcmF3aW5nIGFmdGVyIGEgc2Npc3NvcmVkIGRlcHRoIGNsZWFy
CmdsLTEuMDogdGVzdCBsaW5lIGxvb3BzIHRoYXQgc3BhbiBhbiBpbW1lZGlhdGUgbW9kZSBidWZm
ZXIgZmx1c2gKYXJiX2dwdV9zaGFkZXJfZnA2NDogdXNlIEdMU0wgMS40MCBpbiBub24tdW5pZm9y
bS1jb250cm9sLWZsb3cgdGVzdHMKdGV4dHVyZUdhdGhlcjogYWNjZXB0IEdMX0FSQl90ZXh0dXJl
X3N3aXp6bGUgYW5kIEdMIDMuMwp0ZXh0dXJlR2F0aGVyOiB1c2UgR0xTTCAxLjQwIGluIGNvcmUg
cHJvZmlsZSBjb250ZXh0cwpzaGFkZXJfcnVubmVyOiBza2lwIGRlcHJlY2F0ZWQgdmFyeWluZyBs
aW1pdCBxdWVyeSBpbiBGQyBjb250ZXh0cwp0ZXh0dXJpbmc6IHRlc3QgYSAzZCB0ZXh0dXJlIG92
ZXIgMSBnYiBvbiBhIGdwdSB3aXRoIHBsZW50eSBvZiBtZW1vcnkKd2dsOiB0ZXN0IHRoYXQgQ2hv
b3NlUGl4ZWxGb3JtYXQgZm9yIGEgd2luZG93IHBpY2tzIGEgd2luZG93IGZvcm1hdApnbHg6IHRl
c3QgdGhhdCByZWFkaW5nIHRoZSBiYWNrIGJ1ZmZlciBhZnRlciBhIHN3YXAga2VlcHMgdGhlIHdp
bmRvdwpvdnJfbXVsdGl2aWV3X211bHRpc2FtcGxlZF9yZW5kZXJfdG9fdGV4dHVyZTogYWRkIHRl
c3RzCm92cl9tdWx0aXZpZXcyOiBhZGQgcmVuZGVyIGFuZCBnbGVzIGNvbXBpbGVyIHRlc3RzCm92
cl9tdWx0aXZpZXc6IGFkZCBhcGksIHJlbmRlciwgYW5kIGRyYXcgZXJyb3IgdGVzdHMgZm9yIGds
IGFuZCBnbGVzCmV4dF9tc3J0dDI6IGFkZCBjb25mb3JtYW5jZSB0ZXN0cwpleHRfbXNydHQ6IGNo
ZWNrIGNsZWFyX2NvbG9yX2FuZF9kZXB0aCdzIGRlcHRoIGJ5IGRyYXdpbmcKZXh0X21zcnR0OiBj
YWxsIFJlbmRlcmJ1ZmZlclN0b3JhZ2VNdWx0aXNhbXBsZUVYVCBpbiBjbGVhcl9jb2xvcl9hbmRf
ZGVwdGgKZXh0X21zcnR0OiBhZGQgY29uZm9ybWFuY2UgdGVzdHMKZXh0X21zcnR0OiBydW4gY2xl
YXJfY29sb3JfYW5kX2RlcHRoCnV0aWw6IGFkZCBwaWdsaXRfZGlzcGF0Y2hfcmVzb2x2ZV9leHRl
bnNpb25fZnVuY3Rpb24KdXRpbDogbG9vayB1cCBnbGVzIGZ1bmN0aW9ucyBpbiBvcGVuZ2wzMiBv
biB3aW5kb3dzCmNtYWtlOiBhbGxvdyBnbGVzIHRlc3RzIG9uIHdpbmRvd3MKZ2x4OiB0ZXN0IHRo
YXQgdGhlIG1haW4gZmJjb25maWcgdHlwZXMgZXhpc3QKY2w6IGFkZCBhIHRlc3QgdGhhdCByZWFk
cyBhIGtlcm5lbCByZXN1bHQgYmFjayB0aHJvdWdoIGEgbWFwCmdseDogdGVzdCBmbHVzaGluZyB0
aGUgZnJvbnQgYnVmZmVyIGFnYWluIGFmdGVyIGEgc3dhcApnbC0xLjA6IHRlc3QgcmVhZGluZyB0
aGUgZnJvbnQgYnVmZmVyIHdoaWxlIGRyYXdpbmcgdGhlIG5leHQgZnJhbWUKZ2wtMS4wOiB0ZXN0
IGRyYXdpbmcgdG8gdGhlIGZyb250LCB0aGUgYmFjaywgYW5kIGJvdGggd2l0aG91dCBzd2FwcGlu
ZwphcmJfZnJhbWVidWZmZXJfb2JqZWN0OiB0ZXN0IHJlYWRzIGFmdGVyIGEgc2FtcGxlZCB0ZXh0
dXJlIGlzIHJlZHJhd24KZXh0X21zcnR0OiBhZGQgYSByZXByb2R1Y2VyIGZvciBtZXNhIzE2NTUw
CmFyYl92ZXJ0ZXhfYnVmZmVyX29iamVjdDogYWRkIGEgcmVwcm9kdWNlciBmb3IgbWVzYSMxNjU0
NwpkcmF3b3ZlcmhlYWQ6IEFkZCB1bmFsaWduZWQgVkJPIG9mZnNldCBhbmQgc3RyaWRlIHN1YnRl
c3RzCmVnbC1hcmItc3luYy1zaGFyZWQtY29udGV4dDogYWRkIGEgd3JpdGUtdW5mbHVzaGVkIG1v
ZGUKYXJiX3N5bmM6IGFkZCBhIGZsdXNoLXJlYWRiYWNrIHN0cmVzcyB0ZXN0CmFyYl9zeW5jOiBh
ZGQgYSBwZW5kaW5nLXN5bmMgbW9kZSB0byBvbGQtc3luYyBhbmQgYSBzeW5jIGNodXJuIHRlc3QK
YXJiX3N5bmM6IGFkZCB0ZXN0cyB0aGF0IHdhaXRzIGRvIG5vdCByZXR1cm4gYmVmb3JlIHRoZSBH
UFUgaXMgZG9uZQp0ZXh0dXJpbmc6IGFkZCB0ZXhzdWJpbWFnZS1yb3ctbGVuZ3RoLWJvdW5kcyB0
ZXN0Ci0tLQogLi4uby1ub3Qtb2J0YWluLXdheWxhbmQtc2Nhbm5lci1wYXRoLWZyLnBhdGNoIHwg
IDQgKy0tCiAuLi5hZGVyX3J1bm5lci1LZWVwLXN0cmNoci1yZXN1bHQtY29uc3QucGF0Y2ggfCAz
MSAtLS0tLS0tLS0tLS0tLS0tLS0tCiAuLi5yLnB5LW1vZGlmeS1fY29tbWFuZC1hbmQtbm90LWNv
bW1hbmQucGF0Y2ggfCAgMiArLQogLi4uLXJlcHJvZHVjaWJsZV9tdGltZS1zaG91bGQtYmUtYW4t
aW50LnBhdGNoIHwgIDYgKy0tLQogLi4ucHJvcGVyLVdBWUxBTkRfSU5DTFVERV9ESVJTLXZhcmlh
YmxlLnBhdGNoIHwgIDQgKy0tCiAuLi50LXNoYWRlci5jLWRvLW5vdC1oYXJkY29kZS1idWlsZC1w
YXQucGF0Y2ggfCAgMiArLQogbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3BpZ2xpdC9waWdsaXRfZ2l0
LmJiICAgIHwgIDMgKy0KIDcgZmlsZXMgY2hhbmdlZCwgOCBpbnNlcnRpb25zKCspLCA0NCBkZWxl
dGlvbnMoLSkKIGRlbGV0ZSBtb2RlIDEwMDY0NCBtZXRhL3JlY2lwZXMtZ3JhcGhpY3MvcGlnbGl0
L3BpZ2xpdC8wMDAxLXNoYWRlcl9ydW5uZXItS2VlcC1zdHJjaHItcmVzdWx0LWNvbnN0LnBhdGNo
CgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3BpZ2xpdC9waWdsaXQvMDAwMS1D
TWFrZUxpc3RzLnR4dC1kby1ub3Qtb2J0YWluLXdheWxhbmQtc2Nhbm5lci1wYXRoLWZyLnBhdGNo
IGIvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3BpZ2xpdC9waWdsaXQvMDAwMS1DTWFrZUxpc3RzLnR4
dC1kby1ub3Qtb2J0YWluLXdheWxhbmQtc2Nhbm5lci1wYXRoLWZyLnBhdGNoCmluZGV4IDMzM2U1
YTI4YzMuLmE4Yjg2OWM3MmQgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1ncmFwaGljcy9waWds
aXQvcGlnbGl0LzAwMDEtQ01ha2VMaXN0cy50eHQtZG8tbm90LW9idGFpbi13YXlsYW5kLXNjYW5u
ZXItcGF0aC1mci5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvcGlnbGl0L3BpZ2xp
dC8wMDAxLUNNYWtlTGlzdHMudHh0LWRvLW5vdC1vYnRhaW4td2F5bGFuZC1zY2FubmVyLXBhdGgt
ZnIucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIDQ1YmQ3NTMyODA1N2IxOTI4NmUyMTA2NmE2
OWEwNDZjY2NiNmFmMmEgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIDg1ZmY0ZmVmMDdh
MjAxMmZmZjg2NmI5OGFmOTZlZDE1NmFiMTAxNTcgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBG
cm9tOiBBbGV4YW5kZXIgS2FuYXZpbiA8YWxleEBsaW51dHJvbml4LmRlPgogRGF0ZTogRnJpLCAy
MyBBdWcgMjAyNCAxNToyOTo0NSArMDIwMAogU3ViamVjdDogW1BBVENIXSBDTWFrZUxpc3RzLnR4
dDogZG8gbm90IG9idGFpbiB3YXlsYW5kLXNjYW5uZXIgcGF0aCBmcm9tCkBAIC0xNyw3ICsxNyw3
IEBAIFNpZ25lZC1vZmYtYnk6IEFsZXhhbmRlciBLYW5hdmluIDxhbGV4QGxpbnV0cm9uaXguZGU+
CiAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCA1IGRlbGV0aW9ucygtKQogCiBkaWZm
IC0tZ2l0IGEvQ01ha2VMaXN0cy50eHQgYi9DTWFrZUxpc3RzLnR4dAotaW5kZXggOTExNWQzYzc5
Li45M2M2ZmQ0NGMgMTAwNjQ0CitpbmRleCBlZTU0OTgxMDUuLjUyMjllMDBlMSAxMDA2NDQKIC0t
LSBhL0NNYWtlTGlzdHMudHh0CiArKysgYi9DTWFrZUxpc3RzLnR4dAogQEAgLTIxMSwxMSArMjEx
LDcgQEAgaWYoUElHTElUX1VTRV9XQVlMQU5EKQpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWdy
YXBoaWNzL3BpZ2xpdC9waWdsaXQvMDAwMS1zaGFkZXJfcnVubmVyLUtlZXAtc3RyY2hyLXJlc3Vs
dC1jb25zdC5wYXRjaCBiL21ldGEvcmVjaXBlcy1ncmFwaGljcy9waWdsaXQvcGlnbGl0LzAwMDEt
c2hhZGVyX3J1bm5lci1LZWVwLXN0cmNoci1yZXN1bHQtY29uc3QucGF0Y2gKZGVsZXRlZCBmaWxl
IG1vZGUgMTAwNjQ0CmluZGV4IDNlMWE1Nzk2OTEuLjAwMDAwMDAwMDAKLS0tIGEvbWV0YS9yZWNp
cGVzLWdyYXBoaWNzL3BpZ2xpdC9waWdsaXQvMDAwMS1zaGFkZXJfcnVubmVyLUtlZXAtc3RyY2hy
LXJlc3VsdC1jb25zdC5wYXRjaAorKysgL2Rldi9udWxsCkBAIC0xLDMxICswLDAgQEAKLUZyb206
IEtoZW0gUmFqIDxraGVtLnJhakBvc3MucXVhbGNvbW0uY29tPgotRGF0ZTogU2F0LCAyNCBPY3Qg
MjAyNiAxMDowMDowMCAtMDcwMAotU3ViamVjdDogW1BBVENIXSBzaGFkZXJfcnVubmVyOiBLZWVw
IHN0cmNocigpIHJlc3VsdCBjb25zdAotCi1UaGUgaW5jbHVkZSBwYXRoIHBhcnNpbmcgd2Fsa3Mg
YSBjb25zdCBjaGFyIGN1cnNvciBhbmQgc3RvcmVzIHRoZQotcmVzdWx0IG9mIHN0cmNocigpIGlu
IGEgcGxhaW4gY2hhciBwb2ludGVyLiBTaW5jZSBnbGliYyAyLjQzLCBzdHJjaHIoKQotcHJlc2Vy
dmVzIHRoZSBjb25zdCBxdWFsaWZpZXIgb2YgaXRzIGFyZ3VtZW50IHdoZW4gQzIzIGZlYXR1cmVz
IGFyZQotZW5hYmxlZCwgd2hpY2ggX0dOVV9TT1VSQ0UgZG9lcywgc28gY2xhbmcgZmFpbHMgdGhl
IGJ1aWxkOgotCi0gIHRlc3RzL3NoYWRlcnMvc2hhZGVyX3J1bm5lci5jOjE2NjU6MTA6IGVycm9y
OiBpbml0aWFsaXppbmcgJ2NoYXIgKicgd2l0aCBhbiBleHByZXNzaW9uIG9mIHR5cGUgJ2NvbnN0
IGNoYXIgKicgZGlzY2FyZHMgcXVhbGlmaWVycyBbLVdlcnJvciwtV2luY29tcGF0aWJsZS1wb2lu
dGVyLXR5cGVzLWRpc2NhcmRzLXF1YWxpZmllcnNdCi0KLWxpbmVfZW5kIGlzIG9ubHkgcmVhZCwg
c28gZGVjbGFyZSBpdCBjb25zdC4KLQotVXBzdHJlYW0tU3RhdHVzOiBTdWJtaXR0ZWQgW2h0dHBz
Oi8vZ2l0bGFiLmZyZWVkZXNrdG9wLm9yZy9tZXNhL3BpZ2xpdC8tL21lcmdlX3JlcXVlc3RzLzEy
ODFdCi1TaWduZWQtb2ZmLWJ5OiBLaGVtIFJhaiA8a2hlbS5yYWpAb3NzLnF1YWxjb21tLmNvbT4K
LS0tLQotIHRlc3RzL3NoYWRlcnMvc2hhZGVyX3J1bm5lci5jIHwgMiArLQotIDEgZmlsZSBjaGFu
Z2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQotCi1kaWZmIC0tZ2l0IGEvdGVzdHMv
c2hhZGVycy9zaGFkZXJfcnVubmVyLmMgYi90ZXN0cy9zaGFkZXJzL3NoYWRlcl9ydW5uZXIuYwot
LS0tIGEvdGVzdHMvc2hhZGVycy9zaGFkZXJfcnVubmVyLmMKLSsrKyBiL3Rlc3RzL3NoYWRlcnMv
c2hhZGVyX3J1bm5lci5jCi1AQCAtMTY2Miw3ICsxNjYyLDcgQEAgbGVhdmVfc3RhdGUoZW51bSBz
dGF0ZXMgc3RhdGUsIGNvbnN0IGNoYXIgKmxpbmUsIGNvbnN0IGNoYXIgKnNjcmlwdF9uYW1lKQot
IAotIAkJY3Vyc29yID0gc2hhZGVyX3N0cmluZzsKLSAJCWZvciAodW5zaWduZWQgaSA9IDA7IGkg
PCBudW1fc2hhZGVyX2luY2x1ZGVfcGF0aHM7IGkrKykgewotLQkJCWNoYXIgKmxpbmVfZW5kID0g
c3RyY2hyKGN1cnNvciwgJ1xuJyk7Ci0rCQkJY29uc3QgY2hhciAqbGluZV9lbmQgPSBzdHJjaHIo
Y3Vyc29yLCAnXG4nKTsKLSAJCQl1bnNpZ25lZCBwYXRoX2xlbiA9IGxpbmVfZW5kIC0gY3Vyc29y
IC0gMTsKLSAJCQljaGFyICpwYXRoID0gbWFsbG9jKHBhdGhfbGVuICsgMSk7Ci0gCQkJcGF0aFtw
YXRoX2xlbl0gPSAnXDAnOwpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3BpZ2xp
dC9waWdsaXQvMDAwMS10ZXN0cy1ub19lcnJvci5weS1tb2RpZnktX2NvbW1hbmQtYW5kLW5vdC1j
b21tYW5kLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3BpZ2xpdC9waWdsaXQvMDAwMS10
ZXN0cy1ub19lcnJvci5weS1tb2RpZnktX2NvbW1hbmQtYW5kLW5vdC1jb21tYW5kLnBhdGNoCmlu
ZGV4IDUxZjlkODlkNTMuLjlkOTA4NGRhM2MgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1ncmFw
aGljcy9waWdsaXQvcGlnbGl0LzAwMDEtdGVzdHMtbm9fZXJyb3IucHktbW9kaWZ5LV9jb21tYW5k
LWFuZC1ub3QtY29tbWFuZC5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvcGlnbGl0
L3BpZ2xpdC8wMDAxLXRlc3RzLW5vX2Vycm9yLnB5LW1vZGlmeS1fY29tbWFuZC1hbmQtbm90LWNv
bW1hbmQucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIGQ2NTg0YTM5Y2Y0Nzc1OTAwN2RmZDU4
MjM1YmM0ODg4NzExMDQ5NDYgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIDYwMDc0ZTZk
ZDRhMTdkNmRlMjkyNTMxNjBiMTU4MjY4OTIzNTg5YWEgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAx
CiBGcm9tOiBBbGV4YW5kZXIgS2FuYXZpbiA8YWxleEBsaW51dHJvbml4LmRlPgogRGF0ZTogVGh1
LCAyMiBNYXkgMjAyNSAxNzozNDoxNSArMDIwMAogU3ViamVjdDogW1BBVENIXSB0ZXN0cy9ub19l
cnJvci5weTogbW9kaWZ5IF9jb21tYW5kIGFuZCBub3QgY29tbWFuZApkaWZmIC0tZ2l0IGEvbWV0
YS9yZWNpcGVzLWdyYXBoaWNzL3BpZ2xpdC9waWdsaXQvMDAwMS10ZXN0cy1zZXJpYWxpemVyLXJl
cHJvZHVjaWJsZV9tdGltZS1zaG91bGQtYmUtYW4taW50LnBhdGNoIGIvbWV0YS9yZWNpcGVzLWdy
YXBoaWNzL3BpZ2xpdC9waWdsaXQvMDAwMS10ZXN0cy1zZXJpYWxpemVyLXJlcHJvZHVjaWJsZV9t
dGltZS1zaG91bGQtYmUtYW4taW50LnBhdGNoCmluZGV4IDQ1NzhjMjk2YjAuLjI1OTRmNDU0NWYg
MTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1ncmFwaGljcy9waWdsaXQvcGlnbGl0LzAwMDEtdGVz
dHMtc2VyaWFsaXplci1yZXByb2R1Y2libGVfbXRpbWUtc2hvdWxkLWJlLWFuLWludC5wYXRjaAor
KysgYi9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvcGlnbGl0L3BpZ2xpdC8wMDAxLXRlc3RzLXNlcmlh
bGl6ZXItcmVwcm9kdWNpYmxlX210aW1lLXNob3VsZC1iZS1hbi1pbnQucGF0Y2gKQEAgLTEsOCAr
MSw3IEBACi1Gcm9tIDU4YTViZWE1NWE1Zjc5NzI0NjIxMjRlN2E4ZjFiMTk3MWFkNTQ4M2QgTW9u
IFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIDYzMjIxMGQxZWU5YmZlNmZiNzg0Y2JmNDQ5MDE1
MzYxZTk0ZjFlNjMgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBSb3NzIEJ1cnRvbiA8
cm9zcy5idXJ0b25AYXJtLmNvbT4KIERhdGU6IFRodSwgMjIgT2N0IDIwMjYgMTQ6MDk6MDggKzAx
MDAKIFN1YmplY3Q6IFtQQVRDSF0gdGVzdHMvc2VyaWFsaXplcjogcmVwcm9kdWNpYmxlX210aW1l
IHNob3VsZCBiZSBhbiBpbnQKLVgtQVJNLU5vLUZvb3RlcjogTm9EaXNjbGFpbWVyCiAKIFRoZSBt
dGltZSBhcmd1bWVudCBpcyBhbiBpbnRlZ2VyIG5vdCBhIHN0cmluZywgc28gcGFyc2UgaXQgd2l0
aCBpbnQoKS4KIApAQCAtMjgsNiArMjcsMyBAQCBpbmRleCA1ZWU5YTE1NzguLmY3ZmRhZGY0MyAx
MDA2NDQKICAgICAgd2l0aCBnemlwLkd6aXBGaWxlKG91dGZpbGUsICd3YicsIG10aW1lPXJlcHJv
ZHVjaWJsZV9tdGltZSkgYXMgZjoKICAgICAgICAgIHRyZWUud3JpdGUoZiwgZW5jb2Rpbmc9J3V0
Zi04JywgeG1sX2RlY2xhcmF0aW9uPVRydWUpCiAgCi0tLSAKLTIuNDMuMAotCmRpZmYgLS1naXQg
YS9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvcGlnbGl0L3BpZ2xpdC8wMDAyLWNtYWtlLXVzZS1wcm9w
ZXItV0FZTEFORF9JTkNMVURFX0RJUlMtdmFyaWFibGUucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZ3Jh
cGhpY3MvcGlnbGl0L3BpZ2xpdC8wMDAyLWNtYWtlLXVzZS1wcm9wZXItV0FZTEFORF9JTkNMVURF
X0RJUlMtdmFyaWFibGUucGF0Y2gKaW5kZXggOWEyNTE4NTY1MS4uYTcyMWU5M2YyNiAxMDA2NDQK
LS0tIGEvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3BpZ2xpdC9waWdsaXQvMDAwMi1jbWFrZS11c2Ut
cHJvcGVyLVdBWUxBTkRfSU5DTFVERV9ESVJTLXZhcmlhYmxlLnBhdGNoCisrKyBiL21ldGEvcmVj
aXBlcy1ncmFwaGljcy9waWdsaXQvcGlnbGl0LzAwMDItY21ha2UtdXNlLXByb3Blci1XQVlMQU5E
X0lOQ0xVREVfRElSUy12YXJpYWJsZS5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gMWE2NWYx
OGMzMzZjYTEzZmNiZjhlN2ExNzkzNzVhOTQ0N2E5NTI4NSBNb24gU2VwIDE3IDAwOjAwOjAwIDIw
MDEKK0Zyb20gMTZlYTlhMGY2NDBjYjk0OGRlNWU0MDI3MjBkZGE2YjNmOTAxZjVjMiBNb24gU2Vw
IDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IFBhc2NhbCBCYWNoIDxwYXNjYWwuYmFjaEBzaWVtZW5z
LmNvbT4KIERhdGU6IFRodSwgNCBPY3QgMjAxOCAxNDo0MzoxNyArMDIwMAogU3ViamVjdDogW1BB
VENIXSBjbWFrZTogdXNlIHByb3BlciBXQVlMQU5EX0lOQ0xVREVfRElSUyB2YXJpYWJsZQpAQCAt
MTUsNyArMTUsNyBAQCBVcHN0cmVhbS1TdGF0dXM6IFN1Ym1pdHRlZCBbcGlnbGl0QGxpc3RzLmZy
ZWVkZXNrdG9wLm9yZ10KICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRp
b24oLSkKIAogZGlmZiAtLWdpdCBhL3Rlc3RzL3V0aWwvQ01ha2VMaXN0cy50eHQgYi90ZXN0cy91
dGlsL0NNYWtlTGlzdHMudHh0Ci1pbmRleCBmOWJmZWM1NTUuLjA3YjgyMTM3NSAxMDA2NDQKK2lu
ZGV4IDMxYjE2OTc4Yy4uYTU1NDkxNDBiIDEwMDY0NAogLS0tIGEvdGVzdHMvdXRpbC9DTWFrZUxp
c3RzLnR4dAogKysrIGIvdGVzdHMvdXRpbC9DTWFrZUxpc3RzLnR4dAogQEAgLTk3LDcgKzk3LDcg
QEAgaWYoUElHTElUX1VTRV9XQUZGTEUpCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZ3JhcGhp
Y3MvcGlnbGl0L3BpZ2xpdC8wMDAzLXRlc3RzLXV0aWwtcGlnbGl0LXNoYWRlci5jLWRvLW5vdC1o
YXJkY29kZS1idWlsZC1wYXQucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvcGlnbGl0L3Bp
Z2xpdC8wMDAzLXRlc3RzLXV0aWwtcGlnbGl0LXNoYWRlci5jLWRvLW5vdC1oYXJkY29kZS1idWls
ZC1wYXQucGF0Y2gKaW5kZXggZTQ2OWEwOWEzZC4uOTYwODBjNzgyYyAxMDA2NDQKLS0tIGEvbWV0
YS9yZWNpcGVzLWdyYXBoaWNzL3BpZ2xpdC9waWdsaXQvMDAwMy10ZXN0cy11dGlsLXBpZ2xpdC1z
aGFkZXIuYy1kby1ub3QtaGFyZGNvZGUtYnVpbGQtcGF0LnBhdGNoCisrKyBiL21ldGEvcmVjaXBl
cy1ncmFwaGljcy9waWdsaXQvcGlnbGl0LzAwMDMtdGVzdHMtdXRpbC1waWdsaXQtc2hhZGVyLmMt
ZG8tbm90LWhhcmRjb2RlLWJ1aWxkLXBhdC5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gZWJj
YTFiOTUyZjgzMGRjZDdjYjU3YTNmOTBhOWNiMWNjZDY1YTYzZSBNb24gU2VwIDE3IDAwOjAwOjAw
IDIwMDEKK0Zyb20gNjMzOTRmMjgzMmU1N2M2ZDJlZGFkZjY0YWRhODI3NTgyMzM3NmM3OSBNb24g
U2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IEFsZXhhbmRlciBLYW5hdmluIDxhbGV4LmthbmF2
aW5AZ21haWwuY29tPgogRGF0ZTogVHVlLCAxMCBOb3YgMjAyMCAxNzoxMzo1MCArMDAwMAogU3Vi
amVjdDogW1BBVENIXSB0ZXN0cy91dGlsL3BpZ2xpdC1zaGFkZXIuYzogZG8gbm90IGhhcmRjb2Rl
IGJ1aWxkIHBhdGggaW50bwpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3BpZ2xp
dC9waWdsaXRfZ2l0LmJiIGIvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3BpZ2xpdC9waWdsaXRfZ2l0
LmJiCmluZGV4IDdjNmEwYjRkNDUuLjUzOWViN2I1YTkgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBl
cy1ncmFwaGljcy9waWdsaXQvcGlnbGl0X2dpdC5iYgorKysgYi9tZXRhL3JlY2lwZXMtZ3JhcGhp
Y3MvcGlnbGl0L3BpZ2xpdF9naXQuYmIKQEAgLTEyLDExICsxMiwxMCBAQCBTUkNfVVJJID0gImdp
dDovL2dpdGxhYi5mcmVlZGVza3RvcC5vcmcvbWVzYS9waWdsaXQuZ2l0O3Byb3RvY29sPWh0dHBz
O2JyYW5jaD1tYQogICAgICAgICAgICBmaWxlOi8vMDAwMS1DTWFrZUxpc3RzLnR4dC1kby1ub3Qt
b2J0YWluLXdheWxhbmQtc2Nhbm5lci1wYXRoLWZyLnBhdGNoIFwKICAgICAgICAgICAgZmlsZTov
LzAwMDEtdGVzdHMtbm9fZXJyb3IucHktbW9kaWZ5LV9jb21tYW5kLWFuZC1ub3QtY29tbWFuZC5w
YXRjaCBcCiAgICAgICAgICAgIGZpbGU6Ly8wMDAxLXRlc3RzLXNlcmlhbGl6ZXItcmVwcm9kdWNp
YmxlX210aW1lLXNob3VsZC1iZS1hbi1pbnQucGF0Y2ggXAotICAgICAgICAgICBmaWxlOi8vMDAw
MS1zaGFkZXJfcnVubmVyLUtlZXAtc3RyY2hyLXJlc3VsdC1jb25zdC5wYXRjaCBcCiAgICAgICAg
ICAgICIKIFVQU1RSRUFNX0NIRUNLX0NPTU1JVFMgPSAiMSIKIAotU1JDUkVWID0gImY3M2MyYjU1
NGU1NjVkNmVlM2ZhMmEzMzFjNjAyMzYxNDFhNzM3NjgiCitTUkNSRVYgPSAiMjEyNzczMzJjYjRm
NDllMjE3NjRlM2NhNjYxMzc3YjE2YTQ5YmJkNSIKICMgKHdoZW4gUFYgZ29lcyBhYm92ZSAxLjAg
cmVtb3ZlIHRoZSB0cmFpbGluZyByKQogUFYgPSAiMS4wK2dpdHIiCiAKLS0gCjIuNDcuMQoK

--===============3209979097477571808==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemuarm_musl.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2021 targets, 65 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "arm-poky-linux-musleabi"
MACHINE              = "qemuarm"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-bfdb75058c1eecce00e1f3c3b6fea27d42f116d5"
TUNE_FEATURES        = "arm vfp cortexa15 neon thumb callconvention-hard"
meta                 = "tmp-auh-upgrades:bfdb75058c1eecce00e1f3c3b6fea27d42f116d5"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 695 Local 648 Mirrors 0 Missed 47 Current 414 (93% match, 95% complete)
done.
Removing 1 stale sstate objects for arch allarch...done.
NOTE: Executing Tasks
NOTE: Running setscene task 430 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 432 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 433 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_package_qa_setscene)
NOTE: Running setscene task 447 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 459 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 475 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_qa_setscene)
NOTE: Running setscene task 476 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_populate_lic_setscene)
NOTE: Running setscene task 483 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 490 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 495 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_package_qa_setscene)
NOTE: Running setscene task 502 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 503 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 505 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_create_spdx_setscene)
NOTE: Running setscene task 517 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-unittest-automake-output_0.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 524 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pytest_9.2.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 529 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_create_spdx_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_package_qa_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_package_write_deb_setscene: Started
NOTE: recipe bash-5.3-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe bash-5.3-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_populate_lic_setscene: Started
NOTE: recipe bash-5.3-r0: task do_package_write_deb_setscene: Started
NOTE: recipe bash-5.3-r0: task do_package_qa_setscene: Started
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-pytest-9.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-5.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_package_write_deb_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_package_qa_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_package_qa_setscene: Succeeded
NOTE: Running setscene task 530 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_create_spdx_setscene)
NOTE: recipe bash-5.3-r0: task do_package_qa_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_package_write_deb_setscene: Succeeded
NOTE: Running setscene task 532 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 534 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxkbcommon_1.13.2.bb:do_create_spdx_setscene)
NOTE: recipe piglit-1.0+gitr-r0: task do_populate_lic_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: Running setscene task 536 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-pygments_2.21.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 537 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_create_spdx_setscene)
NOTE: recipe bash-5.3-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe libglu-2_9.0.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe bash-5.3-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: recipe bash-5.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 539 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-markupsafe_3.0.4.bb:do_packagedata_setscene)
NOTE: recipe python3-unittest-automake-output-0.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_package_qa_setscene: Succeeded
NOTE: Running setscene task 547 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 550 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 551 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_create_spdx_setscene)
NOTE: recipe python3-pytest-9.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 554 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 556 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_recipe_qa_setscene)
NOTE: recipe libpng-1.6.59-r0: task do_create_spdx_setscene: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxkbcommon-1.13.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-pygments-2.21.0-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-markupsafe-3.0.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-5.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe mesa-2_26.2.4-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 565 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 566 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_create_recipe_spdx_setscene)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe libxkbcommon-1.13.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 567 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_packagedata_setscene)
NOTE: Running setscene task 568 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 569 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 570 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxkbcommon_1.13.2.bb:do_packagedata_setscene)
NOTE: recipe python3-pygments-2.21.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bash-5.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 571 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xkeyboard-config_2.48.bb:do_create_spdx_setscene)
NOTE: Running setscene task 572 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxkbcommon_1.13.2.bb:do_populate_sysroot_setscene)
NOTE: recipe python3-3.15.2-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: recipe python3-markupsafe-3.0.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 573 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxkbcommon_1.13.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libglu-2_9.0.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 581 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_populate_sysroot_setscene)
NOTE: recipe mesa-2_26.2.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 582 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 583 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_spdx_setscene)
NOTE: Running setscene task 584 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpng-1.6.59-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libpng-1.6.59-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 585 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_spdx_setscene)
NOTE: recipe libglu-2_9.0.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxkbcommon-1.13.2-r0: task do_packagedata_setscene: Started
NOTE: recipe xkeyboard-config-2.48-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxkbcommon-1.13.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxkbcommon-1.13.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Started
NOTE: recipe bash-5.3-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: Running setscene task 586 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 587 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_create_spdx_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libglu-2_9.0.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 588 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 589 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland-protocols_1.50.bb:do_create_spdx_setscene)
NOTE: recipe python3-3.15.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libpng-1.6.59-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe xkeyboard-config-2.48-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 591 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_packagedata_setscene)
NOTE: recipe libxkbcommon-1.13.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 592 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 593 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 594 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_create_recipe_spdx_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxkbcommon-1.13.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 595 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_packagedata_setscene)
NOTE: Running setscene task 597 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_spdx_setscene)
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 598 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_create_spdx_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxkbcommon-1.13.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 599 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe wayland-protocols-1.50-r0: task do_create_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 600 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_populate_sysroot_setscene)
NOTE: recipe python3-3.15.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 601 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_create_spdx_setscene)
NOTE: recipe make-4.4.1-r0: task do_packagedata_setscene: Started
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe openssl-4.1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 602 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_packagedata_setscene)
NOTE: recipe libxshmfence-1.3.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe mesa-2_26.2.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe wayland-protocols-1.50-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe mesa-2_26.2.4-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 603 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 604 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 605 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libdrm-2.4.134-r0: task do_create_spdx_setscene: Started
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe mesa-2_26.2.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 606 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_create_spdx_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 607 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_create_spdx_setscene)
NOTE: Running setscene task 608 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xkeyboard-config_2.48.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxshmfence-1.3.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe python3-3.15.2-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: Running setscene task 610 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 611 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_packagedata_setscene)
NOTE: recipe mesa-2_26.2.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 612 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 613 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/binutils/binutils_2.47.bb:do_packagedata_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libdrm-2.4.134-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 614 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/libglu_9.0.3.bb:do_recipe_qa_setscene)
NOTE: recipe python3-3.15.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe make-4.4.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 615 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 616 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-locales_git.bb:do_packagedata_setscene)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_create_spdx_setscene: Started
NOTE: recipe xkeyboard-config-2.48-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe mesa-2_26.2.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe perl-5.44.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 617 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-multimedia/libpng/libpng_1.6.59.bb:do_recipe_qa_setscene)
NOTE: recipe xrandr-1_1.5.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe binutils-2.47-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 618 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xz-5.8.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 619 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 620 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_create_spdx_setscene)
NOTE: recipe libglu-2_9.0.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 621 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_create_spdx_setscene)
NOTE: recipe musl-locales-1.0+git-r0: task do_packagedata_setscene: Started
NOTE: recipe mesa-2_26.2.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xkeyboard-config-2.48-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 622 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 623 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_packagedata_setscene)
NOTE: Running setscene task 625 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 627 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_populate_sysroot_setscene)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 628 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_create_spdx_setscene)
NOTE: recipe libpng-1.6.59-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libglu-2_9.0.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 629 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/unzip/unzip_6.0.bb:do_packagedata_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe openssl-4.1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 630 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_packagedata_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Started
NOTE: recipe wayland-1.26.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpng-1.6.59-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Started
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 631 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libpciaccess-0.19-r0: task do_create_spdx_setscene: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 633 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe unzip-1_6.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 635 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc_16.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 637 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe binutils-2.47-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 638 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xkeyboard-config_2.48.bb:do_packagedata_setscene)
NOTE: recipe musl-locales-1.0+git-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe wayland-1.26.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 640 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 641 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_spdx_setscene)
NOTE: recipe libpciaccess-0.19-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 643 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 644 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_packagedata_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe gcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe unzip-1_6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 645 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xkeyboard-config_2.48.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 646 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_create_recipe_spdx_setscene)
NOTE: recipe xkeyboard-config-2.48-r0: task do_packagedata_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxshmfence-1.3.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 647 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 648 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 649 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_packagedata_setscene)
NOTE: recipe xkeyboard-config-2.48-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 652 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_spdx_setscene)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 653 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_create_spdx_setscene)
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 655 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_populate_sysroot_setscene)
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 656 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 657 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xrandr-1_1.5.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 658 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_create_recipe_spdx_setscene)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 660 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_packagedata_setscene)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 661 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_create_spdx_setscene)
NOTE: recipe gcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 662 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_packagedata_setscene)
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 666 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_populate_sysroot_setscene)
NOTE: recipe libxrandr-1_1.5.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Started
NOTE: recipe xkeyboard-config-2.48-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libdrm-2.4.134-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 667 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_populate_sysroot_setscene)
NOTE: recipe wayland-1.26.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 668 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_populate_sysroot_setscene)
NOTE: recipe xkeyboard-config-2.48-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 670 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_create_spdx_setscene)
NOTE: recipe libxshmfence-1.3.3-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 671 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_packagedata_setscene)
NOTE: recipe libdrm-2.4.134-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 673 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa.bb:do_recipe_qa_setscene)
NOTE: recipe libxrandr-1_1.5.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 674 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libdrm-2.4.134-r0: task do_packagedata_setscene: Started
NOTE: recipe wayland-1.26.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 677 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_packagedata_setscene)
NOTE: recipe libdrm-2.4.134-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xrandr-1_1.5.4-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 678 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_packagedata_setscene)
NOTE: Running setscene task 679 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_create_spdx_setscene)
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxshmfence-1.3.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 680 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_create_spdx_setscene)
NOTE: recipe libdrm-2.4.134-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 683 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmpc/libmpc_1.4.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 684 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/elfutils/elfutils_0.197.bb:do_packagedata_setscene)
NOTE: recipe libxrandr-1_1.5.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe mesa-2_26.2.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libdrm-2.4.134-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 686 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 690 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 698 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxml2-2.15.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_create_spdx_setscene: Started
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxrandr-1_1.5.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 700 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 702 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxkbcommon_1.13.2.bb:do_recipe_qa_setscene)
NOTE: recipe python3-3.15.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe mesa-2_26.2.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libmpc-1.4.1-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 703 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_populate_sysroot_setscene)
NOTE: recipe xrandr-1_1.5.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe elfutils-0.197-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 709 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 710 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_packagedata_setscene)
NOTE: Running setscene task 711 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_packagedata_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 712 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_create_spdx_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 713 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxml2-2.15.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 718 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 719 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxkbcommon-1.13.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpciaccess-0.19-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libmpc-1.4.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Started
NOTE: recipe libpciaccess-0.19-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 724 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 728 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_packagedata_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 729 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_packagedata_setscene)
NOTE: recipe libxext-1_1.3.7-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 730 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: recipe libxkbcommon-1.13.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 732 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 733 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_populate_sysroot_setscene)
NOTE: recipe elfutils-0.197-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 734 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpciaccess-0.19-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libpciaccess-0.19-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 735 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 736 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libpciaccess-0.19-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxext-1_1.3.7-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 739 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 740 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_create_recipe_spdx_setscene)
NOTE: recipe wayland-1.26.0-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 741 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_packagedata_setscene)
NOTE: recipe libpciaccess-0.19-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 748 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxshmfence_1.3.3.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 749 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_spdx_setscene)
NOTE: recipe bash-5.3-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 750 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_populate_sysroot_setscene)
NOTE: recipe libxml2-2.15.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 751 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_populate_sysroot_setscene)
NOTE: recipe wayland-1.26.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bash-5.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 752 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xkeyboard-config_2.48.bb:do_recipe_qa_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe wayland-1.26.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 754 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-app/xrandr_1.5.4.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_packagedata_setscene: Started
NOTE: recipe libxshmfence-1.3.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 756 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_packagedata_setscene)
NOTE: recipe libxml2-2.15.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 757 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_create_spdx_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libedit-20260512-3.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 758 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 759 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_recipe_qa_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxrandr-1_1.5.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 760 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_packagedata_setscene)
NOTE: Running setscene task 763 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/drm/libdrm_2.4.134.bb:do_recipe_qa_setscene)
NOTE: recipe libxshmfence-1.3.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 764 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdamage_1.1.7.bb:do_recipe_qa_setscene)
NOTE: recipe xkeyboard-config-2.48-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xrandr-1_1.5.4-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 765 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxxf86vm_1.1.7.bb:do_recipe_qa_setscene)
NOTE: recipe libxfixes-1_6.0.2-r0: task do_packagedata_setscene: Started
NOTE: recipe wayland-1.26.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 766 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_packagedata_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 767 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe xkeyboard-config-2.48-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 775 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.15.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 778 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/fts/fts_1.2.7.bb:do_packagedata_setscene)
NOTE: recipe libxrandr-1_1.5.5-r0: task do_packagedata_setscene: Started
NOTE: recipe xrandr-1_1.5.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 780 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_populate_sysroot_setscene)
NOTE: recipe libdrm-2.4.134-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxdamage-1_1.1.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 781 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/argp-standalone/argp-standalone_1.4.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 783 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb:do_recipe_qa_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 784 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 786 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libmicrohttpd/libmicrohttpd_1.0.11.bb:do_packagedata_setscene)
NOTE: recipe mpfr-4.2.2-r0: task do_packagedata_setscene: Started
NOTE: recipe libxfixes-1_6.0.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 789 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_packagedata_setscene)
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libdrm-2.4.134-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 790 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libarchive/libarchive_3.8.11.bb:do_packagedata_setscene)
NOTE: recipe libxdamage-1_1.1.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 793 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-obstack.bb:do_packagedata_setscene)
NOTE: Running setscene task 796 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe fts-1.2.7-r0: task do_packagedata_setscene: Started
NOTE: recipe libxxf86vm-1_1.1.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 799 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxrandr-1_1.5.5-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 801 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_populate_sysroot_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe argp-standalone-1.4.1-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 802 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_populate_sysroot_setscene)
NOTE: recipe python3-3.15.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Started
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_packagedata_setscene: Started
NOTE: recipe libxml2-2.15.4-r0: task do_packagedata_setscene: Started
NOTE: recipe mpfr-4.2.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 805 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_populate_sysroot_setscene)
NOTE: recipe musl-obstack-1.2.3-r0: task do_packagedata_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libarchive-3.8.11-r0: task do_packagedata_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe python3-3.15.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe vulkan-loader-1.4.363.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 806 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 807 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl-legacy-error.bb:do_packagedata_setscene)
NOTE: recipe fts-1.2.7-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 808 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_packagedata_setscene)
NOTE: recipe libxml2-2.15.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe argp-standalone-1.4.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 809 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_packagedata_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 812 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 814 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_populate_sysroot_setscene)
NOTE: recipe libmicrohttpd-1.0.11-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 815 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_populate_sysroot_setscene)
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 816 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_packagedata_setscene)
NOTE: recipe libxml2-2.15.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 817 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_packagedata_setscene)
NOTE: recipe musl-obstack-1.2.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 820 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_create_spdx_setscene)
NOTE: recipe musl-legacy-error-1.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 822 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_populate_sysroot_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libarchive-3.8.11-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 823 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_packagedata_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 824 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/json-c/json-c_0.19.bb:do_packagedata_setscene)
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxml2-2.15.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 825 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_packagedata_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_packagedata_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_packagedata_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxext-1_1.3.7-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 834 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb:do_recipe_qa_setscene)
NOTE: recipe musl-legacy-error-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 841 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxext-1_1.3.7-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 842 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpciaccess_0.19.bb:do_recipe_qa_setscene)
NOTE: recipe libffi-3.8.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 843 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/wayland/wayland_1.26.0.bb:do_recipe_qa_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe json-c-0.19-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 846 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_create_spdx_setscene)
NOTE: recipe expat-2.11.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 848 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_populate_sysroot_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 854 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb:do_recipe_qa_setscene)
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 857 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_create_spdx_setscene)
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libpciaccess-0.19-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 862 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 863 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxext-1_1.3.7-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 864 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_create_spdx_setscene)
NOTE: recipe wayland-1.26.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 865 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_packagedata_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libedit-20260512-3.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe json-c-0.19-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 869 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrandr_1.5.5.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 872 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_create_spdx_setscene)
NOTE: recipe libpciaccess-0.19-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 874 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxfixes_6.0.2.bb:do_recipe_qa_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 876 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_package_setscene)
NOTE: recipe wayland-1.26.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_create_spdx_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Started
NOTE: recipe vulkan-headers-1.4.363.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe libxrandr-1_1.5.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xtrans-1_1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxrender-1_0.9.13-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxrandr-1_1.5.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxfixes-1_6.0.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 880 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/curl/curl_8.23.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 882 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 888 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 889 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 892 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_packagedata_setscene)
NOTE: Running setscene task 893 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 894 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/gnutls_3.8.14.bb:do_packagedata_setscene)
NOTE: Running setscene task 895 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/libxml/libxml2_2.15.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 900 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 901 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 903 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 904 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 905 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libffi/libffi_3.8.2.bb:do_recipe_qa_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 908 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_populate_sysroot_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe file-5.48-r0: task do_packagedata_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe curl-8.23.0-r0: task do_packagedata_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxml2-2.15.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxrender-1_0.9.13-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gnutls-3.8.14-r0: task do_packagedata_setscene: Started
NOTE: recipe libffi-3.8.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libx11-1_1.8.14-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 909 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_packagedata_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxrender-1_0.9.13-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 911 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 913 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx_setscene)
NOTE: recipe libxml2-2.15.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libffi-3.8.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 916 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata_setscene)
NOTE: recipe xcb-proto-1.17.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 918 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 920 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/expat/expat_2.11.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 922 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxext_1.3.7.bb:do_recipe_qa_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe file-5.48-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 926 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 928 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 929 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 931 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_populate_sysroot_setscene)
NOTE: recipe curl-8.23.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 935 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_packagedata_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_packagedata_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libxext-1_1.3.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gnutls-3.8.14-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 936 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libpsl/libpsl_0.23.3.bb:do_packagedata_setscene)
NOTE: recipe xz-5.8.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 937 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_packagedata_setscene)
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxext-1_1.3.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 938 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_populate_sysroot_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe expat-2.11.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 943 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 946 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libseccomp/libseccomp_2.6.1.bb:do_packagedata_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 950 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gnutls/libtasn1_4.21.0.bb:do_packagedata_setscene)
NOTE: recipe xorgproto-2026.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 951 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/nettle/nettle_4.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 953 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_packagedata_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 954 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_populate_sysroot_setscene)
NOTE: recipe perl-5.44.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 955 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 957 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpsl-0.23.3-r0: task do_packagedata_setscene: Started
NOTE: recipe lzlib-1.16-r0: task do_packagedata_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 958 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_packagedata_setscene)
NOTE: recipe xz-5.8.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 960 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe openssl-4.1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 961 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb:do_recipe_qa_setscene)
NOTE: recipe openssl-4.1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libseccomp-2.6.1-r0: task do_packagedata_setscene: Started
NOTE: recipe libtasn1-4.21.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_packagedata_setscene: Started
NOTE: recipe nettle-4.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpsl-0.23.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xtrans-1_1.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe lzlib-1.16-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_package_setscene: Started
WARNING: Logfile for failed setscene task is /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/xz/5.8.4/temp/log.do_packagedata_setscene.375680
NOTE: Running setscene task 963 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata_setscene)
WARNING: Setscene task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_packagedata_setscene) failed with exit code '1' - real task will be run instead
NOTE: Running setscene task 967 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_packagedata_setscene)
NOTE: Running setscene task 969 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_populate_sysroot_setscene)
NOTE: recipe libx11-1_1.8.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libtasn1-4.21.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libseccomp-2.6.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 970 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_populate_sysroot_setscene)
NOTE: recipe nettle-4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 973 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/libidn/libidn2_2.3.8.bb:do_packagedata_setscene)
NOTE: Running setscene task 974 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe openssl-4.1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 975 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_populate_sysroot_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 977 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_package_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Started
NOTE: recipe libx11-1_1.8.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 981 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_packagedata_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 993 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_packagedata_setscene)
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe xtrans-1_1.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 999 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/xtrans_1.6.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1000 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx_setscene)
NOTE: Running setscene task 1001 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxcb-1.17.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1003 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_populate_sysroot_setscene)
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libidn2-2.3.8-r0: task do_packagedata_setscene: Started
NOTE: recipe openssl-4.1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1004 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_packagedata_setscene)
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1006 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb:do_recipe_qa_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_package_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1007 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_populate_sysroot_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1008 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_packagedata_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_packagedata_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1010 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_packagedata_setscene)
NOTE: recipe xtrans-1_1.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1011 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_populate_sysroot_setscene)
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1012 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_populate_sysroot_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libxcb-1.17.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1013 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1015 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1017 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1018 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx_setscene)
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1019 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx_setscene)
NOTE: recipe libidn2-2.3.8-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1023 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libxau-1_1.0.12-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1025 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_packagedata_setscene: Started
NOTE: recipe libxcb-1.17.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1027 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_recipe_qa_setscene)
NOTE: recipe xcb-proto-1.17.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running setscene task 1029 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_recipe_qa_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe openssl-4.1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Started
NOTE: Running setscene task 1030 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libunistring/libunistring_1.5.bb:do_packagedata_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1035 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_recipe_qa_setscene)
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 1039 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_packagedata_setscene)
NOTE: recipe openssl-4.1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 1044 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 1045 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxau_1.0.12.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1046 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libxdmcp_1.1.5.bb:do_recipe_qa_setscene)
NOTE: recipe libpthread-stubs-0.5-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 1051 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xcb-proto_1.17.0.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1053 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 1054 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 1055 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 1056 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 1057 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libunistring-1.5-r0: task do_packagedata_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_packagedata_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libxau-1_1.0.12-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xcb-proto-1.17.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpthread-stubs-0.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libunistring-1.5-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libxdmcp-1_1.1.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libxau-1_1.0.12-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe xcb-proto-1.17.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpthread-stubs-0.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xorgproto-2026.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1063 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/xorg-proto/xorgproto_2026.1.bb:do_recipe_qa_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 1064 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe xorgproto-2026.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe xorgproto-2026.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 1065 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_recipe_qa_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1464 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_recipe_qa)
NOTE: Running task 1517 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_recipe_qa)
NOTE: Running task 1570 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_fetch)
NOTE: Running task 1591 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_recipe_qa)
NOTE: Running task 1615 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_fetch)
NOTE: Running task 1619 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_write_config)
NOTE: recipe python3-mako-1.4.3-r0: task do_recipe_qa: Started
NOTE: Running task 1700 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_write_config)
NOTE: recipe waffle-1.8.3-r0: task do_recipe_qa: Started
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Succeeded
NOTE: Running task 1786 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_create_recipe_spdx)
NOTE: recipe piglit-1.0+gitr-r0: task do_recipe_qa: Started
NOTE: Running task 1799 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_unpack)
NOTE: Running task 1800 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_prepare_recipe_sysroot)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_fetch: Started
NOTE: recipe waffle-1.8.3-r0: task do_write_config: Started
NOTE: Running task 1829 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_create_recipe_spdx)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_write_config: Started
NOTE: recipe waffle-1.8.3-r0: task do_write_config: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Started
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe waffle-1.8.3-r0: task do_create_recipe_spdx: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_write_config: Succeeded
NOTE: recipe python3-mako-1.4.3-r0: task do_create_recipe_spdx: Started
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Succeeded
NOTE: Running task 1830 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_patch)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_fetch: Succeeded
NOTE: Running task 1831 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_unpack)
NOTE: recipe waffle-1.8.3-r0: task do_recipe_qa: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1832 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_fetch)
NOTE: recipe xz-5.8.4-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 1066 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1067 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 1070 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_recipe_qa_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_patch: Succeeded
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_unpack: Started
NOTE: Running task 1839 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_configure)
NOTE: recipe waffle-1.8.3-r0: task do_fetch: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe xz-5.8.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_configure: Started
NOTE: recipe xz-5.8.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe python3-mako-1.4.3-r0: task do_recipe_qa: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1845 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_fetch)
NOTE: Running setscene task 1074 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1075 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1077 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_recipe_qa_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_configure: Succeeded
NOTE: Running task 1846 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_compile)
NOTE: recipe piglit-1.0+gitr-r0: task do_recipe_qa: Succeeded
NOTE: Running task 1847 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_fetch)
NOTE: recipe python3-mako-1.4.3-r0: task do_fetch: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe waffle-1.8.3-r0: task do_fetch: Succeeded
NOTE: recipe python3-mako-1.4.3-r0: task do_fetch: Succeeded
NOTE: Running task 1848 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_unpack)
NOTE: Running task 1849 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_unpack)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_compile: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_fetch: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_compile: Succeeded
NOTE: Running task 1855 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_install)
NOTE: recipe waffle-1.8.3-r0: task do_unpack: Started
NOTE: recipe python3-mako-1.4.3-r0: task do_unpack: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 1079 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: recipe python3-mako-1.4.3-r0: task do_unpack: Succeeded
NOTE: Running task 1856 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_patch)
NOTE: recipe base-files-3.0.14-r0: task do_install: Started
NOTE: recipe waffle-1.8.3-r0: task do_create_recipe_spdx: Succeeded
NOTE: Running task 1857 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_create_recipe_spdx)
NOTE: recipe piglit-1.0+gitr-r0: task do_fetch: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: Running task 1858 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_unpack)
NOTE: recipe python3-mako-1.4.3-r0: task do_patch: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_create_recipe_spdx: Started
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe piglit-1.0+gitr-r0: task do_unpack: Started
NOTE: Running setscene task 1081 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata_setscene)
NOTE: recipe python3-mako-1.4.3-r0: task do_patch: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 1859 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_deploy_source_date_epoch)
NOTE: Running setscene task 1082 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1083 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe python3-mako-1.4.3-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Started
NOTE: recipe python3-mako-1.4.3-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_unpack: Succeeded
NOTE: Running setscene task 1086 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata_setscene)
NOTE: Running setscene task 1087 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 1088 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata_setscene)
NOTE: Running task 1860 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_patch)
NOTE: recipe base-files-3.0.14-r0: task do_install: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1863 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_package)
NOTE: recipe piglit-1.0+gitr-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 1089 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1090 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_populate_sysroot_setscene)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Started
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_patch: Succeeded
NOTE: recipe waffle-1.8.3-r0: task do_unpack: Succeeded
NOTE: Running task 1865 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_patch)
NOTE: Running task 1866 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_deploy_source_date_epoch)
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe waffle-1.8.3-r0: task do_patch: Started
NOTE: recipe python3-mako-1.4.3-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1095 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1097 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 1099 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1100 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe waffle-1.8.3-r0: task do_patch: Succeeded
NOTE: Running task 1881 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_deploy_source_date_epoch)
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe waffle-1.8.3-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1105 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 1107 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_recipe_qa_setscene)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 1109 of 1109 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe waffle-1.8.3-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 2367 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2438 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.4.bb:do_packagedata)
NOTE: Running task 2446 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2528 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 2664 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_package_write_rpm)
NOTE: recipe python3-mako-1.4.3-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe xz-5.8.4-r0: task do_packagedata: Started
NOTE: recipe waffle-1.8.3-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_package_write_rpm: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_unpack: Succeeded
NOTE: Running task 2666 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_patch)
NOTE: recipe piglit-1.0+gitr-r0: task do_patch: Started
NOTE: recipe xz-5.8.4-r0: task do_packagedata: Succeeded
NOTE: recipe python3-mako-1.4.3-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2689 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_configure)
NOTE: recipe waffle-1.8.3-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe python3-mako-1.4.3-r0: task do_configure: Started
NOTE: Running task 2690 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_configure)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe piglit-1.0+gitr-r0: task do_patch: Succeeded
NOTE: Running task 2691 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_configure)
NOTE: Running task 2692 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_deploy_source_date_epoch)
NOTE: Running task 2693 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_generate_toolchain_file)
NOTE: recipe waffle-1.8.3-r0: task do_configure: Started
NOTE: recipe python3-mako-1.4.3-r0: task do_configure: Succeeded
NOTE: Running task 2695 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_configure_ptest_base)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_configure: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_generate_toolchain_file: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_generate_toolchain_file: Succeeded
NOTE: recipe python3-mako-1.4.3-r0: task do_configure_ptest_base: Started
NOTE: recipe python3-mako-1.4.3-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 2696 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_compile)
NOTE: recipe piglit-1.0+gitr-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe python3-mako-1.4.3-r0: task do_compile: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Succeeded
NOTE: Running task 2697 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata)
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Started
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata unihash changed to 570c114e7136e01d53b00c60faf443779ca7fcdb2c2fbd405ddaba11406ca145
NOTE: recipe python3-mako-1.4.3-r0: task do_compile: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_package_write_rpm: Succeeded
NOTE: Running task 2708 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_compile_ptest_base)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_package_write_rpm unihash changed to 27531663049e277152679bbe14e7b529ea923449832e7a221c988e66aeb89491
NOTE: recipe python3-mako-1.4.3-r0: task do_compile_ptest_base: Started
NOTE: recipe python3-mako-1.4.3-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 2709 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_install)
NOTE: recipe python3-mako-1.4.3-r0: task do_install: Started
NOTE: recipe waffle-1.8.3-r0: task do_configure: Succeeded
NOTE: Running task 2710 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_compile)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_configure: Succeeded
NOTE: Running task 2711 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_compile)
NOTE: recipe waffle-1.8.3-r0: task do_compile: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_compile: Started
NOTE: recipe python3-mako-1.4.3-r0: task do_install: Succeeded
NOTE: Running task 2712 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_install_ptest_base)
NOTE: recipe python3-mako-1.4.3-r0: task do_install_ptest_base: Started
NOTE: recipe python3-mako-1.4.3-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 2713 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_package)
NOTE: Running task 2714 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_populate_sysroot)
NOTE: recipe waffle-1.8.3-r0: task do_compile: Succeeded
NOTE: recipe python3-mako-1.4.3-r0: task do_populate_sysroot: Started
NOTE: recipe python3-mako-1.4.3-r0: task do_package: Started
NOTE: Running task 2715 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_install)
NOTE: recipe waffle-1.8.3-r0: task do_install: Started
NOTE: recipe python3-mako-1.4.3-r0: task do_populate_sysroot: Succeeded
NOTE: recipe waffle-1.8.3-r0: task do_install: Succeeded
NOTE: Running task 2716 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_package)
NOTE: Running task 2717 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_populate_sysroot)
NOTE: recipe waffle-1.8.3-r0: task do_populate_sysroot: Started
NOTE: recipe waffle-1.8.3-r0: task do_package: Started
NOTE: recipe waffle-1.8.3-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 2718 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_prepare_recipe_sysroot)
NOTE: recipe piglit-1.0+gitr-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe python3-mako-1.4.3-r0: task do_package: Succeeded
NOTE: Running task 2719 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_packagedata)
NOTE: recipe python3-mako-1.4.3-r0: task do_packagedata: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 2720 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_configure)
NOTE: recipe python3-mako-1.4.3-r0: task do_packagedata: Succeeded
NOTE: Running task 2721 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_create_spdx)
NOTE: Running task 2722 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_package_write_ipk)
NOTE: recipe piglit-1.0+gitr-r0: task do_configure: Started
NOTE: Running task 2723 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_package_write_deb)
NOTE: Running task 2724 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_package_write_rpm)
NOTE: Running task 2725 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/python/python3-mako_1.4.3.bb:do_package_qa)
NOTE: recipe python3-mako-1.4.3-r0: task do_create_spdx: Started
NOTE: recipe python3-mako-1.4.3-r0: task do_package_write_ipk: Started
NOTE: recipe python3-mako-1.4.3-r0: task do_package_write_deb: Started
NOTE: recipe python3-mako-1.4.3-r0: task do_package_write_rpm: Started
NOTE: recipe python3-mako-1.4.3-r0: task do_package_qa: Started
NOTE: recipe python3-mako-1.4.3-r0: task do_create_spdx: Succeeded
NOTE: recipe waffle-1.8.3-r0: task do_package: Succeeded
NOTE: Running task 2726 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_packagedata)
NOTE: recipe python3-mako-1.4.3-r0: task do_package_write_ipk: Succeeded
NOTE: recipe waffle-1.8.3-r0: task do_packagedata: Started
NOTE: recipe python3-mako-1.4.3-r0: task do_package_write_deb: Succeeded
NOTE: recipe python3-mako-1.4.3-r0: task do_package_qa: Succeeded
NOTE: recipe python3-mako-1.4.3-r0: task do_package_write_rpm: Succeeded
NOTE: recipe waffle-1.8.3-r0: task do_packagedata: Succeeded
NOTE: Running task 2727 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_create_spdx)
NOTE: Running task 2728 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_package_write_ipk)
NOTE: Running task 2729 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_package_write_deb)
NOTE: Running task 2730 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_package_write_rpm)
NOTE: Running task 2731 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/waffle/waffle_1.8.3.bb:do_package_qa)
NOTE: recipe waffle-1.8.3-r0: task do_create_spdx: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_compile: Succeeded
NOTE: recipe waffle-1.8.3-r0: task do_package_write_ipk: Started
NOTE: Running task 2732 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_install)
NOTE: recipe waffle-1.8.3-r0: task do_package_write_deb: Started
NOTE: recipe waffle-1.8.3-r0: task do_package_write_rpm: Started
NOTE: recipe waffle-1.8.3-r0: task do_package_qa: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_install: Started
NOTE: recipe waffle-1.8.3-r0: task do_create_spdx: Succeeded
NOTE: recipe waffle-1.8.3-r0: task do_package_write_ipk: Succeeded
NOTE: recipe waffle-1.8.3-r0: task do_package_qa: Succeeded
NOTE: recipe waffle-1.8.3-r0: task do_package_write_deb: Succeeded
NOTE: recipe waffle-1.8.3-r0: task do_package_write_rpm: Succeeded
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_install: Succeeded
NOTE: Running task 2733 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_package)
NOTE: Running task 2734 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_populate_sysroot)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_populate_sysroot: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_populate_sysroot unihash changed to e156430f1bf30de2a128b0d92c427963530871948854eabd9a45111ea408de2b
NOTE: Setscene tasks completed
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package: Succeeded
NOTE: Running task 2735 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_packagedata)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_packagedata: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_packagedata: Succeeded
NOTE: Running task 2736 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_create_spdx)
NOTE: Running task 2737 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_package_write_ipk)
NOTE: Running task 2738 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_package_write_deb)
NOTE: Running task 2739 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_package_write_rpm)
NOTE: Running task 2740 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_package_qa)
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_create_spdx: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_write_ipk: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_write_deb: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_write_rpm: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_qa: Started
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_create_spdx: Succeeded
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_write_ipk: Succeeded
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_write_rpm: Succeeded
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_qa: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/mesa/mesa-demos_9.0.0.bb:do_package_qa unihash changed to f0c30d1ec72a21122c2d92e17158ae033cfa09456f0dae1e843582f9a26d0656
NOTE: recipe mesa-demos-9.0.0+git-r0: task do_package_write_deb: Succeeded
NOTE: recipe piglit-1.0+gitr-r0: task do_configure: Succeeded
NOTE: Running task 2741 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_compile)
NOTE: recipe piglit-1.0+gitr-r0: task do_compile: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_compile: Succeeded
NOTE: Running task 2742 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_install)
NOTE: recipe piglit-1.0+gitr-r0: task do_install: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_install: Succeeded
NOTE: Running task 2743 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_package)
NOTE: Running task 2744 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_populate_sysroot)
NOTE: recipe piglit-1.0+gitr-r0: task do_package: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_populate_sysroot: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_populate_sysroot: Succeeded
NOTE: recipe piglit-1.0+gitr-r0: task do_package: Succeeded
NOTE: Running task 2745 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_packagedata)
NOTE: recipe piglit-1.0+gitr-r0: task do_packagedata: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_packagedata: Succeeded
NOTE: Running task 2746 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_create_spdx)
NOTE: Running task 2747 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_package_write_ipk)
NOTE: Running task 2748 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_package_write_deb)
NOTE: Running task 2749 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_package_write_rpm)
NOTE: Running task 2750 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_package_qa)
NOTE: recipe piglit-1.0+gitr-r0: task do_create_spdx: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_package_write_ipk: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_package_write_deb: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_package_write_rpm: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_package_qa: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_package_write_ipk: Succeeded
NOTE: recipe piglit-1.0+gitr-r0: task do_package_write_deb: Succeeded
NOTE: recipe piglit-1.0+gitr-r0: task do_create_spdx: Succeeded
NOTE: Running task 2751 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_create_package_spdx)
NOTE: recipe piglit-1.0+gitr-r0: task do_create_package_spdx: Started
NOTE: recipe piglit-1.0+gitr-r0: task do_package_qa: Succeeded
NOTE: recipe piglit-1.0+gitr-r0: task do_create_package_spdx: Succeeded
NOTE: recipe piglit-1.0+gitr-r0: task do_package_write_rpm: Succeeded
NOTE: Running noexec task 2752 of 2752 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-graphics/piglit/piglit_git.bb:do_build)
NOTE: Tasks Summary: Attempted 2752 tasks of which 2663 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds

Summary: There were 34 ERROR messages, returning a non-zero exit code.
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-src went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-dbg went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package liblzma went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-ptest went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-staticdev went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-dev went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-doc went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-ca went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-cs went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-da went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-de went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-eo went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-es went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-fi went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-fr went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-hr went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-hu went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-it went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-ka went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-ko went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-nl went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-pl went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-pt went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-pt-br went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-ro went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-sr went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-sv went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-tr went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-uk went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-vi went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-zh-cn went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz-locale-zh-tw went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: QA Issue: Package version for package xz went backwards which would break package feeds (from 0:5.8.5-r0 to 0:5.8.4-r0) [version-going-backwards]
ERROR: xz-5.8.4-r0 do_packagedata_setscene: Fatal QA errors were found, failing task.

--===============3209979097477571808==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/piglit: SRC_URI changed from "git://gitlab.freedesktop.org/mesa/piglit.git;protocol=https;branch=main file://0002-cmake-use-proper-WAYLAND_INCLUDE_DIRS-variable.patch file://0003-tests-util-piglit-shader.c-do-not-hardcode-build-pat.patch file://0001-CMakeLists.txt-do-not-obtain-wayland-scanner-path-fr.patch file://0001-tests-no_error.py-modify-_command-and-not-command.patch file://0001-tests-serializer-reproducible_mtime-should-be-an-int.patch file://0001-shader_runner-Keep-strchr-result-const.patch" to "git://gitlab.freedesktop.org/mesa/piglit.git;protocol=https;branch=main file://0002-cmake-use-proper-WAYLAND_INCLUDE_DIRS-variable.patch file://0003-tests-util-piglit-shader.c-do-not-hardcode-build-pat.patch file://0001-CMakeLists.txt-do-not-obtain-wayland-scanner-path-fr.patch file://0001-tests-no_error.py-modify-_command-and-not-command.patch file://0001-tests-serializer-reproducible_mtime-should-be-an-int.patch"
packages/x86-64-v3-poky-linux/piglit/piglit-bash-completion: PKGV changed from 1.0+gitr0+f73c2b554e to 1.0+gitr0+21277332cb
packages/x86-64-v3-poky-linux/piglit/piglit-dbg: PKGV changed from 1.0+gitr0+f73c2b554e to 1.0+gitr0+21277332cb
packages/x86-64-v3-poky-linux/piglit/piglit-dev: PKGV changed from 1.0+gitr0+f73c2b554e to 1.0+gitr0+21277332cb
packages/x86-64-v3-poky-linux/piglit/piglit-dev: RRECOMMENDS: removed "piglit (['= 1.0+gitr0+f73c2b554e-r0'])", added "piglit (['= 1.0+gitr0+21277332cb-r0'])"
packages/x86-64-v3-poky-linux/piglit/piglit-doc: PKGV changed from 1.0+gitr0+f73c2b554e to 1.0+gitr0+21277332cb
packages/x86-64-v3-poky-linux/piglit/piglit-locale: PKGV changed from 1.0+gitr0+f73c2b554e to 1.0+gitr0+21277332cb
packages/x86-64-v3-poky-linux/piglit/piglit-src: PKGV changed from 1.0+gitr0+f73c2b554e to 1.0+gitr0+21277332cb
packages/x86-64-v3-poky-linux/piglit/piglit-staticdev: RDEPENDS: removed "piglit-dev (['= 1.0+gitr0+f73c2b554e-r0'])", added "piglit-dev (['= 1.0+gitr0+21277332cb-r0'])"
packages/x86-64-v3-poky-linux/piglit/piglit-staticdev: PKGV changed from 1.0+gitr0+f73c2b554e to 1.0+gitr0+21277332cb
packages/x86-64-v3-poky-linux/piglit/piglit: FILELIST: added "/usr/lib/piglit/bin/ext_multisampled_render_to_texture-framebuffer-targets /usr/lib/piglit/tests/spec/ovr_multiview2/compiler/es-300-view-id.frag /usr/lib/piglit/bin/ovr_multiview-render-gles /usr/lib/piglit/tests/spec/glsl-es-3.10/execution/cs-ubo-offset-loaded-in-nonuniform-control-flow.shader_test /usr/lib/piglit/bin/arb_sync-old-sync /usr/lib/piglit/bin/glx-read-back-after-swap /usr/lib/piglit/bin/ext_multisampled_render_to_texture-api-errors /usr/lib/piglit/bin/ext_multisampled_render_to_texture2-depth-texture-partial-clear /usr/lib/piglit/bin/ext_transform_feedback-render-to-texture-with-xfb-varyings /usr/lib/piglit/bin/ovr_multiview-draw-errors-gles /usr/lib/piglit/bin/ext_multisampled_render_to_texture2-mrt /usr/lib/piglit/bin/gl-1.0-edgeflag-feedback /usr/lib/piglit/bin/ext_framebuffer_multisample-depth-blit-after-fast-clear /usr/lib/piglit/bin/ovr_multiview-api-gles /usr/lib/piglit/bin/ext_multisampled_render_to_
 texture2-depth-stencil-texture /usr/lib/piglit/bin/ext_multisampled_render_to_texture2-depth-renderbuffer-preserved /usr/lib/piglit/bin/gl-1.0-front-back-interleave /usr/lib/piglit/bin/ext_multisampled_render_to_texture-implicit-resolve /usr/lib/piglit/bin/ext_mesh_shader-continue-after-resolve /usr/lib/piglit/bin/arb_clear_texture-compute-image-store /usr/lib/piglit/tests/spec/ovr_multiview/compiler/es-300-other-static-dependence.vert /usr/lib/piglit/bin/gl-1.0-read-front-after-swap /usr/lib/piglit/bin/gl-1.0-lighting-state-updates /usr/lib/piglit/bin/ext_multisampled_render_to_texture-depth-stencil /usr/lib/piglit/bin/tc-renderpass-info /usr/lib/piglit/bin/ovr_multiview2-render-gles /usr/lib/piglit/bin/arb_sync-wait-completes /usr/lib/piglit/bin/ovr_multiview-draw-errors /usr/lib/piglit/tests/spec/glsl-es-3.10/execution/cs-if-loop-value-after-divergent-exit.shader_test /usr/lib/piglit/bin/ext_transform_feedback-primgen-clear /usr/lib/piglit/bin/gl-1.0-begin-end-line-loop /usr/lib/
 piglit/tests/spec/ovr_multiview/compiler/es-300-view-id-without-extension.vert /usr/lib/piglit/bin/ext_multisampled_render_to_texture-draw-after-other-framebuffer /usr/lib/piglit/tests/spec/arb_vertex_program/vp-arl-state-const-array.shader_test /usr/lib/piglit/bin/glx-fbconfig-main-types /usr/lib/piglit/bin/ext_multisampled_render_to_texture-completeness /usr/lib/piglit/bin/ext_multisampled_render_to_texture2-api /usr/lib/piglit/bin/egl-shared-genbuffers-churn /usr/lib/piglit/bin/arb_vertex_buffer_object-subdata-after-format-change /usr/lib/piglit/bin/ovr_multiview2-render /usr/lib/piglit/tests/spec/glsl-es-1.00/execution/fs-texture-phi-live-source.shader_test /usr/lib/piglit/tests/spec/ovr_multiview/compiler/es-300-view-id.vert /usr/lib/piglit/bin/glx-front-flush-after-swap /usr/lib/piglit/tests/spec/glsl-es-3.00/execution/fs-texture-phi-live-source.shader_test /usr/lib/piglit/tests/spec/glsl-es-3.10/execution/cs-ubo-offset-shared-subexpressions.shader_test /usr/lib/piglit/bin/ovr
 _multiview_multisampled_render_to_texture-render /usr/lib/piglit/bin/ext_multisampled_render_to_texture-valid-usage /usr/lib/piglit/tests/spec/glsl-es-3.00/execution/fs-texture-phi-divergent-if.shader_test /usr/lib/piglit/bin/ext_multisampled_render_to_texture-render /usr/lib/piglit/bin/ovr_multiview_multisampled_render_to_texture-api /usr/lib/piglit/bin/gl-3.0-builtin-uniform-updates /usr/lib/piglit/bin/arb_sync-sync-churn /usr/lib/piglit/bin/arb_copy_image-copy-then-blend /usr/lib/piglit/bin/ovr_multiview-api /usr/lib/piglit/tests/spec/ovr_multiview2/compiler/es-300-other-static-dependence.vert /usr/lib/piglit/bin/ext_multisampled_render_to_texture-queries /usr/lib/piglit/bin/egl-arb-sync-shared-context /usr/lib/piglit/bin/tex3d-over-1gb /usr/lib/piglit/bin/arb_sync-flush-readback /usr/lib/piglit/bin/texsubimage-row-length-bounds /usr/lib/piglit/bin/ext_image_dma_buf_import-sample_p010-csc /usr/lib/piglit/bin/ovr_multiview-render /usr/lib/piglit/bin/array-element-after-draw /usr/l
 ib/piglit/bin/ext_image_dma_buf_import-sample_p012-csc /usr/lib/piglit/bin/arb_framebuffer_object-read-after-sampled-redraw /usr/lib/piglit/bin/ext_multisampled_render_to_texture2-valid-usage /usr/lib/piglit/bin/gl-1.5-gen-buffers-unique"
packages/x86-64-v3-poky-linux/piglit/piglit: PKGV changed from 1.0+gitr0+f73c2b554e to 1.0+gitr0+21277332cb
packages/x86-64-v3-poky-linux/piglit/piglit: PKGSIZE changed from 2060441955 to 2061611823 (+0%)

--===============3209979097477571808==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/piglit/piglit-bash-completion: PKGV changed from 1.0+gitr0+f73c2b554e to 1.0+gitr0+21277332cb
packages/x86-64-v3-poky-linux/piglit/piglit-dbg: PKGV changed from 1.0+gitr0+f73c2b554e to 1.0+gitr0+21277332cb
packages/x86-64-v3-poky-linux/piglit/piglit-dev: PKGV changed from 1.0+gitr0+f73c2b554e to 1.0+gitr0+21277332cb
packages/x86-64-v3-poky-linux/piglit/piglit-dev: RRECOMMENDS: removed "piglit (['= 1.0+gitr0+f73c2b554e-r0'])", added "piglit (['= 1.0+gitr0+21277332cb-r0'])"
packages/x86-64-v3-poky-linux/piglit/piglit-doc: PKGV changed from 1.0+gitr0+f73c2b554e to 1.0+gitr0+21277332cb
packages/x86-64-v3-poky-linux/piglit/piglit-locale: PKGV changed from 1.0+gitr0+f73c2b554e to 1.0+gitr0+21277332cb
packages/x86-64-v3-poky-linux/piglit/piglit-src: PKGV changed from 1.0+gitr0+f73c2b554e to 1.0+gitr0+21277332cb
packages/x86-64-v3-poky-linux/piglit/piglit-staticdev: RDEPENDS: removed "piglit-dev (['= 1.0+gitr0+f73c2b554e-r0'])", added "piglit-dev (['= 1.0+gitr0+21277332cb-r0'])"
packages/x86-64-v3-poky-linux/piglit/piglit-staticdev: PKGV changed from 1.0+gitr0+f73c2b554e to 1.0+gitr0+21277332cb
packages/x86-64-v3-poky-linux/piglit/piglit: PKGV changed from 1.0+gitr0+f73c2b554e to 1.0+gitr0+21277332cb
packages/x86-64-v3-poky-linux/piglit/piglit: FILELIST: added "/usr/lib/piglit/bin/ovr_multiview-api /usr/lib/piglit/bin/ext_image_dma_buf_import-sample_p010-csc /usr/lib/piglit/bin/ext_image_dma_buf_import-sample_p012-csc /usr/lib/piglit/bin/ovr_multiview-api-gles /usr/lib/piglit/tests/spec/glsl-es-3.10/execution/cs-ubo-offset-shared-subexpressions.shader_test /usr/lib/piglit/bin/ext_framebuffer_multisample-depth-blit-after-fast-clear /usr/lib/piglit/bin/gl-1.5-gen-buffers-unique /usr/lib/piglit/bin/arb_copy_image-copy-then-blend /usr/lib/piglit/bin/glx-fbconfig-main-types /usr/lib/piglit/bin/ext_multisampled_render_to_texture-valid-usage /usr/lib/piglit/bin/tc-renderpass-info /usr/lib/piglit/bin/ext_transform_feedback-render-to-texture-with-xfb-varyings /usr/lib/piglit/bin/tex3d-over-1gb /usr/lib/piglit/bin/ext_multisampled_render_to_texture-implicit-resolve /usr/lib/piglit/bin/gl-1.0-front-back-interleave /usr/lib/piglit/bin/texsubimage-row-length-bounds /usr/lib/piglit/bin/gl-3.0-
 builtin-uniform-updates /usr/lib/piglit/bin/ext_multisampled_render_to_texture-draw-after-other-framebuffer /usr/lib/piglit/bin/ext_multisampled_render_to_texture-completeness /usr/lib/piglit/tests/spec/glsl-es-3.10/execution/cs-ubo-offset-loaded-in-nonuniform-control-flow.shader_test /usr/lib/piglit/bin/ovr_multiview-render /usr/lib/piglit/bin/arb_sync-wait-completes /usr/lib/piglit/bin/arb_vertex_buffer_object-subdata-after-format-change /usr/lib/piglit/bin/ovr_multiview_multisampled_render_to_texture-render /usr/lib/piglit/bin/ext_multisampled_render_to_texture2-mrt /usr/lib/piglit/bin/arb_sync-sync-churn /usr/lib/piglit/bin/arb_sync-flush-readback /usr/lib/piglit/tests/spec/ovr_multiview2/compiler/es-300-view-id.frag /usr/lib/piglit/bin/egl-arb-sync-shared-context /usr/lib/piglit/bin/ext_multisampled_render_to_texture-queries /usr/lib/piglit/bin/ext_multisampled_render_to_texture2-depth-renderbuffer-preserved /usr/lib/piglit/bin/glx-front-flush-after-swap /usr/lib/piglit/bin/arb
 _sync-old-sync /usr/lib/piglit/bin/ext_multisampled_render_to_texture-api-errors /usr/lib/piglit/bin/ext_multisampled_render_to_texture-framebuffer-targets /usr/lib/piglit/bin/ovr_multiview-render-gles /usr/lib/piglit/bin/gl-1.0-lighting-state-updates /usr/lib/piglit/bin/ovr_multiview-draw-errors /usr/lib/piglit/bin/gl-1.0-read-front-after-swap /usr/lib/piglit/bin/arb_clear_texture-compute-image-store /usr/lib/piglit/bin/array-element-after-draw /usr/lib/piglit/tests/spec/ovr_multiview/compiler/es-300-view-id-without-extension.vert /usr/lib/piglit/bin/ovr_multiview-draw-errors-gles /usr/lib/piglit/bin/ext_multisampled_render_to_texture2-valid-usage /usr/lib/piglit/bin/ovr_multiview2-render-gles /usr/lib/piglit/tests/spec/glsl-es-1.00/execution/fs-texture-phi-live-source.shader_test /usr/lib/piglit/tests/spec/glsl-es-3.00/execution/fs-texture-phi-live-source.shader_test /usr/lib/piglit/bin/ext_transform_feedback-primgen-clear /usr/lib/piglit/tests/spec/ovr_multiview/compiler/es-300-v
 iew-id.vert /usr/lib/piglit/tests/spec/glsl-es-3.00/execution/fs-texture-phi-divergent-if.shader_test /usr/lib/piglit/bin/ext_multisampled_render_to_texture2-depth-stencil-texture /usr/lib/piglit/bin/ext_multisampled_render_to_texture2-api /usr/lib/piglit/bin/ext_multisampled_render_to_texture2-depth-texture-partial-clear /usr/lib/piglit/bin/arb_framebuffer_object-read-after-sampled-redraw /usr/lib/piglit/bin/ext_multisampled_render_to_texture-render /usr/lib/piglit/bin/gl-1.0-edgeflag-feedback /usr/lib/piglit/bin/egl-shared-genbuffers-churn /usr/lib/piglit/bin/ovr_multiview_multisampled_render_to_texture-api /usr/lib/piglit/bin/ext_multisampled_render_to_texture-depth-stencil /usr/lib/piglit/tests/spec/arb_vertex_program/vp-arl-state-const-array.shader_test /usr/lib/piglit/bin/ext_mesh_shader-continue-after-resolve /usr/lib/piglit/tests/spec/ovr_multiview/compiler/es-300-other-static-dependence.vert /usr/lib/piglit/bin/ovr_multiview2-render /usr/lib/piglit/bin/gl-1.0-begin-end-line
 -loop /usr/lib/piglit/tests/spec/glsl-es-3.10/execution/cs-if-loop-value-after-divergent-exit.shader_test /usr/lib/piglit/tests/spec/ovr_multiview2/compiler/es-300-other-static-dependence.vert /usr/lib/piglit/bin/glx-read-back-after-swap"

--===============3209979097477571808==--
