From: Ben Collins <bcollins@debian.org>
Subject: Re: Prepare for the worst...API breakage coming
Message-ID: <20030209012431.GC2522@phunnypharm.org>
References: <20030208074152.GC704@phunnypharm.org> <1044723976.769.25.camel@kino.dennedy.org> <20030208193638.A26189@morpheus> <20030209011137.GB2522@phunnypharm.org> <20030208202211.A27239@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030208202211.A27239@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  8 17:26:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Sat, Feb 08, 2003 at 08:22:11PM -0500, Dan Maas wrote:
> * Ben Collins (bcollins@debian.org) wrote:
> > Well, you could patch it up after I do the upgrade. Newer ioctl's have
> > _IOC_ inserted into the name, so if you wanted, you could keep the old
> > names around for compatibility.
> 
> OK, will do. This covers source-level compatibility, but what about
> binary ABI compatibility? What effect does the new ioctl scheme have
> on the binary ABI? That is my primary concern.

We could add the old defines back to the ioctl handler in the large
case. Just as a crutch.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



