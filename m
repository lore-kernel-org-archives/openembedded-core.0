Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.99126.1797338667743543209
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:44:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=F79Q1SST;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: mfe@pengutronix.de)
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C38CF201EB5;
	Tue, 15 Dec 2026 13:44:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797338665;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PQXGp4ky5t/10ndtHWJ0/ivbRyaGa6L0E5/UPHVH7Ek=;
	b=F79Q1SSTmS80hwQ6ItmAg5+GKYlL3Xu/ekeVclx2zxvNGuKVzKdxQh11dfYZgKKHNcsDKt
	ZVsxZ1XSSPDsGsBa2KBy2neGWRStAmltEmeRi8+2n1iEQiyWSSQfq4jFkpIfrUXnrNLU6L
	sMH3pANu4I2Xm3j9+adMO5vzxdx+iW1Y46yf9mpdwfFkMaXU37OTI3gU9I0WzSV//Ya699
	hIf+4jzvXGrYl8vEAsaNHEJ+rpBhNUrnKwxqBlOsyZ7nmLK4c/3s6270RHEgWFlGVVfuiZ
	wRe5bjxUWx8Nuc1FOHiAHGDmHY86CLoNKRecREOKu9PbamS8N9hlKFcFqxYHIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797338665;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PQXGp4ky5t/10ndtHWJ0/ivbRyaGa6L0E5/UPHVH7Ek=;
	b=ReTUKQDYIJH74sQZcXi5nsPzDs6QZtxig/gIpbZpC/B5aZZ+NMdfKgDupbv8Y232caOmcc
	g9TxMIXy9NrIUw6oQ8xluTvSvy11sSkzKpusD60Yc/TaTm6Qx96igadKGjfIofvzqUGiCk
	lyfNivOVjy35QEpcfxeHuuhU3+Icj9702n4LJnU5qHOPrzJ8SacBfgTcw57hwmb5bhICkp
	FjrJDltY1U/wieOIvNdBUz8Q9Ke09mE64ELUr2on6UREsbWmnkr3PWwUOVOsrAx39Krhsz
	OBuz/9hGfWQWrAAsfytGHLIoEwmYIO7r54YFGZzCjVLVGPBIcFf4x5A9bQCwlw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797338665; a=rsa-sha256;
	cv=none;
	b=AzHRusig/39bWiwHoAg7QVL7Ua3s7MZmdnFkpA3VOfiot3r73nKiYM/QTRCamCBTR3mLBp
	Kz/n+vZMiccY164zI7Bnv+LUcEwgjBR8RskaxT2qD5RWtMJe3esdFGl8oueF516gXCVOzS
	V/EJJ9rOsoT0u7GzIBv5hbMbhzLR4uT3JeUknV+o49p//QJaYKtg22r+5fOCpW9M0Rbu92
	Sfn/wgQTiUXqJz1qI8PPcU9Dlq5ZXnKq+8TrYijm8Z54+3ELMsnvqvLxfF++ttkc3zCZR7
	m0lLo/PAlE728ifkrst50y2mfn5+O9aOy3rakxZcslffvMYwAy90p5Kv5Uhb5Q==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id A3A161BF554; Tue, 15 Dec 2026 13:44:25 +0100 (CET)
Date: Tue, 15 Dec 2026 13:44:25 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: openembedded-core@lists.openembedded.org, peter.kjellerstedt@axis.com, 
	paul@pbarker.dev, antoine.lubineau@tld-robotics.com, yocto@pengutronix.de
Subject: Re: [OE-core] [PATCH v5 2/4] classes/cargo-update-recipe-crates:
 support v1 Cargo.lock format
Message-ID: <l5ogadq4dfkqvvtxvz525rlnaeads4b4tt7vrzdbtaxepmlcop@yqcfrokogupm>
References: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de>
 <20261201-mfe-multi-cargo-lock-files-v5-2-6c4eae24ec27@pengutronix.de>
 <CANNYZj8v_+2kD44JgULOCWX9yHcyME+=qMRxFV=RZMO=ct_OfQ@mail.gmail.com>
 <mttnh5heo7umbsbryljyyojom6r5ckpeeudzgeozrzf26mjw6l@ytviq4wovxpg>
 <CANNYZj9=pAeEqnOf6PatezPo9qrJx0iiN8hjyUeWCL_hkNFNPQ@mail.gmail.com>
 <vzffoje5jelkdlhu7ybgybfsrocf4y7d3lbi25gth5mdovt4k3@epqxf3h7s623>
 <CANNYZj_Y7hX-t3K+pY7ReM3KvohDXBGw_=9XnyVScJXJ1Htv+w@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANNYZj_Y7hX-t3K+pY7ReM3KvohDXBGw_=9XnyVScJXJ1Htv+w@mail.gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:44:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252895

On 26-12-11 16:13, Alexander Kanavin wrote:
> On Fri, 11 Dec 2026 at 15:02, Marco Felsch <m.felsch@pengutronix.de> wrote:
> 
> > > I'm afraid I still don't understand the problem. What recipe are you
> > > running the update_crates task on, where cfg-if's lockfile in an obsolete
> > > format becomes a problem? Why is it  a problem for that task, if the task
> > > operates on the lock file of that recipe, which is presumably in the
> > > supported, recent format, and recursively lists everything needed?
> >
> > In our particular case, we rebuild the rust stdlib with size optimized
> > options and generate a static linked binary. In this particular case the
> > Cargo.lock files of the whole rust stdlib are checked.
> >
> 
> Thanks, this is a little clearer, but I'm afraid I still don't fully
> understand what you are doing. It would be easier if you could point me to
> the code, or provide steps to observe the issue.

At the moment there is no code available which you can run
out-of-the-box, therefore I added the below snippet [1] which you need
to apply to see the issue.

With the diff applied you the following output:

| ~/build$ MACHINE=qemuarm bitbake -c update_crates hello-rs
| 
| [snip]
| 
| NOTE: Executing Tasks
| WARNING: hello-rs-0.1.0-r0 do_update_crates: cfg-if Cargo.lock being parsed
| WARNING: hello-rs-0.1.0-r0 do_update_crates: No checksum found
| WARNING: hello-rs-0.1.0-r0 do_update_crates: and cfg-if processed
| WARNING: hello-rs-0.1.0-r0 do_update_crates: Unable to find any candidate crates that use crates.io
| WARNING: hello-rs-0.1.0-r0 do_update_crates: Unable to find any candidate crates that use crates.io
| NOTE: Tasks Summary: Attempted 445 tasks of which 444 didn't need to be rerun and all succeeded.

As you can see: the current .bbclass fails to read the the checksum
specified in cfg-if's Cargo.lock file. At the moment this isn't an issue
but with the next patch which adds support to add multidir support it
can become an issue e.g. once the stdlib is added. The multidir support
patch enforces the following requirement:
 - The dependencies listed in Cargo.lock are checked against a
   'seen' list.
 - a new depency (never seen in any Cargo.lock file) adds a
   crate+version = checksum (key-value pair) to a seen list
 - a already seen entry must match the exact same checksum

The stdlib is added to the CARGO_LOCK_SRC_DIR because we need to make it
available to the local cargo registry which is used for the bitbake
build process, so we can rebuild it with size optimized options for a
custom static linked rust binary. E.g. we specify:

| CARGO_BUILD_FLAGS:append = " \
|     -Z build-std=std,panic_abort \
|     -Z build-std-features=optimize_for_size \
| "

I hope this makes it more clear to understand why we need this v1
compatibility as long as cfg-if is used in whithin the std crate.

> Here's what I don't understand:
> 
> 1. libstd-rs recipe in oe-core does not list its dependency crates
> separately in SRC_URI, and simply gets them from the unpacked rust release
> tarball. Why replace that with an explicit list in SRC_URI, if it's going
> to be the same set of crates as what is already in the tarball?

As described above, we need to make it available to the local cargo
registery used during the build. In our case we rebuild the std crate,
so we need to make it available. Only the files added in the in the
SRC_URI via crate: are added to the local cargo registry.

> 2.  update_crates presumably walks over a source tree and looks at every
> Cargo.lock found there. What happens when it finds a Cargo.lock that isn't
> in the format it understands? Is this when the 'checksum check' fails, or
> at some other point? How does the fail look like?

Please see the command output above.

Regards,
  Marco

[1] diff
-----8<---------8<---------8<---------8<---------8<---------8<---------8<----
diff --git a/meta-selftest/recipes-extended/hello-rs/hello-rs_0.1.0.bb b/meta-selftest/recipes-extended/hello-rs/hello-rs_0.1.0.bb
index f6555a31dd2c..f5b5fad7dc54 100644
--- a/meta-selftest/recipes-extended/hello-rs/hello-rs_0.1.0.bb
+++ b/meta-selftest/recipes-extended/hello-rs/hello-rs_0.1.0.bb
@@ -14,6 +14,9 @@ SRCREV_hello-lib = "59c84574e844617043cf337bc8fa537cf87ad8ae"

 S = "${UNPACKDIR}/rust"

+do_update_crates[depends] += "rust-native:do_populate_sysroot"
+CARGO_LOCK_SRC_DIR = "${STAGING_LIBDIR_NATIVE}/rustlib/src/rust/library"
+
 inherit cargo cargo-update-recipe-crates ptest-cargo

 # Remove this when the recipe is reproducible
diff --git a/meta/classes-recipe/cargo-update-recipe-crates.bbclass b/meta/classes-recipe/cargo-update-recipe-crates.bbclass
index 7e0dbf7b9c2f..98c9e425f69a 100644
--- a/meta/classes-recipe/cargo-update-recipe-crates.bbclass
+++ b/meta/classes-recipe/cargo-update-recipe-crates.bbclass
@@ -31,6 +31,11 @@ python do_update_crates() {
         except ImportError:
             import bb._vendor.tomli as tomllib

+        is_cfg_if = False
+        if "cfg-if" in os.path.relpath(filename, cargo_lock_src_dir):
+            bb.warn("cfg-if Cargo.lock being parsed")
+            is_cfg_if = True
+
         c_list = '# from %s' % os.path.relpath(filename, cargo_lock_src_dir)
         c_list += '\nSRC_URI += " \\'
         with open(filename, 'rb') as fp:
@@ -51,6 +56,10 @@ python do_update_crates() {
             c_list += '\n    crate://crates.io/%s/%s \\' % (c['name'], c['version'])
             if 'checksum' in c:
                 cksum_list += '\nSRC_URI[%s.sha256sum] = "%s"' % (rename, c['checksum'])
+            else:
+                bb.warn("No checksum found")
+                if is_cfg_if:
+                    bb.warn("and cfg-if processed")

         c_list += '\n"\n'
         c_list += cksum_list
-----8<---------8<---------8<---------8<---------8<---------8<---------8<----
