Message-ID: <000f01c9a0f0$7a7d7f90$9c03b988@ampex.com>
From: "Li-Juen Hwang" <lwen@ampex.com>
References: <1231571060.3538.18.camel@localhost.localdomain><49686465.70501@s5r6.in-berlin.de><20090110011557.9d94e111.akpm@linux-foundation.org><496872E0.9030007@s5r6.in-berlin.de><1231773620.6365.21.camel@gaara.bos.redhat.com><496B9FC7.3090108@colorfullife.com>	<1231792712.6365.31.camel@gaara.bos.redhat.com>
	<006101c99bc5$c99ad580$9c03b988@ampex.com>
	<49ACDBBE.5010802@s5r6.in-berlin.de>
Subject: Re: drivers/firewire on linux-2.6
Date: Mon, 9 Mar 2009 12:51:45 -0700
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi,

    Thanks for the information.
    i checked the web page and some source code,
    looks like worth trying the new stack or compiling
    both and try.
    But my kernel is 2.6.28. What's the most current release?
    is it 2.6.29 or 2.6.30?
    Is there any patch for firewire and ieee1394 stack on 2.6.28?
    Or can i replace them with code on most current release?
    i mean replacing firewire&ieee1394 stack of 2.6.28 with the stacks
    of most current release, would it work? 
    Thanks much.


    Li-Juen


----- Original Message ----- 
From: "Stefan Richter" <stefanr@s5r6.in-berlin.de>
To: "Li-Juen Hwang" <lwen@ampex.com>
Cc: "linux1394-devel" <linux1394-devel@lists.sourceforge.net>
Sent: Tuesday, March 03, 2009 12:26 AM
Subject: Re: drivers/firewire on linux-2.6


> Li-Juen Hwang wrote:
>>     i downloaded  'linux-2.6-xlnx.git'  and found a directory
>>     'firewire' under drivers. Can some one tell me what is the
>>     code under this directory (like fw-ohci.c or fw-transaction.c)
>>     used for? Thanks.
> 
> Like drivers/ieee1394, drivers/firewire implements an IEEE 1394 kernel
> subsystem.  People can use drivers/ieee1394 /or/ drivers/firewire.
> drivers/firewire has been added in Linux 2.6.22 as a smaller, more
> correct, easier to maintain alternative to drivers/ieee1394.  We have a
> range of bugs in drivers/ieee1394 which we are going to fix not directly
> but by providing the new drivers/firewire drivers.
> 
> Development of drivers/ieee1394 has basically stopped while
> drivers/firewire is being gradually improved.  We had a stabilization
> phase of the new firewire drivers until about 2.6.27, 2.6.28; for 2.6.30
> we plan to add some features to firewire.  Eventually drivers/firewire
> will become the recommended default while drivers/ieee1394 will only
> remain there as a fallback for special use cases.
> 
> fw-ohci.c implements the currently only card driver (low level driver)
> of the firewire driver stack.  fw-sbp2 implements the currently only
> protocol driver (high level driver; for the SBP-2 protocol of course) of
> the stack.  The other files implement the core of the stack, including a
> character device file interface for use by userspace drivers.
> 
> This userspace interface replaces (functionality-wise, not binary
> compatibly) the interfaces of drivers/ieee1394/raw1394.[ch] and
> drivers/ieee1394/video1394.[ch].  The interface is defined in
> <linux/firewire-cdev.h> and currently implemented by libraw1394 v2 and
> libdc1394 v2 (independently of each other).
> 
> Some more information about the old and the new Linux IEEE 1394
> subsystems can be found at http://ieee1394.wiki.kernel.org/.
> -- 
> Stefan Richter
> -=====-==--= --== ---==
> http://arcgraph.de/sr/



