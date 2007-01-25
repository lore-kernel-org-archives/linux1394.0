Message-ID: <45B9260B.2010907@s5r6.in-berlin.de>
Date: Thu, 25 Jan 2007 22:50:03 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/13] Implement gap count optimization.
References: <20070125065102.GA2840@dinky.bitplanet.net>
In-Reply-To: <20070125065102.GA2840@dinky.bitplanet.net>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian H=F8gsberg wrote:
> +	/* Now figure out what gap count to set. */
> +	if (card->root_node->max_hops > 16)
> +		gap_count =3D 63;
> +	else
> +		gap_count =3D gap_count_table[card->root_node->max_hops];
> +	if (card->gap_count =3D=3D gap_count)
> +		gap_count =3D -1;

You have to use gap_count =3D 63 also if 1394b PHYs are present. At least
if they are repeater nodes; I'm not sure about 1394b leaf nodes. 1394b
PHYs can and actually do have considerably higher repeater latencies
than 1394(a) PHYs.

Or did I miss in your code that you actually check for 1394b PHYs?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D ---=3D =3D=3D--=3D
http://arcgraph.de/sr/



