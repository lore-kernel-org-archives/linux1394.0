Date: Sat, 30 Jun 2012 11:48:10 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: add is_local sysfs device attribute
Message-ID: <20120630114810.0bd0242b@stein>
In-Reply-To: <4FDDEC64.5080004@ladisch.de>
References: <4FDDEC64.5080004@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Jun 17 Clemens Ladisch wrote:
> Making this information available in sysfs allows to differentiate
> between controllers in the local and remote Linux PCs, and thus is
> useful for servers that are started with udev rules.

Committed to linux1394.git.
-- 
Stefan Richter
-=====-===-- -==- ====-
http://arcgraph.de/sr/



