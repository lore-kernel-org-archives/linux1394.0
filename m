Message-ID: <3E8834FD.4020505@campus.ru.ac.za>
From: Melekam Tsegaye <g98t4414@campus.ru.ac.za>
MIME-Version: 1.0
Subject: Re: 1394.1 support in ohci driver
References: <F6E1228667B6D411BAAA00306E00F2A51619BA@pdc2.nestec.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 31 04:33:07 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: MINI MOL <mini@nestec.net>, linux1394-devel@lists.sourceforge.net

MINI MOL wrote:
> How did you test sending packets to buses other than 1023?
> Was the packet successfully received at the destination node?

I just sent out a packet addressed to say node 1:1 and confirmed with a 
bus analyiser that it actually left the linux box and appeared on the 
bus. Receipt is another matter, since I do not have a 1394.1 bridge I 
could not actually send a packet across a bridge and test its receipt.

> In my test setup here, I modified the LOCAL_BUS value in ohci1394.c field to
> a value other than 0xFFCO and then tried sending to that node. But the node
> didn't receive the packet.
just use the normal highlevel api or libraw1394 and set the destination 
id approprately.

e.g
nodeid_t id = 1;
id <<=6;
id|=1;

to send to node 1:1.
raw1394_write(handle, id, ...);

> Also, could you give me more details about the bus analyzer used?
it was a commercial one form DapDesign.http://www.dapdesign.com/.

Cheers
-Melekam






