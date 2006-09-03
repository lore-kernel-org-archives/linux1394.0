From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [Bug 6290] Re: use /dev/video1394, not /dev/raw1394
Date: Sun, 3 Sep 2006 11:54:23 -0700
References: <20051229210749.29373.10214.malonedeb@gangotri.ubuntu.com>
	<20060903092431.30936.1947.malone@gandwana.ubuntu.com>
In-Reply-To: <20060903092431.30936.1947.malone@gandwana.ubuntu.com>
MIME-Version: 1.0
Message-Id: <200609031154.23602.dan@dennedy.org>
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefan-r-ubz@s5r6.in-berlin.de>
Cc: "Linux1394-Devel, " <linux1394-devel@lists.sourceforge.net>

I want to move the more technically detailed discussions about this off the 
launchpad bug (https://launchpad.net/bugs/6290).

On Sunday 03 September 2006 02:24, Stefan Richter wrote:
> As I understood it, address based filtering could/would have been done
> with the multiple files approach too. 

OK, I misunderstood that.

> However the capabilities based approach sounds really good. AFAICS it
> achieves basically the same in a simpler way. Simpler = more secure. 

I winced at Jody's proposal because I maintain and support much of the 
libraries and a popular app. But I did not have anything to offer at the 
time, and wanted time to think about it. Since then, I realized that the 
flexibility is not really required, just a way to use the well-defined, very 
narrow subset of raw1394 required by the clear majority of 
applications/devices without being a root. This resulted in a safe vs. 
non-safe approach or what I like to call "sandboxing raw1394."

> I think the multi-file approach would allow to enable certain access
> only if well-known unit directories are present. But this could also be
> done via the capabilities based approach. It would add complexity either
> way; maybe actually less so if done in-kernel. However, such features

As I looked into details of proper sanctioning of register address space for 
SBP-2 (not safe) and IIDC (safe), I see the need for this because their 
configrom defines their register base. 

Do you think it is correct to say, for asynch transations, anything greater 
than or equal to CSR_REGISTER_BASE except if SBP-2 node is safe?

> could be considered later. If I look at our current track record of IEEE
> 1394 kernel driver maintenance, simplicity is what we need in a
> solution, first and foremost.

What I have right now is simple:

--- raw1394.c.orig      2006-07-24 20:36:01.000000000 -0700
+++ raw1394.c   2006-08-29 22:17:48.000000000 -0700
@@ -42,6 +42,7 @@
 #include <asm/uaccess.h>
 #include <asm/atomic.h>
 #include <linux/compat.h>
+#include <linux/capability.h>

 #include "csr1212.h"
 #include "ieee1394.h"
@@ -701,6 +702,11 @@ static int handle_async_request(struct f
        struct hpsb_packet *packet = NULL;
        u64 addr = req->req.address & 0xffffffffffffULL;

+       if (req->req.type != RAW1394_REQ_ASYNC_STREAM &&
+           (addr - CSR_REGISTER_BASE) > CSR_SPEED_MAP_END &&
+           !capable(CAP_SYS_RAWIO))
+               return -EPERM;
+
        switch (req->req.type) {
        case RAW1394_REQ_ASYNC_READ:
                DBGMSG("read_request called");
@@ -2277,9 +2283,13 @@ static int state_connected(struct file_i
                return handle_iso_send(fi, req, node);

        case RAW1394_REQ_ARM_REGISTER:
+               if (!capable(CAP_SYS_ADMIN))
+                       return -EPERM;
                return arm_register(fi, req);

        case RAW1394_REQ_ARM_UNREGISTER:
+               if (!capable(CAP_SYS_ADMIN))
+                       return -EPERM;
                return arm_unregister(fi, req);

        case RAW1394_REQ_ARM_SET_BUF:
@@ -2318,9 +2328,13 @@ static int state_connected(struct file_i
                return get_config_rom(fi, req);

        case RAW1394_REQ_UPDATE_ROM:
+               if (!capable(CAP_SYS_ADMIN))
+                       return -EPERM;
                return update_config_rom(fi, req);

        case RAW1394_REQ_MODIFY_ROM:
+               if (!capable(CAP_SYS_ADMIN))
+                       return -EPERM;
                return modify_config_rom(fi, req);
        }

@@ -2334,6 +2348,8 @@ static int state_connected(struct file_i

        switch (req->req.type) {
        case RAW1394_REQ_PHYPACKET:
+               if (!capable(CAP_SYS_ADMIN))
+                       return -EPERM;
                return write_phypacket(fi, req);
        case RAW1394_REQ_ASYNC_SEND:
                return handle_async_send(fi, req);

> (Note, I am not familiar with a lot of IEEE 1394 applications nor with
> Linux Capabilities.)

The biggest drawback to capabilities is lack of usability for running 
something with a capability when not root. Here is what the pro audio 
community is doing to accomodate it:
http://realtime-lsm.cvs.sourceforge.net/realtime-lsm/realtime-lsm/

+-DRD-+




