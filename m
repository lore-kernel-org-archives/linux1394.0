Mime-Version: 1.0 (Apple Message framework v618)
Message-Id: <DB3BD9C8-B376-11D8-8085-000A95B342EC@monitzer.com>
From: Andreas Monitzer <1394@monitzer.com>
Subject: Hotplugging in a 2.6 kernel module
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 31 19:54:02 2004
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I'm developing a kernel module for an ieee1394 device on Linux 2.6.6 
(on Debian testing).
The module itself is working fine, I can detect bus resets, read all 
devices on the bus, etc.

However, I can't get hotplugging to work. I've set the 
ieee1394_device_id structure to the correct values (matching on vendor 
id and model id), then I'm trying to get that probe-callback from the 
hpsb_protocol_driver->driver structure, but that never happens (I only 
get bus resets when unplugging/re-plugging the device). Is there 
anything obvious I'm missing? I've scanned through all available 
drivers multiple times, but I can't find anything I might have missed.
I'm calling both hpsb_register_highlevel and hpsb_register_protocol on 
init, add_host and remove_host are working fine, too.

I'd be very grateful if someone could give me some pointers.

andy




