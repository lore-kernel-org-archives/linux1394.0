Date: Sun, 27 Jan 2008 18:21:56 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] firewire: fail open() quickly if the node doesn't exist
	anymore
In-Reply-To: <tkrat.a4603d89e4c2fde1@s5r6.in-berlin.de>
Message-ID: <tkrat.340b4530dff1f75a@s5r6.in-berlin.de>
References: <tkrat.e1db90404aee1115@s5r6.in-berlin.de>
	<tkrat.a4603d89e4c2fde1@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux-kernel@vger.kernel.org

Scenario:  Process A keeps the character device file of node N open.
N is being unplugged.  File /dev/fwN won't be destroyed as long as A
doesn't close it.  Now, process B opens /dev/fwN as well.  Previously
it would succeed but be unable to do any IO on it of course.  With this
patch, process B's open() will fail immediately with -ENODEV.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/fw-device.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

Index: linux/drivers/firewire/fw-device.c
===================================================================
--- linux.orig/drivers/firewire/fw-device.c
+++ linux/drivers/firewire/fw-device.c
@@ -616,8 +616,12 @@ struct fw_device *fw_device_from_devt(de
 
 	down_read(&idr_rwsem);
 	device = idr_find(&fw_device_idr, MINOR(devt));
-	if (device)
-		fw_device_get(device);
+	if (device) {
+		if (fw_device_is_shutdown(device))
+			device = NULL;
+		else
+			fw_device_get(device);
+	}
 	up_read(&idr_rwsem);
 
 	return device;

-- 
Stefan Richter
-=====-==--- ---= ==-==
http://arcgraph.de/sr/




