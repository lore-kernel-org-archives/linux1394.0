From: Martin Mueller <mm@sig21.net>
Subject: Re: 200GB WD drive only 137GB usable
Message-ID: <20030313225418.GD1396@cicero.werkleitz.de>
References: <20030313222240.GB1396@cicero.werkleitz.de> <NDBBLGIKBJENLAMOLFHGCEDJBLAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGCEDJBLAB.mknecht@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 13 14:55:09 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, Mar 13, 2003 at 02:32:11PM -0800, Mark Knecht wrote:
> 
> I think that sort of makes my point - if it has 512-byte hdwr sectors, then
> hasn't it been partitioned and formatted already?

Nope, clusters are "soft sectors" DOS used to get around the 20MB
problem, when 20MB disks where state of the art and FAT had only
12 bits (since no one could imagine that anybody would need more than
20Mb for DOS) ...

> It might be that you need to make the clusters larger or something.....
> 
> And then running it on a machine named 'Judas' is probably not the best
> idea... ;-)

Well, it ran Windows, before I owned it, so I called it judas. ;-)

bye
  MM
--
The day Microsoft makes something that doesn't suck is probably
the day they start making vacuum cleaners.



