Message-ID: <42DBFCE9.4060603@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 1394b Fiber Optic
References: <20050713142931.GK32480@kalle.ardoe.net> <42D5B8DC.4080008@s5r6.in-berlin.de> <20050714101511.GO32480@kalle.ardoe.net> <42D6CCED.1060903@s5r6.in-berlin.de> <20050715121943.GA26787@kalle.ardoe.net> <42D84219.70406@s5r6.in-berlin.de> <20050718073217.GC26787@kalle.ardoe.net>
In-Reply-To: <20050718073217.GC26787@kalle.ardoe.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 18 12:06:07 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Hakan Ardo <hakan@debian.org>, linux1394-user@lists.sourceforge.net

Hakan Ardo wrote:
> LSPD is 2, which I suppose means 400MBit/s? But since we've not yet red the
> PHY-speed from the registers we don't know if they realy differ, right?
> 
> # cat /sys/bus/ieee1394/devices/000f3100000036b5/bus_options
> IRMC(0) CMC(0) ISC(1) BMC(0) PMC(0) GEN(2) LSPD(2) MAX_REC(128) MAX_ROM(0) CYC_CLK_ACC(255)

Yes, and yes. :-)

The stupid thing is, you get the bus options from the link layer controller,
not from the PHY. That means there are two options to deal with this kind of
devices: We could always fetch the bus options at S100, or try to fetch them
at PHY speed and retry at S100 if that fails. I vote for the former since it
does not really matter WRT bandwidth consumption whether we do that one
quadlet read per node at S100 or at max speed.
-- 
Stefan Richter
-=====-=-=-= -=== =--=-
http://arcgraph.de/sr/



