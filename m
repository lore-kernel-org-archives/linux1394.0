Subject: Re: libiec61883 update
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20041006004025.50067944.hugo@hugovil.com>
References: <1093658780.8987.11.camel@localhost.localdomain>
	 <20040924085304.0841987e.hvilleneuve@cvds.com>
	 <17525.64.6.108.100.1096041410.squirrel@www.dennedy.org>
	 <20040929001232.2faaf045.hugo@hugovil.com>
	 <20041006004025.50067944.hugo@hugovil.com>
Message-Id: <1097128768.3676.8.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct  6 22:59:17 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2004-10-06 at 00:40 -0400, Hugo Villeneuve wrote:
> 	I looked at the libraw1394-demo code and compiled and tested it, it
> works fine on my machine. The only difference I can see with us is
> that in raw1394-demo, there is a separate application that registers
> the CSR memory and handle requests, and there is a separate
> application to read or write to that ARM-registered CSR memory
> region. 

How exactly are you testing it? In my tests I ran examples/test-plugs to
be the plug "host," which registers the ARM and responds to requests.
Then, in test-mpeg2 I use the plugs as part of the connection management
procedures. I am pretty sure they do need to be separate processes.
Ideally, test-plugs is expanded into some sort of daemon with IPC.





