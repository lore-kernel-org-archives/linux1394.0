From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200602090008.k1908Xhl030998@auster.physics.adelaide.edu.au>
Subject: Re: options for mlock/setscheduler
In-Reply-To: <DFB7367E-C999-436D-B903-811B54BA8455@key.net> from "Travis Griggs" at Feb 08, 2006 10:48:57 AM
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  8 16:07:05 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Hi Travis

> >> It's like I want fine grained permissions that say "yes, this program
> >> is allowed to run one of its threads at realtime priority with memory
> >> locking."
> >
> > You might like to consider using set_rlimits, a small utility I wrote to
> > grant these sorts of privileges to selected programs run by selected
> > users. Audio work was my main motivation, but from your email I suspect
> > it will probably do what you want.  You can find it at
> >
> >   http://www.physics.adelaide.edu.au/~jwoithe/set_rlimits-1.2.0.tgz
> 
> This is great. I mean really really cool. I have one issue with it  
> right now. How exactly does it work with environments? Prior to  
> running my program, I do an
> 
> export LD_LIBRARY_PATH=${LD_LIBRARY_PATH}:/usr/local/lib
> 
> If I run without set_rlimits, all is well. But when I run under  
> set_rlimits, it can't find my libraries. So I experimented, I added 
> /usr/bin/env in /etc/set_rlimits.conf and then ran
> 
> set_rlimits env
> 
> It seems to have the original environment, but not this after the  
> fact setting/exporting of LD_LIBRARY_PATH. Do I need to set that  
> in .bashrc or something like that for this to work?

I assume /usr/bin/env is your program.  I must admit that this is a mode
that I hadn't thought of testing under since I don't have any use for
it.  The following are some educated suggestions.

Firstly, I'm actually surprised that you have to add /usr/local/lib to
LD_LIBRARY_PATH in order to make use of it.  Almost every distribution I've
used has /usr/local/lib included in the library search path by default
(and really there's no reason why they shouldn't IMHO).  Obviously you're
on a distro which doesn't.

set_rlimits uses the exec(3) family of functions to run the requested
program.  In set_rlimits 1.2.0, execvp() is used and this takes the
environment from the "environ" variable which isn't currently defined or
used by set_rlimits. Therefore I would expect the environment of the called
process to be pretty much empty, which at least explains your symptoms.

I will have a think about whether it's worth the hassle of copying the
caller's environment to the exec()ed process.  I suspect it might be, but if
the code gets too convoluted I might skip it.  In the meantime, it shoud be
possible to work around the issue in your case by ensuring that
/usr/local/lib/ is automatically searched by the dynamic linker without
needing inclusion in LD_LIBRARY_PATH.  As root, edit /etc/ld.so.conf
and add /usr/local/lib to it (most distros have it at the top of the file so
locally upgraded/installed libraries take precedence over OS-provided ones).
Then as root run 

  ldconfig

This makes the change active so you don't have to reboot.  At this point I
would expect things to work.  Oh yes, you may have to log in again (I'm not
sure off-hand).

Setting LD_LIBRARY_PATH in .bashrc won't help since from the point of view
of the program nothing has changed - LD_LIBRARY_PATH is set on entry to
set_rlimits; the exact mechanism used to set LD_LIBRARY_PATH isn't important.
The base issue is that this environment variable (along with all others)
is not passed to the called program, so any method relying on environment
variables won't work.

> 2 Asides:
> 1) The docs say your program works for a Slackware configuration. The  
> make install works without a hitch on a debian configuration as well.  

That's good to know.  In theory it should work on most distros - I just don't
have the resources to test it.

> 2) I was so thrilled your program was small and simple. I laud your  
> decision to not use autoconf and/or automake. Any program that  
> purports to make another program "easier" but has a manual twice the  
> size as the original program, has issues.

True.  The main reason autoconf (or scons, or whatever) isn't used is that I
didn't really think it was necessary and worth the hassle in this case.  The
very nature of this program is that it is Linux specific and uses
well-defined system includes which don't tend to move much, at least not on
modern Linux distributions.  In addition, I didn't really have the time to
do the autoconf thing.  Using autoconf therefore did not seem justified to
me in this case.

The autotools (and things like them) have their place, particularly for
complex software which is written to be cross-platform.  For simple
utilities like set_rlimits a Makefile usually does just fine.

Regards
  jonathan



