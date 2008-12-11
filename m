Date: Thu, 11 Dec 2008 12:30:46 +0100
Subject: Re: Iterating the FFADO iso handlers on Juju
Message-ID: <20081211113046.GV2348@ltw.loris.tv>
References: <20081210223752.GU2348@ltw.loris.tv>
	<27dd34e60812102018w7b782842gef00ab39bdd840aa@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <27dd34e60812102018w7b782842gef00ab39bdd840aa@mail.gmail.com>
From: adi@drcomp.erfurt.thur.de (Adrian Knoth)
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

On Wed, Dec 10, 2008 at 08:18:03PM -0800, Dan Dennedy wrote:

> heya

Hi!

> > Iterating the handlers from FFADO's point of view means monitoring the
> > FD for POLLIN and then call iterate:
> >
> >        if(m_poll_fds_shadow[i].revents & (POLLIN)) {
> >            m_IsoHandler_map_shadow[i]->iterate(ctr_at_poll_return);
> >
> > It turned out that these events were always zero (0), indicating they're
> > monitoring the wrong fd.
> Could be the wrong fd...

Don't ask me what I've seen before coming up with the patch, but I've
created an strace. This is with the unpatched libraw1394, in other
words, it has always been working:

adi@chopin:~$ grep "^adi:" juju-strace | sort -u
adi: events for fd 24 is 0
adi: events for fd 24 is 1
adi: events for fd 30 is 0
adi: events for fd 30 is 1
adi: events for fd 36 is 0

The FDs:

adi@chopin:~$ grep "^open" juju-strace | grep 24
open("/dev", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = 24
open("/dev", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = 24

adi@chopin:~$ grep "^open" juju-strace | grep 30
open("/dev", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = 30
open("/dev", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = 30
open("/dev", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = 30

adi@chopin:~$ grep "^open" juju-strace | grep 36
open("/dev", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = 36
open("/dev", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = 36

Amount of zeros (ignored events) and 1's for FD 30:

adi@chopin:~$ egrep "^adi:.*30.*0" juju-strace | wc -l
639
adi@chopin:~$ egrep "^adi:.*30.*1" juju-strace | wc -l
2453

FD 24:
adi@chopin:~$ egrep "^adi:.*24.*1" juju-strace | wc -l
375
adi@chopin:~$ egrep "^adi:.*24.*0" juju-strace | wc -l
392

FD 36:
adi@chopin:~$ egrep "^adi:.*36.*0" juju-strace | wc -l
276
adi@chopin:~$ egrep "^adi:.*36.*1" juju-strace | wc -l
0


I'm not totally convinced that "/dev/" is the right path/file to open
for ISO streaming ;)

> >   m_poll_fds_shadow[cnt].fd = h->getFileDescriptor();
> > with
> >   int getFileDescriptor() { return raw1394_get_fd(m_handle);};
> Is m_handle always valid when the poll_fs_shadow[].fd is set? If not,

As shown above, the FDs are at least valid (not -1).

> > Was it right in the first place?)
> libiec61883/examples/test-dv.c uses poll() and it works just fine. I
> checked libraw1394 to see if there is something special about order of
> initalizaton, and the epoll_fd must be set to get a handle
> successfully. Furthermore, there is some special setup and handling on
> the epoll_fd, but that is not also applied to iso.fd. As they use the
> same file/device-node, it not surprising polling the iso.fd works;
> however, it is surprising it does not work for you as is. So, I am not

I agree to cancel the patch, it should be working with epoll_fd.


I'll investigate further tonigh (not -1).


Thanks for clarification.

PS: If interested, here's the complete strace:
    http://adi.loris.tv/juju-strace.gz

-- 
mail: adi@thur.de  	http://adi.thur.de	PGP/GPG: key via keyserver

Wer seinen Teppich richtig verlegt, findet ihn auch wieder



