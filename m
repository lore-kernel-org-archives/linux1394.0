Message-ID: <438B6106.3070709@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 2.6.15-rc2: oops after abortion of SCSI inquiry
References: <438832A0.7000309@s5r6.in-berlin.de> <20051128190457.GH20781@conscoop.ottawa.on.ca>
In-Reply-To: <20051128190457.GH20781@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 28 11:59:00 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux-scsi@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> Did you try the patch I posted 3 weeks ago?  It's now in Linus's tree
> but did not make it to -rc2.
> 
> http://kernel.org/git/?p=linux/kernel/git/scjody/ieee1394.git;a=commit;h=963f48a116bf3b797fe184e74c79c50de1da70bb
> 
> Without looking too deeply into your oops, it looks like the same root
> cause: not taking sbp2_command_orb_lock, leading to corrupted
> sbp2_command_orb_inuse and an eventual oops.

I am quite certain that when I first saw the oops I had all post-2.6.14 
ieee1394 updates applied, i.e. the sbp2_command_orb_lock fix too. It 
happened the same way with and without these ieee1394 updates.
-- 
Stefan Richter
-=====-=-=-= =-== ===--
http://arcgraph.de/sr/



