Message-ID: <43FBB608.5060202@torque.net>
From: Douglas Gilbert <dougg@torque.net>
Reply-To: dougg@torque.net
MIME-Version: 1.0
Subject: Re: Fw: [Bugme-new] [Bug 6114] New: Initio sbp2 causes: "slab error
 in cache_free_debugcheck(): cache `size-512(DMA)': double free, or memory
 outside" object was overwritten
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 21 16:55:01 2006
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux-scsi@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:

> What I don't understand is why mode page 8 is still accessed in your
> log: http://bugzilla.kernel.org/attachment.cgi?id=7432&action=view
> (Log lines "command: Mode Sense (10): 5a 00 08 00 00 00 00 00 d9 00",
> "SCSI transfer size = 17d9" --- yeah, into a 512 Bytes big buffer, "sda:
> got wrong page".)

Stefan,
That sounds familiar. My guess is that a MODE SENSE (6)
response is being returned for a MODE SENSE (10) cdb.
"sdparm -f" can decode that in some contexts.

Doug Gilbert

P.S. I'm forced to use a broken smtp server hence my truncated reply.



