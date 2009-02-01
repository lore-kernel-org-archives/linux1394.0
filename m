Message-ID: <49857750.2010109@s5r6.in-berlin.de>
Date: Sun, 01 Feb 2009 11:20:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 12592] New: fw_card_add adds card to the list even on enable
	failure
References: <bug-12592-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-12592-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.  Responses will be copied into bugzilla if you add
Cc: bugme-daemon@bugzilla.kernel.org and keep the [Bug ...] in the subject.

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=12592
> 
>            Summary: fw_card_add adds card to the list even on enable failure
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: 2.6.29-rc3
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: vandrove@vc.cvut.cz
> 
> 
> Latest working kernel version:  never
> Earliest failing kernel version:  always
> Distribution:  Debian
> Hardware Environment:  Two "FireWire (IEEE 1394): Texas Instruments TSB43AB23
> IEEE-1394a-2000 Controller (PHY/Link)" devices in one box, with on-board device
> ill...
> Software Environment:  New FW stack
> Problem Description:
> 
> When Vista boots on the hardware, it does something bad to the on-board
> firewire adapter, so it starts failing to enable card:
> 
> firewire_ohci 0000:01:09.0: PCI INT A -> Link[APC4] -> GSI 19 (level, low) ->
> IRQ 19
> firewire_ohci 0000:01:09.0: setting latency timer to 64
> firewire_ohci: failed to set phy reg bits.
> firewire_ohci 0000:01:09.0: PCI INT A disabled
> firewire_ohci: probe of 0000:01:09.0 failed with error -5
> 
> When that happens, fw_add_card adds card to the list of all devices, but then
> returns an error.  Caller then thinks that things went wrong, and releases card
> structure.  Then when fw_add_card is invoked for second device, kernel reports
> linked list corruption, as first (released) card is still in the list...
> 
> Steps to reproduce:
> 
> Get box with one broken and one working card, and try loading firewire-ohci
> module.


> ------- Comment #1 from vandrove@vc.cvut.cz  2009-02-01 01:28 -------
> Created an attachment (id=20056)
>  --> (http://bugzilla.kernel.org/attachment.cgi?id=20056&action=view)
> Patch to get rid of crash


> ------- Comment #2 from vandrove@vc.cvut.cz  2009-02-01 01:29 -------
> Created an attachment (id=20057)
>  --> (http://bugzilla.kernel.org/attachment.cgi?id=20057&action=view)
> dmesg from unpatched kernel

-- 
Stefan Richter
-=====-==--= --=- ----=
http://arcgraph.de/sr/



