Date: Sun, 24 Jan 2010 14:17:48 +0100
From: =?ISO-8859-15?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
In-Reply-To: <4B56C59A.9090902@ladisch.de>
Message-ID: <alpine.DEB.1.10.1001241314270.11880@org-pc51.fy.chalmers.se>
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
	<4B3BE2B7.5030301@s5r6.in-berlin.de>
	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B541DE6.7070004@ladisch.de>
	<4B546B9E.5010509@s5r6.in-berlin.de> <4B56C59A.9090902@ladisch.de>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="276953968-781093211-1264335456=:11880"
Content-ID: <alpine.DEB.1.10.1001241317510.11880@org-pc51.fy.chalmers.se>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

--276953968-781093211-1264335456=:11880
Content-Type: text/plain; charset="ISO-8859-15"; format=flowed
Content-Transfer-Encoding: 8bit
Content-ID: <alpine.DEB.1.10.1001241317511.11880@org-pc51.fy.chalmers.se>


I've tested the patch on a PC-card adapter with the also broken NEC chip:

02:00.0 FireWire (IEEE 1394) [0c00]: NEC Corporation uPD72874 IEEE1394
OHCI 1.1 3-port PHY-Link Ctrlr [1033:00f2] (rev 01)

During half-a-day of test, no backwards measurements were found. (They 
were plenty without the patch.)  Here are some statistics:

VIA (VT6306)

total   18122549281
1 iter  17983633252
2 iters   138404235
3 iters      511793
4 iters           1
>4 iters          0

0.75 % makes more than one iteration

NEC (uPD72874)

total   12110071638
1 iter  12081203073
2 iters    28868533
3 iters          32
4 iters           0
>4 iters          0

0.24 % makes more than one iteration

For both, the counts for many iterations drops faster than exponentially, 
just reflecting that the detectable errors are not random --- they mostly 
occur when the subcycles wrap.  If one wants, putting a loop limiter to 10 
iterations should thus not slip any valid observation while perhaps 
feeling safer, e.g. in the presence of some badly/strangely connected 
bus completely confusing the chip...?

On no chip tested (these two and some Agere Systems FW323) I've seen a 
faster response to the reg_read(ohci, OHCI1394_IsochronousCycleTimer) than 
14-15 subcycles, i.e. ~600 ns.  By putting two ndelay(42) inbetween the 
three reg_read, we should be safe against the reads even being faster than 
the subcycle granularity and not get caught by the checks diff01 <= 0 || 
diff12 <= 0  .  42 ns being > 1/24 MHz, and << 600 ns

To better cover for (utopian) cases where the reads are fast, one could 
replace

   diff01 / diff12 >= 2 || diff12 / diff01 >= 2

by

   diff01 / (diff12+1) >= 2 || diff12 / (diff01+1) >= 2

or

   diff01 / diff12 > 2 || diff12 / diff01 > 2

as they right now would redo the sampling in cases where one difference is 
1 and the other is 2.  My gut feeling would be to use the first approach, 
even with +2.  For the current differences of about 15 the effect is 
small.

Cheers,
Håkan



On Wed, 20 Jan 2010, Clemens Ladisch wrote:

> Stefan Richter wrote:
>> [...] But _if_ a kernel driver for audio streaming needs this feature
>> too (does it?),
>
> I'll need just the cycle number.
>
>> Would be good if it can be implemented within the execution context of
>> the read-cylce-timer ioctl like Håkan suggested, rather than in an extra
>> timer context like I mentioned.
>
> The patch below is loosely based on Håkan's idea.  It's a hardware-
> specific workaround, so I've put it into ohci.c.  With it, all errors
> appear to get caught.
>
> When testing on my VT6308, 0.450 % of all get_bus_time calls execute the
> loop more than once.
>
> What other controllers have cycle counter problems?
>
>> Though how much execution time would it take, and how much is
>> acceptable for spending it within this ioctl?
>
> The execution time is dominated by the PCI reads.  On my machine, the
> three reads take about four microseconds, the do_gettimeofday() call
> and syscall overhead about one fourth microsecond.
>
>> [BTW, another approach would be to tell people to use controllers that
>> actually work.  But apparently this class of hardware bugs is far too
>> widespread for this approach to be feasible.]
>
> VIA controllers are commonly used on motherboards.
>
>
> -- 
> Best regards,
> Clemens
>
>
> firewire: ohci: work around cycle timer bugs on VIA controllers
>
> VIA controllers sometimes return an inconsistent value when reading the
> isochronous cycle timer register.  To work around this, read the
> register multiple times and add consistency checks.
>
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
>
> --- linux-2.6/drivers/firewire/ohci.c
> +++ linux-2.6/drivers/firewire/ohci.c
> @@ -192,6 +192,7 @@ struct fw_ohci {
> 	bool use_dualbuffer;
> 	bool old_uninorth;
> 	bool bus_reset_packet_quirk;
> +	bool iso_cycle_timer_quirk;
>
> 	/*
> 	 * Spinlock for accessing fw_ohci data.  Never call out of
> @@ -1794,14 +1795,57 @@ static int ohci_enable_phys_dma(struct f
> #endif /* CONFIG_FIREWIRE_OHCI_REMOTE_DMA */
> }
>
> +static inline u32 cycle_timer_ticks(u32 cycle_timer)
> +{
> +	u32 ticks;
> +
> +	ticks = cycle_timer & 0xfff;
> +	ticks += 3072 * ((cycle_timer >> 12) & 0x1fff);
> +	ticks += (3072 * 8000) * (cycle_timer >> 25);
> +	return ticks;
> +}
> +
> static u64 ohci_get_bus_time(struct fw_card *card)
> {
> 	struct fw_ohci *ohci = fw_ohci(card);
> -	u32 cycle_time;
> +	u32 c0, c1, c2;
> +	u32 t0, t1, t2;
> +	s32 diff01, diff12;
> 	u64 bus_time;
>
> -	cycle_time = reg_read(ohci, OHCI1394_IsochronousCycleTimer);
> -	bus_time = ((u64)atomic_read(&ohci->bus_seconds) << 32) | cycle_time;
> +	if (!ohci->iso_cycle_timer_quirk) {
> +		c2 = reg_read(ohci, OHCI1394_IsochronousCycleTimer);
> +	} else {
> +		/*
> +		 * VIA controllers have two bugs when updating the iso cycle
> +		 * timer register:
> +		 * 1) When the lowest six bits are wrapping around to zero,
> +		 *    a read that happens at the same time will return garbage
> +		 *    in the lowest ten bits.
> +		 * 2) When the cycleOffset field wraps around to zero, the
> +		 *    cycleCount field is not incremented for about 60 ns.
> +		 *
> +		 * To catch these, we read the register three times and ensure
> +		 * that the difference between each two consecutive reads is
> +		 * approximately the same, i.e., less than twice the other.
> +		 * Furthermore, any negative difference indicates an error.
> +		 * (A PCI read should take at least 20 ticks of the 24.576 MHz
> +		 * timer to execute, so we have enough precision to compute the
> +		 * ratio of the differences.)
> +		 */
> +		do {
> +			c0 = reg_read(ohci, OHCI1394_IsochronousCycleTimer);
> +			c1 = reg_read(ohci, OHCI1394_IsochronousCycleTimer);
> +			c2 = reg_read(ohci, OHCI1394_IsochronousCycleTimer);
> +			t0 = cycle_timer_ticks(c0);
> +			t1 = cycle_timer_ticks(c1);
> +			t2 = cycle_timer_ticks(c2);
> +			diff01 = t1 - t0;
> +			diff12 = t2 - t1;
> +		} while (diff01 <= 0 || diff12 <= 0 ||
> +			 diff01 / diff12 >= 2 || diff12 / diff01 >= 2);
> +	}
> +	bus_time = ((u64)atomic_read(&ohci->bus_seconds) << 32) | c2;
>
> 	return bus_time;
> }
> @@ -2498,6 +2542,8 @@ static int __devinit pci_probe(struct pc
> #endif
> 	ohci->bus_reset_packet_quirk = dev->vendor == PCI_VENDOR_ID_TI;
>
> +	ohci->iso_cycle_timer_quirk = dev->vendor == PCI_VENDOR_ID_VIA;
> +
> 	ar_context_init(&ohci->ar_request_ctx, ohci,
> 			OHCI1394_AsReqRcvContextControlSet);
>
>
--276953968-781093211-1264335456=:11880--



