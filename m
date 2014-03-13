Message-ID: <53221DA1.3070605@ladisch.de>
Date: Thu, 13 Mar 2014 22:05:37 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH v2] firewire: ohci: fix probe failure with Agere/LSI
	controllers
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>	<20140302125259.0bdc6f4d@stein>	<53132516.9020003@hurleysoftware.com>	<20140302144403.35bd35bd@stein>	<53173618.6070105@hurleysoftware.com>	<20140306203904.256ac82a@stein>	<53219AAB.4050605@hurleysoftware.com>	<20140313145925.24db83a7@stein>	<5321E9DB.7050200@hurleysoftware.com>
	<20140313203920.4d91b481@stein>
In-Reply-To: <20140313203920.4d91b481@stein>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>, Peter Hurley <peter@hurleysoftware.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>

Stefan Richter wrote:
> Otherwise, related or not, there has been Clemens' reply to Jay on
> January 31:
>     > Jay Fenlason wrote:
>     >> on a machine here with a LSI FW322/323 chip, firewire_ohci sometimes (~20% of
>     >> the time or so) fails to probe successfully because it fails to read phy reg 4.
> [This was the frequent read_phy_reg failure during .probe() due to bd972688.]
>     > I got a few of these messages for my LSI FW643e; sometimes when unloading
>     > firewire-ohci.
> [i.e. an occasional read_phy_reg failure during .remove().]
>
> Clemens, is it an FW643-e (rev7) or FW643-e2 (rev8)?

rev8.  Probing is phy reg 1/5, removing reg 4.


Regards,
Clemens



