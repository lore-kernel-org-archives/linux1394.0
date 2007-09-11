Subject: Re: regression: fireware causes oops during system
From: Ben Collins <ben.collins@ubuntu.com>
In-Reply-To: <20070911190043.GA1577@elf.ucw.cz>
References: <20070911190043.GA1577@elf.ucw.cz>
Date: Tue, 11 Sep 2007 15:08:36 -0400
Message-Id: <1189537716.7620.192.camel@cunning>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pavel Machek <pavel@ucw.cz>
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net, kernel list <linux-kernel@vger.kernel.org>


On Tue, 2007-09-11 at 21:00 +0200, Pavel Machek wrote:
> Hi!
> 
> I noticed empty suspend stopped working around 2.6.23-rc4, and it is
> still present in 2.6.23-rc6. To reproduce
> 
> swapoff -a 
> echo disk > /sys/power/state
> echo disk > /sys/power/state
> 
> Unsetting
> 
> CONFIG_IEEE1394=y
> 
> solves the problem.

Since this is easy to reproduce, can you bisect it down?

-- 
Ubuntu   : http://www.ubuntu.com/
Linux1394: http://wiki.linux1394.org/
SwissDisk: http://www.swissdisk.com/




