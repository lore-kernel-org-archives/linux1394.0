From: Gene Heskett <gene.heskett@verizon.net>
Subject: Re: Fw: 2.6.16.1 (1) vs ieee1394 (0)  HELP! (I told the missus I could
 do this)
In-reply-to: <44303E35.4020905@s5r6.in-berlin.de>
Reply-to: gene.heskett@verizononline.net
Message-id: <200604021757.12372.gene.heskett@verizon.net>
MIME-version: 1.0
References: <20060331181814.60b65ea3.akpm@osdl.org>
 <200604021506.30003.gene.heskett@verizon.net>
 <44303E35.4020905@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr  2 14:58:05 2006
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7bit
Content-disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sunday 02 April 2006 17:12, Stefan Richter wrote:
>Gene Heskett wrote:
>...
>
>> I'm building
>> a fresh version of 2.6.16-rc6, but with the ieee1394 tree in it
>> being replaced with that from the 2.6.12 tarball.
>
>...
>
>> drivers/ieee1394/ieee1394_core.c:681: error: structure has no member
>> named `list'
>
>...
>
>Yes, kernel-internal interfaces changed since. Although the 1394
>subsystem is rather self-contained, such source incompatibilities
>between kernel releases do happen circa every other sublevel release.

What I'm going to do next IF I can prevent the FC5 installer from 
mucking with the partitions I just setup on a new 160GB SeaCrate 
sitting on the bus as /dev/hdb, and do it without touching /dev/hda 
(including grub & boot, I can copy that crap over myself), I'm going to 
try and install a dual boot, with FC5 totally self-contained 
on /dev/hdb, with only its kernel and initrd copied to /dev/hda1 
(/boot) and suitable entries carved into grub.conf.

I don't want in this case to use the /var I have setup on /dev/hdd cause 
theres too much thats not common to the two systems to share a /var.

Is there anything about the project at hand (making kino capable of 
importing video from my camera, and then editing it & making dvd's out 
of a vhs tape at about 1 a day, which will keep me busy for weeks) that 
will bite me once I get that done?

Any other software I should look at besides kino?

After my comment re the slow mail server, the last echo came back in 
about 10 minutes.  A temporary nilmerg?

-- 
Cheers, Gene
People having trouble with vz bouncing email to me should add the word
'online' between the 'verizon', and the dot which bypasses vz's
stupid bounce rules.  I do use spamassassin too. :-)
Yahoo.com and AOL/TW attorneys please note, additions to the above
message by Gene Heskett are:
Copyright 2006 by Maurice Eugene Heskett, all rights reserved.



