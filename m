From: Matthias =?iso-8859-1?q?H=E4nel?= <matthias@php-site.de>
Subject: Re: ieee1394 and gap count
References: <B24387D33D980A478A2BE113479D3D4644D206@SERVER-FILE-4> <42FE7E03.1090804@s5r6.in-berlin.de>
In-Reply-To: <42FE7E03.1090804@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200508141236.41407.matthias@php-site.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug 14 03:31:14 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Stefan,

Am Sonntag, 14. August 2005 01:10 schrieb Stefan Richter:
> >>This additional bus reset after sending the PHY packet has to be
> >>integrated well with the IRM and node/driver management functions
> >>of ieee1394's nodemgr.
> >
> > Yes, that will be the hardest thing to do.
>
> But don't let this stop you from submitting a first implementation when
> you have time for this. Optimization and adjustments to flaky hardware
> can be done afterwards.
Yes, of course I'll see what I can do. I need some time for I first move to 
ieee1394core.c.

best regards
Matthias



