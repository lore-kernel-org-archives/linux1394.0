From: Ben Collins <bcollins@debian.org>
Subject: Re: Cycle master patch
Message-ID: <20021024003606.GO536@phunnypharm.org>
References: <20021023233630.GN536@phunnypharm.org> <002301c27af3$9bd319e0$2b416b82@ai.sri.com>
Mime-Version: 1.0
In-Reply-To: <002301c27af3$9bd319e0$2b416b82@ai.sri.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 17:37:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Wed, Oct 23, 2002 at 05:23:42PM -0700, Kurt Konolige wrote:
> I revised it and resent it.  The call to handle_selfid now comes after the
> bus reset int is reset, and the hpsb call contains the cycle master check,
> so pcilynx should find it if it calls the hpsb routines.
> 
> Just for reference, I've attached the patch again.  I also took out the size
> = 0 check in video1394, as unnecessary.

Thanks, now I just need some feedback from ppl who can test it.
Especially someone who has a pcilynx card.


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



