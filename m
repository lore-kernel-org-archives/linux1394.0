Message-ID: <4C0DEC03.5070606@ladisch.de>
Date: Tue, 08 Jun 2010 09:06:43 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: tasklets
References: <tkrat.eef71765e28bd87b@s5r6.in-berlin.de>
	<4C0CD418.10505@ladisch.de> <4C0D5C52.2090209@s5r6.in-berlin.de>
In-Reply-To: <4C0D5C52.2090209@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
> > Quick partial fix: use high-priority tasklets (tasklet_hi_schedule).
> > However, the -rt kernels regularly break them because almost nobody uses
> > them.  (This is why the ALSA MIDI code switched back to normal tasklets.)
> 
> ...
> (OK, I wasn't aware of tasklet_hi_schedule until now.  Maybe something
> can be arranged with the -rt people to unbreak them.

Well, "regularly" actually means twice in several years; they are very
likely to work in the current version.

It's just that these obviously weren't tested at all.  Using them in
the FireWire code would help with that.  :)

> Thus, FireWire tasklets cannot be prioritized over others.  [...]
> Perhaps it is sufficient to convert to a threaded IRQ handler and put
> all of the current firewire tasklets into the IRQ thread context.

Wouldn't (other) tasklets have priority over IRQ threads on standard
kernels?


Regards,
Clemens



