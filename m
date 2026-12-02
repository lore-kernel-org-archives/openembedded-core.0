Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.31011.1796196161446104175
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 23:22:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=qGmvpOp8;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=v1iRxNUr;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a235a25410-221915f7-949b-4208-a8f4-577072f92e9e-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796196160;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=zhaleWSphXuQkd1XZxfY8G1qk60P60d5DdArw6+LFhM=;
	b=qGmvpOp88Yz2EnxDsplX5HW6m3zl7L3AslQ22kt72Nx0Ixs+TjhWkqEKAgStkQ0M
	F6y4kOmaeqXYlAk/SZcCTwKYGBw47ovXuESAms8RTByZiIjICSykUGPJPM2jz+XatNk
	fdmGbQ0oyopnBlDaoLKOYTQbOW38EarFBWOc6MR4=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796196160;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=zhaleWSphXuQkd1XZxfY8G1qk60P60d5DdArw6+LFhM=;
	b=v1iRxNUrinQn+pmV8ivRNUKu0pstOP5JtuFIW37R3CfsmWTiK3vWxpORgfEFiaD4
	hc0jmy82T6cuCH6yQUAZpAApmYRhu2qj+g7wfqb5smFOUuqhyjjK7r1XiBvse8H0nRe
	4BibuaWU91LpnePuI4a6mznSYniL+FrKM03VwGcU=
Content-Type: multipart/mixed; boundary="===============4282092016500821158=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Tim Orling <tim.orling@konsulko.com>, 
	Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-cryptography-vectors,python3-cryptography: upgrading to
 51.0.0 SUCCEEDED
Message-ID: <010101a235a25410-221915f7-949b-4208-a8f4-577072f92e9e-000000@us-west-2.amazonses.com>
Date: Wed, 2 Dec 2026 07:22:40 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.02-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 07:22:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251788

--===============4282092016500821158==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-cryptography-vectors,python3-cryptography* to *51.0.0* has Succeeded.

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
From a2a04e551bc9f698e8558fb98d6adf9abd89f0af Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 2 Dec 2026 05:12:47 +0000
Subject: [PATCH] python3-cryptography-vectors,python3-cryptography: upgrade
 50.0.2 -> 51.0.0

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
index 37bac765d0..314f1a49aa 100644
--- a/meta/recipes-devtools/python/python3-cryptography-common.inc
+++ b/meta/recipes-devtools/python/python3-cryptography-common.inc
@@ -3,4 +3,4 @@
 #
 # Additionally AUH will detect that they share this .inc file and
 # perform a lockstep upgrade for both.
-PV = "50.0.2"
+PV = "51.0.0"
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
index e19b9611cc..1217e8a7f0 100644
--- a/meta/recipes-devtools/python/python3-cryptography-vectors.bb
+++ b/meta/recipes-devtools/python/python3-cryptography-vectors.bb
@@ -9,8 +9,8 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=8c3617db4fb6fae01f1d253ab91511e4 \
 # NOTE: Make sure to keep this recipe at the same version as python3-cryptography
 #       Upgrade both recipes at the same time
 require python3-cryptography-common.inc
-SRC_URI += "file://0001-pyproject.toml-relax-uv_build-upper-bound.patch"
-SRC_URI[sha256sum] = "d99111fe5dd5a8d40650e300aad34b6e6910ca198c674b8008450ca69f8f05c4"
+SRC_URI += "${PYPI_SRC_URI}"
+SRC_URI[sha256sum] = "bd06fa03e7ef225dbd793f9ca4301511d3473db187577fb5620b74b07256c688"
 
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
index 311b7313f0..616c1d6974 100644
--- a/meta/recipes-devtools/python/python3-cryptography.bb
+++ b/meta/recipes-devtools/python/python3-cryptography.bb
@@ -11,12 +11,44 @@ LDSHARED += "-pthread"
 # NOTE: Make sure to keep this recipe at the same version as python3-cryptography-vectors
 #       Upgrade both recipes at the same time
 require python3-cryptography-common.inc
-SRC_URI[sha256sum] = "7b46165bb56eb4704e2eaaf86f3c940d19154535d9b0ca7d6d590b04060e00d5"
+SRC_URI[sha256sum] = "e0de4d4939458eb3e8efac86b398959959930babc6931572792f9ba8e5c5d47d"
 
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
index 012f7e5761..7ccb87d9ee 100644
--- a/meta/recipes-devtools/python/python3-cryptography/0001-pyproject.toml-remove-benchmark-disable-option.patch
+++ b/meta/recipes-devtools/python/python3-cryptography/0001-pyproject.toml-remove-benchmark-disable-option.patch
@@ -1,4 +1,4 @@
-From 1e86700ed4780712f9c2a78dd1b98cde92d674e2 Mon Sep 17 00:00:00 2001
+From 6d9bc9fa5a09fa757b7553312560bb76119eddb0 Mon Sep 17 00:00:00 2001
 From: Mingli Yu <mingli.yu@windriver.com>
 Date: Tue, 17 May 2022 17:22:48 +0800
 Subject: [PATCH] pyproject.toml: remove --benchmark-disable option
@@ -26,10 +26,10 @@ Signed-off-by: Tim Orling <tim.orling@konsulko.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/pyproject.toml b/pyproject.toml
-index d0187a8..cbec7a1 100644
+index 23ecdcd..5021e3d 100644
 --- a/pyproject.toml
 +++ b/pyproject.toml
-@@ -141,7 +141,7 @@ exclude = [
+@@ -142,7 +142,7 @@ exclude = [
  ]
  
  [tool.pytest.ini_options]
-- 
2.47.1


--===============4282092016500821158==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-cryptography-vectors: PKGV changed from 50.0.2 [default] to 51.0.0 [default]
packages/x86-64-v3-poky-linux/python3-cryptography-vectors: PV changed from "50.0.2" to "51.0.0"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors: SRC_URI changed from "https://files.pythonhosted.org/packages/source/c/cryptography_vectors/cryptography_vectors-50.0.2.tar.gz file://0001-pyproject.toml-relax-uv_build-upper-bound.patch" to "https://files.pythonhosted.org/packages/source/c/cryptography_vectors/cryptography_vectors-51.0.0.tar.gz https://files.pythonhosted.org/packages/source/c/cryptography_vectors/cryptography_vectors-51.0.0.tar.gz"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-dbg: PKGV changed from 50.0.2 [default] to 51.0.0 [default]
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-dbg: PV changed from "50.0.2" to "51.0.0"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-dev: PKGV changed from 50.0.2 [default] to 51.0.0 [default]
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-dev: PV changed from "50.0.2" to "51.0.0"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-doc: PKGV changed from 50.0.2 [default] to 51.0.0 [default]
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-doc: PV changed from "50.0.2" to "51.0.0"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-locale: PKGV changed from 50.0.2 [default] to 51.0.0 [default]
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-locale: PV changed from "50.0.2" to "51.0.0"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-src: PKGV changed from 50.0.2 [default] to 51.0.0 [default]
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-src: PV changed from "50.0.2" to "51.0.0"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-staticdev: PKGV changed from 50.0.2 [default] to 51.0.0 [default]
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors-staticdev: PV changed from "50.0.2" to "51.0.0"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors: PKGV changed from 50.0.2 [default] to 51.0.0 [default]
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors: PV changed from "50.0.2" to "51.0.0"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors: FILELIST: directory renamed /usr/lib/python3.15/site-packages/cryptography_vectors-50.0.2.dist-info -> /usr/lib/python3.15/site-packages/cryptography_vectors-51.0.0.dist-info, added "/usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-nopsw.key.pub /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/empty-san.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed25519-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mldsa44-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP384r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/certs/p256-p256-nul-key-id.pub /usr/lib/python3.15/site-packages/cryptography_vectors/x509/requests/two-extension-requests.pem /usr/lib/python3.1
 5/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP384r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dsa-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/rsa-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/crl_issuer_invalid_numeric_string.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-nopsw.key /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-x942-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/DSA/custom/nilpotent-pkcs8.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed25519-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed25519-v2.der /usr/lib/python3.15/si
 te-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2-with-compressed-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/Traditional_OpenSSL_Serialization/dsa-inconsistent-public-key.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v1-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP320r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP224r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dsa-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x25519-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/rsa-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetri
 c/PKCS8/ed448-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x25519-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP512r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-pkcs3-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/certs/p256-mldsa44-ed25519.pub /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-x942-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP320r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP224r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-pkcs3-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x448-v2-with-wro
 ng-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/ca/rsa_2040_key.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP256r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/DER_Serialization/dsa-oversized-pkcs8.der /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/ca/rsa_2047_key.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-psw.key.pub /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mldsa44-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/x509/ocsp/resp-unsuccessful-response-bytes.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mlkem768-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpo
 olP256r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed448-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/certs/p256-p256-nul-principal.pub /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/empty-ian.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-psw.key /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mlkem768-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/MLDSA/composite-mldsa44-ed25519-sha512.json /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP512r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x448-v2-with-public-key.der"
packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors: PKGSIZE changed from 124429301 to 124482304 (+0%)
Changes to packages/x86-64-v3-poky-linux/python3-cryptography-vectors (sysroot):
  /usr/lib/python3.15/site-packages/cryptography_vectors-50.0.2.dist-info moved to /usr/lib/python3.15/site-packages/cryptography_vectors-51.0.0.dist-info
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
packages/x86-64-v3-poky-linux/python3-cryptography: PKGV changed from 50.0.2 [default] to 51.0.0 [default]
packages/x86-64-v3-poky-linux/python3-cryptography: PV changed from "50.0.2" to "51.0.0"
packages/x86-64-v3-poky-linux/python3-cryptography: SRC_URI changed from "https://files.pythonhosted.org/packages/source/c/cryptography/cryptography-50.0.2.tar.gz file://0001-pyproject.toml-remove-benchmark-disable-option.patch file://check-memfree.py file://run-ptest file://0001-Raise-InvalidTag-on-AEAD-finalize-failure-regardless.patch crate://crates.io/asn1/0.24.1 crate://crates.io/asn1_derive/0.24.1 crate://crates.io/base64/0.23.0 crate://crates.io/bitflags/2.13.1 crate://crates.io/cc/1.4.0 crate://crates.io/cfg-if/1.0.4 crate://crates.io/find-msvc-tools/0.1.9 crate://crates.io/foreign-types/0.3.2 crate://crates.io/foreign-types-shared/0.1.1 crate://crates.io/heck/0.5.0 crate://crates.io/itoa/1.0.18 crate://crates.io/libc/0.2.189 crate://crates.io/once_cell/1.21.4 crate://crates.io/openssl/0.10.81 crate://crates.io/openssl-macros/0.1.1 crate://crates.io/openssl-sys/0.9.117 crate://crates.io/pem/4.0.0 crate://crates.io/pkg-config/0.3.33 crate://crates.io/portable-atomic/1.14.0 cra
 te://crates.io/proc-macro2/1.0.107 crate://crates.io/pyo3/0.29.2 crate://crates.io/pyo3-build-config/0.29.2 crate://crates.io/pyo3-ffi/0.29.2 crate://crates.io/pyo3-macros/0.29.2 crate://crates.io/pyo3-macros-backend/0.29.2 crate://crates.io/quote/1.0.47 crate://crates.io/self_cell/1.3.0 crate://crates.io/shlex/2.0.1 crate://crates.io/syn/2.0.119 crate://crates.io/target-lexicon/0.13.5 crate://crates.io/unicode-ident/1.0.24 crate://crates.io/vcpkg/0.2.15" to "https://files.pythonhosted.org/packages/source/c/cryptography/cryptography-51.0.0.tar.gz file://0001-pyproject.toml-remove-benchmark-disable-option.patch file://check-memfree.py file://run-ptest crate://crates.io/asn1/0.25.1 crate://crates.io/asn1_derive/0.25.1 crate://crates.io/base64/0.23.1 crate://crates.io/bitflags/2.13.2 crate://crates.io/cc/1.12.0 crate://crates.io/cfg-if/1.0.5 crate://crates.io/find-msvc-tools/0.1.16 crate://crates.io/foreign-types/0.3.2 crate://crates.io/foreign-types-shared/0.1.1 crate://crates.io/heck
 /0.5.0 crate://crates.io/itoa/1.0.19 crate://crates.io/libc/0.2.191 crate://crates.io/once_cell/1.21.4 crate://crates.io/openssl/0.10.82 crate://crates.io/openssl-macros/0.1.1 crate://crates.io/openssl-sys/0.9.118 crate://crates.io/pem/4.0.0 crate://crates.io/pkg-config/0.3.34 crate://crates.io/portable-atomic/1.15.0 crate://crates.io/proc-macro2/1.0.107 crate://crates.io/pyo3/0.30.1 crate://crates.io/pyo3-build-config/0.30.1 crate://crates.io/pyo3-ffi/0.30.1 crate://crates.io/pyo3-macros/0.30.1 crate://crates.io/pyo3-macros-backend/0.30.1 crate://crates.io/quote/1.0.47 crate://crates.io/self_cell/1.3.0 crate://crates.io/shlex/2.0.1 crate://crates.io/syn/2.0.119 crate://crates.io/syn/3.0.10 crate://crates.io/target-lexicon/0.13.6 crate://crates.io/unicode-ident/1.0.27 crate://crates.io/vcpkg/0.2.15 crate://crates.io/asn1/0.25.1 crate://crates.io/asn1_derive/0.25.1 crate://crates.io/base64/0.23.1 crate://crates.io/bitflags/2.13.2 crate://crates.io/cc/1.12.0 crate://crates.io/cfg-if/1
 .0.5 crate://crates.io/find-msvc-tools/0.1.16 crate://crates.io/foreign-types/0.3.2 crate://crates.io/foreign-types-shared/0.1.1 crate://crates.io/heck/0.5.0 crate://crates.io/itoa/1.0.19 crate://crates.io/libc/0.2.191 crate://crates.io/once_cell/1.21.4 crate://crates.io/openssl/0.10.82 crate://crates.io/openssl-macros/0.1.1 crate://crates.io/openssl-sys/0.9.118 crate://crates.io/pem/4.0.0 crate://crates.io/pkg-config/0.3.34 crate://crates.io/portable-atomic/1.15.0 crate://crates.io/proc-macro2/1.0.107 crate://crates.io/pyo3/0.30.1 crate://crates.io/pyo3-build-config/0.30.1 crate://crates.io/pyo3-ffi/0.30.1 crate://crates.io/pyo3-macros/0.30.1 crate://crates.io/pyo3-macros-backend/0.30.1 crate://crates.io/quote/1.0.47 crate://crates.io/self_cell/1.3.0 crate://crates.io/shlex/2.0.1 crate://crates.io/syn/2.0.119 crate://crates.io/syn/3.0.10 crate://crates.io/target-lexicon/0.13.6 crate://crates.io/unicode-ident/1.0.27 crate://crates.io/vcpkg/0.2.15"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-dbg: PKGV changed from 50.0.2 [default] to 51.0.0 [default]
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-dbg: PV changed from "50.0.2" to "51.0.0"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-dbg: PKGSIZE changed from 2029416 to 2023184 (-0%)
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-dev: PKGV changed from 50.0.2 [default] to 51.0.0 [default]
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-dev: PV changed from "50.0.2" to "51.0.0"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-doc: PKGV changed from 50.0.2 [default] to 51.0.0 [default]
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-doc: PV changed from "50.0.2" to "51.0.0"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-locale: PKGV changed from 50.0.2 [default] to 51.0.0 [default]
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-locale: PV changed from "50.0.2" to "51.0.0"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-ptest: PKGV changed from 50.0.2 [default] to 51.0.0 [default]
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-ptest: PV changed from "50.0.2" to "51.0.0"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-ptest: PKGSIZE changed from 2096632 to 2152415 (+3%)
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-src: PKGV changed from 50.0.2 [default] to 51.0.0 [default]
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-src: PV changed from "50.0.2" to "51.0.0"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-staticdev: PKGV changed from 50.0.2 [default] to 51.0.0 [default]
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography-staticdev: PV changed from "50.0.2" to "51.0.0"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography: PKGV changed from 50.0.2 [default] to 51.0.0 [default]
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography: PV changed from "50.0.2" to "51.0.0"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography: FILELIST: directory renamed /usr/lib/python3.15/site-packages/cryptography-50.0.2.dist-info -> /usr/lib/python3.15/site-packages/cryptography-51.0.0.dist-info, directory renamed /usr/lib/python3.15/site-packages/cryptography-50.0.2.dist-info/licenses -> /usr/lib/python3.15/site-packages/cryptography-51.0.0.dist-info/licenses, added "/usr/lib/python3.15/site-packages/cryptography/hazmat/bindings/_rust/fernet.pyi"
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography: PKGSIZE changed from 6632551 to 6835695 (+3%)
Changes to packages/x86-64-v3-poky-linux/python3-cryptography (sysroot):
  /usr/lib/python3.15/site-packages/cryptography-50.0.2.dist-info moved to /usr/lib/python3.15/site-packages/cryptography-51.0.0.dist-info
  /usr/lib/python3.15/site-packages/cryptography/hazmat/bindings/_rust/fernet.pyi was added

--===============4282092016500821158==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-cryptography-vectors/python3-cryptography-vectors: FILELIST: directory renamed /usr/lib/python3.15/site-packages/cryptography_vectors-50.0.2.dist-info -> /usr/lib/python3.15/site-packages/cryptography_vectors-51.0.0.dist-info, added "/usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP256r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/rsa-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed448-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/Traditional_OpenSSL_Serialization/dsa-inconsistent-public-key.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mlkem768-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/certs/p256-mldsa44-ed25519.pub /usr/lib/python3.15/site-packages/cryptography_vectors/as
 ymmetric/EC/brainpoolP320r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP224r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed25519-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v1-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/rsa-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-x942-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/ca/rsa_2047_key.pem /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/ca/rsa_2040_key.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-x942-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asy
 mmetric/PKCS8/dh-pkcs3-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/empty-ian.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP512r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed25519-v2.der /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/crl_issuer_invalid_numeric_string.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x25519-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dsa-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-psw.key.pub /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-psw.key /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/certs/p256-p256-nul-key-id.pub /usr/lib/python3.15/site-packages/cryptography_vectors/a
 symmetric/PKCS8/ed25519-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/DER_Serialization/dsa-oversized-pkcs8.der /usr/lib/python3.15/site-packages/cryptography_vectors/x509/ocsp/resp-unsuccessful-response-bytes.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x448-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP512r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/x509/requests/two-extension-requests.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-nopsw.key /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/mldsa44-ed25519-nopsw.key.pub /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP384r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2-with-wrong-public-key.der /usr/lib/python3.1
 5/site-packages/cryptography_vectors/asymmetric/DSA/custom/nilpotent-pkcs8.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP320r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP224r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mldsa44-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/OpenSSH/certs/p256-p256-nul-principal.pub /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/mlkem768-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/MLDSA/composite-mldsa44-ed25519-sha512.json /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP256r1-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x448-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/
 asymmetric/PKCS8/mldsa44-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ed448-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/EC/brainpoolP384r1-pub-explicit-no-seed.pem /usr/lib/python3.15/site-packages/cryptography_vectors/x509/custom/empty-san.pem /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dsa-v2-with-wrong-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/x25519-v2-with-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/ec-v2-with-compressed-public-key.der /usr/lib/python3.15/site-packages/cryptography_vectors/asymmetric/PKCS8/dh-pkcs3-v2-with-wrong-public-key.der"
Changes to packages/x86-64-v3-poky-linux/python3-cryptography-vectors (sysroot):
  /usr/lib/python3.15/site-packages/cryptography_vectors-50.0.2.dist-info moved to /usr/lib/python3.15/site-packages/cryptography_vectors-51.0.0.dist-info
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
packages/x86-64-v3-poky-linux/python3-cryptography/python3-cryptography: FILELIST: directory renamed /usr/lib/python3.15/site-packages/cryptography-50.0.2.dist-info/licenses -> /usr/lib/python3.15/site-packages/cryptography-51.0.0.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/cryptography-50.0.2.dist-info -> /usr/lib/python3.15/site-packages/cryptography-51.0.0.dist-info, added "/usr/lib/python3.15/site-packages/cryptography/hazmat/bindings/_rust/fernet.pyi"
Changes to packages/x86-64-v3-poky-linux/python3-cryptography (sysroot):
  /usr/lib/python3.15/site-packages/cryptography-50.0.2.dist-info moved to /usr/lib/python3.15/site-packages/cryptography-51.0.0.dist-info
  /usr/lib/python3.15/site-packages/cryptography/hazmat/bindings/_rust/fernet.pyi was added

--===============4282092016500821158==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-cryptography-vectors-python3-cryptography-up.patch"

RnJvbSBhMmEwNGU1NTFiYzlmNjk4ZTg1NThmYjk4ZDZhZGY5YWJkODlmMGFmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMiBEZWMgMjAyNiAwNToxMjo0NyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHB5
dGhvbjMtY3J5cHRvZ3JhcGh5LXZlY3RvcnMscHl0aG9uMy1jcnlwdG9ncmFwaHk6IHVwZ3JhZGUK
IDUwLjAuMiAtPiA1MS4wLjAKCjUxLjAuMCAtIDIwMjYtMTItMDEKfn5+fn5+fn5+fn5+fn5+fn5+
fgoKICBDcmVkaXQgdG8gKipAWDFBT3hpYW5nKiogZm9yIHJlcG9ydGluZyB0aGUgaXNzdWUuICoq
Q1ZFLTIwMjYtNjkyNDcqKgotLS0KIC4uLi9weXRob24vcHl0aG9uMy1jcnlwdG9ncmFwaHktY29t
bW9uLmluYyAgICB8ICAyICstCiAuLi4vcHl0aG9uL3B5dGhvbjMtY3J5cHRvZ3JhcGh5LWNyYXRl
cy5pbmMgICAgfCA4MiArKysrKysrKysrLS0tLS0tLS0tCiAuLi4vcHl0aG9uL3B5dGhvbjMtY3J5
cHRvZ3JhcGh5LXZlY3RvcnMuYmIgICAgfCAgNCArLQogLi4uamVjdC50b21sLXJlbGF4LXV2X2J1
aWxkLXVwcGVyLWJvdW5kLnBhdGNoIHwgMjkgLS0tLS0tLQogLi4uL3B5dGhvbi9weXRob24zLWNy
eXB0b2dyYXBoeS5iYiAgICAgICAgICAgIHwgNDAgKysrKysrKystCiAuLi4tb24tQUVBRC1maW5h
bGl6ZS1mYWlsdXJlLXJlZ2FyZGxlc3MucGF0Y2ggfCA1MyAtLS0tLS0tLS0tLS0KIC4uLnRvbWwt
cmVtb3ZlLWJlbmNobWFyay1kaXNhYmxlLW9wdGlvbi5wYXRjaCB8ICA2ICstCiA3IGZpbGVzIGNo
YW5nZWQsIDg0IGluc2VydGlvbnMoKyksIDEzMiBkZWxldGlvbnMoLSkKIGRlbGV0ZSBtb2RlIDEw
MDY0NCBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtY3J5cHRvZ3JhcGh5LXZl
Y3RvcnMvMDAwMS1weXByb2plY3QudG9tbC1yZWxheC11dl9idWlsZC11cHBlci1ib3VuZC5wYXRj
aAogZGVsZXRlIG1vZGUgMTAwNjQ0IG1ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9u
My1jcnlwdG9ncmFwaHkvMDAwMS1SYWlzZS1JbnZhbGlkVGFnLW9uLUFFQUQtZmluYWxpemUtZmFp
bHVyZS1yZWdhcmRsZXNzLnBhdGNoCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xz
L3B5dGhvbi9weXRob24zLWNyeXB0b2dyYXBoeS1jb21tb24uaW5jIGIvbWV0YS9yZWNpcGVzLWRl
dnRvb2xzL3B5dGhvbi9weXRob24zLWNyeXB0b2dyYXBoeS1jb21tb24uaW5jCmluZGV4IDM3YmFj
NzY1ZDAuLjMxNGYxYTQ5YWEgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRo
b24vcHl0aG9uMy1jcnlwdG9ncmFwaHktY29tbW9uLmluYworKysgYi9tZXRhL3JlY2lwZXMtZGV2
dG9vbHMvcHl0aG9uL3B5dGhvbjMtY3J5cHRvZ3JhcGh5LWNvbW1vbi5pbmMKQEAgLTMsNCArMyw0
IEBACiAjCiAjIEFkZGl0aW9uYWxseSBBVUggd2lsbCBkZXRlY3QgdGhhdCB0aGV5IHNoYXJlIHRo
aXMgLmluYyBmaWxlIGFuZAogIyBwZXJmb3JtIGEgbG9ja3N0ZXAgdXBncmFkZSBmb3IgYm90aC4K
LVBWID0gIjUwLjAuMiIKK1BWID0gIjUxLjAuMCIKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1k
ZXZ0b29scy9weXRob24vcHl0aG9uMy1jcnlwdG9ncmFwaHktY3JhdGVzLmluYyBiL21ldGEvcmVj
aXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1jcnlwdG9ncmFwaHktY3JhdGVzLmluYwppbmRl
eCA5MWU5MTBlNzExLi5lYjA5NTJkODQ5IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcHl0aG9uL3B5dGhvbjMtY3J5cHRvZ3JhcGh5LWNyYXRlcy5pbmMKKysrIGIvbWV0YS9yZWNp
cGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWNyeXB0b2dyYXBoeS1jcmF0ZXMuaW5jCkBAIC0y
LDY5ICsyLDcxIEBACiAKICMgZnJvbSBDYXJnby5sb2NrCiBTUkNfVVJJICs9ICIgXAotICAgIGNy
YXRlOi8vY3JhdGVzLmlvL2FzbjEvMC4yNC4xIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9hc24x
X2Rlcml2ZS8wLjI0LjEgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL2Jhc2U2NC8wLjIzLjAgXAot
ICAgIGNyYXRlOi8vY3JhdGVzLmlvL2JpdGZsYWdzLzIuMTMuMSBcCi0gICAgY3JhdGU6Ly9jcmF0
ZXMuaW8vY2MvMS40LjAgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL2NmZy1pZi8xLjAuNCBcCi0g
ICAgY3JhdGU6Ly9jcmF0ZXMuaW8vZmluZC1tc3ZjLXRvb2xzLzAuMS45IFwKKyAgICBjcmF0ZTov
L2NyYXRlcy5pby9hc24xLzAuMjUuMSBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYXNuMV9kZXJp
dmUvMC4yNS4xIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9iYXNlNjQvMC4yMy4xIFwKKyAgICBj
cmF0ZTovL2NyYXRlcy5pby9iaXRmbGFncy8yLjEzLjIgXAorICAgIGNyYXRlOi8vY3JhdGVzLmlv
L2NjLzEuMTIuMCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vY2ZnLWlmLzEuMC41IFwKKyAgICBj
cmF0ZTovL2NyYXRlcy5pby9maW5kLW1zdmMtdG9vbHMvMC4xLjE2IFwKICAgICBjcmF0ZTovL2Ny
YXRlcy5pby9mb3JlaWduLXR5cGVzLzAuMy4yIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9mb3Jl
aWduLXR5cGVzLXNoYXJlZC8wLjEuMSBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vaGVjay8wLjUu
MCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vaXRvYS8xLjAuMTggXAotICAgIGNyYXRlOi8vY3Jh
dGVzLmlvL2xpYmMvMC4yLjE4OSBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vaXRvYS8xLjAuMTkg
XAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL2xpYmMvMC4yLjE5MSBcCiAgICAgY3JhdGU6Ly9jcmF0
ZXMuaW8vb25jZV9jZWxsLzEuMjEuNCBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vb3BlbnNzbC8w
LjEwLjgxIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9vcGVuc3NsLzAuMTAuODIgXAogICAgIGNy
YXRlOi8vY3JhdGVzLmlvL29wZW5zc2wtbWFjcm9zLzAuMS4xIFwKLSAgICBjcmF0ZTovL2NyYXRl
cy5pby9vcGVuc3NsLXN5cy8wLjkuMTE3IFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9vcGVuc3Ns
LXN5cy8wLjkuMTE4IFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9wZW0vNC4wLjAgXAotICAgIGNy
YXRlOi8vY3JhdGVzLmlvL3BrZy1jb25maWcvMC4zLjMzIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5p
by9wb3J0YWJsZS1hdG9taWMvMS4xNC4wIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9wa2ctY29u
ZmlnLzAuMy4zNCBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcG9ydGFibGUtYXRvbWljLzEuMTUu
MCBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcHJvYy1tYWNybzIvMS4wLjEwNyBcCi0gICAgY3Jh
dGU6Ly9jcmF0ZXMuaW8vcHlvMy8wLjI5LjIgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3B5bzMt
YnVpbGQtY29uZmlnLzAuMjkuMiBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcHlvMy1mZmkvMC4y
OS4yIFwKLSAgICBjcmF0ZTovL2NyYXRlcy5pby9weW8zLW1hY3Jvcy8wLjI5LjIgXAotICAgIGNy
YXRlOi8vY3JhdGVzLmlvL3B5bzMtbWFjcm9zLWJhY2tlbmQvMC4yOS4yIFwKKyAgICBjcmF0ZTov
L2NyYXRlcy5pby9weW8zLzAuMzAuMSBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcHlvMy1idWls
ZC1jb25maWcvMC4zMC4xIFwKKyAgICBjcmF0ZTovL2NyYXRlcy5pby9weW8zLWZmaS8wLjMwLjEg
XAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3B5bzMtbWFjcm9zLzAuMzAuMSBcCisgICAgY3JhdGU6
Ly9jcmF0ZXMuaW8vcHlvMy1tYWNyb3MtYmFja2VuZC8wLjMwLjEgXAogICAgIGNyYXRlOi8vY3Jh
dGVzLmlvL3F1b3RlLzEuMC40NyBcCiAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vc2VsZl9jZWxsLzEu
My4wIFwKICAgICBjcmF0ZTovL2NyYXRlcy5pby9zaGxleC8yLjAuMSBcCiAgICAgY3JhdGU6Ly9j
cmF0ZXMuaW8vc3luLzIuMC4xMTkgXAotICAgIGNyYXRlOi8vY3JhdGVzLmlvL3RhcmdldC1sZXhp
Y29uLzAuMTMuNSBcCi0gICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdW5pY29kZS1pZGVudC8xLjAuMjQg
XAorICAgIGNyYXRlOi8vY3JhdGVzLmlvL3N5bi8zLjAuMTAgXAorICAgIGNyYXRlOi8vY3JhdGVz
LmlvL3RhcmdldC1sZXhpY29uLzAuMTMuNiBcCisgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdW5pY29k
ZS1pZGVudC8xLjAuMjcgXAogICAgIGNyYXRlOi8vY3JhdGVzLmlvL3ZjcGtnLzAuMi4xNSBcCiAi
CiAKLVNSQ19VUklbYXNuMS0wLjI0LjEuc2hhMjU2c3VtXSA9ICJjOTc5NTIxMDYyMGMwY2IzZjlh
N2NlNGY4ODI4MDhjMzhlMWVmN2IzNDdjOTA1OTFkY2VhZTA4ODZlMDMxZmIxIgotU1JDX1VSSVth
c24xX2Rlcml2ZS0wLjI0LjEuc2hhMjU2c3VtXSA9ICI5MDllMzA3ZjFjYzMyYmI4YmNjYmQ5OGY0
NDZlNmQxYmYwM2ZhMzBmN2I1M2E0MzM3ZGE3MTgxYWQzMGZhMTFhIgotU1JDX1VSSVtiYXNlNjQt
MC4yMy4wLnNoYTI1NnN1bV0gPSAiYjI1NjU1ZGYyYzNjZGQ4M2M1ZTViMjkzYjg4YWNkODgwMzMy
YjJkZGFkZDdjMzBhYzQzMTQ0ZmRjMDAzM2RhOSIKLVNSQ19VUklbYml0ZmxhZ3MtMi4xMy4xLnNo
YTI1NnN1bV0gPSAiYjU4OGI3NmQwMGZkZTc5Njg3ZDc2NDZhOWI1YmRmM2NjMGY2NTVlMGJiZDA4
MDMzNWE5NWQ3ZTk2ZjM1ODdkYSIKLVNSQ19VUklbY2MtMS40LjAuc2hhMjU2c3VtXSA9ICI1YWRk
ODFiYjY3OGU2Y2IzMjFhZmY3ZmEwZGM3Njg5YWQ4MmIxMTJkYmMwMzJjZWExOWY5MWQ2YjhlMzU4
MmI5IgotU1JDX1VSSVtjZmctaWYtMS4wLjQuc2hhMjU2c3VtXSA9ICI5MzMwZjhiMmZmMTNmMzQ1
NDBiNDRlOTQ2ZWYzNTExMTgyNTcyN2IzOGQzMzI4NmVmOTg2MTQyNjE1MTIxODAxIgotU1JDX1VS
SVtmaW5kLW1zdmMtdG9vbHMtMC4xLjkuc2hhMjU2c3VtXSA9ICI1YmFlYmMwNzc0MTUxZjkwNWEx
YTJjYzQxOTg5MzAwYjFlNmZiYjI5YWZmMGNlZmZhMTA2NGZkZDMwODhkNTgyIgorU1JDX1VSSVth
c24xLTAuMjUuMS5zaGEyNTZzdW1dID0gImM4YzQ3MTY5OGFiZmJhZmQxMzA3ZmE3MjZkNjNmYWQ1
YTAxYzRjNDQzMjhmYjM1YWU1ZTdmOWQxZDBiMDcxM2EiCitTUkNfVVJJW2FzbjFfZGVyaXZlLTAu
MjUuMS5zaGEyNTZzdW1dID0gIjgwZTA5MzhiOTZlN2I3YTc4MjE0YzYzNjdhZGU0OTdmNTA3YjE1
N2NkNDVkZjdlZDM4NGE1YWZjNzk1MjcyYzEiCitTUkNfVVJJW2Jhc2U2NC0wLjIzLjEuc2hhMjU2
c3VtXSA9ICJhYzA3Y2RlY2Y5OTA1MWQ5YTUyMzhiODBmMzVhZjMyY2RlYmE1YjMzNmU1NWQ5NTdi
MzE4YjUwMTM3ZTE4ZGE1IgorU1JDX1VSSVtiaXRmbGFncy0yLjEzLjIuc2hhMjU2c3VtXSA9ICIz
ZGVkNDA1N2MyNThiYTE5OWUyZDI2Mzg2ZDNhZjM3ODA5NTdlY2FlZTZjNGVmNDA0MWM2YjRiOGI5
N2MwYjA2IgorU1JDX1VSSVtjYy0xLjEyLjAuc2hhMjU2c3VtXSA9ICI5NWU0NWNmMjk4MGIyZDQ2
N2JlNDlhOWVkOTQyYzkxNzliNzAxMDYzYTdjYTNkMDM3ZGU3ZWU5YmQ2N2Y4ZDY2IgorU1JDX1VS
SVtjZmctaWYtMS4wLjUuc2hhMjU2c3VtXSA9ICI0ZTc2NDgxNzViNDVhOWE0ODUzNmQ2NzZmNjhk
OTE4MjcwNjk5MTAyYWE4ZGFiNTQ5NmRmMDY5MDRjOTE0NjAwIgorU1JDX1VSSVtmaW5kLW1zdmMt
dG9vbHMtMC4xLjE2LnNoYTI1NnN1bV0gPSAiM2U0NGYxMTBkMTc3N2RjNjU1OWE1MWU3ZDQ1MDgz
OTQ1ZGVkNGYxYmYzMzA1NDk0MzUwZjY5M2I2ZDIwYjljOCIKIFNSQ19VUklbZm9yZWlnbi10eXBl
cy0wLjMuMi5zaGEyNTZzdW1dID0gImY2ZjMzOWViOGFkYzA1MmNkMmNhNzg5MTBmZGE4NjlhZWZh
MzhkMjJkNWNiNjQ4ZTY0ODVlNGQzZmMwNmYzYjEiCiBTUkNfVVJJW2ZvcmVpZ24tdHlwZXMtc2hh
cmVkLTAuMS4xLnNoYTI1NnN1bV0gPSAiMDBiMDIyODQxMTkwOGNhODY4NWRiYTdmYzJjZGQ3MGVj
OTk5MGE2ZTc1M2U4OWI2YWM5MWE4NGM0MGZiYWY0YiIKIFNSQ19VUklbaGVjay0wLjUuMC5zaGEy
NTZzdW1dID0gIjIzMDRlMDA5ODNmODdmZmIzOGI1NWI0NDRiNWUzYjYwYTg4NGI1ZDMwYzBmY2E3
ZDgyZmUzMzQ0OWJiZTU1ZWEiCi1TUkNfVVJJW2l0b2EtMS4wLjE4LnNoYTI1NnN1bV0gPSAiOGY0
MmE2MGNiZGY5YTk3ZjVkMjMwNWYwOGE4N2RjNGUwOTMwOGQxMjc2ZDI4Yzg2OWM2ODRkNzc3NzY4
NTY4MiIKLVNSQ19VUklbbGliYy0wLjIuMTg5LnNoYTI1NnN1bV0gPSAiM2VhZjNlZGUzZmVlNmRi
MWE0YzJlZTA5MWJmOGE4YjRkY2NkYzZkMTdmNjU2ZmIwNzg5NmVlNzI4Njc2MTJmMiIKK1NSQ19V
UklbaXRvYS0xLjAuMTkuc2hhMjU2c3VtXSA9ICIzYmQxNTc0ZTYxN2E5YTZjMWY4ZjgxODFiZDdl
ODQxZTFmMjBlNDI3NzYwN2VmMjg5NDU3NjUxODhkNjI4NGQ0IgorU1JDX1VSSVtsaWJjLTAuMi4x
OTEuc2hhMjU2c3VtXSA9ICI2NWNkODdjOWE2ZDYwNTM2NTgwYjMxNmFkOTg1NzI2MTA0NzMwYTUx
NTFjOTk4NDVmMjQ5MDQyOGVmOTEyNDBhIgogU1JDX1VSSVtvbmNlX2NlbGwtMS4yMS40LnNoYTI1
NnN1bV0gPSAiOWY3YzNlNGJlYjMzZjg1ZDQ1YWUzZTNhMTc5MjE4NTcwNmM4ZTE2ZDA0MzIzOGM1
OTMzMzFjYzdjZDMxM2I1MCIKLVNSQ19VUklbb3BlbnNzbC0wLjEwLjgxLnNoYTI1NnN1bV0gPSAi
Nzc4MjNhMjdmMGJhYmIwMzA5MWNiOWVkOWVmODBhZjNiMzlkYmM4MmY5N2U4ZmE1MzAzNzRiN2Rh
ZmQ4N2E0NSIKK1NSQ19VUklbb3BlbnNzbC0wLjEwLjgyLnNoYTI1NnN1bV0gPSAiNGRlODExMWU5
NGE1NmFkY2E3ZWJmZTZjMzY1YjZkNDJmOTlkZWI2OWI3NGI2YmVjYWNkNDIwNGUyZjE5M2FhMiIK
IFNSQ19VUklbb3BlbnNzbC1tYWNyb3MtMC4xLjEuc2hhMjU2c3VtXSA9ICJhOTQ4NjY2YjYzN2Ew
ZjQ2NWU4NTY0YzczZTg5ZDRkZGUwMGQ3MmQ0ZDQ3M2NjOTcyZjM5MGZjM2RjZWU3ZDljIgotU1JD
X1VSSVtvcGVuc3NsLXN5cy0wLjkuMTE3LnNoYTI1NnN1bV0gPSAiYjQ3ZTdlNmJiMmMzOGNkOTMw
ZDI1YTIzYjQwZmE1MmUwNjhjMTBlODVmM2UwM2E3ZjViYTVhYWNhNTcxMzY5NSIKK1NSQ19VUklb
b3BlbnNzbC1zeXMtMC45LjExOC5zaGEyNTZzdW1dID0gIjE5YzQxM2Q2ZWM5ZWJhZjVlMWM4Mjlk
MzU1Y2IzZTlmNzgzNzc4ZDcwMGYxMzViZTA5MjFkNTJmY2UzYzYwYWUiCiBTUkNfVVJJW3BlbS00
LjAuMC5zaGEyNTZzdW1dID0gImQzNTRhOThhM2QxMjUxNTU1ZGU5OWU4ZmRkOGFmZGEwNTU3M2Mz
MWI4MmY1OTA2M2E3YjBhMjliNTUyN2YxMjAiCi1TUkNfVVJJW3BrZy1jb25maWctMC4zLjMzLnNo
YTI1NnN1bV0gPSAiMTlmMTMyYzg0ZWNhNTUyYmYzNGNhYjhlYzgxZjFjMWRjYzIyOWI4MTE2Mzhm
OWQyODNkY2VhYmU1OGM1NTY5ZSIKLVNSQ19VUklbcG9ydGFibGUtYXRvbWljLTEuMTQuMC5zaGEy
NTZzdW1dID0gIjNkMjBkNTQ5N2VmODgwMzdhNTJmZjk4MjY3ZDA2NmU3ZjExZmNjNWU5OWJiZmJk
NThhNDIzMzYxOTNhYWNlYzMiCitTUkNfVVJJW3BrZy1jb25maWctMC4zLjM0LnNoYTI1NnN1bV0g
PSAiZjZiNDY0ZmJjNzRlMTQ5YTM5MjQzNmIxN2Q1MjNmNzY5ZTA1N2NiNjg3N2Y2YTVjNDYxOGJj
NmYxMTgwMDU0OCIKK1NSQ19VUklbcG9ydGFibGUtYXRvbWljLTEuMTUuMC5zaGEyNTZzdW1dID0g
IjA1YzhiNjNlOGQ5NjA5ZGIzODdmMDMyNDkxOGY4MWQ2OGZlMjc3NDhmMDg0ZWYwOTJmYjM1OTU0
ZDA1MzlhODUiCiBTUkNfVVJJW3Byb2MtbWFjcm8yLTEuMC4xMDcuc2hhMjU2c3VtXSA9ICI5ODVl
N2VjOWJiNzQ1ZTZjZTY1MzViNTQ0ZDg0ZDZjZDZmN2FkOGJkNzExYzM5ODkzOGFlOTgzYjkxYTc2
NmQ5IgotU1JDX1VSSVtweW8zLTAuMjkuMi5zaGEyNTZzdW1dID0gIjQ2ODhkZGVkZjQ3M2UzMjY2
MmI5YjA2NzY3MDEyOWE4YWZiOGMxOGUzNTE0ODJjNzBkNjJiYTRhODgxNzFlOGIiCi1TUkNfVVJJ
W3B5bzMtYnVpbGQtY29uZmlnLTAuMjkuMi5zaGEyNTZzdW1dID0gImY0MTAyN2U0MWI0YmQwM2Y2
ZTYwZjlmNDE3ZmUyNGE2MzQxYTZiYjc0NGVkZDYyYjZmNzA5ZjJhNTJlYTMwZTkiCi1TUkNfVVJJ
W3B5bzMtZmZpLTAuMjkuMi5zaGEyNTZzdW1dID0gImU1OTFhOTU1MjZmZWFkMDY3NDMyYzNiM2Ez
M2ZjNzQ3NzBiODdiMWUwNGU3MzY3MTA5MGQ5YzIwNTVhMmIzMjciCi1TUkNfVVJJW3B5bzMtbWFj
cm9zLTAuMjkuMi5zaGEyNTZzdW1dID0gIjczMjI1ODY4ZmMxY2Q4NGVlZjJjM2MyMzBkZGI5MTI3
M2JmMWRlNDZhZWI4YTQyNDhkYTc2ZDMyYTA5MjRhMWMiCi1TUkNfVVJJW3B5bzMtbWFjcm9zLWJh
Y2tlbmQtMC4yOS4yLnNoYTI1NnN1bV0gPSAiNTcxNTc1YWEzNzQ5ZmE2MjE2NzU3ZGQ0N2QyYTNl
N2VmMzYwZjMyOWE0MGYwNjY2YTlmYmQxNDg4OTAyNDk1MiIKK1NSQ19VUklbcHlvMy0wLjMwLjEu
c2hhMjU2c3VtXSA9ICIyMjljYTEzYjhhMTViYjBkMTQ4N2I4MWFiOTc1YmZjZDk3NTEzNDE2NDk5
YTgzMTIwMTFiNjAzNmU0MmUwZGU0IgorU1JDX1VSSVtweW8zLWJ1aWxkLWNvbmZpZy0wLjMwLjEu
c2hhMjU2c3VtXSA9ICI3MDEzMGUyYjZkZDFlZTU4OWE4Nzg4MDI2YTQyOTU2MWNhNWM0MGZhN2Ey
ZmE3OTE0YzIyODJlZGRhZTI0NzAwIgorU1JDX1VSSVtweW8zLWZmaS0wLjMwLjEuc2hhMjU2c3Vt
XSA9ICI1ZTdmZjczYzU1NWMyODZkMjEyZDRjZTdlNWZiZGE4NDVhOTczYzRmNjFiZDVmMTYwZjVm
MmMzYzJhMDRkMWM0IgorU1JDX1VSSVtweW8zLW1hY3Jvcy0wLjMwLjEuc2hhMjU2c3VtXSA9ICJj
NDZkMmU1ODYyYzdiYjgyMDdlM2I2MzlmNzEzZGRhM2M0OTk5MzM0NDQ3ODQxNTRjMTFkMDEzYzVh
NjkxYjYwIgorU1JDX1VSSVtweW8zLW1hY3Jvcy1iYWNrZW5kLTAuMzAuMS5zaGEyNTZzdW1dID0g
IjM4Yjg5ZjA2NmYyYWU3MmEyYWVmNTJkMTUzN2NhMmZjZDEwNDQ0MGViZmFkZWUwNmU5N2FhOTA3
MzhhMjViOWIiCiBTUkNfVVJJW3F1b3RlLTEuMC40Ny5zaGEyNTZzdW1dID0gIjFmYmY0ZGIxNDJh
NDczYThkODBjMjZiYmYxODQ1NGVkNDU4YmY4ZDI2YzgyMTljMzMxZGFlY2ZkYmQwNzkwMDEiCiBT
UkNfVVJJW3NlbGZfY2VsbC0xLjMuMC5zaGEyNTZzdW1dID0gIjJhYjQyY2EwMjc0OWUxMjAwOTdl
MzI4ZDkxZDQxNTMyNWJkZjQzYjFjNzJjNGM4YmFkZjM3Mzc1ZmU0MGE4MTMiCiBTUkNfVVJJW3No
bGV4LTIuMC4xLnNoYTI1NnN1bV0gPSAiZjhmYWRkNTljODU1ZWYyMDgwZGVjZGVmOGZmMTYxZWI2
NjYxYjg2OTMzYzlkODJlNWJhMjlkYzYwMmE1NWFiYSIKIFNSQ19VUklbc3luLTIuMC4xMTkuc2hh
MjU2c3VtXSA9ICI4NzI4MzFiNjQyZDFhMDc5OTlhOTYyYTM1MWVkMzViOTU1ZWEyY2ZjOGYzODYy
MDkxZTJhMjQwYTg0ZjE3Mjk3IgotU1JDX1VSSVt0YXJnZXQtbGV4aWNvbi0wLjEzLjUuc2hhMjU2
c3VtXSA9ICJhZGI2OTM1YTZmNWMyMDE3MGVlY2ViMWEzODM1YTQ5ZTEyZTE5ZDc5MmY2ZGQzNDRj
Y2M3NmE5ODVjYTVhNmNhIgotU1JDX1VSSVt1bmljb2RlLWlkZW50LTEuMC4yNC5zaGEyNTZzdW1d
ID0gImU2ZTQzMTNjZDVmY2QzZGFkNWNhZmExNzk3MDJlMmIyNDRmNzYwOTkxZjQ1Mzk3ZDE0ZDRl
YmYzODI0N2RhNzUiCitTUkNfVVJJW3N5bi0zLjAuMTAuc2hhMjU2c3VtXSA9ICI0YWU5Y2NiZWEz
YTdiMGIwOTQ0MzAzNjQ5MGM4ZjM0YThiMWI3NjBmZDM0NWU1YzBkYWUwYWFjNzE4ZmFlYTc5Igor
U1JDX1VSSVt0YXJnZXQtbGV4aWNvbi0wLjEzLjYuc2hhMjU2c3VtXSA9ICI4YzQ0N2JlM2EyYWJm
YTg0YjJkOTE2ODBjNTY2MDBiZDZiMjg3Mzg2NmRlMjdiMzZlYzkxMWJlNzA1ZTI5MWRhIgorU1JD
X1VSSVt1bmljb2RlLWlkZW50LTEuMC4yNy5zaGEyNTZzdW1dID0gImEyYzc1NGQ2YzMzNzk1YTFj
MzI0NzI3NDI4ZTVhN2RlZGI1YjA2MTk1Zjk4OTBiZGJjYmE3NjBkM2UyNDY1NjMiCiBTUkNfVVJJ
W3ZjcGtnLTAuMi4xNS5zaGEyNTZzdW1dID0gImFjY2Q0ZWE2MmY3YmI3YTgyZmUyMzA2NmZiMDk1
N2Q0OGVmNjc3ZjZlZWI4MjE1ZjM3MmY1MmU0OGJiMzI0MjYiCmRpZmYgLS1naXQgYS9tZXRhL3Jl
Y2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtY3J5cHRvZ3JhcGh5LXZlY3RvcnMuYmIgYi9t
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtY3J5cHRvZ3JhcGh5LXZlY3RvcnMu
YmIKaW5kZXggZTE5Yjk2MTFjYy4uMTIxN2U4YTdmMCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVz
LWRldnRvb2xzL3B5dGhvbi9weXRob24zLWNyeXB0b2dyYXBoeS12ZWN0b3JzLmJiCisrKyBiL21l
dGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1jcnlwdG9ncmFwaHktdmVjdG9ycy5i
YgpAQCAtOSw4ICs5LDggQEAgTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vTElDRU5TRTttZDU9
OGMzNjE3ZGI0ZmI2ZmFlMDFmMWQyNTNhYjkxNTExZTQgXAogIyBOT1RFOiBNYWtlIHN1cmUgdG8g
a2VlcCB0aGlzIHJlY2lwZSBhdCB0aGUgc2FtZSB2ZXJzaW9uIGFzIHB5dGhvbjMtY3J5cHRvZ3Jh
cGh5CiAjICAgICAgIFVwZ3JhZGUgYm90aCByZWNpcGVzIGF0IHRoZSBzYW1lIHRpbWUKIHJlcXVp
cmUgcHl0aG9uMy1jcnlwdG9ncmFwaHktY29tbW9uLmluYwotU1JDX1VSSSArPSAiZmlsZTovLzAw
MDEtcHlwcm9qZWN0LnRvbWwtcmVsYXgtdXZfYnVpbGQtdXBwZXItYm91bmQucGF0Y2giCi1TUkNf
VVJJW3NoYTI1NnN1bV0gPSAiZDk5MTExZmU1ZGQ1YThkNDA2NTBlMzAwYWFkMzRiNmU2OTEwY2Ex
OThjNjc0YjgwMDg0NTBjYTY5ZjhmMDVjNCIKK1NSQ19VUkkgKz0gIiR7UFlQSV9TUkNfVVJJfSIK
K1NSQ19VUklbc2hhMjU2c3VtXSA9ICJiZDA2ZmEwM2U3ZWYyMjVkYmQ3OTNmOWNhNDMwMTUxMWQz
NDczZGIxODc1NzdmYjU2MjBiNzRiMDcyNTZjNjg4IgogCiBpbmhlcml0IHB5cGkgcHl0aG9uX3V2
X2J1aWxkCiAKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9u
My1jcnlwdG9ncmFwaHktdmVjdG9ycy8wMDAxLXB5cHJvamVjdC50b21sLXJlbGF4LXV2X2J1aWxk
LXVwcGVyLWJvdW5kLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24z
LWNyeXB0b2dyYXBoeS12ZWN0b3JzLzAwMDEtcHlwcm9qZWN0LnRvbWwtcmVsYXgtdXZfYnVpbGQt
dXBwZXItYm91bmQucGF0Y2gKZGVsZXRlZCBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwOGJlMTJl
MzAuLjAwMDAwMDAwMDAKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24z
LWNyeXB0b2dyYXBoeS12ZWN0b3JzLzAwMDEtcHlwcm9qZWN0LnRvbWwtcmVsYXgtdXZfYnVpbGQt
dXBwZXItYm91bmQucGF0Y2gKKysrIC9kZXYvbnVsbApAQCAtMSwyOSArMCwwIEBACi1Gcm9tIDkz
MTVkNDRlYTA1OWQ2ODYyOWM1YWRiMzNkZjdhODRmYThlYTAzYzIgTW9uIFNlcCAxNyAwMDowMDow
MCAyMDAxCi1Gcm9tOiBKYWlwYXVsIENoZWVybmFtIDxqYWlwYXVsLmNoZWVybmFtQGVzdC50ZWNo
PgotRGF0ZTogVHVlLCAxMyBPY3QgMjAyNiAxNzo1MzoyNiArMDAwMAotU3ViamVjdDogW1BBVENI
XSBBbGxvdyB1di1idWlsZCAwLjEzLjAKLQotVXBzdHJlYW0tU3RhdHVzOiBCYWNrcG9ydCBbaHR0
cHM6Ly9naXRodWIuY29tL3B5Y2EvY3J5cHRvZ3JhcGh5L2NvbW1pdC8xZTBjZWQ4YWQ2MWQzYzg0
MjE1ZmQ3NDlhYmIxODNlODdiNThjYWVhXQotCi1Ob3RlOiBUaGUgdXBzdHJlYW0gY2hhbmdlIGFs
c28gdXBkYXRlcyAuZ2l0aHViL3JlcXVpcmVtZW50cy9idWlsZC1yZXF1aXJlbWVudHMue2luLHR4
dH0sCi13aGljaCBvbmx5IGV4aXN0IGluIHRoZSBnaXQgcmVwb3NpdG9yeS4gVGhlIFB5UEkgc2Rp
c3QgdGhhdCB0aGlzIHJlY2lwZSBidWlsZHMKLWZyb20gY29udGFpbnMganVzdCBweXByb2plY3Qu
dG9tbCwgc28gb25seSB0aGF0IGZpbGUgaXMgcGF0Y2hlZCBoZXJlLgotCi1TaWduZWQtb2ZmLWJ5
OiBKYWlwYXVsIENoZWVybmFtIDxqYWlwYXVsLmNoZWVybmFtQGVzdC50ZWNoPgotLS0tCi0gcHlw
cm9qZWN0LnRvbWwgfCAyICstCi0gMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRl
bGV0aW9uKC0pCi0KLWRpZmYgLS1naXQgYS9weXByb2plY3QudG9tbCBiL3B5cHJvamVjdC50b21s
Ci1pbmRleCAwYjEwZGNjLi5lZTAzNzU5IDEwMDY0NAotLS0tIGEvcHlwcm9qZWN0LnRvbWwKLSsr
KyBiL3B5cHJvamVjdC50b21sCi1AQCAtMSw1ICsxLDUgQEAKLSBbYnVpbGQtc3lzdGVtXQotLXJl
cXVpcmVzID0gWyJ1dl9idWlsZD49MC43LjE5LDwwLjEzLjAiXQotK3JlcXVpcmVzID0gWyJ1dl9i
dWlsZD49MC43LjE5LDwwLjE0LjAiXQotIGJ1aWxkLWJhY2tlbmQgPSAidXZfYnVpbGQiCi0gCi0g
W3Byb2plY3RdCi0tLSAKLTIuNDAuMApkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xz
L3B5dGhvbi9weXRob24zLWNyeXB0b2dyYXBoeS5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9w
eXRob24vcHl0aG9uMy1jcnlwdG9ncmFwaHkuYmIKaW5kZXggMzExYjczMTNmMC4uNjE2YzFkNjk3
NCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLWNyeXB0
b2dyYXBoeS5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtY3J5
cHRvZ3JhcGh5LmJiCkBAIC0xMSwxMiArMTEsNDQgQEAgTERTSEFSRUQgKz0gIi1wdGhyZWFkIgog
IyBOT1RFOiBNYWtlIHN1cmUgdG8ga2VlcCB0aGlzIHJlY2lwZSBhdCB0aGUgc2FtZSB2ZXJzaW9u
IGFzIHB5dGhvbjMtY3J5cHRvZ3JhcGh5LXZlY3RvcnMKICMgICAgICAgVXBncmFkZSBib3RoIHJl
Y2lwZXMgYXQgdGhlIHNhbWUgdGltZQogcmVxdWlyZSBweXRob24zLWNyeXB0b2dyYXBoeS1jb21t
b24uaW5jCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiN2I0NjE2NWJiNTZlYjQ3MDRlMmVhYWY4NmYz
Yzk0MGQxOTE1NDUzNWQ5YjBjYTdkNmQ1OTBiMDQwNjBlMDBkNSIKK1NSQ19VUklbc2hhMjU2c3Vt
XSA9ICJlMGRlNGQ0OTM5NDU4ZWIzZThlZmFjODZiMzk4OTU5OTU5OTMwYmFiYzY5MzE1NzI3OTJm
OWJhOGU1YzVkNDdkIgogCiBTUkNfVVJJICs9ICJmaWxlOi8vMDAwMS1weXByb2plY3QudG9tbC1y
ZW1vdmUtYmVuY2htYXJrLWRpc2FibGUtb3B0aW9uLnBhdGNoIFwKLSAgICAgICAgICAgIGZpbGU6
Ly9jaGVjay1tZW1mcmVlLnB5IFwKLSAgICAgICAgICAgIGZpbGU6Ly9ydW4tcHRlc3QgXAotICAg
ICAgICAgICAgZmlsZTovLzAwMDEtUmFpc2UtSW52YWxpZFRhZy1vbi1BRUFELWZpbmFsaXplLWZh
aWx1cmUtcmVnYXJkbGVzcy5wYXRjaCBcCisgICAgICAgICAgIGZpbGU6Ly9jaGVjay1tZW1mcmVl
LnB5IFwKKyAgICAgICAgICAgZmlsZTovL3J1bi1wdGVzdCBcCisgICAgICAgICAgIGNyYXRlOi8v
Y3JhdGVzLmlvL2FzbjEvMC4yNS4xIFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYXNu
MV9kZXJpdmUvMC4yNS4xIFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vYmFzZTY0LzAu
MjMuMSBcCisgICAgICAgICAgIGNyYXRlOi8vY3JhdGVzLmlvL2JpdGZsYWdzLzIuMTMuMiBcCisg
ICAgICAgICAgIGNyYXRlOi8vY3JhdGVzLmlvL2NjLzEuMTIuMCBcCisgICAgICAgICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL2NmZy1pZi8xLjAuNSBcCisgICAgICAgICAgIGNyYXRlOi8vY3JhdGVzLmlv
L2ZpbmQtbXN2Yy10b29scy8wLjEuMTYgXAorICAgICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9m
b3JlaWduLXR5cGVzLzAuMy4yIFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vZm9yZWln
bi10eXBlcy1zaGFyZWQvMC4xLjEgXAorICAgICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9oZWNr
LzAuNS4wIFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vaXRvYS8xLjAuMTkgXAorICAg
ICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9saWJjLzAuMi4xOTEgXAorICAgICAgICAgICBjcmF0
ZTovL2NyYXRlcy5pby9vbmNlX2NlbGwvMS4yMS40IFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0
ZXMuaW8vb3BlbnNzbC8wLjEwLjgyIFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vb3Bl
bnNzbC1tYWNyb3MvMC4xLjEgXAorICAgICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9vcGVuc3Ns
LXN5cy8wLjkuMTE4IFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcGVtLzQuMC4wIFwK
KyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcGtnLWNvbmZpZy8wLjMuMzQgXAorICAgICAg
ICAgICBjcmF0ZTovL2NyYXRlcy5pby9wb3J0YWJsZS1hdG9taWMvMS4xNS4wIFwKKyAgICAgICAg
ICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcHJvYy1tYWNybzIvMS4wLjEwNyBcCisgICAgICAgICAgIGNy
YXRlOi8vY3JhdGVzLmlvL3B5bzMvMC4zMC4xIFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vcHlvMy1idWlsZC1jb25maWcvMC4zMC4xIFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMu
aW8vcHlvMy1mZmkvMC4zMC4xIFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcHlvMy1t
YWNyb3MvMC4zMC4xIFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vcHlvMy1tYWNyb3Mt
YmFja2VuZC8wLjMwLjEgXAorICAgICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9xdW90ZS8xLjAu
NDcgXAorICAgICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9zZWxmX2NlbGwvMS4zLjAgXAorICAg
ICAgICAgICBjcmF0ZTovL2NyYXRlcy5pby9zaGxleC8yLjAuMSBcCisgICAgICAgICAgIGNyYXRl
Oi8vY3JhdGVzLmlvL3N5bi8yLjAuMTE5IFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8v
c3luLzMuMC4xMCBcCisgICAgICAgICAgIGNyYXRlOi8vY3JhdGVzLmlvL3RhcmdldC1sZXhpY29u
LzAuMTMuNiBcCisgICAgICAgICAgIGNyYXRlOi8vY3JhdGVzLmlvL3VuaWNvZGUtaWRlbnQvMS4w
LjI3IFwKKyAgICAgICAgICAgY3JhdGU6Ly9jcmF0ZXMuaW8vdmNwa2cvMC4yLjE1IFwKICAgICAg
ICAgICAgIgogCiByZXF1aXJlICR7QlBOfS1jcmF0ZXMuaW5jCmRpZmYgLS1naXQgYS9tZXRhL3Jl
Y2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtY3J5cHRvZ3JhcGh5LzAwMDEtUmFpc2UtSW52
YWxpZFRhZy1vbi1BRUFELWZpbmFsaXplLWZhaWx1cmUtcmVnYXJkbGVzcy5wYXRjaCBiL21ldGEv
cmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1jcnlwdG9ncmFwaHkvMDAwMS1SYWlzZS1J
bnZhbGlkVGFnLW9uLUFFQUQtZmluYWxpemUtZmFpbHVyZS1yZWdhcmRsZXNzLnBhdGNoCmRlbGV0
ZWQgZmlsZSBtb2RlIDEwMDY0NAppbmRleCA0YzNiZTMyMWVlLi4wMDAwMDAwMDAwCi0tLSBhL21l
dGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1jcnlwdG9ncmFwaHkvMDAwMS1SYWlz
ZS1JbnZhbGlkVGFnLW9uLUFFQUQtZmluYWxpemUtZmFpbHVyZS1yZWdhcmRsZXNzLnBhdGNoCisr
KyAvZGV2L251bGwKQEAgLTEsNTMgKzAsMCBAQAotRnJvbSAwOThiM2IxODE2YzM1NDE4NDdiNTA3
YjJiMWUwYWUyZTNhYTg1MTAyIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQotRnJvbTogQWxleCBH
YXlub3IgPGFsZXguZ2F5bm9yQGdtYWlsLmNvbT4KLURhdGU6IFNhdCwgNSBTZXAgMjAyNiAxNzox
MTo1MyAtMDQwMAotU3ViamVjdDogW1BBVENIXSBSYWlzZSBJbnZhbGlkVGFnIG9uIEFFQUQgZmlu
YWxpemUgZmFpbHVyZSByZWdhcmRsZXNzIG9mIGVycm9yCi0gcXVldWUgKCMxNTU5NikKLQotT3Bl
blNTTCBmN2QyZDJhY2VmIChvcGVuc3NsL29wZW5zc2wjMzI1ODcpIG5vdyBwdXNoZXMgUFJPVl9S
X0JBRF9ERUNSWVBUCi1vbnRvIHRoZSBlcnJvciBxdWV1ZSB3aGVuIGFuIEFFQUQgdGFnIGNoZWNr
IGZhaWxzIGluIEVWUF9EZWNyeXB0RmluYWxfZXguCi1PdXIgZmluYWxpemUgb25seSBtYXBwZWQg
ZmFpbHVyZXMgdG8gSW52YWxpZFRhZyB3aGVuIHRoZSBlcnJvciBxdWV1ZSB3YXMKLWVtcHR5LCBz
byBvbiBPcGVuU1NMIG1hc3RlciBhIGJhZCBHQ00gdGFnIHN1cmZhY2VkIGFzIGEgVmFsdWVFcnJv
ciBhYm91dAotYmxvY2sgbGVuZ3RoIGluc3RlYWQuCi0KLUZvciBtb2RlcyB3aXRoIGFuIGF1dGhl
bnRpY2F0aW9uIHRhZywgdHJlYXQgYW55IGZpbmFsaXplIGZhaWx1cmUgYXMKLUludmFsaWRUYWcu
IE9sZGVyIE9wZW5TU0wsIEJvcmluZ1NTTCwgQVdTLUxDLCBhbmQgTGlicmVTU0wgc3RpbGwgbGVh
dmUKLXRoZSBxdWV1ZSBlbXB0eSwgc28gYmVoYXZpb3IgdGhlcmUgaXMgdW5jaGFuZ2VkLgotCi1D
bGF1ZGUtU2Vzc2lvbjogaHR0cHM6Ly9jbGF1ZGUuYWkvY29kZS9zZXNzaW9uXzAxRWc0ampEUmlM
Y0JRcmRFRnNMM2ZDRAotCi1Dby1hdXRob3JlZC1ieTogQ2xhdWRlIEZhYmxlIDUuMSA8bm9yZXBs
eUBhbnRocm9waWMuY29tPgotCi1VcHN0cmVhbS1TdGF0dXM6IEJhY2twb3J0IFtodHRwczovL2dp
dGh1Yi5jb20vcHljYS9jcnlwdG9ncmFwaHkvY29tbWl0L2U4M2JiZTU4ZTM3MzUzNjYzNmJhYWE3
YzMzYTY0YTZlOGYwNGM5NTNdCi1TaWduZWQtb2ZmLWJ5OiBKYWlwYXVsIENoZWVybmFtIDxqYWlw
YXVsLmNoZWVybmFtQGVzdC50ZWNoPgotLS0tCi0gc3JjL3J1c3Qvc3JjL2JhY2tlbmQvY2lwaGVy
cy5ycyB8IDE2ICsrKysrKysrKystLS0tLS0KLSAxIGZpbGUgY2hhbmdlZCwgMTAgaW5zZXJ0aW9u
cygrKSwgNiBkZWxldGlvbnMoLSkKLQotZGlmZiAtLWdpdCBhL3NyYy9ydXN0L3NyYy9iYWNrZW5k
L2NpcGhlcnMucnMgYi9zcmMvcnVzdC9zcmMvYmFja2VuZC9jaXBoZXJzLnJzCi1pbmRleCBmODUw
YmVmLi4wNzNiZWUzIDEwMDY0NAotLS0tIGEvc3JjL3J1c3Qvc3JjL2JhY2tlbmQvY2lwaGVycy5y
cwotKysrIGIvc3JjL3J1c3Qvc3JjL2JhY2tlbmQvY2lwaGVycy5ycwotQEAgLTIzMywxMiArMjMz
LDE2IEBAIGltcGwgQ2lwaGVyQ29udGV4dCB7Ci0gICAgICAgICBweTogcHlvMzo6UHl0aG9uPCdw
PiwKLSAgICAgKSAtPiBDcnlwdG9ncmFwaHlSZXN1bHQ8cHlvMzo6Qm91bmQ8J3AsIHB5bzM6OnR5
cGVzOjpQeUJ5dGVzPj4gewotICAgICAgICAgbGV0IG11dCBvdXRfYnVmID0gdmVjIVswOyBzZWxm
LmN0eC5ibG9ja19zaXplKCldOwotLSAgICAgICAgbGV0IG4gPSBzZWxmLmN0eC5jaXBoZXJfZmlu
YWwoJm11dCBvdXRfYnVmKS5vcl9lbHNlKHxlfCB7Ci0tICAgICAgICAgICAgaWYgZS5lcnJvcnMo
KS5pc19lbXB0eSgpCi0tICAgICAgICAgICAgICAgICYmIHNlbGYKLS0gICAgICAgICAgICAgICAg
ICAgIC5weV9tb2RlCi0tICAgICAgICAgICAgICAgICAgICAuYmluZChweSkKLS0gICAgICAgICAg
ICAgICAgICAgIC5pc19pbnN0YW5jZSgmdHlwZXM6Ok1PREVfV0lUSF9BVVRIRU5USUNBVElPTl9U
QUcuZ2V0KHB5KT8pPwotKyAgICAgICAgbGV0IG4gPSBzZWxmLmN0eC5jaXBoZXJfZmluYWwoJm11
dCBvdXRfYnVmKS5vcl9lbHNlKHxffCB7Ci0rICAgICAgICAgICAgLy8gRm9yIGF1dGhlbnRpY2F0
ZWQgbW9kZXMsIHRoZSBvbmx5IHdheSBmaW5hbGl6ZSBjYW4gZmFpbCBpcyBhCi0rICAgICAgICAg
ICAgLy8gdGFnIG1pc21hdGNoLiBPbGRlciBPcGVuU1NMIHZlcnNpb25zIChhbmQgQm9yaW5nU1NM
LCBBV1MtTEMsCi0rICAgICAgICAgICAgLy8gYW5kIExpYnJlU1NMKSBsZWF2ZSB0aGUgZXJyb3Ig
cXVldWUgZW1wdHkgaW4gdGhhdCBjYXNlLCB3aGlsZQotKyAgICAgICAgICAgIC8vIE9wZW5TU0wg
Pj0gNC4xIHB1c2hlcyBQUk9WX1JfQkFEX0RFQ1JZUFQsIHNvIHdlIGNhbid0IGtleSBvbgotKyAg
ICAgICAgICAgIC8vIHRoZSBlcnJvciBxdWV1ZS4KLSsgICAgICAgICAgICBpZiBzZWxmCi0rICAg
ICAgICAgICAgICAgIC5weV9tb2RlCi0rICAgICAgICAgICAgICAgIC5iaW5kKHB5KQotKyAgICAg
ICAgICAgICAgICAuaXNfaW5zdGFuY2UoJnR5cGVzOjpNT0RFX1dJVEhfQVVUSEVOVElDQVRJT05f
VEFHLmdldChweSk/KT8KLSAgICAgICAgICAgICB7Ci0gICAgICAgICAgICAgICAgIHJldHVybiBF
cnIoQ3J5cHRvZ3JhcGh5RXJyb3I6OmZyb20oZXhjZXB0aW9uczo6SW52YWxpZFRhZzo6bmV3X2Vy
cigoKSkpKTsKLSAgICAgICAgICAgICB9CmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcHl0aG9uL3B5dGhvbjMtY3J5cHRvZ3JhcGh5LzAwMDEtcHlwcm9qZWN0LnRvbWwtcmVtb3Zl
LWJlbmNobWFyay1kaXNhYmxlLW9wdGlvbi5wYXRjaCBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9w
eXRob24vcHl0aG9uMy1jcnlwdG9ncmFwaHkvMDAwMS1weXByb2plY3QudG9tbC1yZW1vdmUtYmVu
Y2htYXJrLWRpc2FibGUtb3B0aW9uLnBhdGNoCmluZGV4IDAxMmY3ZTU3NjEuLjdjY2I4N2Q5ZWUg
MTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1jcnlwdG9n
cmFwaHkvMDAwMS1weXByb2plY3QudG9tbC1yZW1vdmUtYmVuY2htYXJrLWRpc2FibGUtb3B0aW9u
LnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9uMy1jcnlwdG9n
cmFwaHkvMDAwMS1weXByb2plY3QudG9tbC1yZW1vdmUtYmVuY2htYXJrLWRpc2FibGUtb3B0aW9u
LnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSAxZTg2NzAwZWQ0NzgwNzEyZjljMmE3OGRkMWI5
OGNkZTkyZDY3NGUyIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSA2ZDliYzlmYTVhMDlm
YTc1N2I3NTUzMzEyNTYwYmI3NjExOWVkZGIwIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJv
bTogTWluZ2xpIFl1IDxtaW5nbGkueXVAd2luZHJpdmVyLmNvbT4KIERhdGU6IFR1ZSwgMTcgTWF5
IDIwMjIgMTc6MjI6NDggKzA4MDAKIFN1YmplY3Q6IFtQQVRDSF0gcHlwcm9qZWN0LnRvbWw6IHJl
bW92ZSAtLWJlbmNobWFyay1kaXNhYmxlIG9wdGlvbgpAQCAtMjYsMTAgKzI2LDEwIEBAIFNpZ25l
ZC1vZmYtYnk6IFRpbSBPcmxpbmcgPHRpbS5vcmxpbmdAa29uc3Vsa28uY29tPgogIDEgZmlsZSBj
aGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogCiBkaWZmIC0tZ2l0IGEvcHlw
cm9qZWN0LnRvbWwgYi9weXByb2plY3QudG9tbAotaW5kZXggZDAxODdhOC4uY2JlYzdhMSAxMDA2
NDQKK2luZGV4IDIzZWNkY2QuLjUwMjFlM2QgMTAwNjQ0CiAtLS0gYS9weXByb2plY3QudG9tbAog
KysrIGIvcHlwcm9qZWN0LnRvbWwKLUBAIC0xNDEsNyArMTQxLDcgQEAgZXhjbHVkZSA9IFsKK0BA
IC0xNDIsNyArMTQyLDcgQEAgZXhjbHVkZSA9IFsKICBdCiAgCiAgW3Rvb2wucHl0ZXN0LmluaV9v
cHRpb25zXQotLSAKMi40Ny4xCgo=

--===============4282092016500821158==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-cryptography-changelog.txt"

51.0.0 - 2026-12-01
~~~~~~~~~~~~~~~~~~~

  Credit to **@X1AOxiang** for reporting the issue. **CVE-2026-69247**

--===============4282092016500821158==--
