From: Hugo Villeneuve <hugo@hugovil.com>
Subject: Re: libiec61883 update
Message-Id: <20041007084837.6a623d44.hugo@hugovil.com>
In-Reply-To: <1097128768.3676.8.camel@localhost.localdomain>
References: <1093658780.8987.11.camel@localhost.localdomain>
	<20040924085304.0841987e.hvilleneuve@cvds.com>
	<17525.64.6.108.100.1096041410.squirrel@www.dennedy.org>
	<20040929001232.2faaf045.hugo@hugovil.com>
	<20041006004025.50067944.hugo@hugovil.com>
	<1097128768.3676.8.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct  7 05:53:14 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 07 Oct 2004 01:59:28 -0400
Dan Dennedy <dan@dennedy.org> wrote:

> On Wed, 2004-10-06 at 00:40 -0400, Hugo Villeneuve wrote:
> > 	I looked at the libraw1394-demo code and compiled and tested it, it
> > works fine on my machine. The only difference I can see with us is
> > that in raw1394-demo, there is a separate application that registers
> > the CSR memory and handle requests, and there is a separate
> > application to read or write to that ARM-registered CSR memory
> > region. 
> 
> How exactly are you testing it? In my tests I ran examples/test-plugs to
> be the plug "host," which registers the ARM and responds to requests.
> Then, in test-mpeg2 I use the plugs as part of the connection management
> procedures. I am pretty sure they do need to be separate processes.
> Ideally, test-plugs is expanded into some sort of daemon with IPC.

Hi,

I have a single application, linked with libiec61883, which creates the plugs, and so everything is in a single process. Where can we find more information about ARM usage? I cannot find any documentation for libraw1394 ARM, apart from some code examples, which are not very useful to answer those questions.

If the plug host needs to be a separate application, then how do we proceed? For example, do my audio player (that wants to use libiec61883 to do the streaming) need to create a separate process to host the plugs? If it is the case, I don't like that idea too much :)

	Hugo.



