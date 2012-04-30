Date: Mon, 30 Apr 2012 10:54:12 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <20120430105412.59db86aa@stein>
In-Reply-To: <4F978FF1.1060609@canonical.com>
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
	<4F847673.6050709@free-h.org> <20120410220811.083f5e34@stein>
	<20120410222509.441742aa@stein> <4F8D8AFC.2060904@free-h.org>
	<20120417221519.3c80385d@stein> <4F8DD20E.1060005@canonical.com>
	<20120417235524.2ab17063@stein> <4F8E8B7E.7010900@free-h.org>
	<4F917B77.9000107@canonical.com> <20120420213847.473d651c@stein>
	<4F936E74.8040102@canonical.com> <4F93E3CF.4050409@ladisch.de>
	<4F978FF1.1060609@canonical.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Ayan George <ayan.george@canonical.com>
Cc: Ming Lei <ming.lei@canonical.com>, linux1394-devel@lists.sf.net, Anael <anael@free-h.org>

On Apr 25 Ayan George wrote:
> On 04/22/2012 06:56 AM, Clemens Ladisch wrote:
> > 
> > It would be possible to make this a quirk for O2-Micro controllers,
> > but with the patch below, it should work with the bus time not
> > being off more than 64 seconds.  If we do not want to pretend that
> > our bus time is real time, we could also drop the get_seconds()
> > entirely.
> > 
> > Please try it out.
> > 
> 
> Hi Clemens,
> 
> I tried your patch and I got the same results I normally do:  The
> firewire drive I connect works if I load the module while the cable is
> connected.  Otherwise, it fails.  I've attached logs of the failure
> and success as well as the exact patch I applied.
> 
> -ayan

[ohci.patch  text/x-patch (926 bytes)]
[...]
> -	seconds = lower_32_bits(get_seconds());
> -	reg_write(ohci, OHCI1394_IsochronousCycleTimer, seconds << 25);
> -	ohci->bus_time = seconds & ~0x3f;
> +	ohci->bus_time =
> +		(lower_32_bits(get_seconds()) & ~0x7f) |
> +		((reg_read(ohci, OHCI1394_IsochronousCycleTimer) >> 25) & 0x40);
[...]

[did-not-work.txt  text/plain (1928 bytes)]
> [  540.200643] firewire_ohci 0000:0c:00.0: PCI INT A disabled
> [  540.200650] firewire_ohci: Removed fw-ohci device.
> [  550.133402] firewire_ohci 0000:0c:00.0: PCI INT A -> GSI 19 (level, low) -> IRQ 19
> [  550.133423] firewire_ohci 0000:0c:00.0: setting latency timer to 64
> [  550.195434] firewire_ohci: Register access failure - please notify linux1394-devel@lists.sf.net
> [  550.195459] firewire_ohci: Added fw-ohci device 0000:0c:00.0, OHCI v1.10, 8 IR + 8 IT contexts, quirks 0x10
> [  550.702976] firewire_core: created device fw0: GUID 02932b01384fc000, S400
> [  601.903644] firewire_core: phy config: card 0, new root=ffc1, gap_count=5
> [  605.543224] firewire_core: phy config: card 0, new root=ffc1, gap_count=5
> [  605.633703] firewire_core: phy config: card 0, new root=ffc1, gap_count=5
> [  608.469563] firewire_core: created device fw1: GUID 0090a9236e69e657, S400, 2 config ROM retries
> [  608.489448] scsi6 : SBP-2 IEEE-1394
> [  608.489608] scsi7 : SBP-2 IEEE-1394
> [  638.649125] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> [  638.649141] firewire_sbp2: fw1.1: orb reply timed out, rcode=0x11
> [  668.810166] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> [  668.810183] firewire_sbp2: fw1.1: orb reply timed out, rcode=0x11
> [  698.971190] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> [  698.971207] firewire_sbp2: fw1.1: orb reply timed out, rcode=0x11
> [  729.132205] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> [  729.132223] firewire_sbp2: fw1.1: orb reply timed out, rcode=0x11
> [  759.293278] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> [  759.293296] firewire_sbp2: fw1.1: orb reply timed out, rcode=0x11
> [  789.454305] firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
> [  789.454314] firewire_sbp2: fw1.0: failed to login to LUN 0000
> [  789.454324] firewire_sbp2: fw1.1: orb reply timed out, rcode=0x11
> [  789.454328] firewire_sbp2: fw1.1: failed to login to LUN 0001

[did-work.txt  text/plain (1787 bytes)]
> [ 1737.453809] firewire_sbp2: released fw1.0, target 6:0:0
> [ 1737.454155] firewire_sbp2: released fw1.1, target 7:0:0
> [ 1741.460731] firewire_ohci 0000:0c:00.0: PCI INT A disabled
> [ 1741.460737] firewire_ohci: Removed fw-ohci device.
> [ 1752.447426] firewire_ohci 0000:0c:00.0: PCI INT A -> GSI 19 (level, low) -> IRQ 19
> [ 1752.447445] firewire_ohci 0000:0c:00.0: setting latency timer to 64
> [ 1752.502230] firewire_ohci: Added fw-ohci device 0000:0c:00.0, OHCI v1.10, 8 IR + 8 IT contexts, quirks 0x10
> [ 1753.001784] firewire_core: created device fw0: GUID 02932b01384fc000, S400
> [ 1753.001801] firewire_core: phy config: card 1, new root=ffc1, gap_count=5
> [ 1753.355098] firewire_core: phy config: card 1, new root=ffc1, gap_count=5
> [ 1756.076309] scsi8 : SBP-2 IEEE-1394
> [ 1756.076575] scsi9 : SBP-2 IEEE-1394
> [ 1756.076672] firewire_core: created device fw1: GUID 0090a9236e69e657, S400, 1 config ROM retries
> [ 1756.710993] firewire_sbp2: fw1.0: logged in to LUN 0000 (0 retries)
> [ 1756.728279] scsi 8:0:0:0: Direct-Access     WD       My Book          1028 PQ: 0 ANSI: 4
> [ 1756.728626] sd 8:0:0:0: Attached scsi generic sg2 type 0
> [ 1756.734821] sd 8:0:0:0: [sdb] 2930277168 512-byte logical blocks: (1.50 TB/1.36 TiB)
[...]

The failure mode in "did-not-work.txt" leaves me puzzled.

  - The "Register access failure" probably comes from the CycleTimer read
    access.
  - Three versus two bus resets ("phy config...") may be insignificant, as
    is "2 config ROM retries" versus 1.
  - Self ID reception DMA and interrupts work.
    Asynchronous request transmit DMA and interrupts work.
    Asynchronous response receive DMA and interrupts work.
  - But either physical response DMA or asynchronous request receive DMA/
    interrupts or both don't work.

However, I can't see a connection between isochronous cycle timer and
the physical response unit or the asynchronous request receive unit.
Well, anything weird may be possible in case of a hardware bug.

I suppose the problem that an external device must already be connected at
boot/ at controller initialization in order to fully work with the device
does not exist under Windows.  Ayan, do you have a Windows installation
which you could use to check that?

If Windows does not have that problem, either O2Micro had Microsoft
implement a specific workaround (unlikely) or different behavior of the
Windows stack (there are even two different 1394 stacks from MS)
incidentally causes the controller to work there.

I believe somebody mentioned that one other OS does not enable cycle start
transmission if not necessary.  I don't remember who, and which OS.  "Not
necessary" would for example be as long as there are less than two
isochronous capable nodes on the bus.  Such an optimization for
asynchronous bandwidth may have the potential to get the O2Micro
controller to behave too, given that the cycle timer is somehow involved.
-- 
Stefan Richter
-=====-===-- -=-- ===--
http://arcgraph.de/sr/

