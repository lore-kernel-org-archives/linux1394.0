From: Gene Heskett <gene.heskett@verizon.net>
Subject: Re: Fw: 2.6.16.1 (1) vs ieee1394 (0)  HELP! (I told the missus I could
 do this)
In-reply-to: <442E4FC8.3060305@s5r6.in-berlin.de>
Reply-to: gene.heskett@verizononline.net
Message-id: <200604011053.00546.gene.heskett@verizon.net>
MIME-version: 1.0
References: <20060331181814.60b65ea3.akpm@osdl.org>
 <442E4FC8.3060305@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  1 07:54:02 2006
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7bit
Content-disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

On Saturday 01 April 2006 05:02, Stefan Richter wrote:
>> Date: Fri, 31 Mar 2006 18:12:26 -0500
>> From: Gene Heskett <gene.heskett@verizon.net>
>> To: linux kernel mailing list <linux-kernel@vger.kernel.org>
>
>...
>
>> its blank and kino is locked up, needing kde's emergency kill
>> the process to kill it when I click on the closing x.
>
>...
>
>> Mar 31 17:31:28 coyote kernel: ohci1394: fw-host0: Waking dma ctx=0
>> ... processing is probably too slow
>
>...
>
>> The last time I ran this config to do some movie editing of a
>> wedding, along about June of last year, it all Just Worked.
>
>...
>
>If it is a kernel regression, then it may have happened already after
>2.6.12 = before 2.6.13. That is, there were two or three users who
>reported a post 2.6.12 regression of isochronous transmission which
> has not been debugged yet. I don't know if reception is similarly
> affected.
>
>(I don't run any isochronous applications myself.)

So it appears that to help, I'll need to turn on what is called 
excessive debugging output and reboot to it.  Thats done and a 
'time ./makeit' is running.  This is a script I wrote quite a while 
back to do the majority of the work & all I need to do when its done is 
edit grub.conf if its a new kernel version.  Sprinkled liberally with 
&& line endings, if there is an error, it dies right there instead of 
scrolling it off screen 200k into the history.  If anybody is 
interested I can post it and let the smart folks see if I'm doing it 
all correctly.

-- 
Cheers, Gene
People having trouble with vz bouncing email to me should add the word
'online' between the 'verizon', and the dot which bypasses vz's
stupid bounce rules.  I do use spamassassin too. :-)
Yahoo.com and AOL/TW attorneys please note, additions to the above
message by Gene Heskett are:
Copyright 2006 by Maurice Eugene Heskett, all rights reserved.



