From: Ben Collins <bcollins@debian.org>
Subject: Re: Thanks to Travis Griggs
Message-ID: <20030604020208.GQ10102@phunnypharm.org>
References: <005701c32a44$3d391640$0a0345a8@wangzhi>
Mime-Version: 1.0
In-Reply-To: <005701c32a44$3d391640$0a0345a8@wangzhi>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun  3 20:15:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Wang Zhi <wangzhi@liming.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Wed, Jun 04, 2003 at 10:51:46AM +0800, Wang Zhi wrote:
>     Thank you for giving me so useful information. Because I don't know
> how to post after your mail, I have to start a new subject. 
>     I have two Linux box (PC), with a 1394 adapter card on each. I want
> to connect them with a 1394 wire and transfer mass data between them.
> I'd like a set of user-space API to do that without TCP/IP involved in.
> Speed is important, while reliability is more important. 

You have everything you need. Install the ohci1394, ieee1394 and raw1394
modules on each machine. Connect a 1394 cable between them, and start
using libraw1394 to write an application using async transfer between
nodes. libraw1394 is the API you need.

If you need more information than that, you need to do some reading on
your own. No one can write the application for you.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



