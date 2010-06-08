Message-ID: <4C0DF0D2.5030702@s5r6.in-berlin.de>
Date: Tue, 08 Jun 2010 09:27:14 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: tasklets
References: <tkrat.eef71765e28bd87b@s5r6.in-berlin.de>
	<4C0CD418.10505@ladisch.de> <4C0D5C52.2090209@s5r6.in-berlin.de>
	<4C0DEC03.5070606@ladisch.de>
In-Reply-To: <4C0DEC03.5070606@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> Perhaps it is sufficient to convert to a threaded IRQ handler and put
>> all of the current firewire tasklets into the IRQ thread context.
> 
> Wouldn't (other) tasklets have priority over IRQ threads on standard
> kernels?

I think yes, which is one of the things that has been worrying me since
I began thinking about how threaded IRQs could be applied to
drivers/firewire.  (The other one is whether it works to lump all the
firewire tasklets into the same single scheduling context.)

OTOH one of the rt people demonstrated a networking driver with threaded
IRQs without apparent downside to throughput.  OK, thinks are different
WRT drivers/firewire:
  - Its isochronous I/O is concerned with bound latency and low latency,
    not throughput.
  - Its async I/O (fw-sbp2, fw-net) is concerned with getting tlables
    recycled as fast as they are consumed.  (And with throughput.)
-- 
Stefan Richter
-=====-==-=- -==- -=---
http://arcgraph.de/sr/



