Date: Sun, 13 Feb 2011 16:04:29 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: RAW1394_ISO_ERROR
Message-ID: <20110213160429.7e8ac5ea@stein>
In-Reply-To: <1294227472.3220.418.camel@eqp026.equicon.de>
References: <1294227472.3220.418.camel@eqp026.equicon.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: asi.rply00g000@equicon.de
Cc: asi@equicon.de, linux1394-devel@lists.sourceforge.net

On Jan 05 Armin Singer wrote:
> I am using libraw1394-2.0.5 for some image acquisition application.
> It works well but with a little problem.
> Returning RAW1394_ISO_ERROR from my callback routine for isochronous
> data receiving causes havoc.
> Doing some debugging (some hours) turned out a stack problem.
> When returning RAW1394_ISO_ERROR, a later raw1394_read/ieee1349_read
> could be left too early because the raw1394_loop_iterate in
> SYNCFUNC_BODY_WO_RETURN reports just that error. (See readwrite.c for
> this.)
> Later on, another raw1394_loop_iterate tries to update stack variables
> once defined by ieee1349_read which in fact are all gone.
> Consequently, the stack is corrupted and the process dies because of
> SIGSEGV.
> What am I doing wrong? Of course, I need not return that
> RAW1394_ISO_ERROR. Ignoring the call and pretending RAW1394_ISO_OK 
> works.

I suspect libraw1394 expects you to use separate raw1394handle_t instances
for the outbound transaction wrappers around raw1394_loop_iterate() ---
like raw1394_read --- on one hand and other raw1394_loop_iterate() uses on
the other hand.

The early return in readwrite.c's

#define SYNCFUNC_BODY_WO_RETURN                       \
        while (!sd.done) {                            \
                if (err < 0) return err;              \
                err = raw1394_loop_iterate(handle);   \
        }                                             \

as well as in fw.c's send_request_sync()

	while (!sd.done) {
		if (err < 0)
			return err;
		err = fw_loop_iterate(handle);
	}

seems misconceived.  As you describe, *_loop_iterate() will indeed crash
when the wrapper's callback is called after such a negative error return.
Injection of RAW1394_ISO_ERROR by the isochronous reception handler is just
one of the possible sources of negative return codes of *_loop_iterate.

The workaround is indeed to make sure that _none_ of the various handlers
that are called in *_loop_iterate() return a negative value.  If you use a
dedicated raw1394handle_t instance for raw1394_read and friends, then the
only handlers that are called for this instance are the sync callback and
the bus reset handler.

To fix this bug, the while loops need to be changed to return only at
conditions after which the sync transaction handler will never be called
anymore.  I am not sure whether there are such conditions in case of
raw1394 beneath libraw1394.  If firewire-core is running beneath
libraw1394, then it is guaranteed that a closure event will happen after a
successful send-request-like ioctl, no matter what.
-- 
Stefan Richter
-=====-==-== --=- -==-=
http://arcgraph.de/sr/



