From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.6.0-test1-mm1: bad: scheduling while atomic! after removing ohci1394 module
Message-ID: <20030716165339.GP685@phunnypharm.org>
References: <20030716180855.22d4a4f4.philippe.gramoulle@mmania.com> <20030716163648.GO685@phunnypharm.org> <20030716164506.GD5628@gtf.org>
Mime-Version: 1.0
In-Reply-To: <20030716164506.GD5628@gtf.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 09:56:25 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jeff Garzik <jgarzik@pobox.com>
Cc: Philippe Gramoull? <philippe.gramoulle@mmania.com>, linux-kernel@vger.kernel.org, Linux IEEE 1394 Devel Mailing List <linux1394-devel@lists.sourceforge.net>

On Wed, Jul 16, 2003 at 12:45:06PM -0400, Jeff Garzik wrote:
> On Wed, Jul 16, 2003 at 12:36:48PM -0400, Ben Collins wrote:
> > So is kill_proc() bad while atomic, e.g. when a module is being removed?
> > I'll look into it.
> 
> hmmm, that's a big strange.  During ->remove and module unload, you can
> schedule and sleep.

I'd have to check to make sure the remove callbacks are doing something
stupid in the ieee1394 subsystem, like causing this problem.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/



