Subject: Re: firecontrol/gscanbus and juju stack
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <20080326151015.GA11176@frolo.macqel>
References: <20080326151015.GA11176@frolo.macqel>
Date: Wed, 26 Mar 2008 12:12:09 -0400
Message-Id: <1206547929.30211.5.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2008-03-26 at 16:10 +0100, Philippe De Muyter wrote:
> Hi everybody,
> 
> I have tried to test my fw323-GOF800repeaters-pgrdragonfly2 setup
> with the new stack.  From the kernel messages, that seems to work,
> but I would like to have firecontrol and gscanbus working.
> 
> I have recompiled ilibraw1394, firecontrol and gscanbus on the computer
> with the new stack compiled and running, but firecontrol and gscanbus
> keep saying when started :
> 
> 	couldn't get handle: No such file or directory
> 	This probably means that you don't have raw1394 support in the kernel
> 	or that you haven't loaded the raw1394 module.
> 
> Is it possible to have firecontrol and gscanbus working with the new stack
> and how ?
> 

I assume you are not using Fedora and you are getting your libraw1394
from the stable tarball.  If that's true, it won't work because
libraw1394 does not yet ship with Juju support.  Scroll to the bottom of
this page:

http://linux1394.org/JujuMigration

for instructions on how to get the Juju version of libraw1394 from git.
I assume that's still the recommended method -- the redhat folks on this
list can comment on that.

Also, Fedora ships with libraw1394 compiled against Juju.

-David




