Message-ID: <3E880989.6090405@campus.ru.ac.za>
From: Melekam Tsegaye <g98t4414@campus.ru.ac.za>
MIME-Version: 1.0
Subject: Re: 1394.1 support in ohci driver
References: <F6E1228667B6D411BAAA00306E00F2A51619B5@pdc2.nestec.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 31 01:26:45 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

MINI MOL wrote:
> Hi,
> 
> I need to configure the 1394 stack in a PC as a 1394 bridge.
> Is it possible for me to modify the ohci 1394 driver to support 1394
> bridging functionality(1394.1)?
To a cetain extent, yes.

> 1. Can the current linux ohci driver be modified so that it will receive all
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






