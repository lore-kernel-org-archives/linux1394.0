From: Hugo Villeneuve <hvilleneuve@cvds.com>
Subject: Re: Error when sending PHY configuration packets (Agere FW323 chip)
Message-Id: <20031115174347.2abe3f02.hvilleneuve@cvds.com>
In-Reply-To: <1068583970.10169.64.camel@stevek.sncorp.intranet.com>
References: <1068512015.10169.49.camel@stevek.sncorp.intranet.com>
	<20031111021030.GK7904@phunnypharm.org>
	<1068569754.10169.55.camel@stevek.sncorp.intranet.com>
	<20031111192346.GN7904@phunnypharm.org>
	<20031111150740.19481f83.hvilleneuve@cvds.com>
	<1068583970.10169.64.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 15 14:47:07 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Tue, 11 Nov 2003 12:52:50 -0800
Steve Kinneberg <kinnebergsteve@acmsystems.com> wrote:

> As the typical suggestion goes, try the SVN version of the drivers.  The
> 1394 code in a stock 2.4.21 is fairly old, and there have been some bug
> fixes regarding PHY config packet stuff along the way.  That's no
> guarantee that it'll fix your problem, but it's something to try.

	Thank-you, I tried the SVN version and my Belkin card seems to be working fine now.

	But now I have a new problem, I'm no longer able to stream audio using the amdtp driver. Has something changed from stock kernel version 2.4.21 compared to the SVN version? The audio streaming was working nicely before when I used kernel 2.4.21.

	Hugo.



