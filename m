Message-ID: <42D6E5AD.5000300@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2_remove() logs out before scsi lets go of the host
References: <42D6E1F3.1090100@s5r6.in-berlin.de>
In-Reply-To: <42D6E1F3.1090100@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 14 15:27:34 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> modify the scsi error handler

i.e. in sbp2_remove or in sbp2_logout_device(), set an own
eh_strategy_handler that prevents retries.

But thinking about it, there must be a way to let scsi actually
complete everything it feels like doing to the device before the
device is detached --- at least in cases where we really log out
before the device is physically disconnected.

(It's a different matter if the device was physically disconnected
before logout.)
-- 
Stefan Richter
-=====-=-=-= -=== -====
http://arcgraph.de/sr/



