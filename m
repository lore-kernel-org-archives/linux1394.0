From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.4.23, IDE->FW harddisk, sbp2, and system freeze
Message-ID: <20040115133553.GK1159@phunnypharm.org>
References: <1845521.4M3c3cyWT0@spamfreemail.de>
Mime-Version: 1.0
In-Reply-To: <1845521.4M3c3cyWT0@spamfreemail.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 15 06:36:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jens Benecke <jens-usenet@spamfreemail.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Jan 15, 2004 at 10:01:54AM +0100, Jens Benecke wrote:
> Hi,
> 
> I'm using 2.4.23 (Debian unstable) and have a brand new 200GB external USB2
> FW harddisk. When I plugged the FW cable from the disk into my computer,
> and ran the rescan-scsi script, it was recognized OK and configured by
> hotplug (after I figured out that I'd have to load ohci1394 as well as
> sbp2...):

Only thing I can suggest is trying to set sbp2_serialize_io=1 or
sbp2_max_speed=1 and see if that helps.

Also, I know for sure that fat32 is horrible on sbp2. That may be
causing some of the problems. I would suggest using ext3 or reiser, and
exporting to Mac/Win via samba and netatalk.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



