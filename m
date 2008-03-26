From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: firecontrol/gscanbus and juju stack
Date: Wed, 26 Mar 2008 11:23:19 -0400
References: <20080326151015.GA11176@frolo.macqel>
In-Reply-To: <20080326151015.GA11176@frolo.macqel>
MIME-Version: 1.0
Message-Id: <200803261123.19576.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Wednesday 26 March 2008 11:10:15 am Philippe De Muyter wrote:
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

Yes, they both work with the new stack. I haven't actually used gscanbus 
myself, but firecontrol built and Just Works with the juju drivers here. I 
seem to recall needing root privs to run it though, or you get that message 
about not being able to get a handle.

-- 
Jarod Wilson
jwilson@redhat.com



