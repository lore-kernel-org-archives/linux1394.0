Subject: Re: [spam score 5/10 -pobox]  Re: Debugging sbp2 device detection
From: Steve Kinneberg <kberg@[66.93.44.164]>
In-Reply-To: <200402112115.i1BLF4vg027906@einhorn.in-berlin.de>
References: <200402112115.i1BLF4vg027906@einhorn.in-berlin.de>
Message-Id: <1076555630.3928.173.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 11 19:15:06 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: andersen@codepoet.org, linux1394-devel@lists.sourceforge.net

On Wed, 2004-02-11 at 13:17, Stefan Richter wrote:
> On 10 Feb, Erik Andersen wrote:
> > sbp2: $Rev: 1074 $ Ben Collins <bcollins@debian.org>
> > scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
> > ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
> > ieee1394: unsolicited response packet received - no tlabel match
> > ieee1394: unsolicited response packet received - no tlabel match
> 
> The errors occur at the level of the transaction layer, i.e. they
> seem to be beneath of and out of control of sbp2 --- as far as I
> understand. Looks like the login request from sbp2 gets actually
> answered, but the transaction label in the answer does not match
> that of the request. However I have personally no idea whose
> fault it is and what to do about it.
> 
> Maybe it is worth to log the tlables or the whole packets that
> float back and forth in this moment. (Enable verbose debug and
> try to identify the transaction of the login attempt.)
> 
> Also, you might try really old drivers. I have the impression
> that such kind of errors was less often reported when kernel
> 2.4.19 was common (ieee1394 rev 530). But maybe I am just
> imagining this.
> 
> > I've never had any problems before with devices not
> > being recognized...
> 
> So it doesn't seem to be a fault of the OHCI chip, like it was
> recently discussed here for a specific TI chip. Or is it?

With the patch below (it's against trunk, but should be easily adapted
to just about any version), you should be able to determine if the
problem is similar to what I was encountering.  You will need verbose
debugging on or ensure that dump_packet() calls generate output in
abort_timedouts() and in the "unsolicited response..." message case.  If
the node ids and tlabels match, and the send time is shortly after the
time of the "unsolicited response..." message then you are seeing a
similar problem that I have.

Index: ieee1394_core.c
===================================================================
--- ieee1394_core.c     (revision 1125)
+++ ieee1394_core.c     (working copy)
@@ -615,7 +615,7 @@
         }
  
         if (lh == &host->pending_packets) {
-                HPSB_DEBUG("unsolicited response packet received - no tlabel match");
+                HPSB_DEBUG("unsolicited response packet received - no tlabel match (jiffies = %lu)", jiffies);
                 dump_packet("contents:", data, 16);
                 spin_unlock_irqrestore(&host->pending_pkt_lock, flags);
                 return;
@@ -985,6 +985,8 @@
  
         list_for_each_safe(lh, tlh, &expiredlist) {
                 packet = list_entry(lh, struct hpsb_packet, list);
+               HPSB_DEBUG("Aborting packet sent at %lu", packet->sendtime);
+               dump_packet("contents:", packet->header, packet->header_size);
                 list_del(&packet->list);
                 packet->state = hpsb_complete;
                 packet->ack_code = ACKX_TIMEOUT;





