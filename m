From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [patch] firewire: Try #2.1: add support for ISO resource
	management
Date: Fri, 6 Jun 2008 21:28:14 -0400
References: <200806061245.21292.jwilson@redhat.com>
In-Reply-To: <200806061245.21292.jwilson@redhat.com>
MIME-Version: 1.0
Message-Id: <200806062128.14498.jwilson@redhat.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>, Pete Zaitcev <zaitcev@redhat.com>

On Friday 06 June 2008 12:45:21 pm Jarod Wilson wrote:
> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0a->lock_data[1] =3D cpu_to_=
be32(be32_to_cpu(lout) & ~1);

I forgot! I especially wanted to point out this line. Its super-neato. :)

Take lout, flip it to cpu-ending and & it with 0, then flip it to big-endin=
g=20
and store it in lock_data[1]... Why not just 'a->lock_data[1] =3D 0;'? :)

--=20
Jarod Wilson
jwilson@redhat.com



