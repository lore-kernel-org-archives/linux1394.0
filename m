Message-ID: <45B935F9.8070402@s5r6.in-berlin.de>
Date: Thu, 25 Jan 2007 23:58:01 +0100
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
> @@ -227,14 +230,23 @@ fw_card_irm_work(struct work_struct *work)
...
> +	if (new_irm_id > 0 || gap_count > 0) {
> +		fw_notify("phy config: new root=3D%d, gap_count=3D%d\n",
> +			  card->index, new_irm_id, gap_count);

drivers/firewire/fw-card.c:247: warning: too many arguments for format

But you fixed it later in 10/13 "Implement compliant bus management."
and we can leave it at that... :-)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D ---=3D =3D=3D--=3D
http://arcgraph.de/sr/



