From: Ben Collins <bcollins@debian.org>
Subject: Re: Supported External Firewire Disk Drive?
Message-ID: <20040219145127.GL456@phunnypharm.org>
References: <20040219145226.2186.qmail@web21408.mail.yahoo.com>
Mime-Version: 1.0
In-Reply-To: <20040219145226.2186.qmail@web21408.mail.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 19 07:13:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Secure Z <securez1984@yahoo.com>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

On Thu, Feb 19, 2004 at 06:52:26AM -0800, Secure Z wrote:
> I'm just wondering if anyone else has the following
> hardware combination and has gotten them to work on
> any linux kernel and distribution.
> 
> Toshiba Satellite 5105 S501 with 
> FireWire (IEEE 1394): Texas Instruments TSB43AB22/A
> IEEE-1394a-2000 Controller (PHY/Link)
> 
> ADS Technologies DLX-185 External Enclosure for Maxtor
> 120GB Drive
> 
> The combination works fine in Windows XP.
> 
> Here's the abbreviated dmesg output with Fedora Core 1
> distribution, kernel 2.6.3-rc4, and ieee1394 SVN
> 02/16/04.

Did you ever try doing a soft reboot from windows to linux like I asked?

I have strong suspicions that the Toshiba laptop does not enable the
1394 device very well (obvious from the dmesg output where register
reads are producing bogus values).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



