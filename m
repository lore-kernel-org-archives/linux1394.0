Date: Thu, 23 Aug 2007 14:52:27 -0700
From: Andrew Burgess <aab@cichlid.com>
Message-Id: <200708232152.l7NLqRBc028423@cichlid.com>
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: stefanr@s5r6.in-berlin.de

>I can only tell from glancing over the sources; I don't know the
>protocols involved.  Test-mpeg2 does a little bit of asynchronous
>transmission to set everything up.  I'm not sure whether this also
>involves setting up CSRs (ARM = address range mappings) on the local
>node, and hence asynchronous reception.

>The rest, i.e. all of the actual data, is transferred isochronously.
>The kernel driver infrastructure used for this is called rawiso interface.

I just came to the same conclusion (though with less confidence), 
it starts things off with raw1394_set_userdata() with one of the fields
RAW1394_ISO_SPEED_200

>> Didn't work anyway. Locked up after 92MB...
>Locked up with all spin_lock_irqsave/spin_lock_irqrestore made a no-op
>in raw1394.c?

Yes

>Perhaps it is a panic in atomic context rather than a deadlock.

>> I do have all the mutex debug stuff turned on as well as the nmi soft
>> lockup detection turned on. Wouldn't that catch deadlocks?
>I don't know if soft lockup detection catches everything, IOW, if it
>guarantees that you will see the stack trace.  But you do have a text
>console in front during testing, not X11, right?

I've tried both. The last time with no locks I was in X so I'll
try that again in the console. I think I have a laptop with
a serial port so I can try that if the console shows nothing.

>If you don't want to set up a serial console but you do have another PC,
>maybe read up on how to set up a netconsole.
>linux/Documentation/networking/netconsole.txt

The only handy net is wireless so serial is probably my best bet.

>Something similar can even be done via FireWire with the tool Firescope,
>utilizing the feature of OHCI-1394 controllers that they can read and
>write memory independently of the CPU's interrupt handler.
>ftp://ftp.firstfloor.org/pub/ak/firescope/
>Minimal documentation is in the tarball.

I'll make that plan C...

I'll send this mail and then try the console and then the serial console
if that shows nothing.

Thanks again
Andrew




