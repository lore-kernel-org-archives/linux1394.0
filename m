Subject: Re: Latest dv1394 driver breaks using xine to view "live" DV
	streams
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030517220248.4c40f965.billfink@mindspring.com>
References: <20030517220248.4c40f965.billfink@mindspring.com>
Message-Id: <1053351323.3223.15.camel@ha008>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 19 06:37:06 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: Linux IEEE1394 Developers <linux1394-devel@lists.sourceforge.net>

On Sat, 2003-05-17 at 22:02, Bill Fink wrote:
> I decided to try out the latest 2.4 ieee1394 code, so pulled down
> a tarball today of branches/linux-2.4 and built it, and then discovered
> that xine no longer works with the new dv1394 driver for viewing
> "live" DV streams.  I used to be able to do this by:
> 
> 	xine -p /dev/ieee1394/dv/host0/NTSC/in#demux:rawdv

Bill, this method has never worked for me. It only works if I 
cat dev/ieee1394/dv/host0/NTSC/in | xine stdin://#demux:rawdv

> But with the new dv1394 driver xine doen't get any input.

I just tried with my slightly modified (not in dv1394) rev 810. I will
try the latest version in a little bit....






