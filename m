From: Ben Collins <bcollins@debian.org>
Subject: Re: Linux 1394 on PPC
Message-ID: <20030723005030.GP1991@phunnypharm.org>
References: <20030722222247.18053.qmail@web10001.mail.yahoo.com>
Mime-Version: 1.0
In-Reply-To: <20030722222247.18053.qmail@web10001.mail.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 22 18:00:29 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: id ol <idol4232003@yahoo.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Jul 22, 2003 at 03:22:47PM -0700, id ol wrote:
> Hi folks! I'm new to this mailing list. I'm having
> problems with a 1394 external disk running on a
> PowerPC machine.  I get data corruption all the time. 
> I am using the 2.4.21 kernel and VIA VT6306
> controller.  But if I move the setup to an x86
> machine, everything's ok.


Try using the current SVN sources for the linux-2.4 branch, with 2.4.21.
I can't see this being a PPC or big-endian problem. I am using an sbp2
drive on my UltraSPARC daily.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/



