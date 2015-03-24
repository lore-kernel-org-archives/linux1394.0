Message-ID: <5511AD8F.2020205@ladisch.de>
Date: Tue, 24 Mar 2015 19:31:43 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Driver traffic sniffing?
References: <418E609A439.00000165magnusla@inbox.com>
In-Reply-To: <418E609A439.00000165magnusla@inbox.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Magnus La <magnusla@inbox.com>, linux1394-devel@lists.sourceforge.net

Magnus La wrote:
> I've been searching for a way to sniff the firewire traffic of
> a system (via the driver).  [...]
> However, to me it seems that that would only be required if one
> wanted to sniff the traffic between two other firewire devices. But
> in many cases it would probably be perfectly acceptable to just
> sniff the traffic that is leaving/arriving the firewire driver (that
> is, only between my system and the connected firewire device).

This is possible with the debug option of the firewire-ohci module.


Regards,
Clemens



