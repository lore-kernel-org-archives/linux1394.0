Message-ID: <20040601055151.31763.qmail@web21112.mail.yahoo.com>
From: "Phani Babu G." <phani_babu_99@yahoo.com>
Subject: Re: Extended Config ROM problem
In-Reply-To: <1085961334.2600.43.camel@dell>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1553355518-1086069111=:31701"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 31 22:52:02 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: linux1394-devel@lists.sourceforge.net

--0-1553355518-1086069111=:31701
Content-Type: text/plain; charset=us-ascii

Hi Steve,
 
I have tested the latest opensoure revision 1220 for the extended config rom issue and it doesn't work as expected. The config rom image that is requested consists of a Root Directory and a set of Unit Directorys under it. 
 
It was observed that the first unit directory consists of mostly undefined key's and the rest of the unit directories length is zero.  It also conists of Bus-reserved key & Vendor depended key values.
 
Some times the kernel panics imediately after adding the config rom image.
 
Any idea why this is happening??
 
Regards,
Phani

Steve Kinneberg <kberg@pobox.com> wrote:
On Mon, 2004-05-24 at 01:10, Phani Babu G. wrote:
> Hi Steve,
> 
> The fix didn't work. 
> 
> The call to csr1212_rom_cache_malloc() in csr1212_append_new_cache()
> fails. The problem goes off after changing CSR1212_EXTENDED_ROM_SIZE.

Phani,
I've committed another change (revision 1220) that should fix the
problems with the Extended ROM. I checked it with a 2.6 kernel and the
trunk line. I don't have access to a 2.4 system at the moment, but it
should work for that too with the config-rom-2.4 branch. The trunk line
changes uses vmalloc as Ben suggested, however, the config-rom-2.4
version only decreases CSR1212_EXTENDED_ROM_SIZE to 8K. Note that the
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
> Steve Kinneberg wrote:
> On Sun, 2004-05-23 at 21:26, Phani Babu G. wrote:
> > Hi All,
> > 
> > While adding multiple Config ROM entries i get the following
> error
> > message.
> > 
> > ohci1394: $Rev$ Ben Collins 
> > ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[21]
> MMIO=[e5024000-e50247ff] 
> > Max Packet=[2048]
> > ieee1394: hpsb_allocate_and_register_addrspace called with
> invalid
> > alignment:
> 0x000000000000000000000000000000000000000000000002
> > 
> > The allignment argument is actually the max_rom field. I am
> using
> > opensoure revision 1181 on a Linux - 2.4.20 kernel.
> > 
> > Any thoughts on this are appreciated.
> 
> Phani,
> You're code is using some code in csr1212 that is not heavily
> tested. 
> I've committed a change to address this particular problem to
> both the
> config-rom-2.4 branch as well as the trunk (SVN revision
> 1211). Since,
> you appear to be adding enough ConfigROM entries to require
> extended ROM
> entries, I am very interested in any problems or successes
> that you may
> have with it.
> 
> Thanks,
> Steve Kinneberg
> > 
> > Regards,
> > Phani
> > 
> > 
> >
> ______________________________________________________________________
> > Do you Yahoo!?
> > Yahoo! Domains - Claim yours for only $14.70/year
> -- 
> Steve Kinneberg
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by: Oracle 10g
> Get certified on the hottest thing ever to hit the market...
> Oracle 10g. 
> Take an Oracle 10g class now, and we'll give you the exam
> FREE.
> http://ads.osdn.com/?ad_id=3149&alloc_id=8166&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 
> ______________________________________________________________________
> Do you Yahoo!?
> Yahoo! Domains - Claim yours for only $14.70/year
-- 
Steve Kinneberg



-------------------------------------------------------
This SF.Net email is sponsored by: Oracle 10g
Get certified on the hottest thing ever to hit the market... Oracle 10g. 
Take an Oracle 10g class now, and we'll give you the exam FREE.
http://ads.osdn.com/?ad_id=3149&alloc_id=8166&op=click
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel
		
---------------------------------
Do you Yahoo!?
Friends.  Fun. Try the all-new Yahoo! Messenger
--0-1553355518-1086069111=:31701
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"

<DIV>Hi Steve,</DIV>
<DIV>&nbsp;</DIV>
<DIV>I have tested the latest opensoure revision 1220 for the extended config rom issue and it doesn't work as expected. The config rom image that is requested&nbsp;consists of&nbsp;a Root Directory and a set of Unit Directorys under it. </DIV>
<DIV>&nbsp;</DIV>
<DIV>It was observed that the first unit directory consists of&nbsp;mostly undefined key's and the rest of the unit directories length is&nbsp;zero.&nbsp;&nbsp;It also conists of Bus-reserved key &amp; Vendor depended key values.</DIV>
<DIV>&nbsp;</DIV>
<DIV>Some times the kernel panics imediately after adding the config rom image.</DIV>
<DIV>&nbsp;</DIV>
<DIV>Any idea why this is happening??</DIV>
<DIV>&nbsp;</DIV>
<DIV>Regards,</DIV>
<DIV>Phani</DIV>
<DIV><BR><B><I>Steve Kinneberg &lt;kberg@pobox.com&gt;</I></B> wrote:</DIV>
<BLOCKQUOTE class=replbq style="PADDING-LEFT: 5px; MARGIN-LEFT: 5px; BORDER-LEFT: #1010ff 2px solid">On Mon, 2004-05-24 at 01:10, Phani Babu G. wrote:<BR>&gt; Hi Steve,<BR>&gt; <BR>&gt; The fix didn't work. <BR>&gt; <BR>&gt; The call to csr1212_rom_cache_malloc() in csr1212_append_new_cache()<BR>&gt; fails. The problem goes off after changing CSR1212_EXTENDED_ROM_SIZE.<BR><BR>Phani,<BR>I've committed another change (revision 1220) that should fix the<BR>problems with the Extended ROM. I checked it with a 2.6 kernel and the<BR>trunk line. I don't have access to a 2.4 system at the moment, but it<BR>should work for that too with the config-rom-2.4 branch. The trunk line<BR>changes uses vmalloc as Ben suggested, however, the config-rom-2.4<BR>version only decreases CSR1212_EXTENDED_ROM_SIZE to 8K. Note that the<BR>config-rom-2.4 branch is not an official release branch, but rather a<BR>development branch that may not always get the latest updates.<BR><BR>If you can, I do recommend using
 2.6 kernels for dynamic ConfigROM<BR>usage.<BR><BR>Hope this works for you.<BR><BR>&gt; <BR>&gt; Some times the system reports the following error...<BR>&gt; <BR>&gt; "The root node is not cycle master capable selecting a new root node<BR>&gt; and resetting"<BR>&gt; <BR>&gt; Hope that this info helps!!!<BR>&gt; <BR>&gt; Regards,<BR>&gt; Phani<BR>&gt; Steve Kinneberg <KBERG@POBOX.COM>wrote:<BR>&gt; On Sun, 2004-05-23 at 21:26, Phani Babu G. wrote:<BR>&gt; &gt; Hi All,<BR>&gt; &gt; <BR>&gt; &gt; While adding multiple Config ROM entries i get the following<BR>&gt; error<BR>&gt; &gt; message.<BR>&gt; &gt; <BR>&gt; &gt; ohci1394: $Rev$ Ben Collins <BR>&gt; &gt; ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[21]<BR>&gt; MMIO=[e5024000-e50247ff] <BR>&gt; &gt; Max Packet=[2048]<BR>&gt; &gt; ieee1394: hpsb_allocate_and_register_addrspace called with<BR>&gt; invalid<BR>&gt; &gt; alignment:<BR>&gt; 0x000000000000000000000000000000000000000000000002<BR>&gt; &gt; <BR>&gt; &gt; The allignment argument is
 actually the max_rom field. I am<BR>&gt; using<BR>&gt; &gt; opensoure revision 1181 on a Linux - 2.4.20 kernel.<BR>&gt; &gt; <BR>&gt; &gt; Any thoughts on this are appreciated.<BR>&gt; <BR>&gt; Phani,<BR>&gt; You're code is using some code in csr1212 that is not heavily<BR>&gt; tested. <BR>&gt; I've committed a change to address this particular problem to<BR>&gt; both the<BR>&gt; config-rom-2.4 branch as well as the trunk (SVN revision<BR>&gt; 1211). Since,<BR>&gt; you appear to be adding enough ConfigROM entries to require<BR>&gt; extended ROM<BR>&gt; entries, I am very interested in any problems or successes<BR>&gt; that you may<BR>&gt; have with it.<BR>&gt; <BR>&gt; Thanks,<BR>&gt; Steve Kinneberg<BR>&gt; &gt; <BR>&gt; &gt; Regards,<BR>&gt; &gt; Phani<BR>&gt; &gt; <BR>&gt; &gt; <BR>&gt; &gt;<BR>&gt; ______________________________________________________________________<BR>&gt; &gt; Do you Yahoo!?<BR>&gt; &gt; Yahoo! Domains - Claim yours for only $14.70/year<BR>&gt; -- <BR>&gt;
 Steve Kinneberg<BR>&gt; <BR>&gt; <BR>&gt; <BR>&gt; -------------------------------------------------------<BR>&gt; This SF.Net email is sponsored by: Oracle 10g<BR>&gt; Get certified on the hottest thing ever to hit the market...<BR>&gt; Oracle 10g. <BR>&gt; Take an Oracle 10g class now, and we'll give you the exam<BR>&gt; FREE.<BR>&gt; http://ads.osdn.com/?ad_id=3149&amp;alloc_id=8166&amp;op=click<BR>&gt; _______________________________________________<BR>&gt; mailing list linux1394-devel@lists.sourceforge.net<BR>&gt; https://lists.sourceforge.net/lists/listinfo/linux1394-devel<BR>&gt; <BR>&gt; ______________________________________________________________________<BR>&gt; Do you Yahoo!?<BR>&gt; Yahoo! Domains - Claim yours for only $14.70/year<BR>-- <BR>Steve Kinneberg<BR><BR><BR><BR>-------------------------------------------------------<BR>This SF.Net email is sponsored by: Oracle 10g<BR>Get certified on the hottest thing ever to hit the market... Oracle 10g. <BR>Take an Oracle
 10g class now, and we'll give you the exam FREE.<BR>http://ads.osdn.com/?ad_id=3149&amp;alloc_id=8166&amp;op=click<BR>_______________________________________________<BR>mailing list linux1394-devel@lists.sourceforge.net<BR>https://lists.sourceforge.net/lists/listinfo/linux1394-devel</BLOCKQUOTE><p>
		<hr size=1><font face=arial size=-1>Do you Yahoo!?<br>Friends.  Fun. <a href="http://messenger.yahoo.com/">Try the all-new Yahoo! Messenger</a>
--0-1553355518-1086069111=:31701--



