Message-ID: <53C66BFC.4010500@ladisch.de>
Date: Wed, 16 Jul 2014 14:11:40 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Isochronous streaming with VT6315 OHCI
References: <20140123154321.GA1557@trinnov.com>
	<20140123233205.628240b5@stein>	<20140127100932.GB1557@trinnov.com>
	<20140615011758.2817384f@kant> <20140715185351.GA28484@trinnov.com>
In-Reply-To: <20140715185351.GA28484@trinnov.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Remy Bruno <remy-fw@remy.trinnov.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Remy Bruno wrote:
> At 96kHz, the first stream starts fine, but the second one has many
> cycle drops (the VT6315 apparently often takes 2 cycles to send a data
> packet).

My VT6308 behaves differently when I try to overload it (it just drops
packets on the floor and pretends they were sent just fine), but reading
memory works differently on PCI and PCI-E.

> - the drops occur more or less in the middle of an IRQ period (typically
>   on the 10th or 13th cycle of a period when I use IRQ periods of 20),
>   so this does not seem to be a kind of kernel-going-past-the
>   -last-packet problem.

How many periods are you using?

What happens with a period length of, say, 200 frames?

> - cherry on the cake: the drops stop completely if one of the CPU cores
>   (I'm using an Intel i3-3220T with 2 hyperthreaded cores) is 100%
>   loaded!

Strange.  I have seen large differences in asynchronous throughput (due
to smaller interrupt wakeup latencies), but isochronous transfers should
not be affected by CPU latencies as long as the queue does not underrun.

The only difference I see is that a CPU going to sleep will flush its
caches, but this should reduce the latencies when the controller is
reading that data from RAM, so the effect should be the exact opposite.


Regards,
Clemens



