Message-ID: <1364326097.3866.27.camel@thor.lan>
Subject: Re: [PATCH 1/3] firewire: Alias dev_* log functions
From: Peter Hurley <peter@hurleysoftware.com>
Date: Tue, 26 Mar 2013 15:28:17 -0400
In-Reply-To: <20130326200817.32f714c9@stein>
References: <1364313248-3701-1-git-send-email-peter@hurleysoftware.com>
	<20130326200817.32f714c9@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2013-03-26 at 20:08 +0100, Stefan Richter wrote:
> On Mar 26 Peter Hurley wrote:
> > Convert dev_xxxx(ohci->card.device, ...) log functions to
> > ohci_xxxx(ohci, ...).
> > 
> > Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
> 
> You describe what you do but not why you do it.
> 
> Is it because you can save one code line in some instances of dev_...
> calls?

I think contributors sometimes leave out important information from log
messages in an effort to fit the format string in 80 chars.

It's not so much about saving one code line, but more to do with
readability like this:

	if (some condition) {
		dev_notice(ohci->card.device,
			   "some message about an important error\n");
	}

as opposed to

	if (some condition)
		ohci_notice(ohci, "some message about an important error\n");

> On the other hand, I can see one downside to this:  Readers who do not
> read drivers/firewire/ohci.c every other week know what dev_notice() is
> but may have to look up what ohci_notice() is.

This is fairly common idiom elsewhere in the tree, but if you don't like
it, I'll drop it.

Regards,
Peter Hurley





