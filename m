From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Best way to iso receive in kernel space?
Message-ID: <20021023154510.A10268@morpheus>
References: <20021022145345.B8137@morpheus> <3DB5B0E2.9080302@softwarekombinat.de> <3DB613D4.8020900@maasdigital.com> <1035395755.3101.73.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1035395755.3101.73.camel@kino.dennedy.org>; from dan@dennedy.org on Wed, Oct 23, 2002 at 01:55:54PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 12:46:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> Yes, but users are telling me they really like dv1394 esp. its ability
> to cat to/from raw streams! I kind of see your point though. One pain
> prior to dv1394 was that the code for transmission was not consolidated
> into a lib. I believe with the new rawiso code, we ought to make a
> prominant library for the various IEC 61883 formats along with utilites
> that operate on stdin and stdout for using as filters in pipes.

Yes, we can certainly keep the pipe-like utilities.

Instead of 'cat /dev/ieee1394/dv1394 > foo.dv' it will be
'dvin > foo.dv' or 'cat foo.dv | dvout'

Same thing with MPEG: 'mpegin > foo.ts' 'cat foo.ts | mpegout'

The 'cat' interface was a neat trick, but since it won't detect buffer
underflows, it is useless for serious work!

Regards,
Dan



