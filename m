Message-ID: <3DCE8020.80509@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: cycle master
References: <001d01c28885$c3869440$2b416b82@ai.sri.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 10 07:51:02 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Kurt Konolige wrote:
> Manfred, in regards to the last proposal in this message, it would be a nice
> generalization of the hpsb reset routine to take a node id that is the
> intended target of the root holdoff, for the XXX_RESET_FORCE_ROOT flags.
> Whatever bus reset logic is eventually implemented, can use this facility.

Of course that could be done very easily. It is a 10 minute hack to send 
the appropriate phy configuration packet just before the bus reset, but 
I think, that should not be part of hpsb_reset_bus (because it is not 
part of the bus reset; it has to be done prior to the reset).

Manfred




