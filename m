Date: Wed, 18 Nov 2009 11:40:48 -0800
From: Kenneth Porter <shiva@sewingwitch.com>
Subject: Power class
Message-ID: <86E72443588AAFD0AA697B70@[10.169.6.155]>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Is there any way to know the power class and requirements requested by a 
device? I don't see that info in sysfs.

I'm designing a small embedded computer that will use a TI XIO2213B 
PCIe-based host chip, and I need to know how to set the initial power class 
bits on the chip's strap pins. It looks like I probably want power class 0 
or 4, but this is a system where all the nodes are hard-cabled together 
with CAT5 in a closed box and all are powered from a common backplane, so 
there's no power on the bus at all. I just want to make sure I don't 
confuse any power manager code in the kernel.



