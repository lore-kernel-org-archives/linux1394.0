Message-ID: <4589B9DE.5070406@s5r6.in-berlin.de>
Date: Wed, 20 Dec 2006 23:31:58 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/4] Add device probing and sysfs integration.
References: <20061220005831.GD11746@devserv.devel.redhat.com>
In-Reply-To: <20061220005831.GD11746@devserv.devel.redhat.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

(cutting off lkml)

Kristian H=F8gsberg wrote:
> +	/* FIXME: This simple bus management unconditionally picks a
> +	 * cycle master if the current root can't do it.  We need to
> +	 * not do this if there is a bus manager already.  Also, some
> +	 * hubs set the contender bit, which is bogus, so we should
> +	 * probably do a little sanity check on the IRM (like, read
> +	 * the bandwidth register) if it's not us. */

We have to check whether the IRM is 1394a compliant, like the mainline
stack does.

What the mainline stack does not do [yet, because all the other bugs and
mindnumbing maintenance duties got in my way] either is to properly
check for presence of a BM and then retreat from BM-like IRM duties. In
this case my opinion is that this little BM check already raises the bar
to a level which is so near to BM contention that we could just do the
little extra step and make the local node a BM contender.

> +	else if (root->config_rom[2] & bib_cmc)
> +		/* FIXME: I suppose we should set the cmstr bit in the
> +		 * STATE_CLEAR register of this node, as described in
> +		 * 1394-1995, 8.4.2.6.  Also, send out a force root
> +		 * packet for this node. */
> +		new_irm_id =3D -1;

The spec is thoroughly confused about that. Of course the IRM or BM has
to write to STATE_SET --- not to STATE_CLEAR --- to switch bits in
STATE_{CLEAR,SET} on. However the 1394a-2000 amendment to clause
8.3.2.2.1 has a wording which sounds like a node which has CMC=3D1 in the
bus info block has to switch its cmstr bit in STATE_{CLEAR,SET} on by
itself when appropriate. But it is not entirely clear whether it's
really expected from the node or rather from the IRM/BM.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- =3D=3D-- =3D-=3D--
http://arcgraph.de/sr/



