content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: Iso receive question?
Message-ID: <0F88EBFA1ECDAB429C6E2500803A109611CE48@exchange.ttcdas.com>
From: "Alberto Perez" <APerez@TTCDAS.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 29 12:16:13 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Both ohci_iso_recv_packetperbuf_task and ohci_iso_recv_bufferfill_task func=
tions have the following instruction:

/*reset the DMA descriptor */
im->status =3D recv->buf_stride;

This instruction seems to be a nop since the buffer descriptor status is co=
rrectly set during the release of the buffer in function ohci_iso_recv_rele=
ase_block.
So, should I delete the instruction or just correct the endianess?=20
Thanks for the advise,
Al




