content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: Is this an issue?
Message-ID: <0F88EBFA1ECDAB429C6E2500803A109611CDBB@exchange.ttcdas.com>
From: "Alberto Perez" <APerez@TTCDAS.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 13 14:24:02 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: John Roach <JRoach@TTCDAS.com>

f
Consider the following code fragment within the function ohci_iso_recv_init

		/* iso->irq_interval is in packets - translate that to blocks */
		/* (err, sort of... 1 is always the safest value) */
1		recv->block_irq_interval =3D iso->irq_interval / recv->nblocks;
2		if(recv->block_irq_interval < 1)
3			recv->block_irq_interval =3D 1;
4		else if(recv->block_irq_interval*4 > recv->nblocks)
5			recv->block_irq_interval =3D recv->nblocks/4;

if recv->block_irq_interval =3D=3D 1 after executing 1 and recv->nblock =3D=
=3D 3 them
recv->block_irq_interval  =3D=3D 0 after executing 5

Now,calling ohci_iso_recv_program with recv->block_irq_interval  =3D=3D 0 w=
ill generate a divide by 0
in instruction=20
		/* interrupt on last block, and at intervals */
		if (blk =3D=3D recv->nblocks-1 || (blk % recv->block_irq_interval) =3D=3D=
 0) {
Thanks,
Al




