Subject: Re: Hotplug patch
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <41B5D3A6.5090303@osdl.org>
References: <1102317667.1842.23.camel@spiff>
	 <1102392832.6743.31.camel@kino.dennedy.org>  <41B5D3A6.5090303@osdl.org>
Message-Id: <1102467771.4251.6.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec  7 17:09:00 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Randy.Dunlap" <rddunlap@osdl.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2004-12-07 at 08:00 -0800, Randy.Dunlap wrote:
> For eth1394, ah, I just looked and I don't see why a change is
> needed (now).  It now says:
> config IEEE1394_ETH1394
> 	tristate "Ethernet over 1394"
> 	depends on IEEE1394 && EXPERIMENTAL && INET
> and INET cannot be set without NET being set.
> 
> I suggest that you drop the "SELECT NET" patch.

It was not added for eth1394, although that seems like a logical
conclusion. Rather, it was added because various routines in ieee1394
core are using skb and because making NET a dependency only can be
confusing in the menuconfig and xconfig - like how do I turn this sucker
on?
Actually, I see now it was Adrian Bunk who had submitted it. Please,
what do you recommend now?





