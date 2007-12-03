Message-ID: <47548A38.8080002@redhat.com>
Date: Mon, 03 Dec 2007 17:59:04 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Iso Receive support (juju), v3
References: <47544E40.6060004@redhat.com> <4754741F.50505@s5r6.in-berlin.de>
In-Reply-To: <4754741F.50505@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Jarod Wilson wrote:
>> Third rendition of FireWire OHCI 1.0 Isochronous Receive support,
[...]
> Dvgrab still stops capturing after 1 frame with my VIA VT6306(?) rev.46
> based CardBus card in all tests, but I did only a few tests with that card.

I'm going to wager that whatever it is, its probably the same thing 
hitting me with my OHCI 1.0 VT6307 systems. I've put it on my todo list 
to do some further debugging on those things, though I have a few other 
(mostly non-firewire) things on my docket that I need to take care of first.

> Patch has been committed to linux1394-2.6.git.  Will probably forward it
> to Linus by the end of the week.

Awesome, glad to hear it. I also put this version of the code into the 
Fedora 7, 8 and devel kernels this afternoon.h

> Thanks a lot.

And thank you for the review and testing, much appreciated!

Ah, I should also mention that on my todo list, just below VT6307 
debugging, is refactoring the iso receive code a bit to eliminate as 
much of the duplication as possible...

Also, thanks much for updating http://wiki.linux1394.org/JujuMigration, 
I was about to have a go at it myself, but I see its already been taken 
care of. :)

-- 
Jarod Wilson
jwilson@redhat.com



