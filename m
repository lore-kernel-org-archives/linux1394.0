Subject: Re: Extended Config ROM problem
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20040524081039.99507.qmail@web21101.mail.yahoo.com>
References: <20040524081039.99507.qmail@web21101.mail.yahoo.com>
Message-Id: <1085961334.2600.43.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 30 16:57:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Phani Babu G." <phani_babu_99@yahoo.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 2004-05-24 at 01:10, Phani Babu G. wrote:
> Hi Steve,
>  
> The fix didn't work. 
>  
> The call to csr1212_rom_cache_malloc() in csr1212_append_new_cache()
> fails. The problem goes off after changing CSR1212_EXTENDED_ROM_SIZE.

Phani,
I've committed another change (revision 1220) that should fix the
problems with the Extended ROM.  I checked it with a 2.6 kernel and the
trunk line.  I don't have access to a 2.4 system at the moment, but it
should work for that too with the config-rom-2.4 branch.  The trunk line
changes uses vmalloc as Ben suggested, however, the config-rom-2.4
version only decreases CSR1212_EXTENDED_ROM_SIZE to 8K.  Note that the
config-rom-2.4 branch is not an official release branch, but rather a
development branch that may not always get the latest updates.

If you can, I do recommend using 2.6 kernels for dynamic ConfigROM
usage.

Hope this works for you.

>  
> Some times the system reports the following error...
>  
> "The root node is not cycle master capable selecting a new root node
> and resetting"
>  
> Hope that this info helps!!!
>  
> Regards,
> Phani
> Steve Kinneberg <kberg@pobox.com> wrote:
>         On Sun, 2004-05-23 at 21:26, Phani Babu G. wrote:
>         > Hi All,
>         > 
>         > While adding multiple Config ROM entries i get the following
>         error
>         > message.
>         > 
>         > ohci1394: $Rev$ Ben Collins 
>         > ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[21]
>         MMIO=[e5024000-e50247ff] 
>         > Max Packet=[2048]
>         > ieee1394: hpsb_allocate_and_register_addrspace called with
>         invalid
>         > alignment:
>         0x000000000000000000000000000000000000000000000002
>         > 
>         > The allignment argument is actually the max_rom field. I am
>         using
>         > opensoure revision 1181 on a Linux - 2.4.20 kernel.
>         > 
>         > Any thoughts on this are appreciated.
>         
>         Phani,
>         You're code is using some code in csr1212 that is not heavily
>         tested. 
>         I've committed a change to address this particular problem to
>         both the
>         config-rom-2.4 branch as well as the trunk (SVN revision
>         1211). Since,
>         you appear to be adding enough ConfigROM entries to require
>         extended ROM
>         entries, I am very interested in any problems or successes
>         that you may
>         have with it.
>         
>         Thanks,
>         Steve Kinneberg
>         > 
>         > Regards,
>         > Phani
>         > 
>         > 
>         >
>         ______________________________________________________________________
>         > Do you Yahoo!?
>         > Yahoo! Domains - Claim yours for only $14.70/year
>         -- 
>         Steve Kinneberg
>         
>         
>         
>         -------------------------------------------------------
>         This SF.Net email is sponsored by: Oracle 10g
>         Get certified on the hottest thing ever to hit the market...
>         Oracle 10g. 
>         Take an Oracle 10g class now, and we'll give you the exam
>         FREE.
>         http://ads.osdn.com/?ad_id=3149&alloc_id=8166&op=click
>         _______________________________________________
>         mailing list linux1394-devel@lists.sourceforge.net
>         https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 
> ______________________________________________________________________
> Do you Yahoo!?
> Yahoo! Domains - Claim yours for only $14.70/year
-- 
Steve Kinneberg




