Message-ID: <3E8D54B9.1060700@wurmsdobler.org>
From: Peter Wurmsdobler <peter@wurmsdobler.org>
MIME-Version: 1.0
Subject: listen to iso channels
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr  4 01:52:01 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,
Using libraw1394, I would like to listen first to the broadcast channel. 
I should be receiving here an MCAP message from another node with the 
multicast channel. Then I would like to set up another listerner for 
that channel, where asynchronous stream messsages should come in. Does 
libraw1394 support these messages? Can I set up a handler for a channel 
if there are only asynch messages?
peter




