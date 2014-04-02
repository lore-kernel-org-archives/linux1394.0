Date: Wed, 2 Apr 2014 21:42:55 +0200
From: Adrian Knoth <adi@drcomp.erfurt.thur.de>
Subject: Re: [FFADO-devel] [alsa-devel] [PATCH 05/44] firewire-lib: Add
	support for MIDI capture/playback
Message-ID: <20140402194255.GZ12365@ltw.loris.tv>
References: <1395400229-22957-1-git-send-email-o-takashi@sakamocchi.jp>
	<1395400229-22957-6-git-send-email-o-takashi@sakamocchi.jp>
	<533C6510.7000605@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <533C6510.7000605@ladisch.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: alsa-devel@alsa-project.org, tiwai@suse.de, perex@perex.cz, ffado-devel@lists.sf.net, linux1394-devel@lists.sourceforge.net

On Wed, Apr 02, 2014 at 09:29:20PM +0200, Clemens Ladisch wrote:

> > +		len =3D b[0] - 0x80;
> > +		if ((len > 1) &&  (3 < len) && (s->midi[port]))
>=20
> This condition is true only for len=3D=3D2.

I don't know if len can be larger than 3. If so, the condition requires
len to be at least 4.


Just my =E2=82=AC0.02

--=20
mail: adi@thur.de  	http://adi.thur.de	PGP/GPG: key via keyserver




