Message-ID: <4288E9C3.3030306@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: punctured assumption
References: <6bf01c134a38554c4181c992dd6d32e4@key.net>
In-Reply-To: <6bf01c134a38554c4181c992dd6d32e4@key.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 16 12:37:26 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Travis Griggs wrote:
> I have some code that runs on a PC and does processing in the libraw
> isochronous receive callback. [...] if I get doing too much work, I
> would start seeing dropped packets. [...]  I also discovered that when
> it does backup, if that box is the root node, it not only backs up
> processing locally, but causes other boxes nodes on the bus to quit
> doing there thing.

If you use only iso transmissions without any special response protocol, 
then the only way the other node could have been stopped from 
transmitting is if the root node ceased to send cycle start packets (as 
far as I can see).

BTW, nice subject. I nearly put your post into the spam box. :-)
-- 
Stefan Richter
-=====-=-=-= -=-= =----
http://arcgraph.de/sr/



