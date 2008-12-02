Date: Tue, 2 Dec 2008 02:08:02 +0100
Subject: ISO channel allocation in libraw1394 with Juju
Message-ID: <20081202010802.GK2348@ltw.loris.tv>
MIME-Version: 1.0
From: adi@drcomp.erfurt.thur.de (Adrian Knoth)
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi!

We have a function in FFADO to find (and allocate) a free ISO channel:

    for (c =3D 0; c < 63; c++) {
        if (raw1394_channel_modify (m_handle, c, RAW1394_MODIFY_ALLOC) =3D=
=3D 0) {
            break;
        }
    }
    /* go on with c, the new iso channel */

On the old stack, three subsequent calls to this function deliver the
ISO channels 0, 1 and 2. Running on the new stack, the first two calls
give 0 and 1, but the third call presents 0 again.

In other words, the raw1394_channel_modify succeeds for channel 0, then
fails (thus giving iso channel 1) and then succeeds again.

Is this a bug in the fw layer of libraw1394 or is it intended behaviour?


--=20
mail: adi@thur.de  	http://adi.thur.de	PGP/GPG: key via keyserver

Gesundheit? - Was n=FCtzt einem Gesundheit, wenn man sonst ein Idiot ist?
                                                    (Theodor W. Adorno)



