Date: Thu, 24 May 2012 08:36:41 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: cycle64Seconds IRQ (was Re: firewire_ohci : Register access failure
	- please notify linux1394-devel@lists.sf.net)
Message-ID: <20120524083641.5b6e9506@stein>
In-Reply-To: <4FA3780D.9090305@ladisch.de>
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
	<4F847673.6050709@free-h.org> <20120410220811.083f5e34@stein>
	<20120410222509.441742aa@stein> <4F8D8AFC.2060904@free-h.org>
	<20120417221519.3c80385d@stein> <4F8DD20E.1060005@canonical.com>
	<20120417235524.2ab17063@stein> <4F8E8B7E.7010900@free-h.org>
	<4F917B77.9000107@canonical.com> <20120420213847.473d651c@stein>
	<4F936E74.8040102@canonical.com> <4F93E3CF.4050409@ladisch.de>
	<4F978FF1.1060609@canonical.com> <20120430105412.59db86aa@stein>
	<4F9E9AF2.9080703@ladisch.de>
	<4fa1ffcd.zjOmnJ/ux7HuTqoX%ayan.george@canonical.com>
	<4FA3780D.9090305@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Ayan George <ayan.george@canonical.com>, linux1394-devel@lists.sf.net, ming.lei@canonical.com, anael@free-h.org

On May 04 Clemens Ladisch wrote:
> Ayan George wrote:
> > [  723.613890] firewire_ohci 0000:0c:00.0: setting latency timer to 64
> > [  737.114648] firewire_ohci 0000:0c:00.0: SClk is off, cannot write register 0x0f0
> 
> Apparently, the controller just doesn't allow cycle timer accesses at
> this point in the initialization.  Okay, then let's try instead to delay
> the bus time initialization until it's actually needed:

Even though his did not help with the O2Micro controller problem, it seems
a generally useful change to me.  Why burn CPU in interrupt context for
1 or 3 IsochronousCycleTimer accesses every minute if it just needed for
the Bus_Time CSR which is virtually never used.  Do you agree and could
resend it as proper patch?

> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -191,6 +191,7 @@ struct fw_ohci {
>  	unsigned quirks;
>  	unsigned int pri_req_max;
>  	u32 bus_time;
> +	bool bus_time_running;
>  	bool is_root;
>  	bool csr_state_setclear_abdicate;
>  	int n_ir;
> @@ -1741,6 +1742,13 @@ static u32 update_bus_time(struct fw_ohci *ohci)
>  {
>  	u32 cycle_time_seconds = get_cycle_time(ohci) >> 25;
> 
> +	if (unlikely(!ohci->bus_time_running)) {
> +		reg_write(ohci, OHCI1394_IntMaskSet, OHCI1394_cycle64Seconds);
> +		ohci->bus_time = (lower_32_bits(get_seconds()) & ~0x7f) |
> +		                 (cycle_time_seconds & 0x40);
> +		ohci->bus_time_running = true;
> +	}
> +
>  	if ((ohci->bus_time & 0x40) != (cycle_time_seconds & 0x40))
>  		ohci->bus_time += 0x40;
> 
> @@ -2261,7 +2269,7 @@ static int ohci_enable(struct fw_card *card,
>  {
>  	struct fw_ohci *ohci = fw_ohci(card);
>  	struct pci_dev *dev = to_pci_dev(card->device);
> -	u32 lps, seconds, version, irqs;
> +	u32 lps, version, irqs;
>  	int i, ret;
> 
>  	if (software_reset(ohci)) {
> @@ -2320,9 +2328,7 @@ static int ohci_enable(struct fw_card *card,
>  		  (OHCI1394_MAX_PHYS_RESP_RETRIES << 8) |
>  		  (200 << 16));
> 
> -	seconds = lower_32_bits(get_seconds());
> -	reg_write(ohci, OHCI1394_IsochronousCycleTimer, seconds << 25);
> -	ohci->bus_time = seconds & ~0x3f;
> +	ohci->bus_time_running = false;
> 
>  	version = reg_read(ohci, OHCI1394_Version) & 0x00ff00ff;
>  	if (version >= OHCI_VERSION_1_1) {
> @@ -2420,7 +2426,6 @@ static int ohci_enable(struct fw_card *card,
>  		OHCI1394_postedWriteErr |
>  		OHCI1394_selfIDComplete |
>  		OHCI1394_regAccessFail |
> -		OHCI1394_cycle64Seconds |
>  		OHCI1394_cycleInconsistent |
>  		OHCI1394_unrecoverableError |
>  		OHCI1394_cycleTooLong |
> @@ -2709,7 +2714,8 @@ static void ohci_write_csr(struct fw_card *card, int csr_offset, u32 value)
> 
>  	case CSR_BUS_TIME:
>  		spin_lock_irqsave(&ohci->lock, flags);
> -		ohci->bus_time = (ohci->bus_time & 0x7f) | (value & ~0x7f);
> +		ohci->bus_time = (update_bus_time(ohci) & 0x40) |
> +		                 (value & ~0x7f);
>  		spin_unlock_irqrestore(&ohci->lock, flags);
>  		break;
> 

-- 
Stefan Richter
-=====-===-- -=-= ==---
http://arcgraph.de/sr/

