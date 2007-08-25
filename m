Date: Sat, 25 Aug 2007 10:40:42 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Add ref-counting for sbp2 orbs.
In-Reply-To: <1187996398981-git-send-email-krh@redhat.com>
Message-ID: <tkrat.4488cc784faf0486@s5r6.in-berlin.de>
References: <1187996398981-git-send-email-krh@redhat.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On 24 Aug, Kristian H=F8gsberg wrote:
> @@ -335,13 +346,27 @@ complete_transaction(struct fw_card *card, int rcod=
e,
...
> +	spin_lock_irqsave(&card->lock, flags);
> +
> +	if (orb->rcode =3D=3D -1)
> +		orb->rcode =3D rcode;
> +	if (orb->rcode !=3D RCODE_COMPLETE) {
>  		list_del(&orb->link);
> -		spin_unlock_irqrestore(&card->lock, flags);
>  		orb->callback(orb, NULL);
>  	}
> +
> +	spin_unlock_irqrestore(&card->lock, flags);
> +
> +	kref_put(&orb->kref, free_orb);
>  }
...


From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: firewire: fw-sbp2: always enable IRQs before calling command ORB c=
allback

On noncoherent architectures, orb->callback =3D=3D complete_command_orb will
memcpy the whole SCSI command buffer for READ-like SCSI commands.  It is
therefore friendlier to enable IRQs before the call, like before patch
"Add ref-counting for sbp2 orbs".

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/fw-sbp2.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

Index: linux/drivers/firewire/fw-sbp2.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- linux.orig/drivers/firewire/fw-sbp2.c
+++ linux/drivers/firewire/fw-sbp2.c
@@ -361,11 +361,12 @@ complete_transaction(struct fw_card *car
 		orb->rcode =3D rcode;
 	if (orb->rcode !=3D RCODE_COMPLETE) {
 		list_del(&orb->link);
+		spin_unlock_irqrestore(&card->lock, flags);
 		orb->callback(orb, NULL);
+	} else {
+		spin_unlock_irqrestore(&card->lock, flags);
 	}
=20
-	spin_unlock_irqrestore(&card->lock, flags);
-
 	kref_put(&orb->kref, free_orb);
 }
=20

--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D =3D--- =3D=3D--=3D
http://arcgraph.de/sr/




