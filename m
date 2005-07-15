Message-ID: <42D84219.70406@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 1394b Fiber Optic
References: <20050713142931.GK32480@kalle.ardoe.net> <42D5B8DC.4080008@s5r6.in-berlin.de> <20050714101511.GO32480@kalle.ardoe.net> <42D6CCED.1060903@s5r6.in-berlin.de> <20050715121943.GA26787@kalle.ardoe.net>
In-Reply-To: <20050715121943.GA26787@kalle.ardoe.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 15 16:11:12 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: Hakan Ardo <hakan@debian.org>, linux1394-devel@lists.sourceforge.net

Hakan Ardo wrote:
> I patched the ieee1394 driver to never use more than 400MBit/s, and now I
> can access my camera!

What number is in the link speed field (LSPD) of
/sys/bus/ieee1394/devices/${GUID_of_the_camera}/bus_options ?
-- 
Stefan Richter
-=====-=-=-= -=== =----
http://arcgraph.de/sr/



