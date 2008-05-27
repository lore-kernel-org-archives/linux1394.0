Date: Tue, 27 May 2008 12:26:41 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
Message-ID: <20080527162641.GA3433@redhat.com>
References: <20080513152428.GA6427@redhat.com>
	<4835C6A4.4070801@s5r6.in-berlin.de>
	<4837E7DB.5070208@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <4837E7DB.5070208@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, May 24, 2008 at 12:03:07PM +0200, Stefan Richter wrote:
> I wrote:
> >Jay Fenlason wrote:
> >>--- linux-2.6.25.i686/include/linux/firewire-cdev.h    2008-04-16 
> >>22:49:44.000000000 -0400
> >>+++ ../../../firewire/firewire-2008-05-06/firewire-cdev.h    
> >>2008-05-09 13:46:30.000000000 -0400
> >[...]
> >>+/*
> >>+ * If the IRM is OHCI 1.1 capable, the result field of the corresponding
> >>+ * IRM_RESPONSE event will contain the channel number of the broadcast
> >>+ * channel.  On all of the host controllers I have to hand it returns 
> >>an error.
> >>+ * The data and flags fields of the request are ignored.
> >>+ */
> >>+#define FW_IRM_GET_BROADCAST_CHANNEL    0x0a
> >
> >It's not OHCI dependent.  IEEE 1394a mandates that all IRMCapable nodes 
> >implement the register.
> >
> >It's simply still missing from fw-transaction.c::handle_registers().
> 
> PS:
> Why would userspace want to read the IRM's broadcast_channel?  It seems 
> to me that only the /local node's/ broadcast_channel could be of 
> importance to certain userspace drivers.

Hurm.  You're right.  What we need is code that runs after bus reset
if we are the IRM which correctly updates our own
CHANNELS_AVALIABLE_HI and the BROADCAST_CHANNEL registers on all
(other) nodes.  And then we should have a userspace request that reads
our own BROADCAST_CHANNEL register.  Or is it sufficient to force
applications to open /dev/fw0 in addition to whatever remote device
they actually want to talk with?

Your patch to add support for the BROADCAST_CHANNEL register is a
start, but it doesn't do that bit.  Let me see if I can hack up a
patch...

			-- JF



