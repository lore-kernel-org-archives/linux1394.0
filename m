Subject: Re: What is nodemg?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <200410190946.i9J9kSX22492@netlx050.vf.utwente.nl>
References: <200410190946.i9J9kSX22492@netlx050.vf.utwente.nl>
Message-Id: <1098233906.2688.10.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 19 18:04:17 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Zhang Yuchen <y.zhang-4@student.utwente.nl>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2004-10-19 at 11:46 +0200, Zhang Yuchen wrote:
> Hi, 
> 
> What is nodemgr functionality in 1394 subsystem? Why we should enable
> it or disable it during compiling?
> 

nodemgr scan all nodes upon start and on resets to get an inventory of
devices to expose through /sys/bus/ieee1394, to build the internal speed
map (still?), to issue different hotplug signals based upon device
class, and to integrate sbp2 into scsi. You might disable it for
ultimate control, reduce bus traffic, maybe to facilitate bus reset
behaviour analysis under a snooper, or to prevent upsetting a device
that just does not like it.





