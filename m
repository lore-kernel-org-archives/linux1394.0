Subject: Re: rawiso 2.4 backport / ioctl stuff
Message-ID: <OF37F3E482.3CBE9A59-ONC1256CDD.007061BA@guardianit.se>
From: "Mathias Sundman" <Mathias.Sundman@sungard.se>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  2 12:52:14 2003
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

> I've now back-ported the rawiso API to the linux-2.4 branch. So, you
> should be able to use rawiso with either the latest linux-2.4 rev or
> the latest trunk rev (both cases also require the latest libraw1394
> rev).

Just wanted to let you know that I=B4ve tested your backport of rawiso.

Now i=B4m running my dvts-clone on kernel 2.4.20 with linux1394-rev810
2.4 bransch and libraw-rev103. It=B4s working fine with both raw1394
reception and transmission, aswell as transmitting with dv1394.

Also, with this kernel and version of ieee1394 drivers it seems much
more stable over bus resets. I=B4ve pulled my cables in and out during
transmission about 50 times now, and have only got stuck in "In Bus
Reset" once. On 2.5.59 with linux1394-rev-758 it happend about one
time out of five.

Thanks for the backport. I was a bit sad about having to use a 2.5
kernel, bacause it made it impossible for me to put my software
on a bootable floppy (Not enough room for a 2.5 kernel). Now I can do
that again...


> I am planning to hold off further rawiso development for a while, so
> that I can get libiec61883 off the ground, and sync the 2.4 branch a
> little better.

Okey, what will libiec61883 contain? Will it have a dv1394 version
written on top of rawiso?


Btw, handling bus resets in dv1394, with raw1394 worked fine.

/Mathias





