Message-ID: <405336BB.3030005@bitplanet.net>
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Nosy status
References: <4052517E.3080902@controlnet.com>
In-Reply-To: <4052517E.3080902@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 13 08:29:35 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Mark Knecht wrote:
> Kristian,
>    Please excuse me cross posting, but I don't remember who on which 
> lists wanted to know about running this cool little program.
> 
>    I made a lot of headway today getting ready to run nosy. I took one 
> of my lab machines and completely switched it over from Redhat to Gentoo 
> 2004.0, installed the PCI Lynx, got the Nosy code from your web page, 
> got it built and was been able to insmod the nosy driver.

That's pretty cool.  And it works fine with the fw-depot pci-lynx card?

>    Unfortunately, when I first tried to run `dump` it segfaulted. It 
> took me quite awhile to figure out that it actually *requires* me to 
> choose a view! Once I did that I started getting results:

Ugh, that's not very userfriendly :)  But it should default to packet 
view if nothing is specified; both the tar.gz snapshot and the svn 
version does this.  I doesn't crash for me, could you try to run it 
under gdb to get a stack-trace?  Just do

	$ gdb dump
	(gdb) run

and when it crashes type at the gdb prompt:

	(gdb) bt

[...]

> Great work my friend, and thanks again for the quick pointer to the 
> folks I got the PCI Lynx card from. So far it all looks quite good and 
> useful. I can generate bus resets using gscanbus and see what's 
> happening quite nicely.

Good stuff, glad to hear that it's useful.

Kristian



