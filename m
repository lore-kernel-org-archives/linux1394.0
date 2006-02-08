Message-ID: <43E9F260.808@papillon.ru>
From: Rumjantsev Egor <rumjantsev@papillon.ru>
MIME-Version: 1.0
Subject: firewire driver development
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  8 05:34:10 2006
Content-Type: text/plain; charset=KOI8-R; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi.
Please help me to solve some problems which appears in process of 
developing of driver for my hardware. Kernel version is 2.4.29 and 
hardware is ohci1394 compliance.
In init_module i called hpsb_register_highlevel, 
ieee1394_register_chardev and hpsb_register_protocol functions. After 
that in /proc/bus/ieee1394/devices my device was associated  with my 
driver.  But i don't know how to communicate with my hardware. In 
add_host function i receive pointer to hpsb_host structure and i see 
that there are some nodes on the bus and their SelfId packets but i 
don't understand how to get Config ROM of this devices. And one more 
question is there ability to get Config ROM without making bus request ?
Also i'll be very grateful  for  some  examples code of such  drivers. 
I write linux driver for the first time so sorry for my probably stupid 
question.
Also sorry for my bad english :)

-- 
Egor Rumjantsev




