Message-ID: <20040524081039.99507.qmail@web21101.mail.yahoo.com>
From: "Phani Babu G." <phani_babu_99@yahoo.com>
Subject: Re: Extended Config ROM problem
In-Reply-To: <1085378567.30358.47.camel@dell.kberg.us>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1339343683-1085386239=:98990"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 24 01:11:03 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: linux1394-devel@lists.sourceforge.net

--0-1339343683-1085386239=:98990
Content-Type: text/plain; charset=us-ascii

Hi Steve,
 
The fix didn't work. 
 
The call to csr1212_rom_cache_malloc() in csr1212_append_new_cache() fails. The problem goes off after changing CSR1212_EXTENDED_ROM_SIZE.
 
Some times the system reports the following error...
 
"The root node is not cycle master capable selecting a new root node and resetting"
 
Hope that this info helps!!!
 
Regards,
Phani
Steve Kinneberg <kberg@pobox.com> wrote:
On Sun, 2004-05-23 at 21:26, Phani Babu G. wrote:
> Hi All,
> 
> While adding multiple Config ROM entries i get the following error
> message.
> 
> ohci1394: $Rev$ Ben Collins 
> ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[21] MMIO=[e5024000-e50247ff] 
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
config-rom-2.4 branch as well as the trunk (SVN revision 1211). Since,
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
Yahoo! Domains - Claim yours for only $14.70/year
--0-1339343683-1085386239=:98990
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"

<DIV>Hi Steve,</DIV>
<DIV>&nbsp;</DIV>
<DIV>The fix didn't work.&nbsp;</DIV>
<DIV>&nbsp;</DIV>
<DIV>The call to <EM>csr1212_rom_cache_malloc()</EM> in <EM>csr1212_append_new_cache()</EM> fails. The problem goes off after changing <EM>CSR1212_EXTENDED_ROM_SIZE</EM>.</DIV>
<DIV>&nbsp;</DIV>
<DIV>Some times the system reports the following error...</DIV>
<DIV>&nbsp;</DIV>
<DIV>"The root node is not cycle master capable selecting a new root node and resetting"</DIV>
<DIV>&nbsp;</DIV>
<DIV>Hope that this info helps!!!</DIV>
<DIV>&nbsp;</DIV>
<DIV>Regards,</DIV>
<DIV>Phani<BR><B><I>Steve Kinneberg &lt;kberg@pobox.com&gt;</I></B> wrote:</DIV>
<BLOCKQUOTE class=replbq style="PADDING-LEFT: 5px; MARGIN-LEFT: 5px; BORDER-LEFT: #1010ff 2px solid">On Sun, 2004-05-23 at 21:26, Phani Babu G. wrote:<BR>&gt; Hi All,<BR>&gt; <BR>&gt; While adding multiple Config ROM entries i get the following error<BR>&gt; message.<BR>&gt; <BR>&gt; ohci1394: $Rev$ Ben Collins <BCOLLINS@DEBIAN.ORG><BR>&gt; ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[21] MMIO=[e5024000-e50247ff] <BR>&gt; Max Packet=[2048]<BR>&gt; ieee1394: hpsb_allocate_and_register_addrspace called with invalid<BR>&gt; alignment: 0x000000000000000000000000000000000000000000000002<BR>&gt; <BR>&gt; The allignment argument is actually the max_rom field. I am using<BR>&gt; opensoure revision 1181 on a Linux - 2.4.20 kernel.<BR>&gt; <BR>&gt; Any thoughts on this are appreciated.<BR><BR>Phani,<BR>You're code is using some code in csr1212 that is not heavily tested. <BR>I've committed a change to address this particular problem to both the<BR>config-rom-2.4 branch as well as the trunk (SVN
 revision 1211). Since,<BR>you appear to be adding enough ConfigROM entries to require extended ROM<BR>entries, I am very interested in any problems or successes that you may<BR>have with it.<BR><BR>Thanks,<BR>Steve Kinneberg<BR>&gt; <BR>&gt; Regards,<BR>&gt; Phani<BR>&gt; <BR>&gt; <BR>&gt; ______________________________________________________________________<BR>&gt; Do you Yahoo!?<BR>&gt; Yahoo! Domains - Claim yours for only $14.70/year<BR>-- <BR>Steve Kinneberg<BR><BR><BR><BR>-------------------------------------------------------<BR>This SF.Net email is sponsored by: Oracle 10g<BR>Get certified on the hottest thing ever to hit the market... Oracle 10g. <BR>Take an Oracle 10g class now, and we'll give you the exam FREE.<BR>http://ads.osdn.com/?ad_id=3149&amp;alloc_id=8166&amp;op=click<BR>_______________________________________________<BR>mailing list linux1394-devel@lists.sourceforge.net<BR>https://lists.sourceforge.net/lists/listinfo/linux1394-devel</BLOCKQUOTE><p>
		<hr size=1><font face=arial size=-1>Do you Yahoo!?<br>Yahoo! Domains - <a href="http://us.rd.yahoo.com/evt=23613/*http://smallbusiness.promotions.yahoo.com/offer">Claim yours for only $14.70/year</a>
--0-1339343683-1085386239=:98990--



