From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: diff between recv and send handl
Message-ID: <20030102205149.A2145@morpheus>
References: <3E14D0CF.8010304@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E14D0CF.8010304@keyww.com>; from tgriggs@keyww.com on Thu, Jan 02, 2003 at 03:52:47PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  2 17:59:18 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

> Looking at the typedefs for iso send and recieve handlers, one uses
> an int for the cycle, the other an unsigned int. Shouldn't these be
> similiar?

The difference is deliberate. The receive handler always gets a
correct cycle count (in the range 0-7999 inclusive) so it is
unsigned. When transmitting, however, the cycle count might not be
known. In this case a value of -1 is passed to your handler, to
indicate that the real cycle count is unknown.

[ an example of where this happens is when you start transmitting
without specifying a starting cycle - it is impossible to know what
cycles the first few packets will transmit on, so you'll see -1's -
but after a few packets the timestamp correction algorithm will kick
in and you will get valid cycle counts ]

> Just what does that whole cycle (matching) thing do anyway?

In many isochronous protocols, packets are timestamped with the cycle
count to synchronize the transmitter and receiver.

Regards,
Dan



