From: Ben Collins <bcollins@debian.org>
Subject: Re: building libraw
Message-ID: <20030222060319.GD3855@phunnypharm.org>
References: <1045870464.3484.2519.camel@stevek> <20030221193943.A12249@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030221193943.A12249@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 21 22:05:16 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, Feb 21, 2003 at 07:39:43PM -0500, Dan Maas wrote:
> Ben, when you changed the ieee1394 ioctls you forgot to update
> libraw. It's going to need to distribute ieee1394-ioctl.h and call the
> new rawiso ioctls. I am really busy so I won't be able to work on this
> for a few days, plus I can't run SVN trunk anymore to test it. Do you
> have time to take care of this?

Fixed now.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



