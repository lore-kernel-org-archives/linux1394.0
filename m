Date: Fri, 14 Mar 2014 19:00:57 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH v2] firewire: ohci: fix probe failure with Agere/LSI
	controllers
Message-ID: <20140314190057.524d4a9a@stein>
In-Reply-To: <20140314155537.59b213a1@stein>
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
	<20140314155537.59b213a1@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: Jay Fenlason <fenlason@redhat.com>, linux1394-devel@lists.sourceforge.net

(dropped Cc: stable)
On Mar 14 Stefan Richter wrote:
> Meanwhile I tried to reproduce the issue with my two newly added FW643-e2,
> doing several cold boots, several warm boots, and a large number of
> modprobe -r/ modprobe cycles, but the failure did not come up yet.

PS:
I tried with CONFIG_HZ=1000 as well as with 100, which I presume has
negligible effect on msleep(50) in ohci_enable but could affect
read/write_phy_reg with their  msleep(1).  Furthermore I had one of
the two FW643-e2 connected with a Terratec Phase X24FW with TSB41AB2 1394a
phy during the tests, and the other one not connected to any other phy.

Anyone have an idea how I could increase the likelihood to hit the
problem?
-- 
Stefan Richter
-=====-====- --== -===-
http://arcgraph.de/sr/



