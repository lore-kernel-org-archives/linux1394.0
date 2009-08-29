Date: Sat, 29 Aug 2009 12:22:11 -0700
From: Kenneth Porter <shiva@sewingwitch.com>
Subject: Usage of host Firewire addresses
Message-ID: <F46643AC387B849CF1C3D107@[10.170.7.6]>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

How are host "addresses" (in Firewire space) typically used? (I think of 
them as similar to ports in UDP.)

I'm using Firewire as an industrial fieldbus, with a single kind of device, 
so I don't have to worry about collision with what other kinds of devices 
are doing, but I do need to worry about assumptions in the host driver.

(The original system was RS232-based, and Firewire was used for more speed.)

My vendor's device receives commands via asynch write and then sends a 
reply (with a sensor reading or command-started acknowledgement, for 
example) by making an asynch write to an address in host space. The address 
is based on the device's serial number (Flashed by customer, ie. me) which 
was extracted by the host software as the low bits of the GUID at startup.

This scheme was chosen (I think) because the original host software author 
didn't realize the source node information was available, so the only way 
to know "who" sent the message in a system with multiple devices was by 
looking at what address on the host was written. (I can see now how to have 
it listen on only one address, but how do other applications negotiate for 
host addresses?)

Writes to host addresses are also used to report events where low latency 
is wanted. (Ie. the device is commanded to do something, reports "done" 
later, and the next command is immediately queued, to maximize process 
throughput.)

On a related note, how hard is it to set up a listener loop to listen for 
packets on these addresses? (A typical system might have 3-6 such devices 
sending to their unique host addresses, with different devices possibly 
handled by a couple different instances of my application.) I'd like to do 
this in user space but could write a small kernel driver if necessary.



