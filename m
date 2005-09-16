From: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Subject: Re: Firewire HD Enclosure using Genesys chip
References: <432A8EDE.7010407@users.sourceforge.net> <432AB941.5090509@s5r6.in-berlin.de>
In-Reply-To: <432AB941.5090509@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200509161452.23620.Andreas.Klauer@metamorpher.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 16 05:53:30 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Friday 16 September 2005 14:23, Stefan Richter wrote:
> Note to the fellow linux1394-devel subscribers: I plan to run systematic
> performance tests on a current Linux 2.6 release with my SBP-2 HDDs and
> CD-ROMs in order to find out what the real performance hit of
> serialize_io=1 is (in block I/O, in filesystem I/O, without and with gap
> count optimization, on 1394a and 1394b, maybe also with different I/O
> schedulers). Then we should decide whether it's tolerable to make
> serialize_io=1 the default in order to interoperate better with picky
> firmwares. I do not know though how soon I will be able to do this.

Without serialize_io=1, I get sbp2 aborts too (only during big file 
transfers; benchmarking (hdparm -Tt) works okay). So I don't know if this 
counts, but there is hardly any difference in speed for me. (It's around 
15MB/s all the time, give or take a MB/s). The disk is a Seagate Barracuda 
IV 80GB, in an Oxford 911 Dual-Bay enclosure. On internal IDE, the same 
disk makes about 30-40MB/s.

Much bigger difference seems to be caused by kernel versions. Older 2.6 
kernels are faster for me. As well as nice levels... running hdparm at 
nice level -15 adds 1-2 MB/s for some reason, even if there isn't anything 
worth mentioning running in the background.

Would it be possible to choose the default value for serialize_io in the 
kernels menuconfig? This way it would be available for everyone without 
having to find out about hidden kernel parameters first. This is done for 
some other drivers which have workarounds too (I remember seeing a 
menuconfig option to avoid DriveReady SeekComplete errors or whatever).

Regards,
Andreas Klauer



