Message-ID: <fd8d0180602020036v349070e9w@mail.gmail.com>
From: Francois Barre <francois.barre@gmail.com>
Subject: Re: Raid5 over sbp2 : sbp2 command abort
In-Reply-To: <43E10EEB.1080400@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <fd8d0180601300550k7316bb14t@mail.gmail.com>
	 <43DE7053.1030706@s5r6.in-berlin.de>
	 <17374.36482.175051.360224@cse.unsw.edu.au>
	 <43DFABBA.50303@s5r6.in-berlin.de>
	 <fd8d0180601312349i24a60ab1g@mail.gmail.com>
	 <43E10EEB.1080400@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  2 00:37:34 2006
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> This was just because our code scans nodes and reconnects to them
> sequentially. This may take longer than the SBP-2 reconnect window. Sbp2
> then falls back to re-login instead of reconnect. No problem as long as
> the login is granted by the disk again. Parallelized node scanning is
> planned to be implemented eventually.
>
The question is : how logout/(re)login can alter performance of
already-logged-in drives ?
Yes, I know. I shall turn on debugging. Will do it tonight.



