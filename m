From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: 2.5 status?
Message-ID: <20030106180930.A15353@morpheus>
References: <Pine.LNX.4.33L2.0301060952440.15416-100000@dragon.pdx.osdl.net>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.33L2.0301060952440.15416-100000@dragon.pdx.osdl.net>; from rddunlap@osdl.org on Mon, Jan 06, 2003 at 09:57:29AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan  6 15:10:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Randy.Dunlap" <rddunlap@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net

* Randy.Dunlap (rddunlap@osdl.org) wrote:
> Can someone give me a brief 2.5(.54) status?
> What should/should not be expected to work?
> Is 2.5.latest a viable target currently?

The Linus kernel usually lags our development a bit - we recommend
trying the latest code from our SVN repository (instructions here
http://www.linux1394.org/svn.html). It's a drop-in replacement for
drivers/ieee1394 in the kernel tree.

Tthe basic ohci1394 driver is pretty stable; I have a SIIG OHCI
adapter which works fine. Of course we are interested in any bug
reports...

Dan



