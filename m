Message-ID: <4C0D5C52.2090209@s5r6.in-berlin.de>
Date: Mon, 07 Jun 2010 22:53:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: tasklets (was Re: low latency abilities of the firewire drivers;
	where to use GFP_NOIO allocations?)
References: <tkrat.eef71765e28bd87b@s5r6.in-berlin.de>
	<4C0CD418.10505@ladisch.de>
In-Reply-To: <4C0CD418.10505@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> conversations on ffado-user and #ffado reminded me that we still need to
>>
>>  a) migrate isochronous I/O away from tasklets,
> 
> Can we measure the delay?
> 
> Quick partial fix: use high-priority tasklets (tasklet_hi_schedule).
> However, the -rt kernels regularly break them because almost nobody uses
> them.  (This is why the ALSA MIDI code switched back to normal tasklets.)

I suppose the delay is normally negligible.  The issue is more that
there is only a global shared context in which tasklets are scheduled
(soft IRQ context on mainline kernels, one of the tasklet threads on -rt
kernels).  Thus, FireWire tasklets cannot be prioritized over others.
(OK, I wasn't aware of tasklet_hi_schedule until now.  Maybe something
can be arranged with the -rt people to unbreak them.  Or these guys come
up with an even better idea if we approach them.)

Perhaps it is sufficient to convert to a threaded IRQ handler and put
all of the current firewire tasklets into the IRQ thread context.
-- 
Stefan Richter
-=====-==-=- -==- --===
http://arcgraph.de/sr/



