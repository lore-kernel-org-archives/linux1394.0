Subject: Re: libraw1394 config rom update patches - take 2
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <40082C26.7020205@key.net>
References: <1064340728.6656.94.camel@stevek.acms.com>
	 <1065460474.19790.7.camel@stevek.sncorp.intranet.com>
	 <3F89B84B.9070606@ict.tuwien.ac.at>
	 <1066322810.9964.4431.camel@stevek.sncorp.intranet.com>
	 <20040114141226.GD507@phunnypharm.org>
	 <1074098332.6574.287.camel@stevek.sncorp.intranet.com>
	 <20040114154412.GN507@phunnypharm.org>
	 <1074100987.6574.327.camel@stevek.sncorp.intranet.com>
	 <20040114172907.GA486@phunnypharm.org>
	 <1074194052.6574.352.camel@stevek.sncorp.intranet.com>
	 <40082C26.7020205@key.net>
Message-Id: <1074279803.17019.11.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 16 11:04:04 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-01-16 at 10:23, Travis Griggs wrote: 
> > Everything that I've had pending has been committed to the
> > config-rom-2.4 branch.  The raw1394 change should probably fit into
> > trunk without too much trouble.  The nodemgr change may be more
> > "interesting".  Both will require the csr1212 modules to be put in trunk
> > as well.
> 
> I've only been loosely watching this thread. What will these changes do 
> for me the application programmer? Anything?

When libraw1394 gets updated, the application code will be able to
safely add and remove ConfigROM entries using the csr1212 code that I've
been working on.  More specifically, a user space program will be able
to create a directory tree structure starting with an instance (or unit
directory) and add it to the root of the ConfigROM.  The user code can
also update and remove the contents of its directory as needed.  The
user code will not need to parse or even know about any other part of
the ConfigROM to do so.  All bus resets due to ConfigROM changes will be
dealt with automatically.  Also if a user space program crashes, its
ConfigROM entries will be automatically cleaned up.

The old way required the user space code to parse the current ConfigROM,
add its stuff, send the updated stuff to the kernel, the kernel
completely overwrites the current ConfigROM, the user code issues the
bus reset.  If the user code crashed, then the ConfigROM would have
entries in it for capabilities it no longer has.  The API for the old
way will still exist for quite some time I expect, but should not be
used for new development.

-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





