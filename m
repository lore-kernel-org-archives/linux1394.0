Message-ID: <4797F8D9.6050104@redhat.com>
Date: Wed, 23 Jan 2008 21:32:57 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: replace rmb() with smp_rmb() in
	bus_reset_tasklet()
References: <4797AA5D.5000106@redhat.com> <4797C03D.80409@s5r6.in-berlin.de>
	<4797E855.3000708@s5r6.in-berlin.de>
In-Reply-To: <4797E855.3000708@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> PS:
>> rmb() -> smp_rmb() is not right this time.  At this place the barriers
>> ensure ordering in accesses to memory which is
>>   - written by the PCI device and
>>   - read by a CPU.
>>
>> The fw_device.generation and fw_device.node_id however are
>>   - written by a CPU and
>>   - read by a CPU.
>>
>> So, in the former case we have full "hardware parallelism".  In the
>> latter case, we have "hardware parallelism" on SMP systems (with
>> different consequences depending on CPU architecture) and concurrency
>> due to one context possibly preempting the other
> ... on UP and SMP systems.
> 
> Therefore smp_*mb() are typically implemented as mere compiler barrier
> when compiled for UP.
> 
> *mb() however --- and smp_rmb() when compiled for SMP --- include
> hardware barriers on architectures which need them.  x86 PCs don't need
> hardware barriers in addition to compiler barriers, except for older
> Pentium Pro due to chip errata AFAIK.
> 
> Or that's what I read here and there.

Ah, okay. I was wondering exactly what the differences were. I briefly poked
around trying to find some details, and didn't find much right off the bat,
and it was about time to hit the road for home... :)


-- 
Jarod Wilson
jwilson@redhat.com




