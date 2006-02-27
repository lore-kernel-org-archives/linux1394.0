Message-ID: <4403C543.1090802@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: IEEE 1394b support for Linux?
References: <44032DB5.70106@s5r6.in-berlin.de> <28386.1141077760@www050.gmx.net>
In-Reply-To: <28386.1141077760@www050.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 27 19:38:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

Alexander Neundorf wrote:
>>Von: Stefan Richter <stefanr@s5r6.in-berlin.de> 
>>Linux 2.4 and 2.6 support 1394b at S800B. There is no support for  
>>S100B...S400B yet. 
>  
> Also for the iso channel ? 
> I thought there were some issues still open, but can't remember exactly. 

Well, actually I forgot about iso transmit/ receive. What I referred to 
above was just asynchronous transmit.

I don't know if there are any limits in our drivers for iso transmit/ 
receive other than that software has to figure out at which rate can be 
streamed over a bus segment without help of the speed map. This is of 
course a question for S200B...S800B, not S100B (and a question of 
capabilities of upper layers up to application layer). Furthermore, each 
packet including header must not be bigger than the host architecture's 
page size, which becomes an issue at iso S400 (A, B) and async S800 (B) 
on common architectures.
-- 
Stefan Richter
-=====-=-==- --=- ===--
http://arcgraph.de/sr/



