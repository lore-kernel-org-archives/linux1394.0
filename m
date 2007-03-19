Message-ID: <45FECE37.9030302@s5r6.in-berlin.de>
Date: Mon, 19 Mar 2007 18:53:59 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Hardware: Small  platform for embedded Linux with 1394
References: <FEB7F8A5204AF3DAB2002D10@[10.170.7.6]>
In-Reply-To: <FEB7F8A5204AF3DAB2002D10@[10.170.7.6]>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kenneth Porter <shiva@sewingwitch.com>
Cc: linux1394-devel@lists.sourceforge.net

Kenneth Porter wrote:
> I'm looking for a small system that can receive commands over Ethernet and 
> send to Firewire devices over UTP. Ideally smaller than a paperback, with 
> CPU performance comparable to a desktop PC (but no video needed).
[...]
> In particular, are there any small systems that include a UTP Firewire 
> interface (with RJ45 connector)?

This may be difficult since the 1394b link + phy already take a lot of
footprint (AFAIK there are no integrated 1394b link/phys available, in
contrast to 1394a integrated link/phys) and since hardware with UTP
ports is generally hard to find.

Someone mentioned this 1394b PC/104 expansion board recently:
http://www.eurotech.it/main/product.asp?4M=COM-1461
In addition to that you would need a CPU board and a 1394b repeater with
UTP port. But then you could also use a cheaper and smaller 1394a
link+phy if you are forced to add such an extra 1394b repeater.
-- 
Stefan Richter
-=====-=-=== --== =--==
http://arcgraph.de/sr/



