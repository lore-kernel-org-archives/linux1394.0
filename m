Subject: Re: scsi detect with sbp2
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20031109055010.101BC2B9B23@lucent.com>
References: <20031109055010.101BC2B9B23@lucent.com>
Message-Id: <1068420833.12735.126.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov  9 15:35:17 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Timothy Jedlicka bonzopad <bonzo@lucent.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sun, 2003-11-09 at 00:50, Timothy Jedlicka bonzopad wrote:
> Having a problem getting 2.4.22 to recognize my Minolta Elite II firewire 
> scanner (although I doubt that matters).
> 
> I cd to /lib/modules/.../ieee1394
> # insmod ./ieee1394.o
> # insmod ./ohci1394.o
> # insmod ./sbp2.o
> 
> In the 2.4.20 kernel with my scanner turned on, when I insmod sbp2.o it was 
> detected. In 2.4.22 I can not get it to detect my scanner at module load.
> I was able to run the rescan-scsi script at http://linuxwiki.de/Debian/Installa
> tionPPC/firewireScan
> then the scanner was detected.  

This is intended behavior due to improved (yes, improved) interfacing
betweem SCSI and sbp2 in the kernel 2.4.22 release. You might want to 
use the scsi_add_rem.diff patch mentioned on the sbp2 page of our
website. Otherwise, you have to use the rescan-scsi-bus.sh or similar
script one way or another.







