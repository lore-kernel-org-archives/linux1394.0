Subject: Re: iso recv quit working :(
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <2973b7ed4962d36e3817cf4d7774b92f@key.net>
References: <3f59229ba87ffbcd66dfea40540b6af5@key.net>
	 <1120677127.29518.13.camel@kino.dennedy.org>
	 <2973b7ed4962d36e3817cf4d7774b92f@key.net>
Message-Id: <1120680587.29518.28.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  6 13:50:10 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2005-07-06 at 12:21 -0700, Travis Griggs wrote:
> On Jul 6, 2005, at 12:12, Dan Dennedy wrote:
> 
> > What is your Rev? I made a bad checkin sometime Friday, that applied
> > some of the validation rules to recv instead of xmit. It was fixed 
> > later
> > that evening.
> 
> I *think* I was using ieee1394 1284 and libraw 157 (or 9?) Either way, 
> I've moved up to 1294 and 160 now. Having all kinds of problems trying 
> to keep 4 steady recv streams, and 2 gasp recv streams running though. 
> Lotsa timeouts. Still investigating.

OK, I did an audit of the recent checkins via svn log:

ieee1394 r1289 to raw1394.c is in raw1394_iso_send_packets()
ieee1394 r1291 to iso.c is in hpsb_iso_xmit_start()
ieee1394 r1294 to raw1394.c is in raw1394_iso_send_packets()

libraw1394 r156 to iso.c is in _raw1394_iso_xmit_queue_packets()
libraw1394 r159 to iso.c is in  _raw1394_iso_xmit_queue_packets()
libraw1394 r160 to iso.c is in raw1394_iso_xmit_write()

seems like nothing remotely affecting recv at all.






