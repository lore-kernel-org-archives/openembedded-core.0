Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10820.1798366211520241306
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 02:10:12 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=ApATQKJK;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1798366207; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=PVxMe4ErUVvFRl5t2UFrls+C9OOAmbBtR4kJctbinRh6FqHhCj6CauwmO9hqdfvx4fOhRVXE+mSWU2OifFtMd2oVRgTwVwVmKBN3dtKUPvmfUmALBTW5cWY5uzUp1FT6mi5fkhwvKTl6fpUNbYkU3wG0hMAZE9Rwb4NS4BJ2ebg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798366207; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=954fUb1UkubwHpAUJW0ZxFBj9EGRv5EEaEc+jP09hs4=; 
	b=VRWscWBWHJHKYSANjWoW+HiD3ltxODJIvxULYjZvLIgAN3TGuHtq35bv2cJDeu9RCJ06NJGwKwp/3fsMOTvXVkEdgGMiitONBiOAz7TaM7ps70+WJzK+gm12Pv1uAE4rP7VHbgZecpJbzzu4xEEWadF4w5HTPqJEuzQ7KLtnsM8=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=ApATQKJKHEL5CawkMm3gnTOSiLrffQW2Hi/ZkKbwA/acsEU7cfcnyo0nORfQz9c7/shwsnaRA2Bb5Y4NesqQmzgQzwoefE4zwTNcwtOHTQk2HFwQwAAHiWE2nHt4mpwRrwhbOdP1AaDVhWu7wyzGPLbJR4n+w2f9sdYlJQ4gVBw=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=954fUb1UkubwHpAUJW0ZxFBj9EGRv5EEaEc+jP09hs4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798366205155572.9049097627341;
	Sun, 27 Dec 2026 15:40:05 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH v2 9/9] glslang: upgrade 1.4.363.0 -> 1.4.370.0
Date: Sun, 27 Dec 2026 15:39:47 +0530
Message-ID: <20261227100954.22351-10-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227100954.22351-1-saini.naveen@zohomail.in>
References: <20261227100954.22351-1-saini.naveen@zohomail.in>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 10:10:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253722
Content-Type: text/plain; charset="utf-8"

Changelog:
d1af4663 Update CHANGES for 16.7.0
3a760a48 add swizzled load coverage to descriptor heap swizzle test
4a21bc93 fix swizzled store through a descriptor heap access chain
6a87fda0 Emit debug info for new types introduced by cooperative matrix 2
7b706f9a Add GL_AMDX_multi_level_acceleration_structure support
c5cc7f5e kokoro: Add docker container properties and any required script updates for Kokoro Instances migration
38817c49 Do not leak -pthread to consumers
2a060ba7 Bump lukka/get-cmake from 4.5.0 to 4.5.1
3a5c3e51 Bump github/codeql-action/upload-sarif from 4.39.3 to 4.39.5
291d8391 Bump lukka/get-cmake from 4.4.5 to 4.5.0
913bc444 keep preprocessor elsetracker non-negative on unmatched #endif
8ec2946c reject case and default labels outside a switch in HLSL
61ab1b9b Bump ossf/scorecard-action from 2.5.0 to 2.6.0
8a032d2b Bump hendrikmuhs/ccache-action from 1.2.25 to 1.2.26
01b0cecd Fold constant arithmetic in descriptor heap layouts
bc9b47aa reject multiple semantics on one HLSL declaration
6334e154 Fix invalid OpBufferPointerEXT before samper and texture in structured heap
5d525ee3 Fix TType::deepCopy for SPIR-V type parameters⁠
9dbe42fa Fix 8/16-bit cross-type constructors when only storage extensions are enabled.
a93b6cf1 Test cooperative matrix selection and phi generation
7db07e59 reject nested function definitions in HLSL
b954d8e7 saturate out-of-range float to int conversion in promoteConstantUnion
a830a791 Add Windows ARM64 to CI and CD workflows
368d8c39 Bump hendrikmuhs/ccache-action from 1.2.24 to 1.2.25
11265bd8 Fix invalid SPIR-V for spec-constant initializers with debug info
a9f1cd27 reject out-of-range HLSL vector and matrix template sizes
dfd5c8a6 Fix GLSL_EXT_structured_descriptor_heap check for unsized arrays
385445a8 Check for a failed copy-up in makeEditable
39099632 Fix SPIRV execution mode repeat declarations
4d8b0ab1 Split up GLSL_EXT_structured_descriptor_heap tests
ede56a79 guard disassembler death tests with GTEST_HAS_DEATH_TEST
13cac38b reject truncated instructions in SPIR-V disassembler
1def1d57 fix empty debug scope stack access when HLSL entry point is missing (#4498)
ff6ad3c7 fix preTokenStack overflow in HlslTokenStream::recedeToken
7275e111 fix indexStructBufferContent on arrays of structured buffers
69885aac Fix descriptor heap test results
b2e081c8 fix the issue GLSL_EXT_structured_descriptor_heap with scalar produces nonsense with no warning/error
b411a8fb fix the issue GL_EXT_structured_descriptor_heap using Int8 instead of OffsetIdEXT
44ef7454 Bump github/codeql-action/upload-sarif from 4.39.1 to 4.39.3
974e7efe Bump softprops/action-gh-release from 3.0.3 to 3.0.4
83f75db6 Remove rectangle sampler/image functions when compiling for Vulkan
4c538de3 Remove uses of Rect samplers from Vulkan tests
f02455d4 Add OpenGL-SPIRV versions of tests that use Rect samplers
c9fc6559 Fix descriptor heap source names and non-semantic debug information (#4484)
9e78d9ff Require interacting extensions for SER motion and position functions
84bf83fd reject mismatched Append() argument in HLSL finalizeAppendMethods
e2e8c812 fix null deref on non-symbol operand in coopMatMulAdd diagnostics
6e1d2e69 reject struct type parameter in typeParametersCheck
1309390f build: Move TType copy and comparison functions
95b29cb9 Bump lukka/get-cmake from 4.4.4 to 4.4.5
e627eae3 build: Move TType vtable
ff5d9459 build: Move logic to SymbolTable.cpp
b93de9f4 build: Move getCompleteString to source file
e7917c4f Document Y inversion in the C interface
3a9fea4d Document TShader::setInvertY behavior
64086a26 fix oob read folding mixed long vector and vector operands
b71e347c Declare motion blur and position fetch capabilities for hit object ops
1e38440e fix empty member debug info read in heap image wrapper struct
563a56e9 Fix ternary integer size and sign mismatches
507fbdef ci: update ubuntu runners to 26.04
13f219a6 Fix warning about adding different enum types (#4496)
9acb994e Bump github/codeql-action/upload-sarif from 4.39.0 to 4.39.1
a37cfbe3 Bump actions/setup-python from 7.0.0 to 7.1.0
11a80143 fix null deref typing coopvec and long vector builtin call results (#4489)
ed883c73 Add regression coverage for explicit descriptor sizes (#4472)
fe24c946 reject non-struct template type in HLSL TextureBuffer
24652251 Use size_t for array counts in extension checks
b154702a fix null deref on unnamed HLSL entry point parameter
e2bb1063 Initialize coopvecNV and longVector in the block reference TType constructor
5a0d6250 fix null deref on spec-constant expression in spirv_execution_mode_id
d71180ea require constant matrixLayout in coopMatLoad/coopMatStore
73b25650 Fix Test/spv.ext.RayConstants.rgen
1cbe7141 Bump github/codeql-action/upload-sarif from 4.38.3 to 4.39.0
bb3021cf Bump ossf/scorecard-action from 2.4.4 to 2.5.0
024d07d6 bounds-check string operand in SPIR-V disassembler
5cf91e73 reject mismatched requirement list in makeSpirvRequirement
8b68880b prevent invalid stores when use GLSL_EXT_structured_descriptor_heap.
4b626a04 Reject reads of mesh shader outputs under GL_EXT_mesh_shader
43c384bf Fix Uniform storage class for buffer_type uniform descriptors
2fbed5e1 Fix HLSL parser SEGV on malformed array specifier (#4443)
8c90c518 Bump github/codeql-action/upload-sarif from 4.38.2 to 4.38.3
1ff2b1a9 Bump actions/upload-artifact from 7.0.1 to 7.0.2
78ff51b7 Bump lukka/get-cmake from 4.4.2 to 4.4.4
79c91f37 Reject taskPayloadSharedEXT on declarations without a variable (#4450)
c97e126b Handle spirv_literal operands in spirv_instruction with a set (#4454)
37b5bd72 Fix some edge cases with vk memory model and memory qualifiers
9a1dc751 Allow location on inputs and outputs at any version when generating SPIR-V
ef01d8b8 fix signed overflow reading the #version number in scanVersion
23baa3f7 Fix absolute include paths in DirStackFileIncluder
e0735231 Add SPIR-V debug option to emit only the source file name
b79d769a Add halfBitsToUint16 cases to the halfBitsToInt16 test
340bea6e Add gl_out[].gl_ViewportIndex and gl_Layer for GL_NV_viewport_array2
2345014d Allow unsized descriptor heap arrays on ES
852c34d3 Add integer sampler overloads of the texture footprint functions
2ba07bca Add ballotAMD from GL_AMD_gcn_shader
735adafc Fix the f16vec3 overload of halfBitsToInt16
09cfe5ce validate createTensorLayoutNV/createTensorViewNV arguments
8ba5ca7c Fix null deref in HLSL parser after post-increment/decrement of a non-lvalue
c8095022 fix null deref on non-constant numthreads argument
c0e1dbb6 Bump github/codeql-action/upload-sarif from 4.38.1 to 4.38.2
2ff6f609 Allow sampler and image assignment under GL_ARB_bindless_texture
d90fa52f Key the bindless out parameter rule on the extension
ba69da8d Don't crash converting a sampler to uvec2
aa9159b8 Add warning for muliptle local_size
ca70aa31 Reject constant_id on a specialization constant computed from others
e2a8cf8e CONTRIBUTING file changes
3b175414 reject non-constant spirv_type parameter in makeSpirvTypeParameters
0867e486 guard non-symbol l-value base in l/rValueErrorCheck
b11e1619 Bump github/codeql-action/upload-sarif from 4.38.0 to 4.38.1
54947913 Add GL_EXT_clip_cull_distance and GL_ARB_cull_distance
ed086d00 Record an extension used under "#extension all : warn"
332039f9 Fix member extension lists after redeclaring an instance-named block
2d0f1968 Don't emit OpUConvert for spec constants before SPIR-V 1.4
31b9aacf Check error message formats with the printf format attribute
202658c4 Drop extra arguments after empty error message formats
310aeb18 Don't use non-literal strings as error message formats
81f3df51 Emit spec constant && and || as OpSpecConstantOp
b44e6091 Fix format specifier for 64-bit index in error messages
37cf206d validate saturatedConvertEXT argument count
0f99286a Mangle buffer reference types by block name
4377dfa0 Bump github/codeql-action/upload-sarif from 4.37.9 to 4.38.0
516724d9 Fix xfb size computation losing 32-bit-ness through arrays
4702cf62 Accumulate nontemporal in CoherentFlags::operator|=
59c4e114 Fix Volatile not being passed into to RT loads

Signed-off-by: Naveen Saini <saini.naveen@zohomail.in>
---
 .../glslang/{glslang_1.4.363.0.bb => glslang_1.4.370.0.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/glslang/{glslang_1.4.363.0.bb => glslang_1.4.370.0.bb} (96%)

diff --git a/meta/recipes-graphics/glslang/glslang_1.4.363.0.bb b/meta/recipes-graphics/glslang/glslang_1.4.370.0.bb
similarity index 96%
rename from meta/recipes-graphics/glslang/glslang_1.4.363.0.bb
rename to meta/recipes-graphics/glslang/glslang_1.4.370.0.bb
index 1a92e89564..a3b2822c83 100644
--- a/meta/recipes-graphics/glslang/glslang_1.4.363.0.bb
+++ b/meta/recipes-graphics/glslang/glslang_1.4.370.0.bb
@@ -8,7 +8,7 @@ HOMEPAGE = "https://www.khronos.org/opengles/sdk/tools/Reference-Compiler"
 LICENSE = "Apache-2.0 AND BSD-2-Clause AND BSD-3-Clause AND MIT AND GPL-3.0-or-later WITH Bison-exception-2.2"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=50ff9d0fcde2d5b953ebe431c48e34e3"
 
-SRCREV = "e1b562a8bed273a02f30b59b66a5d499793cede5"
+SRCREV = "d1af4663be4afac702c852479b233a93272165b9"
 SRC_URI = "git://github.com/KhronosGroup/glslang.git;protocol=https;branch=main;tag=vulkan-sdk-${PV} \
            file://0001-generate-glslang-pkg-config.patch \
            "
-- 
2.43.0

