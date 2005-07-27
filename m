Message-ID: <42E7C093.3040200@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Topology Tool
References: <6d00810f8ee44a616bd7c05c36056bb8@key.net>
In-Reply-To: <6d00810f8ee44a616bd7c05c36056bb8@key.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 27 10:14:20 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Travis Griggs wrote:
...
> which node is the one you're running 
> the little program from. Is there a way to determine that? I have a 
> hunch that it might be something to do with raw1394_get_local_id(). A 
> simple printf of that value, revealed that if its in there, it's buried 
> with some other bits.

raw1394_get_local_id() should return the node ID of the local node.

	node ID = bus ID << 6 | phy ID
	phy ID = node ID & 0x3f

The bus ID is always 0xffc0 >> 6 = 1023 because we don't deal with
IEEE 1394.1 bridged buses yet. Self ID packets carry the phy ID.
-- 
Stefan Richter
-=====-=-=-= -=== ==-==
http://arcgraph.de/sr/



