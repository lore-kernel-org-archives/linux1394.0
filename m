From: Ben Collins <bcollins@debian.org>
Subject: Re: eth1394
Message-ID: <20030411124011.GA415@phunnypharm.org>
References: <1050053752.3133.12.camel@rost>
Mime-Version: 1.0
In-Reply-To: <1050053752.3133.12.camel@rost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 11 05:42:09 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christian Schweineberg <chs@am3.com>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Apr 11, 2003 at 11:35:52AM +0200, Christian Schweineberg wrote:
> Hello to all,
> 
> I've got some problem with the eth1394 modul under SuSE8.1 kernel
> version 2.4.19.
> I've downloaded the last 1394 sources, did kernel and modul compiling
> and everything works fine.Problem is, I can't get any IP connection over
> the 1394 bus. Modul starting seems to go fine.
> 
> Here is a part of the dmesg output after starting 1394 drivers:

Are you trying to connect it to a WinXP machine or something? Seems like
no one reads the docs. Eth1394 does not yet implement all the needed
IP-over-1394 features in order to support that. It is currently only
working for linux-to-linux connections.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



