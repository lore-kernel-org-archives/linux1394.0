Subject: Re: Best way to iso receive in kernel space?
References: <20021022145345.B8137@morpheus>
	<3DB5B0E2.9080302@softwarekombinat.de>
	<3DB613D4.8020900@maasdigital.com>
	<1035395755.3101.73.camel@kino.dennedy.org>
	<20021023154510.A10268@morpheus>
	<m3of9ifmb6.fsf@DK300KRH.bang-olufsen.dk>
	<1035568783.2102.202.camel@kino.dennedy.org>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <1035568783.2102.202.camel@kino.dennedy.org>
Message-ID: <m3elaefjwb.fsf@DK300KRH.bang-olufsen.dk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 11:35:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy <dan@dennedy.org> writes:

> On Fri, 2002-10-25 at 13:41, Kristian Hogsberg wrote:
> > 
> > so I'm all for moving amdtp out of the kernel and into libiec61883.
> 
> I want to talk about the cmp module too. Today I am committing into the
> libavc1394 project, a new libplug1394. It implements plug register
> access functions as well as functions to locally host plugs using the
> new raw1394 address range mapping feature. It is working rather well :-)
> It does not implement the high level connection management procedures,
> per se; just basic functionality for the plugs.

Sounds great.  For the higher level procedures (I assume you refer to
stuff like reestablishing the connection over bus resets) we really
need an API that provides a stable reference to a device across bus
resets.  One such API is provided by the nodemgr in the kernel where
you refer to a device by a pointer to a node_entry struct instead of a
volatile node ID.  Did you have anything in mind for libplug1394?

Kristian




