Subject: Re: firewire with embedded linux on ARM
From: Bernard Leach <leachbj@bouncycastle.org>
In-Reply-To: <29564.1102667153@www2.gmx.net>
References: <1102587554.28098.9.camel@localhost>
	 <29564.1102667153@www2.gmx.net>
Message-Id: <1102755956.8158.19.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec 11 01:07:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

Hi Alex,

It is the TSB43AA82 and is connected to the PP5002 using memory mapped
IO plus some GPIO lines to handle control lines and the interrupt line.

cheers,
bern.

On Fri, 2004-12-10 at 09:25 +0100, Alexander Neundorf wrote:
> Hi, 
>   
> > I have used firewire in 2.4 and 2.6 on the ipodlinux port.  I had to 
> > write a driver for the TexasInstruments chip on the iPod but with that 
> > done everything basically worked. 
> >  
> > eth1394/sbp2 both worked ok (basically) but the TI chip on the iPod 
> > doesnt support isochronous so I can't comment there. 
>  
> It's a TSB43AA82 ? How it is connected to the processor ? 
>  
> Thanks 
> Alex 
>  





