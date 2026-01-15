Date: Thu, 15 Jan 2026 22:37:55 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] firewire: ohci: fix index of pages for dma address to
 1394 OHCI IT context
Message-ID: <20260115133755.GA384327@workstation.local>
References: <20260114131729.16133-1-o-takashi@sakamocchi.jp>
 <20260115123523.GA179174@workstation.local>
 <A01763CF-665C-4215-9FD2-F6686AECC6F0@paranoici.org>
MIME-Version: 1.0
In-Reply-To: <A01763CF-665C-4215-9FD2-F6686AECC6F0@paranoici.org>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: AreYouLoco? <areyouloco@paranoici.org>
Cc: linux1394-devel@lists.sourceforge.net

Hi,

On Thu, Jan 15, 2026 at 12:38:11PM +0000, AreYouLoco? via linux1394-devel wrote:
> So kernel tree 6.19 is already going to contain that fix soon?
> 
> Or for-next branch is some future release?

The issued commit is only in for-next branch, which I maintain for next
merge window. The issue is not included in Any release candidate of v6.19
kernel.


Regards

Takashi Sakamoto



