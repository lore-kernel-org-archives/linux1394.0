From: Dan Dennedy <dan@dennedy.org>
Subject: Re: found a kernel ?bug? causing libavc to fail...
References: <441F1B47.1070807@joow.be> <441F3258.5020605@joow.be>
In-Reply-To: <441F3258.5020605@joow.be>
MIME-Version: 1.0
Message-Id: <200603212225.08632.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 21 22:32:02 2006
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Pieter Palmers <pieterp@joow.be>, freebob-devel@lists.sourceforge.net

On Monday 20 March 2006 14:53, Pieter Palmers wrote:
> Pieter Palmers wrote:
> >
> > So now on to solving this... (ideas are welcome).
> >
> > I think it is possible to implement a workaround in libavc, but maybe
> > this problem has consequences for other raw1394 users too.
>
> This patch works around the problem for libavc1394. It should apply
> against current libavc1394 CVS.

Ahah, nice catch. raw1394_write() calls raw1394_loop_iterate(), which may 
cause the avc1394 FCP handler to be called prior to the subsequent poll in 
the transaction functions.

> The serialization problem still isn't solved.

You mean serializing across processes to the card level, correct?
For a while I was hoping to find a way to match responses to requests to avoid 
serialisation. Daniel Wagner alleged perhaps some way to do that with EUID, 
but I am not sure how. Haven't taken the time to thoroughly research it.

One difference between CVS HEAD and the last libavc1394 release was simply an 
optimisation to the setup and teardown of the FCP response handler, but it id 
not totally satisfying.

> I see three candidate options to solve this:
> (1) Make sure that only one fcp handler can be registered for a
> controller card.

The only way I see this happening is to make a daemon and to make libavc1394 
use the daemon to make it transparant to the existing apps.Hmm, I dunno how I 
feel about a daemon, but there are other responsibilities such a daemon could 
take on such as responding to read/lock requests to the CMP plug space and 
accepting plug registration from applications.

> (2) Dispatch all fcp responses to all fcp handlers registered.

I think this already happens, at least at the card level. In kernel 
raw1394.c:fcp_request(), a loop iterates over the file_info_list, which is a 
list of open file descriptors corresponding to raw1394 handles. Am I wrong?

> (3) Another option would be to make FCP handling a 'blocking' routine in
> libraw1394. After all, it is a transaction. That would incorporate the
> callback into libraw1394. Are there any other uses to this callback
> other than receving responses to FCP requests? 

If you are referring to the libraw1394 fcp handler callback, then no, there 
are no other uses.

> Can it also be used to 
> implement FCP listening for requests from other devices?

Oh, yes, see avc1394_simple:target_fcp_handler(). That is why in kernel 
raw1394.c AV/C responses are identified by a RAW1394_REQ_FCP_REQUEST (10002) 
with an emphasis on the potentially ironic "REQUEST." Now, I suppose one 
could describe FCP more as a stateless unidirectional command protocol...

Maybe it avc1394 that is imposing this transactional view of things and 
applications should be more event-driven. IOW, AV/C commands are signals that 
cause state changes in the actual device. Then, "responses" are merely 
feedback signals that trigger transitiions in some state machine in the app 
that _represents_ the device. In that model, any application's device 
representation can be updated by any and every state-change signal rather 
than each having its own dialog with the device. Hmm.



