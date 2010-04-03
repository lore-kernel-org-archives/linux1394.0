Message-ID: <4BB75B27.10409@s5r6.in-berlin.de>
Date: Sat, 03 Apr 2010 17:13:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/4] firewire: ohci: enable 1394a enhancements
References: <4BB4B0BF.7070806@ladisch.de> <4BB5D3A4.7060409@s5r6.in-berlin.de>
	<1270304546.13024.1368127647@webmail.messagingengine.com>
In-Reply-To: <1270304546.13024.1368127647@webmail.messagingengine.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> it is somewhat reassuring that the spec is
>> consistent in this regard in OHCI 1.0, 1.1, and a 1.2 draft.
> 
> Are the 1.0/1.2 specs available anywhere?

Not to my knowledge.  I found them somewhere on the web years ago but
they since vanished from those places.  Alas I haven't noted URLs back
then that could be looked up at archive.org now.  Nor do I know how far
the 1.2 draft effort went after the version that I found.

>> I guess we should just do it the OHCI way unless we see anything go
>> wrong on a TI chip as we proceed to test this or after it was released.
> 
> My XIO2200A seems to work fine.  But is there any way to confirm from
> the controller's behaviour that 1394a is enabled?

As this concerns the physical layer only, the only way might be
asynchronous I/O throughput measurements with tests that make effects of
ack accelerated arbitration and multi-speed concatenation as pronounced
as possible --- however one might accomplish this. :-)
-- 
Stefan Richter
-=====-==-=- -=-- ---==
http://arcgraph.de/sr/



