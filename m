Message-ID: <4383962B.9040209@gentoo.org>
From: Daniel Drake <dsd@gentoo.org>
MIME-Version: 1.0
Subject: Controlling power to IEEE1394 devices?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 22 14:06:03 2005
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I'm trying to figure out a way I can control the power to some firewire 
cameras. I'd like to be able to turn them off, turn them on again, and fully 
reset them (powering off and then on again would suffice).

The IIDC specifications do describe a register that can be used to power 
on/off the cameras, however the cameras I am working on do not support this 
(it is an optional feature).

As a last resort, I'm wondering whether the OHCI1394 architecture is able to 
control devices in this way - can I ask it to cut the power to a particular node?

Any suggestions appreciated.

Thanks,
Daniel



