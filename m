From: Ben Collins <bcollins@debian.org>
Subject: Re: cat /proc/bus/ieee1394/devices crashes the kernel
Message-ID: <20030501162737.GN354@phunnypharm.org>
References: <XFMail.20030501170456.balazs.konya@quark.lu.se>
Mime-Version: 1.0
In-Reply-To: <XFMail.20030501170456.balazs.konya@quark.lu.se>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  1 09:51:20 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Balazs Konya <balazs.konya@quark.lu.se>
Cc: linux1394-devel@lists.sourceforge.net, jamesq@uroam.com

> cat displayes a fraction of the devices files and then the system got
> frozen:

As I suspected, your output is exactly 4096 bytes: the size of one
kernel page. Would you be willing to do some patch cycles with me to fix
this? I don't have enough devices to cause 4k of output :)

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



