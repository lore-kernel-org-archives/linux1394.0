From: Ben Collins <bcollins@debian.org>
Subject: Re: debugging IEEE1394
Message-ID: <20021013210535.GB1002@phunnypharm.org>
References: <3DA94CE9.3020409@mobileye.com>
Mime-Version: 1.0
In-Reply-To: <3DA94CE9.3020409@mobileye.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 13 14:06:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Eyal Bagon <eyal@mobileye.com>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Oct 13, 2002 at 12:37:29PM +0200, Eyal Bagon wrote:
> hello
> 
> I'm using a fireWire digital camera and some times I have problems 
> detecting the camera: - when I send RAW1394_REQ_ASYNC_READ I receive
> the error code  RAW1394_ERROR_TIMEOUT  - how can I debug this problem ?
> 
> how can I know if the problem is with the delivering of the request or 
> with the ack ??
> 
> This problem comes and goes ( some times it's getting fixed after a few 
> reboots ).

What do you show in /proc/bus/ieee1394/devices?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



