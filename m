From: Olaf Hering <olh@suse.de>
Subject: Re: 2.4.21-pre5 hotplug oops
Message-ID: <20030310161610.GA23023@suse.de>
References: <20030310160539.GB17386@suse.de>
Mime-Version: 1.0
In-Reply-To: <20030310160539.GB17386@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 10 08:24:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

 On Mon, Mar 10, Olaf Hering wrote:

> This is the usb-2.4 tree from GregKH + the ieee1394 rev 804

These are the FW devices:

Node[01:1023]  GUID[00601d00000000dd]:
  Vendor ID: `Linux OHCI-1394' [0x000000]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
  Host Node Status:
    Host Driver     : ohci1394
    Nodes connected : 3
    Nodes active    : 3
    SelfIDs received: 3
    Irm ID          : [02:1023]
    BusMgr ID       : [63:1023]
    In Bus Reset    : no
    Root            : no
    Cycle Master    : no
    IRM             : no
    Bus Manager     : no
Node[00:1023]  GUID[00010410100036e0]:
  Vendor ID: `"DViCO" ' [0x000104]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0)
    LSPD(2) MAX_REC(2048) CYC_CLK_ACC(255)
  Unit Directory 0:
    Vendor/Model ID: "DViCO"  [000104] / MOMOBAY CX-1 [001010]
    Software Specifier ID: 00609e
    Software Version: 010483
    Driver: SBP2 Driver
    Length (in quads): 7
Node[02:1023]  GUID[0080458050eec283]:
  Vendor ID: `Panasonic' [0x008045]
  Capabilities: 0x0083c0
  Bus Options:
    IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
    LSPD(0) MAX_REC(16) CYC_CLK_ACC(100)
  Unit Directory 0:
    Software Specifier ID: 00a02d
    Software Version: 010001
    Length (in quads): 0


-- 
A: No.
Q: Should I include quotations after my reply?



