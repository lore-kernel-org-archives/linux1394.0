From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: Re: How to develop for ieee1394?
Message-Id: <20050407134201.7234ac16.rddunlap@osdl.org>
In-Reply-To: <1112906145.6563.36.camel@kino.dennedy.org>
References: <eb4fda73c249a7dd07bef15b09adb416@key.net>
	<1112906145.6563.36.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  7 13:43:47 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: tgriggs@key.net, linux1394-devel@lists.sourceforge.net

On Thu, 07 Apr 2005 16:35:45 -0400 Dan Dennedy wrote:

| On Wed, 2005-04-06 at 15:09 -0700, Travis Griggs wrote:
| 
| > What I'm not familiar with, is the defacto way one does this kind of 
| > development?
| 
| There is no defacto way.
| 
| > I've downloaded source trees and compiled them, I've used 
| > the web interface to download the sources for libraw/ieee1394. 
| 
| The use of svn is the defacto way to work with the source code
| repository. It makes it much easier to get your differences, check logs,
| and to revert changes.
| 
| > But I'm 
| > guessing that those of you who really *develop* this stuff use a setup 
| > that is a little more fluid/integrated. 
| 
| I do not know of anything as integrated and fluid as MS Visual Studio or
| one of the various Java IDEs. However, I tend to use kdevelop only
| because I also use it for userspace apps. However, I still use a
| terminal window (as a panel in kdevelop) to compile, reload modules, run
| tests, and check logs. However, often I also just use a simple text
| editor with syntax highlighting. The kdevelop IDE in this case, for me,
| is just a glorified text editor making it easier to work with multiple
| open files--searching across them, ctags for cross-referencing
| declarations, definitions, and calls.
| 
| > I'm hoping I can get one of you 
| > to explain to me how one ought to set their environment up to do this 
| > kind of development.
| 
| The other thing to understand is just kernel and module maintenance:
| usage of bitkeeper; configuring, building, and installing new kernels;
| using multiple copies of the drivers/ieee1394 directory and symlink to
| the current working one.

except that you can drop the BitKeeper part since the kernel
is now moving away from using BK (almost immediately).
See thread on lkml, or see lwn.net or slashdot etc.

---
~Randy



