From: Ben Collins <bcollins@debian.org>
Subject: Re: Out of memory on packet storm
Message-ID: <20040615133740.GA9321@phunnypharm.org>
References: <1087303700.8716.11.camel@HI260045.de.bosch.com>
Mime-Version: 1.0
In-Reply-To: <1087303700.8716.11.camel@HI260045.de.bosch.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 15 07:00:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
Cc: linux1394 mailing list <linux1394-devel@lists.sourceforge.net>

On Tue, Jun 15, 2004 at 02:48:20PM +0200, Danilo Reinhardt wrote:
> Hi,
> 
> just a question on the subsystem/ohci1394 driver.

If you stop the packet storm, do things settle back down, and
allocations succeed again?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



