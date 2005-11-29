Mime-Version: 1.0 (Apple Message framework v746.2)
Message-Id: <70C13816-C8FE-4864-8202-7B765A4AAC6C@cs.yorku.ca>
From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: Dropped ISO Packets
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 29 09:04:05 2005
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I'm currently running into a very serious issue with firewire on  
linux and was wondering if anyone could lend some advice.

My system is an SlimPRO 625F single board pc, running linux kernel  
2.6.13.2.
I'm trying to capture data from a PointGrey Bumblebee camera over the  
firewire bus and have absolutely no trouble with this on other  
computers, but for some reason, after about a minute of data  
streaming it hangs for a bit.

Dmesg reports many lines like:
ieee1394: dropped iso packet

I looked at my /proc/interrupts and it seems like the ieee1394 bus  
gets put on IRQ 10 along with my i915 VGA controller and the USB bus.

Has anyone run into similar problems and can think of things for me  
to try?

Thanks,

--  Andrew





