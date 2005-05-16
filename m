Subject: Re: documentation nit
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <9cf03eb73df66cb0516a69fb81ec99ff@pocketinet.com>
References: <9cf03eb73df66cb0516a69fb81ec99ff@pocketinet.com>
Message-Id: <1116266677.5555.10.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 16 11:11:42 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@pocketinet.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2005-05-13 at 10:53 -0700, Travis Griggs wrote:
> I note in the INSTALL instructions for libraw, that the description of 
> "the simplest way to install the driver" leaves out the step of running 
> autogen.sh. I modified the wording a little and am humbly submitting my 
> diff. This was made from svn 154.

The INSTALL instructions are written in the context of a release
tarball. In that case, you get a configure script and should not be
running autogen.sh. In fact, a release tarball does not even contain
autogen.sh. Finally, autogen.sh is passe now that autoreconf, supplied
by autoconf package, takes care of the job.






