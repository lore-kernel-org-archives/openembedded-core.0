Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.31258.1798468269078352832
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 06:31:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@automation.yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=ZQpm4maH;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=ckZibQc8;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a2bd0ff017-6ce246fb-c169-4d52-93f8-0a8fdb7da6de-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798468268; i=@automation.yoctoproject.org;
	h=From:To:CC:Subject:In-Reply-To:References:MIME-Version:Content-type:Message-ID:Date;
	bh=iWYKCOYY/1x79qU3bpO9gUw8ei/bvCs9zsJZAs3Oer8=;
	b=ZQpm4maHW6oP++oYstt8D3hAgoBadQuLH+BGqM62p/+Gj/tLe23BJ9mbPJscEnCu
	gh3lcAOm2VYVfjyvyZLqz/9YcmUKcPVkb2PuMgRj6IvMRiJDIjmVtEjy0Gvul5c19n2
	MOy/Izw3AtdeTZp0LfGFDf3CdPDp6tnR4Rv9HbaY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798468268;
	h=From:To:CC:Subject:In-Reply-To:References:MIME-Version:Content-type:Message-ID:Date:Feedback-ID;
	bh=iWYKCOYY/1x79qU3bpO9gUw8ei/bvCs9zsJZAs3Oer8=;
	b=ckZibQc87oIxTouMODcSLo0ANbfQHIJO2a1XSv50WLDHLTqALNqdLPKQ68UlpVo0
	vDWUAqeLbIJax3j21bO1WMLACM/ezP5yPP55NTElBwJVCw4kRdegmD5/i7zT1xihhlf
	AkKSokpGfJhmVRxvuqox3uqzeKwKlC9Bq8Q9P0xo=
From: patchtest@automation.yoctoproject.org
To: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
CC: openembedded-core@lists.openembedded.org
Subject: Patchtest results for [PATCH v2] spdx30: add upstream backport refs to patch files
In-Reply-To: <20261228-spdx-upstream-v2-1-c12488114895@ericsson.com>
References: <20261228-spdx-upstream-v2-1-c12488114895@ericsson.com>
MIME-Version: 1.0" +         "
Content-type: Multipart/Mixed;boundary="NextPart"
Message-ID: <010101a2bd0ff017-6ce246fb-c169-4d52-93f8-0a8fdb7da6de-000000@us-west-2.amazonses.com>
Date: Mon, 28 Dec 2026 14:31:08 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.28-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 14:31:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253764

--NextPart
Content-Type: text/plain

Thank you for your submission. Patchtest identified one
or more issues with the patch. Please see the log below for
more information:

---
Testing patch /home/patchtest/share/mboxes/v2-spdx30-add-upstream-backport-refs-to-patch-files.patch

FAIL: test Signed-off-by presence: A patch file has been added without a Signed-off-by tag: '0001-backport-cve.patch' (test_patch.TestPatch.test_signed_off_by_presence)

PASS: pretest pylint (test_python_pylint.PyLint.pretest_pylint)
PASS: test CVE tag format (test_patch.TestPatch.test_cve_tag_format)
PASS: test Signed-off-by presence (test_mbox.TestMbox.test_signed_off_by_presence)
PASS: test Upstream-Status presence (test_patch.TestPatch.test_upstream_status_presence_format)
PASS: test auh changelog truncation notice (test_mbox.TestMbox.test_auh_changelog_truncation_notice)
PASS: test author valid (test_mbox.TestMbox.test_author_valid)
PASS: test commit message presence (test_mbox.TestMbox.test_commit_message_presence)
PASS: test commit message user tags (test_mbox.TestMbox.test_commit_message_user_tags)
PASS: test lic files chksum presence (test_metadata.TestMetadata.test_lic_files_chksum_presence)
PASS: test license presence (test_metadata.TestMetadata.test_license_presence)
PASS: test max line length (test_metadata.TestMetadata.test_max_line_length)
PASS: test mbox format (test_mbox.TestMbox.test_mbox_format)
PASS: test non-AUH upgrade (test_mbox.TestMbox.test_non_auh_upgrade)
PASS: test pylint (test_python_pylint.PyLint.test_pylint)
PASS: test shortlog format (test_mbox.TestMbox.test_shortlog_format)
PASS: test shortlog length (test_mbox.TestMbox.test_shortlog_length)
PASS: test summary presence (test_metadata.TestMetadata.test_summary_presence)
PASS: test target mailing list (test_mbox.TestMbox.test_target_mailing_list)

SKIP: pretest src uri left files: No modified recipes, skipping pretest (test_metadata.TestMetadata.pretest_src_uri_left_files)
SKIP: test CVE check ignore: No modified recipes or older target branch, skipping test (test_metadata.TestMetadata.test_cve_check_ignore)
SKIP: test bugzilla entry format: No bug ID found (test_mbox.TestMbox.test_bugzilla_entry_format)
SKIP: test lic files chksum modified not mentioned: No modified recipes, skipping test (test_metadata.TestMetadata.test_lic_files_chksum_modified_not_mentioned)
SKIP: test series merge on head: Merge test is disabled for now (test_mbox.TestMbox.test_series_merge_on_head)
SKIP: test src uri left files: No modified recipes, skipping test (test_metadata.TestMetadata.test_src_uri_left_files)

---

Please address the issues identified and
submit a new revision of the patch, or alternatively, reply to this
email with an explanation of why the patch should be accepted. If you
believe these results are due to an error in patchtest, please submit a
bug at https://bugzilla.yoctoproject.org/ (use the 'Patchtest' category
under 'Yocto Project Subprojects'). For more information on specific
failures, see: https://wiki.yoctoproject.org/wiki/Patchtest. Thank
you!

--NextPart


--NextPart--
