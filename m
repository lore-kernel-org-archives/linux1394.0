From: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Subject: Re: sbp2 kernel 2.6.9 trouble
References: <1098984695.3914.11.camel@localhost>
In-Reply-To: <1098984695.3914.11.camel@localhost>
MIME-Version: 1.0
Message-Id: <200410291448.49676.Andreas.Klauer@metamorpher.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 29 05:49:22 2004
Content-Type: text/plain;
  charset="windows-1252"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Nils Faerber <nils.faerber@kernelconcepts.de>

Am Thursday 28 October 2004 19:31 schrieb Nils Faerber:
> Using vanilla 2.6.9 with or without latest ieee1394 trunk gives me
> various problems. First shocking experience was that the dual bay case
> does not work anymore in any way.

The usual workaround for that problem was to use kernel 2.6.2 or, if that 
isn't possible, replace the ieee1394 trunk of the newer 2.6 kernel with 
the one from 2.6.2.

This worked well for me up to 2.6.8.1. In 2.6.9 however, there seems to be 
a minor problem. When burning DVDs on my ieee1394 writer with growisofs, 
the attempt to reload the tray after burning fails. The drive opens, but 
doesn't close again. In 2.6.8.1, it opens and closes as it should.

At the same time, I get 5-10 of these messages in my kernel log:
ieee1394: sbp2: Bus reset in progress - rejecting command

I'm still using 2.6.9 with this workaround and haven't experienced any data 
corruption on my sbp2 hard disk so far, but nevertheless you should be 
aware that this workaround obviously is a bit shakey.

There is a lot of information on this list already as to why support for 
dual bay cases is broken since kernel 2.6.4 (check the archives if you're 
interested), but so far nobody either had the know-how or the time to come 
up with a patch.

HTH
Andreas



