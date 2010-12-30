Date: Thu, 30 Dec 2010 16:57:20 -0500
From: Jarod Wilson <jarod@redhat.com>
Subject: Re: [PATCH] firewire: use split transaction timeout only for split
	transactions
Message-ID: <20101230215720.GA16091@redhat.com>
References: <4D0625F2.4080508@ladisch.de> <20101213192621.53602727@stein>
	<4D072365.7090907@ladisch.de> <20101214204204.18b6de2b@stein>
MIME-Version: 1.0
In-Reply-To: <20101214204204.18b6de2b@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Dec 14, 2010 at 08:42:04PM +0100, Stefan Richter wrote:
> On Dec 14 Clemens Ladisch wrote:
> > Stefan Richter wrote:
[...]
> > Somehow detect this condition, log an error message, and cancel all
> > submitted packets.
> > 
> > Does the DMA context actually die, i.e., set the "dead" bit?
> 
> I will have to investigate that eventually.  Maybe Jarod remembers some
> details.  He already dealt with the AT vs. bus reset issue some time
> before I got my motherboard with JMB381:
> http://git.kernel.org/linus/76f73ca1b291a8d014ff0d2d802c817404dd9887
> (This workaround still has a race condition of course, and this
> condition does actually happen in my experience, as mentioned.)

I've only got vague recollections of the details of the issue, I'm afraid,
so I'm not likely to be of much help. (Haven't really had a chance to
touch firewire at all in some time now).

-- 
Jarod Wilson
jarod@redhat.com




