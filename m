Subject: An idea for the nodemgr
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1053648470.2156.4154.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 22 17:08:18 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

I'm looking at converting eth1394 to use the EUI (aka GUID) for the
hardware address and have some driver specific data that needs to be
associated with the GUID and would persist across bus resets for nodes
that were not removed.

My idea is that struct node_entry be extended in such a way that it
could reference driver specific data.  I'm not sure what mechanism to
use to lookup a reference to a driver's data (an O(1) algorithm would be
ideal).

Basically, I'm wondering what people think of high level drivers being
able to store driver specific data with a node and be able to reference
it by GUID.  Are there any drivers out there other than eth1394 that
could use such functionality?

Thanks,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




