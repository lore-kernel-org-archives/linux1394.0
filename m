Date: Fri, 14 Mar 2014 15:55:37 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH v2] firewire: ohci: fix probe failure with Agere/LSI
	controllers
Message-ID: <20140314155537.59b213a1@stein>
In-Reply-To: <53220C62.1070201@hurleysoftware.com>
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>
	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
	<20140302125259.0bdc6f4d@stein>
	<53132516.9020003@hurleysoftware.com>
	<20140302144403.35bd35bd@stein>
	<53173618.6070105@hurleysoftware.com>
	<20140306203904.256ac82a@stein>
	<53219AAB.4050605@hurleysoftware.com>
	<20140313145925.24db83a7@stein>
	<5321E9DB.7050200@hurleysoftware.com>
	<20140313203920.4d91b481@stein>
	<53220C62.1070201@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: Jay Fenlason <fenlason@redhat.com>, linux1394-devel@lists.sourceforge.net, "stable@vger.kernel.org" <stable@vger.kernel.org>

On Mar 13 Peter Hurley wrote:
> On 03/13/2014 03:39 PM, Stefan Richter wrote:
> > There has been never a report against FW323, FW643, or FW643-e.
> > There has been only your report against FW643-e2 (alias FW643 rev8).
> 
> Nope.
> 
> Tim Jordan's May 2011 report had identical symptoms on FW643 rev8:
> http://marc.info/?l=linux1394-user&m=130576050820414&w=2

Thanks, indeed.

Meanwhile I tried to reproduce the issue with my two newly added FW643-e2,
doing several cold boots, several warm boots, and a large number of
modprobe -r/ modprobe cycles, but the failure did not come up yet.

Instead, the latest modprobe -r/ modprobe loop eventually caused a
JMicron JMB381 [197b:2380] (revision 0) to fail in ohci_enable,
ohci_update_phy_reg(card, 4,...).  This controller is of course not
influenced by either your 3.10 patch or by my 3.14 patch, and it is an
notoriously fragile controller anyway.
-- 
Stefan Richter
-=====-====- --== -===-
http://arcgraph.de/sr/



