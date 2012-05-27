Message-ID: <4FC25F00.3040409@ladisch.de>
Date: Sun, 27 May 2012 19:06:08 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/3 v2 RFC] firewire: ohci: handle register access failure
	in SClk domain
References: <20120527171402.4085250a@stein> <20120527171524.0592eb78@stein>
In-Reply-To: <20120527171524.0592eb78@stein>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Ayan George <ayan.george@canonical.com>, linux1394-devel@lists.sourceforge.net, "Jennifer Li (TP)" <Jennifer.Li@o2micro.com>

Stefan Richter wrote:
> This patch adds a check for regAccessFail at each and every register
> access within the SClk domain.  If the access failure is encountered,
> an error is propagated to upper layers.

So if the only practical difference is that the driver initialization
fails, wouldn't it be simpler to check regAccessFail once, at the end of
ohci_enable()?


Regards,
Clemens



