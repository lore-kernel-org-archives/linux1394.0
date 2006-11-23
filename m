Message-ID: <4565FA2E.3000802@s5r6.in-berlin.de>
Date: Thu, 23 Nov 2006 20:44:46 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [ieee1394] Consolidate driver registering
References: <1164308388.5331.83.camel@gullible>
In-Reply-To: <1164308388.5331.83.camel@gullible>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <ben.collins@ubuntu.com>
Cc: linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> This patch consolidates some bookkeeping for driver registering. It
> closely models what pci_register_driver() does. The main addition is
> that the owner of the driver is set, so we get a proper symlink
> for /sys/bus/ieee1394/driver/*/module.

There is already a patch by Olaf Hering in linux1394-git which adds the
module link:
http://git2.kernel.org/git/?p=linux/kernel/git/ieee1394/linux1394-2.6.git;a=commit;h=21c8c1125aab991542283a59a5e8d31c5dfa81de
But...

> Also moves setting of name and bus type into nodemgr.

...this makes sense.

> Because of this, we can remove the EXPORT_SYMBOL for ieee1394_bus_type,
> since it's now only used in ieee1394.ko.
[...]
> -EXPORT_SYMBOL(hpsb_register_protocol);
> +EXPORT_SYMBOL(__hpsb_register_protocol);
>  EXPORT_SYMBOL(hpsb_unregister_protocol);
> -EXPORT_SYMBOL(ieee1394_bus_type);
>  #ifdef CONFIG_IEEE1394_EXPORT_FULL_API
>  EXPORT_SYMBOL(nodemgr_for_each_host);
>  #endif
[...]

There is one issue that should be clarified now: This change will break
dfg1394 alias video_2_1394_1.3. Actually I don't know if this driver
still compiles and works. But as far as its interface to the ieee1394
subsystem is concerned, it should still work.

I want to remove CONFIG_IEEE1394_EXPORT_FULL_API starting next year, but
this option was not even necessary for dfg1394.

So, is the API free for change now, like most other in-kernel APIs?
-- 
Stefan Richter
-=====-=-==- =-== =-===
http://arcgraph.de/sr/



