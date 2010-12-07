Message-ID: <4CFDFBB0.8050804@ladisch.de>
Date: Tue, 07 Dec 2010 10:17:36 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Issue with firewire from 2.6.35.9 to 2.6.36.1
References: <1291592226.7134.1.camel@pheuri.wyrms.net>	<1291594279.9196.2.camel@maxim-laptop>	<20101206082918.6d1ccc41@stein>	<1291673087.4022.2.camel@pheuri.wyrms.net>
	<20101207092735.48b82c40@stein>
In-Reply-To: <20101207092735.48b82c40@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, linux-kernel@vger.kernel.org

Stefan Richter wrote:
> I wonder which of our options is preferable:
>   - Change fw-ohci from MSI blacklisting to whitelisting.  Agere FW643
>     rev 07 is the only chip that can be whitelisted.
>   - Simply drop MSI support altogether.

That depends on whether the maintainer can afford the effort of
maintaining the whitelist.


Regards,
Clemens



