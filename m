Message-ID: <3F7765DB.1010801@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Incremental Bus Scan
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Sep 28 15:53:02 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi all,

I would like to introduce the incremental bus scan algorithm to you. The 
general idea of this technique is to use the self IDs to deduce changes 
in topoplogy and node IDs after bus resets, without re-reading GUIDs 
from the other node.  The effect is that we eliminate all bus traffic 
after bus reset, except for probing newly attached nodes.  By separating 
the node ID update from the device discovery, the discovery becomes more 
robust and we can defer it a few seconds so that things settle down.

I have described the technique in more detail here

	http://bitplanet.net/bus-scan

and there is a userspace demo-program that you can download. The program 
is under the same BSD-license as the csr1212 files - I think it was a 
nice idea to put the csr1212 files under that license so I did the same 
with this example code.

The next step for me is to integrate this with the Linux 1394 drivers. 
This will mean big changes to core parts of the stack - all the self ID 
handling and speed map calculation in ieee1394_core.c will be replaced, 
and the lower parts of the nodemgr must be rewritten.  The new, shiny 
sysfs integration (which is pretty cool!) will be untouched, as will 
upper and lower level drivers.  I suggest that this work takes place on 
a branch, and then we merge it into trunk once it is sufficiently mature.

Once in place, the data structure created by the algorithm, will allow 
us to calculate proper 1394b speed maps, as well as max hop count, which 
is used for gap count optimization.

Please tell me what you think,

Kristian




