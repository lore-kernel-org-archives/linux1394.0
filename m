content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: missing le32_to_cpu
Message-ID: <0F88EBFA1ECDAB429C6E2500803A109611CE43@exchange.ttcdas.com>
From: "Alberto Perez" <APerez@TTCDAS.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 22 11:26:09 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

File ohci1394.c
Function ohci_iso_recv_bufferfill_task
Lines. 1) u16 xfersstatus =3D im->status >> 16;
          2) u16 rescount =3D im->status & 0xFFFF;
Regards,
Al



