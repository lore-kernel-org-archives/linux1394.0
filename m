Message-ID: <44622E41.8050104@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] some performance optimisations for review
References: <445FAA60.1070107@joow.be> <44611189.6060709@s5r6.in-berlin.de> <4461B23E.90208@joow.be> <4461D122.3070001@s5r6.in-berlin.de>
In-Reply-To: <4461D122.3070001@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 10 11:20:03 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I wrote:
> Yes, the IRQ handler has to be optimized for low CPU usage, and 
> especially the top half should be left as quick as possible.

This reminds me of this old bug: There is mdelay called in ohci1394's 
interrupt context. http://bugzilla.kernel.org/show_bug.cgi?id=6070
-- 
Stefan Richter
-=====-=-==- -=-= -=-=-
http://arcgraph.de/sr/



