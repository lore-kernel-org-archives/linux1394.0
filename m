Message-Id: <FCBAD536-5EE4-4EAD-B877-4E097A6E820E@mit.edu>
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <482F0F16.30502@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v919.2)
Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
Date: Sat, 17 May 2008 15:42:34 -0700
References: <20080513152428.GA6427@redhat.com>	<7BC6FD9E-B40C-4655-89F6-E8F661FAF809@mit.edu>	<20080513171528.GA12727@redhat.com>	<BB545CF4-A1AA-4779-A85D-66E68AE620EC@MIT.EDU>
	<4829DCB0.7060409@s5r6.in-berlin.de> <4829E3F0.3040500@joow.be>
	<482F0F16.30502@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"; delsp=yes; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>, Pieter Palmers <pieterp@joow.be>


On May 17, 2008, at 10:00 AM, Stefan Richter wrote:
>
> OK.  Not providing the option of allocating several channels at once
> makes the option of "allocate one channel out of these few=B9 (I don't
> really care which one, just tell me which one you got)" viable from=20=20
> the
> POV of API simplicity.

Yes, that's what I meant.  Of course, it's a fairly minor point in the=20=20
grand scheme of things so if you prefer to do it differently, I don't=20=20
really mind.  Whichever makes a cleaner API is probably best.

Also, I think having unique "handles" per auto-reallocated resource,=20=20
as you suggested, is probably a good idea for making it easier to keep=20=20
track of them.

-David


