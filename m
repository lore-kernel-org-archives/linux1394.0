From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030226182811.A23007@morpheus>
References: <OFE8E3671A.A930B530-ONC1256CD9.00488BF2@guardianit.se> <1046279403.12562.494.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1046279403.12562.494.camel@kino.dennedy.org>; from dan@dennedy.org on Wed, Feb 26, 2003 at 12:10:04PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 15:29:11 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Mathias Sundman <Mathias.Sundman@sungard.se>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> I was shocked to see this when I first analysed the difference;
> however, dv1394 works better at transmission than the userspace +
> video1394 approach!

This is probably because video1394 does not track the cycle counter
(there is no way to know exactly which cycle a given packet will be
transmitted on). I am surprised anyone has actually gotten DV to work
with video1394. This is the whole reason I wrote dv1394 and rawiso :).

Of course, this does not mean dv1394's timestamp algorithm is optimal!
All I know is that it works 100% of the time for my setup... It was
derived through extensive trial-and-error and reverse engineering, not
any kind of theoretical basis. (e.g. the cip_n/cip_d ratios were found
experimentally - the ratios I saw in various documents were are all
wrong!)

Just as a side note, a similar thing happens with MPEG-2 TS
timestamps. My JVC deck sends timestamps that do make use of the
"cycle offset" field. However, in our software MPEG-2 transmission
code, we simply set the offset field to one of several fixed values.
This seems to work OK for me (it is the only approach that has worked
so far), but it may not be optimal either.

I am having trouble understanding why the "cycle offset" field is a
necessary part of an 1394 bus timestamp. Why might one need better
precision than one bus cycle? (keeping in mind that DV and MPEG-2
streams all have their own internal synch mechanisms - i.e. DIF blocks
and MPEG PCR timestamps - I don't know why the receiver would care
about bus cycles, after the packets have come in through 1394).

> Here is a very good document:
> http://sourceforge.net/docman/display_doc.php?docid=2701&group_id=2252

That's a good summary. I think there were a few minor inaccuracies
though - trust dv1394.c over that document if they disagree :)

Regards,
Dan



