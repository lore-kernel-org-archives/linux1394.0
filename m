Message-ID: <3DB2D8E1.9010600@mobileye.com>
From: Eyal Bagon <eyal@mobileye.com>
MIME-Version: 1.0
Subject: Re: debugging IEEE1394
References: <3DA94CE9.3020409@mobileye.com> <20021013210535.GB1002@phunnypharm.org> <3DAD6F5E.9000209@mobileye.com> <20021016135719.GQ5613@phunnypharm.org> <3DAD8E2A.3060208@mobileye.com> <20021016161014.GS5613@phunnypharm.org> <3DAD9CCB.4010305@mobileye.com> <20021016192911.GV5613@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 20 09:27:01 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net

hello
I didn't find the right patch, I tried to get newer version of the 
kernel but I have a few problems - I need the kernel to be compiled on 
PowerPc machine and I need special modifications in the kernel to fit 
our special hardware so I need to use me kernel which is 2.4.18 - so I 
had problems to compile the 2.4.19 drivers to this kernel.
How can I update the 2.4.18 drivers to solve the problems , or how can I 
compile the 2.4.19 drivers with my kernel ?

Thanks
Eyal


Ben Collins wrote:
> On Wed, Oct 16, 2002 at 07:07:23PM +0200, Eyal Bagon wrote:
> 
>>hello
>>
>>it seems that we are getting closer - I received :
>>
>><7>ohci1394_0: Received OHCI evt_* error 0x3
>><3>ieee1394: ConfigROM quadlet transaction error for node 00:1023
>>
>>where should I look next ?
> 
> 
> Looks like you are hitting a device that needs to be enabled. We've seen
> this before. Check the list for a patch.
> 





