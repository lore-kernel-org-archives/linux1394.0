From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: isochronous bandwith
Message-ID: <005401c310e6$5e5e32a0$2b416b82@ai.sri.com>
MIME-Version: 1.0
In-Reply-To: <20030502153422.A14163@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  2 13:12:07 2003
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>, Matt Pujol <mattp@lsil.com>
Cc: Matthias Wenzel <maZZoo@gmx.de>, linux1394-devel@lists.sourceforge.net

Nothing says you can't send two packets on the same channel in the same ISO
cycle, does it?

Cheer s--Kurt

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Dan
> Maas
> Sent: Friday, May 02, 2003 12:34 PM
> To: Matt Pujol
> Cc: Matthias Wenzel; linux1394-devel@lists.sourceforge.net
> Subject: Re: isochronous bandwith
>
>
> * Matt Pujol (mattp@lsil.com) wrote:
> > You could design your app to use more than one isoc channel.  It
> > wouldn't even have to be non-compliant.
>
> On the OHCI card, the maximum iso packet size when using two channels
> is less than half of the maximum iso packet size with one channel. (I
> guess there is some kind of per-channel overhead). I'm not sure
> whether this is a limitation of the 1394 bus or an internal limitation
> in the OHCI card. But, you might not achieve higher bandwidth with
> more channels.
>
> Regards,
> Dan
>
>
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




