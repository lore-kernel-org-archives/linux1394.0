Subject: Re: sbp2 kernel 2.6.9 trouble
From: Nils Faerber <nils.faerber@kernelconcepts.de>
In-Reply-To: <200410291448.49676.Andreas.Klauer@metamorpher.de>
References: <1098984695.3914.11.camel@localhost>
	 <200410291448.49676.Andreas.Klauer@metamorpher.de>
Message-Id: <1099060452.3914.26.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 29 07:36:11 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Cc: linux1394-devel@lists.sourceforge.net

Am Fr, den 29.10.2004 schrieb Andreas Klauer um 14:48:
> Am Thursday 28 October 2004 19:31 schrieb Nils Faerber:
> > Using vanilla 2.6.9 with or without latest ieee1394 trunk gives me
> > various problems. First shocking experience was that the dual bay case
> > does not work anymore in any way.
> The usual workaround for that problem was to use kernel 2.6.2 or, if that 
> isn't possible, replace the ieee1394 trunk of the newer 2.6 kernel with 
> the one from 2.6.2.

Ah, that's neat ;)
I'll try that as soon as the kernel download is complete (I just have
2.6.3 here at hand right now).

> This worked well for me up to 2.6.8.1. In 2.6.9 however, there seems to be 
> a minor problem. When burning DVDs on my ieee1394 writer with growisofs, 
> the attempt to reload the tray after burning fails. The drive opens, but 
> doesn't close again. In 2.6.8.1, it opens and closes as it should.

Oh OK.
I think I can tolerate that as long as the harddisk in my dual bay case
is accessible again - it holds a lot of important data.

> At the same time, I get 5-10 of these messages in my kernel log:
> ieee1394: sbp2: Bus reset in progress - rejecting command
> 
> I'm still using 2.6.9 with this workaround and haven't experienced any data 
> corruption on my sbp2 hard disk so far, but nevertheless you should be 
> aware that this workaround obviously is a bit shakey.

Yes, I'll.
I will also do a diff on the two trees ... maybe I can spot some magical
change which can be reverted by a small patch.

> There is a lot of information on this list already as to why support for 
> dual bay cases is broken since kernel 2.6.4 (check the archives if you're 
> interested), but so far nobody either had the know-how or the time to come 
> up with a patch.

Ah, OK.
I am not susbcribed to the list and browsing/searching using the SF.net
webinterface is quite annoying (slow...)

Thanks for the fast reply!

If I do come up with some findings I'll let you (and the list) know.

> HTH
> Andreas
CU
  nils faerber

-- 
kernel concepts          Tel: +49-271-771091-12
Dreisbachstr. 24         Fax: +49-271-771091-19
D-57250 Netphen          Mob: +49-176-21024535
--




