content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: OHCI IsoRx DMA
Message-ID: <EDA0386667E99A4CAC673109B023D2B605E638@exnswn2-syd.nexus.csiro.au>
From: <Keith.Bengston@csiro.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 16 17:57:07 2005
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Is there a problem with IsoRx DMA when the rawiso api is used on an OHCI ca=
rd?=20

For OHCI cards, the routine ohci_iso_recv_bufferfill_task() finds completed=
 DMA buffers of received data, synchronises the processor view of the compl=
eted buffers with the hardware, then calls ohci_iso_recv_bufferfill_parse()=
 to parse the packets out of the buffers. The parsing routine parses all pa=
ckets that are in the completed buffers. Or rather, it parses all packets w=
hich start in the completed buffers. The last packet in the completed buffe=
rs may, however, run into the following buffer. And although the data there=
 will have been written by the DMA hardware, the processor view of that buf=
fer will not have been synchronised with hardware.=20

Have I understood this correctly?=20

-Keith



