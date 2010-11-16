Subject: Re: [PATCH 2/3] firewire: ohci: workaround TI chips not honoring
	res_count on ar context start.
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <4CE0F73F.40707@ladisch.de>
References: <1289692554-16679-1-git-send-email-maximlevitsky@gmail.com>
	<1289692554-16679-3-git-send-email-maximlevitsky@gmail.com>
	<4CE0F73F.40707@ladisch.de>
Date: Tue, 16 Nov 2010 04:53:53 +0200
Message-ID: <1289876033.16486.19.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Mon, 2010-11-15 at 10:02 +0100, Clemens Ladisch wrote:
> Maxim Levitsky wrote:
> > They just set it to req_count, and thus break read pointer assumptions.
> 
> AFAIK the OHCI spec says that res_count is never read by the controller.
> 
> 
> Regards,
> Clemens

It says almost  everywhere that hardware 'updates' the  resCount, which
implies read and then write.

But anyway the spec also says that 

'Software must initialize resCount to the value of reqCount'

So that implies that on context start, we do need to initialize that
field.

Anyway my Ricoh and TI devices behave differently.
Upon context start Ricoh honors the res_count and writes packet as such.
TI starts the write from start of the buffer, and writes the res_count
accordantly.
Assuming now that TI is correct here, we still need the same thing, we
need to 'initialize resCount to the value of reqCount'.

Best regards,
	Maxim Levitsky







