Message-ID: <426D32E7.7060104@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: What exactly does 'processing is probably too slow' mean?
References: <57962.192.91.147.35.1114176854.squirrel@192.91.147.35> <33505.192.91.147.35.1114440747.squirrel@192.91.147.35>
In-Reply-To: <33505.192.91.147.35.1114440747.squirrel@192.91.147.35>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 25 11:13:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Brian Wagener wrote:
>> is this a problem with not having enough horsepower?

I don't think there is an easy answer. While processing is "probably too 
slow", the hardware itself most often is _not_. Furthermore, you have to 
figure out whether "too slow" means "with too low throughput" or (and) 
"with too high latency". I think the latter is very often the _only_ 
problem.

Maybe there are too small buffers. Maybe there is one interrupt handler 
which blocks other handlers too long. Maybe there is harddisk access 
going on with PIO instead of DMA. Maybe...

(This is just my uninformed opinion. I am quite ignorant about most 
things concerning isochronous FireWire applications.)
-- 
Stefan Richter
-=====-=-=-= -=-- ==--=
http://arcgraph.de/sr/



