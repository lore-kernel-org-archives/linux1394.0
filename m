Message-Id: <200408071040.i77AenuN020223@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Little question about PhyUpperBound
In-Reply-To: <410E2F5C.6080109@gmx.ch>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug  7 03:41:15 2004
Content-Type: TEXT/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: dave.mueller@gmx.ch

On  2 Aug, David M=FCller wrote:
> I'm wondering what is/was the intention behind the write to the
> "PhyUpperBound" register around line 2509 in "ohci1394.c"?

The OHCI spec does not define a hardware-initialized value of the
register, therefore it is obviously sensible to set it explicity
if phys_dma!=3D0.

By the way, the OHCI spec says, "The PhysicalRequestFilter bits
shall be set by writing a one to the corresponding bit in the
PhysicalRequestFilterHiSet or PhysicalRequestFilterLoSet address.
They shall be cleared by writing a one to the corresponding bit
in the PhysicalRequestFilterHiClear or
PhysicalRequestFilterLoClear address." Thus, shouldn't it rather
read as follows?

--- ohci1394.c  (revision 1233)
+++ ohci1394.c  (working copy)
@@ -2508,8 +2508,8 @@
                                reg_write(ohci,OHCI1394_PhyReqFilterLoSet, =
0xffffffff);
                                reg_write(ohci,OHCI1394_PhyUpperBound, 0xff=
ff0000);
                        } else {
-                               reg_write(ohci,OHCI1394_PhyReqFilterHiSet, =
0x00000000);
-                               reg_write(ohci,OHCI1394_PhyReqFilterLoSet, =
0x00000000);
+                               reg_write(ohci,OHCI1394_PhyReqFilterHiClear=
, 0xffffffff);
+                               reg_write(ohci,OHCI1394_PhyReqFilterLoClear=
, 0xffffffff);
                        }
=20
                        DBGMSG("PhyReqFilter=3D%08x%08x",
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-- =3D--- --=3D=3D=3D
http://arcgraph.de/sr/




