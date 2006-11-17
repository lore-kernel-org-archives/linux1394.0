Subject: Re: old-style isochronous interfaces of raw1394 and ohci1394
From: Damien Douxchamps <damien@douxchamps.net>
In-Reply-To: <1163048592.7847.16.camel@pisces.mit.edu>
References: <4551ECE4.2050003@s5r6.in-berlin.de>
	<1163048592.7847.16.camel@pisces.mit.edu>
Date: Fri, 17 Nov 2006 15:50:30 +0900
Message-Id: <1163746230.3624.79.camel@localhost>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>, libdc1394 development list <libdc1394-devel@lists.sourceforge.net>

On Thu, 2006-11-09 at 00:03 -0500, David Moore wrote:
> I'm bringing in the libdc1394-devel mailing list into this discussion...
> 
> Yes, libdc1394 currently uses the deprecated ISO functions of raw1394.
> It also uses video1394 which is the preferred capture method.  libdc1394
> will be released as a new version soon (2.0.0) and this would be an
> excellent time for it to stop using the deprecated ISO API.  So I think
> it's safe to say that RAW1394_REQ_ISO_SEND and RAW1394_REQ_ISO_LISTEN
> can be removed.  I'll let Damien officially confirm that.

What do you mean by "stop using"? Do you mean "drop non-dma capture in
libdc" or "update libdc to the new API"? I would prefer to keep the old
raw capture if possible but this is not essential. Upgrading the libdc
code to the new API is OK for me, as long as I don't have to code it ;)

-- 
  _    Damien 'Takahara' Douxchamps, PhD
 ('-   Post-doctoral investigator
 //\   Image Processing Group, NAIST
 V_/_  http://damien.douxchamps.net/





