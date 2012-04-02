Message-ID: <4F796756.3030504@ladisch.de>
Date: Mon, 02 Apr 2012 10:46:14 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [Bug 36622] fw-ohci: Pinnacle MovieBoard unsupported
References: <20110604002938.78c85881@stein> <20110604010625.1a37638e@stein>
	<4DEA697A.1090104@bourrigaud.info> <20110612145303.2099aa81@stein>
	<4DF4FF4F.4020607@bourrigaud.info> <20110612210111.3e979131@stein>
	<4DF528CF.50407@bourrigaud.info>
	<20110709235410.08004e5d@stein> <4E1A161D.1050304@ladisch.de>
	<20110711010202.32011719@stein> <4E1A95E0.2070402@ladisch.de>
	<20120402011049.6cf107dd@stein>
In-Reply-To: <20120402011049.6cf107dd@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Joel bourrigaud <joel@bourrigaud.info>, =?UTF-8?B?QmrDuHJuIEZvcmJvcmQ=?= <bforbord@broadpark.no>, linux1394-devel@lists.sourceforge.net, bugzilla-daemon@bugzilla.kernel.org

Stefan Richter wrote:
> On Jul 11 2011 Clemens Ladisch wrote in thread "kernel Panic with 1394 ohci driver":
>> But the datasheet says the MB86613 has PM version 1 and doesn't have D1,
>> so it looks as if Pinnacle has implemented its own PM stuff.
>
> Going back to this once more:  Is it of any significance that the Pinnacle
> device is showing D0- and PME- while for example a TI device has got D0+
> and PME+?

"Flags:" shows capabilities.  "Status: PME-" means that no PM event has
happened, so the device doesn't want to tell us that we might want to
wake up the system.

> Anyway; with patch "firewire: ohci: handle register access failure in SClk
> domain" (http://marc.info/?l=linux1394-devel&m=133332120525432) in place,
> I tried what happens if firewire-ohci's current MovieBoard blocker in
> pci_probe() is removed.  Alas the controller still does not work:  [...]
> But when another PC was plugged in, the system immediately hung in an IRQ
> storm with unrecoverableError events and persistent failure to access the
> SClk dependent registers:
>
> firewire_ohci 0000:0c:07.1: IRQ ffb75a7b selfID AR_req AR_resp AT_req AT_resp IT cycleTooLong cycle64Seconds cycleInconsistent unrecoverableError busReset ?

There are too many interrupt bits that do not make sense:
80000000 = masterIntEnable (not possible as event)
40000000 = vendorSpecific
20000000 = softInterrupt
10000000 = undefined
08000000 = ack_tardy
04000000 = phyRegRcvd
02000000 = cycleTooLong
01000000 = unrecoverableError
00800000 = cycleInconsistent
00200000 = cycle64Seconds
00100000 = cycleSynch
00040000 = regAccessFail
00020000 = busReset
00010000 = selfIDComplete (but what about selfIDComplete2?)
00004000 = undefined
00001000 = undefined
00000800 = undefined
00000200 = lockRespErr

Quite a few bits are not even enabled in the mask register.

I would guess that the controller is completely hosed, but that there is
no actual unrecoverableError event.

> Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: SClk is off, cannot read register 0x400
> Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: SClk is off, cannot read register 0x420
> Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: SClk is off, cannot read register 0x440
> Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: SClk is off, cannot read register 0x460
> Apr  1 17:59:43 stein firewire_ohci 0000:0c:07.1: SClk is off, cannot read cycle timer

These reads might actually have returned correct values.

> Strangely, another modprobe attempt after reboot resulted in instant panic
> even before anything was plugged in:
>
> # modprobe firewire-ohci debug=2
> BUG: unable to handle kernel NULL pointer dereference at	     (null)
> RIP: 0010:[<0000000000000000>] [<	    (null)>]	       (null)
> Call Trace:
>  [<ffffffff81028eb9>] ? tasklet_action+0x67/0xa7
>  [<ffffffff810293d2>] ? __do_softirq+0x7f/0x106
>  [<ffffffff8130914c>] ? call_softirq+0x1c/0x30
>  [<ffffffff8100360e>] ? do_softirq+0x31/0x67
>  [<ffffffff81029686>] ? irq_exit+0x44/0xae
>  [<ffffffff8100334f>] ? do_IRQ+0x94/0xad

Looks like a tasklet is called before it is initialized.

I notice that ohci_stop_iso() calls tasklet_kill(), but the AT/AR
tasklets might be executed after the OHCI driver has been freed.


Regards,
Clemens



