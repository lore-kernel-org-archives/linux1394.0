Message-ID: <46506F7C.30405@s5r6.in-berlin.de>
Date: Sun, 20 May 2007 17:55:40 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Fix/add raw1394 CONFIG_COMPAT code
References: <20070507021447.GA22197@vana.vc.cvut.cz>
	<200705201703.37561.arnd@arndb.de>
	<46506912.9020904@s5r6.in-berlin.de>
	<200705201737.40631.arnd@arndb.de>
In-Reply-To: <200705201737.40631.arnd@arndb.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arnd Bergmann <arnd@arndb.de>
Cc: linux1394-devel@lists.sourceforge.net, dan@dennedy.org, linux-kernel@vger.kernel.org

Arnd Bergmann wrote:
> On Sunday 20 May 2007, Stefan Richter wrote:
>> maybe we should change
...
>> struct raw1394_cycle_timer {
...
>> before a libraw1394 with get-cycle-timer support is released.
> 
> Yes, if you still have the chance to change this without breaking
> users, that would be ideal.
> 
> I assume that struct raw1394_iso_packets is already set in stone,
> right? Otherwise it would be good to make that a compatible structure
> as well.

Alas it's a few years too late for raw1394_iso_packets.
-- 
Stefan Richter
-=====-=-=== -=-= =-=--
http://arcgraph.de/sr/



