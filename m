Message-ID: <42D1602C.3040303@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2: modprobe -r fails, module allegedly in use
References: <42D133EE.9090204@s5r6.in-berlin.de> <1121016562.5078.15.camel@mulgrave> <20050710173732.GF14956@phunnypharm.org>
In-Reply-To: <20050710173732.GF14956@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul 10 10:53:23 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: Ben Collins <bcollins@debian.org>, James Bottomley <James.Bottomley@SteelEye.com>, SCSI Mailing List <linux-scsi@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
[James Bottomley wrote]
>>I notice that you don't do a scsi_device_put() after
>>scsi_add_device().  I think this is probably the source of the
>>refcounting errors: scsi_add_device returns an sdev with the refcount
>>incremented by one, so you need to decrement the count after you've
>>finished with it (in your case, you do nothing with it, so just
>>decrement after you've checked it's not an error pointer).
> 
> Thanks. Stefan, can you test with that change? I've already put it in the
> repo.

That fixes it. The error handler commits suicide when he should, and the
sbp2 module can be unloaded.

Thanks James.
-- 
Stefan Richter
-=====-=-=-= -=== -=-=-
http://arcgraph.de/sr/



