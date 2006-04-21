From: Ben Collins <bcollins@ubuntu.com>
Subject: Re: [patch] replace modulo operation by branch in libraw1394
In-reply-to: <4447D45A.90808@joow.be>
Message-id: <1145636040.21176.4.camel@grayson>
MIME-version: 1.0
References: <4447D45A.90808@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 21 09:15:03 2006
Content-type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2006-04-20 at 20:35 +0200, Pieter Palmers wrote:
> The title says it all I guess.
> 
> replaces anu modulo operator that is called after an increment-by-one by 
> a branch based equivalent. This compiles into more efficient code on x86.

How much more efficient? Do you have some assembly or numbers to prove
that this is the case? I really like the readability of the code that is
already there, so unless it's a measurable improvement, I'd have to say
-1 to the patch (note, it's not my decision, just putting in my two
cents).

-- 
Ubuntu     - http://www.ubuntu.com/
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
SwissDisk  - http://www.swissdisk.com/




