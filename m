From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.4.21-pre5 hotplug oops
Message-ID: <20030310165945.GC753@phunnypharm.org>
References: <20030310160539.GB17386@suse.de>
Mime-Version: 1.0
In-Reply-To: <20030310160539.GB17386@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 10 09:02:11 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Mar 10, 2003 at 05:05:40PM +0100, Olaf Hering wrote:
> Hi,
> 
> this happens with I do a
> 
> modprobe ieee1394
> for i in ohci1394 pcilynx ; do
>         modprobe $i
> done

Do you actually have two cards in the machine? I've been noticing that
the nodemgr isn't safe for multiple hosts.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



