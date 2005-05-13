From: Matthias =?iso-8859-1?q?H=E4nel?= <matthias@php-site.de>
Subject: Re: sometimes(!) hang while dma_single_capture
References: <2610.62.104.119.28.1115452622.squirrel@mailhost.uni-koblenz.de>
In-Reply-To: <2610.62.104.119.28.1115452622.squirrel@mailhost.uni-koblenz.de>
MIME-Version: 1.0
Message-Id: <200505131946.46627.matthias@php-site.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 13 10:54:25 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Sarah,

Am Samstag, 7. Mai 2005 09:57 schrieb xena@uni-koblenz.de:
>  I wrote a little test program that captures a single frame by
>  dma_single_capture(...).
>  With a Unibrain Fire-i 1.2 - Cam there are no problems. In a loop I can
>  capture as much pictures as I want.
>  But when I use a SONY DFW-X700 v1.60D the program sometimes hangs at
>  dma_single_capture(...), it seems as if its waiting for a frame without
>  success. dma_single_capture_poll returns immediately without success. The
>  strange thing is that sometimes it works and I get a frame and sometimes
>  not...
>  By the way: With coriander the SONY DFW-X700 v1.60D works without any
>  problems!

I found a similar problem to yours some months ago in asynchronous transfer 
mode. I posted a patch that was called _DISABLE_SPINLOCKS-Patch. I doubt it 
will fix your problems. Maybe it could give you an idea. How about sending 
your small testproggy to the list?

best regards
Matthias



