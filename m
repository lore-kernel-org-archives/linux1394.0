Date: Fri, 14 Feb 2014 22:17:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] make read_phy_reg more robust when dealing with flaky
	hardware
Message-ID: <20140214221700.200fca9b@stein>
In-Reply-To: <52FE4C9F.2080005@hurleysoftware.com>
References: <20140131183504.GC3312@redhat.com>
	<52FD3901.7050708@hurleysoftware.com>
	<20140214144540.7b4b20e0@stein>
	<52FE4C9F.2080005@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On Feb 14 Peter Hurley wrote:
> On 02/14/2014 08:45 AM, Stefan Richter wrote:
> > More precisely, FW323 is an IEEE 1394a:2000 compliant link and phy, whose
> > link complies with OHCI-1394 1.1 but can be configured via EEPROM to
> > operate in OHCI-1394 1.0 mode.
[...]
> I didn't realize the FW323 was a 1394a link
> as well (because mine isn't and I don't have access to the LSI technical
> manual on the link).

I don't have a manual either, I am only aware of this sheet:
http://www.lsi.com/downloads/Public/1394%20Products/FW%20322-323/LSI_PB_2pg_FW323_07.pdf
-- 
Stefan Richter
-=====-====- --=- -===-
http://arcgraph.de/sr/



