Subject: Re: Extended Config ROM problem
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20040601055151.31763.qmail@web21112.mail.yahoo.com>
References: <20040601055151.31763.qmail@web21112.mail.yahoo.com>
Message-Id: <1087149628.2585.2.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 13 11:01:09 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Phani Babu G." <phani_babu_99@yahoo.com>
Cc: linux1394-devel@lists.sourceforge.net

Phani,
Give version 1225 a try.

On Mon, 2004-05-31 at 22:51, Phani Babu G. wrote:
> Hi Steve,
>  
> I have tested the latest opensoure revision 1220 for the extended
> config rom issue and it doesn't work as expected. The config rom image
> that is requested consists of a Root Directory and a set of Unit
> Directorys under it. 
>  
> It was observed that the first unit directory consists of mostly
> undefined key's and the rest of the unit directories length
> is zero.  It also conists of Bus-reserved key & Vendor depended key
> values.
>  
> Some times the kernel panics imediately after adding the config rom
> image.
>  
> Any idea why this is happening??
>  
> Regards,
> Phani
> Steve Kinneberg <kberg@pobox.com> wrote:
>         On Mon, 2004-05-24 at 01:10, Phani Babu G. wrote:
>         > Hi Steve,
>         > 
>         > The fix didn't work. 
>         > 
>         > The call to csr1212_rom_cache_malloc() in
>         csr1212_append_new_cache()
>         > fails. The problem goes off after changing
>         CSR1212_EXTENDED_ROM_SIZE.
>         
>         Phani,
>         I've committed another change (revision 1220) that should fix
>         the
>         problems with the Extended ROM. I checked it with a 2.6 kernel
>         and the
>         trunk line. I don't have access to a 2.4 system at the moment,
>         but it
>         should work for that too with the config-rom-2.4 branch. The
>         trunk line
>         changes uses vmalloc as Ben suggested, however, the
>         config-rom-2.4
>         version only decreases CSR1212_EXTENDED_ROM_SIZE to 8K. Note
>         that the
>         config-rom-2.4 branch is not an official release branch, but
>         rather a
>         development branch that may not always get the latest updates.
>         
>         If you can, I do recommend using 2.6 kernels for dynamic
>         ConfigROM
>         usage.
>         
>         Hope this works for you.
>         
>         > 
>         > Some times the system reports the following error...
>         > 
>         > "The root node is not cycle master capable selecting a new
>         root node
>         > and resetting"
>         > 
>         > Hope that this info helps!!!
>         > 
>         > Regards,
>         > Phani
>         > Steve Kinneberg wrote:
>         > On Sun, 2004-05-23 at 21:26, Phani Babu G. wrote:
>         > > Hi All,
>         > > 
>         > > While adding multiple Config ROM entries i get the
>         following
>         > error
>         > > message.
>         > > 
>         > > ohci1394: $Rev$ Ben Collins 
>         > > ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[21]
>         > MMIO=[e5024000-e50247ff] 
>         > > Max Packet=[2048]
>         > > ieee1394: hpsb_allocate_and_register_addrspace called with
>         > invalid
>         > > alignment:
>         > 0x000000000000000000000000000000000000000000000002
>         > > 
>         > > The allignment argument is actually the max_rom field. I
>         am
>         > using
>         > > opensoure revision 1181 on a Linux - 2.4.20 kernel.
>         > > 
>         > > Any thoughts on this are appreciated.
>         > 
>         > Phani,
>         > You're code is using some code in csr1212 that is not
>         heavily
>         > tested. 
>         > I've committed a change to address this particular problem
>         to
>         > both the
>         > config-rom-2.4 branch as well as the trunk (SVN revision
>         > 1211). Since,
>         > you appear to be adding enough ConfigROM entries to require
>         > extended ROM
>         > entries, I am very interested in any problems or successes
>         > that you may
>         > have with it.
>         > 
>         > Thanks,
>         > Steve Kinneberg
>         > > 
>         > > Regards,
>         > > Phani
>         > > 
>         > > 
>         > >
>         >
>         ______________________________________________________________________
>         > > Do you Yahoo!?
>         > > Yahoo! Domains - Claim yours for only $14.70/year
>         > -- 
>         > Steve Kinneberg
>         > 
>         > 
>         > 
>         > -------------------------------------------------------
>         > This SF.Net email is sponsored by: Oracle 10g
>         > Get certified on the hottest thing ever to hit the market...
>         > Oracle 10g. 
>         > Take an Oracle 10g class now, and we'll give you the exam
>         > FREE.
>         > http://ads.osdn.com/?ad_id=3149&alloc_id=8166&op=click
>         > _______________________________________________
>         > mailing list linux1394-devel@lists.sourceforge.net
>         > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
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
> Friends. Fun. Try the all-new Yahoo! Messenger
-- 
Steve Kinneberg




