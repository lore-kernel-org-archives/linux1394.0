Message-ID: <47CD0AD7.9080700@s5r6.in-berlin.de>
Date: Tue, 04 Mar 2008 09:39:51 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: reread config ROM when device reset the bus
References: <tkrat.c6610a8633fe0e41@s5r6.in-berlin.de>	<tkrat.da30e6f15a74e036@s5r6.in-berlin.de>	<59ad55d30803030817l6fce6716x2a97cc809b15b234@mail.gmail.com>	<47CC2C95.1050205@s5r6.in-berlin.de>	<59ad55d30803030928t47ab84ebs1f37434d6558b72e@mail.gmail.com>	<47CC3C48.1020306@s5r6.in-berlin.de>	<47CC44DB.1060203@s5r6.in-berlin.de>
	<20080304055448.GB15566@suse.de>
In-Reply-To: <20080304055448.GB15566@suse.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Greg KH <gregkh@suse.de>
Cc: Kristian H?gsberg <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Greg KH wrote:
> Ah, semaphore fun in the device.  If at all
> possible, use your own, not the driver core as the locking there is a
> bit "odd" as you have seen.  I think Alan Stern has some patches pending
> to mess with it all to try to make it sane during the suspend/resume
> path.

OK, I will redo it so that I don't have to assume anything about 
driver-core internal locking.  Thanks,
-- 
Stefan Richter
-=====-==--- --== --=--
http://arcgraph.de/sr/



