From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Hanging on 2.4.21-pre7 ?
Message-ID: <20030416115951.A31618@morpheus>
References: <Pine.LNX.4.53.0304151817400.9447@nemesis.cs.yorku.ca> <20030416113829.A31493@morpheus> <Pine.LNX.4.53.0304161140450.17218@nemesis.cs.yorku.ca>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.53.0304161140450.17218@nemesis.cs.yorku.ca>; from hogue@cs.yorku.ca on Wed, Apr 16, 2003 at 11:42:35AM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 09:00:20 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: linux1394-devel@lists.sourceforge.net

* Andrew Hogue (hogue@cs.yorku.ca) wrote:
> But, isn't video1394 included with the kernel distribution?  If so, we
> just downloaded the newest kernel yesterday so we should have the latest
> video1394 right?

It was a very recent change. 2.4.20 did not have the fix. I am not
sure about 2.4.21 (wasn't 2.4.21 a pure security update)?

Here is a way to tell:
grep virt_to_bus linux-2.4.21/drivers/ieee1394/video1394.c

If this prints anything, then you have the broken version of
video1394. You can get our latest code from here:

http://www.linux1394.org/viewcvs/ieee1394/branches/linux-2.4/

("Download tarball" at the bottom, if you don't want to bother with
SVN)

Regards,
Dan



