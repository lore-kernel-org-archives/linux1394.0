Message-Id: <20041216.095924.48534840.ppercot@free.fr>
Subject: Re: A solution for bus resets
From: Patrick Percot <ppercot@free.fr>
In-Reply-To: <41C04B80.2090203@s5r6.in-berlin.de>
References: <20041213.082657.112626482.ppercot@free.fr>
	<41C04B80.2090203@s5r6.in-berlin.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 16 01:06:00 2004
Content-Type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Wed, 15 Dec 2004 15:34:40 +0100, Stefan Richter <stefanr@s5r6.in-berlin.de> wro=
te

Resending this  mail previously sent 18  hours ago: I think  it has been
dropped or that it is stalled on a MTA somewhere on the road :)

Thanks Stefan for your architectural cursus.=20



Hi Stefan,

>
[..Zapp=E9 69 lignes et 3379 caract=E8res..]
>

I have read  your mail with attention. My  misunderstanding of the right
place for  modifying the source code is  due to my lack  of knowledge of
two things :

 - The ieee1394 specifications
 - The  structure   used  by  the  Linux   implementation  (link  layer,
   transaction layer, ...)=20

I had the idea (and apparently I was not the only one) that the hardware
was not  able to  answer enough  quickly. So I  tried to  introduce some
delays in the piece of code you  told me to comment the first time. When
I saw  it was  working, I  tried to place  this code  in a  more generic
place. It appears that this was an error.

I am performing other tests during each boot. Now I know that HZ/20 is a
too small  value for my  hardware. I'm trying  other values. I  will try
also to  disconnect and  reconnect my  disk enclosure to  see if  it has
problems with config ROM Queries  (with and without timers). I will keep
you informed of the results of all these tests.

I will be happy  to help solve problems, and not to to  add some ;) so I
will replace this  delay in the right place, and  if my hardware appears
to have config ROM problems too, I will add delays in nodemgr.c only.

=C0+
PP
--=20
=C0 NO=CBL, NE MANGEZ PAS DE FOIE GRAS : http://www.stopgavage.com

Groupe Morbihannais d'Utilisateurs de Logiciels Libres http://www.tuxbihan.=
org
GPG fingerprint =3D 1A4F E154 3D2C A20E E4CA  A543 7951 C5C2 E44A A0B5

Patrick Percot.



