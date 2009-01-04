Message-ID: <496002AF.1010902@s5r6.in-berlin.de>
Date: Sun, 04 Jan 2009 01:28:31 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire-cdev: ioctls needed for libraw1394's
	raw1394_channel_modify and raw1394_bandwidth_modify?
References: <tkrat.077384cf6b8148ce@s5r6.in-berlin.de>	
	<1230884541.21144.376.camel@localhost.localdomain>	
	<495DF776.4020003@s5r6.in-berlin.de>
	<1231021063.21144.449.camel@localhost.localdomain>
In-Reply-To: <1231021063.21144.449.camel@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> libdc1394 just opens /dev/fw* and tries to read config ROMs for any
> device that it can.  In this way, it needs write access only to those
> devices which are cameras.

Is there still a feature on your wishlist to set large transaction
timeouts per request or per device?  (To avoid timeouts of outbound
transactions, accompanied by later "unsolicited responses".)

Easiest for me would be (a) to set this globally for all outbound
transactions to any node on the bus, and (b) through a write request to
the local node's Split_Timeout CSR... which would require write access
to its device file.  But at least this will be implemented eventually
anyway, for sake of compliance with the 1394 spec and to match the same
feature in the ieee1394 core which ffado already uses.
-- 
Stefan Richter
-=====-==--= ---= --=--
http://arcgraph.de/sr/



