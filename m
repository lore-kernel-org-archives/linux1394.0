In-Reply-To: <20040602025626.GH11678@phunnypharm.org>
References: <DB3BD9C8-B376-11D8-8085-000A95B342EC@monitzer.com> <20040602025626.GH11678@phunnypharm.org>
Mime-Version: 1.0 (Apple Message framework v618)
Message-Id: <AEDFA118-B454-11D8-8034-000A95B342EC@monitzer.com>
From: Andreas Monitzer <1394@monitzer.com>
Subject: Re: Hotplugging in a 2.6 kernel module
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun  1 22:22:01 2004
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Jun 02, 2004, at 04:56, Ben Collins wrote:

> So is there a device that matches that vendor/model? Have you cat the
> vendor and model nodes in the sysfs directory for that device, and also
> checked the /lib/modules/<ver>/modules.ieee1394map file to make sure it
> lists your mapping? Maybe you need to run depmod -a.

Hi,

Thanks for the reply; I had verified everything possible.
I've already discovered the cause: I had the raw1394 driver compiled 
into the kernel, it took over my device without notice and didn't let 
my driver get to it. Now raw1394 is a module, and everything works 
fine.
It seems that the hotplugging system wasn't built (tested) for 
compiled-in drivers, my iPod didn't work either as long as the 
sbp2-driver was inside the kernel, that was fixed by moving it into a 
module.


regards,
andy




