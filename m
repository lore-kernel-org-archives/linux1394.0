Message-Id: <20041225.010404.130242971.ppercot@free.fr>
Subject: Re: A solution for bus resets
From: Patrick Percot <ppercot@free.fr>
In-Reply-To: <1103902547.3839.16.camel@kino.dennedy.org>
References: <20041213.082657.112626482.ppercot@free.fr>
	<1103902547.3839.16.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 24 16:05:02 2004
Content-Type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Fri, 24 Dec 2004 10:35:47 -0500, Dan Dennedy <dan@dennedy.org> wrote

> On Mon, 2004-12-13 at 08:26 +0100, Patrick Percot wrote:
> > +		interruptible_sleep_on_timeout(&reset_wait_queue, 0.2 * HZ);
>=20
> This call is deprecated. In my working copy, I replaced it with
>=20
> wait_event_interruptible_timeout(reset_wait_queue, 0, HZ/20);
>=20
> Can you see if that works ok for you because I have not determined a
> reliable test case for this in my environment?
>=20

As Stefan suggested, I moved my code back to nodemgr.c, considering that
ohci1394.c has  nothing to  do with  this delay problem.  I do  not have
noticed problems while plugging and unplugging my disk enclosure.=20

HZ/20 does not work for my hardware. HZ/10 works fine.

But, there is a bad news. It  does not work under 2.6.9 kernel, it works
only under 2.4.28. Do you have an idea ?


I am using a 2.4.28 kernel, because processes launched under Emacs (Java
compiler,  LaTeX processor,  ...)  are  approximatively 10  or  20 times
slower and are much more CPU greedy under 2.6.9 than under 2.4.28, and I
have not discovered the reason (I have not searched yet :).


=C0+
PP
--=20
NE MANGEZ PAS DE FOIE GRAS : http://www.stopgavage.com

Groupe Morbihannais d'Utilisateurs de Logiciels Libres http://www.tuxbihan.=
org
GPG fingerprint =3D 1A4F E154 3D2C A20E E4CA  A543 7951 C5C2 E44A A0B5

Patrick Percot.



