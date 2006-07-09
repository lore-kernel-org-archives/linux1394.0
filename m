Message-ID: <44B0AF89.8080804@s5r6.in-berlin.de>
Date: Sun, 09 Jul 2006 09:26:01 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: on patch "update pmac32_defconfig"
References: <44AD0CAF.2080800@s5r6.in-berlin.de>
	<1152392236.11731.481.camel@grayson>
	<44B026D8.8060904@s5r6.in-berlin.de>
	<1152395876.11731.494.camel@grayson>
	<44B041F7.6000302@s5r6.in-berlin.de>
	<1152408557.11731.512.camel@grayson>
In-Reply-To: <1152408557.11731.512.camel@grayson>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@ubuntu.com>
Cc: linux1394-devel@lists.sourceforge.net, Anton Blanchard <anton@samba.org>

Ben Collins wrote:
> Ideally, it would always add the entry when eth1394 is loaded, and never
> be in ieee1394 as default for the host.
...
> The host is not ip1394 capable until eth1394 is loaded.
...

Yes, that would be the more correct approach. It comes with two small 
practical problems though:
  - Hardware browsers or network setup utilities won't show IP1394 as 
available option unless an external IP1394 capable node was plugged in 
or eth1394 was loaded manually or by an init script.
  - If you connect two Linux boxes which both implement the more correct 
behaviour, you also need to load eth1394 manually or by an init script 
on at least one of the two boxes.

The current approach is only a little bit less correct: The IP1394 ROM 
entry is inserted in anticipation that a hotplug event will successfully 
load eth1394 immediately thereafter. In practice, that anticipation is 
always fulfilled.

I think I will post a patch soon which implements the more correct 
behavior as alternative to the current behavior.
-- 
Stefan Richter
-=====-=-==- -=== -=--=
http://arcgraph.de/sr/



