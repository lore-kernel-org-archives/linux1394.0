From: Ben Collins <bcollins@debian.org>
Subject: Re: Hanging on 2.4.21-pre7 ?
Message-ID: <20030416190447.GP16706@phunnypharm.org>
References: <Pine.LNX.4.53.0304151817400.9447@nemesis.cs.yorku.ca> <20030416113829.A31493@morpheus> <Pine.LNX.4.53.0304161140450.17218@nemesis.cs.yorku.ca> <20030416115951.A31618@morpheus> <Pine.LNX.4.53.0304161218360.17218@nemesis.cs.yorku.ca> <20030416123531.A31880@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030416123531.A31880@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 12:13:09 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Andrew Hogue <hogue@cs.yorku.ca>, linux1394-devel@lists.sourceforge.net

On Wed, Apr 16, 2003 at 12:35:31PM -0400, Dan Maas wrote:
> * Andrew Hogue (hogue@cs.yorku.ca) wrote:
> > How should I start debugging this?
> 
> We need to find out more about where the hang/crash occurs.

I noticed one thing that when nodemgr_remove_host is called, that
host->driver->name is null (the verbose debug showed this when the
nodemgr thread exited).

Maybe the nodemgr does not like some of the NULL's in the dummy_driver
that gets assigned to the host just before highlevel_remove_host() gets
called, which in turn calls down to the nodemgr's remove host callback.


Maybe the timing of switching out the driver ops for the host is really
bad.


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



