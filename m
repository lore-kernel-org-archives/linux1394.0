Message-ID: <4CE0F73F.40707@ladisch.de>
Date: Mon, 15 Nov 2010 10:02:55 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/3] firewire: ohci: workaround TI chips not honoring
	res_count on ar context start.
References: <1289692554-16679-1-git-send-email-maximlevitsky@gmail.com>
	<1289692554-16679-3-git-send-email-maximlevitsky@gmail.com>
In-Reply-To: <1289692554-16679-3-git-send-email-maximlevitsky@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Maxim Levitsky <maximlevitsky@gmail.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Maxim Levitsky wrote:
> They just set it to req_count, and thus break read pointer assumptions.

AFAIK the OHCI spec says that res_count is never read by the controller.


Regards,
Clemens



