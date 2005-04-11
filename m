Mime-Version: 1.0 (Apple Message framework v619.2)
In-Reply-To: <1112906145.6563.36.camel@kino.dennedy.org>
References: <eb4fda73c249a7dd07bef15b09adb416@key.net> <1112906145.6563.36.camel@kino.dennedy.org>
Message-Id: <5ed8ae1efbb13c38c2595c7e4c1b958d@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Re: How to develop for ieee1394?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 11 14:27:54 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Apr 7, 2005, at 13:35, Dan Dennedy wrote:

> On Wed, 2005-04-06 at 15:09 -0700, Travis Griggs wrote:
>
>> What I'm not familiar with, is the defacto way one does this kind of
>> development?
>
> There is no defacto way.
>
>> I've downloaded source trees and compiled them, I've used
>> the web interface to download the sources for libraw/ieee1394.
>
> The use of svn is the defacto way to work with the source code
> repository. It makes it much easier to get your differences, check 
> logs,
> and to revert changes.
>
>> But I'm
>> guessing that those of you who really *develop* this stuff use a setup
>> that is a little more fluid/integrated.
>
> I do not know of anything as integrated and fluid as MS Visual Studio 
> or
> one of the various Java IDEs. However, I tend to use kdevelop only
> because I also use it for userspace apps. However, I still use a
> terminal window (as a panel in kdevelop) to compile, reload modules, 
> run
> tests, and check logs. However, often I also just use a simple text
> editor with syntax highlighting. The kdevelop IDE in this case, for me,
> is just a glorified text editor making it easier to work with multiple
> open files--searching across them, ctags for cross-referencing
> declarations, definitions, and calls.
>
>> I'm hoping I can get one of you
>> to explain to me how one ought to set their environment up to do this
>> kind of development.
>
> The other thing to understand is just kernel and module maintenance:
> usage of bitkeeper; configuring, building, and installing new kernels;
> using multiple copies of the drivers/ieee1394 directory and symlink to
> the current working one.

Thanks. That was pretty much as I expected. I'm happy using vim/command 
line, etc. I guess it was more of a question of how you build/develop 
your drivers. For example, what I figured I'd do is... download 2.6.11 
from kernel.org, and then use svn to checkout the svn ieee1394 right 
over the self same directory in the in the kernel source tree. Make 
changes, compile kernel, etc. Is that a common pattern? or scary? or?

--
Travis Griggs
Objologist
10 2 letter words: "If it is to be, it is up to me"


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described at
http://www.key.net/disclaimer.htm




