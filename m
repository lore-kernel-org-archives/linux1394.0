Subject: Re: 2.5.67-mm3: Bad: scheduling while atomic with IEEE1394 then
	hard freeze ( lockup on CPU0)
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1050541342.1903.2387.camel@stevek>
References: <20030416000501.342c216f.philippe.gramoulle@mmania.com>
	<20030415160530.2520c61c.akpm@digeo.com>
	<20030416004933.GI16706@phunnypharm.org>
	<20030416184528.19c20372.philippe.gramoulle@mmania.com>
	<1050514375.589.1843.camel@stevek>
	<20030417003031.2b603167.philippe.gramoulle@mmania.com>
	<1050536111.1899.2246.camel@stevek> 
	<20030417015209.1da13235.philippe.gramoulle@mmania.com> 
	<1050541342.1903.2387.camel@stevek>
Message-Id: <1050541758.1899.2394.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 18:10:11 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Philippe =?ISO-8859-1?Q?Gramoull=E9?= <philippe.gramoulle@mmania.com>, Ben Collins <bcollins@debian.org>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

Oops, my bad.  The patch has a little bug (I don't currently have a 2.5
kernel to compile against).

Remove any lines that set retval in PHY_test_packet().  That function
doesn't return anything anyway so there is no need to set retval which
isn't defined.


On Wed, 2003-04-16 at 18:02, Steve Kinneberg wrote:
> On Wed, 2003-04-16 at 16:52, Philippe Gramoull=E9 wrote:
> >=20
> >   | If this message repeats rapidly under recent 2.5.*, then there is a
> >   | problem with initiating a bus reset and forcing the local node to be
> >   | root.
> >=20
> >=20
> > Well with 2.6.57-mm3 + latest SVN checkout, it has about 1 such line pe=
r second=20
> > in my logs as soon as i turn on my DV Camcorder.
>=20
> If you're feeling brave, could you try this patch out?  In theory, it
> should send a PHY configuration packet that should clear the force_root
> bit of all other nodes except for the local node.  If this fixes the
> continuous "resetting..." message then a maybe a more generic, cleaned
> up fix is in order.  Basically, my theory is that some node (your camera
> maybe) has its force_root bit set in its PHY.  By sending this packet,
> all remote PHYs should have their force_root bit cleared and the local
> PHY's force_root bit should be set.
>=20
> >   | this problem.  Does anyone, who understands the PHY chip, know if it
> >   | automatically sends the appropriate PHY packet when this bit is set=
?  If
> >   | not, we may need to add code to send it.
> >   |=20
> >   | If anyone can answer the one question I posed above, I'd greatly
> >   | appreciate it.
> >=20
> > I'll happily let someone else answer :)
> >=20
>=20
> If this quick hack fixes this problem, then that'll answer my question.=20
> If this doesn't fix the problem, then either there is a problem with my
> little hack, or there is another problem that I can't quite figure out
> yet.
>=20
> Thanks,
> --=20
> Steve Kinneberg
> ACM Systems
> 3034 Gold Canal Drive
> Rancho Cordova, CA  95670
> Phone: (916) 463-7987
> Email: kinnebergsteve@acmsystems.com
> ----
>=20

> Index: nodemgr.c
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- nodemgr.c	(revision 867)
> +++ nodemgr.c	(working copy)
> @@ -1497,6 +1497,41 @@
>  		   &bc, sizeof(quadlet_t));
>  }
>=20=20
> +
> +static void PHY_test_packet(struct hpsb_host *host)
> +{
> +	struct hpsb_packet *packet;
> +
> +	packet =3D alloc_hpsb_packet(0);
> +	if (!packet)
> +		return;
> +
> +	packet->host =3D host;
> +	packet->header_size =3D 16;
> +	packet->data_size =3D 0;
> +	packet->expect_response =3D 0;
> +	packet->no_waiter =3D 0;
> +	packet->type =3D hpsb_raw;
> +	packet->header[0] =3D NODE_ID_TO_NODE(host->nodeid) << 24 | 1 << 23;
> +	packet->header[1] =3D ~packet->header[0];
> +
> +	packet->generation =3D generation;
> +
> +	HPSB_DEBUG("Sending PHY configuration packet (I hope)...");
> +	if (!hpsb_send_packet(packet)) {
> +		retval =3D -EINVAL;
> +		goto fail
> +	}
> +
> +	down(&packet->state_change);
> +	down(&packet->state_change);
> +	retval =3D hpsb_packet_success(packet);
> +
> +fail:
> +	free_hpsb_packet(packet);
> +}
> +
> +
>  /* We need to ensure that if we are not the IRM, that the IRM node is ca=
pable of
>   * everything we can do, otherwise issue a bus reset and try to become t=
he IRM
>   * ourselves. */
> @@ -1517,6 +1552,9 @@
>  		/* The root node does not have a valid BROADCAST_CHANNEL
>  		 * register and we do, so reset the bus with force_root set */
>  		HPSB_DEBUG("Remote root is not IRM capable, resetting...");
> +
> +		PHY_test_packet(host);
> +
>  		hpsb_reset_bus(host, LONG_RESET_FORCE_ROOT);
>  		return 0;
>  	}
--=20
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




