Subject: Re: Minimize the latancy of DVTS
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030226182811.A23007@morpheus>
References: <OFE8E3671A.A930B530-ONC1256CD9.00488BF2@guardianit.se>
	 <1046279403.12562.494.camel@kino.dennedy.org>
	 <20030226182811.A23007@morpheus>
Message-Id: <1046318629.1894.70.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 20:17:18 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Mathias Sundman <Mathias.Sundman@sungard.se>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-02-26 at 18:28, Dan Maas wrote:
> This is probably because video1394 does not track the cycle counter
> (there is no way to know exactly which cycle a given packet will be
> transmitted on). I am surprised anyone has actually gotten DV to work
> with video1394. This is the whole reason I wrote dv1394 and rawiso :).

video1394 uses the current value of cycle time register in the interrupt
handler.

> > Here is a very good document:
> > http://sourceforge.net/docman/display_doc.php?docid=2701&group_id=2252
> 
> That's a good summary. I think there were a few minor inaccuracies
> though - trust dv1394.c over that document if they disagree :)

I always trust code over comments :-)





