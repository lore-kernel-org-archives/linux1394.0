From: Ben Collins <bcollins@debian.org>
Subject: Re: cant shutdown firewire eth1
Message-ID: <20030202173909.GR18286@phunnypharm.org>
References: <F13829dhyCHrmTiKTrV00001a17@hotmail.com>
Mime-Version: 1.0
In-Reply-To: <F13829dhyCHrmTiKTrV00001a17@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  2 09:43:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Cougle <dcougle@hotmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Feb 02, 2003 at 02:37:29AM -0600, David Cougle wrote:
> I cant seem ti ifdown eth1 for eth1394 module,  says invalid mac address, 
> ignoring?

Then do "ifconfig eth1 down"

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



