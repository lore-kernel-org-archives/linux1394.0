From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200703080123.l281N1wa018254@turbo.physics.adelaide.edu.au>
Subject: Re: find out iso channel(s) used by a given node/(device-in-the-node)
	via libraw1394
Date: Thu, 8 Mar 2007 11:53:01 +1030 (CST)
In-Reply-To: <26d2cb010703071627g3cbdcffbx77532d3ac234bb7c@mail.gmail.com>
	from "leon zadorin" at Mar 08, 2007 10:27:57 AM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: leon zadorin <leonleon77@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

> > Having said that, I *think* that video cameras all tend to use channel 63
> > for streaming their data.  Therefore, unless the cameras detect when others
> > are present and then opt for a different iso channel in this case, you will
> > be receiving all camera streams in one iso channel (63).  However, each iso
> 
> Ah, I see... in that case I presume that each of the cameras will
> still contact the resource manager for bandwidth allocation (i.e. many
> cameras transmitting their iso data on the same channel will need to
> ensure that such channel has enough bandwidth for all)?

You are right in that each camera (or at least *something*) should still
contact the IRM to request bus bandwidth.  Note too that bus bandwidth
allocation is not tied to channel numbers - you simply tell the IRM that you
wish to use a certain amount of the total bus bandwidth.  Whether this is
spread across one, two or more channels isn't important.  In other words,
the IRM only cases about the bandwidth being used, not how that bandwidth
might be divided up among the channels.  This is also why, when a device is
finished, it must free the bandwidth and the channels separately - freeing
one cannot cause the other to be automatically freed since there's no
connection between the two in the IRM.

Further to the issue of the use of channel 63, there is a complication I
overlooked yesterday.  The firewire specification states that in any single
iso cycle, a given channel can only transmit once.  Unless the cameras
themselves implemented some kind of interleaving protocol based on
proprietory asynchronous handshaking this isn't going to work - both cameras
will try to send packets in an uncoordinated way, so clashes are going to
happen.

Firewire video cameras are an AV/C device as defined by IEC 61883-1 and the
"AV/C Connection and Compatibility Management Specification" from the
IEEE1394 Trade Association.  This standard provides a CMP (Connection
Management Protocol) which allows (among a whole host of other things) nodes
to request that other nodes send/receive their data on a particular iso
channel.  The standard also says that if no CMP setup has been done the
device should default to transmission/reception on channel 63.

Note that this is just one of many possible CMPs out there for the firewire
bus and devices on it.  Some companies have designed others (eg: Yamaha's
mLAN, the protocol used by RME's Fireface800 audio interface) which have met
with mixed success.

What this means in practice is that if you have a single camera, all you
have to do for capture is to set up a listener on channel 63 and tell the
camera to start streaming - there's no need to mess around with the CMP at
all.  To use two or more cameras the use of CMP is more or less required I
*think*, because you have to tell at least one of the cameras to send on a
channel other than 63.

The CMP operates on top of the basic firewire protocol, so the previous
comments regarding bandwidth and channel allocation apply.  In the case of
the above standard I'm not sure whether that CMP specifies that transmitting
devices (eg: cameras) take care of channel/bandwidth allocations themselves
or if it must be done separately by (presumedly) the CMP instigator
(normally a PC).  I haven't read the standards close enough but I suspect
the former.

Regards
  jonathan



