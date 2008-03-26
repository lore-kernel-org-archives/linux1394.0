From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: firecontrol/gscanbus and juju stack
Date: Wed, 26 Mar 2008 11:52:48 -0400
References: <20080326151015.GA11176@frolo.macqel>
	<200803261123.19576.jwilson@redhat.com>
	<20080326154231.GA14763@frolo.macqel>
In-Reply-To: <20080326154231.GA14763@frolo.macqel>
MIME-Version: 1.0
Message-Id: <200803261152.48466.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net

On Wednesday 26 March 2008 11:42:31 am Philippe De Muyter wrote:
> On Wed, Mar 26, 2008 at 11:23:19AM -0400, Jarod Wilson wrote:
> > On Wednesday 26 March 2008 11:10:15 am Philippe De Muyter wrote:
> > > Hi everybody,
> > >
> > > I have tried to test my fw323-GOF800repeaters-pgrdragonfly2 setup
> > > with the new stack.  From the kernel messages, that seems to work,
> > > but I would like to have firecontrol and gscanbus working.
> > >
> > > I have recompiled ilibraw1394, firecontrol and gscanbus on the computer
> > > with the new stack compiled and running, but firecontrol and gscanbus
> > > keep saying when started :
> > >
> > > 	couldn't get handle: No such file or directory
> > > 	This probably means that you don't have raw1394 support in the kernel
> > > 	or that you haven't loaded the raw1394 module.
> > >
> > > Is it possible to have firecontrol and gscanbus working with the new
> > > stack and how ?
> >
> > Yes, they both work with the new stack. I haven't actually used gscanbus
> > myself, but firecontrol built and Just Works with the juju drivers here.
> > I seem to recall needing root privs to run it though, or you get that
> > message about not being able to get a handle.
>
> Well, I am root there and it does not work.  Could it be some files missing
> in /dev ?
>
> I see only the foloowing devices in /dev :
> crw-rw---- 1 root root 228,   0 2008-03-26 12:20 /dev/fw0
> crw-rw---- 1 root root 228,   1 2008-03-26 12:20 /dev/fw1
>
> and I have only the following modules loaded :
> Module                  Size  Used by
> firewire_ohci          18696  0
> firewire_core          41512  1 firewire_ohci
>
> should I have more modules and/or dev entries

Nope, that should be it, it ought to be working. Maybe try strace'ing it and 
see what open call is actually failing. It really sorta sounds like its an 
old stack libraw1394 still in place.


-- 
Jarod Wilson
jwilson@redhat.com



