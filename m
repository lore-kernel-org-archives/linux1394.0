Subject: Re: Best way to iso receive in kernel space?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <m3of9ifmb6.fsf@DK300KRH.bang-olufsen.dk>
References: <20021022145345.B8137@morpheus>
	<3DB5B0E2.9080302@softwarekombinat.de> <3DB613D4.8020900@maasdigital.com>
	<1035395755.3101.73.camel@kino.dennedy.org>
	<20021023154510.A10268@morpheus>  <m3of9ifmb6.fsf@DK300KRH.bang-olufsen.dk>
Message-Id: <1035568783.2102.202.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 11:07:01 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2002-10-25 at 13:41, Kristian Hogsberg wrote:
> 
> so I'm all for moving amdtp out of the kernel and into libiec61883.

I want to talk about the cmp module too. Today I am committing into the
libavc1394 project, a new libplug1394. It implements plug register
access functions as well as functions to locally host plugs using the
new raw1394 address range mapping feature. It is working rather well :-)
It does not implement the high level connection management procedures,
per se; just basic functionality for the plugs.

The only issue I see is that there is currently one set of plug
registers for the entire Linux host. It works just fine if multiple
applications attempt to host plugs as long as they still use the plug
access functions to work with these local plugs. I should be able to
enhance it for multi-port support by using raw1394_get/set_userdata() to
store the port number. libdc1394 does this already for managing
multi-capture over multiple ports.






