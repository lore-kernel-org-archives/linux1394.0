From: Erik Andersen <andersen@codepoet.org>
Subject: Exabyte VXA-2 firewire tape drive
Message-ID: <20040127214528.GA17825@codepoet.org>
Reply-To: andersen@codepoet.org
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 27 13:59:30 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I was wondering if anyone has managed to get an Exabyte
VXA-2 tape drive running.  I am using 2.4.25-pre7 which
is 100% in sync with the linux-2.4 svn branch.

When I plug the device, and then load ohci1394, I get this:

ohci1394: $Rev: 1045 $ Ben Collins <bcollins@debian.org>
ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[19]  MMIO=[ef001000-ef0017ff]  Max Packet=[2048]
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[00d0160000000527]
ieee1394: Host added: ID:BUS[0-01:1023]  GUID[00502c0000093e4d]
sbp2: $Rev: 1074 $ Ben Collins <bcollins@debian.org>
scsi2 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out

Running gscanbus, I can see the device is connected, but it 
doesn't want to connect up via sbp2...  Any ideas?

    SelfID Info
    -----------
    Physical ID: 0
    Link active: Yes
    Gap Count: 63
    PHY Speed: S200
    PHY Delay: <=144ns
    IRM Capable: No
    Power Class: -3W
    Port 0: Connected to parent node
    Port 1: Not connected
    Port 2: Not connected
    Init. reset: Yes

    CSR ROM Info
    ------------
    GUID: 0x00D0160000000527
    Node Capabilities: 0x000083C0
    Vendor ID: 0x0000D016
    Unit Spec ID: 0x0000609E
    Unit SW Version: 0x00010483
    Model ID: 0x00000001
    Nr. Textual Leafes: 2

    Vendor:  SCM MICROSYSTEMS, INC.
    Textual Leafes: 
    EXABYTE                         
    FIRESCSI REV 3B         

    AV/C Subunits
    -------------
    N/A

I currently have the thing plugged into my motherboard's 1394
controller:

    $ lspci | grep 1394
    03:0a.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE
    1394 Host Controller (rev 46)

which works fine when using sbp2 to talk to, i.e. my granite
digital RAID box.

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



