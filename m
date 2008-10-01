Date: Wed, 1 Oct 2008 18:13:20 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [patch] Add more documentation to firewire-cdev.h
Message-ID: <20081001221320.GA13175@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is split out of the iso resource management patch at Stefan
Richter's request.  And expanded, because while he and I can figure
this out by reading fw-cdev.c, nobody else should have to.

 firewire-cdev.h |    9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

--
Signed-off-by: Jay Fenlason <fenlason@redhat.com>

--- ../../kernel/devel/kernel-2.6.26/linux-2.6.26.noarch/include/linux/firewire-cdev.h	2008-07-13 17:51:29.000000000 -0400
+++ firewire-cdev.h	2008-10-01 18:08:12.000000000 -0400
@@ -154,8 +154,13 @@ struct fw_cdev_event_iso_interrupt {
  * @request:       Valid if @common.type == %FW_CDEV_EVENT_REQUEST
  * @iso_interrupt: Valid if @common.type == %FW_CDEV_EVENT_ISO_INTERRUPT
  *
- * Convenience union for userspace use.  Events could be read(2) into a char
- * buffer and then cast to this union for further processing.
+ * Convenience union for userspace use.  Events could be read(2) into an
+ * appropriately aligned char buffer and then cast to this union for further
+ * processing.  Note that for a request, response or iso_interrupt event,
+ * the data[] or header[] may make the size of the full event larger than
+ * sizeof(union fw_cdev_event).  Also note that if you attempt to read(2)
+ * an event into a buffer that is not large enough for it, the data that does
+ * not fit will be discarded so that the next read(2) will return a new event.
  */
 union fw_cdev_event {
 	struct fw_cdev_event_common common;



