From: Erik Andersen <andersen@codepoet.org>
Subject: Re: Several bugs fixed for ieee1394
Message-ID: <20040212233315.GA2599@codepoet.org>
Reply-To: andersen@codepoet.org
References: <20040212201139.GC716@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20040212201139.GC716@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 12 15:36:06 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Thu Feb 12, 2004 at 03:11:39PM -0500, Ben Collins wrote:
> A problem with bus_for_each_dev() and how nodemgr.c was using it ended
> up causing us quite a few problems. The bus_for_each_dev() function was
> not handling it well when being passed a starting device, and things got
> kind of screwy.
> 
> This fixes the recent "Badness in kobject_get" problems, aswell as
> problems with multiple SBP-2 devices, and also SBP-2 devices that had
> LUN directories.
> 
> Linus has the fix, so I expect to see it in bk soon.

Is this a 2.6.x only thing, or is it also relevant to 2.4.x?

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



