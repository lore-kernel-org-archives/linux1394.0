From: Ben Collins <bcollins@ubuntu.com>
Subject: Re: [patch] some performance optimisations for review
In-reply-to: <44621282.3020202@joow.be>
Message-id: <1147287484.3877.20.camel@grayson>
MIME-version: 1.0
References: <445FAA60.1070107@joow.be> <44611189.6060709@s5r6.in-berlin.de>
 <4461B23E.90208@joow.be> <4461D122.3070001@s5r6.in-berlin.de>
 <44621282.3020202@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 10 11:59:05 2006
Content-type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2006-05-10 at 18:19 +0200, Pieter Palmers wrote:
> The thing is that I don't recall seeing any "cross-flag" influence in 
> the interrupt handler, i.e. it looks as if it is independant of the 
> processing order.

I can't recall the exact ordering, but there is a special situation in
the IRQ handler, I think relating to req/req-ack/req-resp.

We used to attempt a very clever optimization based on how things should
work, but sometimes we got the resp before the ack, which caused all
kinds of ugliness.

Just something to watch out for if you plan on optimizing this stuff.

-- 
Ubuntu     - http://www.ubuntu.com/
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
SwissDisk  - http://www.swissdisk.com/




