Subject: Re: libdc1394 file names
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030805073149.GA7775@localhost>
References: <20030805073149.GA7775@localhost>
Message-Id: <1060103154.30164.151.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug  5 10:08:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2003-08-05 at 03:31, Arne Caspari wrote:
> Hello all!
> 
> It seems that libdc1394 version 0.9.1 installs the library as
> "libdc1394_control.so.9.0.0" which is the same 
> name and version as libdc1394 v.0.9.0. 

The two are really unrelated. The so version changes based upon API/ABI
changes and levels of backwards compatibility (see libtool docs). The
package version changes based upon project management: milestones,
impact of revisions, etc.

> How do I tell which version is actually installed?

by distro package management facilities, or if you are compiling your
own tarball and have lost track yourself; then reinstall.
If you need to test version for application functionality, then test for
the specific feature. I suppose we could a version definition to the
installed header as well.






