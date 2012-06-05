Message-ID: <4FCE4EE0.9030804@web.de>
Date: Tue, 05 Jun 2012 20:24:32 +0200
From: Christoph Kuhr <christoph.kuhr@web.de>
MIME-Version: 1.0
Subject: help with IEC61883 and IEEE1394 / IEEE1722
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

im currently trying to write an audio video bridging library.

AVB (IEEE 802.1AVB) uses a Layer2 AV transport protocol, IEEE 1722
called avbtp.
It encapsulates the IEC 61883 Protocol, so my idea was to just adapt
libiec61883 to libieee1722.
I wanted to implement a new handler, overload functions and an enum type
for choosing the physical layer (fw/avb).
But now that i started with the code im not quite sure if this is going
to work.

What do you think would be a good way of reusing your library?


Thanks and best regards,
Christoph Kuhr



