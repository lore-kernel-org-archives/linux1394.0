Message-ID: <4A8E50E1.4090603@s5r6.in-berlin.de>
Date: Fri, 21 Aug 2009 09:46:41 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: how to send SB_CONTROL request to bus manager
References: <E9997295-B4B9-413F-978F-474BFDB571B5@mhlabs.com><B2F9F0B8-422D-40DA-96EB-9556D7C5D2D6@mhlabs.com><4A8905F9.4010806@s5r6.in-berlin.de><9BCBDF1E-73FE-4A77-9BEB-95289E10D1F7@mhlabs.com><4A896409.3090803@s5r6.in-berlin.de><F89CDEE1-E5FA-45D7-8231-F3205D371B32@mhlabs.com>	<4A89B241.7000004@s5r6.in-berlin.de>	<006101ca213c$bd127be0$9c03b988@ampex.com>	<CB86BE0B-171F-450E-95D4-ADB6B79939FE@mhlabs.com>	<007801ca2155$724790f0$9c03b988@ampex.com>	<1072C24E-F351-4122-B48D-B69530DABDD6@mhlabs.com>
	<001801ca2210$009a8c30$9c03b988@ampex.com>
	<4A8E47D9.3030004@s5r6.in-berlin.de>
In-Reply-To: <4A8E47D9.3030004@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Li-Juen Hwang <lwen@ampex.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Li-Juen Hwang wrote:
>>     i intend to change BANDWIDTH_AVAILABLE register
>>     of IRM.
> 
> This can be done in different ways:
> 
> 1.) The highlevel protocol libraries libdc1394 and libiec61883 have 
> convenience functions which more or less automate isochronous resource 
> allocation for IIDC or 61883 applications, respectively.
> 
> 2.) Or you use <libraw1394/raw1394.h>'s API raw1394_bandwidth_modify.
> 
> 3.) Or you use <linux/firewire-cdev.h>'s API
> 3.a) FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE/
>      FW_CDEV_IOC_DEALLOCATE_ISO_RESOURCE, or
> 3.b) FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE_ONCE/
>      FW_CDEV_IOC_DEALLOCATE_ISO_RESOURCE_ONCE.
[...]
> 4.) Or you implement lock transactions (with certain retry routines, bus 
> reset handling if necessary, etc.) yourself.  Read IEEE 1394's sections 
> on the BANDWIDTH_AVAILABLE register and on bus reset handling to find 
> out what it takes.
> 
> I recommend method 1. if you are implementing an IIDC initiatior or a 
> 61883 initiator.  If your application domain is something else, and you 
> possibly need bandwidth reallocation (which you do unless you have 
> 100.00% control over when bus resets happen), then I recommend method 3.a.

Wait, I forgot that you are using the old driver stack with 
customizations.  Then you need to use 1. or 2. if your setup has a 
userspace component.  If you work entirely in kernelspace, then you need 
to implement 4..  Perhaps you can use the kernel code behind 3. for 
that.  It's spread over core-cdev.c and core-iso.c in drivers/firewire/ 
(ex fw-cdev.c and fw-iso.c).  core-iso.c performs the transactions to 
the IRM's CSRs, core-cdev.c provides process context for it (by means of 
the kernel's shared workqueue) and plugs it into the ioctl() and read() 
userspace API.

Or you just switch to the new stack.  ;-)
-- 
Stefan Richter
-=====-==--= =--- =-=-=
http://arcgraph.de/sr/



