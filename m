Subject: Re: 1394 ipod: transmit packet size 8 is too big
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <200403021952.i22JqWoV032392@einhorn.in-berlin.de>
References: <200403021952.i22JqWoV032392@einhorn.in-berlin.de>
Message-Id: <1078261021.6045.8.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  2 13:11:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2004-03-02 at 11:55, Stefan Richter wrote:
> On  1 Mar, Tarmigan Casebolt wrote:
> >> > Chipset: Via VT6306
> >> > 
> >> > More relevant dmesg (after plugging in three times):
> >> >> ohci1394: $Rev: 1131 $ Ben Collins <bcollins@debian.org>
> >> >> ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[177]
> >> > MMIO=[fafff800-faffffff]  Max Packet=[2]
> [...]
> > Thanks, the patch worked and I can now mount the ipod as an hfsplus
> > partition as `mount -t hfsplus /dev/sdb /mnt/ipod`
> 
> Would you please restore the original ohci1394.c and then test
> the new patch attached here?
> 
> Instead of overwriting max_packet with a fixed value, this patch
> merely changes the order of OHCI register reads and writes. Maybe
> the VT6306 r46 and the Linux driver don't agree on a certain
> sentence in the OHCI specification.

Stefan,
Can you identify which part of the OHCI spec you think is in
contention?  

-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





