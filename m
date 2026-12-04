Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2357.1796365637135423494
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 22:27:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=I5aPgmKy;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=oAQf4MLD;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a23fbc5250-be2ac13d-634f-4f9e-84ed-2a447bb51527-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796365636;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=1cLsBxB75oCr7KI2OOYJsjFi/ddiyz7kCnQzFdGnTyc=;
	b=I5aPgmKy+b1Ot3elzLhluAw5x7d8wfOGgnWE98XD4UprVSiVVZ7OAkcRh4tDUeXy
	XWPRGbCW9pC56pOMBt9NJ7lsAnqbmstjjkoh21rhoIccGjQ7eHT0okvdqHW7HrRu2BG
	5TvFZSwYiSUqHAnXFxvbxqae9C/VUDMJ9NDY53n4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796365636;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=1cLsBxB75oCr7KI2OOYJsjFi/ddiyz7kCnQzFdGnTyc=;
	b=oAQf4MLDHIPDAS/K0Ba4y0uoxmDF6NlKT64X2j7+wHvkwY+fKWJIGbJffu6EmYBV
	GeGRNEhb+8QJBzFzgx9vfLmsKLTLqL6HrvVkpWVTxWfpIzfF8NmGcot6ayDgaCcWrXg
	6ceGevto/RfFAPJZeqH/vABvSt0Y8pXNMbfRZsY0=
Content-Type: multipart/mixed; boundary="===============1364336014234012609=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>, 
	Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-cryptography-vectors,python3-cryptography: upgrading to
 51.0.1 SUCCEEDED
Message-ID: <010101a23fbc5250-be2ac13d-634f-4f9e-84ed-2a447bb51527-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 06:27:16 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 06:27:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251922

--===============1364336014234012609==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-cryptography-vectors,python3-cryptography* to *51.0.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-cryptography-vectors-python3-cryptography-up.patch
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
From b49a2885e5a1cadbf5a192752b03a06d50ec22fb Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 05:15:49 +0000
Subject: [PATCH] python3-cryptography-vectors,python3-cryptography: upgrade
 50.0.2 -> 51.0.1

51.0.1 - 2026-12-03
~~~~~~~~~~~~~~~~~~~

51.0.0 - 2026-12-01
~~~~~~~~~~~~~~~~~~~

  Credit to **@X1AOxiang** for reporting the issue. **CVE-2026-69247**
---
 .../python/python3-cryptography-common.inc    |  2 +-
 .../python/python3-cryptography-crates.inc    | 82 ++++++++++---------
 .../python/python3-cryptography-vectors.bb    |  4 +-
 ...ject.toml-relax-uv_build-upper-bound.patch | 29 -------
 .../python/python3-cryptography.bb            | 40 ++++++++-
 ...-on-AEAD-finalize-failure-regardless.patch | 53 ------------
 ...toml-remove-benchmark-disable-option.patch |  6 +-
 7 files changed, 84 insertions(+), 132 deletions(-)
 delete mode 100644 meta/recipes-devtools/python/python3-cryptography-vectors/0001-pyproject.toml-relax-uv_build-upper-bound.patch
 delete mode 100644 meta/recipes-devtools/python/python3-cryptography/0001-Raise-InvalidTag-on-AEAD-finalize-failure-regardless.patch

diff --git a/meta/recipes-devtools/python/python3-cryptography-common.inc b/meta/recipes-devtools/python/python3-cryptography-common.inc
index 37bac765d0..a62ce15bbf 100644
--- a/meta/recipes-devtools/python/python3-cryptography-common.inc
+++ b/meta/recipes-devtools/python/python3-cryptography-common.inc
@@ -3,4 +3,4 @@
 #
 # Additionally AUH will detect that they share this .inc file and
 # perform a lockstep upgrade for both.
-PV = "50.0.2"
+PV = "51.0.1"
diff --git a/meta/recipes-devtools/python/python3-cryptography-crates.inc b/meta/recipes-devtools/python/python3-cryptography-crates.inc
index 91e910e711..eb0952d849 100644
--- a/meta/recipes-devtools/python/python3-cryptography-crates.inc
+++ b/meta/recipes-devtools/python/python3-cryptography-crates.inc
@@ -2,69 +2,71 @@
 
 # from Cargo.lock
 SRC_URI += " \
-    crate://crates.io/asn1/0.24.1 \
-    crate://crates.io/asn1_derive/0.24.1 \
-    crate://crates.io/base64/0.23.0 \
-    crate://crates.io/bitflags/2.13.1 \
-    crate://crates.io/cc/1.4.0 \
-    crate://crates.io/cfg-if/1.0.4 \
-    crate://crates.io/find-msvc-tools/0.1.9 \
+    crate://crates.io/asn1/0.25.1 \
+    crate://crates.io/asn1_derive/0.25.1 \
+    crate://crates.io/base64/0.23.1 \
+    crate://crates.io/bitflags/2.13.2 \
+    crate://crates.io/cc/1.12.0 \
+    crate://crates.io/cfg-if/1.0.5 \
+    crate://crates.io/find-msvc-tools/0.1.16 \
     crate://crates.io/foreign-types/0.3.2 \
     crate://crates.io/foreign-types-shared/0.1.1 \
     crate://crates.io/heck/0.5.0 \
-    crate://crates.io/itoa/1.0.18 \
-    crate://crates.io/libc/0.2.189 \
+    crate://crates.io/itoa/1.0.19 \
+    crate://crates.io/libc/0.2.191 \
     crate://crates.io/once_cell/1.21.4 \
-    crate://crates.io/openssl/0.10.81 \
+    crate://crates.io/openssl/0.10.82 \
     crate://crates.io/openssl-macros/0.1.1 \
-    crate://crates.io/openssl-sys/0.9.117 \
+    crate://crates.io/openssl-sys/0.9.118 \
     crate://crates.io/pem/4.0.0 \
-    crate://crates.io/pkg-config/0.3.33 \
-    crate://crates.io/portable-atomic/1.14.0 \
+    crate://crates.io/pkg-config/0.3.34 \
+    crate://crates.io/portable-atomic/1.15.0 \
     crate://crates.io/proc-macro2/1.0.107 \
-    crate://crates.io/pyo3/0.29.2 \
-    crate://crates.io/pyo3-build-config/0.29.2 \
-    crate://crates.io/pyo3-ffi/0.29.2 \
-    crate://crates.io/pyo3-macros/0.29.2 \
-    crate://crates.io/pyo3-macros-backend/0.29.2 \
+    crate://crates.io/pyo3/0.30.1 \
+    crate://crates.io/pyo3-build-config/0.30.1 \
+    crate://crates.io/pyo3-ffi/0.30.1 \
+    crate://crates.io/pyo3-macros/0.30.1 \
+    crate://crates.io/pyo3-macros-backend/0.30.1 \
     crate://crates.io/quote/1.0.47 \
     crate://crates.io/self_cell/1.3.0 \
     crate://crates.io/shlex/2.0.1 \
     crate://crates.io/syn/2.0.119 \
-    crate://crates.io/target-lexicon/0.13.5 \
-    crate://crates.io/unicode-ident/1.0.24 \
+    crate://crates.io/syn/3.0.10 \
+    crate://crates.io/target-lexicon/0.13.6 \
+    crate://crates.io/unicode-ident/1.0.27 \
     crate://crates.io/vcpkg/0.2.15 \
 "
 
-SRC_URI[asn1-0.24.1.sha256sum] = "c9795210620c0cb3f9a7ce4f882808c38e1ef7b347c90591dceae0886e031fb1"
-SRC_URI[asn1_derive-0.24.1.sha256sum] = "909e307f1cc32bb8bccbd98f446e6d1bf03fa30f7b53a4337da7181ad30fa11a"
-SRC_URI[base64-0.23.0.sha256sum] = "b25655df2c3cdd83c5e5b293b88acd880332b2ddadd7c30ac43144fdc0033da9"
-SRC_URI[bitflags-2.13.1.sha256sum] = "b588b76d00fde79687d7646a9b5bdf3cc0f655e0bbd080335a95d7e96f3587da"
-SRC_URI[cc-1.4.0.sha256sum] = "5add81bb678e6cb321aff7fa0dc7689ad82b112dbc032cea19f91d6b8e3582b9"
-SRC_URI[cfg-if-1.0.4.sha256sum] = "9330f8b2ff13f34540b44e946ef35111825727b38d33286ef986142615121801"
-SRC_URI[find-msvc-tools-0.1.9.sha256sum] = "5baebc0774151f905a1a2cc41989300b1e6fbb29aff0ceffa1064fdd3088d582"
+SRC_URI[asn1-0.25.1.sha256sum] = "c8c471698abfbafd1307fa726d63fad5a01c4c44328fb35ae5e7f9d1d0b0713a"
+SRC_URI[asn1_derive-0.25.1.sha256sum] = "80e0938b96e7b7a78214c6367ade497f507b157cd45df7ed384a5afc795272c1"
+SRC_URI[base64-0.23.1.sha256sum] = "ac07cdecf99051d9a5238b80f35af32cdeba5b336e55d957b318b50137e18da5"
+SRC_URI[bitflags-2.13.2.sha256sum] = "3ded4057c258ba199e2d26386d3af3780957ecaee6c4ef4041c6b4b8b97c0b06"
+SRC_URI[cc-1.12.0.sha256sum] = "95e45cf2980b2d467be49a9ed942c9179b701063a7ca3d037de7ee9bd67f8d66"
+SRC_URI[cfg-if-1.0.5.sha256sum] = "4e7648175b45a9a48536d676f68d918270699102aa8dab5496df06904c914600"
+SRC_URI[find-msvc-tools-0.1.16.sha256sum] = "3e44f110d1777dc6559a51e7d45083945ded4f1bf3305494350f693b6d20b9c8"
 SRC_URI[foreign-types-0.3.2.sha256sum] = "f6f339eb8adc052cd2ca78910fda869aefa38d22d5cb648e6485e4d3fc06f3b1"
 SRC_URI[foreign-types-shared-0.1.1.sha256sum] = "00b0228411908ca8685dba7fc2cdd70ec9990a6e753e89b6ac91a84c40fbaf4b"
 SRC_URI[heck-0.5.0.sha256sum] = "2304e00983f87ffb38b55b444b5e3b60a884b5d30c0fca7d82fe33449bbe55ea"
-SRC_URI[itoa-1.0.18.sha256sum] = "8f42a60cbdf9a97f5d2305f08a87dc4e09308d1276d28c869c684d7777685682"
-SRC_URI[libc-0.2.189.sha256sum] = "3eaf3ede3fee6db1a4c2ee091bf8a8b4dccdc6d17f656fb07896ee72867612f2"
+SRC_URI[itoa-1.0.19.sha256sum] = "3bd1574e617a9a6c1f8f8181bd7e841e1f20e4277607ef28945765188d6284d4"
+SRC_URI[libc-0.2.191.sha256sum] = "65cd87c9a6d60536580b316ad985726104730a5151c99845f2490428ef91240a"
 SRC_URI[once_cell-1.21.4.sha256sum] = "9f7c3e4beb33f85d45ae3e3a1792185706c8e16d043238c593331cc7cd313b50"
-SRC_URI[openssl-0.10.81.sha256sum] = "77823a27f0babb03091cb9ed9ef80af3b39dbc82f97e8fa530374b7dafd87a45"
+SRC_URI[openssl-0.10.82.sha256sum] = "4de8111e94a56adca7ebfe6c365b6d42f99deb69b74b6becacd4204e2f193aa2"
 SRC_URI[openssl-macros-0.1.1.sha256sum] = "a948666b637a0f465e8564c73e89d4dde00d72d4d473cc972f390fc3dcee7d9c"
-SRC_URI[openssl-sys-0.9.117.sha256sum] = "b47e7e6bb2c38cd930d25a23b40fa52e068c10e85f3e03a7f5ba5aaca5713695"
+SRC_URI[openssl-sys-0.9.118.sha256sum] = "19c413d6ec9ebaf5e1c829d355cb3e9f783778d700f135be0921d52fce3c60ae"
 SRC_URI[pem-4.0.0.sha256sum] = "d354a98a3d1251555de99e8fdd8afda05573c31b82f59063a7b0a29b5527f120"
-SRC_URI[pkg-config-0.3.33.sha256sum] = "19f132c84eca552bf34cab8ec81f1c1dcc229b811638f9d283dceabe58c5569e"
-SRC_URI[portable-atomic-1.14.0.sha256sum] = "3d20d5497ef88037a52ff98267d066e7f11fcc5e99bbfbd58a42336193aacec3"
+SRC_URI[pkg-config-0.3.34.sha256sum] = "f6b464fbc74e149a392436b17d523f769e057cb6877f6a5c4618bc6f11800548"
+SRC_URI[portable-atomic-1.15.0.sha256sum] = "05c8b63e8d9609db387f0324918f81d68fe27748f084ef092fb35954d0539a85"
 SRC_URI[proc-macro2-1.0.107.sha256sum] = "985e7ec9bb745e6ce6535b544d84d6cd6f7ad8bd711c398938ae983b91a766d9"
-SRC_URI[pyo3-0.29.2.sha256sum] = "4688ddedf473e32662b9b067670129a8afb8c18e351482c70d62ba4a88171e8b"
-SRC_URI[pyo3-build-config-0.29.2.sha256sum] = "f41027e41b4bd03f6e60f9f417fe24a6341a6bb744edd62b6f709f2a52ea30e9"
-SRC_URI[pyo3-ffi-0.29.2.sha256sum] = "e591a95526fead067432c3b3a33fc74770b87b1e04e73671090d9c2055a2b327"
-SRC_URI[pyo3-macros-0.29.2.sha256sum] = "73225868fc1cd84eef2c3c230ddb91273bf1de46aeb8a4248da76d32a0924a1c"
-SRC_URI[pyo3-macros-backend-0.29.2.sha256sum] = "571575aa3749fa6216757dd47d2a3e7ef360f329a40f0666a9fbd14889024952"
+SRC_URI[pyo3-0.30.1.sha256sum] = "229ca13b8a15bb0d1487b81ab975bfcd97513416499a8312011b6036e42e0de4"
+SRC_URI[pyo3-build-config-0.30.1.sha256sum] = "70130e2b6dd1ee589a8788026a429561ca5c40fa7a2fa7914c2282eddae24700"
+SRC_URI[pyo3-ffi-0.30.1.sha256sum] = "5e7ff73c555c286d212d4ce7e5fbda845a973c4f61bd5f160f5f2c3c2a04d1c4"
+SRC_URI[pyo3-macros-0.30.1.sha256sum] = "c46d2e5862c7bb8207e3b639f713dda3c499933444784154c11d013c5a691b60"
+SRC_URI[pyo3-macros-backend-0.30.1.sha256sum] = "38b89f066f2ae72a2aef52d1537ca2fcd104440ebfadee06e97aa90738a25b9b"
 SRC_URI[quote-1.0.47.sha256sum] = "1fbf4db142a473a8d80c26bbf18454ed458bf8d26c8219c331daecfdbd079001"
 SRC_URI[self_cell-1.3.0.sha256sum] = "2ab42ca02749e120097e328d91d415325bdf43b1c72c4c8badf37375fe40a813"
 SRC_URI[shlex-2.0.1.sha256sum] = "f8fadd59c855ef2080decdef8ff161eb6661b86933c9d82e5ba29dc602a55aba"
 SRC_URI[syn-2.0.119.sha256sum] = "872831b642d1a07999a962a351ed35b955ea2cfc8f3862091e2a240a84f17297"
-SRC_URI[target-lexicon-0.13.5.sha256sum] = "adb6935a6f5c20170eeceb1a3835a49e12e19d792f6dd344ccc76a985ca5a6ca"
-SRC_URI[unicode-ident-1.0.24.sha256sum] = "e6e4313cd5fcd3dad5cafa179702e2b244f760991f45397d14d4ebf38247da75"
+SRC_URI[syn-3.0.10.sha256sum] = "4ae9ccbea3a7b0b09443036490c8f34a8b1b760fd345e5c0dae0aac718faea79"
+SRC_URI[target-lexicon-0.13.6.sha256sum] = "8c447be3a2abfa84b2d91680c56600bd6b2873866de27b36ec911be705e291da"
+SRC_URI[unicode-ident-1.0.27.sha256sum] = "a2c754d6c33795a1c324727428e5a7dedb5b06195f9890bdbcba760d3e246563"
 SRC_URI[vcpkg-0.2.15.sha256sum] = "accd4ea62f7bb7a82fe23066fb0957d48ef677f6eeb8215f372f52e48bb32426"
diff --git a/meta/recipes-devtools/python/python3-cryptography-vectors.bb b/meta/recipes-devtools/python/python3-cryptography-vectors.bb
index e19b9611cc..d5eaf509be 100644
--- a/meta/recipes-devtools/python/python3-cryptography-vectors.bb
+++ b/meta/recipes-devtools/python/python3-cryptography-vectors.bb
@@ -9,8 +9,8 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=8c3617db4fb6fae01f1d253ab91511e4 \
 # NOTE: Make sure to keep this recipe at the same version as python3-cryptography
 #       Upgrade both recipes at the same time
 require python3-cryptography-common.inc
-SRC_URI += "file://0001-pyproject.toml-relax-uv_build-upper-bound.patch"
-SRC_URI[sha256sum] = "d99111fe5dd5a8d40650e300aad34b6e6910ca198c674b8008450ca69f8f05c4"
+SRC_URI += "${PYPI_SRC_URI}"
+SRC_URI[sha256sum] = "e9ef6468fc2a3c4c930f670e82a1d352383784e20f61d3315d831d901cfacc25"
 
 inherit pypi python_uv_build
 
diff --git a/meta/recipes-devtools/python/python3-cryptography-vectors/0001-pyproject.toml-relax-uv_build-upper-bound.patch b/meta/recipes-devtools/python/python3-cryptography-vectors/0001-pyproject.toml-relax-uv_build-upper-bound.patch
deleted file mode 100644
index 008be12e30..0000000000
--- a/meta/recipes-devtools/python/python3-cryptography-vectors/0001-pyproject.toml-relax-uv_build-upper-bound.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From 9315d44ea059d68629c5adb33df7a84fa8ea03c2 Mon Sep 17 00:00:00 2001
-From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
-Date: Tue, 13 Oct 2026 17:53:26 +0000
-Subject: [PATCH] Allow uv-build 0.13.0
-
-Upstream-Status: Backport [https://github.com/pyca/cryptography/commit/1e0ced8ad61d3c84215fd749abb183e87b58caea]
-
-Note: The upstream change also updates .github/requirements/build-requirements.{in,txt},
-which only exist in the git repository. The PyPI sdist that this recipe builds
-from contains just pyproject.toml, so only that file is patched here.
-
-Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
----
- pyproject.toml | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/pyproject.toml b/pyproject.toml
-index 0b10dcc..ee03759 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -1,5 +1,5 @@
- [build-system]
--requires = ["uv_build>=0.7.19,<0.13.0"]
-+requires = ["uv_build>=0.7.19,<0.14.0"]
- build-backend = "uv_build"
- 
- [project]
--- 
-2.40.0
diff --git a/meta/recipes-devtools/python/python3-cryptography.bb b/meta/recipes-devtools/python/python3-cryptography.bb
index 311b7313f0..add181a7fa 100644
--- a/meta/recipes-devtools/python/python3-cryptography.bb
+++ b/meta/recipes-devtools/python/python3-cryptography.bb
@@ -11,12 +11,44 @@ LDSHARED += "-pthread"
 # NOTE: Make sure to keep this recipe at the same version as python3-cryptography-vectors
 #       Upgrade both recipes at the same time
 require python3-cryptography-common.inc
-SRC_URI[sha256sum] = "7b46165bb56eb4704e2eaaf86f3c940d19154535d9b0ca7d6d590b04060e00d5"
+SRC_URI[sha256sum] = "1f763c5bcb70bd3edcf94ba085ea576de3e1f8ca77703b7c06838a67762d7483"
 
 SRC_URI += "file://0001-pyproject.toml-remove-benchmark-disable-option.patch \
-            file://check-memfree.py \
-            file://run-ptest \
-            file://0001-Raise-InvalidTag-on-AEAD-finalize-failure-regardless.patch \
+           file://check-memfree.py \
+           file://run-ptest \
+           crate://crates.io/asn1/0.25.1 \
+           crate://crates.io/asn1_derive/0.25.1 \
+           crate://crates.io/base64/0.23.1 \
+           crate://crates.io/bitflags/2.13.2 \
+           crate://crates.io/cc/1.12.0 \
+           crate://crates.io/cfg-if/1.0.5 \
+           crate://crates.io/find-msvc-tools/0.1.16 \
+           crate://crates.io/foreign-types/0.3.2 \
+           crate://crates.io/foreign-types-shared/0.1.1 \
+           crate://crates.io/heck/0.5.0 \
+           crate://crates.io/itoa/1.0.19 \
+           crate://crates.io/libc/0.2.191 \
+           crate://crates.io/once_cell/1.21.4 \
+           crate://crates.io/openssl/0.10.82 \
+           crate://crates.io/openssl-macros/0.1.1 \
+           crate://crates.io/openssl-sys/0.9.118 \
+           crate://crates.io/pem/4.0.0 \
+           crate://crates.io/pkg-config/0.3.34 \
+           crate://crates.io/portable-atomic/1.15.0 \
+           crate://crates.io/proc-macro2/1.0.107 \
+           crate://crates.io/pyo3/0.30.1 \
+           crate://crates.io/pyo3-build-config/0.30.1 \
+           crate://crates.io/pyo3-ffi/0.30.1 \
+           crate://crates.io/pyo3-macros/0.30.1 \
+           crate://crates.io/pyo3-macros-backend/0.30.1 \
+           crate://crates.io/quote/1.0.47 \
+           crate://crates.io/self_cell/1.3.0 \
+           crate://crates.io/shlex/2.0.1 \
+           crate://crates.io/syn/2.0.119 \
+           crate://crates.io/syn/3.0.10 \
+           crate://crates.io/target-lexicon/0.13.6 \
+           crate://crates.io/unicode-ident/1.0.27 \
+           crate://crates.io/vcpkg/0.2.15 \
            "
 
 require ${BPN}-crates.inc
diff --git a/meta/recipes-devtools/python/python3-cryptography/0001-Raise-InvalidTag-on-AEAD-finalize-failure-regardless.patch b/meta/recipes-devtools/python/python3-cryptography/0001-Raise-InvalidTag-on-AEAD-finalize-failure-regardless.patch
deleted file mode 100644
index 4c3be321ee..0000000000
--- a/meta/recipes-devtools/python/python3-cryptography/0001-Raise-InvalidTag-on-AEAD-finalize-failure-regardless.patch
+++ /dev/null
@@ -1,53 +0,0 @@
-From 098b3b1816c3541847b507b2b1e0ae2e3aa85102 Mon Sep 17 00:00:00 2001
-From: Alex Gaynor <alex.gaynor@gmail.com>
-Date: Sat, 5 Sep 2026 17:11:53 -0400
-Subject: [PATCH] Raise InvalidTag on AEAD finalize failure regardless of error
- queue (#15596)
-
-OpenSSL f7d2d2acef (openssl/openssl#32587) now pushes PROV_R_BAD_DECRYPT
-onto the error queue when an AEAD tag check fails in EVP_DecryptFinal_ex.
-Our finalize only mapped failures to InvalidTag when the error queue was
-empty, so on OpenSSL master a bad GCM tag surfaced as a ValueError about
-block length instead.
-
-For modes with an authentication tag, treat any finalize failure as
-InvalidTag. Older OpenSSL, BoringSSL, AWS-LC, and LibreSSL still leave
-the queue empty, so behavior there is unchanged.
-
-Claude-Session: https://claude.ai/code/session_01Eg4jjDRiLcBQrdEFsL3fCD
-
-Co-authored-by: Claude Fable 5.1 <noreply@anthropic.com>
-
-Upstream-Status: Backport [https://github.com/pyca/cryptography/commit/e83bbe58e373536636baaa7c33a64a6e8f04c953]
-Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
----
- src/rust/src/backend/ciphers.rs | 16 ++++++++++------
- 1 file changed, 10 insertions(+), 6 deletions(-)
-
-diff --git a/src/rust/src/backend/ciphers.rs b/src/rust/src/backend/ciphers.rs
-index f850bef..073bee3 100644
---- a/src/rust/src/backend/ciphers.rs
-+++ b/src/rust/src/backend/ciphers.rs
-@@ -233,12 +233,16 @@ impl CipherContext {
-         py: pyo3::Python<'p>,
-     ) -> CryptographyResult<pyo3::Bound<'p, pyo3::types::PyBytes>> {
-         let mut out_buf = vec![0; self.ctx.block_size()];
--        let n = self.ctx.cipher_final(&mut out_buf).or_else(|e| {
--            if e.errors().is_empty()
--                && self
--                    .py_mode
--                    .bind(py)
--                    .is_instance(&types::MODE_WITH_AUTHENTICATION_TAG.get(py)?)?
-+        let n = self.ctx.cipher_final(&mut out_buf).or_else(|_| {
-+            // For authenticated modes, the only way finalize can fail is a
-+            // tag mismatch. Older OpenSSL versions (and BoringSSL, AWS-LC,
-+            // and LibreSSL) leave the error queue empty in that case, while
-+            // OpenSSL >= 4.1 pushes PROV_R_BAD_DECRYPT, so we can't key on
-+            // the error queue.
-+            if self
-+                .py_mode
-+                .bind(py)
-+                .is_instance(&types::MODE_WITH_AUTHENTICATION_TAG.get(py)?)?
-             {
-                 return Err(CryptographyError::from(exceptions::InvalidTag::new_err(())));
-             }
diff --git a/meta/recipes-devtools/python/python3-cryptography/0001-pyproject.toml-remove-benchmark-disable-option.patch b/meta/recipes-devtools/python/python3-cryptography/0001-pyproject.toml-remove-benchmark-disable-option.patch
index 012f7e5761..4f6b0bfb3a 100644
--- a/meta/recipes-devtools/python/python3-cryptography/0001-pyproject.toml-remove-benchmark-disable-option.patch
+++ b/meta/recipes-devtools/python/python3-cryptography/0001-pyproject.toml-remove-benchmark-disable-option.patch
@@ -1,4 +1,4 @@
-From 1e86700ed4780712f9c2a78dd1b98cde92d674e2 Mon Sep 17 00:00:00 2001
+From 2a943f980be4f549cd80d9641bfd0a8e9d2c682e Mon Sep 17 00:00:00 2001
 From: Mingli Yu <mingli.yu@windriver.com>
 Date: Tue, 17 May 2022 17:22:48 +0800
 Subject: [PATCH] pyproject.toml: remove --benchmark-disable option
@@ -26,10 +26,10 @@ Signed-off-by: Tim Orling <tim.orling@konsulko.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/pyproject.toml b/pyproject.toml
-index d0187a8..cbec7a1 100644
+index 572fdc9..1c29b08 100644
 --- a/pyproject.toml
 +++ b/pyproject.toml
-@@ -141,7 +141,7 @@ exclude = [
+@@ -142,7 +142,7 @@ exclude = [
  ]
  
  [tool.pytest.ini_options]
-- 
2.47.1


--===============1364336014234012609==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-cryptography-vectors: PV changed from "50.0.2" to "51.0.1"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors: PKGV changed from 50.0.2 [default] to 51.0.1 [default]
packages/x86-64-v3-poky-linux/python3-cryptography-vectors: SRC_URI changed from "https://files.pythonhosted.org/packages/source/c/cryptography_vectors/cryptography_vectors-50.0.2.tar.gz file://0001-pyproject.toml-relax-uv_build-upper-bound.patch" to "https://files.pythonhosted.org/packages/source/c/cryptography_vectors/cryptography_vectors-51.0.1.tar.gz https://files.pythonhosted.org/packages/source/c/cryptography_vectors/cryptography_vectors-51.0.1.tar.gz"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-dbg: PV changed from "50.0.2" to "51.0.1"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-dbg: PKGV changed from 50.0.2 [default] to 51.0.1 [default]
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-dev: PV changed from "50.0.2" to "51.0.1"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-dev: PKGV changed from 50.0.2 [default] to 51.0.1 [default]
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-doc: PV changed from "50.0.2" to "51.0.1"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-doc: PKGV changed from 50.0.2 [default] to 51.0.1 [default]
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-locale: PV changed from "50.0.2" to "51.0.1"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-locale: PKGV changed from 50.0.2 [default] to 51.0.1 [default]
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-src: PV changed from "50.0.2" to "51.0.1"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-src: PKGV changed from 50.0.2 [default] to 51.0.1 [default]
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-staticdev: PV changed from "50.0.2" to "51.0.1"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-staticdev: PKGV changed from 50.0.2 [default] to 51.0.1 [default]
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors: PV changed from "50.0.2" to "51.0.1"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors: FILELIST: directory renamed /usr/lib/python3.15/site-packages/cryptography_vectors-50.0.2.dist-info -> /usr/lib/python3.15/site-packages/cryptography_vectors-51.0.1.dist-info, added "/usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed25519-v2.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/Traditional_OpenSSL_Serialization/dsa-inconsistent-public-key.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x448-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mldsa44-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP256r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP256r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP512
 r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/empty-ian.pem /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/ca/rsa_2040_key.pem /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/ca/rsa_2047_key.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v1-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/rsa-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed25519-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed448-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP320r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dsa-v2-with-public-
 key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP224r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-nopsw.key /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x25519-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/x509/requests/two-extension-requests.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dsa-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/x509/ocsp/resp-unsuccessful-response-bytes.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mldsa44-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-psw.key /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-psw.key.pub /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/crl_issu
 er_invalid_numeric_string.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-x942-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/rsa-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/DSA/custom/nilpotent-pkcs8.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/certs/p256-p256-nul-key-id.pub /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/MLDSA/composite-mldsa44-ed25519-sha512.json /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP320r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP224r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2.der /usr/lib/python3.15/site-packages/cryptography_
 vectors/asymmetric/PKCS8/ec-v2-with-compressed-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed448-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed25519-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP512r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-x942-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-pkcs3-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-nopsw.key.pub /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mlkem768-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-pkcs3-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/DER_Serialization/dsa-oversi
 zed-pkcs8.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x25519-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/certs/p256-p256-nul-principal.pub /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP384r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP384r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/empty-san.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x448-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mlkem768-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/certs/p256-mldsa44-ed25519.pub"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors: PKGV changed from 50.0.2 [default] to 51.0.1 [default]
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors: PKGSIZE changed from 124429301 to 124482304 (+0%)
Changes to packages/x86-64-v3-poky-linux/python3-cryptography-vectors (sysroot):
  /usr/lib/python3.15/site-packages/cryptography_vectors-50.0.2.dist-info moved to /usr/lib/python3.15/site-packages/cryptography_vectors-51.0.1.dist-info
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/DER_Serialization/dsa-oversized-pkcs8.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/DSA/custom/nilpotent-pkcs8.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP224r1-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP224r1-pub-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP256r1-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP256r1-pub-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP320r1-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP320r1-pub-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP384r1-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP384r1-pub-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP512r1-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP512r1-pub-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/MLDSA/composite-mldsa44-ed25519-sha512.json was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/certs/p256-mldsa44-ed25519.pub was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/certs/p256-p256-nul-key-id.pub was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/certs/p256-p256-nul-principal.pub was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-nopsw.key was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-nopsw.key.pub was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-psw.key was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-psw.key.pub was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-pkcs3-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-pkcs3-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-x942-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-x942-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dsa-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dsa-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v1-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2-with-compressed-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed25519-v2.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed25519-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed25519-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed448-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed448-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mldsa44-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mldsa44-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mlkem768-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mlkem768-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/rsa-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/rsa-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x25519-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x25519-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x448-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x448-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/Traditional_OpenSSL_Serialization/dsa-inconsistent-public-key.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/ca/rsa_2040_key.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/ca/rsa_2047_key.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/crl_issuer_invalid_numeric_string.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/empty-ian.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/empty-san.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/x509/ocsp/resp-unsuccessful-response-bytes.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/x509/requests/two-extension-requests.pem was added
packages/x86-64-v3-poky-linux/python3-cryptography: PV changed from "50.0.2" to "51.0.1"
packages/x86-64-v3-poky-linux/python3-cryptography: PKGV changed from 50.0.2 [default] to 51.0.1 [default]
packages/x86-64-v3-poky-linux/python3-cryptography: SRC_URI changed from "https://files.pythonhosted.org/packages/source/c/cryptography/cryptography-50.0.2.tar.gz file://0001-pyproject.toml-remove-benchmark-disable-option.patch file://check-memfree.py file://run-ptest file://0001-Raise-InvalidTag-on-AEAD-finalize-failure-regardless.patch crate://crates.io/asn1/0.24.1 crate://crates.io/asn1_derive/0.24.1 crate://crates.io/base64/0.23.0 crate://crates.io/bitflags/2.13.1 crate://crates.io/cc/1.4.0 crate://crates.io/cfg-if/1.0.4 crate://crates.io/find-msvc-tools/0.1.9 crate://crates.io/foreign-types/0.3.2 crate://crates.io/foreign-types-shared/0.1.1 crate://crates.io/heck/0.5.0 crate://crates.io/itoa/1.0.18 crate://crates.io/libc/0.2.189 crate://crates.io/once_cell/1.21.4 crate://crates.io/openssl/0.10.81 crate://crates.io/openssl-macros/0.1.1 crate://crates.io/openssl-sys/0.9.117 crate://crates.io/pem/4.0.0 crate://crates.io/pkg-config/0.3.33 crate://crates.io/portable-atomic/1.14.0 cra
 te://crates.io/proc-macro2/1.0.107 crate://crates.io/pyo3/0.29.2 crate://crates.io/pyo3-build-config/0.29.2 crate://crates.io/pyo3-ffi/0.29.2 crate://crates.io/pyo3-macros/0.29.2 crate://crates.io/pyo3-macros-backend/0.29.2 crate://crates.io/quote/1.0.47 crate://crates.io/self_cell/1.3.0 crate://crates.io/shlex/2.0.1 crate://crates.io/syn/2.0.119 crate://crates.io/target-lexicon/0.13.5 crate://crates.io/unicode-ident/1.0.24 crate://crates.io/vcpkg/0.2.15" to "https://files.pythonhosted.org/packages/source/c/cryptography/cryptography-51.0.1.tar.gz file://0001-pyproject.toml-remove-benchmark-disable-option.patch file://check-memfree.py file://run-ptest crate://crates.io/asn1/0.25.1 crate://crates.io/asn1_derive/0.25.1 crate://crates.io/base64/0.23.1 crate://crates.io/bitflags/2.13.2 crate://crates.io/cc/1.12.0 crate://crates.io/cfg-if/1.0.5 crate://crates.io/find-msvc-tools/0.1.16 crate://crates.io/foreign-types/0.3.2 crate://crates.io/foreign-types-shared/0.1.1 crate://crates.io/heck
 /0.5.0 crate://crates.io/itoa/1.0.19 crate://crates.io/libc/0.2.191 crate://crates.io/once_cell/1.21.4 crate://crates.io/openssl/0.10.82 crate://crates.io/openssl-macros/0.1.1 crate://crates.io/openssl-sys/0.9.118 crate://crates.io/pem/4.0.0 crate://crates.io/pkg-config/0.3.34 crate://crates.io/portable-atomic/1.15.0 crate://crates.io/proc-macro2/1.0.107 crate://crates.io/pyo3/0.30.1 crate://crates.io/pyo3-build-config/0.30.1 crate://crates.io/pyo3-ffi/0.30.1 crate://crates.io/pyo3-macros/0.30.1 crate://crates.io/pyo3-macros-backend/0.30.1 crate://crates.io/quote/1.0.47 crate://crates.io/self_cell/1.3.0 crate://crates.io/shlex/2.0.1 crate://crates.io/syn/2.0.119 crate://crates.io/syn/3.0.10 crate://crates.io/target-lexicon/0.13.6 crate://crates.io/unicode-ident/1.0.27 crate://crates.io/vcpkg/0.2.15 crate://crates.io/asn1/0.25.1 crate://crates.io/asn1_derive/0.25.1 crate://crates.io/base64/0.23.1 crate://crates.io/bitflags/2.13.2 crate://crates.io/cc/1.12.0 crate://crates.io/cfg-if/1
 .0.5 crate://crates.io/find-msvc-tools/0.1.16 crate://crates.io/foreign-types/0.3.2 crate://crates.io/foreign-types-shared/0.1.1 crate://crates.io/heck/0.5.0 crate://crates.io/itoa/1.0.19 crate://crates.io/libc/0.2.191 crate://crates.io/once_cell/1.21.4 crate://crates.io/openssl/0.10.82 crate://crates.io/openssl-macros/0.1.1 crate://crates.io/openssl-sys/0.9.118 crate://crates.io/pem/4.0.0 crate://crates.io/pkg-config/0.3.34 crate://crates.io/portable-atomic/1.15.0 crate://crates.io/proc-macro2/1.0.107 crate://crates.io/pyo3/0.30.1 crate://crates.io/pyo3-build-config/0.30.1 crate://crates.io/pyo3-ffi/0.30.1 crate://crates.io/pyo3-macros/0.30.1 crate://crates.io/pyo3-macros-backend/0.30.1 crate://crates.io/quote/1.0.47 crate://crates.io/self_cell/1.3.0 crate://crates.io/shlex/2.0.1 crate://crates.io/syn/2.0.119 crate://crates.io/syn/3.0.10 crate://crates.io/target-lexicon/0.13.6 crate://crates.io/unicode-ident/1.0.27 crate://crates.io/vcpkg/0.2.15"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-dbg: PV changed from "50.0.2" to "51.0.1"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-dbg: PKGV changed from 50.0.2 [default] to 51.0.1 [default]
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-dbg: PKGSIZE changed from 2029416 to 2021680 (-0%)
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-dev: PV changed from "50.0.2" to "51.0.1"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-dev: PKGV changed from 50.0.2 [default] to 51.0.1 [default]
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-doc: PV changed from "50.0.2" to "51.0.1"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-doc: PKGV changed from 50.0.2 [default] to 51.0.1 [default]
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-locale: PV changed from "50.0.2" to "51.0.1"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-locale: PKGV changed from 50.0.2 [default] to 51.0.1 [default]
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-ptest: PV changed from "50.0.2" to "51.0.1"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-ptest: PKGV changed from 50.0.2 [default] to 51.0.1 [default]
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-ptest: PKGSIZE changed from 2096632 to 2154111 (+3%)
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-src: PV changed from "50.0.2" to "51.0.1"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-src: PKGV changed from 50.0.2 [default] to 51.0.1 [default]
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-staticdev: PV changed from "50.0.2" to "51.0.1"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-staticdev: PKGV changed from 50.0.2 [default] to 51.0.1 [default]
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography: PV changed from "50.0.2" to "51.0.1"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography: FILELIST: directory renamed /usr/lib/python3.15/site-packages/cryptography-50.0.2.dist-info/licenses -> /usr/lib/python3.15/site-packages/cryptography-51.0.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/cryptography-50.0.2.dist-info -> /usr/lib/python3.15/site-packages/cryptography-51.0.1.dist-info, added "/usr/lib/python3.15/site-packages/cryptography/hazmat/bindings/_rust/fernet.pyi"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography: PKGV changed from 50.0.2 [default] to 51.0.1 [default]
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography: PKGSIZE changed from 6632551 to 6839791 (+3%)
Changes to packages/x86-64-v3-poky-linux/python3-cryptography (sysroot):
  /usr/lib/python3.15/site-packages/cryptography-50.0.2.dist-info moved to /usr/lib/python3.15/site-packages/cryptography-51.0.1.dist-info
  /usr/lib/python3.15/site-packages/cryptography/hazmat/bindings/_rust/fernet.pyi was added

--===============1364336014234012609==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors: FILELIST: directory renamed /usr/lib/python3.15/site-packages/cryptography_vectors-50.0.2.dist-info -> /usr/lib/python3.15/site-packages/cryptography_vectors-51.0.1.dist-info, added "/usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-nopsw.key /usr/lib/python3.15/site-packages/cryptography_vectors/x509/requests/two-extension-requests.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-x942-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/certs/p256-p256-nul-key-id.pub /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP320r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP224r1-pub-explicit-no-seed.pem /usr/lib/pytho
 n3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mldsa44-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-pkcs3-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x448-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/rsa-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-nopsw.key.pub /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed448-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x25519-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/empty-san.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP512r1-pub-explic
 it-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-pkcs3-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v1-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-psw.key /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP320r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP224r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x25519-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dsa-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-psw.key.pub /usr/lib/python3.15/site-packages/cryptography_vectors/as
 ymmetric/OpenSSH/certs/p256-p256-nul-principal.pub /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2-with-compressed-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/empty-ian.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP384r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/rsa-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/crl_issuer_invalid_numeric_string.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dsa-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed25519-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/DSA/custom/nilpotent-pkcs8.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-x942-v2-with-public-key.der /usr/lib/python3.15/site-package
 s/cryptography_vectors/x509/custom/ca/rsa_2040_key.pem /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/ca/rsa_2047_key.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mldsa44-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed25519-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP384r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/certs/p256-mldsa44-ed25519.pub /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/MLDSA/composite-mldsa44-ed25519-sha512.json /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mlkem768-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/Traditional_OpenSSL_Serialization/dsa-inconsistent-public-key.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x448
 -v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP512r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/DER_Serialization/dsa-oversized-pkcs8.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP256r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mlkem768-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/x509/ocsp/resp-unsuccessful-response-bytes.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP256r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed448-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed25519-v2.der"
Changes to packages/x86-64-v3-poky-linux/python3-cryptography-vectors (sysroot):
  /usr/lib/python3.15/site-packages/cryptography_vectors-50.0.2.dist-info moved to /usr/lib/python3.15/site-packages/cryptography_vectors-51.0.1.dist-info
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/DER_Serialization/dsa-oversized-pkcs8.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/DSA/custom/nilpotent-pkcs8.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP224r1-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP224r1-pub-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP256r1-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP256r1-pub-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP320r1-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP320r1-pub-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP384r1-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP384r1-pub-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP512r1-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP512r1-pub-explicit-no-seed.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/MLDSA/composite-mldsa44-ed25519-sha512.json was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/certs/p256-mldsa44-ed25519.pub was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/certs/p256-p256-nul-key-id.pub was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/certs/p256-p256-nul-principal.pub was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-nopsw.key was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-nopsw.key.pub was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-psw.key was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-psw.key.pub was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-pkcs3-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-pkcs3-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-x942-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-x942-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dsa-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dsa-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v1-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2-with-compressed-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed25519-v2.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed25519-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed25519-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed448-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed448-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mldsa44-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mldsa44-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mlkem768-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mlkem768-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/rsa-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/rsa-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x25519-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x25519-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x448-v2-with-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x448-v2-with-wrong-public-key.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/Traditional_OpenSSL_Serialization/dsa-inconsistent-public-key.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/ca/rsa_2040_key.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/ca/rsa_2047_key.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/crl_issuer_invalid_numeric_string.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/empty-ian.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/empty-san.pem was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/x509/ocsp/resp-unsuccessful-response-bytes.der was added
  /usr/lib/python3.15/site-packages/cryptography_vectors/x509/requests/two-extension-requests.pem was added
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography: FILELIST: directory renamed /usr/lib/python3.15/site-packages/cryptography-50.0.2.dist-info/licenses -> /usr/lib/python3.15/site-packages/cryptography-51.0.1.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/cryptography-50.0.2.dist-info -> /usr/lib/python3.15/site-packages/cryptography-51.0.1.dist-info, added "/usr/lib/python3.15/site-packages/cryptography/hazmat/bindings/_rust/fernet.pyi"
Changes to packages/x86-64-v3-poky-linux/python3-cryptography (sysroot):
  /usr/lib/python3.15/site-packages/cryptography-50.0.2.dist-info moved to /usr/lib/python3.15/site-packages/cryptography-51.0.1.dist-info
  /usr/lib/python3.15/site-packages/cryptography/hazmat/bindings/_rust/fernet.pyi was added

--===============1364336014234012609==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-cryptography-vectors-python3-cryptography-up.patch"

RnJvbSBiNDlhMjg4NWU1YTFjYWRiZjVhMTkyNzUyYjAzYTA2ZDUwZWMyMmZiIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAwNToxNTo0OSArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtY3J5cHRvZ3JhcGh5LXZlY3RvcnMscHl0aG9uMy1jcnlwdG9ncmFwaHk6IHVwZ3JhZGUK
IDUwLjAuMiAtPiA1MS4wLjEKCjUxLjAuMSAtIDIwMjYtMTItMDMKfn5+fn5+fn5+fn5+fn5+fn5+
fgoKNTEuMC4wIC0gMjAyNi0xMi0wMQp+fn5+fn5+fn5+fn5+fn5+fn5+CgogIENyZWRpdCB0byAq
KkBYMUFPeGlhbmcqKiBmb3IgcmVwb3J0aW5nIHRoZSBpc3N1ZS4gKipDVkUtMjAyNi02OTI0Nyoq
Ci0tLQogLi4uL3B5dGhvbi9weXRob24zLWNyeXB0b2dyYXBoeS1jb21tb24uaW5jICAgIHwgIDIg
Ky0KIC4uLi9weXRob24vcHl0aG9uMy1jcnlwdG9ncmFwaHktY3JhdGVzLmluYyAgICB8IDgyICsr
KysrKysrKystLS0tLS0tLS0KIC4uLi9weXRob24vcHl0aG9uMy1jcnlwdG9ncmFwaHktdmVjdG9y
cy5iYiAgICB8ICA0ICstCiAuLi5qZWN0LnRvbWwtcmVsYXgtdXZfYnVpbGQtdXBwZXItYm91bmQu
cGF0Y2ggfCAyOSAtLS0tLS0tCiAuLi4vcHl0aG9uL3B5dGhvbjMtY3J5cHRvZ3JhcGh5LmJiICAg
ICAgICAgICAgfCA0MCArKysrKysrKy0KIC4uLi1vbi1BRUFELWZpbmFsaXplLWZhaWx1cmUtcmVn
YXJkbGVzcy5wYXRjaCB8IDUzIC0tLS0tLS0tLS0tLQogLi4udG9tbC1yZW1vdmUtYmVuY2htYXJr
LWRpc2FibGUtb3B0aW9uLnBhdGNoIHwgIDYgKy0KIDcgZmlsZXMgY2hhbmdlZCwgODQgaW5zZXJ0
aW9ucygrKSwgMTMyIGRlbGV0aW9ucygtKQogZGVsZXRlIG1vZGUgMTAwNjQ0IG1ldGEvcmVjaXBl
cy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1jcnlwdG9ncmFwaHktdmVjdG9ycy8wMDAxLXB5cHJv
amVjdC50b21sLXJlbGF4LXV2X2J1aWxkLXVwcGVyLWJvdW5kLnBhdGNoCiBkZWxldGUgbW9kZSAx
MDA2NDQgbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWNyeXB0b2dyYXBoeS8w
MDAxLVJhaXNlLUludmFsaWRUYWctb24tQUVBRC1maW5hbGl6ZS1mYWlsdXJlLXJlZ2FyZGxlc3Mu
cGF0Y2gKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMt
Y3J5cHRvZ3JhcGh5LWNvbW1vbi5pbmMgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5
dGhvbjMtY3J5cHRvZ3JhcGh5LWNvbW1vbi5pbmMKaW5kZXggMzdiYWM3NjVkMC4uYTYyY2UxNWJi
ZiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWNyeXB0
b2dyYXBoeS1jb21tb24uaW5jCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0
aG9uMy1jcnlwdG9ncmFwaHktY29tbW9uLmluYwpAQCAtMyw0ICszLDQgQEAKICMKICMgQWRkaXRp
b25hbGx5IEFVSCB3aWxsIGRldGVjdCB0aGF0IHRoZXkgc2hhcmUgdGhpcyAuaW5jIGZpbGUgYW5k
CiAjIHBlcmZvcm0gYSBsb2Nrc3RlcCB1cGdyYWRlIGZvciBib3RoLgotUFYgPSAiNTAuMC4yIgor
UFYgPSAiNTEuMC4xIgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9w
eXRob24zLWNyeXB0b2dyYXBoeS1jcmF0ZXMuaW5jIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5
dGhvbi9weXRob24zLWNyeXB0b2dyYXBoeS1jcmF0ZXMuaW5jCmluZGV4IDkxZTkxMGU3MTEuLmVi
MDk1MmQ4NDkgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9u
My1jcnlwdG9ncmFwaHktY3JhdGVzLmluYworKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0
aG9uL3B5dGhvbjMtY3J5cHRvZ3JhcGh5LWNyYXRlcy5pbmMKQEAgLTIsNjkgKzIsNzEgQEAKIAog
IyBmcm9tIENhcmdvLmxvY2sKIFNSQ19VUkkgKz0gIiBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
YXNuMS8wLjI0LjEgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL2FzbjFfZGVyaXZlLzAuMjQuMSBc
Ci0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYmFzZTY0LzAuMjMuMCBcCi0gICAgY3JhdGU6Ly9jcmF0
ZXMuaW8vYml0ZmxhZ3MvMi4xMy4xIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9jYy8xLjQuMCBc
Ci0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vY2ZnLWlmLzEuMC40IFwKLSAgICBjcmF0ZTovL2NyYXRl
cy5pby9maW5kLW1zdmMtdG9vbHMvMC4xLjkgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL2FzbjEv
MC4yNS4xIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9hc24xX2Rlcml2ZS8wLjI1LjEgXAorICAg
IGNyYXRlOi8vY3JhdGVzLmlvL2Jhc2U2NC8wLjIzLjEgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlv
L2JpdGZsYWdzLzIuMTMuMiBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vY2MvMS4xMi4wIFwKKyAg
ICBjcmF0ZTovL2NyYXRlcy5pby9jZmctaWYvMS4wLjUgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlv
L2ZpbmQtbXN2Yy10b29scy8wLjEuMTYgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2ZvcmVpZ24t
dHlwZXMvMC4zLjIgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL2ZvcmVpZ24tdHlwZXMtc2hhcmVk
LzAuMS4xIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9oZWNrLzAuNS4wIFwKLSAgICBjcmF0ZTov
L2NyYXRlcy5pby9pdG9hLzEuMC4xOCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vbGliYy8wLjIu
MTg5IFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9pdG9hLzEuMC4xOSBcCisgICAgY3JhdGU6Ly9j
cmF0ZXMuaW8vbGliYy8wLjIuMTkxIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9vbmNlX2NlbGwv
MS4yMS40IFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9vcGVuc3NsLzAuMTAuODEgXAorICAgIGNy
YXRlOi8vY3JhdGVzLmlvL29wZW5zc2wvMC4xMC44MiBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
b3BlbnNzbC1tYWNyb3MvMC4xLjEgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL29wZW5zc2wtc3lz
LzAuOS4xMTcgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL29wZW5zc2wtc3lzLzAuOS4xMTggXAog
ICAgIGNyYXRlOi8vY3JhdGVzLmlvL3BlbS80LjAuMCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
cGtnLWNvbmZpZy8wLjMuMzMgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3BvcnRhYmxlLWF0b21p
Yy8xLjE0LjAgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3BrZy1jb25maWcvMC4zLjM0IFwKKyAg
ICBjcmF0ZTovL2NyYXRlcy5pby9wb3J0YWJsZS1hdG9taWMvMS4xNS4wIFwKICAgICBjcmF0ZTov
L2NyYXRlcy5pby9wcm9jLW1hY3JvMi8xLjAuMTA3IFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9w
eW8zLzAuMjkuMiBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcHlvMy1idWlsZC1jb25maWcvMC4y
OS4yIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9weW8zLWZmaS8wLjI5LjIgXAotICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL3B5bzMtbWFjcm9zLzAuMjkuMiBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
cHlvMy1tYWNyb3MtYmFja2VuZC8wLjI5LjIgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3B5bzMv
MC4zMC4xIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9weW8zLWJ1aWxkLWNvbmZpZy8wLjMwLjEg
XAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3B5bzMtZmZpLzAuMzAuMSBcCisgICAgY3JhdGU6Ly9j
cmF0ZXMuaW8vcHlvMy1tYWNyb3MvMC4zMC4xIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9weW8z
LW1hY3Jvcy1iYWNrZW5kLzAuMzAuMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcXVvdGUvMS4w
LjQ3IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9zZWxmX2NlbGwvMS4zLjAgXAogICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL3NobGV4LzIuMC4xIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9zeW4vMi4w
LjExOSBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGFyZ2V0LWxleGljb24vMC4xMy41IFwKLSAg
ICBjcmF0ZTovL2NyYXRlcy5pby91bmljb2RlLWlkZW50LzEuMC4yNCBcCisgICAgY3JhdGU6Ly9j
cmF0ZXMuaW8vc3luLzMuMC4xMCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGFyZ2V0LWxleGlj
b24vMC4xMy42IFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby91bmljb2RlLWlkZW50LzEuMC4yNyBc
CiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdmNwa2cvMC4yLjE1IFwKICIKIAotU1JDX1VSSVthc24x
LTAuMjQuMS5zaGEyNTZzdW1dID0gImM5Nzk1MjEwNjIwYzBjYjNmOWE3Y2U0Zjg4MjgwOGMzOGUx
ZWY3YjM0N2M5MDU5MWRjZWFlMDg4NmUwMzFmYjEiCi1TUkNfVVJJW2FzbjFfZGVyaXZlLTAuMjQu
MS5zaGEyNTZzdW1dID0gIjkwOWUzMDdmMWNjMzJiYjhiY2NiZDk4ZjQ0NmU2ZDFiZjAzZmEzMGY3
YjUzYTQzMzdkYTcxODFhZDMwZmExMWEiCi1TUkNfVVJJW2Jhc2U2NC0wLjIzLjAuc2hhMjU2c3Vt
XSA9ICJiMjU2NTVkZjJjM2NkZDgzYzVlNWIyOTNiODhhY2Q4ODAzMzJiMmRkYWRkN2MzMGFjNDMx
NDRmZGMwMDMzZGE5IgotU1JDX1VSSVtiaXRmbGFncy0yLjEzLjEuc2hhMjU2c3VtXSA9ICJiNTg4
Yjc2ZDAwZmRlNzk2ODdkNzY0NmE5YjViZGYzY2MwZjY1NWUwYmJkMDgwMzM1YTk1ZDdlOTZmMzU4
N2RhIgotU1JDX1VSSVtjYy0xLjQuMC5zaGEyNTZzdW1dID0gIjVhZGQ4MWJiNjc4ZTZjYjMyMWFm
ZjdmYTBkYzc2ODlhZDgyYjExMmRiYzAzMmNlYTE5ZjkxZDZiOGUzNTgyYjkiCi1TUkNfVVJJW2Nm
Zy1pZi0xLjAuNC5zaGEyNTZzdW1dID0gIjkzMzBmOGIyZmYxM2YzNDU0MGI0NGU5NDZlZjM1MTEx
ODI1NzI3YjM4ZDMzMjg2ZWY5ODYxNDI2MTUxMjE4MDEiCi1TUkNfVVJJW2ZpbmQtbXN2Yy10b29s
cy0wLjEuOS5zaGEyNTZzdW1dID0gIjViYWViYzA3NzQxNTFmOTA1YTFhMmNjNDE5ODkzMDBiMWU2
ZmJiMjlhZmYwY2VmZmExMDY0ZmRkMzA4OGQ1ODIiCitTUkNfVVJJW2FzbjEtMC4yNS4xLnNoYTI1
NnN1bV0gPSAiYzhjNDcxNjk4YWJmYmFmZDEzMDdmYTcyNmQ2M2ZhZDVhMDFjNGM0NDMyOGZiMzVh
ZTVlN2Y5ZDFkMGIwNzEzYSIKK1NSQ19VUklbYXNuMV9kZXJpdmUtMC4yNS4xLnNoYTI1NnN1bV0g
PSAiODBlMDkzOGI5NmU3YjdhNzgyMTRjNjM2N2FkZTQ5N2Y1MDdiMTU3Y2Q0NWRmN2VkMzg0YTVh
ZmM3OTUyNzJjMSIKK1NSQ19VUklbYmFzZTY0LTAuMjMuMS5zaGEyNTZzdW1dID0gImFjMDdjZGVj
Zjk5MDUxZDlhNTIzOGI4MGYzNWFmMzJjZGViYTViMzM2ZTU1ZDk1N2IzMThiNTAxMzdlMThkYTUi
CitTUkNfVVJJW2JpdGZsYWdzLTIuMTMuMi5zaGEyNTZzdW1dID0gIjNkZWQ0MDU3YzI1OGJhMTk5
ZTJkMjYzODZkM2FmMzc4MDk1N2VjYWVlNmM0ZWY0MDQxYzZiNGI4Yjk3YzBiMDYiCitTUkNfVVJJ
W2NjLTEuMTIuMC5zaGEyNTZzdW1dID0gIjk1ZTQ1Y2YyOTgwYjJkNDY3YmU0OWE5ZWQ5NDJjOTE3
OWI3MDEwNjNhN2NhM2QwMzdkZTdlZTliZDY3ZjhkNjYiCitTUkNfVVJJW2NmZy1pZi0xLjAuNS5z
aGEyNTZzdW1dID0gIjRlNzY0ODE3NWI0NWE5YTQ4NTM2ZDY3NmY2OGQ5MTgyNzA2OTkxMDJhYThk
YWI1NDk2ZGYwNjkwNGM5MTQ2MDAiCitTUkNfVVJJW2ZpbmQtbXN2Yy10b29scy0wLjEuMTYuc2hh
MjU2c3VtXSA9ICIzZTQ0ZjExMGQxNzc3ZGM2NTU5YTUxZTdkNDUwODM5NDVkZWQ0ZjFiZjMzMDU0
OTQzNTBmNjkzYjZkMjBiOWM4IgogU1JDX1VSSVtmb3JlaWduLXR5cGVzLTAuMy4yLnNoYTI1NnN1
bV0gPSAiZjZmMzM5ZWI4YWRjMDUyY2QyY2E3ODkxMGZkYTg2OWFlZmEzOGQyMmQ1Y2I2NDhlNjQ4
NWU0ZDNmYzA2ZjNiMSIKIFNSQ19VUklbZm9yZWlnbi10eXBlcy1zaGFyZWQtMC4xLjEuc2hhMjU2
c3VtXSA9ICIwMGIwMjI4NDExOTA4Y2E4Njg1ZGJhN2ZjMmNkZDcwZWM5OTkwYTZlNzUzZTg5YjZh
YzkxYTg0YzQwZmJhZjRiIgogU1JDX1VSSVtoZWNrLTAuNS4wLnNoYTI1NnN1bV0gPSAiMjMwNGUw
MDk4M2Y4N2ZmYjM4YjU1YjQ0NGI1ZTNiNjBhODg0YjVkMzBjMGZjYTdkODJmZTMzNDQ5YmJlNTVl
YSIKLVNSQ19VUklbaXRvYS0xLjAuMTguc2hhMjU2c3VtXSA9ICI4ZjQyYTYwY2JkZjlhOTdmNWQy
MzA1ZjA4YTg3ZGM0ZTA5MzA4ZDEyNzZkMjhjODY5YzY4NGQ3Nzc3Njg1NjgyIgotU1JDX1VSSVts
aWJjLTAuMi4xODkuc2hhMjU2c3VtXSA9ICIzZWFmM2VkZTNmZWU2ZGIxYTRjMmVlMDkxYmY4YThi
NGRjY2RjNmQxN2Y2NTZmYjA3ODk2ZWU3Mjg2NzYxMmYyIgorU1JDX1VSSVtpdG9hLTEuMC4xOS5z
aGEyNTZzdW1dID0gIjNiZDE1NzRlNjE3YTlhNmMxZjhmODE4MWJkN2U4NDFlMWYyMGU0Mjc3NjA3
ZWYyODk0NTc2NTE4OGQ2Mjg0ZDQiCitTUkNfVVJJW2xpYmMtMC4yLjE5MS5zaGEyNTZzdW1dID0g
IjY1Y2Q4N2M5YTZkNjA1MzY1ODBiMzE2YWQ5ODU3MjYxMDQ3MzBhNTE1MWM5OTg0NWYyNDkwNDI4
ZWY5MTI0MGEiCiBTUkNfVVJJW29uY2VfY2VsbC0xLjIxLjQuc2hhMjU2c3VtXSA9ICI5ZjdjM2U0
YmViMzNmODVkNDVhZTNlM2ExNzkyMTg1NzA2YzhlMTZkMDQzMjM4YzU5MzMzMWNjN2NkMzEzYjUw
IgotU1JDX1VSSVtvcGVuc3NsLTAuMTAuODEuc2hhMjU2c3VtXSA9ICI3NzgyM2EyN2YwYmFiYjAz
MDkxY2I5ZWQ5ZWY4MGFmM2IzOWRiYzgyZjk3ZThmYTUzMDM3NGI3ZGFmZDg3YTQ1IgorU1JDX1VS
SVtvcGVuc3NsLTAuMTAuODIuc2hhMjU2c3VtXSA9ICI0ZGU4MTExZTk0YTU2YWRjYTdlYmZlNmMz
NjViNmQ0MmY5OWRlYjY5Yjc0YjZiZWNhY2Q0MjA0ZTJmMTkzYWEyIgogU1JDX1VSSVtvcGVuc3Ns
LW1hY3Jvcy0wLjEuMS5zaGEyNTZzdW1dID0gImE5NDg2NjZiNjM3YTBmNDY1ZTg1NjRjNzNlODlk
NGRkZTAwZDcyZDRkNDczY2M5NzJmMzkwZmMzZGNlZTdkOWMiCi1TUkNfVVJJW29wZW5zc2wtc3lz
LTAuOS4xMTcuc2hhMjU2c3VtXSA9ICJiNDdlN2U2YmIyYzM4Y2Q5MzBkMjVhMjNiNDBmYTUyZTA2
OGMxMGU4NWYzZTAzYTdmNWJhNWFhY2E1NzEzNjk1IgorU1JDX1VSSVtvcGVuc3NsLXN5cy0wLjku
MTE4LnNoYTI1NnN1bV0gPSAiMTljNDEzZDZlYzllYmFmNWUxYzgyOWQzNTVjYjNlOWY3ODM3Nzhk
NzAwZjEzNWJlMDkyMWQ1MmZjZTNjNjBhZSIKIFNSQ19VUklbcGVtLTQuMC4wLnNoYTI1NnN1bV0g
PSAiZDM1NGE5OGEzZDEyNTE1NTVkZTk5ZThmZGQ4YWZkYTA1NTczYzMxYjgyZjU5MDYzYTdiMGEy
OWI1NTI3ZjEyMCIKLVNSQ19VUklbcGtnLWNvbmZpZy0wLjMuMzMuc2hhMjU2c3VtXSA9ICIxOWYx
MzJjODRlY2E1NTJiZjM0Y2FiOGVjODFmMWMxZGNjMjI5YjgxMTYzOGY5ZDI4M2RjZWFiZTU4YzU1
NjllIgotU1JDX1VSSVtwb3J0YWJsZS1hdG9taWMtMS4xNC4wLnNoYTI1NnN1bV0gPSAiM2QyMGQ1
NDk3ZWY4ODAzN2E1MmZmOTgyNjdkMDY2ZTdmMTFmY2M1ZTk5YmJmYmQ1OGE0MjMzNjE5M2FhY2Vj
MyIKK1NSQ19VUklbcGtnLWNvbmZpZy0wLjMuMzQuc2hhMjU2c3VtXSA9ICJmNmI0NjRmYmM3NGUx
NDlhMzkyNDM2YjE3ZDUyM2Y3NjllMDU3Y2I2ODc3ZjZhNWM0NjE4YmM2ZjExODAwNTQ4IgorU1JD
X1VSSVtwb3J0YWJsZS1hdG9taWMtMS4xNS4wLnNoYTI1NnN1bV0gPSAiMDVjOGI2M2U4ZDk2MDlk
YjM4N2YwMzI0OTE4ZjgxZDY4ZmUyNzc0OGYwODRlZjA5MmZiMzU5NTRkMDUzOWE4NSIKIFNSQ19V
UklbcHJvYy1tYWNybzItMS4wLjEwNy5zaGEyNTZzdW1dID0gIjk4NWU3ZWM5YmI3NDVlNmNlNjUz
NWI1NDRkODRkNmNkNmY3YWQ4YmQ3MTFjMzk4OTM4YWU5ODNiOTFhNzY2ZDkiCi1TUkNfVVJJW3B5
bzMtMC4yOS4yLnNoYTI1NnN1bV0gPSAiNDY4OGRkZWRmNDczZTMyNjYyYjliMDY3NjcwMTI5YThh
ZmI4YzE4ZTM1MTQ4MmM3MGQ2MmJhNGE4ODE3MWU4YiIKLVNSQ19VUklbcHlvMy1idWlsZC1jb25m
aWctMC4yOS4yLnNoYTI1NnN1bV0gPSAiZjQxMDI3ZTQxYjRiZDAzZjZlNjBmOWY0MTdmZTI0YTYz
NDFhNmJiNzQ0ZWRkNjJiNmY3MDlmMmE1MmVhMzBlOSIKLVNSQ19VUklbcHlvMy1mZmktMC4yOS4y
LnNoYTI1NnN1bV0gPSAiZTU5MWE5NTUyNmZlYWQwNjc0MzJjM2IzYTMzZmM3NDc3MGI4N2IxZTA0
ZTczNjcxMDkwZDljMjA1NWEyYjMyNyIKLVNSQ19VUklbcHlvMy1tYWNyb3MtMC4yOS4yLnNoYTI1
NnN1bV0gPSAiNzMyMjU4NjhmYzFjZDg0ZWVmMmMzYzIzMGRkYjkxMjczYmYxZGU0NmFlYjhhNDI0
OGRhNzZkMzJhMDkyNGExYyIKLVNSQ19VUklbcHlvMy1tYWNyb3MtYmFja2VuZC0wLjI5LjIuc2hh
MjU2c3VtXSA9ICI1NzE1NzVhYTM3NDlmYTYyMTY3NTdkZDQ3ZDJhM2U3ZWYzNjBmMzI5YTQwZjA2
NjZhOWZiZDE0ODg5MDI0OTUyIgorU1JDX1VSSVtweW8zLTAuMzAuMS5zaGEyNTZzdW1dID0gIjIy
OWNhMTNiOGExNWJiMGQxNDg3YjgxYWI5NzViZmNkOTc1MTM0MTY0OTlhODMxMjAxMWI2MDM2ZTQy
ZTBkZTQiCitTUkNfVVJJW3B5bzMtYnVpbGQtY29uZmlnLTAuMzAuMS5zaGEyNTZzdW1dID0gIjcw
MTMwZTJiNmRkMWVlNTg5YTg3ODgwMjZhNDI5NTYxY2E1YzQwZmE3YTJmYTc5MTRjMjI4MmVkZGFl
MjQ3MDAiCitTUkNfVVJJW3B5bzMtZmZpLTAuMzAuMS5zaGEyNTZzdW1dID0gIjVlN2ZmNzNjNTU1
YzI4NmQyMTJkNGNlN2U1ZmJkYTg0NWE5NzNjNGY2MWJkNWYxNjBmNWYyYzNjMmEwNGQxYzQiCitT
UkNfVVJJW3B5bzMtbWFjcm9zLTAuMzAuMS5zaGEyNTZzdW1dID0gImM0NmQyZTU4NjJjN2JiODIw
N2UzYjYzOWY3MTNkZGEzYzQ5OTkzMzQ0NDc4NDE1NGMxMWQwMTNjNWE2OTFiNjAiCitTUkNfVVJJ
W3B5bzMtbWFjcm9zLWJhY2tlbmQtMC4zMC4xLnNoYTI1NnN1bV0gPSAiMzhiODlmMDY2ZjJhZTcy
YTJhZWY1MmQxNTM3Y2EyZmNkMTA0NDQwZWJmYWRlZTA2ZTk3YWE5MDczOGEyNWI5YiIKIFNSQ19V
UklbcXVvdGUtMS4wLjQ3LnNoYTI1NnN1bV0gPSAiMWZiZjRkYjE0MmE0NzNhOGQ4MGMyNmJiZjE4
NDU0ZWQ0NThiZjhkMjZjODIxOWMzMzFkYWVjZmRiZDA3OTAwMSIKIFNSQ19VUklbc2VsZl9jZWxs
LTEuMy4wLnNoYTI1NnN1bV0gPSAiMmFiNDJjYTAyNzQ5ZTEyMDA5N2UzMjhkOTFkNDE1MzI1YmRm
NDNiMWM3MmM0YzhiYWRmMzczNzVmZTQwYTgxMyIKIFNSQ19VUklbc2hsZXgtMi4wLjEuc2hhMjU2
c3VtXSA9ICJmOGZhZGQ1OWM4NTVlZjIwODBkZWNkZWY4ZmYxNjFlYjY2NjFiODY5MzNjOWQ4MmU1
YmEyOWRjNjAyYTU1YWJhIgogU1JDX1VSSVtzeW4tMi4wLjExOS5zaGEyNTZzdW1dID0gIjg3Mjgz
MWI2NDJkMWEwNzk5OWE5NjJhMzUxZWQzNWI5NTVlYTJjZmM4ZjM4NjIwOTFlMmEyNDBhODRmMTcy
OTciCi1TUkNfVVJJW3RhcmdldC1sZXhpY29uLTAuMTMuNS5zaGEyNTZzdW1dID0gImFkYjY5MzVh
NmY1YzIwMTcwZWVjZWIxYTM4MzVhNDllMTJlMTlkNzkyZjZkZDM0NGNjYzc2YTk4NWNhNWE2Y2Ei
Ci1TUkNfVVJJW3VuaWNvZGUtaWRlbnQtMS4wLjI0LnNoYTI1NnN1bV0gPSAiZTZlNDMxM2NkNWZj
ZDNkYWQ1Y2FmYTE3OTcwMmUyYjI0NGY3NjA5OTFmNDUzOTdkMTRkNGViZjM4MjQ3ZGE3NSIKK1NS
Q19VUklbc3luLTMuMC4xMC5zaGEyNTZzdW1dID0gIjRhZTljY2JlYTNhN2IwYjA5NDQzMDM2NDkw
YzhmMzRhOGIxYjc2MGZkMzQ1ZTVjMGRhZTBhYWM3MThmYWVhNzkiCitTUkNfVVJJW3RhcmdldC1s
ZXhpY29uLTAuMTMuNi5zaGEyNTZzdW1dID0gIjhjNDQ3YmUzYTJhYmZhODRiMmQ5MTY4MGM1NjYw
MGJkNmIyODczODY2ZGUyN2IzNmVjOTExYmU3MDVlMjkxZGEiCitTUkNfVVJJW3VuaWNvZGUtaWRl
bnQtMS4wLjI3LnNoYTI1NnN1bV0gPSAiYTJjNzU0ZDZjMzM3OTVhMWMzMjQ3Mjc0MjhlNWE3ZGVk
YjViMDYxOTVmOTg5MGJkYmNiYTc2MGQzZTI0NjU2MyIKIFNSQ19VUklbdmNwa2ctMC4yLjE1LnNo
YTI1NnN1bV0gPSAiYWNjZDRlYTYyZjdiYjdhODJmZTIzMDY2ZmIwOTU3ZDQ4ZWY2NzdmNmVlYjgy
MTVmMzcyZjUyZTQ4YmIzMjQyNiIKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9w
eXRob24vcHl0aG9uMy1jcnlwdG9ncmFwaHktdmVjdG9ycy5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0
b29scy9weXRob24vcHl0aG9uMy1jcnlwdG9ncmFwaHktdmVjdG9ycy5iYgppbmRleCBlMTliOTYx
MWNjLi5kNWVhZjUwOWJlIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9u
L3B5dGhvbjMtY3J5cHRvZ3JhcGh5LXZlY3RvcnMuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRv
b2xzL3B5dGhvbi9weXRob24zLWNyeXB0b2dyYXBoeS12ZWN0b3JzLmJiCkBAIC05LDggKzksOCBA
QCBMSUNfRklMRVNfQ0hLU1VNID0gImZpbGU6Ly9MSUNFTlNFO21kNT04YzM2MTdkYjRmYjZmYWUw
MWYxZDI1M2FiOTE1MTFlNCBcCiAjIE5PVEU6IE1ha2Ugc3VyZSB0byBrZWVwIHRoaXMgcmVjaXBl
IGF0IHRoZSBzYW1lIHZlcnNpb24gYXMgcHl0aG9uMy1jcnlwdG9ncmFwaHkKICMgICAgICAgVXBn
cmFkZSBib3RoIHJlY2lwZXMgYXQgdGhlIHNhbWUgdGltZQogcmVxdWlyZSBweXRob24zLWNyeXB0
b2dyYXBoeS1jb21tb24uaW5jCi1TUkNfVVJJICs9ICJmaWxlOi8vMDAwMS1weXByb2plY3QudG9t
bC1yZWxheC11dl9idWlsZC11cHBlci1ib3VuZC5wYXRjaCIKLVNSQ19VUklbc2hhMjU2c3VtXSA9
ICJkOTkxMTFmZTVkZDVhOGQ0MDY1MGUzMDBhYWQzNGI2ZTY5MTBjYTE5OGM2NzRiODAwODQ1MGNh
NjlmOGYwNWM0IgorU1JDX1VSSSArPSAiJHtQWVBJX1NSQ19VUkl9IgorU1JDX1VSSVtzaGEyNTZz
dW1dID0gImU5ZWY2NDY4ZmMyYTNjNGM5MzBmNjcwZTgyYTFkMzUyMzgzNzg0ZTIwZjYxZDMzMTVk
ODMxZDkwMWNmYWNjMjUiCiAKIGluaGVyaXQgcHlwaSBweXRob25fdXZfYnVpbGQKIApkaWZmIC0t
Z2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWNyeXB0b2dyYXBoeS12
ZWN0b3JzLzAwMDEtcHlwcm9qZWN0LnRvbWwtcmVsYXgtdXZfYnVpbGQtdXBwZXItYm91bmQucGF0
Y2ggYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtY3J5cHRvZ3JhcGh5LXZl
Y3RvcnMvMDAwMS1weXByb2plY3QudG9tbC1yZWxheC11dl9idWlsZC11cHBlci1ib3VuZC5wYXRj
aApkZWxldGVkIGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDA4YmUxMmUzMC4uMDAwMDAwMDAwMAot
LS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtY3J5cHRvZ3JhcGh5LXZl
Y3RvcnMvMDAwMS1weXByb2plY3QudG9tbC1yZWxheC11dl9idWlsZC11cHBlci1ib3VuZC5wYXRj
aAorKysgL2Rldi9udWxsCkBAIC0xLDI5ICswLDAgQEAKLUZyb20gOTMxNWQ0NGVhMDU5ZDY4NjI5
YzVhZGIzM2RmN2E4NGZhOGVhMDNjMiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKLUZyb206IEph
aXBhdWwgQ2hlZXJuYW0gPGphaXBhdWwuY2hlZXJuYW1AZXN0LnRlY2g+Ci1EYXRlOiBUdWUsIDEz
IE9jdCAyMDI2IDE3OjUzOjI2ICswMDAwCi1TdWJqZWN0OiBbUEFUQ0hdIEFsbG93IHV2LWJ1aWxk
IDAuMTMuMAotCi1VcHN0cmVhbS1TdGF0dXM6IEJhY2twb3J0IFtodHRwczovL2dpdGh1Yi5jb20v
cHljYS9jcnlwdG9ncmFwaHkvY29tbWl0LzFlMGNlZDhhZDYxZDNjODQyMTVmZDc0OWFiYjE4M2U4
N2I1OGNhZWFdCi0KLU5vdGU6IFRoZSB1cHN0cmVhbSBjaGFuZ2UgYWxzbyB1cGRhdGVzIC5naXRo
dWIvcmVxdWlyZW1lbnRzL2J1aWxkLXJlcXVpcmVtZW50cy57aW4sdHh0fSwKLXdoaWNoIG9ubHkg
ZXhpc3QgaW4gdGhlIGdpdCByZXBvc2l0b3J5LiBUaGUgUHlQSSBzZGlzdCB0aGF0IHRoaXMgcmVj
aXBlIGJ1aWxkcwotZnJvbSBjb250YWlucyBqdXN0IHB5cHJvamVjdC50b21sLCBzbyBvbmx5IHRo
YXQgZmlsZSBpcyBwYXRjaGVkIGhlcmUuCi0KLVNpZ25lZC1vZmYtYnk6IEphaXBhdWwgQ2hlZXJu
YW0gPGphaXBhdWwuY2hlZXJuYW1AZXN0LnRlY2g+Ci0tLS0KLSBweXByb2plY3QudG9tbCB8IDIg
Ky0KLSAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKLQotZGlm
ZiAtLWdpdCBhL3B5cHJvamVjdC50b21sIGIvcHlwcm9qZWN0LnRvbWwKLWluZGV4IDBiMTBkY2Mu
LmVlMDM3NTkgMTAwNjQ0Ci0tLS0gYS9weXByb2plY3QudG9tbAotKysrIGIvcHlwcm9qZWN0LnRv
bWwKLUBAIC0xLDUgKzEsNSBAQAotIFtidWlsZC1zeXN0ZW1dCi0tcmVxdWlyZXMgPSBbInV2X2J1
aWxkPj0wLjcuMTksPDAuMTMuMCJdCi0rcmVxdWlyZXMgPSBbInV2X2J1aWxkPj0wLjcuMTksPDAu
MTQuMCJdCi0gYnVpbGQtYmFja2VuZCA9ICJ1dl9idWlsZCIKLSAKLSBbcHJvamVjdF0KLS0tIAot
Mi40MC4wCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMt
Y3J5cHRvZ3JhcGh5LmJiIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWNy
eXB0b2dyYXBoeS5iYgppbmRleCAzMTFiNzMxM2YwLi5hZGQxODFhN2ZhIDEwMDY0NAotLS0gYS9t
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtY3J5cHRvZ3JhcGh5LmJiCisrKyBi
L21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1jcnlwdG9ncmFwaHkuYmIKQEAg
LTExLDEyICsxMSw0NCBAQCBMRFNIQVJFRCArPSAiLXB0aHJlYWQiCiAjIE5PVEU6IE1ha2Ugc3Vy
ZSB0byBrZWVwIHRoaXMgcmVjaXBlIGF0IHRoZSBzYW1lIHZlcnNpb24gYXMgcHl0aG9uMy1jcnlw
dG9ncmFwaHktdmVjdG9ycwogIyAgICAgICBVcGdyYWRlIGJvdGggcmVjaXBlcyBhdCB0aGUgc2Ft
ZSB0aW1lCiByZXF1aXJlIHB5dGhvbjMtY3J5cHRvZ3JhcGh5LWNvbW1vbi5pbmMKLVNSQ19VUklb
c2hhMjU2c3VtXSA9ICI3YjQ2MTY1YmI1NmViNDcwNGUyZWFhZjg2ZjNjOTQwZDE5MTU0NTM1ZDli
MGNhN2Q2ZDU5MGIwNDA2MGUwMGQ1IgorU1JDX1VSSVtzaGEyNTZzdW1dID0gIjFmNzYzYzViY2I3
MGJkM2VkY2Y5NGJhMDg1ZWE1NzZkZTNlMWY4Y2E3NzcwM2I3YzA2ODM4YTY3NzYyZDc0ODMiCiAK
IFNSQ19VUkkgKz0gImZpbGU6Ly8wMDAxLXB5cHJvamVjdC50b21sLXJlbW92ZS1iZW5jaG1hcmst
ZGlzYWJsZS1vcHRpb24ucGF0Y2ggXAotICAgICAgICAgICAgZmlsZTovL2NoZWNrLW1lbWZyZWUu
cHkgXAotICAgICAgICAgICAgZmlsZTovL3J1bi1wdGVzdCBcCi0gICAgICAgICAgICBmaWxlOi8v
MDAwMS1SYWlzZS1JbnZhbGlkVGFnLW9uLUFFQUQtZmluYWxpemUtZmFpbHVyZS1yZWdhcmRsZXNz
LnBhdGNoIFwKKyAgICAgICAgICAgZmlsZTovL2NoZWNrLW1lbWZyZWUucHkgXAorICAgICAgICAg
ICBmaWxlOi8vcnVuLXB0ZXN0IFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYXNuMS8w
LjI1LjEgXAorICAgICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9hc24xX2Rlcml2ZS8wLjI1LjEg
XAorICAgICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9iYXNlNjQvMC4yMy4xIFwKKyAgICAgICAg
ICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYml0ZmxhZ3MvMi4xMy4yIFwKKyAgICAgICAgICAgY3JhdGU6
Ly9jcmF0ZXMuaW8vY2MvMS4xMi4wIFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vY2Zn
LWlmLzEuMC41IFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vZmluZC1tc3ZjLXRvb2xz
LzAuMS4xNiBcCisgICAgICAgICAgIGNyYXRlOi8vY3JhdGVzLmlvL2ZvcmVpZ24tdHlwZXMvMC4z
LjIgXAorICAgICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9mb3JlaWduLXR5cGVzLXNoYXJlZC8w
LjEuMSBcCisgICAgICAgICAgIGNyYXRlOi8vY3JhdGVzLmlvL2hlY2svMC41LjAgXAorICAgICAg
ICAgICBjcmF0ZTovL2NyYXRlcy5pby9pdG9hLzEuMC4xOSBcCisgICAgICAgICAgIGNyYXRlOi8v
Y3JhdGVzLmlvL2xpYmMvMC4yLjE5MSBcCisgICAgICAgICAgIGNyYXRlOi8vY3JhdGVzLmlvL29u
Y2VfY2VsbC8xLjIxLjQgXAorICAgICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9vcGVuc3NsLzAu
MTAuODIgXAorICAgICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9vcGVuc3NsLW1hY3Jvcy8wLjEu
MSBcCisgICAgICAgICAgIGNyYXRlOi8vY3JhdGVzLmlvL29wZW5zc2wtc3lzLzAuOS4xMTggXAor
ICAgICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9wZW0vNC4wLjAgXAorICAgICAgICAgICBjcmF0
ZTovL2NyYXRlcy5pby9wa2ctY29uZmlnLzAuMy4zNCBcCisgICAgICAgICAgIGNyYXRlOi8vY3Jh
dGVzLmlvL3BvcnRhYmxlLWF0b21pYy8xLjE1LjAgXAorICAgICAgICAgICBjcmF0ZTovL2NyYXRl
cy5pby9wcm9jLW1hY3JvMi8xLjAuMTA3IFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
cHlvMy8wLjMwLjEgXAorICAgICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9weW8zLWJ1aWxkLWNv
bmZpZy8wLjMwLjEgXAorICAgICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9weW8zLWZmaS8wLjMw
LjEgXAorICAgICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9weW8zLW1hY3Jvcy8wLjMwLjEgXAor
ICAgICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9weW8zLW1hY3Jvcy1iYWNrZW5kLzAuMzAuMSBc
CisgICAgICAgICAgIGNyYXRlOi8vY3JhdGVzLmlvL3F1b3RlLzEuMC40NyBcCisgICAgICAgICAg
IGNyYXRlOi8vY3JhdGVzLmlvL3NlbGZfY2VsbC8xLjMuMCBcCisgICAgICAgICAgIGNyYXRlOi8v
Y3JhdGVzLmlvL3NobGV4LzIuMC4xIFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc3lu
LzIuMC4xMTkgXAorICAgICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9zeW4vMy4wLjEwIFwKKyAg
ICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdGFyZ2V0LWxleGljb24vMC4xMy42IFwKKyAgICAg
ICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdW5pY29kZS1pZGVudC8xLjAuMjcgXAorICAgICAgICAg
ICBjcmF0ZTovL2NyYXRlcy5pby92Y3BrZy8wLjIuMTUgXAogICAgICAgICAgICAiCiAKIHJlcXVp
cmUgJHtCUE59LWNyYXRlcy5pbmMKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9w
eXRob24vcHl0aG9uMy1jcnlwdG9ncmFwaHkvMDAwMS1SYWlzZS1JbnZhbGlkVGFnLW9uLUFFQUQt
ZmluYWxpemUtZmFpbHVyZS1yZWdhcmRsZXNzLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xz
L3B5dGhvbi9weXRob24zLWNyeXB0b2dyYXBoeS8wMDAxLVJhaXNlLUludmFsaWRUYWctb24tQUVB
RC1maW5hbGl6ZS1mYWlsdXJlLXJlZ2FyZGxlc3MucGF0Y2gKZGVsZXRlZCBmaWxlIG1vZGUgMTAw
NjQ0CmluZGV4IDRjM2JlMzIxZWUuLjAwMDAwMDAwMDAKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRv
b2xzL3B5dGhvbi9weXRob24zLWNyeXB0b2dyYXBoeS8wMDAxLVJhaXNlLUludmFsaWRUYWctb24t
QUVBRC1maW5hbGl6ZS1mYWlsdXJlLXJlZ2FyZGxlc3MucGF0Y2gKKysrIC9kZXYvbnVsbApAQCAt
MSw1MyArMCwwIEBACi1Gcm9tIDA5OGIzYjE4MTZjMzU0MTg0N2I1MDdiMmIxZTBhZTJlM2FhODUx
MDIgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCi1Gcm9tOiBBbGV4IEdheW5vciA8YWxleC5nYXlu
b3JAZ21haWwuY29tPgotRGF0ZTogU2F0LCA1IFNlcCAyMDI2IDE3OjExOjUzIC0wNDAwCi1TdWJq
ZWN0OiBbUEFUQ0hdIFJhaXNlIEludmFsaWRUYWcgb24gQUVBRCBmaW5hbGl6ZSBmYWlsdXJlIHJl
Z2FyZGxlc3Mgb2YgZXJyb3IKLSBxdWV1ZSAoIzE1NTk2KQotCi1PcGVuU1NMIGY3ZDJkMmFjZWYg
KG9wZW5zc2wvb3BlbnNzbCMzMjU4Nykgbm93IHB1c2hlcyBQUk9WX1JfQkFEX0RFQ1JZUFQKLW9u
dG8gdGhlIGVycm9yIHF1ZXVlIHdoZW4gYW4gQUVBRCB0YWcgY2hlY2sgZmFpbHMgaW4gRVZQX0Rl
Y3J5cHRGaW5hbF9leC4KLU91ciBmaW5hbGl6ZSBvbmx5IG1hcHBlZCBmYWlsdXJlcyB0byBJbnZh
bGlkVGFnIHdoZW4gdGhlIGVycm9yIHF1ZXVlIHdhcwotZW1wdHksIHNvIG9uIE9wZW5TU0wgbWFz
dGVyIGEgYmFkIEdDTSB0YWcgc3VyZmFjZWQgYXMgYSBWYWx1ZUVycm9yIGFib3V0Ci1ibG9jayBs
ZW5ndGggaW5zdGVhZC4KLQotRm9yIG1vZGVzIHdpdGggYW4gYXV0aGVudGljYXRpb24gdGFnLCB0
cmVhdCBhbnkgZmluYWxpemUgZmFpbHVyZSBhcwotSW52YWxpZFRhZy4gT2xkZXIgT3BlblNTTCwg
Qm9yaW5nU1NMLCBBV1MtTEMsIGFuZCBMaWJyZVNTTCBzdGlsbCBsZWF2ZQotdGhlIHF1ZXVlIGVt
cHR5LCBzbyBiZWhhdmlvciB0aGVyZSBpcyB1bmNoYW5nZWQuCi0KLUNsYXVkZS1TZXNzaW9uOiBo
dHRwczovL2NsYXVkZS5haS9jb2RlL3Nlc3Npb25fMDFFZzRqakRSaUxjQlFyZEVGc0wzZkNECi0K
LUNvLWF1dGhvcmVkLWJ5OiBDbGF1ZGUgRmFibGUgNS4xIDxub3JlcGx5QGFudGhyb3BpYy5jb20+
Ci0KLVVwc3RyZWFtLVN0YXR1czogQmFja3BvcnQgW2h0dHBzOi8vZ2l0aHViLmNvbS9weWNhL2Ny
eXB0b2dyYXBoeS9jb21taXQvZTgzYmJlNThlMzczNTM2NjM2YmFhYTdjMzNhNjRhNmU4ZjA0Yzk1
M10KLVNpZ25lZC1vZmYtYnk6IEphaXBhdWwgQ2hlZXJuYW0gPGphaXBhdWwuY2hlZXJuYW1AZXN0
LnRlY2g+Ci0tLS0KLSBzcmMvcnVzdC9zcmMvYmFja2VuZC9jaXBoZXJzLnJzIHwgMTYgKysrKysr
KysrKy0tLS0tLQotIDEgZmlsZSBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9u
cygtKQotCi1kaWZmIC0tZ2l0IGEvc3JjL3J1c3Qvc3JjL2JhY2tlbmQvY2lwaGVycy5ycyBiL3Ny
Yy9ydXN0L3NyYy9iYWNrZW5kL2NpcGhlcnMucnMKLWluZGV4IGY4NTBiZWYuLjA3M2JlZTMgMTAw
NjQ0Ci0tLS0gYS9zcmMvcnVzdC9zcmMvYmFja2VuZC9jaXBoZXJzLnJzCi0rKysgYi9zcmMvcnVz
dC9zcmMvYmFja2VuZC9jaXBoZXJzLnJzCi1AQCAtMjMzLDEyICsyMzMsMTYgQEAgaW1wbCBDaXBo
ZXJDb250ZXh0IHsKLSAgICAgICAgIHB5OiBweW8zOjpQeXRob248J3A+LAotICAgICApIC0+IENy
eXB0b2dyYXBoeVJlc3VsdDxweW8zOjpCb3VuZDwncCwgcHlvMzo6dHlwZXM6OlB5Qnl0ZXM+PiB7
Ci0gICAgICAgICBsZXQgbXV0IG91dF9idWYgPSB2ZWMhWzA7IHNlbGYuY3R4LmJsb2NrX3NpemUo
KV07Ci0tICAgICAgICBsZXQgbiA9IHNlbGYuY3R4LmNpcGhlcl9maW5hbCgmbXV0IG91dF9idWYp
Lm9yX2Vsc2UofGV8IHsKLS0gICAgICAgICAgICBpZiBlLmVycm9ycygpLmlzX2VtcHR5KCkKLS0g
ICAgICAgICAgICAgICAgJiYgc2VsZgotLSAgICAgICAgICAgICAgICAgICAgLnB5X21vZGUKLS0g
ICAgICAgICAgICAgICAgICAgIC5iaW5kKHB5KQotLSAgICAgICAgICAgICAgICAgICAgLmlzX2lu
c3RhbmNlKCZ0eXBlczo6TU9ERV9XSVRIX0FVVEhFTlRJQ0FUSU9OX1RBRy5nZXQocHkpPyk/Ci0r
ICAgICAgICBsZXQgbiA9IHNlbGYuY3R4LmNpcGhlcl9maW5hbCgmbXV0IG91dF9idWYpLm9yX2Vs
c2UofF98IHsKLSsgICAgICAgICAgICAvLyBGb3IgYXV0aGVudGljYXRlZCBtb2RlcywgdGhlIG9u
bHkgd2F5IGZpbmFsaXplIGNhbiBmYWlsIGlzIGEKLSsgICAgICAgICAgICAvLyB0YWcgbWlzbWF0
Y2guIE9sZGVyIE9wZW5TU0wgdmVyc2lvbnMgKGFuZCBCb3JpbmdTU0wsIEFXUy1MQywKLSsgICAg
ICAgICAgICAvLyBhbmQgTGlicmVTU0wpIGxlYXZlIHRoZSBlcnJvciBxdWV1ZSBlbXB0eSBpbiB0
aGF0IGNhc2UsIHdoaWxlCi0rICAgICAgICAgICAgLy8gT3BlblNTTCA+PSA0LjEgcHVzaGVzIFBS
T1ZfUl9CQURfREVDUllQVCwgc28gd2UgY2FuJ3Qga2V5IG9uCi0rICAgICAgICAgICAgLy8gdGhl
IGVycm9yIHF1ZXVlLgotKyAgICAgICAgICAgIGlmIHNlbGYKLSsgICAgICAgICAgICAgICAgLnB5
X21vZGUKLSsgICAgICAgICAgICAgICAgLmJpbmQocHkpCi0rICAgICAgICAgICAgICAgIC5pc19p
bnN0YW5jZSgmdHlwZXM6Ok1PREVfV0lUSF9BVVRIRU5USUNBVElPTl9UQUcuZ2V0KHB5KT8pPwot
ICAgICAgICAgICAgIHsKLSAgICAgICAgICAgICAgICAgcmV0dXJuIEVycihDcnlwdG9ncmFwaHlF
cnJvcjo6ZnJvbShleGNlcHRpb25zOjpJbnZhbGlkVGFnOjpuZXdfZXJyKCgpKSkpOwotICAgICAg
ICAgICAgIH0KZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9u
My1jcnlwdG9ncmFwaHkvMDAwMS1weXByb2plY3QudG9tbC1yZW1vdmUtYmVuY2htYXJrLWRpc2Fi
bGUtb3B0aW9uLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWNy
eXB0b2dyYXBoeS8wMDAxLXB5cHJvamVjdC50b21sLXJlbW92ZS1iZW5jaG1hcmstZGlzYWJsZS1v
cHRpb24ucGF0Y2gKaW5kZXggMDEyZjdlNTc2MS4uNGY2YjBiZmIzYSAxMDA2NDQKLS0tIGEvbWV0
YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWNyeXB0b2dyYXBoeS8wMDAxLXB5cHJv
amVjdC50b21sLXJlbW92ZS1iZW5jaG1hcmstZGlzYWJsZS1vcHRpb24ucGF0Y2gKKysrIGIvbWV0
YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWNyeXB0b2dyYXBoeS8wMDAxLXB5cHJv
amVjdC50b21sLXJlbW92ZS1iZW5jaG1hcmstZGlzYWJsZS1vcHRpb24ucGF0Y2gKQEAgLTEsNCAr
MSw0IEBACi1Gcm9tIDFlODY3MDBlZDQ3ODA3MTJmOWMyYTc4ZGQxYjk4Y2RlOTJkNjc0ZTIgTW9u
IFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIDJhOTQzZjk4MGJlNGY1NDljZDgwZDk2NDFiZmQw
YThlOWQyYzY4MmUgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBNaW5nbGkgWXUgPG1p
bmdsaS55dUB3aW5kcml2ZXIuY29tPgogRGF0ZTogVHVlLCAxNyBNYXkgMjAyMiAxNzoyMjo0OCAr
MDgwMAogU3ViamVjdDogW1BBVENIXSBweXByb2plY3QudG9tbDogcmVtb3ZlIC0tYmVuY2htYXJr
LWRpc2FibGUgb3B0aW9uCkBAIC0yNiwxMCArMjYsMTAgQEAgU2lnbmVkLW9mZi1ieTogVGltIE9y
bGluZyA8dGltLm9ybGluZ0Brb25zdWxrby5jb20+CiAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0
aW9uKCspLCAxIGRlbGV0aW9uKC0pCiAKIGRpZmYgLS1naXQgYS9weXByb2plY3QudG9tbCBiL3B5
cHJvamVjdC50b21sCi1pbmRleCBkMDE4N2E4Li5jYmVjN2ExIDEwMDY0NAoraW5kZXggNTcyZmRj
OS4uMWMyOWIwOCAxMDA2NDQKIC0tLSBhL3B5cHJvamVjdC50b21sCiArKysgYi9weXByb2plY3Qu
dG9tbAotQEAgLTE0MSw3ICsxNDEsNyBAQCBleGNsdWRlID0gWworQEAgLTE0Miw3ICsxNDIsNyBA
QCBleGNsdWRlID0gWwogIF0KICAKICBbdG9vbC5weXRlc3QuaW5pX29wdGlvbnNdCi0tIAoyLjQ3
LjEKCg==

--===============1364336014234012609==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-cryptography-changelog.txt"

51.0.1 - 2026-12-03
~~~~~~~~~~~~~~~~~~~

51.0.0 - 2026-12-01
~~~~~~~~~~~~~~~~~~~

  Credit to **@X1AOxiang** for reporting the issue. **CVE-2026-69247**

--===============1364336014234012609==--
