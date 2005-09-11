From: Daniel Wagner <wagi@monom.org>
Subject: hotplug events missing
MIME-Version: 1.0
Message-Id: <200509112318.47650.wagi@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Sep 11 14:19:24 2005
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: freebob-devel@lists.sourceforge.net

Hi,

I'm working on a new version of the freebob driver. Until now the device 
discovering part was running as daemon waiting for something to happen on the 
1394 bus. As Jody McInyre noted this will most likely not be accept by any 
distro. A possible solution would be using the hotplug mechanism.

I had a look at the hotplug mechanism and found two "issues":

1) Currently, the hotplug mechanism just sends two kinds of events: add and 
remove. Those events are (or should, see next point) send when a device is 
added to the bus or removed from the bus. There is no event which tells
that there was a "change". After a bus reset a AV/C device should be 
rediscovered. For example a BeBoB device can change its AV/C model due sample 
frequency change and to inform about the AV/C model change the driver 
generates a bus reset. So after a bus reset the freebob driver should get 
informed that it should rediscover the devices. (BTW, the TA has a document 
where they list the most common problems. And guess what: the *not* 
rediscovering of devices after a bus reset is one of them...)

Would a patch which sends a new event type (e.g. the KOBJ_CHANGE) after a bus 
reset to userland  exceptable? 

2) The nodemgr code seems not to handle node removes at all WRT sysfs. Is this 
observation correct? I suspect the lack of the code is that there is a more 
or less complicated problem somewhere. If there isn't a real problem just a 
missing feature I would also like to send a patch for this. (It is not that I 
don't like to solve hard problems but I'd like to push the freebob driver 
before spending much time somewhere else :))

cheers,
daniel



