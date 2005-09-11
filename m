Message-ID: <4324B040.1040102@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: hotplug events missing
References: <200509112318.47650.wagi@monom.org>
In-Reply-To: <200509112318.47650.wagi@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Sep 11 15:32:23 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net
Cc: Daniel Wagner <wagi@monom.org>

Daniel Wagner wrote:
...
> For example a BeBoB device can change its AV/C model due sample 
> frequency change and to inform about the AV/C model change the driver 
> generates a bus reset. So after a bus reset the freebob driver should get 
> informed that it should rediscover the devices. (BTW, the TA has a document 
> where they list the most common problems. And guess what: the *not* 
> rediscovering of devices after a bus reset is one of them...)

But don't have freebob client applications some sort of bus reset 
handler anyway?

> Would a patch which sends a new event type (e.g. the KOBJ_CHANGE) after a bus 
> reset to userland  exceptable? 

Do you need to start new apps on each bus reset? This may be a bit 
costly, considering how frequently bus resets might occur for various 
reasons.

How is the AV/C model change manifesting? If the node increases its ROM 
generation in the bus info block, then nodemgr should issue 'remove' and 
'add' events for all unit directories to hotplug by way of Linux' driver 
core.

> 2) The nodemgr code seems not to handle node removes at all WRT sysfs. Is this 
> observation correct? I suspect the lack of the code is that there is a more 
> or less complicated problem somewhere. If there isn't a real problem just a 
> missing feature I would also like to send a patch for this.

Do you mean physical removal of devices? Nodemgr puts those node entries 
into "limbo" instead of removing them entirely. A sysfs attribute called 
'in_limbo' should appear in the sysfs directory of a node that was 
removed. Should the node appear again later, its 'in_limbo' attribute is 
deleted again.

The user can get rid of in_limbo sysfs entries by the command
# echo ${GUID} > /sys/bus/ieee1394/destroy_node
-- 
Stefan Richter
-=====-=-=-= =--= -=-==
http://arcgraph.de/sr/



