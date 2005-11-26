Message-ID: <43887CB2.2030305@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: resume remote ports when starting a host
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 26 07:21:00 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Will Dormann <wdormann@yahoo.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> After initializing an IEEE 1394 host, broadcast a resume packet.  This makes
> remote nodes visible which suspended their ports while the host was down.
> Such nodes had to be unplugged and replugged in order to be recognized.

Will, could you confirm that this patch fixes recognition of the 
Motorola 6200? Although I based the patch on Linux 2.6.14, it should 
apply to older kernels too.

If you already use a kernel which you compiled from source, save the 
email with the patch, then go into the linux-2.6.x directory, apply the 
patch by "patch -b -p1 -l < ~/email", then run "make modules" and "make 
modules_install". (The -b option creates backups of the patched files, 
named *.orig. -l avoids possible whitespace conflicts.)

TIA,
-- 
Stefan Richter
-=====-=-=-= =-== ==-=-
http://arcgraph.de/sr/



