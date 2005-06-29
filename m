Message-ID: <42C311ED.6060204@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Bus Manager
References: <da3d89879b3b5f04d34a1835fd51035f@key.net> <42C2F7EB.8060307@s5r6.in-berlin.de> <3a17a06345d1cf5bfa7a2970c3607c4c@key.net>
In-Reply-To: <3a17a06345d1cf5bfa7a2970c3607c4c@key.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 29 14:27:26 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Travis Griggs wrote:
> What exactly does "bus manager" provide?

Check out 1394/1394a chapter 8 or the fine book from Don Anderson: 
FireWire System Architecture, chapter 19.

A bus manager must implement
  - isochronous resource manager,
  - the topology map.

In addition, a bus manager may
  - publish a speed map,
  - manage cable power consumption (switch on inactive links),
  - maximize asynchronous throughput (shorten arbitration gaps).

An isochronous resource manager may perform limited bus manager 
functions if it determines absence of a bus manager.

There is also the role of a power manager who may suspend and resume 
nodes, units, or ports.

> Let's say you have two linux boxen on your 1394 network, plus a
> bunch of other small devices which I don't believe provide this...
> what's it mean for your network? 

Nothing, because Linux is not yet bus manager capable. ;-) If it was, 
you would get considerably increased asynchronous throughput thanks to 
gap count optimization, except if the bus already uses 1394b BOSS 
arbitration. The rest of bus manager functions is not that important.
-- 
Stefan Richter
-=====-=-=-= -==- ===-=
http://arcgraph.de/sr/



