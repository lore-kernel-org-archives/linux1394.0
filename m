Subject: Re: firewire with embedded linux on ARM
From: Bernard Leach <leachbj@bouncycastle.org>
In-Reply-To: <18188.1102539549@www53.gmx.net>
References: <18188.1102539549@www53.gmx.net>
Message-Id: <1102587554.28098.9.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec  9 02:20:06 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Alexander Neundorf <a.neundorf-work@gmx.net>

I have used firewire in 2.4 and 2.6 on the ipodlinux port.  I had to
write a driver for the TexasInstruments chip on the iPod but with that
done everything basically worked.

eth1394/sbp2 both worked ok (basically) but the TI chip on the iPod
doesnt support isochronous so I can't comment there.

cheers,
bern.

On Wed, 2004-12-08 at 21:59 +0100, Alexander Neundorf wrote:
> Hi, 
>  
> we are considering using linux as an embedded OS in an ARM based device. 
> So I've got some questions: 
> Does the driver work with non-PCI chipsets, i.e. with chipsets directly 
> attached to the processor ? 
> If yes, which ones ? 
> Does/should it work on little endian ARM (Intel XScale) ? 
> What about the iso sending modes ? We would need to feed data into the 
> iso channel using the data mover interface of the firewire chip, which 
> would then be fed by data coming from an FPGA. What would be required to 
> make this work ? 
>  
> Thanks for any hints 
> Alex 
>  





