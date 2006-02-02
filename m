Message-ID: <fd8d0180602020544r5aaa2129o@mail.gmail.com>
From: Francois Barre <francois.barre@gmail.com>
Subject: Re: Raid5 over sbp2 : sbp2 command abort
In-Reply-To: <43E204CC.6080506@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <fd8d0180601300550k7316bb14t@mail.gmail.com>
	 <43DE7053.1030706@s5r6.in-berlin.de>
	 <17374.36482.175051.360224@cse.unsw.edu.au>
	 <43DFABBA.50303@s5r6.in-berlin.de>
	 <fd8d0180601312349i24a60ab1g@mail.gmail.com>
	 <43E10EEB.1080400@s5r6.in-berlin.de>
	 <fd8d0180602020036v349070e9w@mail.gmail.com>
	 <43E204CC.6080506@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  2 05:45:02 2006
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

2006/2/2, Stefan Richter <stefanr@s5r6.in-berlin.de>:
> Francois Barre wrote:
> > The question is : how logout/(re)login can alter performance of
> > already-logged-in drives ?
>
> Not at all. Reconnect or relogin is only a brief moment after bus reset,
> e.g. when another node joined the bus or left the bus. Of course no I/O
> from or to a disk is possible from start of a bus reset until successful
> reconnect or relogin, but bus resets do not happen during normal operatio=
n.
> --
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D-=3D=3D- --=3D- ---=3D-
>
Well, I'll run another series of tests asap, but I guess that's what
happenning to me...



