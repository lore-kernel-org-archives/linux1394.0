From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] oops on iso_init without port open
Message-ID: <20030803044359.GI23351@phunnypharm.org>
References: <20030803032856.GA11468@indigita.com>
Mime-Version: 1.0
In-Reply-To: <20030803032856.GA11468@indigita.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug  2 22:02:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Radford <radford@indigita.com>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Aug 02, 2003 at 08:29:02PM -0700, Jim Radford wrote:
> Hi Ben,
> 
> I got an oops when doing an RAW1394_IOC_ISO_RECV_INIT ioctl on
> /dev/raw1394 without first doing RAW1394_REQ_SET_CARD.  This should
> keep it from happening.

Actually, I put the check into raw1394 itself. If fi->host is NULL, the
ioctl returns EINVAL.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



