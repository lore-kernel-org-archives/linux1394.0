Message-Id: <4B6AA817020000780002DB11@vpn.id2.novell.com>
Date: Thu, 04 Feb 2010 09:57:27 +0000
From: "Jan Beulich" <JBeulich@novell.com>
Subject: Re: ohci1394_dma=early crash since 2.6.32 (was Re: [Bug	
	#14487] PANIC: early exception 08 rip 246:10 error	
	ffffffff810251b5 cr2 0)
References: <UgwvXSBS_tM.A.alD.1EiZLB@chimera>
	<de962C6zBxL.A.H1G.1HiZLB@chimera> <4B6630CA.9010207@gmail.com>
	<20100201125441.GB2576@bicker> <4B671606.3080405@gmail.com>
	<4B673233.8000300@s5r6.in-berlin.de> <4B6740B5.5070601@gmail.com>
	<4B675534.5070107@s5r6.in-berlin.de> <4B676917.2080506@gmail.com>
	<4B67BC12.4080709@s5r6.in-berlin.de> <4B67C4D2.5050205@gmail.com>
	<4B67CC55.40301@s5r6.in-berlin.de> <4B67CCEC.2030103@s5r6.in-berlin.de>
	<4B68D4CA.2010803@gmail.com>
	<4B694D5C020000780002D6DA@vpn.id2.novell.com>
	<4B6A0123.3010607@gmail.com>
	<4B6A9960020000780002DA6B@vpn.id2.novell.com>
	<4B6A8DA9.4090804@gmail.com>
	<4B6A9D4C020000780002DA99@vpn.id2.novell.com>
	<4B6A90BB.7090405@gmail.com>
	<4B6AA2D6020000780002DAD1@vpn.id2.novell.com>
	<4B6A97ED.6080605@gmail.com>
In-Reply-To: <4B6A97ED.6080605@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Justin P. Mattock" <justinmattock@gmail.com>
Cc: Kernel Testers List <kernel-testers@vger.kernel.org>, Dan Carpenter <error27@gmail.com>, bernhard.kaindl@gmx.net, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Rafael Wysocki <rjw@sisk.pl>, Stefan Richter <stefanr@s5r6.in-berlin.de>, hpa@zytor.com, Ingo Molnar <mingo@elte.hu>, linux1394-devel@lists.sourceforge.net, Thomas Gleixner <tglx@linutronix.de>, ebiderman@xmission.com

>>> "Justin P. Mattock" <justinmattock@gmail.com> 04.02.10 10:48 >>>
>I see:
>
>ohci.registers =3D (void *)fix_to_virt(FIX_OHCI1394_BASE);
>
>then I think it calls:
>
>set_fixmap_nocache(FIX_OHCI1394_BASE, ohci_base);
>
>I'm guessing somewhere with the fix_to_virt might be something
>(but could be wrong);

No, it ought to be that set_fixmap_nocache().

Jan




