From: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Subject: [PATCH 2/2] testlibraw: build the CLOCK_MONOTONIC_RAW test
	conditionally
Date: Fri, 12 Feb 2016 10:18:08 +0100
Message-Id: <1455268688-12352-2-git-send-email-thomas.petazzoni@free-electrons.com>
In-Reply-To: <1455268688-12352-1-git-send-email-thomas.petazzoni@free-electrons.com>
References: <1455268688-12352-1-git-send-email-thomas.petazzoni@free-electrons.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>

CLOCK_MONOTONIC_RAW is a somewhat recent addition, and some older
toolchains/kernels may not have the support for it. Therefore, we
build the part of the test that uses CLOCK_MONOTONIC_RAW only when
this definition is available.

Signed-off-by: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
---
 tools/testlibraw.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testlibraw.c b/tools/testlibraw.c
index d8a0702..ae37157 100644
--- a/tools/testlibraw.c
+++ b/tools/testlibraw.c
@@ -211,6 +211,7 @@ read_cycle_timer(raw1394handle_t handle)
 	printf("    local time from CLOCK_MONOTONIC: %lld us\n",
 	       (unsigned long long)local_time);
 
+#if defined(CLOCK_MONOTONIC_RAW)
 	retval = raw1394_read_cycle_timer_and_clock(handle, &ct, &local_time,
 						    CLOCK_MONOTONIC_RAW);
 	if (retval < 0) {
@@ -221,6 +222,7 @@ read_cycle_timer(raw1394handle_t handle)
 	       ct >> 25, (ct >> 12) & 0x1fff, ct & 0xfff);
 	printf("    local time from CLOCK_MONOTONIC_RAW: %lld us\n",
 	       (unsigned long long)local_time);
+#endif
 }
 
 int test_card(int card)
-- 
2.6.4




