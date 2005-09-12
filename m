Message-ID: <43261D16.4070403@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] Re: hotplug events missing
References: <200509112318.47650.wagi@monom.org> <4324B040.1040102@s5r6.in-berlin.de> <4325D4DD.501@monom.org>
In-Reply-To: <4325D4DD.501@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 12 17:31:13 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net
Cc: Daniel Wagner <wagi@monom.org>

Daniel Wagner wrote:
> Stefan Richter wrote:
>>Do you mean physical removal of devices? Nodemgr puts those node entries 
>>into "limbo" instead of removing them entirely. A sysfs attribute called 
>>'in_limbo' should appear in the sysfs directory of a node that was 
>>removed. Should the node appear again later, its 'in_limbo' attribute is 
>>deleted again.
> 
> Hmm, but when a device is marked as limbo then there is no KOBJ_REMOVE
> event fired, right? Maybe I don't understand what sysfs also offers but
> as long there is no way to get informed from sysfs about that new
> attribute I see a problem.

I am not the best qualified to comment on this. But I believe the 
background is that the node entries, including their sysfs 
representation, are primarily internal objects of the ieee1394 core 
itself. Besides them there are the unit directory objects (and their 
sysfs representations). These objects are actually removed and added 
instead of being only suspended and resumed AFAIU. These unit directory 
objects are given to the protocol drivers to deal with. That way, actual 
probe/ update/ remove calls occur for these objects and are dealt with 
by the protocol drivers. The update hooks are actually a specialty of 
the IEEE 1394 subsystem, not common to the Linux driver model.

However I can't offer a suggestion how userspace drivers/ application 
programs fit into this picture. What your request primarily is about is 
obviously to get update events out to userspace, just like probe (= add) 
and remove hotplug events.
-- 
Stefan Richter
-=====-=-=-= =--= -==-=
http://arcgraph.de/sr/



