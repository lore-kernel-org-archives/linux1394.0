Message-ID: <42D139A0.4030207@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2: modprobe -r fails, module allegedly in use
References: <42D133EE.9090204@s5r6.in-berlin.de>
In-Reply-To: <42D133EE.9090204@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul 10 08:08:03 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-scsi@vger.kernel.org, linux1394-devel@lists.sourceforge.net
Cc: Ben Collins <bcollins@debian.org>

I wrote:
> So I just added a few more scsi_host_put() to sbp2_remove_device(). 
> scsi_eh_# now goes away when I disconnect the device. Still, modprobe -r 
> sbp2 fails with "FATAL: Module sbp2 is in use.".

I also added printks and according to them, shost_gendev.release is 
called after scsi_host_put is entered for the fourth time in 
sbp2_remove_device.
-- 
Stefan Richter
-=====-=-=-= -=== -=-=-
http://arcgraph.de/sr/



