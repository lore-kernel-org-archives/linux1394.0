Message-Id: <200306140914.h5E9EYnX006718@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: rebuild modules ieee1394 only?
In-Reply-To: <3EEA5CE5.5090701@cs.unc.edu>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 14 02:15:10 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: hensley@cs.unc.edu
Cc: linux1394-devel@lists.sourceforge.net

On 13 Jun, Justin Hensley wrote:
> Is it possible to rebuild only the ieee1394 kernel modules (instead of 
> the entire set of modules)?

The build system is meant to detect which sources have changed
after the last build and to compile and link only those parts
that are affected by that sources (or by changed configuration
options).

That is, "make modules" still traverses through the whole source
tree but gcc and ld run only where necessary.

"make modules_install" will erase all previously installed module
objects and install all modules again, though.

A person set up a special Makefile that allowed him to build
drivers/ieee1394 without traversion through the whole kernel
source tree, and posted an URL for that Makefile some time ago.

That Makefile had two limitations:
A) It was not universally applicable to arbitrary kernel versions
   and ieee1394 versions.
B) It did not check changes outside of drivers/ieee1394,
   especially not in the main .config, for impact on the 1394
   modules.

A) means nobody maintains a Makefile that you could just copy and
use for your system. B) just means you need to know when to 'make
clean' and start over.
-- 
Stefan Richter
-=====-=--== -==- -===-
http://arcgraph.de/sr/




