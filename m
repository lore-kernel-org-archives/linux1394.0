From: Hugo Villeneuve <hvilleneuve@cvds.com>
Subject: Re: amdtp streaming problem
Message-Id: <20040420092444.1eca543f.hvilleneuve@cvds.com>
In-Reply-To: <05B4910E0216D411B14F00508B6A67A904537039@renexch5.rennes.thmulti.com>
References: <05B4910E0216D411B14F00508B6A67A904537039@renexch5.rennes.thmulti.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 20 06:26:02 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

	From what you describe, I think we may have the same problem. But, if the =
amdtp driver suffered from unsufficient
 packet feeding, my guess is that I should see a message like "sample under=
flow" (which I have seen in the past, but not this time). Anyway, thank-you=
 for the workaround.

	Hugo.

On Tue, 20 Apr 2004 09:54:47 +0200
Henry Jean-Baptiste <jean-baptiste.henry@thomson.net> wrote:

> Hello Hugo,
>=20
> I am not sure that I will answer your question completely, because what I
> had done with amdtp was a bit quick-and-dirty, and the issues I went into
> were solved by a low-level guy, and that's not my case so I will try to
> explain as much as possible.
> Anyway, I have a small audio sender using amdtp module. This sender recei=
ves
> packets from an IP socket and just transmits them on 1394. When no packets
> arrive, the amdtp is closed, when some packets arrive the amdtp is opened
> and used (the famous "write" call). When no more packets arrive, the amdtp
> is closed.
>=20
> What we did is to protect the "write" and "close" functions by alarms. He=
re
> is a sample of code :
>=20
> In the sending audio function :
>=20
>   /* TimeOut Alarm set because write is blocking */
>   previous =3D signal( SIGALRM, timeoutWrite );
>   alarm( 1 );
>   /* Send the data to the AMDTP driver */
>   ret =3D write( amdtpFileDesc, pcmData, length );
>   alarm( 0 );
>   signal( SIGALRM, previous );
>=20
>=20
> In the close amdtp function :
>=20
>   /* TimeOut Alarm set because close is blocking !!! */
>   previous =3D signal( SIGALRM, timeoutClose );
>   alarm( 1 );
>   /* Close the 1394 AMDTP device */
>   close( amdtpFileDesc );
>   alarm( 0 );
>   signal( SIGALRM, previous );
>=20
> Basically I have only the audio sending process running on my machine tha=
t's
> why we used the "signal" facility.
> What happens here is that when the write is stuck, the close call will al=
so
> be stuck, and that surprised me because it is supopsed to be a very simple
> call that always succeeds (well I was thinking that before :).
> The timeoutWrite and timeoutClose functions are just for me to make a log=
 on
> screen and adjust some parameters. This solution allows me to recover from
> the blocking, so my application can reopen and use the amdtp immediately
> after, automatically.
>=20
> Finally, my guess is that the write blocking was caused by unsufficient
> packet feeding from my IP socket. That's why I am not sure that my issue =
is
> related to yours.
>=20
> That was my 2 cents !
> I hope I was not to unclear.
>=20
> Cordially
>=20
> Jean-Baptiste
>=20
>=20
> -------------------------------------------------------
> This SF.Net email is sponsored by: IBM Linux Tutorials
> Free Linux tutorial presented by Daniel Robbins, President and CEO of
> GenToo technologies. Learn everything from fundamentals to system
> administration.http://ads.osdn.com/?ad_id=3D1470&alloc_id=3D3638&op=3Dcli=
ck
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel


--=20
------------------------------------
 Hugo Villeneuve
 Concepteur de produits, mat=E9riel /
 Product developer, hardware

 CVDS Inc.
 (514) 426-7879 ext.242
 hvilleneuve@cvds.com
 www.cvds.com
------------------------------------



