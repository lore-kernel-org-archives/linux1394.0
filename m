From: Olaf Hering <olh@suse.de>
Subject: Re: 100% repeatable way to send firewire out to lunch permanently on 2.6.8.1
Message-ID: <20041024180239.GA23276@suse.de>
References: <Pine.LNX.4.44.0409050434540.8779-100000@sasami.anime.net> <20041024144236.GA21793@suse.de> <1098629588.10908.23.camel@mulgrave> <20041024150051.GA21922@suse.de> <1098631356.10824.33.camel@mulgrave>
Mime-Version: 1.0
In-Reply-To: <1098631356.10824.33.camel@mulgrave>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 24 11:06:13 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: James Bottomley <James.Bottomley@SteelEye.com>
Cc: Dan Hollis <goemon@localhost>, SCSI Mailing List <linux-scsi@vger.kernel.org>, bcollins@debian.org, linux1394-devel@lists.sourceforge.net

 On Sun, Oct 24, James Bottomley wrote:

> The trace doesn't show any error handler activity at all.  Are there no
> messages in the log about offlining the device?  If not, it sounds like
> there's a problem somewhere in the firewire system.

sbp2_start_device doesnt save sdev, maybe thats a starting point to set
the device offline.

--=20
USB is for mice, FireWire is for men!

sUse lINUX ag, n=C3=9CRNBERG



