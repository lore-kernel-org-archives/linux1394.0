From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2 intermittently disconnection
Message-ID: <20030708195219.GD5830@phunnypharm.org>
References: <E19Zzcc-0002u1-00@jelly.buzzard.org.uk>
Mime-Version: 1.0
In-Reply-To: <E19Zzcc-0002u1-00@jelly.buzzard.org.uk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul  8 14:19:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Buzzard <jonathan@buzzard.org.uk>
Cc: linux1394-devel@lists.sourceforge.net

> My question is this, where should I look to further narrow the problem
> down and does anyone have any ideas what the problem might be?

See if the ohci1394 driver is working with an interrupt that doesn't
belong to it, or is taking too long to realize that the interrupt doesn't
belong to it.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



