Message-ID: <47EA8C4E.8090800@s5r6.in-berlin.de>
Date: Wed, 26 Mar 2008 18:47:58 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firecontrol/gscanbus and juju stack
References: <20080326151015.GA11176@frolo.macqel>
	<1206547929.30211.5.camel@pisces.mit.edu>
In-Reply-To: <1206547929.30211.5.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: David Moore <dcm@MIT.EDU>, linux1394-devel@lists.sourceforge.net

> On Wed, 2008-03-26 at 16:10 +0100, Philippe De Muyter wrote:
>> I have tried to test my fw323-GOF800repeaters-pgrdragonfly2 setup
>> with the new stack.  From the kernel messages, that seems to work,
>> but I would like to have firecontrol and gscanbus working.
>> 
>> I have recompiled ilibraw1394, firecontrol and gscanbus on the computer
>> with the new stack compiled and running, but firecontrol and gscanbus
>> keep saying when started :
>> 
>> 	couldn't get handle: No such file or directory
>> 	This probably means that you don't have raw1394 support in the kernel
>> 	or that you haven't loaded the raw1394 module.

I agree with David and Jarod that it looks a lot like a libraw1394
without juju backend is still in place.  Alas it has to be decided at
compile time which backend to use, and we urgently need to fix
libraw1394 to transparently switch to the required backend at runtime.

>> Is it possible to have firecontrol and gscanbus working with the new stack
>> and how ?

Both work for me.  firecontrol a little bit better than gscanbus.

A few problems which I experienced with gscanbus:
  - has a tendency to become unresponsive at random points when trying
    to do more than reading the config ROM of nodes
  - shows the topology incorrectly on x86-64  (I still need to check
    whether that's a bug in gscanbus or in the kernel.)
  - is quick to crash on a bus reset i.e. topology change

Nevertheless, gscanbus is quite handy despite its age and the troubles
with the new drivers.

Low-level tools like firecontrol and gscanbus (also firecontrol, as I
recently noticed) are somewhat handicapped by the fact that the
firewire-core ABI is higher-level than raw1394's ABI (i.e. focused on
devices with active link layer, not bus and node oriented like raw1394).
But the ABI's primary purpose are regular high-level protocol clients;
low-level tools are 2nd class citizens.
-- 
Stefan Richter
-=====-==--- --== ==-=-
http://arcgraph.de/sr/



