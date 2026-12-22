Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.70335.1797924195363876925
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 23:23:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=Hd9OKSMk;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.178.238, mailfrom: prvs=6816964c95=himaniramesh.barde@windriver.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5UBpW4025378;
	Tue, 22 Dec 2026 07:00:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=jpnCQRlzp
	2guVLlj2aosto4L40HqGwQbdcltKgr7Giw=; b=Hd9OKSMk/A1a64yxueXNYpXB2
	AC1if+4QFgPzVuARBI+kFPg28s6HZUbzsyBDF5Im5lmFTolJFTgqGmW6QtNuYhp5
	ZQp4OyS8rsxbxyB0Dg3BAloHyNavgkV8boDDJ115vTIZ8VhF+CDzSi3lZ/mKv30l
	1hn9agYDmoJQDJRRYNxJsfxaYXEA4FvzzvZtxyadJsjXM7reGmaS0a7fMbOYZ0KI
	aQQmhVmbMm9usbilIv4jNMQmrYVjoSD9m7sXCHFvo+gl33yWrNBXD4xT98GRwUgI
	5SC3L3ojlj0iMf/KB4+UXpx+B8HHSkXAv2Ao1Nzeiq24vaxAgfPhyqZ0ZQsLQ==
Received: from ala-exchng01.corp.ad.wrs.com (ala-exchng01.wrs.com [128.224.246.36])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jngw7jyju-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 07:00:16 +0000 (GMT)
Received: from ala-p2exch01.corp.ad.wrs.com (10.11.226.101) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Mon, 21 Dec 2026 23:00:15 -0800
Received: from ALA-EXCHNG02.corp.ad.wrs.com (10.11.224.122) by
 ala-p2exch01.corp.ad.wrs.com (10.11.226.101) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.46; Mon, 21 Dec 2026 23:00:15 -0800
Received: from oak-lpgbuild10.wrs.com (10.11.232.110) by
 ALA-EXCHNG02.corp.ad.wrs.com (10.11.224.122) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Mon, 21 Dec 2026 23:00:15 -0800
From: Himani Ramesh Barde <HimaniRamesh.Barde@windriver.com>
To: <openembedded-core@lists.openembedded.org>
CC: <paul@pbarker.dev>, <richard.purdie@linuxfoundation.org>,
        <Randy.MacLeod@windriver.com>, <Shiva.Komati@windriver.com>,
        "Himani Ramesh
 Barde" <HimaniRamesh.Barde@windriver.com>
Subject: [PATCH] oeqa/core/utils/concurrencytest: Send test output over a separate pipe
Date: Tue, 22 Dec 2026 07:00:13 +0000
Message-ID: <20261222070013.2538246-1-HimaniRamesh.Barde@windriver.com>
X-Mailer: git-send-email 2.54.0
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX8HfICAZ41pm8
 mzVHrpE6XvCPbH0vl1LXC/YO6xwNZeE4d3NEZyXc90tmKHWDvUe6reI6+ThOPfdYWZlqugBgqpI
 OEGZFlqLspMQ1MAajigmI1O90GQ2nH6jup/KyT9qk6B6OhsWJsVQT13ShCJ/nAAJiJleA2xNk6p
 zWKRY94/YGLP7RMlYURIAw2enmdrAmoG1syWOPnrC96BjORtn4nLfi/p+6HEkNzmQV0pgCdzGSI
 mBRIS4+kuiEYzcMbng69fK1dD7ASOtjqEdPaybZ2DLI8OE5lX/xiYYTScfNq5ISfaaQ/opwmuR7
 TlhQnv03pp9Wpy5aPW1aahMF3UDU3SX/lmD/CXbM/4tNTgsBsrRpB3Nu7hdNpSDT4qAYGEyv83x
 HYNepEcne5dH6rg9rwcEsWvvOdvunnbPZtW1IgSE5uWXQwgoPFJLt7QaQOXSIA9Rq67WE4eFGDe
 ZgY8JrwfyWQLMJQl+lw==
X-Proofpoint-GUID: a7GoHsjm-r-kPpgcRUkAPp_WkKx4PzJh
X-Authority-Analysis: v=2.4 cv=BugIUoX5 c=1 sm=1 tr=0 ts=6b2a2001 cx=c_pps
 a=AbJuCvi4Y3V6hpbCNWx0WA==:117 a=AbJuCvi4Y3V6hpbCNWx0WA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=fTW__CHxibyLmBMfj2wP:22 a=t7CeM3EgAAAA:8 a=R32nXD7QSl9lHRlza_YA:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: a7GoHsjm-r-kPpgcRUkAPp_WkKx4PzJh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX0a+8wxVRLfyd
 DG7WfQITUecBQUMjivEmr0zXh1xQo414mloyH3RlFbfZGn3lQFfPn25NZ7VnX33z6IsSxhT4gd8
 7uGb+BKJqQw9cYGQuBmJdHScpPq8JBZsQrSEhk8J+WSBKAts0Xfi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 bulkscore=0 impostorscore=0 malwarescore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 07:37:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253550
Content-Type: text/plain; charset="utf-8"

The test processes sent the subunit results and the tests' stdout/stderr
down the same pipe. Output written while a result was being sent, e.g. by
a command a test ran, could land in the chunked details and break the
parser with "chunk header invalid", losing the rest of the results.

Send stdout/stderr over their own pipe, kept drained by a thread in the
parent. Before each result the process writes a marker to that pipe so
each result is still given only that test's output. Add a test which
sends extraresults while a process writes to stdout.

[YOCTO #16242]

Signed-off-by: Himani Ramesh Barde <HimaniRamesh.Barde@windriver.com>
---
 meta/lib/oeqa/core/tests/cases/noise.py      |  31 +++++
 meta/lib/oeqa/core/tests/test_concurrency.py |   6 +
 meta/lib/oeqa/core/utils/concurrencytest.py  | 128 ++++++++++++++++---
 3 files changed, 148 insertions(+), 17 deletions(-)
 create mode 100644 meta/lib/oeqa/core/tests/cases/noise.py

diff --git a/meta/lib/oeqa/core/tests/cases/noise.py b/meta/lib/oeqa/core/tests/cases/noise.py
new file mode 100644
index 0000000000..3589fc47ca
--- /dev/null
+++ b/meta/lib/oeqa/core/tests/cases/noise.py
@@ -0,0 +1,31 @@
+#
+# Copyright OpenEmbedded Contributors
+#
+# SPDX-License-Identifier: MIT
+#
+
+import subprocess
+import time
+
+from oeqa.core.case import OETestCase
+
+class NoiseTest(OETestCase):
+
+    @classmethod
+    def setUpClass(cls):
+        # A process which inherited stdout keeps writing newlines while the
+        # results are sent, like output from commands run by tests
+        cls.noise = subprocess.Popen(["sh", "-c", "while :; do echo; done"])
+
+    @classmethod
+    def tearDownClass(cls):
+        cls.noise.kill()
+        cls.noise.wait()
+
+    def _extraresults(self):
+        # extraresults are sent as chunked details, which noise can break
+        time.sleep(0.02)
+        self.extraresults = {self.id(): {"data": "x" * 10000}}
+
+for _i in range(30):
+    setattr(NoiseTest, "testNoise%02d" % _i, NoiseTest._extraresults)
diff --git a/meta/lib/oeqa/core/tests/test_concurrency.py b/meta/lib/oeqa/core/tests/test_concurrency.py
index 0f382308b2..91c5cfdb4e 100644
--- a/meta/lib/oeqa/core/tests/test_concurrency.py
+++ b/meta/lib/oeqa/core/tests/test_concurrency.py
@@ -80,5 +80,11 @@ class TestConcurrency(TestBase):
             self.assertEqual(count, len(seen), msg=progress)
         self.assertEqual(seen, failed)
 
+    def test_concurrent_noise(self):
+        # Output from the tests must not break the results being sent
+        statuses = self._statuses(['noise'], processes=1)
+        self.assertEqual(len(statuses), 30)
+        self.assertNotIn('UNKNOWN', statuses.values())
+
 if __name__ == '__main__':
     unittest.main()
diff --git a/meta/lib/oeqa/core/utils/concurrencytest.py b/meta/lib/oeqa/core/utils/concurrencytest.py
index d495665e02..b53f375908 100644
--- a/meta/lib/oeqa/core/utils/concurrencytest.py
+++ b/meta/lib/oeqa/core/utils/concurrencytest.py
@@ -23,6 +23,7 @@ import threading
 import time
 import io
 import json
+import select
 import subunit
 
 from queue import Queue
@@ -43,6 +44,80 @@ _all__ = [
     'partition_tests',
 ]
 
+#
+# The stdout/stderr of a test process, read from a pipe separate to the one
+# the subunit results are sent on. Output written while a result is being
+# sent could otherwise land in the middle of it and break the parser.
+#
+# Before sending each result the process writes a marker to this pipe, so
+# the output up to the marker is that test's even if the process has gone
+# on to the next test by the time the parent handles the result. The marker
+# has a random part so output from the tests can't be mistaken for it.
+#
+class TestOutput:
+
+    def __init__(self, fd, marker):
+        self.fd = fd
+        self.marker = marker
+        self.buf = bytearray()
+        self.lock = threading.Lock()
+        self.eof = False
+        self.stopping = False
+        self.thread = threading.Thread(target=self._drain, daemon=True)
+        self.thread.start()
+
+    def _read(self, maxreads):
+        # Read what is in the pipe without blocking, at most maxreads times
+        # so a process writing continuously can't keep us here. Returns
+        # whether anything was read. Called with self.lock held.
+        read = False
+        for _ in range(maxreads):
+            if self.eof or not select.select([self.fd], [], [], 0)[0]:
+                break
+            data = os.read(self.fd, 65536)
+            if not data:
+                self.eof = True
+            self.buf += data
+            read = True
+        return read
+
+    def _drain(self):
+        # Keep the pipe drained so the process can't block writing to it
+        while not self.eof and not self.stopping:
+            if select.select([self.fd], [], [], 0.5)[0]:
+                with self.lock:
+                    self._read(16)
+
+    def write(self, data):
+        # Anything on the results pipe which isn't subunit, e.g. a traceback
+        # written by the process before it exits
+        with self.lock:
+            self.buf += data
+
+    def next_output(self):
+        # The output of the test whose result is being handled. The marker
+        # was written before the result was sent so it is in the pipe now.
+        with self.lock:
+            while True:
+                pos = self.buf.find(self.marker)
+                if pos != -1:
+                    output = bytes(self.buf[:pos])
+                    del self.buf[:pos + len(self.marker)]
+                    return output
+                if not self._read(16):
+                    break
+            # No marker, e.g. a result the process sent without one
+            output = bytes(self.buf)
+            self.buf.clear()
+            return output
+
+    def close(self):
+        # Processes which inherited the pipe, e.g. left behind by a test, may
+        # keep it open so don't wait for EOF
+        self.stopping = True
+        self.thread.join()
+        os.close(self.fd)
+
 #
 # Patch the version from testtools to allow access to _test_start and allow
 # computation of timing information and threading progress
@@ -58,9 +133,6 @@ class BBThreadsafeForwardingResult(ThreadsafeForwardingResult):
         # here would swap sys.stdout/stderr in each reader thread, unlocked,
         # and could leave them replaced after the tests have run.
         self.outputbuf = output
-        # The process' output accumulates in outputbuf; this is how much of
-        # it was given to earlier results
-        self.outputoffset = 0
         self.finalresult = finalresult
         self.finalresult.buffer = True
         self.target = target
@@ -88,13 +160,11 @@ class BBThreadsafeForwardingResult(ThreadsafeForwardingResult):
                     test.id())
         finally:
             self.semaphore.release()
-        # The process runs its tests one at a time, so the output since the
-        # previous result is this test's. stdout and stderr share one pipe so
-        # it is all given as stderr.
-        output = self.outputbuf.getvalue()
-        self.finalresult._stderr_buffer = io.StringIO(initial_value=output[self.outputoffset:].decode("utf-8"))
+        # Only give this test's output. stdout and stderr share one pipe,
+        # separate to the results, so it is all given as stderr.
+        output = self.outputbuf.next_output()
+        self.finalresult._stderr_buffer = io.StringIO(initial_value=output.decode("utf-8", errors="replace"))
         self.finalresult._stdout_buffer = io.StringIO()
-        self.outputoffset = len(output)
         super()._add_result_with_semaphore(method, test, *args, **kwargs)
 
 class ProxyTestResult:
@@ -144,7 +214,24 @@ class ExtraResultsDecoderTestResult(ProxyTestResult):
         return method(test, *args, **kwargs)
 
 class ExtraResultsEncoderTestResult(ProxyTestResult):
+    def __init__(self, target, outputmarker=None):
+        super().__init__(target)
+        self.outputmarker = outputmarker
+
+    def _endOutput(self):
+        # The test's output goes on a separate pipe to the results. Write it
+        # out and mark its end before sending the result, see TestOutput.
+        sys.stdout.flush()
+        sys.stderr.flush()
+        if self.outputmarker:
+            os.write(sys.stdout.fileno(), self.outputmarker)
+
+    def addSkip(self, test, reason = None, **kwargs):
+        self._endOutput()
+        return self.result.addSkip(test, reason, **kwargs)
+
     def _addResult(self, method, test, *args, exception = False, **kwargs):
+        self._endOutput()
         if hasattr(test, "extraresults"):
             extras = lambda : [json.dumps(test.extraresults).encode()]
             kwargs = kwargs.copy()
@@ -235,8 +322,9 @@ class ConcurrentTestSuite(unittest.TestSuite):
                 process_result.stop()
             raise
         finally:
-            for testserver in testservers:
-                testserver[0]._stream.close()
+            for testserver, _, output in testservers:
+                testserver._stream.close()
+                output.close()
 
     def _run_test(self, testserver, process_result, queue):
         try:
@@ -266,6 +354,9 @@ def fork_for_tests(concurrency_num, suite):
         # Also clear each split list so new suite has only reference
         process_tests[:] = []
         c2pread, c2pwrite = os.pipe()
+        # The tests' stdout/stderr go on a separate pipe to the results
+        outread, outwrite = os.pipe()
+        outputmarker = b"\0oeqa-end-of-test-output-" + os.urandom(16).hex().encode() + b"\0"
         # Clear buffers before fork to avoid duplicate output
         sys.stdout.flush()
         sys.stderr.flush()
@@ -276,6 +367,7 @@ def fork_for_tests(concurrency_num, suite):
                 newbuilddir = None
                 stream = os.fdopen(c2pwrite, 'wb')
                 os.close(c2pread)
+                os.close(outread)
 
                 (builddir, newbuilddir) = suite.setupfunc("-st-" + str(ourpid), selftestdir, process_suite)
 
@@ -286,13 +378,14 @@ def fork_for_tests(concurrency_num, suite):
                 newsi = os.open(os.devnull, os.O_RDWR)
                 os.dup2(newsi, sys.stdin.fileno())
 
-                # Send stdout/stderr over the stream
-                os.dup2(c2pwrite, sys.stdout.fileno())
-                os.dup2(c2pwrite, sys.stderr.fileno())
+                # Send stdout/stderr over their own pipe, not the results stream
+                os.dup2(outwrite, sys.stdout.fileno())
+                os.dup2(outwrite, sys.stderr.fileno())
+                os.close(outwrite)
 
                 subunit_client = TestProtocolClient(stream)
                 subunit_result = AutoTimingTestResultDecorator(subunit_client)
-                unittest_result = process_suite.run(ExtraResultsEncoderTestResult(subunit_result))
+                unittest_result = process_suite.run(ExtraResultsEncoderTestResult(subunit_result, outputmarker))
                 if ourpid != os.getpid():
                     os._exit(0)
                 if newbuilddir and unittest_result.wasSuccessful():
@@ -319,9 +412,10 @@ def fork_for_tests(concurrency_num, suite):
             os._exit(0)
         else:
             os.close(c2pwrite)
+            os.close(outwrite)
             stream = os.fdopen(c2pread, 'rb')
-            # Collect stdout/stderr into an io buffer
-            output = io.BytesIO()
+            # Collect stdout/stderr from their pipe
+            output = TestOutput(outread, outputmarker)
             testserver = ProtocolTestCase(stream, passthrough=output)
             testservers.append((testserver, numtests, output))
     return testservers, totaltests
-- 
2.54.0

