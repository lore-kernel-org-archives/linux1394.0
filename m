From: Ben Collins <bcollins@debian.org>
Subject: Re: Problems with VIDEO_IOC_LISTEN_CHANNEL under 2.6.5
Message-ID: <20040529152450.GB31130@phunnypharm.org>
References: <1076513592.2420.7.camel@kino.dennedy.org> <00cf01c44501$0aed3c60$78416b82@Quassia>
Mime-Version: 1.0
In-Reply-To: <00cf01c44501$0aed3c60$78416b82@Quassia>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 29 09:02:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: 'Linux1394-Devel' <linux1394-devel@lists.sourceforge.net>

On Fri, May 28, 2004 at 03:13:45PM -0700, Kurt Konolige wrote:
> Folks, I just tried the Debian 2.6.5 distribution.  With libdc1394 (under
> Coriander), the VIDEO_IOC_LISTEN_CHANNEL balks with error 22 (EINVAL).  This
> call works fine under 2.4 kernels.  Any idea what's going on?  I don't get
> any helpful kern printouts in /var/log/messages like I did with the 2.4
> kernels -- are these going somewhere else?

libdc1394 needs to be compiled with the newer ieee1394_ioctl.h. The
backwards compatibility for the broken ioctl declerations were not left
in 2.6 kernels.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



