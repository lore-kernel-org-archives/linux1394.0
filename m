Date: Tue, 26 Mar 2013 14:16:43 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: Fix 'failed to read phy reg' on FW643 rev8
Message-ID: <20130326141643.12ab44f7@stein>
In-Reply-To: <1364154869.3204.7.camel@thor.lan>
References: <1364059839-3335-1-git-send-email-peter@hurleysoftware.com>
	<514E26E3.3070608@ladisch.de> <1364082865.3437.10.camel@thor.lan>
	<1364154869.3204.7.camel@thor.lan>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 24 Peter Hurley wrote:
> This patch is an insufficient fix.
> 
> It is timing related. Currently, it looks like the PHY core of the
> FW643E-2 is timing from the start of LPS to completing the 1394a
> enhancement enable.

What if you configure firewire-ohci to be loaded with quirks=8?
-- 
Stefan Richter
-=====-===-= --== ==-=-
http://arcgraph.de/sr/



