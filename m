Content-Class: urn:content-classes:message
MIME-Version: 1.0
Subject: race in ohci1394 - patch
Message-ID: <31DD4FA2CFF44C48948829E84CFCDCA068E17D@exnsw2-syd.nexus.csiro.au>
From: <Keith.Bengston@csiro.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul  5 16:30:00 2004
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I think there a race in the ohci1394.c code which services interrupt reques=
ts from Isohronous Receive contexts. The symptom I see is that IsoRx contex=
ts occasionally stop by themselves and the application gets no further data=
 until the device is closed and re-opened. After the problem occurs, I find=
 the context control register has run=3D1,wake=3D0,dead=3D0,active=3D0.

The ohci1394 1.1 spec indicates that when appending to a running context, t=
he Z field update has to be done before setting the Wake bit (section 3.2.1=
.2). If the Wake bit were to be set before the Z update, and if the hardwar=
e happened to be looking at those bits at just the wrong time, it is possib=
le for the hardware to clear the Wake bit and find Z not updated (figure 3.=
3). This would cause the hardware to clear the active bit in the context co=
ntrol register, and stop receiving new data. Since the wake bit would be cl=
ear, the context would not re-awaken when new data was received. No further=
 interrupts would be generated, and everything would stop.=20=20

I think the problem is due to out-of-order writes of the Z update and the W=
ake bit, as seen from the point of view of the ieee1394 interface hardware.=
 The patch below shows a single line change to the "insert_dma_buffer" rout=
ine that seems to fix the problem. The 2.4 kernel code and the 2.6 code are=
 itentical in this area.

yours
Keith

diff -Naur linux-2.4-vanilla/ohci1394.c linux-2.4/ohci1394.c
--- linux-2.4-vanilla/ohci1394.c        Tue Jul  6 08:37:18 2004
+++ linux-2.4/ohci1394.c        Tue Jul  6 08:43:21 2004
@@ -2496,6 +2496,10 @@
        idx =3D (idx + d->num_desc - 1 ) % d->num_desc;
        d->prg_cpu[idx]->branchAddress |=3D le32_to_cpu(0x00000001);
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=
=20=20=20=20=20
+        /* To avoid a race, ensure 1394 interface hardware sees the insert=
ed
+         * context program descriptors before it sees the wakeup bit set. =
*/
+        wmb();
+
        /* wake up the dma context if necessary */
        if (!(reg_read(ohci, d->ctrlSet) & 0x400)) {
                PRINT(KERN_INFO, ohci->id,




