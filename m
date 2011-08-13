From: =?ISO-8859-1?Q?Ren=E9?= Fritz <rene@colorcube.de>
Subject: Re: [PATCH libraw1394] retry raw1394_read/write/lock/lock64 with
	delays after ack-busy
Date: Sat, 13 Aug 2011 22:20:21 +0200
Message-ID: <1498317.ocMFmz0LZQ@nano>
In-Reply-To: <20110813185405.5e627915@stein>
References: <1397386.z0JjEZQvmx@nano> <20110813174420.34d342d8@stein>
	<20110813185405.5e627915@stein>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: tps <tps@netmaster.dk>, linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>


> With this and the kernel patch, dvgrab, kdenlive, and kino work fine for =
me.

I can confirm that.

I patched libraw1394 v 2.0.6 (from ubuntu natty) used the patched kernel an=
d=20
tested with kdenlive (uses dvgrab as backend).
Capture worked and controlling the camera worked too.

Kdenlive did not always show video preview but that's another problem I thi=
nk=20
because capturing continued successful.

So capturing from my Grundig Scenos DLC 2000 works again.

Thanks very much!

Ren=E9





