Subject: Re: Minimize the latancy of DVTS
Message-ID: <OF5B90FEBB.F17D72A2-ONC1256CBF.004CD719@guardianit.se>
From: "Mathias Sundman" <Mathias.Sundman@sungard.se>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 31 06:25:03 2003
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

> > 2) Skip the whole frame-oriented model, and just use a buffer with a
> > minimum required amount of CIP packets within it.
>
> You can do that with rawiso. The buffer can be as small as 2 packets
> (or 1 page of memory). Naturally you must worry about overflow, so I'd
> recommend a buffer no smaller than 50-100 packets.

> > Is there a new version of dv1394 that uses the new generic ISO API,
> > that I could base my code on?
>
> I have programs for transmitting and receiving DV with the new generic
> API. I haven't had time to release these as a package, so I'll just
> send you the sources via private email.

Thanks for the code Dan. That was exactly what I needed to get started.
However, getting these new features up and running wasn=B4t as easy as I
had expected. First I tried to get a 2.4.20 kernel system running, but
that didn=B4t work with the latest revision of trunk, so I reverted to
rev756, and that seemed to compile fine in 2.4 but then I ran into other
problems, but now finally I have a 2.5.59 system with rev758 up and
running. One little issue though, I had to remove the line

include $(TOPDIR)/Rules.make

from the Makefile. Rules.make didn=B4t seem to exist in the 2.5 kernel
source tree.


But, that wasn=B4t the real issue. I=B4ve been tring to get your dvin/dvout
programs to work. In dvin.c I just had to change the number of packets
per frame to 300 instead of 250 to get it to work with PAL, then it
worked just fine. Dvout was harded though. I just couldn=B4t get it to
work, so I tried the old dv1394 interface instead and that worked fine.

Now, finally I=B4ve found the problem, but I don=B4t understand why, that=
=B4s
what I want you to tell me =3D)

When dvout.c sets byte[0] of the CIP header, it does that with this
command:

data[0] =3D raw1394_get_local_id(handle);

This results in that data[0] =3D 0xc0! Why?!

When I use dv1394 to transmit it sets data[0] =3D 0x00, so I simply
tried to staticly set data[0]=3D0 in dvout.c, and then it worked.

So why question is, why does raw1394_get_local_id(handle) return
wrong value? Or if that is the correct value, why isn=B4t that working?


/Mathias

SYSTEM CONFIG:
2 IEEE1394 OHCI PCI adapters
Slackware 8.1
Kernel 2.5.59
ieee1394 rev758 trunk
libraw1394 rev102 trunk

Output of /proc/bus/ieee1394/devices
Node[01:1023]  GUID[0011060000992469]:
  Vendor ID   : `Unknown' [0x004063]
  Vendor text : `Linux OHCI-1394'
  Capabilities: 0x0083c0
  Tlabel stats:
    Free  : 64
    Total : 315
    Mask  : 0000000000000000
  Bus Options :
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
  Host Node Status:
    Host Driver     : ohci1394
    Nodes connected : 2
    Nodes active    : 2
    SelfIDs received: 2
    Irm ID          : [01:1023]
    BusMgr ID       : [01:1023]
    In Bus Reset    : no
    Root            : yes
    Cycle Master    : yes
    IRM             : yes
    Bus Manager     : yes
Node[00:1023]  GUID[0011060001028151]:
  Vendor ID   : `Unknown' [0x004063]
  Vendor text : `Linux OHCI-1394'
  Capabilities: 0x0083c0
  Tlabel stats:
    Free  : 64
    Total : 151
    Mask  : 0000000000000000
  Bus Options :
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
  Host Node Status:
    Host Driver     : ohci1394
    Nodes connected : 2
    Nodes active    : 2
    SelfIDs received: 2
    Irm ID          : [01:1023]
    BusMgr ID       : [63:1023]
    In Bus Reset    : no
    Root            : no
    Cycle Master    : no
    IRM             : no
    Bus Manager     : no






