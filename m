From: =?ISO-8859-1?Q?=22Matthias_H=E4nel=22?= <t-stop@gmx.de>
MIME-Version: 1.0
References: <41A73B64.3090106@ict.tuwien.ac.at>
Subject: Re: small patch to libraw1394
Message-ID: <28626.1101482769@www71.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 26 07:27:11 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: linux1394-devel@lists.sourceforge.net, dan@dennedy.org

Hello Manfred,

> To the first part of the patch (memset(h->buffer, 0, HBUF_SIZE)): This 
> patch definitly does not harm. But I do not see the situation where not 
> initialising this buffer can cause troubles. And if it can cause 
> troubles (maybe Matthias can point out some situation), we perhaps have 
> to consider zeroing this buffer after every operation, where it has been 
> used.
Zeroing this buffer after each action is probably way to much :) But,
we should zero it in the first place since there are applications that may
test it and then we have a defined startup behaviour. There is no real
application right now, but it is to be sure and to eliminate undefined
states of software.

> To the second part of the patch (removal of a loop): It took me quite 
> some time to find out, that both pointers (pinf and khl) really point to 
> the same location. Good catch. In fact the the change introduced in 128 
> was not complete and left the loop, although the port info in now 
> written directly into the function argument instead of the buffer. 
> However, I am not sure, whether this change (introduced in revision 128) 
> could be dangerous. It relies on the fact that struct raw1394_khost_list 
> and struct raw1394_portinfo are the same. If there is a change in just 
> one of both structs, we would have to switch back to the behaviour of 
> revision 105 (khl is read into a buffer and then its components are 
> copied to pinf).
> Maybe we should at least add a comment pointing out this potential
> problem.
I looked into the 105 and 128 and 151 and I cann't see any problem by now
but of course a comment may be appropriate.

best regards
Matthias



