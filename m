Message-ID: <4414072C.4000706@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Vendor_id and node_bus_match
References: <4413F4E5.2040701@papillon.ru>
In-Reply-To: <4413F4E5.2040701@papillon.ru>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 12 03:38:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Rumjantsev Egor <rumjantsev@papillon.ru>
Cc: linux1394-devel@lists.sourceforge.net

Rumjantsev Egor wrote:
> In my driver i use ieee1394_device_id structure and set 
> matching flags of this structure to match on vendor_id and specifier_id 
> of device. In kernel 2.4 all worked normall. But in kernel 2.6 in the 
> node_bus_match function i see that vendor_id of every device is equal 0. 

Unit directories often lack a vendor_id. Root directories always have 
one. (It's actually called module_vendor_id in ISO/IEC 13213.) Note that 
we don't copy the vendor_id from the node entry to the unit directory. 
Therefore nodemgr_bus_match does only catch the rare cases where a unit 
directory has its own vendor ID whereas it ignores the vendor ID of the 
root directory.

But I don't see how 2.4 and 2.6 should behave different there. Which 
particular release sublevels of 2.4 and 2.6 are you using?

Does your device's ROM contain a vendor ID in a unit directory?
-- 
Stefan Richter
-=====-=-==- --== -==--
http://arcgraph.de/sr/



