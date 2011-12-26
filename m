MIME-Version: 1.0
Sender: michaelcochez@gmail.com
In-Reply-To: <20111213150128.258bf8d6@stein>
References: <CALgD6Lc-E88ZdbFD_cAWYL9U3GR3Mjyi=rYY2D0LKSVxNQdwGg@mail.gmail.com>
	<20111213150128.258bf8d6@stein>
Date: Mon, 26 Dec 2011 16:34:34 +0200
Message-ID: <CALgD6Lf-t-adkP0uYwNwjSnJxJm3sZUOJpM4eK3DB4k6r8hiNw@mail.gmail.com>
Subject: Re: Error message
From: Michael Cochez <miselico@jyu.fi>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net

On 13 December 2011 16:01, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> On Dec 12 Michael Cochez wrote:
>> I see the following message in /var/log/syslog
>> "firewire_ohci: Register access failure - please notify
>> linux1394-devel@lists.sf.net"
>> I see it also appearing when the computer comes out of hibernate mode.
>
> Thank you for the report.
>
> This message tells that the FireWire controller is in a certain
> ill-defined state which the controller specification (OHCI-1394 1.1)
> allows but doesn't tell how to recover from it. =C2=A0It is about the Fir=
eWire
> bus clock temporarily not being on even though we switched it on, and
> therefore some chip registers malfunction.
>
> A while ago we added the "please notify us" log message because we wanted
> to learn whether any controllers exist in reality which suffer from this
> condition, and what actual problems follow from it.
>
> Which chip is this, according to "lspci -nn | grep 1394"?

0b:00.0 FireWire (IEEE 1394) [0c00]: O2 Micro, Inc. OZ600 1394a-2000
Controller [1217:11f7] (rev 05)

>There were
> several reports lately about an combined FireWire + SDHC controller from
> O2 Micro which shows this message:
> https://bugs.launchpad.net/ubuntu/+source/linux/+bug/801719
> https://bugs.launchpad.net/ubuntu/+source/linux/+bug/881688
> http://marc.info/?l=3Dlinux1394-devel&m=3D132309283531423
>
> As you can see from these reports, after this message showed up in the
> log, people are typically unable to use FireWire devices, or the PC may
> not wake up from hibernation anymore even if no FireWire device was ever
> attached.
>
> If you currently do not use any FireWire device, you should probably look
> into blacklisting the firewire-ohci kernel module so that is not loaded
> during boot --- just to eliminate whatever risk there might be that your
> PC does not wake up too on a bad occasion. =C2=A0How to configure this de=
pends
> somewhat on your distribution. =C2=A0(I have not been using distributor k=
ernels
> myself for a long time now, hence I am not familiar with these
> configuration details).

Anyone a hint for ubuntu linux? I do not use any FireWire devices, but
do not have any problems waking up from hibernate mode either.

> Another controller which is known to emit this message is the FireWire
> part of the Pinnacle MovieBoard, which is probably based on a comparably
> old Fujitsu FireWire part. =C2=A0But firewire-ohci typically sent a whole=
 storm
> of such messages when having to deal with the MovieBoard, and had a
> tendency to hang the entire system then. =C2=A0Current kernels therefore =
don't
> enable that controller anymore, until somebody gets around to implement a
> handler for this "register access failure" condition.
> --
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D-=3D=3D =3D=3D-- -=3D=3D-=3D
> http://arcgraph.de/sr/

Kind regards,
Michael

