Message-ID: <47EE0F14.2070408@s5r6.in-berlin.de>
Date: Sat, 29 Mar 2008 10:42:44 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 4172] video camera not recognized in 2.6; works in 2.4
References: <20080329092448.129AE11D108@picon.linux-foundation.org>
In-Reply-To: <20080329092448.129AE11D108@picon.linux-foundation.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: piergiorgio.sartor@nexgo.de
Cc: linux1394-devel@lists.sourceforge.net, bugme-daemon@bugzilla.kernel.org

(Cc'ing linux1394-devel)

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=4172
> 
> ------- Comment #40 from piergiorgio.sartor@nexgo.de  2008-03-29 02:24 -------
> (In reply to comment #39)
>> please check with one of the following kernels (whichever is easiest for you to
>> install) whether the "node ID not valid" problem persists:
>>   - http://koji.fedoraproject.org/packages/kernel/2.6.24.4/63.fc8/
> 
> I went for this one.
> We are talking about the OHCI 1.0 machine, I guess.

I.e. TSB12LV23

> For the camera, after removing firewire-ohci and
> re-inserting it, I see the following:
> 
> ACPI: PCI Interrupt 0000:02:09.0[A] -> GSI 21 (level, low) -> IRQ 16
> firewire_ohci: Added fw-ohci device 0000:02:09.0, OHCI version 1.0
> firewire_core: created device fw0: GUID 08002856000008da, S400
> firewire_ohci: node ID not valid, new bus reset in progress
> firewire_core: phy config: card 1, new root=ffc1, gap_count=5
> firewire_ohci: node ID not valid, new bus reset in progress
> firewire_core: giving up on config ROM for node id ffc0 (returned 17)
> 
> No file creation in /sys/, that is only fw0 is there.
> 
> With the SBP2:
> 
> ACPI: PCI Interrupt 0000:02:09.0[A] -> GSI 21 (level, low) -> IRQ 16
> firewire_ohci: Added fw-ohci device 0000:02:09.0, OHCI version 1.0
> firewire_core: created device fw0: GUID 08002856000008da, S400
> firewire_ohci: node ID not valid, new bus reset in progress
> 
> and it stays here, without going any further.
> 
> No file in /sys/, except fw0.
> 
> Hope this helps,

Please also provide kernel messages from the following:

# echo -1 > /sys/module/firewire_ohci/parameters/debug

Then plug in the camera, then the disk (only one at a time).
Thanks,
-- 
Stefan Richter
-=====-==--- --== ===-=
http://arcgraph.de/sr/



