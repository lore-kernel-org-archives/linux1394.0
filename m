From: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Subject: Re: 2.64+ Firewire sbp2 problem
References: <200406210125.23577.andre@eisenbach.com> <200406211659.24495.andre@eisenbach.com> <200406221328.13722.Andreas.Klauer@metamorpher.de>
In-Reply-To: <200406221328.13722.Andreas.Klauer@metamorpher.de>
MIME-Version: 1.0
Message-Id: <200406221659.45228.Andreas.Klauer@metamorpher.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 22 08:00:34 2004
Content-Type: text/plain;
  charset="windows-1252"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Am Tuesday 22 June 2004 13:28 schrieb Andreas Klauer:
> I'll connect the drive to an internal IDE port now to see if it went
> by chance defective... which could have caused these sbp2 aborts.

Turns out the drive is just fine. The aborts were my own fault -
the cause was a patch I recently added to my kernel, taken from
the Athlon Powersaving Howto, to see if it helps anything during
the summer.

Although the system ran stable with this patch for over a week,
linux1394 alone seems to be affected in a really bad way. Maybe
this experience is a good hint for people suffering from sbp2
aborts? If you're using some weird athcool / powersaving stuff,
try to deactivate it.

Am Tuesday 22 June 2004 14:59 schrieb Ben Collins:
> I'm looking at the diff now, and I'll see if I can come up with something
> for you two to test.

I'll be more than happy to test anything you can come up with. :-)

Andreas



