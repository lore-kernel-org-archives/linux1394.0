Message-ID: <45F9496C.4030800@s5r6.in-berlin.de>
Date: Thu, 15 Mar 2007 14:26:04 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: video1394 timestamp problem
References: <20070315101452.GA13594@ingate.macqel.be>
	<45F926BB.5030109@joow.be>
In-Reply-To: <45F926BB.5030109@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>

Pieter Palmers wrote:
> Philippe De Muyter wrote:
[...]
>> I record some frames and compare the time displayed in the image and
>> the timestamp given by libdc1394/video1394.
>> 
>> I have observed time differences ranging from -150 msec to +150 msec.
>> 
>> I expected of course to have a more-or-less constant time difference, not
>> such a variable difference.
> You assume that the stuff you write to the screen is displayed 
> immediately, which is not the case. The lower bound on the screen update 
> delay is the refresh rate of the monitor, but internal console/X 
> buffering will probably introduce extra delays.

This display routine should probably an in-kernel timer routine or, if
implemented in userspace, at least be scheduled with "realtime priority"
(whatever its guarantees are) on a kernel patched and configured for low
latency and "realtime preemption" (whatever guarantees that brings, if
any). And the display routine has to have a rather direct access to the
framebuffer. X11 with its interprocess communication is certainly not
the way to go if these delay variations are not tolerable. Anyway, my
uneducated opinion is that scheduling is the issue to look at, not a
priori which kinds of buffers are involved.

[...]
> I think you need to rethink your test setup, but I don't have an 
> alternative.

Perhaps an auxiliary display instead of the main display or a flashing
LED besides the main display could help to allow software more direct
access to the synchronization display.

Once that side of the issue has been improved, the recording side
(video1394) could be looked at again. It can only record the time just
when it is handling a buffer event. AFAIU it does so in the bottom half
of the interrupt handler, i.e. with another tiny scheduling latency
(much much lower than the total observed latencies). But I don't know
how video1394's scheme to get events is. And that's after latencies
caused by hardware, e.g. shared PCI access... But don't get me wrong.
The clock display is the most important thing to investigate.
-- 
Stefan Richter
-=====-=-=== --== -====
http://arcgraph.de/sr/



