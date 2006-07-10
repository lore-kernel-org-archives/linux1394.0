Message-ID: <44B253CE.3030308@s5r6.in-berlin.de>
Date: Mon, 10 Jul 2006 15:19:10 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ohci1394: aborting transmission
References: <Pine.LNX.4.64.0607100527200.10447@sheep.housecafe.de>
	<44B203F4.1030903@s5r6.in-berlin.de>
	<Pine.LNX.4.64.0607100852390.13858@sheep.housecafe.de>
In-Reply-To: <Pine.LNX.4.64.0607100852390.13858@sheep.housecafe.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christian Kujau <evil@g-house.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

> On Mon, 10 Jul 2006, Stefan Richter wrote:
>> Perhaps you should add a printk at the beginning of input's init
>> function. The delay could happen during the startup of the input layer
>> instead of the 1394 drivers.

PS: Another simple test would be to boot with IEEE 1394 modules moved
away so that they are not loaded.
-- 
Stefan Richter
-=====-=-==- -=== -=-=-
http://arcgraph.de/sr/



