Message-ID: <4413F4E5.2040701@papillon.ru>
From: Rumjantsev Egor <rumjantsev@papillon.ru>
MIME-Version: 1.0
Subject: Vendor_id and node_bus_match
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 12 02:08:06 2006
Content-Type: text/plain; charset=KOI8-R; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello.
I tried to recompile my driver developed for 2.4 kernel version to 2.6 
version. In my driver i use ieee1394_device_id structure and set 
matching flags of this structure to match on vendor_id and specifier_id 
of device. In kernel 2.4 all worked normall. But in kernel 2.6 in the 
node_bus_match function i see that vendor_id of every device is equal 0. 
I exactly know that vendor_id of my device isn't 0, but its vendor_id 
also equal 0 in this function.
I wander to know is this change in the process of registration of driver 
is normal?

-- 
Egor Rumjantsev




