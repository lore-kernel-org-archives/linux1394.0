Message-Id: <200210202048.g9KKmObi015973@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: debugging IEEE1394
In-Reply-To: <3DB2D8E1.9010600@mobileye.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 20 13:49:01 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: eyal@mobileye.com
Cc: linux1394-devel@lists.sourceforge.net

On 20 Oct, Eyal Bagon wrote:
> hello
> I didn't find the right patch, I tried to get newer version of the 

http://www.geocrawler.com/mail/thread.php3?subject=Oxford+911%2C+SMP%2C+OHCI%2C+Broken...&list=2711

The patch was posted by Kristian Hogsberg. It did not solve the
problem of the original poster though.

> kernel but I have a few problems [...]
> How can I update the 2.4.18 drivers to solve the problems , or how can I 
> compile the 2.4.19 drivers with my kernel ?

All drivers/ieee1394/ of 2.4.19 should compile in 2.4.18, except
for video1394 and dv1394.
-- 
Stefan Richter
-=====-=--=- =-=- =-=--
http://arcgraph.de/sr/




