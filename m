From: Ben Collins <bcollins@debian.org>
Subject: Re: csr1212 status
Message-ID: <20030619122925.GA542@hopper.phunnypharm.org>
References: <20030618041934.GM542@hopper.phunnypharm.org> <1055961041.6044.7069.camel@stevek> <20030619025352.GZ542@hopper.phunnypharm.org> <1055997099.1363.110.camel@dell>
Mime-Version: 1.0
In-Reply-To: <1055997099.1363.110.camel@dell>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 06:39:20 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Wed, Jun 18, 2003 at 09:31:39PM -0700, Steve Kinneberg wrote:
> Try the attached test program on a little endian machine.  I do believe
> that the bitswapping in the bit fields is necessary.  The last line
> printed out in the test program is the correct value as for placement in
> the config rom.  The top 2 lines should be correct when run on a big
> endian machine.

Look at nodemgr.h, and see how it handles the key/value and id/type
stuff. It doesn't swap bits at all, and we know that implementation
works.


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



