Message-ID: <401CFA4A.5000501@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
Reply-To: Linux 1394 devel list <linux1394-devel@lists.sourceforge.net>
MIME-Version: 1.0
Subject: Re: raw1394 bandwidth allocation
References: <200402011253.i11Cqw6k006203@einhorn.in-berlin.de>
In-Reply-To: <200402011253.i11Cqw6k006203@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  1 05:13:03 2004
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux 1394 devel list <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:

> If any user space program for a latency-restricted application,
> sitting on top of whatever operating system, is unable to fulfil
> the restrictions --- one or both of the program or the OS are not
> useful for this kind of application. ;-)

No, since the discussion is that there could be situations where the=20
applications could not fullfill protocol requirements ( re-allocation of=20
the resources ) without the help of the OS.

I bet one would be able to prove that the bus reset handler of the=20
raw1394 will be called within 1 second in any situation, even on=20
non-realtime OS.

But I also bet you won=B4t be able to prove that this is true for an=20
application.

So from my point of view, it has to go to the kernel.

  -Arne



