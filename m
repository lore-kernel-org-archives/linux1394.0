From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: patch for external build of linux1394 kernel modules
Message-ID: <20060106175409.GY5297@conscoop.ottawa.on.ca>
References: <43B2B08B.2010002@joow.be> <1135881396.8223.1.camel@grayson>
Mime-Version: 1.0
In-Reply-To: <1135881396.8223.1.camel@grayson>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan  6 09:56:01 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <ben.collins@ubuntu.com>
Cc: Pieter Palmers <pieterp@joow.be>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, Dec 29, 2005 at 01:36:36PM -0500, Ben Collins wrote:

> We can't put this in the kernel. For starters, the svn repo is no longer
> used.

Is is worth getting rid of the SVN repo to make this more clear?  The
old revision history (minus branches, or maybe with them folded in) is
available from
http://kernel.org/git/?p=linux/kernel/git/scjody/old-ieee1394-svn.git

Jody

> Secondly, to build out-of-tree with any modules just do:
> 
> cd module-dir
> make -C /path/to/kernel/source O=`pwd`
> 
> It's that simple.
> 
> -- 
>    Ben Collins <ben.collins@ubuntu.com>
>    Developer
>    Ubuntu Linux
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Splunk Inc. Do you grep through log files
> for problems?  Stop!  Download the new AJAX search engine that makes
> searching your log files as easy as surfing the  web.  DOWNLOAD SPLUNK!
> http://ads.osdn.com/?ad_id=7637&alloc_id=16865&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



