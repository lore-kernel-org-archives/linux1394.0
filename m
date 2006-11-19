Date: Sun, 19 Nov 2006 12:14:32 -0500
From: Gene Heskett <gene.heskett@verizon.net>
Subject: Re: ohci1394 oops bisected [was Re: 2.6.19-rc5-mm2 (Oops in
	class_device_remove_attrs during nodemgr_remove_host)]
In-reply-to: <20061119162220.GA2536@inferi.kami.home>
Message-id: <200611191214.32647.gene.heskett@verizon.net>
MIME-version: 1.0
References: <455CAE0F.1080502@s5r6.in-berlin.de>
	<455F7EDD.6060007@s5r6.in-berlin.de>
	<20061119162220.GA2536@inferi.kami.home>
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7bit
Content-disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@osdl.org>, Greg KH <greg@kroah.com>, Mattia Dongili <malattia@linux.it>, Stefan Richter <stefanr@s5r6.in-berlin.de>, bcollins@debian.org, linux1394-devel@lists.sourceforge.net

On Sunday 19 November 2006 11:22, Mattia Dongili wrote:
>On Sat, Nov 18, 2006 at 10:45:01PM +0100, Stefan Richter wrote:
>[...]
>
>> broken-out/gregkh-driver-config_sysfs_deprecated-bus.patch
>> broken-out/gregkh-driver-config_sysfs_deprecated-class.patch
>> broken-out/gregkh-driver-config_sysfs_deprecated-device.patch
>> broken-out/gregkh-driver-config_sysfs_deprecated-PHYSDEV.patch
>> broken-out/gregkh-driver-driver-link-sysfs-timing.patch
>> broken-out/gregkh-driver-sysfs-crash-debugging.patch
>> broken-out/gregkh-driver-udev-compatible-hack.patch
>
>Very close :) But no, the winner is...
>gregkh-driver-network-device.patch

If this has anything to do with kino segfaulting and going away when 
trying to make use of the on-screen camera motion controls, please see to 
it that it gets incorporated into the next FC6 kernel release, its badly 
needed for us ieee1394 users.

-- 
Cheers, Gene
"There are four boxes to be used in defense of liberty:
 soap, ballot, jury, and ammo. Please use in that order."
-Ed Howdershelt (Author)
Yahoo.com and AOL/TW attorneys please note, additions to the above
message by Gene Heskett are:
Copyright 2006 by Maurice Eugene Heskett, all rights reserved.



