Subject: RE: Cycle master patch
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <002301c27af3$9bd319e0$2b416b82@ai.sri.com>
References: <002301c27af3$9bd319e0$2b416b82@ai.sri.com>
Message-Id: <1035771165.10590.58.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 27 18:20:01 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2002-10-23 at 20:23, Kurt Konolige wrote:
> I revised it and resent it.  The call to handle_selfid now comes after the
> bus reset int is reset, and the hpsb call contains the cycle master check,
> so pcilynx should find it if it calls the hpsb routines.
> 
> Just for reference, I've attached the patch again.  I also took out the size
> = 0 check in video1394, as unnecessary.

I tested that patch, and it has improved things. I tested with my
digital camera, which is the most picky type of device I have with
respect to this issue. I applied the patch to Rev 530 (original ieee1394
in kernel 2.4.19) because current Subversion is very broken for me. (As
reported earlier, something with respect to async write is broken, and
we need this in order to initialize the camera.)

Using original, I was able to plug/unplug several devices a number of
times and eventually kill cycle master on the bus when my non-CMC camera
became root. After the patch, I was never able to kill cycle master on
the bus, and the non-CMC camera never became root. I could reliably see
"Valid cycle master found" in dmesg after each successful bus reset.
Also, I no longer need to use attempt_root=1 when loading ohci1394.

The only problems I had with either version I tested were bus reset
related, which results in no nodes being reported available through
raw1394.





