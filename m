Subject: Re: MacAlly external HD enclosure not working
Mime-Version: 1.0 (Apple Message framework v553)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
In-Reply-To: <9cffz6cs85i.fsf@rogue.ncsl.nist.gov>
Message-Id: <A86D3DD2-F60E-11D8-86CE-00039303BE58@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug 24 13:46:28 2004
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ian Soboroff <ian.soboroff@nist.gov>
Cc: linux1394-devel@lists.sourceforge.net

On Tuesday, Aug 24, 2004, Ian Soboroff wrote:
> I have a MacAlly PHR-100AC external USB2/Firewire drive enclosure
> which works fine via USB, but not Firewire. The firewire controller
> on the laptop is a ohci1394. [...]

Some combo enclosures have a goofy connection detection that is
triggered by bus power on the FireWire port. Most PC notebooks
do not provide bus power for FireWire, so the enclosure's chip
does not become aware of the host attached to its FireWire port.
Nothing can be done in such a case (except for adding bus power
by a 3rd device); however there may be another cause.

> ohci1394: $Rev: 1223 $ Ben Collins <bcollins@debian.org>
> ACPI: PCI interrupt 0000:00:13.0[A] -> GSI 9 (level, low) -> IRQ 9
> ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[9]  
> MMIO=[fc007000-fc0077ff]  Max
> Packet=[2048]
> ieee1394: Host added: ID:BUS[0-00:1023]  GUID[00000e1000b029cc]
> ...
> ieee1394: Error parsing configrom for node 0-00:1023
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
>
> Nothing looks useful in /sys/bus/ieee1394.

Could you also run the gscanbus utility? It requires the /dev/raw1394
device file and the raw1394 kernel driver. Gscanbus should show the
host and the external device as icons. If you click on the device,
the so-called selfID information and some config ROM contents are
shown. Please post that, if available.
-- 
Stefan Richter
http://arcgraph.de/sr/




