From: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Subject: Re: sbp2 kernel 2.6.9 trouble
References: <1098984695.3914.11.camel@localhost> <200410291448.49676.Andreas.Klauer@metamorpher.de> <1099060452.3914.26.camel@localhost>
In-Reply-To: <1099060452.3914.26.camel@localhost>
MIME-Version: 1.0
Message-Id: <200410291724.11723.Andreas.Klauer@metamorpher.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 29 08:24:08 2004
Content-Type: text/plain;
  charset="windows-1252"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Nils Faerber <nils.faerber@kernelconcepts.de>
Cc: linux1394-devel@lists.sourceforge.net

Am Friday 29 October 2004 16:34 schrieb Nils Faerber:
> Ah, that's neat ;)
> I'll try that as soon as the kernel download is complete (I just have
> 2.6.3 here at hand right now).

I had stability issues with ieee1394/SBP2 in kernel 2.6.3. Others reported 
problems with this kernel too, so definitely don't touch it. Although it 
was the last 2.6 kernel that successfully detected both of my drives, it 
just wasn't reliable. That's why I'm using the 2.6.2 trunk and not 2.6.3.

> I will also do a diff on the two trees ... maybe I can spot some magical
> change which can be reverted by a small patch.

IIRC there were wayyy too many changes in 2.6.4 to do that.

> I am not susbcribed to the list and browsing/searching using the SF.net
> webinterface is quite annoying (slow...)

I think this message sums it up alright:

Stephan Richter wrote:
> The SBP-2 spec allows two ways to represent multi-LUN devices in the 
> config ROM. One way is supported because nodemgr in the ieee1394 base
> driver scans this and calls sbp2 separately for each logical unit. The
> alternative way is only scanned by sbp2 itself (several unit entries in
> the same unit directory of the ROM), and sbp2 catches all occurrences of
> the logical unit info --- but the subsequent functions in sbp2 (create    
> device data structures, log in...) are only entered once. 

IIRC this is based on another mail with a more detailed analysis, but I 
can't find it at the moment.

HTH
Andreas



