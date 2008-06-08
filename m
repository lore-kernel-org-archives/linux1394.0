Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <484C3C92.4080505@s5r6.in-berlin.de>
References: <20080513152428.GA6427@redhat.com>
	<59ad55d30805221116j42f5ed6fr867072cd4bd0b148@mail.gmail.com>
	<4835C2DC.8020202@s5r6.in-berlin.de>
	<484C3C92.4080505@s5r6.in-berlin.de>
Date: Sun, 08 Jun 2008 13:40:50 -0700
Message-Id: <1212957650.2825.6.camel@aldebaran>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On Sun, 2008-06-08 at 22:09 +0200, Stefan Richter wrote:

> Would userspace be OK with the restriction that this ioctl might block 
> for an unknown period in the seconds range?  The application could 
> partially avoid it by doing the bus reset check itself, but since a bus 
> reset might happen anytime, the application could not reliably prevent 
> the blocking.  Also, one aim of the API was that most applications don't 
> need bus reset event handlers.
> 

I'm inclined to think that a non-blocking ioctl would be best.  With
juju, applications already have to deal with the fact that async reads
and writes are non-blocking, and that they have to listen for
acknowledgment of those to finish.  ISO resource management can be the
same way.

It's easy for userspace to simulate a blocking command if they want it,
simply by doing the ioctl and then waiting in a busy loop for the
result.  It's much harder to do the other way around.

-David




