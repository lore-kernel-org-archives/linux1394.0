From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: missing delay during driver initialization
Message-ID: <NDBBLGIKBJENLAMOLFHGMEGLBOAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030423162520.GB18353@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 23 10:09:13 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>, linux1394-devel@lists.sourceforge.net

Because a bootable disk must be recognized by BIOS. If your BIOS supports
1394 devices, then you can boot from 1394 devices. Many Macs can and do boot
from 1394 devices...

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Olaf
> Hering
> Sent: Wednesday, April 23, 2003 9:25 AM
> To: linux1394-devel@lists.sourceforge.net
> Subject: missing delay during driver initialization
>
>
> Hi,
>
> is there a good technical reason why root filesystem on Firewire is not
> supported? the ohci1394 returns control much too early, that means sbp2
> can jump in while the init (or whatever happens there in the background)
> is still in progress. Login fails and there is no drive.
>
> This happens with drivers compiled into the kernel and with having
> everything as module. Why does ohci return too early?
>
>
> Gruss Olaf
>
> --
> USB is for mice, FireWire is for men!
>
>
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>





