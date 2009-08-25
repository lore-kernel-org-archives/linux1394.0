Message-ID: <4A942897.3020502@s5r6.in-berlin.de>
Date: Tue, 25 Aug 2009 20:08:23 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Ricoh R5C832, any known problems with new stack?
References: <4A7C34A6.3030306@s5r6.in-berlin.de>
	<4A7CB515.9080802@s5r6.in-berlin.de> <4A9405B2.5030606@cam.ac.uk>
	<4A9411A4.7070100@s5r6.in-berlin.de>
	<4A941500.7020209@cam.ac.uk> <4A94190D.7030006@cam.ac.uk>
	<Prayer.1.3.1.0908251806050.31621@hermes-2.csi.cam.ac.uk>
In-Reply-To: <Prayer.1.3.1.0908251806050.31621@hermes-2.csi.cam.ac.uk>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "J.I. Cameron" <jic23@cam.ac.uk>
Cc: linux1394-devel@lists.sourceforge.net

J.I. Cameron wrote:
>> Jonathan Cameron wrote:
>>> Getting lots of
>>>
>>> firewire_ohci: IRQ 00000080 IR event
>>>
>>> whilst it is trying to get frames.
>>>
>>> Nothing else in there after an initial burst on connection.

Please clarify, do you mean there are lots of various events initially, 
then a continuous series of IR events?  Or do the IR events stop early 
and nothing happens anymore?

>>> What should this look like?

The IR events should continue while the camera streams.  Besides that, 
there should be a few cycle64Seconds events (incidentally every 64 seconds).

BTW, is it an OHCI 1.1 or OHCI 1.0 chip?  That's shown in the kernel log 
when firewire-ohci initializes the controller.

> Just got an oops.
> [ 574.087656] BUG: unable to handle kernel NULL pointer dereference at (null)
...
> [ 574.087781] Call Trace:
> [ 574.087784]  [<f8153d74>] ? fw_iso_context_destroy+0x7/0x8 [firewire_core]
> [ 574.087797] [<f8155467>] ? fw_device_op_release+0x45/0xc9 [firewire_core]
...
> This was on unplugging the firewire cable during a capture.
> May be completely unrelated though

This is very probably unrelated.  Perhaps it was fixed by one of the 
updates in 2.6.31, perhaps not.  I'll try to reproduce it.
-- 
Stefan Richter
-=====-==--= =--- ==--=
http://arcgraph.de/sr/



