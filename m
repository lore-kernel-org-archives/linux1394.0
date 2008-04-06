Message-ID: <47F8E763.3090805@s5r6.in-berlin.de>
Date: Sun, 06 Apr 2008 17:08:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: don't append to AT context when its
	not	active
References: <200804041705.16864.jwilson@redhat.com>
In-Reply-To: <200804041705.16864.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: Kristian Hoegsberg <krh@redhat.com>, linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Jarod Wilson wrote:
> I finally tracked down the issues with this JMicron PCI-e card

Congrats.

...
> To go along with this change and to make it more obvious when this condition
> triggers, I've set the busReset bit in the IntMask and enabled logging it, but
> we still only actually take action and do our full bus reset handling
> routine triggered off of selfIDComplete.

What about

static irqreturn_t irq_handler(int irq, void *data)
{
...
	reg_write(ohci, OHCI1394_IntEventClear, event);

which will now prematurely clear OHCI1394_busReset?
Maybe write only event & ~OHCI1394_busReset here?
-- 
Stefan Richter
-=====-==--- -=-- --==-
http://arcgraph.de/sr/



