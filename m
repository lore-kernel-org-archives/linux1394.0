From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: What happened to raw1394_iso_xmit_init?!?!
Message-ID: <20030228010432.A26467@morpheus>
References: <3E5EA4BB.7020507@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E5EA4BB.7020507@keyww.com>; from tgriggs@keyww.com on Thu, Feb 27, 2003 at 03:52:27PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 22:05:27 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

* Travis Griggs (tgriggs@keyww.com) wrote:
> I recently updated to the latest 1394 stuff (803 of the ieee 2.4 branch; 
> 103 of libraw). All of multisend, howdysend, satsend are now failing 
> this function:
> raw1394_iso_xmit_init: Inappropriate ioctl for device

libraw has not been back-ported to the linux-2.4 branch yet. It's next
on my to-do list.

Until I get the back-port going, you'll have to continue to use the
SVN trunk. Which probably means kernel 2.5 for recent revs of the
trunk - it's getting harder and harder to get it to work on 2.4.x.

Regards,
Dan



