Content-Class: urn:content-classes:message
MIME-Version: 1.0
Subject: Re: race in ohci1394 - patch
Message-ID: <31DD4FA2CFF44C48948829E84CFCDCA068E183@exnsw2-syd.nexus.csiro.au>
From: <Keith.Bengston@csiro.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul  6 16:11:13 2004
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

tgriggs@ke wrote:
> Could this affect isoch write as well?

The IsoTx code is separate from the IsoRx code, so the patch won't change a=
ny aspect of IsoTx. In the IsoTx code there are quite a few instructions be=
tween the update of Z and the subsequent setting of the Wake bit, so it is =
unlikely that the processor could sufficiently re-order the writes to creat=
e a problem. However, you can make absolutely sure it doesn't by putting a =
write memory barrier before the Z update in the Tx code, as shown below.

If that doesn't work and you still want to track the problem down, you coul=
d add some monitoring that allows you to see the state in which your OHCI i=
nterfaces end after the failure. The way I did that is with code in ohci139=
4.c that adds entries to /proc/bus/ieee1394 showing the contents of the key=
 OHCI registers for each interface card.=20

Sounds like my app is similar to yours, except I have five IsoRx handles, n=
o IsoTx. I used to find it took a day or so continuous running before anyth=
ing failed.

yours
Keith

diff -Naur linux-2.4-vanilla/ohci1394.c linux-2.4/ohci1394.c
--- linux-2.4-vanilla/ohci1394.c        Tue Jul  6 08:37:18 2004
+++ linux-2.4/ohci1394.c        Wed Jul  7 08:43:46 2004
@@ -832,6 +832,7 @@
                        DBGMSG(ohci->id,"Waking transmit DMA ctx=3D%d",d->c=
tx);
                }
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20
+                wmb();
                /* do this always, to avoid race condition */
                reg_write(ohci, d->ctrlSet, 0x1000);
        }




