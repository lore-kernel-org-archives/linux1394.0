Subject: Re: Extended Config ROM problem
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20040524042634.86066.qmail@web21107.mail.yahoo.com>
References: <20040524042634.86066.qmail@web21107.mail.yahoo.com>
Message-Id: <1085378567.30358.47.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 23 23:07:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Phani Babu G." <phani_babu_99@yahoo.com>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, 2004-05-23 at 21:26, Phani Babu G. wrote:
> Hi All,
>  
> While adding multiple Config ROM entries i get the following error
> message.
>  
> ohci1394: $Rev$ Ben Collins <bcollins@debian.org>
> ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[21]  MMIO=[e5024000-e50247ff] 
> Max Packet=[2048]
> ieee1394: hpsb_allocate_and_register_addrspace called with invalid
> alignment: 0x000000000000000000000000000000000000000000000002
> 
> The allignment argument is actually the max_rom field. I am using
> opensoure revision 1181 on a Linux - 2.4.20 kernel.
>  
> Any thoughts on this are appreciated.

Phani,
You're code is using some code in csr1212 that is not heavily tested. 
I've committed a change to address this particular problem to both the
config-rom-2.4 branch as well as the trunk (SVN revision 1211).  Since,
you appear to be adding enough ConfigROM entries to require extended ROM
entries, I am very interested in any problems or successes that you may
have with it.

Thanks,
Steve Kinneberg
>  
> Regards,
> Phani
> 
> 
> ______________________________________________________________________
> Do you Yahoo!?
> Yahoo! Domains - Claim yours for only $14.70/year
-- 
Steve Kinneberg




