Message-ID: <4CEA73BF.6060400@ladisch.de>
Date: Mon, 22 Nov 2010 14:44:31 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: AR rewrite
References: <4CE4E5AD.6060100@ladisch.de>
	<1290396143.24787.1.camel@maxim-laptop>
In-Reply-To: <1290396143.24787.1.camel@maxim-laptop>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Maxim Levitsky <maximlevitsky@gmail.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Maxim Levitsky wrote:
> This patch crashes at least my desktop upon firewire transfer.

Ouch.

What kind of transfer?  (In theory, this code gets used as soon as
the core tries to read the config ROM of other devices on the bus.)


Regards,
Clemens



