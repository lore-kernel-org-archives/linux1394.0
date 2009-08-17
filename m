Message-Id: <9BCBDF1E-73FE-4A77-9BEB-95289E10D1F7@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <4A8905F9.4010806@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v936)
Subject: Re: [PATCH 1/1] Re: Problem on bus topology change
	in	2.6.30/juju/libraw1394 on PPC
Date: Mon, 17 Aug 2009 03:56:34 -0400
References: <E9997295-B4B9-413F-978F-474BFDB571B5@mhlabs.com>
	<B2F9F0B8-422D-40DA-96EB-9556D7C5D2D6@mhlabs.com>
	<4A8905F9.4010806@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"; delsp=yes; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Aug 17, 2009, at 3:25 AM, Stefan Richter wrote:

> B.J. Buchalter wrote on 2009-08-05:
>> Further to this:
>>> In addition, I am not seeing handle_lost_device() being called.
>>>
>>> One of the events that I am seeing returned from epoll is event=20=20
>>> #24. I
>>> have not been able to figure out what that is, but I wonder if it is
>>> supposed to be EPOLLHUP (which should be events =3D 16) -- but that
>>> there is some sort of problem between the kernel and userspace=20=20
>>> for  this.
>> I believe that this is a bug in libraw1394-2.0.4
>> When firewire-cdev detects that the device is stale, it returns
>> EPOLLHUP | EPOLLERR
>> for the event, not EPOLLHUP
>> as a result, libraw1394-2.0.4 is not detecting the case of the=20=20
>> device  file(s) going away after a bus reset.
>
> You are right.  However, it's also possible that the events bitmask=20=20
> contains EPOLLHUP | EPOLLERR | EPOLLIN | EPOLLRDNORM.
>
> Maybe we should change the check to
> 	if (events & EPOLLHUP)
> 		return handle_lost_device(fwhandle, i);

Yah -- that is probably best; I thought of that later. It seems like=20=20
the current firewire kernel code only returns the (EPOLLHUP |=20=20
EPOLLERR) bitmask for the HUP event, but just checking for the=DF=20=20
EPOLLHUP bit seems more robust against potential future changes.

> Also, shouldn't we handle all remaining pending events from this=20=20
> device first before we close it?

It looks to me like there can't be any additional pending events once=20=20
you get a EPOLLHP (but I could be confused).

>> The following patch fixes this, and also appears to solve the=20=20
>> original  problem that I asked about.
>
> I wanted to test it with a few libraw1394 based programs... but=20=20
> haven't yet.  Stay tuned. :-/

OK.

>
>> I still don't see how handle->mode.fw.ioctl_fd is fixed up, but at=20=20=
=20
>> least the parts of the stack I am using now work after a device=20=20
>> removal.
>
> Right, it's a bug.  The old code which used the local node's fd in=20=20
> these places was already wrong in this regard, but my change which=20=20
> introduced the ioctl_fd (so that libraw1394 is able to work with=20=20
> device type dependent file permissions policies) made it worse in=20=20
> the case of buses with more than two accessible nodes.
>
> It seems that handle_lost_device() should switch to a new ioctl_fd=20=20
> when necessary.  And as an optimization, the local node's device=20=20
> file, if accessible, should be preferred as ioctl_fd.

Sounds correct to me; I wasn't 100% clear how that code was intended=20=20
to work.

>> The change to "struct epoll_event ep[32] =3D {};" makes the compiler=20=
=20=20
>> zero out the array which makes debugging easier.
>
> Do we need that in release code?

No.

> Even in the debugging case, ep[]'s contents can and should be looked=20=20
> at in the light of epoll_wait's return code.

Yeah -- it just makes it easier to see what's actually stuffed in the=20=20
array; since the array is on the stack, you can have all sorts of=20=20
confusing stuff in it. Probably mostly a problem because I am still=20=20
familiarizing myself with how this all works.

In any case, it is not important - just left over from when I was=20=20
trying to figure out what was going on.

> BTW, diff's option -p a.k.a. --show-c-function makes nice diffs for=20=20
> review on mailinglists.

Ok -- I'll keep that in mind for future patches.

Best regards,

B.J. Buchalter
=09





