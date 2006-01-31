Message-ID: <fd8d0180601312349i24a60ab1g@mail.gmail.com>
From: Francois Barre <francois.barre@gmail.com>
Subject: Re: Raid5 over sbp2 : sbp2 command abort
In-Reply-To: <43DFABBA.50303@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <fd8d0180601300550k7316bb14t@mail.gmail.com>
	 <43DE7053.1030706@s5r6.in-berlin.de>
	 <17374.36482.175051.360224@cse.unsw.edu.au>
	 <43DFABBA.50303@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 31 23:50:04 2006
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

2006/1/31, Stefan Richter <stefanr@s5r6.in-berlin.de>:
> Francois Barre wrote in personal mail:
> > it appeared that it was a harddrive problem. A
> > simple dd from was showing the abort messages as well
>
> Over SBP-2 or IDE? Either way, md is no longer a suspect, and we don't
> need to bother linux-raid anymore. :-)
>
Well, I guess my problem was really not a md problem. In fact, I'm quite su=
re.
The problem I got now is quite strange anyway... I managed to build a
3-drive raid5, copying to it without no problem. So I had 3 sbp2
devices connected, worked great. But when I plugged the 4th, dmesg
cried about a login/logout problem on sbp2, but the device appeared
and binded as scsi device. Except that the overall throughput of my
drives falls from 10MB/s to 200KB/s.
I mean : reading/writing to the 3 first drives was ok, but the 4th was
really slow...
Any clue ?

Regards.



