Message-ID: <48107634.3030203@s5r6.in-berlin.de>
Date: Thu, 24 Apr 2008 13:59:48 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: first shot at unified libraw1394
References: <27dd34e60804232356v34f6f708g93b3a959b43be245@mail.gmail.com>
In-Reply-To: <27dd34e60804232356v34f6f708g93b3a959b43be245@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> I have worked on unifying libraw1394 across legacy ieee1394 and the
> new firewire (juju).

Great.  I love it when others clean up the mess that I left behind.  ;-)
(Mess = merging a shiny new but incompatible kernel ABI upstream.)

> It is mostly working in preliminary tests with
> testlibraw, dvcont, dvgrab, libiec61883's test-dv, and Kino.

Nice...  Last time when I tested Kino with Kristian's libraw1394
version, it always crashed when entering the capture tab.  But I believe
it already worked for others.  I look forward to test your new code.

> On juju, dvgrab and test-dv crash on exit,

I and others get this too with Kristian's libraw1394 version.  It is
also mentioned in the Fedora bug tracker at a few places, e.g.
https://bugzilla.redhat.com/show_bug.cgi?id=240774

> and Kino crashes on exporting DV
> over Firewire. However, I am not sure at the moment if that is a new
> problem or was existing behaviour with the juju-specific libraw1394.

AFAIK iso transmission is so far almost entirely untested.  It will be
interesting to let this loose on all the various controllers.  Alas my
own camcorder is limited to DV-out.  Does Kino export also if no AV/C
device is attached?  Then I could test streaming between two PCs.

> You can get the work in progress at
> git://dennedy.org/libraw1394.git
> 
> Comments on the approach are welcome. I have the struct raw1394 as a
> big union between the two subsystems' structs. Currently, this is
> being switched based on context and a flag in the top-level struct. As
> a result, certain functions need the top level raw1394 struct and
> others just need subsystem-specific nested struct. Consequently, the
> code does not appear entirely consistent and that may hamper
> maintainance slightly. OTOH, the lib is not actively being improved
> and this has little practical consequence.

A pro pos, which of the higher-level libraries are still "active", i.e.
supposed to be used in current applications?  libiec61883 of course...
What about librom1394, libavc1394?  It occurs to me that the design of
the new kernel ABI, being in parts at a higher level of abstraction than
raw1394's ABI, lends itself to more direct support of those libraries.
Similar to how libdc1394 is apparently able to make direct use of some
of the new concepts in firewire-core's ABI.
-- 
Stefan Richter
-=====-==--- -=-- ==---
http://arcgraph.de/sr/



