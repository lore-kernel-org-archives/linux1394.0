Message-ID: <20030417181104.3338.qmail@web13702.mail.yahoo.com>
From: Greg Mekkes <mekkes2020@yahoo.com>
Subject: Re: 2.5.67-mm3: Bad: scheduling while atomic with IEEE1394 then hard freeze ( lockup on CPU0)
In-Reply-To: <1050598455.7574.2435.camel@stevek>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 17 11:12:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--- Steve Kinneberg <kinnebergsteve@acmsystems.com> wrote:
> On Thu, 2003-04-17 at 01:21, Philippe Gramoullé wrote:
> > 
> > ...
> > 
> > ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset
> occurred): 0800FFC0
> > ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset
> occurred): 0800FFC0
> > ieee1394: Host is IRM but not root, resetting
> 
> Hmmm.  This seems like an odd message...

There are two ways I have received messages like this.  I can get a single line
message as follows when using a D-Link DFW-500 and plugging in a device that
this card just can't deal with:
ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset
occurred): 0800FFC0

In this case it was a JVC SR-VS30, but typically any Sony camera will do this
also.  This is using linux-2.4-874.  I was hoping that possibly all the trouble
that several of us were having with these D-Link cards a while back was maybe
now a non-issue.

The second way I get the above messages, the whole thing as is, is to plug in a
DataVideo DAC-100 into a Unibrain card without attempt_root=1. This was either
with 810 or 854, not 874 - different machine in a different location.

Greg Mekkes




__________________________________________________
Do you Yahoo!?
The New Yahoo! Search - Faster. Easier. Bingo
http://search.yahoo.com



