Message-ID: <4B1D15DD.5030107@s5r6.in-berlin.de>
Date: Mon, 07 Dec 2009 15:49:01 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: BUG? a possible bug for the absence of memory barrier
References: <2014bcab0912070610q440c28adraca3292a31a2da6e@mail.gmail.com>
In-Reply-To: <2014bcab0912070610q440c28adraca3292a31a2da6e@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?7ZmN7IugIHNoaW4gaG9uZw==?= <hongshin@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

=ED=99=8D=EC=8B=A0 shin hong wrote:
> We often allocate an object, initialize it,
> and then link it to a data structure so that any thread can access the ob=
ject.
>=20
> For this pattern of programming, it seems to be necessary that
> memory barrier should confirm that the initializations and the linking
> to global data structures are not disordered by CPU or compilers.

To add an entry to a shared linked list, accesses to the linked list
need to be serialized, for example by means of a spinlock.  Otherwise, a
reader of the list may get to see an incomplete update of the list by a
concurrent writer.

Locks on the other hand have memory barrier characteristics.  See
Documentation/memory-barriers.txt, section "Locking Functions".  The
lock which we use to ensure consistency of the list is thus an implicit
memory barrier after the accesses which pertain to initialization of a
newly added list entry.

> For example, new_fragment() at drivers/ieee1394/eth1394.c of Linux 2.6.32
> has the following code:
>=20
>           976         new =3D kmalloc(sizeof(*new), GFP_ATOMIC);
>           977         if (!new)
>           978                 return -ENOMEM;
>           979
>           980         new->offset =3D offset;
>           981         new->len =3D len;
>           982
>           983         list_add(&new->list, lh);
>=20
> By compilers and CPU, 983 might be executed earlier than 980 or 981.
> In that situation, if there is other concurrent thread which iterates
> the list might read uninitialized value on the newly linked objects.

This code is part of a section which is protected by pdg->lock.

There would only be a problem (but then even bigger than one of
initialization vs. list_add ordering) if a context traverses the list
without having taken pdg->lock.

(The code which you looked at is stylistically badly written, hence no
wonder that it is unclear whether it really is SMP safe.  It is also
reportedly buggy, but not in the way that you suspected it to be.)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--=3D =3D=3D-- --=3D=3D=3D
http://arcgraph.de/sr/



