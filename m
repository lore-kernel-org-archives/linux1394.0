From: Hakan Ardo <hakan@debian.org>
Subject: Re: 1394b Fiber Optic
Message-ID: <20050718073217.GC26787@kalle.ardoe.net>
References: <20050713142931.GK32480@kalle.ardoe.net> <42D5B8DC.4080008@s5r6.in-berlin.de> <20050714101511.GO32480@kalle.ardoe.net> <42D6CCED.1060903@s5r6.in-berlin.de> <20050715121943.GA26787@kalle.ardoe.net> <42D84219.70406@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <42D84219.70406@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 18 00:33:41 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-user@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

On Sat, Jul 16, 2005 at 01:09:13AM +0200, Stefan Richter wrote:
> Hakan Ardo wrote:
> >I patched the ieee1394 driver to never use more than 400MBit/s, and now I
> >can access my camera!
> 
> What number is in the link speed field (LSPD) of
> /sys/bus/ieee1394/devices/${GUID_of_the_camera}/bus_options ?

LSPD is 2, which I suppose means 400MBit/s? But since we've not yet red the
PHY-speed from the registers we don't know if they realy differ, right?

# cat /sys/bus/ieee1394/devices/000f3100000036b5/bus_options
IRMC(0) CMC(0) ISC(1) BMC(0) PMC(0) GEN(2) LSPD(2) MAX_REC(128) MAX_ROM(0) CYC_CLK_ACC(255)



> -- 
> Stefan Richter
> -=====-=-=-= -=== =----
> http://arcgraph.de/sr/
> 

-- 
Hakan Ardo



