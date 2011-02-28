Date: Mon, 28 Feb 2011 14:39:19 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 2/2] firewire: core: avoid allocating channels with a
	small number
Message-ID: <20110228143919.0a7cf924@stein>
In-Reply-To: <20110131161946.774c8807@stein>
References: <4D4695FA.6080401@ladisch.de>
	<20110131161946.774c8807@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Pushed out to linux1394-2.6.git:

Clemens Ladisch (3):
      firewire: core: rename some variables
      firewire: ohci: prevent iso completion callbacks after context stop
      firewire: ohci: prevent starting of iso contexts with empty queue

Not committed: firewire: core: avoid allocating channels with a small
number.  I don't consider it in scope of firewire-core to mediate between
applications which implement channel allocation per IEEE 1394 and unit
architecture specifications on one hand and those which don't on the other
hand.
-- 
Stefan Richter
-=====-==-== --=- ===--
http://arcgraph.de/sr/



