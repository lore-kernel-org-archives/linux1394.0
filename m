Subject: Re: 2.5.67-mm3: Bad: scheduling while atomic with IEEE1394 then
	hard freeze ( lockup on CPU0)
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20030417181104.3338.qmail@web13702.mail.yahoo.com>
References: <20030417181104.3338.qmail@web13702.mail.yahoo.com>
Message-Id: <1050631549.13844.51.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 17 19:13:01 2003
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Greg Mekkes <mekkes2020@yahoo.com>
Cc: linux1394 <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-04-17 at 11:11, Greg Mekkes wrote:
> --- Steve Kinneberg <kinnebergsteve@acmsystems.com> wrote:
> > On Thu, 2003-04-17 at 01:21, Philippe Gramoullé wrote:
> > > 
> > > ...
> > > 
> > > ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset
> > occurred): 0800FFC0
> > > ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset
> > occurred): 0800FFC0
> > > ieee1394: Host is IRM but not root, resetting
> > 
> > Hmmm.  This seems like an odd message...
> 
> There are two ways I have received messages like this.  I can get a single line
> message as follows when using a D-Link DFW-500 and plugging in a device that
> this card just can't deal with:
> ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset
> occurred): 0800FFC0

Actually, I was referring to the "Host is IRM but not root" message. 
The other one is a bit curious as well.  I'm not that familiar with the
selfid reception on OHCI cards to really know what it means, yet.

- Steve Kinneberg





