Message-ID: <44447D8B.3070003@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Vendor_id and node_bus_match
References: <4413F4E5.2040701@papillon.ru> <4414072C.4000706@s5r6.in-berlin.de> <4415064D.8060402@papillon.ru> <44426D6A.5060700@s5r6.in-berlin.de> <44436E18.4060608@papillon.ru> <44443022.5060903@s5r6.in-berlin.de> <44446857.60401@papillon.ru>
In-Reply-To: <44446857.60401@papillon.ru>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 17 22:49:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Rumjantsev Egor <rumjantsev@papillon.ru>
Cc: linux1394-devel@lists.sourceforge.net

Rumjantsev Egor wrote:
> a unit directory doesn't contains any vendor_id

In this case, Linux 2.6 as well as (unmodified) Linux 2.4 would have a 
vendor_id of 0 (i.e. no vendor_id) stored in the struct unit_directory. 
You could locally change nodemgr_bus_match() to also compare the 
node_entry's vendor_id if the unit_directory's vendor_id is 0.

             if ((id->match_flags & IEEE1394_MATCH_VENDOR_ID) &&
-               id->vendor_id != ud->vendor_id)
+               id->vendor_id != (ud->vendor_id ?
+                                 ud->vendor_id : ud->ne->vendor_id))
                     continue;
-- 
Stefan Richter
-=====-=-==- -=-- =--=-
http://arcgraph.de/sr/



