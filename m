Subject: Re: 100% repeatable way to send firewire out to lunch permanently
	on 2.6.8.1
From: James Bottomley <James.Bottomley@SteelEye.com>
In-Reply-To: <20041024150051.GA21922@suse.de>
References: <Pine.LNX.4.44.0409050434540.8779-100000@sasami.anime.net>
	<20041024144236.GA21793@suse.de> <1098629588.10908.23.camel@mulgrave> 
	<20041024150051.GA21922@suse.de>
Message-Id: <1098631356.10824.33.camel@mulgrave>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 24 08:23:11 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: Dan Hollis <goemon@localhost>, SCSI Mailing List <linux-scsi@vger.kernel.org>, bcollins@debian.org, linux1394-devel@lists.sourceforge.net

The trace doesn't show any error handler activity at all.  Are there no
messages in the log about offlining the device?  If not, it sounds like
there's a problem somewhere in the firewire system.

James





