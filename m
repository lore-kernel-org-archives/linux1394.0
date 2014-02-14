Date: Fri, 14 Feb 2014 14:45:40 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] make read_phy_reg more robust when dealing with flaky
	hardware
Message-ID: <20140214144540.7b4b20e0@stein>
In-Reply-To: <52FD3901.7050708@hurleysoftware.com>
References: <20140131183504.GC3312@redhat.com>
	<52FD3901.7050708@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On Feb 13 Peter Hurley wrote:
> 2) Even though this FW323 is a OHCI 1.0 device, the PHY is probably 1394a,

More precisely, FW323 is an IEEE 1394a:2000 compliant link and phy, whose
link complies with OHCI-1394 1.1 but can be configured via EEPROM to
operate in OHCI-1394 1.0 mode.  Many (but not all) card manufactures
configure FW323 to OHCI-1394 1.0 mode.  This includes Apple PCs and
laptops with onboard FW323 which (as far as I am aware, all) are configured
to OHCI-1394 1.0 by Apple.  (I don't know why FW323 offers this downgrade
option, nor why vendors use it.)
-- 
Stefan Richter
-=====-====- --=- -===-
http://arcgraph.de/sr/



