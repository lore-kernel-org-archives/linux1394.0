Message-ID: <028701c2e9bf$6e3cd120$2302a8c0@ExaTravel>
Reply-To: "Humphrey Liu" <hcliu@exavio.com>
From: "Humphrey Liu" <hcliu@exavio.com>
References: <NDBBLGIKBJENLAMOLFHGOEDOBLAB.mknecht@controlnet.com>
Subject: Re: 200GB WD drive only 137GB usable
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 13 16:21:16 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>, Martin Mueller <mm@sig21.net>, Ole Hansen <ole@danelec.dk>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Oxford911 only has a patch to support large drive from Maxtor, not drives
from other vendors.  Even with Maxtor HD, you will need to upgrade your
firmware.  Contact Oxford if you want to give a try.

Regards,

Humphrey


----- Original Message -----
From: "Mark Knecht" <mknecht@controlnet.com>
To: "Martin Mueller" <mm@sig21.net>; "Ole Hansen" <ole@danelec.dk>
Cc: "Linux1394-Devel" <linux1394-devel@lists.sourceforge.net>
Sent: Thursday, March 13, 2003 3:37 PM
Subject: RE: 200GB WD drive only 137GB usable


> Martin,
>    I do not think the Oxford 911 version does support this. They state
they
> are ATA-5 compliant.
>
>    However, the Oxford 922 states that it is ATA-6 compliant and has LBA
> support for large drives. This 922 chip contains both 1394 and USB 2.0
> support. I saw a new ADS Pyro drive kit that supports USB 2.0 and 1394, so
> I'd guess that it uses the right chip. The older drive kit runs $79 here,
> and the new one I saw at Fry's yesterday runs $99. I'd guess that would
work
> for you.
>
> Good luck,
> Mark
>
> > -----Original Message-----
> > From: linux1394-devel-admin@lists.sourceforge.net
> > [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Martin
> > Mueller
> > Sent: Thursday, March 13, 2003 3:27 PM
> > To: Ole Hansen
> > Cc: Linux1394-Devel
> > Subject: Re: 200GB WD drive only 137GB usable
> >
> >
> > On Thu, Mar 13, 2003 at 11:40:25PM +0100, Ole Hansen wrote:
> > > Hello
> > >
> > > I think IOI has a bridge supporting LBA48:
> > >
> > > FW-142AS-WP
> > >
> > >
> > http://www.ioi1394.com/products/proddetail.asp?ProdCategory=FireWi
> > re_to_IDE_
> > > Bridge_Board&ProdName=FW-142AS-WP
> >
> >
> > Thanks for the link ... I'll try to find a german distributor for them.
> >
> > Interestingly enough they claim to be using OXFORD 911 chipsets on
> > their boards. Sounds a bit strange but I'll try to investigate this
> > further.
> >
> > bye
> >   MM
> > --
> > The day Microsoft makes something that doesn't suck is probably
> > the day they start making vacuum cleaners.
> >
> >
> > -------------------------------------------------------
> > This SF.net email is sponsored by:Crypto Challenge is now open!
> > Get cracking and register here for some mind boggling fun and
> > the chance of winning an Apple iPod:
> > http://ads.sourceforge.net/cgi-bin/redirect.pl?thaw0031en
> > _______________________________________________
> > mailing list linux1394-devel@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> >
> >
>
>
>
>
> -------------------------------------------------------
> This SF.net email is sponsored by:Crypto Challenge is now open!
> Get cracking and register here for some mind boggling fun and
> the chance of winning an Apple iPod:
> http://ads.sourceforge.net/cgi-bin/redirect.pl?thaw0031en
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




