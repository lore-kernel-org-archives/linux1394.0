Message-ID: <45F11BD7.5010406@jenoptik.com>
Date: Fri, 09 Mar 2007 09:33:27 +0100
From: Christian Steineck <christian.steineck@jenoptik.com>
MIME-Version: 1.0
Subject: Re: raw1394 on juju
References: <m3vehc6b2b.fsf@dinky.bitplanet.net>
In-Reply-To: <m3vehc6b2b.fsf@dinky.bitplanet.net>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

i wanted to test the new juju patches, but udev doesn't create device=20
files (/dev/fw*). Kernel prints something like:

fw_core: created new fw device fw0 (0 config rom retries)
fw_core: created new fw device fw1 (0 config rom retries)

which looks good to me. Is there something to configure for getting the=20
device files? I've looked at the code and think that these are character=20
devices with MAJOR 240 and MINOR 0..x. Is this right? When I create=20
those files, there seems to be no connected device at the libraw1394=20
layer. Does the libraw1394 (version 1.2.1 with patch from you) already=20
know how to handle the new device files? Right now i have loaded the=20
modules fw-core, fw-ohci. Do i also need to load ieee1394 and raw1394 ?

Questions over questions :o)

Thanks so far for your great work. This looks like it could fix our=20
problem with iso-recv (packet per buffer / packetsize > 4kb) in the near=20
future.

Christian

Kristian H=F8gsberg schrieb:
> Hi,
>
> I'm attaching a patch of the first, basically functional version of
> the raw1394 API implemented on the new stack.  It's a patch against
> libraw1394 SVN head as of today and depends on the kernel patch series
> I sent out earlier today.  The address range mapping hasn't been
> tested, so that probably doesn't work, and the rawiso API is still
> work in progress.
>
>=20=20=20





