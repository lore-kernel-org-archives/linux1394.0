From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso update & documentation
Message-ID: <20021029161646.A23766@morpheus>
References: <20021025233437.A15431@morpheus> <3DBADF52.2040609@ict.tuwien.ac.at> <20021026144542.A16521@morpheus> <3DBBEBA1.6000108@ict.tuwien.ac.at> <20021027154503.A19415@morpheus> <3DBD36DB.4050504@ict.tuwien.ac.at> <20021028094050.A20979@morpheus> <3DBE56CB.7030407@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3DBE56CB.7030407@ict.tuwien.ac.at>; from weihs@ict.tuwien.ac.at on Tue, Oct 29, 2002 at 10:37:15AM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 29 13:18:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: linux1394-devel@lists.sourceforge.net

These are all good ideas.

I would be happy to have raw1394_loop_iterate() only queue/release one
packet. This can be done without additional system calls, as long as
isochronous packets take priority over read() events. i.e.

int raw1394_loop_iterate()
{
	if(iso packets waiting)
		return handle_one_iso_packet();
	else
		read(...);
		// normal read() event processing
}

Then re-entrancy is not an problem, since libraw is just jumping to
the packet handler.

I really want to make sure we can handle thousands of packets per
syscall instead of doing an ioctl() or poll() for each one
individually. This cuts down on CPU usage a lot.

Hmm, actually, I'm not sure this is going to work. In a GUI
application, poll() will probably be called once per
packet/raw1394_loop_iterate() anyway...

I think I will simply say that isochronous packet handlers are
"special", and may not call any libraw functions. Packet handlers can
still communicate errors or start/stop instructions with their return
value.

> Therefore we could add a new function that returns, whether
> raw1394_loop_iterate would block (i.e. there is iso data pending or
> poll reports pending data).

I have already made an addition in the rawiso branch:

raw1394_loop_iterate_timeout(raw194handle_t handle, int timeout);

This is the same as raw1394_loop_iterate, plus it takes a 'timeout'
argument like poll(). You can pass 0 for the timeout to do a
non-blocking check, or -1 to block indefinitely. So if you don't want
to block, just say raw1394_loop_iterate_timeout(handle, 0);

I will think about queueing isochronous activity together with read()
events. Isochronous activity is not really event-based, it's more
yes-or-no - are there packets waiting or not?

I could queue an event when the first packet comes in, and then when
later packets arrive, only append a new event if there are no
isochronous events in the queue. This would prevent the queue from
growing too long.

I'd prefer not to add another file descriptor. Then I'd have to
duplicate all of the setup / port selection logic from raw1394, and it
would require another device node. IMHO that is unnecessary.

Regards,
Dan



