content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: [patch] rawiso buffer leak
Message-ID: <EDA0386667E99A4CAC673109B023D2B65E127B@exnswn2-syd.nexus.csiro.au>
From: <Keith.Bengston@csiro.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  6 18:36:16 2005
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dan@dennedy.org
Cc: linux1394-devel@lists.sourceforge.net

>Please help me reproduce the problem.
>How low? For DV, it seems 775 is the minimum on my system.=20

#define MAX_PACKET_SIZE 2000 /**< maximum Isoc packet len we're interested =
in.

if(raw1394_iso_recv_init(m_handle,
                isoRxHandler,
                64, //was 1024, then 512=20
                MAX_PACKET_SIZE,
                isoChan,
                -1))
    {
        //perror("raw1394_iso_recv_init");
        closeDevice();
        return -4;
    }

To make the problem really obvious, I use 64, as above. This code snippet g=
ives the app 32 pages of kernel memory, and it actively uses 31 of the page=
s (124k) in the circular buffer - a bit less than a PAL DV frame's worth of=
 buffering. I first saw the problem when using 1024, though it was rare, an=
d took a week or so for the video stream to die.

>I have 2 other DV sources I will test with (Dazzle Hollwood DV bridge
>and camcorder). And at work, we have some Canopus converters I can try
>with next week.

I'm using Canopus cards. The product name I order keeps changing, but the l=
ink has a picture of the card I'm using, or one very similar: http://www.ca=
nopus-aust.com/US/products/ADVC-50/pt_advc-50.asp

There are 5 cards simultaneously capturing DV in the PC I tested the patch =
on. Motherboards with 5 PCI slots seem to split the 5 between two separate =
PCI busses, and perhaps the PCI interrupts arrive in a 'burstier' fashion. =
Maybe this is significant - I don't see the problem with a single Canopus c=
ard in a PC with fewer PCI slots.






