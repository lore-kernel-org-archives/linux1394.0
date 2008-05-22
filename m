Message-Id: <616AA619-814C-4627-B28A-D82AA9F6F8BE@mit.edu>
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <59ad55d30805220721t5242a845l8fe129e6f293f47f@mail.gmail.com>
Mime-Version: 1.0 (Apple Message framework v919.2)
Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
Date: Thu, 22 May 2008 07:26:26 -0700
References: <20080513152428.GA6427@redhat.com>
	<7BC6FD9E-B40C-4655-89F6-E8F661FAF809@mit.edu>
	<20080513171528.GA12727@redhat.com>
	<BB545CF4-A1AA-4779-A85D-66E68AE620EC@MIT.EDU>
	<4829DCB0.7060409@s5r6.in-berlin.de> <4829E3F0.3040500@joow.be>
	<482F0F16.30502@s5r6.in-berlin.de>
	<FCBAD536-5EE4-4EAD-B877-4E097A6E820E@mit.edu>
	<59ad55d30805220721t5242a845l8fe129e6f293f47f@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"; delsp=yes; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?=22Kristian_H=F8gsberg=22?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, Jay Fenlason <fenlason@redhat.com>, Pieter Palmers <pieterp@joow.be>


On May 22, 2008, at 7:21 AM, Kristian H=F8gsberg wrote:
>
> But when would your ever use that feature?  I can't see any
> application asking the kernel to allocate one of channels 2,7,10 or
> 23.  Either you don't care what channel you get or you want one
> specific channel.  Let's not complicate the API and implementation
> with features we have no use for.  And if an application wants to
> allocate multiple channels, it can do multiple ioctls.  It's not like
> channel allocation is a frequent operation.
>

IIDC cameras are only capable of using channels 1-16.  So in that=20=20
case, it's useful to restrict the channel allocation to those channels.

Like I said, it's not a big deal to me if there are strong feelings=20=20
against it though.

-David


