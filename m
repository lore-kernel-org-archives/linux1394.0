Message-ID: <F6E1228667B6D411BAAA00306E00F2A51619BA@pdc2.nestec.net>
From: MINI MOL <mini@nestec.net>
Subject: RE: 1394.1 support in ohci driver
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 31 02:46:17 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

Hi,

Thanks for the info. I would like to get some more details.

How did you test sending packets to buses other than 1023?
Was the packet successfully received at the destination node?

In my test setup here, I modified the LOCAL_BUS value in ohci1394.c field to
a value other than 0xFFCO and then tried sending to that node. But the node
didn't receive the packet.

Also, could you give me more details about the bus analyzer used?
Is it open source? How did the bus analyzer get all the packets?

Thanks,
Mini

-----Original Message-----
From: Melekam Tsegaye [mailto:g98t4414@campus.ru.ac.za]
Sent: Monday, March 31, 2003 2:55 PM
To: linux1394-devel@lists.sourceforge.net
Subject: Re: 1394.1 support in ohci driver


MINI MOL wrote:
> Hi,
> 
> I need to configure the 1394 stack in a PC as a 1394 bridge.
> Is it possible for me to modify the ohci 1394 driver to support 1394
> bridging functionality(1394.1)?
To a cetain extent, yes.

> 1. Can the current linux ohci driver be modified so that it will receive
all
> the packets on the 1394 bus?
no, this isn't possible with the current ohci cards.

> 2. Does the driver support sending packets to any bus?
yes, I have sent out packets addressed to buses other than 1023 and 
verified their transmission from a linux box with a 1394 bus analyiser.

The 1394.1 spec is still in draft stage, I have not come across any 
implemented 1394.1 bridges to date. Anyone know of one ?

-Melekam

-- 
Melekam Tsegaye, MSc Candidate, Rhodes University,
Grahamstown, South Africa
email: g98t4414@campus.ru.ac.za
web: http://www.cs.ru.ac.za/research/g98t4414





-------------------------------------------------------
This SF.net email is sponsored by: ValueWeb: 
Dedicated Hosting for just $79/mo with 500 GB of bandwidth! 
No other company gives more support or power for your dedicated server
http://click.atdmt.com/AFF/go/sdnxxaff00300020aff/direct/01/
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel



