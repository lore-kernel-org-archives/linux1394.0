From: Ben Collins <bcollins@debian.org>
Subject: Re: useing printk
Message-ID: <20021013144531.GC567@phunnypharm.org>
References: <3DA97E09.9010000@mobileye.com>
Mime-Version: 1.0
In-Reply-To: <3DA97E09.9010000@mobileye.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 13 07:46:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Eyal Bagon <eyal@mobileye.com>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Oct 13, 2002 at 04:07:05PM +0200, Eyal Bagon wrote:
> hello
> I want to debug the kernel raw1394 . I used printk with KERN_EMERG 
> priority but I didn't see the messages anywhere !! ( what should I do 
> and where exactly should I look for them ? - I don't have any 
> .var/log/messages and /proc/kmsg is empty )

First of all, I wouldn't use KERN_EMERG. I would use KERN_DEBUG. I
always check for messages by doing "dmesg | tail".

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



