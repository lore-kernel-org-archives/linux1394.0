From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2 multi-lun and software_version check for hotplug
Message-ID: <20030320202514.GK7045@phunnypharm.org>
References: <1048190375.16849.75.camel@localhost>
Mime-Version: 1.0
In-Reply-To: <1048190375.16849.75.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 20 12:27:22 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, Mar 20, 2003 at 02:59:35PM -0500, Dan Dennedy wrote:
> I checked into the linux-2.4 branch some improvements. I added support
> for parsing config ROM logical unit directories to nodemgr. This results
> in hotplug associating sbp2 with each logical unit. Then, I changed sbp2
> to do the right thing when notified with either the unit directory or
> the logical unit directory. As a result, the Powerfile C200 DVD changer
> is now working:

Note, I am in the middle of implementing this differently (which is why
I had hoped to keep this patch out till I was done). I want scsi to
recognize each LUN as a LUN. As that may only be possible with the 2.5.x
code, the patch to the 2.4 branch isn't such a big deal, but I hope it
doesn't cause any conflicts with support code (e.g. hotplug).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



