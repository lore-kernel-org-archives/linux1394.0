Message-ID: <20040622134203.17152.qmail@web20108.mail.yahoo.com>
From: Jayateerth Fouzdar <fjayateerth@yahoo.com>
Subject: Doubts over IEEE1394 Node addressing Mechanism
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 22 06:43:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

In IEEE1394 bus, each node has addressable space of 16
Tera Bytes (48 bits offset). But my IEEE1394 host PCI
card adapter card has only 4KB of buffer for each
Asynchronous and Isochronous Transactions. When I read
or write at locations greater than this address where
the operations will be performed.
If I want to read/write from another node greater than
the address given above, how IEEE1394 bus will handle
it or how should I take care of it in software?

I would be very thankful if some one can help me on
above issues.

Thanking in advance,
Jayateerth




		
__________________________________
Do you Yahoo!?
New and Improved Yahoo! Mail - Send 10MB messages!
http://promotions.yahoo.com/new_mail 



