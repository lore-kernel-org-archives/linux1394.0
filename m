From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso 2.4 backport / ioctl stuff
Message-ID: <20030304141059.A6407@morpheus>
References: <OF37F3E482.3CBE9A59-ONC1256CDD.007061BA@guardianit.se> <20030302181625.B2019@morpheus> <1046651483.10533.16.camel@insanity.tek.net> <20030302202712.A2204@morpheus> <1046692568.10526.58.camel@insanity.tek.net> <20030303081230.A3238@morpheus> <1046802721.8603.81.camel@insanity.tek.net>
Mime-Version: 1.0
In-Reply-To: <1046802721.8603.81.camel@insanity.tek.net>; from rah@bash.sh on Tue, Mar 04, 2003 at 06:32:01PM +0000
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  4 11:12:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bob Ham <rah@bash.sh>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

* Bob Ham (rah@bash.sh) wrote:
> Just to let you know, in a jack driver's wait function (which will
> just call amdtp_loop_iterate or whatever,) you can't call malloc, or
> any other function that may block for a long time

We can probably handle that. On the basic rawiso code path, there is
one malloc(), but that can easily be removed.

However, the amdtp code may periodically need to do a bit of
housekeeping - e.g. if there has been a 1394 bus reset (which happens
any time you plug or un-plug a piece of equipment), amdtp will need to
communicate with other nodes on the 1394 bus to re-establish its
isochronous channel allocation. (definitely requiring blocking read(),
write(), and possibly socket communication with a background daemon).

With your concern in mind, I could try to separate the common path
from everything else... e.g. I could have a function that tells you
whether or not the "housekeeping" work is needed - 99.9% of the time
it would return "false" and you can use the malloc-free code path. But
0.1% of the time amdtp will have to do some non-realtime work.

Alternatively we could split the common path from the housekeeping
into separate threads or processes, but that would complicate
libiec61883 quite a bit.

> How do you go about recieving packets?  Ideally for jack, it will be
> told "hey, please give me the next X samples, and take the X samples
> that I've got for you," where X is some constant value that has been
> provided before hand.

The reception side is similar - you register a callback, and the
callback will be executed for every isochronous packet that comes in.

The amdtp callback will say "hey, here is X new audio samples."
However X cannot be known ahead of time - you can put an upper bound
on X, but any given callback could supply anywhere from 1 to the
maximum number of samples. (this is because the 1394 card operates
asynchronously; we won't know how many packets it has received until
libraw asks it).

> On a more practical note, are you going to put the library into a
> subversion repository while you're working on it?  I'm eager to get
> going.. I just need some .h files :)

It may take a while for me to get libiec61883 going, since I am pretty
busy with other work :(. libiec61883 will live next door to the
ieee1394 and libraw repositories on svn.linux1394.org.

svn co svn://svn.linux1394.org/libiec61883/trunk libiec61883

(don't try that now though, there aren't any files in the repository
yet...)

If you are really itching to get started, you could use the rawiso API
as a model. libiec61883's API will mirror it closely- e.g. instead of
raw1394_iso_xmit_init() there will be iec61883_amdtp_xmit_init(), etc.
libiec61883's callbacks will differ from rawiso's in that they will
work in terms of audio samples, DV frames, etc, rather than raw
isochronous packets. (there will be a many-to-one relationship between
rawiso callbacks and libiec61883 callbacks - each loop_iterate() will
generate up to N (say a few hundred) rawiso callbacks, however not
every rawiso callback will turn into a libiec61883 callback).

Regards,
Dan




