Subject: Re: firewire with embedded linux on ARM
From: Leon Woestenberg <leonw@mailcan.com>
In-Reply-To: <1102755956.8158.19.camel@localhost>
References: <1102587554.28098.9.camel@localhost>
	 <29564.1102667153@www2.gmx.net>  <1102755956.8158.19.camel@localhost>
Message-Id: <1103891268.3987.10.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 24 04:28:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernard Leach <leachbj@bouncycastle.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Bernard,


On Sat, 2004-12-11 at 10:05, Bernard Leach wrote:
> Hi Alex,
> 
> It is the TSB43AA82 and is connected to the PP5002 using memory mapped
> IO plus some GPIO lines to handle control lines and the interrupt line.
>
You still use the dma.c file from ieee1394, I guess?

How did you work around the fact that it depends on PCI (pci dma
functions), I assume you are working with noMMU and noPCI?

Regards,

Leon Woestenberg.




