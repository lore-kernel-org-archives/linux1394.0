Subject: Re: Best way to iso receive in kernel space?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <m3elaefjwb.fsf@DK300KRH.bang-olufsen.dk>
References: <20021022145345.B8137@morpheus>
	<3DB5B0E2.9080302@softwarekombinat.de> <3DB613D4.8020900@maasdigital.com>
	<1035395755.3101.73.camel@kino.dennedy.org>
	<20021023154510.A10268@morpheus> <m3of9ifmb6.fsf@DK300KRH.bang-olufsen.dk>
	<1035568783.2102.202.camel@kino.dennedy.org> 
	<m3elaefjwb.fsf@DK300KRH.bang-olufsen.dk>
Message-Id: <1035572071.2154.224.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 12:01:35 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

You can now get libplug1394 from libavc1394 CVS to see for yourself. It
requires libraw1394 from Subversion since I merged the weihs branch.

On Fri, 2002-10-25 at 14:33, Kristian Hogsberg wrote:
> Sounds great.  For the higher level procedures (I assume you refer to
> stuff like reestablishing the connection over bus resets) we really

No, I mean automating all the steps in the flow diagrams. These are just
plug registration and plug get/set functions, not things like
establish_p2p_connection(), or overlay_bcast_connection().

> need an API that provides a stable reference to a device across bus
> resets.  One such API is provided by the nodemgr in the kernel where
> you refer to a device by a pointer to a node_entry struct instead of a
> volatile node ID.  Did you have anything in mind for libplug1394?

Ahh, I see, in Kino, we are using GUID to track the node across bus
resets. We use librom1394 and libavc1394 heavily. We loop through the
nodes, after a reset, looking for a GUID match. If no match is found,
then we fallback to the first AV/C recorder device until the user
changes their selection in preferences, at which point we grab the
selected GUID again.





