Date: Wed, 20 Apr 2011 01:52:33 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Firewire hard disk offlines unexpectedly
Message-ID: <20110420015233.7f0b3991@stein>
In-Reply-To: <201104200053.43116.TLingk@gmx.de>
References: <4DAD9B33.5030201@vdsvossk.de> <201104200053.43116.TLingk@gmx.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Thorsten Lingk <TLingk@gmx.de>
Cc: linux1394-devel@lists.sourceforge.net

On Apr 20 Thorsten Lingk wrote:
> Well, I removed the firewire card from the PC and had a look at it. There are 
> three chips of major importance on it:
> 
> XIO2000: A PCIe to PCI brigde chip
> TSB82AA2: A fw800 ohci linklayer controler with PCI interface
> TSB81BA3: fw800 physical layer chip
> 
> All chips seem to be by TI.
> 
> To verify your theory, I reinstalled the controller and booted OpenSuse 11.0 
> and started the readout test and let it run for some minutes. I did not 
> encounter any problem at all. Not even a single suspicious entry in the kernel 
> log.

Good, thank you for testing this.

> I think this indicates, that the hardware itself is not broken/buggy. 
> Otherwise, I would expect problems on Opensuse 11.0 as well.

The hardware is buggy, but either the bugs are not affecting your
card--disk combination or Opensuse 11.0 deals better with it.  From the
nature of the hardware bugs and from the new log you gathered, I tend to
think it is the former.

> One thing for completeness: My OpenSuse 11.0 installation is x86 architecture, 
> while OpenSuse 11.4 is x86_64.
> 
> Are the TSB81BA3 bugs confirmed by TI? In the past I realized that firewire 
> problems are often related to cables of minor quality and/or bad PCB layout 
> that could often be found on cheap controllers.

There is an errata sheet at
http://focus.ti.com/docs/prod/folders/print/tsb81ba3.html .

[...]
> > Could you run another test with even more debug logging:
[...]
> I have uploaded the log to
> 
> https://bugzilla.novell.com/attachment.cgi?id=425755
> 
> (The file is about 10Mb, so I zipped it.)

Thanks.  I'm including the top part and tail part of it here:

Apr 19 23:21:32 linux-lpy0 kernel: [  112.067081] firewire_ohci 0000:05:02.0: PCI INT A disabled
Apr 19 23:21:32 linux-lpy0 kernel: [  112.067085] firewire_ohci: Removed fw-ohci device.
Apr 19 23:21:32 linux-lpy0 kernel: [  112.071060] firewire_ohci 0000:01:0c.0: PCI INT A disabled
Apr 19 23:21:32 linux-lpy0 kernel: [  112.071065] firewire_ohci: Removed fw-ohci device.
Apr 19 23:22:13 linux-lpy0 kernel: [  153.027048] firewire_ohci 0000:01:0c.0: PCI INT A -> Link[APC4] -> GSI 19 (level, low) -> IRQ 19
Apr 19 23:22:13 linux-lpy0 kernel: [  153.082054] firewire_ohci: Added fw-ohci device 0000:01:0c.0, OHCI v1.0, 4 IR + 8 IT contexts, quirks 0x11
Apr 19 23:22:13 linux-lpy0 kernel: [  153.082130] firewire_ohci: IRQ 00020010 AR_req busReset
Apr 19 23:22:13 linux-lpy0 kernel: [  153.082136] firewire_ohci: IRQ 00020000 busReset
Apr 19 23:22:13 linux-lpy0 kernel: [  153.082140] firewire_ohci: AR evt_bus_reset, generation 1
Apr 19 23:22:13 linux-lpy0 kernel: [  153.082143] firewire_ohci: IRQ 00030000 selfID busReset
Apr 19 23:22:13 linux-lpy0 kernel: [  153.082149] firewire_ohci: IRQ 00020000 busReset
Apr 19 23:22:13 linux-lpy0 kernel: [  153.082158] firewire_ohci: 1 selfIDs, generation 1, local node ID ffc0
Apr 19 23:22:13 linux-lpy0 kernel: [  153.082161] firewire_ohci: selfID 0: 807f8952, phy 0 [--.] S400 gc=63 +15W Lci
Apr 19 23:22:13 linux-lpy0 kernel: [  153.083407] firewire_ohci 0000:05:02.0: PCI INT A -> Link[APC2] -> GSI 17 (level, low) -> IRQ 17
Apr 19 23:22:13 linux-lpy0 kernel: [  153.134084] firewire_ohci: Added fw-ohci device 0000:05:02.0, OHCI v1.10, 4 IR + 8 IT contexts, quirks 0x2
Apr 19 23:22:13 linux-lpy0 kernel: [  153.134092] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:22:13 linux-lpy0 kernel: [  153.134099] firewire_ohci: AT ack_complete, phy config packet, 00450000
Apr 19 23:22:13 linux-lpy0 kernel: [  153.134112] firewire_ohci: IRQ 00020000 busReset
Apr 19 23:22:13 linux-lpy0 kernel: [  153.134121] firewire_ohci: IRQ 00030010 selfID AR_req busReset
Apr 19 23:22:13 linux-lpy0 kernel: [  153.134129] firewire_ohci: IRQ 00020000 busReset
Apr 19 23:22:13 linux-lpy0 kernel: [  153.134137] firewire_ohci: IRQ 00020000 busReset
Apr 19 23:22:13 linux-lpy0 kernel: [  153.134144] firewire_ohci: IRQ 00020000 busReset
Apr 19 23:22:13 linux-lpy0 kernel: [  153.134158] firewire_ohci: 2 selfIDs, generation 1, local node ID ffc1
Apr 19 23:22:13 linux-lpy0 kernel: [  153.134161] firewire_ohci: selfID 0: 8045c464, phy 0 [-p-] beta gc=5 -3W L
Apr 19 23:22:13 linux-lpy0 kernel: [  153.134164] firewire_ohci: selfID 0: 8145cc76, phy 1 [-c-] beta gc=5 -3W Lci
Apr 19 23:22:13 linux-lpy0 kernel: [  153.134172] firewire_ohci: AR evt_bus_reset, generation 1
Apr 19 23:22:13 linux-lpy0 kernel: [  153.583122] firewire_core: created device fw0: GUID xxxxxxxxxxxxxxxx, S400
Apr 19 23:22:13 linux-lpy0 kernel: [  153.635133] firewire_core: created device fw1: GUID xxxxxxxxxxxxxxxx, S800

OK, so you have actually two FireWire controllers, the 1394b S800 one
and a 1394a S400 one.

Apr 19 23:22:13 linux-lpy0 kernel: [  153.635244] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:22:13 linux-lpy0 kernel: [  153.635253] firewire_ohci: AT spd 0 tl 1a, ffc1 -> ffc0, ack_busy_X, QR req, fffff0000400
Apr 19 23:22:16 linux-lpy0 kernel: [  156.640130] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:22:16 linux-lpy0 kernel: [  156.640139] firewire_ohci: AT spd 0 tl 1d, ffc1 -> ffc0, ack_busy_X, QR req, fffff0000400
Apr 19 23:22:19 linux-lpy0 kernel: [  159.648129] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:22:19 linux-lpy0 kernel: [  159.648138] firewire_ohci: AT spd 0 tl 1e, ffc1 -> ffc0, ack_busy_X, QR req, fffff0000400
Apr 19 23:22:22 linux-lpy0 kernel: [  162.656131] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:22:22 linux-lpy0 kernel: [  162.656140] firewire_ohci: AT spd 0 tl 1f, ffc1 -> ffc0, ack_busy_X, QR req, fffff0000400
Apr 19 23:22:25 linux-lpy0 kernel: [  165.664128] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:22:25 linux-lpy0 kernel: [  165.664137] firewire_ohci: AT spd 0 tl 20, ffc1 -> ffc0, ack_busy_X, QR req, fffff0000400
Apr 19 23:22:28 linux-lpy0 kernel: [  168.672130] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:22:28 linux-lpy0 kernel: [  168.672139] firewire_ohci: AT spd 0 tl 21, ffc1 -> ffc0, ack_busy_X, QR req, fffff0000400
Apr 19 23:22:31 linux-lpy0 kernel: [  171.680128] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:22:31 linux-lpy0 kernel: [  171.680138] firewire_ohci: AT spd 0 tl 22, ffc1 -> ffc0, ack_busy_X, QR req, fffff0000400
Apr 19 23:22:34 linux-lpy0 kernel: [  174.688042] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:22:34 linux-lpy0 kernel: [  174.688052] firewire_ohci: AT spd 0 tl 23, ffc1 -> ffc0, ack_pending , QR req, fffff0000400
Apr 19 23:22:34 linux-lpy0 kernel: [  174.691310] firewire_ohci: IRQ 00000020 AR_resp
Apr 19 23:22:34 linux-lpy0 kernel: [  174.691317] firewire_ohci: AR spd 0 tl 23, ffc0 -> ffc1, ack_complete, QR resp = 00000000
Apr 19 23:22:37 linux-lpy0 kernel: [  177.696042] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:22:37 linux-lpy0 kernel: [  177.696051] firewire_ohci: AT spd 0 tl 24, ffc1 -> ffc0, ack_pending , QR req, fffff0000400
Apr 19 23:22:37 linux-lpy0 kernel: [  177.701366] firewire_ohci: IRQ 00000020 AR_resp
Apr 19 23:22:37 linux-lpy0 kernel: [  177.701373] firewire_ohci: AR spd 0 tl 24, ffc0 -> ffc1, ack_complete, QR resp = 00000000
Apr 19 23:22:40 linux-lpy0 kernel: [  180.704042] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:22:40 linux-lpy0 kernel: [  180.704052] firewire_ohci: AT spd 0 tl 25, ffc1 -> ffc0, ack_pending , QR req, fffff0000400
Apr 19 23:22:40 linux-lpy0 kernel: [  180.707323] firewire_ohci: IRQ 00000020 AR_resp
Apr 19 23:22:40 linux-lpy0 kernel: [  180.707330] firewire_ohci: AR spd 0 tl 25, ffc0 -> ffc1, ack_complete, QR resp = 00000000

firewire-core tried to probe the HDD but it wasn't ready for that yet.

Apr 19 23:22:43 linux-lpy0 kernel: [  183.328089] firewire_ohci: IRQ 00030010 selfID AR_req busReset
Apr 19 23:22:43 linux-lpy0 kernel: [  183.328100] firewire_ohci: IRQ 00020000 busReset
Apr 19 23:22:43 linux-lpy0 kernel: [  183.328109] firewire_ohci: IRQ 00020000 busReset
Apr 19 23:22:43 linux-lpy0 kernel: [  183.328116] firewire_ohci: IRQ 00020000 busReset
Apr 19 23:22:43 linux-lpy0 kernel: [  183.328129] firewire_ohci: 2 selfIDs, generation 2, local node ID ffc1
Apr 19 23:22:43 linux-lpy0 kernel: [  183.328133] firewire_ohci: selfID 0: 807fc466, phy 0 [-p-] beta gc=63 -3W Li
Apr 19 23:22:43 linux-lpy0 kernel: [  183.328136] firewire_ohci: selfID 0: 817fcc74, phy 1 [-c-] beta gc=63 -3W Lc
Apr 19 23:22:43 linux-lpy0 kernel: [  183.328147] firewire_ohci: AR evt_bus_reset, generation 2

Now it became ready and signaled it by a bus reset.

Apr 19 23:22:43 linux-lpy0 kernel: [  183.328158] firewire_core: phy config: card 1, new root=ffc1, gap_count=5
Apr 19 23:22:43 linux-lpy0 kernel: [  183.328174] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:22:43 linux-lpy0 kernel: [  183.328180] firewire_ohci: AT ack_complete, phy config packet, 01c50000
Apr 19 23:22:43 linux-lpy0 kernel: [  183.328198] firewire_ohci: IRQ 00030010 selfID AR_req busReset
Apr 19 23:22:43 linux-lpy0 kernel: [  183.328206] firewire_ohci: IRQ 00020000 busReset
Apr 19 23:22:43 linux-lpy0 kernel: [  183.328214] firewire_ohci: IRQ 00020000 busReset
Apr 19 23:22:43 linux-lpy0 kernel: [  183.328221] firewire_ohci: IRQ 00020000 busReset
Apr 19 23:22:43 linux-lpy0 kernel: [  183.328234] firewire_ohci: 2 selfIDs, generation 3, local node ID ffc1
Apr 19 23:22:43 linux-lpy0 kernel: [  183.328237] firewire_ohci: selfID 0: 8045c464, phy 0 [-p-] beta gc=5 -3W L
Apr 19 23:22:43 linux-lpy0 kernel: [  183.328239] firewire_ohci: selfID 0: 8145cc76, phy 1 [-c-] beta gc=5 -3W Lci
Apr 19 23:22:43 linux-lpy0 kernel: [  183.328243] firewire_ohci: AR evt_bus_reset, generation 3
Apr 19 23:22:43 linux-lpy0 kernel: [  183.611627] firewire_ohci: IRQ 00020010 AR_req busReset
Apr 19 23:22:43 linux-lpy0 kernel: [  183.611636] firewire_ohci: IRQ 00030000 selfID busReset
Apr 19 23:22:43 linux-lpy0 kernel: [  183.611642] firewire_ohci: AR evt_bus_reset, generation 4
Apr 19 23:22:43 linux-lpy0 kernel: [  183.611645] firewire_ohci: IRQ 00020000 busReset
Apr 19 23:22:43 linux-lpy0 kernel: [  183.611653] firewire_ohci: IRQ 00020000 busReset
[...]
Apr 19 23:26:10 linux-lpy0 kernel: [  390.852670] firewire_ohci: IRQ 00020000 busReset
Apr 19 23:26:10 linux-lpy0 kernel: [  390.852683] firewire_ohci: 2 selfIDs, generation 8, local node ID ffc1
Apr 19 23:26:10 linux-lpy0 kernel: [  390.852686] firewire_ohci: selfID 0: 807fc466, phy 0 [-p-] beta gc=63 -3W Li
Apr 19 23:26:10 linux-lpy0 kernel: [  390.852688] firewire_ohci: selfID 0: 817fcc74, phy 1 [-c-] beta gc=63 -3W Lc
Apr 19 23:26:10 linux-lpy0 kernel: [  390.852694] firewire_ohci: AR evt_bus_reset, generation 8
Apr 19 23:26:13 linux-lpy0 kernel: [  393.664046] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:26:13 linux-lpy0 kernel: [  393.664056] firewire_ohci: AT spd 0 tl 08, ffc1 -> ffc0, ack_pending , QR req, fffff0000400
Apr 19 23:26:13 linux-lpy0 kernel: [  393.670345] firewire_ohci: IRQ 00000020 AR_resp
Apr 19 23:26:13 linux-lpy0 kernel: [  393.670353] firewire_ohci: AR spd 0 tl 08, ffc0 -> ffc1, ack_complete, QR resp = 040434be
Apr 19 23:26:13 linux-lpy0 kernel: [  393.670380] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:26:13 linux-lpy0 kernel: [  393.670386] firewire_ohci: AT spd 0 tl 09, ffc1 -> ffc0, ack_pending , QR req, fffff0000404
Apr 19 23:26:13 linux-lpy0 kernel: [  393.671143] firewire_ohci: IRQ 00000020 AR_resp
Apr 19 23:26:13 linux-lpy0 kernel: [  393.671150] firewire_ohci: AR spd 0 tl 09, ffc0 -> ffc1, ack_complete, QR resp = 31333934
[...]

However, it then took the bus quite a while to settle down, as the bus
reset was followed by a series of resets and a fewe generations of
self-ID complete events.  393.664046 is finally the start of a fetch
of the HDD's Configuration ROM register, followed by a glitchless
probe of the two SCSI logical units of the HDD (the disk and the
enclosure services unit) by firewire-sbp2.

A lot of SCSI transactions follow, from which we see always three
interrupts.  A block write request from Linux (ffc1) to the HDD (ffc0)
to the target's ORB Pointer register starts the SCSI transaction:

Apr 19 23:26:14 linux-lpy0 kernel: [  394.980467] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:26:14 linux-lpy0 kernel: [  394.980474] firewire_ohci: AT spd 3 tl 2a, ffc1 -> ffc0, ack_pending , BW req, fffff0100008 8,0

This is a split 1394 transaction; we get a write response from the HDD:

Apr 19 23:26:14 linux-lpy0 kernel: [  394.980478] firewire_ohci: IRQ 00000020 AR_resp
Apr 19 23:26:14 linux-lpy0 kernel: [  394.980484] firewire_ohci: AR spd 3 tl 2a, ffc0 -> ffc1, ack_complete, W resp

After that, the HDD fetches the request block and executes the request,
possibly reading or writing SCSI data buffers in the process.  There
are no interrupts for that because this is handled by the OHCI-1394
controller's physical response unit, i.e. as remote DMA.  Finally, the
target writes SCSI completion status into firewire-sbp2's status FIFO:

Apr 19 23:26:14 linux-lpy0 kernel: [  394.980634] firewire_ohci: IRQ 00000010 AR_req
Apr 19 23:26:14 linux-lpy0 kernel: [  394.980640] firewire_ohci: AR spd 3 tl 0e, ffc0 -> ffc1, ack_complete, BW req, 000100000000 8,0

This is a unified 1394 transaction, i.e. consisting of request and
ACK but not a response.

Sometimes these three visible parts of such a SCSI transaction happen
in a different order, e.g.:

[...]
Apr 19 23:26:31 linux-lpy0 kernel: [  411.630017] firewire_ohci: IRQ 00000021 AR_resp AT_req
Apr 19 23:26:31 linux-lpy0 kernel: [  411.630023] firewire_ohci: AR spd 3 tl 1d, ffc0 -> ffc1, ack_complete, W resp
Apr 19 23:26:31 linux-lpy0 kernel: [  411.630027] firewire_ohci: AT spd 3 tl 1d, ffc1 -> ffc0, pending/cancelled, BW req, fffff0100008 8,0
Apr 19 23:26:31 linux-lpy0 kernel: [  411.631501] firewire_ohci: IRQ 00000010 AR_req
Apr 19 23:26:31 linux-lpy0 kernel: [  411.631508] firewire_ohci: AR spd 3 tl 08, ffc0 -> ffc1, ack_complete, BW req, 000100000000 8,0

Here, the IRQs for the ORB Pointer write request and response fire
together, but firewire-ohci processes the response-received event
before the request-sent event.  But firewire-core is prepared for
this.  In fact, it may even happen that the third part is processed
before 1 and 2 are done, which is handled by firewire-sbp2 too.

But I degress.  Here comes the tail of the log with the failure:

[...]
Apr 19 23:26:55 linux-lpy0 kernel: [  435.323604] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:26:55 linux-lpy0 kernel: [  435.323610] firewire_ohci: AT spd 3 tl 29, ffc1 -> ffc0, ack_pending , BW req, fffff0100008 8,0
Apr 19 23:26:55 linux-lpy0 kernel: [  435.323615] firewire_ohci: IRQ 00000020 AR_resp
Apr 19 23:26:55 linux-lpy0 kernel: [  435.323620] firewire_ohci: AR spd 3 tl 29, ffc0 -> ffc1, ack_complete, W resp
Apr 19 23:26:55 linux-lpy0 kernel: [  435.325102] firewire_ohci: IRQ 00000010 AR_req
Apr 19 23:26:55 linux-lpy0 kernel: [  435.325112] firewire_ohci: AR spd 3 tl 02, ffc0 -> ffc1, ack_complete, BW req, 000100000000 8,0
Apr 19 23:26:55 linux-lpy0 kernel: [  435.327793] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:26:55 linux-lpy0 kernel: [  435.327803] firewire_ohci: IRQ 00000020 AR_resp
Apr 19 23:26:55 linux-lpy0 kernel: [  435.327810] firewire_ohci: AT spd 3 tl 2a, ffc1 -> ffc0, ack_pending , BW req, fffff0100008 8,0
Apr 19 23:26:55 linux-lpy0 kernel: [  435.327814] firewire_ohci: AR spd 3 tl 2a, ffc0 -> ffc1, ack_complete, W resp
Apr 19 23:26:55 linux-lpy0 kernel: [  435.329323] firewire_ohci: IRQ 00000010 AR_req
Apr 19 23:26:55 linux-lpy0 kernel: [  435.329333] firewire_ohci: AR spd 3 tl 06, ffc0 -> ffc1, ack_complete, BW req, 000100000000 8,0

These were the last two proper SCSI transactions.

Apr 19 23:26:55 linux-lpy0 kernel: [  435.329395] firewire_ohci: IRQ 00000001 AT_req
Apr 19 23:26:55 linux-lpy0 kernel: [  435.329402] firewire_ohci: AT spd 3 tl 2b, ffc1 -> ffc0, ack_pending , BW req, fffff0100008 8,0
Apr 19 23:26:55 linux-lpy0 kernel: [  435.329413] firewire_ohci: IRQ 00000020 AR_resp
Apr 19 23:26:55 linux-lpy0 kernel: [  435.329419] firewire_ohci: AR spd 3 tl 2b, ffc0 -> ffc1, ack_complete, W resp
Apr 19 23:27:24 linux-lpy0 kernel: [  464.357769] show_signal_msg: 45 callbacks suppressed
Apr 19 23:27:24 linux-lpy0 kernel: [  464.357775] packagekitd[6981]: segfault at 7fabdbbfdfc4 ip 00007fabe2f104de sp 00007fabde6f0a50 error 4 in libzypp.so.810.2.1[7fabe2b1d000+4ca000]
Apr 19 23:27:25 linux-lpy0 kernel: [  465.760025] firewire_sbp2: fw2.0: sbp2_scsi_abort

This is the first failing transaction, and also the last to be
attempted.  The ORB Pointer write from firewire-sbp2 to the HDD goes
out and is received by the HDD.  But no write from the HDD to
firewire-sbp2's status FIFO is registered by firewire-ohci anymore.
30 seconds later, SCSI core instructs firewire-sbp2 that this
SCSI transaction timed out and is to be canceled.

Like in your first log, we see a segfault of packagekitd right
before the abort.

Coincidence?  In what way is packagekitd involved with a
FireWire harddisk?

The rest is SCSI core bailing out:

Apr 19 23:27:25 linux-lpy0 kernel: [  465.788321] sd 11:0:0:0: Device offlined - not ready after error recovery
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788335] sd 11:0:0:0: [sdg] Unhandled error code
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788337] sd 11:0:0:0: [sdg]  Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788341] sd 11:0:0:0: [sdg] CDB: Read(10): 28 00 00 3d 15 e0 00 01 00 00
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788348] end_request: I/O error, dev sdg, sector 4003296
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788352] Buffer I/O error on device sdg, logical block 500412
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788383] Buffer I/O error on device sdg, logical block 500413
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788385] Buffer I/O error on device sdg, logical block 500414
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788388] Buffer I/O error on device sdg, logical block 500415
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788391] Buffer I/O error on device sdg, logical block 500416
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788394] Buffer I/O error on device sdg, logical block 500417
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788396] Buffer I/O error on device sdg, logical block 500418
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788399] Buffer I/O error on device sdg, logical block 500419
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788402] Buffer I/O error on device sdg, logical block 500420
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788424] sd 11:0:0:0: rejecting I/O to offline device
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788434] sd 11:0:0:0: rejecting I/O to offline device
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788446] sd 11:0:0:0: [sdg] Unhandled error code
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788448] sd 11:0:0:0: [sdg]  Result: hostbyte=DID_NO_CONNECT driverbyte=DRIVER_OK
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788451] sd 11:0:0:0: [sdg] CDB: Read(10): 28 00 00 3d 16 e0 00 01 00 00
Apr 19 23:27:25 linux-lpy0 kernel: [  465.788457] end_request: I/O error, dev sdg, sector 4003552
Apr 19 23:27:28 linux-lpy0 kernel: [  468.046393] firewire_ohci: IRQ 00200000 cycle64Seconds
Apr 19 23:28:32 linux-lpy0 kernel: [  532.039155] firewire_ohci: IRQ 00200000 cycle64Seconds
Apr 19 23:28:57 linux-lpy0 kernel: [  557.092836] [drm:radeon_dvi_detect] *ERROR* DVI-I-1: probed a monitor but no|invalid EDID
Apr 19 23:29:06 linux-lpy0 kernel: [  566.914803] i2c i2c-2: sendbytes: NAK bailout.
Apr 19 23:29:36 linux-lpy0 kernel: [  596.031919] firewire_ohci: IRQ 00200000 cycle64Seconds
Apr 19 23:30:40 linux-lpy0 kernel: [  660.024680] firewire_ohci: IRQ 00200000 cycle64Seconds
Apr 19 23:31:43 linux-lpy0 kernel: [  724.017439] firewire_ohci: IRQ 00200000 cycle64Seconds
Apr 19 23:32:47 linux-lpy0 kernel: [  788.010202] firewire_ohci: IRQ 00200000 cycle64Seconds
Apr 19 23:33:51 linux-lpy0 kernel: [  852.002963] firewire_ohci: IRQ 00200000 cycle64Seconds
Apr 19 23:34:55 linux-lpy0 kernel: [  915.995732] firewire_ohci: IRQ 00200000 cycle64Seconds
Apr 19 23:35:59 linux-lpy0 kernel: [  979.988492] firewire_ohci: IRQ 00200000 cycle64Seconds
Apr 19 23:37:03 linux-lpy0 kernel: [ 1043.981263] firewire_ohci: IRQ 00200000 cycle64Seconds
Apr 19 23:38:07 linux-lpy0 kernel: [ 1107.974026] firewire_ohci: IRQ 00200000 cycle64Seconds

I will think about it more and get back to you with more requests
for information in a later post... :-/
-- 
Stefan Richter
-=====-==-== -=-- =-=--
http://arcgraph.de/sr/



