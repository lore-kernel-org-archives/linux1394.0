Date: Wed, 6 Sep 2006 11:38:51 +0200 (CEST)
From: Bernhard Kaindl <bkaindl@ffii.org>
Subject: ohci1394: steps to implement suspend/resume
In-Reply-To: <44A1AC3D.6080801@s5r6.in-berlin.de>
Message-ID: <Pine.LNX.4.64.0608250010080.29016@jbgna.fhfr.qr>
References: <20060627200745.771284000@localhost>
	<20060627201539.350588000@localhost>
	<44A1AC3D.6080801@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: Bernhard Kaindl <bkaindl@ffii.org>
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

Regarding the tiny save/restore state patch which was sent on the lkml
with the subject "ohci1394: Fix broken suspend/resume in ohci1394",
which didn't actually fix suspend/resume of ohci1394, Stefan
wrote on lkml:

> |  Thanks, this is at least a start. Apart from the code for PPC Macintoshs,
> |  ohci1394 does indeed lack any suspend/resume handling. I don't know
> |  anything about this matter, however the OHCI spec (gratis available,
> |  linked from www.linux1394.org) table A-11 on page 168 says which losses
> |  of configuration result from what power state transitions: Interrupts are
> |  masked when going into D1. IEEE 1394 configuration is lost when going
> |  into D2. PCI configuration is lost when going into D3. Since we don't
> |  handle this yet, a suspend/resume cycle results at least in loss of
> |  FireWire connectivity.
> | 
> |  As you may have guessed, this problem is basically as old as the driver.
> |  Nobody is actively working on it AFAIK. ["it" = the resume problem]
> |  (Except that I dusted off an old notebook and put a fresh Linux distro on
> |  it --- with the plan [to] check power management and hot ejection
> |  handling by ohci1394... later this year...)

I also came across found the OHCI spec page which you mention
while I worked on a project to initialize the OHCI1394 controller
very early during boot. You can find it here:

http://www.mail-archive.com/kgdb-bugreport@lists.sourceforge.net/msg00239.html

For this, I looked thru all the ohci1394 initialisation code and ended up
in trimming down ohci1394.c to the initialisation code only:

http://www.suse.de/~bk/firewire/ohci1394_earlyinit.diff

Reading it may be helpful for people wanting to help to implement
working transitions from D0 to D3 (aka suspend2disk) and back from
D3 to D0 (aka resume from disk), where we need to initialize the
OHCI1394 controller from ground up again because all state is lost
when the machine powers off.

I found reading Documentation/power/pci.txt very helpful. It even
has example code for suspend/resume functions.

I guess handling transfers in progress can be quite complex, but
as a start, the bare hardware needs to be brought on-line again,
and this may be tested without active use of ohci1394 while suspending.
status handling of active users of ohci1394 can then be added on
top of that basic HW initialisation functionality.

What is obvious to me is that a part of the HW-initialiation which
is found in ohci1394_pci_probe() must be moved into special initialsation
function which can then be also called from ohci1394_pci_resume():

        /* Start off with a soft reset, to clear everything to a sane
         * state. */
        ohci_soft_reset(ohci);

        /* Now enable LPS, which we need in order to start accessing
         * most of the registers.  In fact, on some cards (ALI M5251),
         * accessing registers in the SClk domain without LPS enabled
         * will lock up the machine.  Wait 50msec to make sure we have
         * full link enabled.  */
        reg_write(ohci, OHCI1394_HCControlSet, OHCI1394_HCControl_LPS);

        /* Disable and clear interrupts */
        reg_write(ohci, OHCI1394_IntEventClear, 0xffffffff);
        reg_write(ohci, OHCI1394_IntMaskClear, 0xffffffff);

        mdelay(50);

>>>From a PCI perspective, ohci1394_pci_probe then requests the IRQ
and calls ohci_initialize() which only initializes the HW, except
for these lines which mix HW initialisation with data initialisation:

        /* Initialize AR dma */
        initialize_dma_rcv_ctx(&ohci->ar_req_context, 0);
        initialize_dma_rcv_ctx(&ohci->ar_resp_context, 0);

        /* Initialize AT dma */
        initialize_dma_trm_ctx(&ohci->at_req_context);
        initialize_dma_trm_ctx(&ohci->at_resp_context);

        /* Initialize IR Legacy DMA channel mask */
        ohci->ir_legacy_channels = 0;

Here, it becomes interesting, because if the OHCI1394 controller
was actually used for something, it's the DMA contexts, which were
running, will have to be restarted to prevent complete disaster
after resume.

However, the asyncronous transfer contexts may be aborted by
a call to hpsb_bus_reset(ohci->host) which does the following:

   abort_requests(host);
        host->driver->devctl(host, CANCEL_REQUESTS, 0);
            case CANCEL_REQUESTS:
                dma_trm_reset(&ohci->at_req_context);
                dma_trm_reset(&ohci->at_resp_context);

Where dma_trm_reset() resets and releases the context, moves the packets
that were pending in the context to packet_list and frees them.

This happens on every bus request anyway, and this will happen
anyway each time when the controller is re-initialized, so it seems
that the suspend/resume code does not need to worry about asyncronous
transfer contexts, except maybe to delete them.

Using that principle, a supend cycle may look (ideally) just like
a very long bus reset cycle to the higher layers.

But there are other types of contexts as well,
especially ISO transfer requests, which may need more attention:

When I look at functions like ohci_iso_xmit_start() which execute
a stringent procedure in order to start transmit operations, then
it looks like these may will be needed in order to restart ISO
operation after resume, but somebody who knows IEEE1394 better
than me may have a better answer.

Finally, on suspend to D3 and other states, this part from ohci1394_pci_remove()
should likely be run, in order to disable interrupts and say goodbye on the bus,
in addition to saving (or clearing) the DMA contexts:

                /* Clear interrupt registers */
                reg_write(ohci, OHCI1394_IntMaskClear, 0xffffffff);
                reg_write(ohci, OHCI1394_IntEventClear, 0xffffffff);
                reg_write(ohci, OHCI1394_IsoXmitIntMaskClear, 0xffffffff);
                reg_write(ohci, OHCI1394_IsoXmitIntEventClear, 0xffffffff); 
                reg_write(ohci, OHCI1394_IsoRecvIntMaskClear, 0xffffffff);
                reg_write(ohci, OHCI1394_IsoRecvIntEventClear, 0xffffffff);

                /* Disable IRM Contender */
                set_phy_reg(ohci, 4, ~0xc0 & get_phy_reg(ohci, 4));

                /* Clear link control register */
                reg_write(ohci, OHCI1394_LinkControlClear, 0xffffffff);

                /* Let all other nodes know to ignore us */
                ohci_devctl(ohci->host, RESET_BUS, LONG_RESET_NO_FORCE_ROOT);

                /* Soft reset before we start - this disables
                 * interrupts and clears linkEnable and LPS. */
                ohci_soft_reset(ohci); 

I don't know the details of the OHCI1394 DMA contexts, but I wanted to give
a rough sketch of what may be needed and to add some more starting points.
- Stefan may have some more detailed knowledge.

Bernhard



