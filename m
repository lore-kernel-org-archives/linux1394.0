Date: Sun, 7 Dec 2008 14:33:53 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394] Fix raw1394_read_cycle_timer() on firewire-core
In-Reply-To: <20081207110008.GB2348@ltw.loris.tv>
Message-ID: <tkrat.c5147f512be673ef@s5r6.in-berlin.de>
References: <20081201212732.GH2348@ltw.loris.tv>
	<27dd34e60812011331q21debf98occce635059ecf6b2@mail.gmail.com>
	<20081201213914.GI2348@ltw.loris.tv>
	<27dd34e60812011459w13379762qa14d030816b7598d@mail.gmail.com>
	<20081202012742.GL2348@ltw.loris.tv>
	<27dd34e60812062321m33f98369m7ed67a416d347d5@mail.gmail.com>
	<493BA5D2.9040105@s5r6.in-berlin.de>
	<20081207110008.GB2348@ltw.loris.tv>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

From: Adrian Knoth <adi@drcomp.erfurt.thur.de>
Date: Sun, 7 Dec 2008 12:00:08 +0100

raw1394_read_cycle_timer() could not be called before iso_xmit_init()
due to missing handle->iso.fd (fd for ioctl).

Fix suggested by Dan Dennedy:  Use local_fd instead.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---

Works for me with testlibraw, patched to call raw1394_read_cycle_timer.

 src/fw-iso.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/src/fw-iso.c b/src/fw-iso.c
index 1022ebf..a696ba1 100644
--- a/src/fw-iso.c
+++ b/src/fw-iso.c
@@ -539,7 +539,7 @@ int fw_read_cycle_timer(fw_handle_t handle,
 	int err;
 	struct fw_cdev_get_cycle_timer ctr = { 0 };
 
-	err = ioctl(handle->iso.fd, FW_CDEV_IOC_GET_CYCLE_TIMER, &ctr);
+	err = ioctl(handle->local_fd, FW_CDEV_IOC_GET_CYCLE_TIMER, &ctr);
 	if (!err) {
 		*cycle_timer = ctr.cycle_timer;
 		*local_time  = ctr.local_time;
-- 
1.5.6.4


-- 
Stefan Richter
-=====-==--- ==-- --===
http://arcgraph.de/sr/




