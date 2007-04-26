Message-ID: <46312BA6.5090202@s5r6.in-berlin.de>
Date: Fri, 27 Apr 2007 00:45:58 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH -mm] FW: don't use extern on public symbols
References: <20070425224316.b22ed0cd.randy.dunlap@oracle.com>
In-Reply-To: <20070425224316.b22ed0cd.randy.dunlap@oracle.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Randy Dunlap <randy.dunlap@oracle.com>
Cc: akpm <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net

Randy Dunlap wrote:
> drivers/firewire/fw-device.c:160:25: warning: function 'fw_device_get' with external linkage has definition
> drivers/firewire/fw-device.c:167:13: warning: function 'fw_device_put' with external linkage has definition
...
> -extern void fw_device_put(struct fw_device *device)
> +void fw_device_put(struct fw_device *device)
>  {
>  	put_device(&device->device);
>  }

To which compiler does this suddenly make a difference, and why?
-- 
Stefan Richter
-=====-=-=== -=-- ==-==
http://arcgraph.de/sr/



