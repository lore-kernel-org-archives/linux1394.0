Message-ID: <3DB9BDD7.5050400@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: Cycle master patch
References: <20021023233630.GN536@phunnypharm.org>	<002301c27af3$9bd319e0$2b416b82@ai.sri.com> 	<20021024003606.GO536@phunnypharm.org> <1035421089.13377.55.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 14:56:05 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> It is beginning to become a real problem with a lack of pcilynx
> developers and testers.

Yes the problem is, that ohci became that dominant. If one buys a 1394 
card, he usually gets an ohci card and you only get pcilynx cards, if 
you really search for them. On the one hand, it is very good, that there 
is one standard and we do not have to support plenty of differnent card 
types; on the other hand pcilynx developers and testers became rare...

> The rawiso work will be held up as well. I have
> seen Dan Maas mention a number of times the need for someone with a
> pcilynx to help. It never used to be a problem when Andreas Bombe was
> active because he was primarily (solely?) a pcilynx user.

No, Andreas was not the only user. There are some more... I use both 
types of cards (pcilynx and ohci) in my PC and all my patches are tested 
with both of them (for historical I usually test pcilynx first, since it 
was my first card, and I used it long before I got an ohci card and 
before the linux ohci driver became as good and stable as the pcilynx 
driver; in the meanwhile ohci overtook pcilynx...).
BTW. for that reason I think I was the only one (or one of very few 
people), who disagreed with the video1394 and dv1394 approach to 
directly access the hardware bypassing the lowlevel drivers. I always 
preferred to extend the highlevel interface (but unfortunately I did not 
contribute a proposal...).

Anyway: All parts of the driver I use is tested with pcilynx and with 
ohci1394. But unfortunately I do not have enough time to test all 
various experimental branches in svn on a regular basis.
But since the rawiso stuff will probably become also important for me, I 
will have a look at it (if I understand correctly it will substitute the 
highlevel iso reception interface; so since I use libraw1394 to receive 
isochronous data, I will have to make it work on pcilynx...).

It is a really pity, that there are so little pcilynx developers. The 
specification is freely available on the TI site, so that is not the 
problem; but most people have ohci cards...

Manfred




