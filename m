From: Hugo Villeneuve <hugo@hugovil.com>
Subject: Stopping isochronous transmission
Message-Id: <20040604215622.2823a448.hugo@hugovil.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun  4 18:57:02 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

	I'm using the new raw iso API to transmit isochronous packets. When I want to stop the isochronous transmission, how can I do this? I haven't seen a function in libraw1394 for stopping isochronous transmission? I have tried raw1394_iso_stop(), but then I canno't restart the isochronous transmission after that (I must restart the application).

	Hugo.

-- 
------------------
 Hugo Villeneuve

 hugo@hugovil.com
 www.hugovil.com
------------------



