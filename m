Subject: Re: [PATCH] firewire: fw-ohci: v2 Dynamically allocate buffers for
	DMA descriptors
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <59ad55d30712171441ndcc0d40gcb391f1d98b1962d@mail.gmail.com>
References: <1197868123.4549.16.camel@pisces.mit.edu>
	<59ad55d30712171441ndcc0d40gcb391f1d98b1962d@mail.gmail.com>
Date: Mon, 17 Dec 2007 18:11:24 -0500
Message-Id: <1197933084.27127.49.camel@aries.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 2007-12-17 at 17:41 -0500, Kristian Høgsberg wrote:
> On Dec 17, 2007 12:08 AM, David Moore <dcm@mit.edu> wrote:
> > This is the second version of my patch that replaces a fixed-length
> > buffer for DMA descriptors with a dynamically allocated linked-list of
> > buffers.
> 
> Thanks for looking into this David.  One issue that this doesn't
> address is how do you limit the amount of space user space can
> allocate?  With this, you can easily DoS the system by just queueing
> up an unlimited number of packets.

Yes, that's a valid concern.  Shall we just pick a large number of MB
(16?) and not let the buffer get larger than that?

> One of the things that got out of hand with the old stack was the
> locking.  Introducing more locks is going down that road and I really
> want to keep things simple in juju.  Just use tasklet_disable() when
> you build the programs to lock out the tasklet, and don't do anything
> in the tasklet.

The trouble with that approach is that at_context_queue_packet() is
often called from inside a tasklet.  at_context_queue_packet eventually
calls context_get_descriptors().  Any other ideas?

The rest of your comments below are good suggestions.  I will include
them in the next version.

-David




