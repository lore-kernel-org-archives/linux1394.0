From: Ben Collins <bcollins@debian.org>
Subject: Re: devfs bug
Message-ID: <20030408152108.GN30397@phunnypharm.org>
References: <3E92B9D3.3000707@soft.uni-linz.ac.at>
Mime-Version: 1.0
In-Reply-To: <3E92B9D3.3000707@soft.uni-linz.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  8 08:23:09 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Simon Vogl <vogl@soft.uni-linz.ac.at>
Cc: linux1394-devel@lists.sourceforge.net

> 
> Where should I start looking for trouble? is sd_mod the right place
> to start?
> 

Doesn't sound like a devfs bug. Are both of them showing as the same
scsi device (e.g. sda)? If so, I'd definitely look at the scsi
subsystem. Could be that the usb-storage and/or sbp2 devices are not
doing something right, but I kind of doubt it.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



