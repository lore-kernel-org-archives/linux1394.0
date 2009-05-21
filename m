Date: Thu, 21 May 2009 17:25:49 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH udev] rules: set group ownership of new firewire driver
	device files
In-Reply-To: <tkrat.d86e749d664670a9@s5r6.in-berlin.de>
Message-ID: <tkrat.0908ee33413f935d@s5r6.in-berlin.de>
References: <tkrat.d86e749d664670a9@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-hotplug@vger.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> This allows to set ownership, permissions, or/ and access control lists
> for each device file based on device type markers obtained from sysfs.
> For example, access to the device file of a video camera could be allowed
> to users who belong to a "video" group, while files of other device types
> (storage devices, local node...) remain accessible only to root by default.
> This is what this change implements.

I forgot to mention:

At least libraw1394 v2.0.1 is required to use such a device type based
permissions scheme.  (Current and stable is libraw1394 v2.0.2.)

IIDC cameras which are typically accessed via libdc1394 can be used via
this permission scheme independently of libraw1394; a libdc1394 v2
version is required.
-- 
Stefan Richter
-=====-==--= -=-= =-=-=
http://arcgraph.de/sr/




