Message-ID: <20040524042634.86066.qmail@web21107.mail.yahoo.com>
From: "Phani Babu G." <phani_babu_99@yahoo.com>
Subject: Extended Config ROM problem
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-68012689-1085372794=:85980"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 23 21:27:10 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--0-68012689-1085372794=:85980
Content-Type: text/plain; charset=us-ascii

Hi All,
 
While adding multiple Config ROM entries i get the following error message.
 
ohci1394: $Rev$ Ben Collins <bcollins@debian.org>
ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[21]  MMIO=[e5024000-e50247ff]  Max Packet=[2048]
ieee1394: hpsb_allocate_and_register_addrspace called with invalid alignment: 0x000000000000000000000000000000000000000000000002

The allignment argument is actually the max_rom field. I am using opensoure revision 1181 on a Linux - 2.4.20 kernel.
 
Any thoughts on this are appreciated.
 
Regards,
Phani

		
---------------------------------
Do you Yahoo!?
Yahoo! Domains - Claim yours for only $14.70/year
--0-68012689-1085372794=:85980
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"

<DIV>Hi All,</DIV>
<DIV>&nbsp;</DIV>
<DIV>While adding multiple Config ROM entries i get the following error message.</DIV>
<DIV>&nbsp;</DIV>
<DIV>ohci1394: $Rev$ Ben Collins &lt;<A href="mailto:bcollins@debian.org">bcollins@debian.org</A>&gt;<BR>ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[21]&nbsp; MMIO=[e5024000-e50247ff]&nbsp; Max Packet=[2048]<BR>ieee1394: hpsb_allocate_and_register_addrspace called with invalid alignment: 0x000000000000000000000000000000000000000000000002<BR></DIV>
<DIV>The allignment argument is actually the max_rom field. I am using opensoure revision 1181 on a Linux - 2.4.20 kernel.</DIV>
<DIV>&nbsp;</DIV>
<DIV>Any thoughts on this are appreciated.</DIV>
<DIV>&nbsp;</DIV>
<DIV>Regards,</DIV>
<DIV>Phani</DIV><p>
		<hr size=1><font face=arial size=-1>Do you Yahoo!?<br>Yahoo! Domains - <a href="http://us.rd.yahoo.com/evt=23613/*http://smallbusiness.promotions.yahoo.com/offer">Claim yours for only $14.70/year</a>
--0-68012689-1085372794=:85980--



