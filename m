Subject: Re: Bandwidth and channel allocation
From: Arne Caspari <arnem@informatik.uni-bremen.de>
In-Reply-To: <1058967196.3693.43.camel@dan>
References: <1058908615.14849.26.camel@localhost>
	 <1058967196.3693.43.camel@dan>
Message-Id: <1059078860.10107.18.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 24 13:34:23 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Am Mit, 2003-07-23 um 15.33 schrieb Dan Dennedy:

> BTW, I was never able to figure out exactly how to calculate bandwidth
> units. A web search revealed DV to use 1800 units IIRC, but I think I
> reduced it to 1600 to attempt to more reliably allow 3 DV devices
> allocate bandwidth.

This confuses me somewhat. I thought that the data payload of a DV
packet is 488 bytes including CIP headers. So you would have to allocate
488 bytes per stream. 

Also I see that linux1394 initially says it has a bandwidth of 0x1333
but AFAIK there should only be 0x1000 be available on a 400 Mbps link. 
Who sets this value initially? 

I will check tomorrow what a windows PC defaults to. 

 -Arne





