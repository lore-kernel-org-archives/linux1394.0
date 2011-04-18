Date: Mon, 18 Apr 2011 16:30:00 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Firewire hard disk offlines unexpectedly
Message-ID: <20110418163000.48067d07@stein>
In-Reply-To: <4DAC2286.4080200@vdsvossk.de>
References: <4DAC2286.4080200@vdsvossk.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: TLingk@vdsvossk.de
Cc: linux1394-devel@lists.sourceforge.net

On Apr 18 Thorsten Lingk wrote:
> The following problem has been found on OpenSuse 11.4. It has been
> originally posted on
> https://bugzilla.novell.com/show_bug.cgi?id=682779
> 
> I have a Western Digital WDH1Q10000E MyBook Studio eSATA/USB/FireW harddisk
> connected to my machine using the drive's IEEE 1394b port and a IEEE1394b
> firewire adapter. The disk is of 1TB size and there is one ext3 partition on
> it.
[...]
> I found some error messages in the kernel log, saying that the drive
> offlined:
[...]
> I didn't see this behaviour on OpenSuse 11.0 so I'm rather sure that this is
> not caused by a hardware defect.

What kernel do you have according to "uname -r", or better yet how is the
kernel RPM called precisely?  Distrowatch.com says openSUSE is on
kernel 2.6.37.1, but I would like to have a look into the kernel source
RPM which corresponds to your installed kernel.

2.6.37 and 2.6.37.y are kernels though in which known problems of
firewire-ohci/-core with some 1394b controllers which looked similar to
your issue have been fixed.

What FireWire controller do you have according to "lspci -nn"?  Do you know
the vendor and model designation of the controller?

Could you test the following (as root):
# echo 2 > /sys/module/firewire_ohci/parameters/debug
Then plug in/ switch on the disk.
# e2fsck -n /dev/sdh1
This is a read-only check, to avoid further corruption. Or you could
simply run "dd if=/dev/sdh of=/dev/null" or a similar massive read test.

Then post the resulting log here.

Also please try whether the disk still operates stable over USB 2 or eSATA,
whatever you have available.
-- 
Stefan Richter
-=====-==-== -=-- =--=-
http://arcgraph.de/sr/



