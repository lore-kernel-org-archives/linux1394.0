Date: Thu, 14 Feb 2013 17:16:32 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: SBP target and performance
Message-ID: <20130214171632.4f7c1f47@stein>
In-Reply-To: <511CE51B.6090000@bootc.net>
References: <511CE51B.6090000@bootc.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris Boot <bootc@bootc.net>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 14 Chris Boot wrote:
> I have an Apple Xserve (2009) with 
> its built-in FW800 adapter (TI XIO2213A/B/XIO2221), and a PCI-e FW800 
> adapter (LSI FW643e). I am using libvirt to pass-through the FW adapters 
> to a KVM virtual machine, one adapter per virtual machine. The host and 
> both VMs are using kernel 3.7.7 at the moment.
> 
> I am getting at most 30MB/s raw 'dd' performance, both read and write. 
> The initiator is showing 2-3% CPU load total. On the target, things are 
> different; 'top' shows about 4% CPU used between both virtual CPUs, but 
> load is a steady 0.95-1.05. On the host system, the target VM uses 100% 
> of one of the cores it is sitting on.
> 
> The target is showing ~9.6K irq/sec, ~12.5K context switches/sec. The 
> interrupts are mostly (60%) firewire_ohci, and about 35% rescheduling 
> interrupts. 'perf top' shows a lot of time spent in firewire_ohci's 
> irq_handler() and the kernel's native_apic_mem_write().
> 
> Does anyone have any tips on where to look next, or how I can reduce the 
> number of interrupts the target generates / has to process?

Are you sure it is the number of interrupts, and not the way how the
interrupts are processed, that limit SBP target throughput?

I am too lazy to look just now:  Is your block agent still based on the
fw_run_transaction API?  If yes, then I could imagine that the major
bottleneck is actually that the OHCI's request-transmit DMA isn't
continually fed with requests.  To keep the OHCI busy, using the
fw_send_request API directly instead of the fw_run_transaction wrapper
would surely be required.

Otherwise, regarding involving fewer IRQs in all this:

Currently the firewire-core--firewire-ohci stack involves one "request
transmitted" interrupt event and one "response received" interrupt event
for each outbound transaction.  (Of course, an SBP target deals with far
more outbound transactions than inbound transactions, contrary to an SBP
initiator.)

OHCI-1394 also offers the option to send requests without interrupt, or to
get an interrupt only if request transmission resulted in neither
ack_complete nor ack_pending.  This option can be controlled separately
for each packet.  But currently we always use interrupt-per-packet because
this obviously simplifies lifetime management of the resources related to
the request subaction.

With respect to response reception, OHCI-1394 offers two independent
interrupt sources which can be used in any combination:
  - Per-packet interrupt:  Can be generally on or generally off.
  - Per-descriptor interrupt:  Can be on or off per descriptor; if on,
    generates an interrupt when the descriptor was completed.
Currently we enable per-packet interrupts and disable per-descriptor
interrupts.

On a driver stack on which other applications besides SBP target may run,
it would be difficult to do it any other way than the current
interrupt-per-{request,response}-packet.  Especially response reception
without per-packet IRQ would probably be impossible to integrate.  There
*may* be ways to integrate a request transmission mode without or with
conditional IRQ.

However, before you start to think about that, consider what the IRQ
handler "top half" actually does:  It merely MMIO-reads and -writes the
OHCI's interrupt event register and schedules a DMA context tasklet for
execution.  The DMA context tasklet then does the real CPU and memory
bus intensive work.  The total amount of work that needs to be done in the
tasklets depends little or not at all from the interrupts : packets ratio
AFAICS.

So again, first check whether SBP throughput isn't actually limited by
transaction handling latency rather than transaction handling throughput.

Next thing to look into would of course be whether there is memory copying
going on which could be avoided.

Only after these two considerations it is worth looking at the DMA IRQ
regime.
-- 
Stefan Richter
-=====-===-= --=- -===-
http://arcgraph.de/sr/



