Message-ID: <404B1458.8070807@bitplanet.net>
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
References: <20040301041558.GJ1078@phunnypharm.org>	 <40438FC3.60009@bitplanet.net> <20040301201152.GD1078@phunnypharm.org>	 <40439D45.1040900@bitplanet.net> <20040301202646.GG1078@phunnypharm.org>	 <404A1C27.6060401@bitplanet.net> <1078633886.2625.62.camel@kino.dennedy.org>
In-Reply-To: <1078633886.2625.62.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  7 04:40:02 2004
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Ben Collins <bcollins@debian.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, dmaas@dcine.com

Dan Dennedy wrote:
> On Sat, 2004-03-06 at 13:44, Kristian H=C3=B8gsberg wrote:
>=20
>> Ok, so here's a first snapshot of a userspace audio streamer, based
>> on the new raw-iso api.
>>=20
>> http://bitplanet.net/libiec61883-0.1.0-tar.gz
>=20
> to others, the correct URL is=20
> http://bitplanet.net/libiec61883-0.1.0.tar.gz

Thanks!

>> I wasn't sure wether to call this libiec61883 or just libamdtp.
>> I've split out the packetization and timestamp logic out so it
>> should be usable for mpeg2 and dv transmission as well, but for now
>> it's just audio.  Also there is no IEC61883-1 plug implementation
>> and it is transmission only, but I was thinking that we could put
>> this in Subversion on linux1394.org and then take it from there.
>
> Great. I have been reviewing it and looking in particular at the=20
> packetization stuff to see what it means for DV and MPEG--I need more
> time on that as it is quite different from what we have used.

I think it should be possible to use the general packetizer to control=20
flow and timestamps.  I've tried to use the IEC61883-1 terms as much as=20
possible:

	data block: this is the smallest unit of data that can be sent,			for=20
amdtp it is a sample for each audio channel, for dv it is a 		block of=20
480 bytes out of a dv frame.

	data block size (dbs): the number of quadlets per data block, 			for=20
audio this typically equals the number of channels (1 			quadlet per=20
sample) for dv this is fixed 120 (480 / 4)

	data block counter (dbc): a running continuity counter for data=20=09=20
blocks, it is incremented by the number of data blocks you send.  	For=20
dv it's always incremented by 0 or 1, but audio transmission 	typically=20
sends several data blocks in a packet.

	syt_interval: the interval in dbc with which you timestamp iso 			packets

The packetizer is initialized with rate (data blocks per second), dbs=20
and syt_interval.  For PAL dv, where you have 25fps and 300 packets per=20
frame you get rate =3D 25 * 300, dbs =3D 120 and syt_interval =3D 300 (only=
=20
the first packet is timestamped).

	packetizer_init(&dv->ptz, IEC61883_FMT_DV,
	                DV_PAL, 25 * 300, 120, 300);

And you then use the packetizer to fill the cip header

	nblocks =3D packetizer_fill_cip_header(&dv->ptz, packet);

and nblocks gives the number (0 or 1) of data blocks to put in the payload.

> In the meantime, let's address a few items. First, licensing. You
> used the GPL2 version of COPYING. Did you give intentionally choose
> GPL over LGPL? I prefer LGPL for this, but I plan to include Dan
> Maas' MPEG and DV transmission code, and I believe at one time has
> stated a preference for GPL. (Currently, the mpeg transmission code
> is C++ and will require some substantial rework, so it will come
> later than sooner.) So, I hope Dan can respond with his opinion.

I did mean to release this under LGPL, but the autotools defaulted to=20
GPL2.  I can agree to GPL, but I too prefer LGPL.

> Secondly, I would like to establish a standard prefix for all
> external symbols. You used amdtp_, which is rather fitting, but dv_
> is used by libdv and mpeg2_ by libmpeg2. It could be iec61883_ or
> iec1394_ to reinforce the 1394-based nature of it?

Sure, this is an early release, and I didn't think much about prefixes=20
and such.  I agree we should have a common prefix for all functions and=20
structs defined by the library.

But iec1394 is confusing - iec is a standardizing organization like=20
ieee, so you'ld think we were referring to standard number 1394 from iec=20
:)  Maybe just fw_dv, fw_mpeg2, and maybe fw_audio?  Actually I think i=20
just prefer iec61883_dv etc. - it's a long prefix, but it's the most=20
precise.

> Third, I saw your comments in ChangeLog. I would like to add an
> automake dist-hook so it will perform a 'svn log > ChangeLog' for
> inclusion in distribution tarballs.

Yep, that's a great idea.

> My plug code will drop in rather cleanly after renaming. The DV and
> MPEG capture code will be very easy to integrate as well--just need
> to settle on the licensing and name prefix and add callback
> parameters.

Sounds good, thanks for the feedback!

Kristian



