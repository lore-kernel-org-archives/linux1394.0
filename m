Message-ID: <4FE46451.4000708@ladisch.de>
Date: Fri, 22 Jun 2012 14:25:53 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: suggestion to change 2 things in libraw1394's isochronous buffer
	handling
References: <20120622144801.47c9866a@darkhorse> <20120622140723.5e7d18db@stein>
In-Reply-To: <20120622140723.5e7d18db@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Igor Kuzmin <parafin@ximea.com>

Stefan Richter wrote:
> On Jun 22 Igor Kuzmin wrote:
>> We're using libraw1394 to handle our Firewire
>> cameras, but we had to patch it to match our needs (see attachment).
>> Only 2 lines are changed: first one enables write access to receive
>> buffer,
>
> This is certainly useful; the libdc1394 folks did such a change to their
> library a while ago.  It triggers an obscure kernel bug though which was
> fixed only recently in kernel 3.5-rc1:
> http://git.kernel.org/?p=linux/kernel/git/torvalds/linux.git;a=commitdiff;h=0b6c4857f7684f6d3f59e0506f62953575346978
>
> The kernel bug only matters if the hardware platform
>   - has got an IOMMU or with "software IOMMU" (DMA bounce buffers)
> /and/
>   - cares not only about the synchronization direction during ongoing DMA
>     but also at the time when the IOMMU mapping or bounce buffer is being
>     created.

Or if the architecture does not have DMA-coherent caches (nowadays, the
only common one is ARM).  When the contents of memory and cache differ,
using the wrong DMA direction will retain the wrong data.

>> second - disables packet alignment (which is implemented
>> somewhat strange) in it.
>> second one actually can save some memory (and library user can always
>> round max packet size himself if it's needed for some reason).
>>
>> -	handle->iso.max_packet_size = round_to_power_of_two(max_packet_size);
>> +	handle->iso.max_packet_size = max_packet_size;
>
> Hmm, I have to think about the implications of this second change.
>
> The rounding up was introduced for an extremely well documented reason:
> http://git.kernel.org/?p=libs/ieee1394/libraw1394.git;a=commitdiff;h=7096501f0d4d40ad4df67e250e66e3db16de2832

The only reasonable reason for rounding to a power of two (instead of
something smaller like the cache line size) is to avoid having packets
that cross a page boundary.  The OHCI driver should handle this
correctly, but I know of no driver or application that would use this,
so it's rather untested.


Regards,
Clemens



